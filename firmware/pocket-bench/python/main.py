# Pocket Bench - Linux side (runs on the UNO Q's Qualcomm MPU inside App Lab).
#
# Thin layer between the browser and the MCU sketch:
#   browser --socket.io "rpc" {rid, op, args}--> rpc() --Bridge.call("pb_*")--> sketch
#   sketch  --Bridge.notify("pb_can_rx" / "pb_uart_rx" / "pb_event")--> here --> browser
# It also keeps logs (CAN frames, UART bytes), per-ID CAN statistics and DBC signal decoding.
import csv
import io
import os
import threading
import time
from collections import deque

from arduino.app_utils import App, Bridge, Logger
from arduino.app_bricks.web_ui import WebUI
from fastapi.responses import PlainTextResponse

import dbc

log = Logger("pocket-bench")
ui = WebUI(assets_dir_path=os.environ.get("PB_ASSETS", "/app/assets"))   # PB_ASSETS: dev on a PC
DATA_DIR = os.environ.get("PB_DATA", os.path.join(os.path.dirname(os.path.abspath(__file__)), "data"))

CAN_LOG = deque(maxlen=20000)        # parsed frames, newest last
UART_LOG = deque(maxlen=4000)        # (host_time, direction, hex)
_pending_can = []                    # frames not yet pushed to the browser
_pending_lock = threading.Lock()
_bridge_lock = threading.Lock()      # one MCU call at a time
_clients = set()

FLAG_EXT, FLAG_FD, FLAG_BRS, FLAG_RTR, FLAG_ESI = 1, 2, 4, 8, 16
MODE_FD, MODE_LISTEN, MODE_LOOPBACK, MODE_ONESHOT = 1, 2, 4, 8
LEC_NAMES = {1: "stuff", 2: "form", 3: "ack", 4: "bit1", 5: "bit0", 6: "crc"}
HINTS = {
    "noise": "Receive errors but no valid frames: termination missing (switch S2 ON) or wrong bitrate.",
    "noack": "Nobody acknowledges our frames: no other node on the bus, or it runs another bitrate.",
    "busoff": "Bus-off: too many transmit errors. Check wiring, CAN_H/CAN_L swap and bitrate.",
    "errors": "Error counters are rising: check bitrate, termination and wiring.",
    "stale": "No new errors for 5 s. The counters are left over from an earlier no-ACK test (for example the "
             "self-test); they fall as frames are exchanged, or reset when the board is power-cycled.",
}
I2C_ERRORS = {"1": "data too long", "2": "NACK on address (no device?)", "3": "NACK on data",
              "4": "bus error", "5": "timeout (SDA/SCL stuck? pull-ups?)", "short": "device sent fewer bytes"}


def mcu(name, *args, timeout=5):
    with _bridge_lock:
        return Bridge.call(name, *args, timeout=timeout)


def clean_hex(s):
    s = "".join(ch for ch in str(s) if ch not in " :,-_\t\r\n")
    if s.lower().startswith("0x"):
        s = s[2:]
    int(s or "0", 16)                 # raises ValueError on bad characters
    if len(s) % 2:
        raise ValueError("odd number of hex digits")
    return s.upper()


def to_int(v):
    if isinstance(v, bool):
        return int(v)
    if isinstance(v, (int, float)):
        return int(v)
    v = str(v).strip()
    return int(v, 16) if v.lower().startswith("0x") else int(v)


def i2c_error(code):
    return I2C_ERRORS.get(str(code).split(":")[0], str(code))


# ---------------------------------------------------------------- parsers for MCU strings
def parse_can_batch(batch):
    now = time.time()
    frames = []
    for item in str(batch).split(";"):
        if not item:
            continue
        try:
            ts, cid, flags, data = item.split(",", 3)
            flags = int(flags)
            rtr_len = None
            if "r" in data:
                data, rtr_len = data.split("r", 1)
            frames.append({
                "host": round(now, 4), "t": int(ts), "id": int(cid, 16),          # t = MCU microseconds (wraps)
                "ext": bool(flags & FLAG_EXT), "fd": bool(flags & FLAG_FD), "brs": bool(flags & FLAG_BRS),
                "rtr": bool(flags & FLAG_RTR), "esi": bool(flags & FLAG_ESI),
                "len": int(rtr_len) if rtr_len is not None else len(data) // 2, "data": data,
            })
        except ValueError:
            log.warning(f"bad CAN record from MCU: {item!r}")
    return frames


