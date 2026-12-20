#!/usr/bin/env python3
"""Pocket Bench regression runner.

Drives a running Pocket Bench app through the same socket API the dashboard uses, with the
Nano 33 BLE companion (dev/companion/Nano33_Companion) wired to J1 and J2, and prints a
pass/fail report (also saved as JSON and HTML).

    pip install "python-socketio[client]"
    python run_regression.py --url http://<board>:7000          # the URL your dashboard uses

Preconditions:
  * Pocket Bench v0.2 app running; companion flashed and wired (see the companion sketch header).
  * Nothing on J3, termination switch S2 ON (CAN checks use internal loopback, then one real no-ACK frame).
  * S1 OFF (the Nano has its own USB power).
Note: the CAN checks load dev/example.dbc, which replaces the DBC currently loaded on the board.
"""
import argparse
import html
import json
import os
import random
import statistics
import sys
import threading
import time

try:
    import socketio
except ImportError:
    sys.exit('Missing package: pip install "python-socketio[client]"')

HERE = os.path.dirname(os.path.abspath(__file__))
# Same content as dev/example.dbc, embedded so the script works wherever it is copied
EXAMPLE_DBC_TEXT = r"""VERSION ""

NS_ :

BS_:

BU_: COMPANION POCKETBENCH

BO_ 256 Alive_100: 8 COMPANION
 SG_ AliveCounter : 0|4@1+ (1,0) [0|15] "" POCKETBENCH
 SG_ Status : 4|4@1+ (1,0) [0|15] "" POCKETBENCH
 SG_ Speed : 8|16@1+ (0.01,0) [0|655.35] "km/h" POCKETBENCH
 SG_ Temperature : 24|8@1- (0.5,-10) [-74|53.5] "degC" POCKETBENCH
 SG_ Checksum : 56|8@1+ (1,0) [0|255] "" POCKETBENCH

BO_ 512 Ramp_200: 8 COMPANION
 SG_ Ramp : 7|16@0+ (1,0) [0|65535] "" POCKETBENCH
 SG_ EngineSpeed : 23|16@0+ (0.25,0) [0|16383.75] "rpm" POCKETBENCH
 SG_ Torque : 39|12@0- (0.1,0) [-204.8|204.7] "Nm" POCKETBENCH
 SG_ Gear : 43|4@0+ (1,0) [0|15] "" POCKETBENCH

BO_ 2566852608 Ext_Mux: 8 COMPANION
 SG_ Page M : 0|8@1+ (1,0) [0|255] "" POCKETBENCH
 SG_ Voltage m0 : 8|16@1+ (0.001,0) [0|65.535] "V" POCKETBENCH
 SG_ Current m0 : 24|16@1- (0.01,0) [-327.68|327.67] "A" POCKETBENCH
 SG_ SerialNo m1 : 8|32@1+ (1,0) [0|4294967295] "" POCKETBENCH

BO_ 768 Watch_300: 8 POCKETBENCH
 SG_ Counter : 0|4@1+ (1,0) [0|15] "" COMPANION
 SG_ Mode : 8|2@1+ (1,0) [0|3] "" COMPANION
 SG_ Crc : 56|8@1+ (1,0) [0|255] "" COMPANION

VAL_ 512 Gear 0 "Park" 1 "Reverse" 2 "Neutral" 3 "Drive" ;
VAL_ 256 Status 0 "Off" 1 "Init" 2 "Run" 3 "Fault" ;
VAL_ 768 Mode 0 "Idle" 1 "Normal" 2 "Test" ;
"""
COMPANION = 0x42
RATES = [9600, 57600, 74880, 230400, 460800, 921600]   # companion rate indices 0..5


def crc8_j1850(data, skip):
    crc = 0xFF
    for i, b in enumerate(data):
        if i == skip:
            continue
        crc ^= b
        for _ in range(8):
            crc = ((crc << 1) ^ 0x1D) & 0xFF if crc & 0x80 else (crc << 1) & 0xFF
    return crc ^ 0xFF


class CheckFailed(Exception):
    pass


class Skip(Exception):
    pass


def need(cond, msg):
    if not cond:
        raise CheckFailed(msg)


