# Simulated arduino.router_bridge: a fake Pocket Bench MCU speaking the exact pb_* string protocol (v0.2).
#
# Default: demo traffic for UI work - 0x100 every 10 ms (alive counter + CRC-8 J1850), 0x200 ramp every
# 100 ms, an extended multiplexed frame, UART heartbeat/error lines.
# PB_SIM_COMPANION=1: behaves like the real bench with the Nano 33 BLE companion on J1/J2 and nothing on
# J3 - no CAN traffic except our own frames in loopback, companion I2C register map and UART modes.
# In both modes the TX scheduler is emulated in loopback (frames come back with counter and CRC).
import os
import random
import threading
import time

DEFAULT_ADDRESS = "sim"
COMPANION = os.environ.get("PB_SIM_COMPANION") == "1"
# What an nRF52840 UARTE really produces for each requested rate (its baud register is coarse)
NRF_ACTUAL = {9600: 9598, 57600: 57554, 74880: 74880, 115200: 115108, 230400: 231884, 460800: 470588, 921600: 941176}
STANDARD = [300, 1200, 2400, 4800, 9600, 14400, 19200, 28800, 38400, 57600, 74880, 76800, 115200, 128000,
            230400, 250000, 460800, 500000, 921600, 1000000, 1500000, 2000000]


class RpcError(Exception):
    pass


def crc8_j1850(data, skip):
    crc = 0xFF
    for i, b in enumerate(data):
        if i == skip:
            continue
        crc ^= b
        for _ in range(8):
            crc = ((crc << 1) ^ 0x1D) & 0xFF if crc & 0x80 else (crc << 1) & 0xFF
    return crc ^ 0xFF


class Companion:
    """Model of dev/companion/Nano33_Companion (I2C target 0x42 + UART)."""
    RATES = [9600, 57600, 74880, 230400, 460800, 921600]

    def __init__(self, emit):
        self.emit = emit
        self.regs = bytearray((i * 37 + 11) & 0xFF for i in range(256))
        self.regs[0], self.regs[1], self.regs[2], self.regs[3], self.regs[4] = 0xB5, 0, 3, 0, 0
        self.regs[0x20:0x23] = b"\xC0\xFF\xEE"
        self.meas_t = None
        self.sda_stuck = False
        self.baud, self.mode = 115200, "echo"
        threading.Thread(target=self._run, daemon=True).start()

    def _run(self):
        last = time.time()
        while True:
            time.sleep(0.1)
            self.regs[1] = (self.regs[1] + 1) & 0xFF
            if self.meas_t and time.time() - self.meas_t >= 0.05:
                self.regs[0x20:0x23] = b"\xC0\xFF\xEE"; self.meas_t = None
            if self.mode == "announce" and self.pb_baud_ok():
                self.emit("pb_uart_rx", f"PB-COMPANION {self.baud}\r\n".encode().hex().upper())

    def pb_baud_ok(self):
        pb = SIM.uart[3]
        return abs(pb - NRF_ACTUAL.get(self.baud, self.baud)) / self.baud < 0.03

    def write(self, data):
        ptr = data[0]
        for i, v in enumerate(data[1:]):
            r = (ptr + i) & 0xFF
            if r == 0xF0:
                self.command(v)
            elif r == 0x20:
                self.regs[0x20:0x23] = b"\x00\x00\x00"; self.meas_t = time.time()
            elif r > 4 and r not in (0x21, 0x22, 0x30, 0x31, 0x32, 0x33):
                self.regs[r] = v
        return ptr

    def command(self, c):
        if self.sda_stuck:                      # a new command ends the fault
            self.sda_stuck = False; self.regs[3] = 0x02
        if c == 1:
            self.sda_stuck = True; self.regs[3], self.regs[4] = 0x03, 0
        elif c == 2 and self.regs[0xF1] < len(self.RATES):
            self.baud, self.mode = self.RATES[self.regs[0xF1]], "announce"
        elif c == 3:
            lines = ["", "ESP-ROM:pb-companion-20261129", "rst:0x1 (POWERON),boot:0x0", "I (32) boot: Pocket Bench companion v1",
                     "ERROR: sensor timeout (code 7)", "W (51) sensor: retry 1",
                     "Guru Meditation Error: Core 0 panic'ed (LoadProhibited)", "I (60) main: restarting"]
            threading.Timer(0.05, lambda: self.emit("pb_uart_rx", ("\r\n".join(lines) + "\r\n").encode().hex().upper())).start()
        elif c == 5:
            self.baud, self.mode = 115200, "echo"
        elif c == 6:
            pat = bytes((i * 13 + 7) & 0xFF for i in range(512))
            threading.Timer(0.05, lambda: [self.emit("pb_uart_rx", pat[i:i + 80].hex().upper()) for i in range(0, 512, 80)]).start()
        elif c == 7:
            self.mode = "sink"
            self.regs[0x30:0x34] = b"\0\0\0\0"

    def sink(self, data):
        n = (self.regs[0x30] | self.regs[0x31] << 8) + len(data)
        x, t = self.regs[0x32], self.regs[0x33]
        for v in data:
            x ^= v; t = (t + v) & 0xFF
        self.regs[0x30], self.regs[0x31], self.regs[0x32], self.regs[0x33] = n & 0xFF, n >> 8, x, t