_load_prev = None                    # (wire_x10us, now_us, errev) of the previous status


def parse_can_status(s):
    global _load_prev
    p = str(s).split(",")
    keys = ["state", "tec", "rec", "lec", "rx", "tx", "drop", "txerr", "noack", "hint", "mode", "br", "dbr",
            "inflight", "errev", "wire", "now"]
    d = dict(zip(keys, p))
    for k in keys:
        if k not in ("state", "hint") and k in d:
            d[k] = int(d[k] or 0)
    d["lec_names"] = [n for b, n in LEC_NAMES.items() if d.get("lec", 0) & (1 << b)]
    d["hint_text"] = HINTS.get(d.get("hint", ""), "")
    m = d.get("mode", 0)
    d["fd"], d["listen"], d["loopback"] = bool(m & MODE_FD), bool(m & MODE_LISTEN), bool(m & MODE_LOOPBACK)
    # Bus load = time frames spent on the wire / elapsed time, both measured on the MCU
    d["load"], d["err_rate"] = None, None
    if "wire" in d and "now" in d:
        cur = (d["wire"], d["now"], d.get("errev", 0))
        if _load_prev:
            dt = (cur[1] - _load_prev[1]) % (1 << 32)
            dw = (cur[0] - _load_prev[0]) % (1 << 32)
            if 50_000 < dt < 10_000_000:
                d["load"] = round(min(100.0, dw / 10 / dt * 100), 1)
                d["err_rate"] = round(max(0, cur[2] - _load_prev[2]) / (dt / 1e6), 1)
        _load_prev = cur
    return d


def parse_selftest(s):
    out = {}
    for part in str(s).split(";"):
        if "=" in part:
            bus, res = part.split("=", 1)
            status, _, detail = res.partition(":")
            out[bus] = {"pass": status == "PASS", "detail": detail}
    return out