# ------------------------------------------------------------------ connection to the app
class Bench:
    def __init__(self, url):
        self.sio = socketio.Client(reconnection=False)
        self.res, self.rid = {}, 0
        self.lock = threading.Lock()
        self.uart = []            # (host_time, bytes)
        self.frames = []          # can_rx frames (dicts), with "rx_host"
        self.ids = None           # last can_ids push
        self.status = None        # last can_status push
        self.events = []          # (host_time, name)
        s = self.sio
        s.on("rpc_response", lambda m: self.res.__setitem__(m.get("rid"), m))
        s.on("uart_rx", lambda m: self.uart.append((time.time(), bytes.fromhex(m["hex"]))))
        s.on("can_rx", self._on_can)
        s.on("can_ids", lambda m: setattr(self, "ids", m))
        s.on("can_status", lambda m: setattr(self, "status", m))
        s.on("event", lambda m: self.events.append((time.time(), m.get("name"))))
        s.connect(url, wait_timeout=10)

    def _on_can(self, m):
        now = time.time()
        for f in m.get("frames", []):
            f["rx_host"] = now
            self.frames.append(f)

    def rpc(self, op, timeout=20, **args):
        with self.lock:
            self.rid += 1
            rid = self.rid
        self.sio.emit("rpc", {"rid": rid, "op": op, "args": args})
        t0 = time.time()
        while rid not in self.res:
            if time.time() - t0 > timeout:
                raise CheckFailed(f"{op}: no answer from the board within {timeout} s")
            time.sleep(0.01)
        m = self.res.pop(rid)
        if not m.get("ok"):
            raise CheckFailed(f"{op}: {m.get('error')}")
        return m["result"]

    # helpers
    def i2c(self, write="", read=0, wait=0):
        return self.rpc("i2c_xfer", addr=COMPANION, write=write, read=read, wait=wait)

    def companion_cmd(self, cmd, arg=None):
        if arg is not None:
            r = self.i2c(f"F1 {arg:02X}")
            need(r["ok"], f"companion did not accept argument: {r.get('error')}")
        r = self.i2c(f"F0 {cmd:02X}")
        need(r["ok"], f"companion did not accept command {cmd:02X}: {r.get('error')}")

    def uart_text(self, since):
        return b"".join(b for t, b in self.uart if t >= since).decode("latin-1")

    def frames_of(self, cid, since):
        return [f for f in self.frames if f["id"] == cid and f["rx_host"] >= since]


# ------------------------------------------------------------------ checks
CHECKS = []


def check(cid, name, needs=""):
    def deco(fn):
        CHECKS.append((cid, name, needs, fn))
        return fn
    return deco


@check("A1", "I²C scan finds the companion and WHO_AM_I reads B5")
def a1(b):
    r = b.rpc("i2c_scan")
    need(COMPANION in r["addrs"], f"0x42 not found (found {[hex(a) for a in r['addrs']]})")
    w = b.i2c("00", 3)
    need(w["ok"] and w["data"][:2] == "B5", f"WHO_AM_I = {w.get('data') or w.get('error')}")
    fw = int(w["data"][4:6], 16)
    note = "" if fw >= 3 else " - companion firmware is old: flash the new Nano33_Companion.ino"
    return f"devices {[hex(a) for a in r['addrs']]}, WHO_AM_I B5, companion firmware {fw}{note}"


@check("A2", "I²C write, then read back from scratch registers")
def a2(b):
    v = [random.randrange(256) for _ in range(4)]
    w = b.i2c("10 " + " ".join(f"{x:02X}" for x in v))
    need(w["ok"], f"write failed: {w.get('error')}")
    r = b.i2c("10", 4)
    need(r["ok"] and r["data"] == "".join(f"{x:02X}" for x in v), f"read back {r.get('data') or r.get('error')}")
    return f"wrote and read {r['data']}"


def wait_bytes(b, t0, n, timeout=3.0):
    deadline = time.time() + timeout
    got = b""
    while time.time() < deadline:
        got = b"".join(x for t, x in b.uart if t >= t0)
        if len(got) >= n:
            break
        time.sleep(0.05)
    return got


WIRING_HINT = ("Check the J2 wiring: J2 TX -> Nano D0 and J2 RX -> Nano D1 (crossed), plus GND. "
               "The Nano's USB serial monitor shows how many bytes it receives and sends.")