class Bridge:
    def __init__(self, address):
        global SIM
        SIM = self
        self.address = address
        self.handlers = {}
        self.t0 = time.time()
        self.can = dict(mode=0, br=500000, dbr=2000000)
        self.rx = self.tx = self.noack = 0
        self.uart = [0, 0, 0, 115200, "8N1"]
        self.tec = self.rec = 0
        self.wire = 0.0
        self.sched = {}
        self.comp = Companion(self._emit)
        threading.Thread(target=self._traffic, daemon=True).start()
        threading.Thread(target=self._scheduler, daemon=True).start()

    def connect(self, timeout=None): return True
    def disconnect(self): pass
    def provide(self, name, fn): self.handlers[name] = fn
    def unprovide(self, name): self.handlers.pop(name, None)
    def notify(self, name, *p): pass
    def us(self): return int((time.time() - self.t0) * 1e6) & 0xFFFFFFFF
    def loopback(self): return bool(self.can["mode"] & 4)

    def _emit(self, name, *a):
        fn = self.handlers.get(name)
        if fn:
            fn(*a)

    def _wire(self, ext, n):
        self.wire += ((67 if ext else 47) + 8 * n) * 1.1 * 1e7 / self.can["br"]

    def _frame(self, cid, data, ext=False, ts=None):
        self.rx += 1
        self._wire(ext, len(data))
        ts = self.us() if ts is None else ts
        return f"{ts & 0xFFFFFFFF},{cid:X},{1 if ext else 0},{bytes(data).hex().upper()}"

    # ---- demo traffic (not in companion mode, not in loopback)
    def _traffic(self):
        n = cnt = ramp = 0
        nxt = time.time()
        while True:
            nxt += 0.01
            time.sleep(max(0, nxt - time.time()))
            if COMPANION or self.loopback():
                continue
            n += 1
            batch = []
            cnt = (cnt + 1) & 0x0F
            d = bytearray([cnt | 0x20, 0, 0, 0x50, 0, 0, 0, 0])
            spd = int(5000 + 3000 * ((n % 400) / 400)) & 0xFFFF
            d[1], d[2] = spd & 0xFF, spd >> 8
            d[7] = crc8_j1850(d, 7)
            batch.append(self._frame(0x100, d, ts=self.us() + random.randint(-150, 150)))
            if n % 10 == 0:
                ramp = (ramp + 37) & 0xFFFF
                rpm = int(800 + 2200 * abs(((n / 10) % 60) - 30) / 30) * 4
                batch.append(self._frame(0x200, bytearray([ramp >> 8, ramp & 0xFF, rpm >> 8, rpm & 0xFF, 0x07, 0xD3, 0, 0])))
            if n % 50 == 0:
                page = (n // 50) % 2
                v = [0, 0x10, 0x30, 0xF4, 0xFF, 0, 0, 0] if page == 0 else [1, 0x78, 0x56, 0x34, 0x12, 0, 0, 0]
                batch.append(self._frame(0x18FF1000, bytearray(v), ext=True))
            self._emit("pb_can_rx", ";".join(batch))
            if n % 300 == 0:
                self._emit("pb_uart_rx", b"[target] heartbeat ok\r\n".hex().upper())
            if n % 900 == 450:
                self._emit("pb_uart_rx", b"ERROR: sensor timeout (code 7)\r\n".hex().upper())

    # ---- TX scheduler, emulated in loopback (frames come back with counter and CRC filled in)
    def _scheduler(self):
        while True:
            time.sleep(0.005)
            now_us = self.us()
            batch = []
            for s in list(self.sched.values()):
                if not s["running"]:
                    continue
                while ((now_us - s["next"]) & 0xFFFFFFFF) < 0x80000000:          # due
                    d = bytearray.fromhex(s["data"])
                    if s["cnt_mode"]:
                        if not s["freeze"]:
                            s["counter"] = (s["counter"] + 1) & 0xFF
                        c, i = s["counter"], s["cnt_byte"]
                        d[i] = (d[i] & 0xF0) | (c & 0xF) if s["cnt_mode"] == 1 else ((d[i] & 0x0F) | ((c & 0xF) << 4) if s["cnt_mode"] == 2 else c)
                    if s["crc_type"] == 1:
                        d[s["crc_byte"]] = crc8_j1850(d, s["crc_byte"])
                    s["sent"] += 1
                    self.tx += 1
                    self._wire(bool(s["flags"] & 1), len(d))
                    if self.loopback():
                        batch.append(self._frame(s["id"], d, ext=bool(s["flags"] & 1), ts=s["next"] + random.randint(-120, 120)))
                    s["next"] = (s["next"] + s["period"] * 1000) & 0xFFFFFFFF
            if batch:
                self._emit("pb_can_rx", ";".join(batch))

    def call(self, name, *p, timeout=10):
        time.sleep(0.004)
        c = self.comp
        if name == "pb_hello": return "PocketBench,0.2.3,fd=1,oneshot=0"
        if name == "pb_i2c_scan":
            time.sleep(0.2)
            return "" if c.sda_stuck else ("42" if COMPANION else "42,68")
        if name == "pb_i2c_cfg": return p[0]
        if name == "pb_i2c_xfer":
            addr, wr, rd, wait = p
            if c.sda_stuck: return "ERR:5"
            if addr != 0x42: return "ERR:2"
            b = bytes.fromhex(wr) if wr else b""
            ptr = c.write(b) if b else getattr(c, "ptr", 0)
            c.ptr = ptr
            time.sleep(wait / 1000)
            if c.meas_t and time.time() - c.meas_t >= 0.05:           # the Nano finishes within one loop pass
                c.regs[0x20:0x23] = b"\xC0\xFF\xEE"; c.meas_t = None
            return "OK:" + bytes(c.regs[(ptr + i) & 0xFF] for i in range(rd)).hex().upper()
        if name == "pb_i2c_dump":
            addr, start, count, one = p
            if c.sda_stuck: return f"ERR:5:{start}"
            if addr != 0x42: return f"ERR:2:{start}"
            time.sleep(0.004 * (count if one else 1))
            return "OK:" + bytes(c.regs[start:start + count]).hex().upper()
        if name == "pb_i2c_health":
            return "sda=0,scl=100,pu_sda=1,pu_scl=1" if c.sda_stuck else "sda=100,scl=100,pu_sda=1,pu_scl=1"
        if name == "pb_i2c_recover":
            was, c.sda_stuck = c.sda_stuck, False
            if was: c.regs[3], c.regs[4] = 0x06, 9
            return "OK:4" if was else "OK:0"
        if name == "pb_uart_cfg": self.uart[3] = p[0]; self.uart[4] = p[1]; return p[0]
        if name == "pb_uart_tx":
            self.uart[1] += len(p[0]) // 2
            if c.mode == "sink" and c.pb_baud_ok():
                c.sink(bytes.fromhex(p[0]))
            if c.mode == "echo" and c.pb_baud_ok():
                threading.Timer(0.03, lambda: self._emit("pb_uart_rx", p[0])).start()
            return len(p[0]) // 2
        if name == "pb_uart_stats": return ",".join(map(str, self.uart))
        if name == "pb_uart_autobaud":
            time.sleep(0.6)
            if not COMPANION: return "74880,98,22,400,13350,74901"
            actual = NRF_ACTUAL.get(c.baud, c.baud)
            meas = int(actual * (1 + random.uniform(-0.002, 0.002)))
            near = min(STANDARD, key=lambda r: abs(r - meas) / r)
            baud = near if abs(near - meas) / near <= 0.015 else meas
            return f"{baud},97,20,400,{int(1e9 / meas)},{meas}"
        if name == "pb_can_cfg": self.can.update(mode=p[0], br=p[1], dbr=p[2]); return "OK"
        if name == "pb_can_tx":
            self.tx += 1
            if not self.loopback() and COMPANION:            # nobody on J3: no ACK, cancelled after 250 ms
                self.noack += 1
                self.tec = 128
                threading.Timer(0.25, lambda: self._emit("pb_event", "can_noack")).start()
            return 0
        if name == "pb_can_status":
            cc = self.can
            hint = "noack" if self.tec >= 96 else ""
            return (f"{'passive' if self.tec >= 128 else 'active'},{self.tec},{self.rec},0,{self.rx},{self.tx},0,0,{self.noack},"
                    f"{hint},{cc['mode']},{cc['br']},{cc['dbr']},0,0,{int(self.wire) & 0xFFFFFFFF},{self.us()}")
        if name == "pb_can_clear": self.rx = self.tx = self.noack = 0; return 0
        if name == "pb_can_autobaud":
            time.sleep(1.0)
            return "best=500000;1000000:0:127;800000:0:127;500000:212:0;250000:0:96;125000:0:40;100000:0:12;50000:0:0;20000:0:0"
        if name == "pb_can_sched_set":
            slot, cid, flags, data, period, cnt_byte, cnt_mode, crc_type, crc_byte = p
            old = self.sched.get(slot, {})
            self.sched[slot] = dict(id=cid, flags=flags, data=data, period=period, cnt_byte=cnt_byte, cnt_mode=cnt_mode,
                                    crc_type=crc_type, crc_byte=crc_byte, running=old.get("running", False),
                                    freeze=old.get("freeze", False), sent=old.get("sent", 0), counter=old.get("counter", 0),
                                    next=old.get("next", 0))
            return "OK"
        if name == "pb_can_sched_ctl":
            slot, cmd = p
            for k in list(self.sched):
                if slot not in (-1, k):
                    continue
                s = self.sched[k]
                if cmd == 0: s["running"] = False
                if cmd == 1 and not s["running"]: s["running"] = True; s["next"] = (self.us() + 1000) & 0xFFFFFFFF
                if cmd == 2: del self.sched[k]
                if cmd == 3: s["freeze"] = True
                if cmd == 4: s["freeze"] = False
            return 0
        if name == "pb_can_sched_list":
            return ";".join(f"{k},{s['id']:x},{s['flags']},{s['period']},{int(s['running'])},{int(s['freeze'])},{s['sent']},0,{s['counter']}"
                            for k, s in sorted(self.sched.items()))
        if name == "pb_stream": return 1 if p[1] else 0
        if name == "pb_selftest":
            time.sleep(0.8)
            uart = "PASS" if c.mode == "echo" and self.uart[3] == 115200 else "FAIL:nothing received (fit jumper J2 TX-RX)"
            return f"uart={uart};i2c=PASS:42;can=PASS;"
        raise RpcError(f"method {name} not provided")


SIM = None