# ---------------------------------------------------------------- per-ID CAN analysis
class IdStats:
    __slots__ = ("id", "ext", "fd", "brs", "rtr", "len", "data", "count", "last_t", "periods", "chg")

    def __init__(self, f):
        self.id, self.ext = f["id"], f["ext"]
        self.fd = self.brs = self.rtr = False
        self.len, self.data, self.count, self.last_t = 0, "", 0, None
        self.periods = deque(maxlen=100)          # microseconds between consecutive frames
        self.chg = []                             # host time each byte last changed (None = never)

    def add(self, f):
        if self.last_t is not None:
            self.periods.append((f["t"] - self.last_t) % (1 << 32))
        self.last_t = f["t"]
        self.count += 1
        self.fd, self.brs, self.rtr, self.len = f["fd"], f["brs"], f["rtr"], f["len"]
        new = f["data"]
        if len(self.chg) != len(new) // 2:
            self.chg = [None] * (len(new) // 2)
        elif self.data and new != self.data:
            for i in range(len(new) // 2):
                if new[2 * i:2 * i + 2] != self.data[2 * i:2 * i + 2]:
                    self.chg[i] = f["host"]
        self.data = new

    def snapshot(self, now):
        per = list(self.periods)
        row = {"key": ("x" if self.ext else "s") + str(self.id), "id": self.id, "ext": self.ext, "fd": self.fd,
               "brs": self.brs, "rtr": self.rtr, "len": self.len, "data": self.data, "count": self.count,
               "chg": [None if c is None else round((now - c) * 1000) for c in self.chg]}
        if per:
            row["period"] = round(sum(per) / len(per) / 1000, 2)        # ms
            row["pmin"] = round(min(per) / 1000, 2)
            row["pmax"] = round(max(per) / 1000, 2)
        return row


ID_STATS = {}
_stats_lock = threading.Lock()


# ---------------------------------------------------------------- DBC decoding
_db = None
_db_name = ""
LATEST = {}                          # signal key -> dict for the signals table
SERIES = {}                          # signal key -> deque[(host_time, value)]


def dbc_set(text, name):
    global _db, _db_name
    db = dbc.parse(text)
    if not db.messages:
        raise ValueError("no messages (BO_) found in this file")
    _db, _db_name = db, name
    LATEST.clear()
    SERIES.clear()
    return db


def dbc_decode(frames):
    if not _db:
        return
    for f in frames:
        msg = _db.get(f["id"], f["ext"])
        if not msg or f["rtr"]:
            continue
        data = bytes.fromhex(f["data"])
        for sig, raw, phys, label in msg.decode(data):
            key = f"{msg.name}.{sig.name}"
            LATEST[key] = {"key": key, "msg": msg.name, "sig": sig.name, "raw": raw, "value": round(phys, 6),
                           "unit": sig.unit, "label": label, "host": f["host"], "min": sig.minimum,
                           "max": sig.maximum}
            SERIES.setdefault(key, deque(maxlen=3000)).append((f["host"], phys))


def _dbc_restore():
    try:
        path = os.path.join(DATA_DIR, "last.dbc")
        if os.path.exists(path):
            name = "last.dbc"
            if os.path.exists(path + ".name"):
                with open(path + ".name") as fh:
                    name = fh.read().strip() or name
            with open(path, encoding="utf-8", errors="replace") as fh:
                dbc_set(fh.read(), name)
            log.info(f"restored DBC {name}")
    except Exception as e:
        log.warning(f"could not restore the last DBC: {e}")


# ---------------------------------------------------------------- notifications from the MCU
def on_can_rx(batch):
    frames = parse_can_batch(batch)
    CAN_LOG.extend(frames)
    with _stats_lock:
        for f in frames:
            k = ("x" if f["ext"] else "s") + str(f["id"])
            st = ID_STATS.get(k)
            if st is None:
                st = ID_STATS[k] = IdStats(f)
            st.add(f)
        dbc_decode(frames)
    with _pending_lock:
        _pending_can.extend(frames)


def on_uart_rx(hexstr):
    UART_LOG.append((time.time(), "rx", str(hexstr)))
    ui.send_message("uart_rx", {"host": time.time(), "hex": str(hexstr)})


def on_event(name):
    ui.send_message("event", {"name": str(name), "host": time.time()})


Bridge.provide("pb_can_rx", on_can_rx)
Bridge.provide("pb_uart_rx", on_uart_rx)
Bridge.provide("pb_event", on_event)


# ---------------------------------------------------------------- browser RPC: general
def op_hello(a):
    parts = str(mcu("pb_hello")).split(",")
    info = {"name": parts[0], "fw": parts[1] if len(parts) > 1 else "?"}
    for kv in parts[2:]:
        k, _, v = kv.partition("=")
        info[k] = v == "1"
    info["dbc"] = {"name": _db_name, "messages": len(_db.messages), "signals": _db.signal_count()} if _db else None
    return info


def op_stream(a):
    return {"on": int(mcu("pb_stream", str(a["bus"]), bool(a["on"]))) == 1}


def op_selftest(a):
    return parse_selftest(mcu("pb_selftest", str(a.get("which", "all")), timeout=15))


# ---------------------------------------------------------------- I2C
def op_i2c_scan(a):
    s = str(mcu("pb_i2c_scan"))
    return {"addrs": [int(x, 16) for x in s.split(",") if x]}


def op_i2c_xfer(a):
    addr = to_int(a["addr"])
    wr = clean_hex(a.get("write", ""))
    rd = to_int(a.get("read", 0) or 0)
    wait = to_int(a.get("wait", 0) or 0)
    if not 0 <= addr <= 0x7F:
        raise ValueError("address must be 0x00..0x7F")
    if not 0 <= rd <= 64 or len(wr) > 128:
        raise ValueError("max 64 bytes each way")
    if not 0 <= wait <= 2000:
        raise ValueError("wait must be 0..2000 ms")
    r = str(mcu("pb_i2c_xfer", addr, wr, rd, wait, timeout=5))
    if r.startswith("OK:"):
        return {"ok": True, "data": r[3:]}
    return {"ok": False, "error": i2c_error(r[4:])}


def op_i2c_cfg(a):
    return {"hz": int(mcu("pb_i2c_cfg", to_int(a["hz"])))}


def op_i2c_dump(a):
    """Read registers start..end (inclusive) in chunks of 64. Stops at the first error."""
    addr = to_int(a["addr"])
    start = to_int(a.get("start", 0))
    end = to_int(a.get("end", 255))
    one = 1 if a.get("one_by_one") else 0
    if not (0 <= addr <= 0x7F and 0 <= start <= end <= 255):
        raise ValueError("address 0x00..0x7F, registers 0x00..0xFF with start <= end")
    data, reg = "", start
    while reg <= end:
        n = min(64, end - reg + 1)
        r = str(mcu("pb_i2c_dump", addr, reg, n, one, timeout=8))
        if not r.startswith("OK:"):
            code, _, at = r[4:].rpartition(":")
            return {"ok": False, "start": start, "data": data, "error": i2c_error(code),
                    "at": int(at) if at.isdigit() else reg}
        data += r[3:]
        reg += n
    return {"ok": True, "start": start, "data": data}


def op_i2c_health(a):
    d = dict(kv.split("=") for kv in str(mcu("pb_i2c_health")).split(","))
    d = {k: int(v) for k, v in d.items()}
    problems = []
    if d["sda"] < 90:
        problems.append("SDA is held low: a target is stuck mid-transfer. Try Recover bus.")
    if d["scl"] < 90:
        problems.append("SCL is held low: a target is stretching the clock or shorted. Power-cycle the target.")
    if d["sda"] >= 90 and not d["pu_sda"]:
        problems.append("No pull-up found on SDA.")
    if d["scl"] >= 90 and not d["pu_scl"]:
        problems.append("No pull-up found on SCL.")
    d["ok"] = not problems
    d["summary"] = " ".join(problems) if problems else "Bus idle: SDA and SCL high, pull-ups present."
    return d


def op_i2c_recover(a):
    r = str(mcu("pb_i2c_recover"))
    if r.startswith("OK:"):
        n = int(r[3:])
        return {"ok": True, "clocks": n,
                "summary": f"Bus released after {n} clock pulse{'s' if n != 1 else ''} and a STOP."
                if n else "SDA was already free; sent a STOP and reset the I²C controller."}
    if r == "ERR:scl_low":
        return {"ok": False, "summary": "SCL is held low by a target, so it cannot be clocked free. "
                                        "Power-cycle the target (S1 off and on)."}
    return {"ok": False, "summary": "SDA is still low after 16 clock pulses. A target or a short holds it: "
                                    "check wiring, then power-cycle the target."}


# ---------------------------------------------------------------- UART
def op_uart_cfg(a):
    baud = to_int(a["baud"])
    if not 300 <= baud <= 3_000_000:
        raise ValueError("baud must be 300..3000000")
    return {"baud": int(mcu("pb_uart_cfg", baud, str(a.get("fmt", "8N1"))))}


def op_uart_tx(a):
    if "hex" in a:
        h = clean_hex(a["hex"])
    else:
        text = str(a.get("text", ""))
        eol = {"none": "", "lf": "\n", "cr": "\r", "crlf": "\r\n"}.get(a.get("eol", "none"), "")
        h = (text + eol).encode("utf-8").hex().upper()
    sent = 0
    for i in range(0, len(h), 200):                  # keep every Bridge message well under 256 bytes
        n = int(mcu("pb_uart_tx", h[i:i + 200]))
        if n < 0:
            raise ValueError("MCU rejected the data")
        sent += n
    UART_LOG.append((time.time(), "tx", h))
    return {"sent": sent}


def op_uart_stats(a):
    rx, tx, dropped, baud, fmt = str(mcu("pb_uart_stats")).split(",")
    return {"rx": int(rx), "tx": int(tx), "dropped": int(dropped), "baud": int(baud), "fmt": fmt}


def op_uart_autobaud(a):
    p = str(mcu("pb_uart_autobaud", timeout=6)).split(",")
    baud, score, ones, pulses, shortest_ns, measured = (int(x) for x in (p + ["0"] * 6)[:6])
    res = {"baud": baud, "score": score, "pulses": pulses, "shortest_ns": shortest_ns, "measured": measured}
    if pulses < 20:
        res["summary"] = "Not enough traffic on RX. Make the target send something (reset it, or press a key)."
    elif not baud:
        res["summary"] = f"Edges seen ({pulses}), but no UART timing fits. Is this really a UART line?"
    else:
        res["summary"] = (f"Detected {baud} baud" + (f" (measured {measured})" if measured and measured != baud else "")
                          + f", {score}% of pulses fit.")
        if a.get("apply"):
            mcu("pb_uart_cfg", baud, str(a.get("fmt", "8N1")))
            res["applied"] = True
    return res


# ---------------------------------------------------------------- CAN
def op_can_cfg(a):
    mode = (MODE_FD if a.get("fd") else 0) | (MODE_LISTEN if a.get("listen") else 0) | \
           (MODE_LOOPBACK if a.get("loopback") else 0) | (MODE_ONESHOT if a.get("oneshot") else 0)
    fid = to_int(a.get("filter_id", 0) or 0)
    fmask = to_int(a.get("filter_mask", 0) or 0)
    r = str(mcu("pb_can_cfg", mode, to_int(a.get("bitrate", 500000)), to_int(a.get("data_bitrate", 2000000)),
                fid, fmask, 1 if a.get("filter_ext") else 0))
    if r != "OK":
        raise ValueError(f"CAN config failed: {r}")
    return {"ok": True}


def can_flags(a):
    return (FLAG_EXT if a.get("ext") else 0) | (FLAG_FD if a.get("fd") else 0) | \
           (FLAG_BRS if a.get("brs") else 0) | (FLAG_RTR if a.get("rtr") else 0)


def op_can_tx(a):
    r = int(mcu("pb_can_tx", to_int(a["id"]), can_flags(a), clean_hex(a.get("data", ""))))
    errors = {-16: "busy: TX buffers full, or nobody acknowledges the frames",
              -22: "invalid frame (id, length or data)", -95: "enable CAN FD mode first"}
    if r != 0:
        raise ValueError(errors.get(r, f"send failed ({r})"))
    return {"ok": True}


def op_can_status(a):
    return parse_can_status(mcu("pb_can_status"))


def op_can_clear(a):
    mcu("pb_can_clear")
    CAN_LOG.clear()
    with _stats_lock:
        ID_STATS.clear()
        LATEST.clear()
        SERIES.clear()
    return {"ok": True}


def op_can_autobaud(a):
    s = str(mcu("pb_can_autobaud", timeout=15))
    parts = s.split(";")
    best = int(parts[0].split("=")[1])
    scan = []
    for p in parts[1:]:
        br, frames, rec = p.split(":")
        scan.append({"bitrate": int(br), "frames": None if frames == "x" else int(frames),
                     "rec": None if rec == "x" else int(rec)})
    return {"best": best, "scan": scan}


# ---- TX scheduler (definitions are mirrored here so the UI can show and edit them)
SCHED = {}                           # slot -> definition dict
CNT_MODES = {"off": 0, "low": 1, "high": 2, "byte": 3}
CRC_TYPES = {"none": 0, "j1850": 1, "xor": 2, "sum": 3}
SCHED_ERRORS = {"ERR:slot": "slot must be 0..7", "ERR:period": "period must be 1..60000 ms",
                "ERR:fd_mode_off": "enable CAN FD mode first", "ERR:frame": "invalid frame (id, length or data)",
                "ERR:counter_byte": "counter byte is outside the frame",
                "ERR:crc_byte": "checksum byte is outside the frame",
                "ERR:counter_is_crc": "counter and checksum cannot use the same byte"}


def op_sched_set(a):
    slot = to_int(a["slot"])
    d = {"slot": slot, "id": to_int(a["id"]), "ext": bool(a.get("ext")), "fd": bool(a.get("fd")),
         "brs": bool(a.get("brs")), "data": clean_hex(a.get("data", "")), "period": to_int(a.get("period", 100)),
         "cnt_mode": str(a.get("cnt_mode", "off")), "cnt_byte": to_int(a.get("cnt_byte", -1)),
         "crc_type": str(a.get("crc_type", "none")), "crc_byte": to_int(a.get("crc_byte", -1)),
         "name": str(a.get("name", ""))[:40]}
    if d["cnt_mode"] not in CNT_MODES or d["crc_type"] not in CRC_TYPES:
        raise ValueError("unknown counter or checksum type")
    n = len(d["data"]) // 2
    if d["cnt_mode"] != "off" and not 0 <= d["cnt_byte"] < n:
        raise ValueError(f"counter byte must be 0..{n - 1} for a {n}-byte frame")
    if d["crc_type"] != "none" and not 0 <= d["crc_byte"] < n:
        raise ValueError(f"checksum byte must be 0..{n - 1} for a {n}-byte frame")
    if d["cnt_mode"] != "off" and d["crc_type"] != "none" and d["cnt_byte"] == d["crc_byte"]:
        raise ValueError("counter and checksum cannot use the same byte")
    r = str(mcu("pb_can_sched_set", slot, d["id"], can_flags(d), d["data"], d["period"],
                d["cnt_byte"] if d["cnt_mode"] != "off" else -1, CNT_MODES[d["cnt_mode"]],
                CRC_TYPES[d["crc_type"]], d["crc_byte"] if d["crc_type"] != "none" else -1))
    if r != "OK":
        raise ValueError(SCHED_ERRORS.get(r, r))
    SCHED[slot] = d
    return {"ok": True}


def op_sched_ctl(a):
    cmds = {"stop": 0, "start": 1, "delete": 2, "freeze": 3, "unfreeze": 4}
    slot = to_int(a.get("slot", -1))
    cmd = cmds[str(a["cmd"])]
    if int(mcu("pb_can_sched_ctl", slot, cmd)) != 0:
        raise ValueError("unknown slot")
    if cmd == 2:
        SCHED.pop(slot, None)
    return {"ok": True}


def op_sched_list(a):
    rows = []
    s = str(mcu("pb_can_sched_list"))
    for item in filter(None, s.split(";")):
        slot, cid, flags, period, running, freeze, sent, skipped, counter = item.split(",")
        slot = int(slot)
        d = dict(SCHED.get(slot, {"slot": slot, "id": int(cid, 16), "data": "", "period": int(period),
                                  "cnt_mode": "off", "crc_type": "none", "name": ""}))
        d.update({"running": running == "1", "freeze": freeze == "1", "sent": int(sent), "skipped": int(skipped),
                  "counter": int(counter), "ext": bool(int(flags) & FLAG_EXT), "fd": bool(int(flags) & FLAG_FD)})
        rows.append(d)
    return {"slots": rows}


# ---- DBC
def op_dbc_load(a):
    text, name = str(a.get("text", "")), str(a.get("name", "upload.dbc"))[:80]
    if len(text) > 5_000_000:
        raise ValueError("DBC file is larger than 5 MB")
    with _stats_lock:
        db = dbc_set(text, name)
    try:
        os.makedirs(DATA_DIR, exist_ok=True)
        with open(os.path.join(DATA_DIR, "last.dbc"), "w", encoding="utf-8") as fh:
            fh.write(text)
        with open(os.path.join(DATA_DIR, "last.dbc.name"), "w") as fh:
            fh.write(name)
    except OSError as e:
        log.warning(f"could not save the DBC for next start: {e}")
    return {"name": name, "messages": len(db.messages), "signals": db.signal_count(), "warnings": db.warnings[:20]}


def op_dbc_clear(a):
    global _db, _db_name
    with _stats_lock:
        _db, _db_name = None, ""
        LATEST.clear()
        SERIES.clear()
    for f in ("last.dbc", "last.dbc.name"):
        try:
            os.remove(os.path.join(DATA_DIR, f))
        except OSError:
            pass
    return {"ok": True}


def op_dbc_series(a):
    """Points newer than `since` (host seconds) for up to 6 signals, at most 400 points each."""
    since = float(a.get("since", 0))
    out = {}
    with _stats_lock:
        for key in list(a.get("keys", []))[:6]:
            pts = [(t, v) for t, v in SERIES.get(key, ()) if t > since]
            step = max(1, len(pts) // 400)
            out[key] = [[round(t, 4), v] for t, v in pts[::step]]
    return {"series": out, "now": time.time()}


OPS = {
    "hello": op_hello, "stream": op_stream, "selftest": op_selftest,
    "i2c_scan": op_i2c_scan, "i2c_xfer": op_i2c_xfer, "i2c_cfg": op_i2c_cfg, "i2c_dump": op_i2c_dump,
    "i2c_health": op_i2c_health, "i2c_recover": op_i2c_recover,
    "uart_cfg": op_uart_cfg, "uart_tx": op_uart_tx, "uart_stats": op_uart_stats, "uart_autobaud": op_uart_autobaud,
    "can_cfg": op_can_cfg, "can_tx": op_can_tx, "can_status": op_can_status, "can_clear": op_can_clear,
    "can_autobaud": op_can_autobaud,
    "sched_set": op_sched_set, "sched_ctl": op_sched_ctl, "sched_list": op_sched_list,
    "dbc_load": op_dbc_load, "dbc_clear": op_dbc_clear, "dbc_series": op_dbc_series,
}


def on_rpc(sid, data):
    data = data or {}
    rid, op, args = data.get("rid"), data.get("op"), data.get("args") or {}
    try:
        if op not in OPS:
            raise ValueError(f"unknown op {op!r}")
        return {"rid": rid, "ok": True, "result": OPS[op](args)}
    except TimeoutError:
        return {"rid": rid, "ok": False, "error": "MCU did not answer (is the sketch running?)"}
    except (KeyError, ValueError, TypeError) as e:
        return {"rid": rid, "ok": False, "error": str(e)}
    except Exception as e:                            # keep the UI alive whatever happens
        log.exception(f"rpc {op} failed")
        return {"rid": rid, "ok": False, "error": f"{type(e).__name__}: {e}"}


ui.on_message("rpc", on_rpc)
ui.on_connect(lambda sid: _clients.add(sid))
ui.on_disconnect(lambda sid: _clients.discard(sid))


# ---------------------------------------------------------------- downloads
def can_log_csv():
    buf = io.StringIO()
    w = csv.writer(buf)
    w.writerow(["host_time", "mcu_us", "id_hex", "ext", "fd", "brs", "rtr", "len", "data_hex"])
    for f in list(CAN_LOG):
        w.writerow([f"{f['host']:.4f}", f["t"], f"{f['id']:X}", int(f["ext"]), int(f["fd"]), int(f["brs"]),
                    int(f["rtr"]), f["len"], f["data"]])
    return PlainTextResponse(buf.getvalue(), media_type="text/csv",
                             headers={"Content-Disposition": "attachment; filename=pocket_bench_can.csv"})


def uart_log_txt():
    lines = [f"{t:.3f} {d} {h}" for t, d, h in list(UART_LOG)]
    return PlainTextResponse("\n".join(lines) + "\n",
                             headers={"Content-Disposition": "attachment; filename=pocket_bench_uart.txt"})


def signals_csv():
    buf = io.StringIO()
    w = csv.writer(buf)
    w.writerow(["host_time", "signal", "value"])
    with _stats_lock:
        rows = [(t, k, v) for k, pts in SERIES.items() for t, v in pts]
    for t, k, v in sorted(rows):
        w.writerow([f"{t:.4f}", k, v])
    return PlainTextResponse(buf.getvalue(), media_type="text/csv",
                             headers={"Content-Disposition": "attachment; filename=pocket_bench_signals.csv"})


ui.expose_api("GET", "/api/can_log.csv", can_log_csv)
ui.expose_api("GET", "/api/uart_log.txt", uart_log_txt)
ui.expose_api("GET", "/api/signals.csv", signals_csv)


# ---------------------------------------------------------------- background loop
_last_status = 0.0
_last_ids = 0.0


def loop():
    # An exception escaping user_loop stops the whole app, so nothing may leave this function.
    try:
        _loop_once()
    except Exception:
        log.exception("background loop error")
        time.sleep(1)


def _loop_once():
    global _last_status, _last_ids
    time.sleep(0.1)
    with _pending_lock:
        frames = _pending_can[-300:]                  # never flood the browser
        skipped = len(_pending_can) - len(frames)
        _pending_can.clear()
    if frames:
        ui.send_message("can_rx", {"frames": frames, "skipped": skipped})
    now = time.time()
    if not _clients:
        return
    if now - _last_ids > 0.5:
        _last_ids = now
        with _stats_lock:
            ids = [s.snapshot(now) for s in ID_STATS.values()]
            sigs = list(LATEST.values())
        ui.send_message("can_ids", {"ids": ids, "signals": sigs, "now": now})
    if now - _last_status > 0.5:
        _last_status = now
        try:
            ui.send_message("can_status", parse_can_status(mcu("pb_can_status", timeout=2)))
        except Exception as e:                        # MCU busy (autobaud / self-test) or not flashed
            log.debug(f"status poll skipped: {e}")


_dbc_restore()
App.run(user_loop=loop)