@check("A3a", "UART Pocket Bench → companion: 1000 bytes counted and checksummed by the companion")
def a3a(b):
    b.companion_cmd(0x05)
    b.rpc("uart_cfg", baud=115200, fmt="8N1")
    b.companion_cmd(0x07)                                   # sink mode, counters reset
    time.sleep(0.2)
    data = bytes(random.randrange(256) for _ in range(1000))
    b.rpc("uart_tx", hex=data.hex())
    time.sleep(0.4)
    r = b.i2c("30", 4)
    need(r["ok"], f"could not read the companion's counters: {r.get('error')}")
    c = bytes.fromhex(r["data"])
    count, xor, total = c[0] | c[1] << 8, c[2], c[3]
    exp_xor = 0
    for x in data:
        exp_xor ^= x
    b.companion_cmd(0x05)
    need(count > 0, "the companion received nothing. " + WIRING_HINT)
    need(count == len(data), f"the companion received {count} of {len(data)} bytes")
    need(xor == exp_xor and total == sum(data) & 0xFF, "byte count right but content differs (checksum mismatch)")
    return f"{count} bytes arrived intact (XOR {xor:02X}, sum {total:02X})"


@check("A3b", "UART companion → Pocket Bench: 512-byte pattern arrives intact")
def a3b(b):
    b.companion_cmd(0x05)
    b.rpc("uart_cfg", baud=115200, fmt="8N1")
    time.sleep(0.2)
    t0 = time.time()
    b.companion_cmd(0x06)
    expected = bytes((i * 13 + 7) & 0xFF for i in range(512))
    got = wait_bytes(b, t0, 512)
    need(len(got) > 0, "nothing arrived from the companion. " + WIRING_HINT)
    if got[:512] != expected:
        first = next((i for i in range(min(len(got), 512)) if got[i] != expected[i]), min(len(got), 512))
        st = b.rpc("uart_stats")
        raise CheckFailed(f"received {len(got)} of 512 bytes; first difference at byte {first} "
                          f"(MCU counted {st.get('rx')} received, {st.get('dropped')} dropped)")
    st = b.rpc("uart_stats")
    return f"512 bytes intact; Pocket Bench dropped {st['dropped']} on the way to Linux"


@check("A3c", "UART echo round trip: 64 bytes")
def a3c(b):
    b.companion_cmd(0x05)
    time.sleep(0.2)
    data = bytes(random.randrange(256) for _ in range(64))
    t0 = time.time()
    b.rpc("uart_tx", hex=data.hex())
    got = wait_bytes(b, t0, len(data))
    need(len(got) > 0, "nothing came back. " + WIRING_HINT)
    need(got[:len(data)] == data, f"received {len(got)} of {len(data)} bytes"
         + ("" if len(got) < len(data) else ", content differs"))
    return "64 bytes round-trip"


@check("A7", "Register explorer: two full dumps, only the counter (0x01) changes")
def a7(b):
    d1 = b.rpc("i2c_dump", addr=COMPANION, start=0, end=255)
    need(d1["ok"], f"dump failed at 0x{d1.get('at', 0):02X}: {d1.get('error')}")
    time.sleep(0.35)
    d2 = b.rpc("i2c_dump", addr=COMPANION, start=0, end=255)
    need(d2["ok"], f"second dump failed: {d2.get('error')}")
    x1, x2 = bytes.fromhex(d1["data"]), bytes.fromhex(d2["data"])
    need(len(x1) == 256 == len(x2), f"got {len(x1)} / {len(x2)} bytes")
    changed = [i for i in range(256) if x1[i] != x2[i]]
    need(changed == [1], f"changed registers: {[hex(i) for i in changed]} (expected only 0x01)")
    t0 = time.time()
    s = b.rpc("i2c_dump", addr=COMPANION, start=0, end=255, one_by_one=True, timeout=30)
    need(s["ok"] and bytes.fromhex(s["data"])[2:] == x2[2:], "one-register-at-a-time dump differs from burst dump")
    return f"256 registers, counter moved {x1[1]:02X}→{x2[1]:02X}; one-by-one dump {time.time() - t0:.1f} s"


