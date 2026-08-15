# Phase 0 Findings — 0.2 I²C peripheral mode (THE gate)

Date: 2026-08-15
Board: Arduino UNO Q (`arduino,imola`), App Lab 0.10.0
Second board: Arduino Nano 33 BLE Sense (nRF52840, mbed core)

## Question

Does the Arduino-on-Zephyr stack expose hardware I²C peripheral (slave)
mode on the STM32U585 — register at a fixed address, respond to reads
from a second board? Per `docs/build-plan.md`, this is THE gate: if it
fails at the Arduino API level, drop to Zephyr driver APIs; if it fails
there too, the product pivots.

## Setup

- UNO Q: `firmware/phase0-0.2-i2c-peripheral/pocket-bench-peripheral.ino`
  deployed to the on-device `Pocket-Bench` app
  (`~/ArduinoApps/pocket-bench`). `Wire.begin(0x42)` on bus A (I2C2,
  `Wire` — devicetree `i2cs = <&i2c2>, <&i2c4>, <&i2c3>;`, index 0),
  `onReceive`/`onRequest` implement a 1-byte read/write "register".
- Second board: Nano 33 BLE Sense running
  `firmware/phase0-0.2-i2c-peripheral/master-test/master-test.ino`
  (standard Arduino Wire API, master mode) via the normal Arduino IDE
  — no App Lab involved on this side.
- Wiring: normal Arduino-compatible header pins on both boards (not
  the UNO Q's separate JSPI/JMISC high-speed connector) — UNO Q
  **D20 (PB11, SDA) → Nano A4 (SDA)**, **D21 (PB10, SCL) → Nano A5
  (SCL)**, **GND → GND**. Three wires, no external pull-ups: the Nano
  33 BLE (Sense) is 3.3V-only (not 5V tolerant), an exact logic-level
  match for the STM32U585 side, and its A4/A5 pins have internal
  pull-ups enabled by default for I2C use. (PB10/PB11 are separately
  confirmed FT/5V-tolerant in the STM32U585 datasheet — DS13086 Rev
  10, Table 27 — noted for the record, not needed for this pairing.)

## Result

**PASS.** Confirmed at the Arduino API level — no need to drop to raw
Zephyr driver code.

## Evidence

Nano 33 BLE Sense Serial Monitor, repeating cleanly every ~1.5s with
no errors or mismatches (user-confirmed sustained, not a one-off):

```
18:23:32.598 -> Write 0xA5 -> endTransmission() = 0 (OK)
18:23:32.705 -> Read back: 0xA5  ROUND-TRIP OK
```

`endTransmission() == 0` confirms the peripheral ACKed the address and
the write; the read-back matching the written value confirms the
STM32U585's `onRequest` handler actually ran and returned live state
(not a fixed/stuck value) — a real bidirectional round-trip, not just
bus presence.

Supporting evidence the API itself is a genuine implementation (not a
stub), read directly from the board's installed library source before
this test — see [[app_lab_ground_truth]]:
`~/.arduino15/packages/arduino/hardware/zephyr/0.90.0/libraries/Wire/Wire.cpp`
shows `begin(uint8_t address)` calling Zephyr's real
`i2c_target_register()`, with a full `i2c_target_callbacks` set
(`write_requested`, `write_received`, `read_requested`,
`read_processed`, `stop`) wired to ring buffers backing
`onReceive`/`onRequest`/`write()`/`available()`.

## Gotchas found

- None new beyond what's already logged in `phase0-0.1.md` (App Lab
  storage location, `app start` vs `app restart`, `monitor` over
  non-interactive SSH). MCU-side `Monitor.println` output in the
  peripheral sketch was not checked this round — the master board's
  Serial output was the authoritative signal, and is arguably the
  more meaningful one anyway (it's what a real external device would
  see).

## Consequence for the plan

**THE gate is cleared.** The Arduino-on-Zephyr stack exposes real I²C
peripheral (slave) mode on the STM32U585 at the Arduino `Wire` API
level — the best-case outcome in the build plan's fallback ladder (no
drop to Zephyr driver APIs needed, no product pivot). Bus A (D20/D21,
`Wire`/I2C2) and bus B (A4/A5, `Wire2`/I2C3) are both confirmed mapped
correctly per the board's devicetree overlay (see `phase0-0.1.md`) —
bus B is not yet tested with real hardware but uses the identical API.

Phase 0's other exit-criteria item, 0.5 (Linux↔STM32 IPC / config
blob without reflash), is unblocked and next in priority per the build
plan's ordering, ahead of 0.3 (I²C controller mode, expected easy) and
0.4/0.6.
