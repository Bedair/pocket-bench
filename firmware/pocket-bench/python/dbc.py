# Pocket Bench - minimal DBC reader and signal decoder (no third-party packages).
#
# Supports what bring-up work needs: messages (BO_), signals (SG_) in Intel (@1) and Motorola (@0)
# byte order, signed/unsigned, factor/offset, min/max, unit, value tables (VAL_) and simple
# multiplexing (one multiplexor "M" per message, multiplexed signals "mN").
# Not supported (ignored): float signals (SIG_VALTYPE_), extended multiplexing (SG_MUL_VAL_).
import re

_BO = re.compile(r'^BO_\s+(\d+)\s+(\w+)\s*:\s*(\d+)\s+(\S+)')
_SG = re.compile(r'^\s*SG_\s+(\w+)\s*(M|m\d+)?\s*:\s*(\d+)\|(\d+)@([01])([+-])\s*'
                 r'\(\s*([^,]+?)\s*,\s*([^)]+?)\s*\)\s*\[\s*([^|]*?)\s*\|\s*([^\]]*?)\s*\]\s*"([^"]*)"')
_VAL = re.compile(r'^VAL_\s+(\d+)\s+(\w+)\s+(.*);')
_VAL_PAIR = re.compile(r'(-?\d+)\s+"([^"]*)"')


class Signal:
    __slots__ = ("name", "start", "length", "intel", "signed", "factor", "offset", "minimum", "maximum",
                 "unit", "mux", "mux_value", "values")

    def __init__(self, name, start, length, intel, signed, factor, offset, minimum, maximum, unit, mux):
        self.name, self.start, self.length = name, start, length
        self.intel, self.signed = intel, signed
        self.factor, self.offset, self.minimum, self.maximum, self.unit = factor, offset, minimum, maximum, unit
        self.mux = mux == "M"                                       # this signal is the multiplexor
        self.mux_value = int(mux[1:]) if mux and mux.startswith("m") else None
        self.values = {}                                           # raw value -> label (VAL_)

    def raw(self, data):
        """Raw integer from the frame bytes, or None if the signal lies outside the data."""
        n = len(data)
        if self.intel:
            if self.start + self.length > n * 8:
                return None
            v = (int.from_bytes(data, "little") >> self.start) & ((1 << self.length) - 1)
        else:
            # Motorola: start bit is the MSB in DBC "sawtooth" numbering; walk towards the LSB.
            bit, v = self.start, 0
            for _ in range(self.length):
                byte = bit // 8
                if byte >= n:
                    return None
                v = (v << 1) | ((data[byte] >> (bit % 8)) & 1)
                bit = bit + 15 if bit % 8 == 0 else bit - 1
        if self.signed and v & (1 << (self.length - 1)):
            v -= 1 << self.length
        return v

    def physical(self, raw):
        return raw * self.factor + self.offset


class Message:
    __slots__ = ("frame_id", "extended", "name", "length", "sender", "signals", "multiplexor")

    def __init__(self, frame_id, name, length, sender):
        self.extended = bool(frame_id & 0x80000000)
        self.frame_id = frame_id & 0x1FFFFFFF
        self.name, self.length, self.sender = name, length, sender
        self.signals = []
        self.multiplexor = None

    def decode(self, data):
        """[(signal, raw, physical, label)] for the signals present in this frame."""
        out = []
        mux_raw = self.multiplexor.raw(data) if self.multiplexor else None
        for s in self.signals:
            if s.mux_value is not None and s.mux_value != mux_raw:
                continue
            r = s.raw(data)
            if r is None:
                continue
            out.append((s, r, s.physical(r), s.values.get(r)))
        return out


class Database:
    def __init__(self):
        self.messages = {}                                         # (extended, id) -> Message
        self.warnings = []

    def get(self, frame_id, extended):
        return self.messages.get((bool(extended), frame_id))

    def signal_count(self):
        return sum(len(m.signals) for m in self.messages.values())


def _num(text, default=0.0):
    try:
        v = float(text)
        return int(v) if v.is_integer() and "." not in text and "e" not in text.lower() else v
    except ValueError:
        return default


def parse(text):
    """Parse DBC text into a Database. Unknown lines are skipped, bad lines become warnings."""
    db = Database()
    current = None
    by_numeric_id = {}
    for lineno, line in enumerate(text.splitlines(), 1):
        stripped = line.strip()
        if stripped.startswith("BO_ "):
            m = _BO.match(stripped)
            if not m:
                db.warnings.append(f"line {lineno}: unreadable message")
                current = None
                continue
            current = Message(int(m.group(1)), m.group(2), int(m.group(3)), m.group(4))
            db.messages[(current.extended, current.frame_id)] = current
            by_numeric_id[int(m.group(1))] = current
        elif stripped.startswith("SG_ "):
            m = _SG.match(stripped)
            if not m or current is None:
                db.warnings.append(f"line {lineno}: unreadable signal")
                continue
            name, mux, start, length, order, sign, factor, offset, mn, mx, unit = m.groups()
            s = Signal(name, int(start), int(length), order == "1", sign == "-", _num(factor, 1.0), _num(offset),
                       _num(mn), _num(mx), unit, mux)
            if s.length < 1 or s.length > 64:
                db.warnings.append(f"line {lineno}: signal {name} has length {s.length}")
                continue
            current.signals.append(s)
            if s.mux:
                current.multiplexor = s
        elif stripped.startswith("VAL_ "):
            m = _VAL.match(stripped)
            if not m:
                continue
            msg = by_numeric_id.get(int(m.group(1)))
            if not msg:
                continue
            for s in msg.signals:
                if s.name == m.group(2):
                    s.values = {int(k): v for k, v in _VAL_PAIR.findall(m.group(3))}
    return db