@check("A8", "Write, wait, read: early read is 00 00 00, after 60 ms C0 FF EE")
def a8(b):
    early = b.i2c("20 01", 3, 0)
    need(early["ok"], f"early read failed: {early.get('error')}")
    need(early["data"] == "000000", f"early read returned {early['data']} (expected 000000: not ready)")
    late = b.i2c("20 01", 3, 60)
    need(late["ok"] and late["data"] == "C0FFEE", f"read after wait returned {late.get('data') or late.get('error')}")
    return "early 00 00 00, after wait C0 FF EE"


@check("A5", "I²C health detects SDA held low (companion fault)")
def a5(b):
    h = b.rpc("i2c_health")
    need(h["ok"], f"bus not healthy before the fault: {h['summary']}")
    b.companion_cmd(0x01)
    time.sleep(0.2)
    h = b.rpc("i2c_health")
    if not (h["sda"] < 90 and not h["ok"]):
        st = b.i2c("02", 3)                              # firmware, fault status, SCL edges
        why = "could not read the companion's fault status"
        if st["ok"]:
            fw, flags, edges = (int(st["data"][i:i + 2], 16) for i in (0, 2, 4))
            if fw < 3:
                why = "the companion runs old firmware: flash the new Nano33_Companion.ino (version 3)"
            elif flags == 0:
                why = "the companion never started the fault (command lost?)"
            elif flags & 0x10:
                why = "the companion could not find its I2C target peripheral to take over SDA - send me this message"
            elif not flags & 0x02:
                why = "the companion drove SDA but it stayed high - send me this message"
            elif flags & 0x04:
                why = (f"SDA was held, but {edges} SCL clocks released it within 0.2 s: something else used the bus "
                       "(close the dashboard's register explorer auto-refresh)")
            else:
                why = f"companion status {flags:02X}, {edges} SCL edges"
        raise CheckFailed(f"fault not detected: {h['summary']} - {why}")
    return f"SDA high {h['sda']}% of the time → \"{h['summary']}\""


@check("A6", "I²C recovery frees the bus; the device answers again")
def a6(b):
    r = b.rpc("i2c_recover")
    need(r["ok"], r["summary"])
    h = b.rpc("i2c_health")
    need(h["ok"], f"after recovery: {h['summary']}")
    time.sleep(0.2)
    w = b.i2c("00", 1)
    need(w["ok"] and w["data"] == "B5", f"WHO_AM_I after recovery: {w.get('data') or w.get('error')}")
    return r["summary"]


@check("A9", "UART auto-baud at 6 rates (companion switches, Pocket Bench detects)")
def a9(b):
    rows, bad = [], []
    for i, rate in enumerate(RATES):
        b.companion_cmd(0x02, i)
        time.sleep(0.3)
        r = b.rpc("uart_autobaud", apply=True, fmt="8N1", timeout=15)
        err = abs(r["baud"] - rate) / rate if r["baud"] else 1
        t0 = time.time()
        time.sleep(0.5)
        text_ok = f"PB-COMPANION {rate}" in b.uart_text(t0)
        diag = "" if r["baud"] else f" [{r['pulses']} pulses, {r['score']}% fit, shortest {r['shortest_ns']} ns]"
        rows.append(f"{rate}→{r['baud'] or 'none'}" + (f" (measured {r['measured']})" if r.get("measured") and r["measured"] != r["baud"] else "")
                    + diag + ("" if text_ok else " text unreadable"))
        if err > 0.03 or not text_ok:
            bad.append(rate)
    b.companion_cmd(0x05)
    b.rpc("uart_cfg", baud=115200, fmt="8N1")
    need(not bad, f"failed at {bad}: " + "; ".join(rows))
    return "; ".join(rows)


@check("A11", "UART boot log arrives with the ERROR and panic lines")
def a11(b):
    time.sleep(0.2)
    t0 = time.time()
    b.companion_cmd(0x03)
    time.sleep(0.8)
    text = b.uart_text(t0)
    need("ERROR: sensor timeout" in text, "ERROR line missing")
    need("panic" in text, "panic line missing")
    return f"{text.count(chr(10))} lines received; highlight them in the UART tab to check the UI part"


# ---- CAN in internal loopback (no second node needed)
LOOP = {}


def can_loopback_start(b):
    if "started" in LOOP:
        return
    b.rpc("can_cfg", bitrate=500000, loopback=True)
    b.rpc("can_clear")
    b.rpc("dbc_load", text=EXAMPLE_DBC_TEXT, name="example.dbc")
    b.rpc("sched_set", slot=7, name="regression_100", id=0x100, data="20 00 00 50 00 00 00 00", period=20,
          cnt_mode="low", cnt_byte=0, crc_type="j1850", crc_byte=7)
    t0 = time.time()
    b.rpc("sched_ctl", slot=7, cmd="start")
    time.sleep(3.2)
    LOOP.update(started=True, t0=t0 + 0.2)


@check("C1", "Scheduler timing: 0x100 every 20 ms, measured from MCU timestamps (loopback)")
def c1(b):
    can_loopback_start(b)
    fr = b.frames_of(0x100, LOOP["t0"])
    need(len(fr) >= 100, f"only {len(fr)} frames in 3 s (expected ~150)")
    d = [((y["t"] - x["t"]) % (1 << 32)) / 1000 for x, y in zip(fr, fr[1:])]
    mean, lo, hi = statistics.mean(d), min(d), max(d)
    LOOP["timing"] = (mean, lo, hi)
    need(abs(mean - 20) < 0.2, f"mean period {mean:.3f} ms")
    need(lo > 19 and hi < 21, f"period range {lo:.3f}–{hi:.3f} ms is outside ±1 ms")
    note = "within the ±0.5 ms target" if lo >= 19.5 and hi <= 20.5 else "outside the ±0.5 ms target, inside ±1 ms"
    return f"{len(fr)} frames, mean {mean:.3f} ms, range {lo:.3f}–{hi:.3f} ms ({note})"


@check("C2", "Alive counter +1 per frame and CRC-8 SAE J1850 correct on every frame")
def c2(b):
    can_loopback_start(b)
    fr = b.frames_of(0x100, LOOP["t0"])
    bad_crc = bad_cnt = 0
    prev = None
    for f in fr:
        d = bytes.fromhex(f["data"])
        if crc8_j1850(d, 7) != d[7]:
            bad_crc += 1
        c = d[0] & 0x0F
        if prev is not None and c != (prev + 1) & 0x0F:
            bad_cnt += 1
        prev = c
        if d[0] >> 4 != 2:
            raise CheckFailed("counter overwrote the high nibble of byte 0")
    need(bad_crc == 0, f"{bad_crc} of {len(fr)} frames with a wrong checksum")
    need(bad_cnt == 0, f"{bad_cnt} counter jumps in {len(fr)} frames")
    return f"{len(fr)} frames, counter and CRC correct"


@check("C3", "Freeze counter: counter stops, CRC stays valid; unfreeze resumes")
def c3(b):
    can_loopback_start(b)
    b.rpc("sched_ctl", slot=7, cmd="freeze")
    time.sleep(0.2)
    t0 = time.time()
    time.sleep(1.0)
    fr = b.frames_of(0x100, t0)
    need(len(fr) > 30, f"only {len(fr)} frames while frozen")
    counters = {bytes.fromhex(f["data"])[0] & 0x0F for f in fr}
    crc_ok = all(crc8_j1850(bytes.fromhex(f["data"]), 7) == bytes.fromhex(f["data"])[7] for f in fr)
    b.rpc("sched_ctl", slot=7, cmd="unfreeze")
    time.sleep(0.3)
    t1 = time.time()
    time.sleep(0.5)
    after = {bytes.fromhex(f["data"])[0] & 0x0F for f in b.frames_of(0x100, t1)}
    need(len(counters) == 1, f"counter took {len(counters)} values while frozen")
    need(crc_ok, "CRC wrong while frozen")
    need(len(after) > 1, "counter did not resume after unfreeze")
    return f"frozen at {counters.pop()}, CRC valid, resumed"


@check("C4", "Per-ID view: period ≈ 20 ms, only bytes 0 and 7 flagged as changing")
def c4(b):
    can_loopback_start(b)
    time.sleep(0.6)
    ids = (b.ids or {}).get("ids", [])
    row = next((r for r in ids if r["id"] == 0x100 and not r["ext"]), None)
    need(row is not None, "0x100 missing from the per-ID push")
    need(abs(row.get("period", 0) - 20) < 0.5, f"period {row.get('period')} ms")
    changing = [i for i, age in enumerate(row["chg"]) if age is not None and age < 1000]
    need(changing == [0, 7], f"bytes flagged as changing: {changing} (expected [0, 7])")
    return f"period {row['period']} ms ({row['pmin']}–{row['pmax']}), changing bytes {changing}"


@check("C5", "DBC decoding: counter, status label and checksum decoded from example.dbc")
def c5(b):
    can_loopback_start(b)
    seen, labels = set(), set()
    t_end = time.time() + 1.6
    while time.time() < t_end:
        sigs = {s["key"]: s for s in (b.ids or {}).get("signals", [])}
        if "Alive_100.AliveCounter" in sigs:
            seen.add(sigs["Alive_100.AliveCounter"]["value"])
        if "Alive_100.Status" in sigs:
            labels.add(sigs["Alive_100.Status"]["label"])
        time.sleep(0.25)
    need(len(seen) >= 3, f"AliveCounter values seen: {sorted(seen)}")
    need(labels == {"Run"}, f"Status labels: {labels} (expected Run)")
    s = b.rpc("dbc_series", keys=["Alive_100.AliveCounter"], since=0)
    need(len(s["series"].get("Alive_100.AliveCounter", [])) > 20, "signal history is empty")
    return f"AliveCounter took {len(seen)} values, Status = Run, history available for plots"


@check("C6", "Bus load is measured (loopback counts each frame twice)")
def c6(b):
    can_loopback_start(b)
    time.sleep(1.1)
    st = b.status or {}
    load = st.get("load")
    need(load is not None and load > 0.5, f"bus load {load}")
    one_frame_ms = 0.244                       # 8-byte standard frame at 500 kbit/s incl. ~10 % stuffing
    expected = 2 * one_frame_ms / 20 * 100
    return f"{load} % (expected ≈ {expected:.1f} % in loopback: TX and RX both counted)"


def can_loopback_stop(b):
    for f in (lambda: b.rpc("sched_ctl", slot=7, cmd="delete"),
              lambda: b.rpc("can_cfg", bitrate=500000, loopback=False),
              lambda: b.rpc("can_clear")):
        try:
            f()
        except Exception:
            pass
    LOOP.clear()


@check("A20", "No-ACK: a real frame with nobody on J3 is cancelled and reported", needs="S2 ON, nothing on J3")
def a20(b):
    can_loopback_stop(b)
    t0 = time.time()
    b.rpc("can_tx", id=0x5A5, data="01 02 03 04")
    time.sleep(1.2)
    ev = [n for t, n in b.events if t >= t0]
    need("can_noack" in ev, "no can_noack event within 1.2 s")
    st = b.rpc("can_status")
    need(st.get("noack", 0) >= 1, f"no-ACK counter {st.get('noack')}")
    return f"cancelled after 250 ms; hint '{st.get('hint')}', TEC {st.get('tec')}"


@check("A22", "Built-in self-test passes with the companion attached", needs="S2 ON, nothing on J3")
def a22(b):
    r = b.rpc("selftest", which="all", timeout=40)
    bad = {k: v["detail"] for k, v in r.items() if not v["pass"]}
    need(not bad, f"self-test failures: {bad}")
    return "UART (echo through the companion), I²C (0x42 found), CAN all pass"


# ------------------------------------------------------------------ report
def write_reports(rows, info, out_dir):
    os.makedirs(out_dir, exist_ok=True)
    stamp = time.strftime("%Y%m%d-%H%M%S")
    base = os.path.join(out_dir, f"regression_{stamp}")
    with open(base + ".json", "w", encoding="utf-8") as fh:
        json.dump({"info": info, "results": rows}, fh, indent=2)
    colour = {"PASS": "#1f9d5a", "FAIL": "#d93c41", "SKIP": "#8a939c"}
    trs = "".join(
        f"<tr><td>{html.escape(r['id'])}</td><td>{html.escape(r['name'])}</td>"
        f"<td style='color:{colour[r['status']]};font-weight:700'>{r['status']}</td>"
        f"<td>{html.escape(r['detail'])}</td><td style='text-align:right'>{r['seconds']:.1f}</td></tr>" for r in rows)
    n = {s: sum(r["status"] == s for r in rows) for s in colour}
    page = f"""<!doctype html><meta charset="utf-8"><title>Pocket Bench regression {stamp}</title>
<style>body{{font:15px system-ui,sans-serif;margin:24px;color:#1d2126}}table{{border-collapse:collapse;width:100%}}
td,th{{border-bottom:1px solid #d5dade;padding:6px 8px;text-align:left;vertical-align:top}}th{{color:#5d6670;font-weight:600}}</style>
<h1>Pocket Bench regression</h1>
<p>{html.escape(info['when'])} · firmware {html.escape(info['firmware'])} · {html.escape(info['url'])} ·
<b>{n['PASS']} passed, {n['FAIL']} failed, {n['SKIP']} skipped</b> in {info['seconds']:.0f} s</p>
<table><tr><th>ID</th><th>Check</th><th>Result</th><th>Details</th><th>s</th></tr>{trs}</table>"""
    with open(base + ".html", "w", encoding="utf-8") as fh:
        fh.write(page)
    return base


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--url", default="http://localhost:7000", help="dashboard URL (default %(default)s)")
    ap.add_argument("--only", nargs="*", help="run only these check IDs, e.g. A1 A9 C1")
    ap.add_argument("--skip-can", action="store_true", help="skip the CAN checks")
    ap.add_argument("--out", default=os.path.join(os.getcwd(), "regression_reports"), help="report folder")
    a = ap.parse_args()

    print(f"Connecting to {a.url} …")
    try:
        b = Bench(a.url)
    except Exception as e:
        sys.exit(f"Cannot connect to the dashboard at {a.url}: {e}")
    try:
        hello = b.rpc("hello")
    except CheckFailed as e:
        b.sio.disconnect()
        sys.exit(f"The dashboard is up, but the MCU sketch does not answer ({e}).\n"
                 "Check that the app built and started in App Lab (shield LEDs: red-green-blue sweep, then blue), "
                 "and that the dashboard shows the firmware version top right. Then run again.")
    print(f"Pocket Bench firmware {hello['fw']}, CAN FD {'yes' if hello.get('fd') else 'no'}\n")
    random.seed()
    rows, t_all = [], time.time()
    for cid, name, needs, fn in CHECKS:
        if a.only and cid not in a.only:
            continue
        t0 = time.time()
        status, detail = "PASS", ""
        try:
            if a.skip_can and cid[0] in "C" or (a.skip_can and cid in ("A20",)):
                raise Skip("CAN checks skipped (--skip-can)")
            detail = fn(b) or ""
        except Skip as e:
            status, detail = "SKIP", str(e)
        except CheckFailed as e:
            status, detail = "FAIL", str(e)
        except Exception as e:                      # a broken check must not stop the run
            status, detail = "FAIL", f"{type(e).__name__}: {e}"
        dt = time.time() - t0
        rows.append({"id": cid, "name": name, "status": status, "detail": detail, "seconds": round(dt, 2)})
        mark = {"PASS": "PASS", "FAIL": "FAIL", "SKIP": "skip"}[status]
        print(f"{mark:4}  {cid:4} {name}\n            {detail}")
    can_loopback_stop(b)
    try:
        b.rpc("uart_cfg", baud=115200, fmt="8N1")
    except Exception:
        pass
    total = time.time() - t_all
    info = {"when": time.strftime("%Y-%m-%d %H:%M:%S"), "firmware": hello["fw"], "url": a.url, "seconds": round(total, 1)}
    base = write_reports(rows, info, a.out)
    n_fail = sum(r["status"] == "FAIL" for r in rows)
    print(f"\n{sum(r['status'] == 'PASS' for r in rows)} passed, {n_fail} failed, "
          f"{sum(r['status'] == 'SKIP' for r in rows)} skipped in {total:.0f} s")
    print(f"Report: {base}.html  (and .json)")
    b.sio.disconnect()
    sys.exit(1 if n_fail else 0)


if __name__ == "__main__":
    main()
