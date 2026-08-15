# Phase 0 / task 0.2 — I²C peripheral mode (THE gate)

Two sketches, two different boards:

- `pocket-bench-peripheral.ino` — runs on the UNO Q (STM32U585 side).
  This is the live copy currently deployed to `~/ArduinoApps/pocket-bench`
  on the board; mirrored here for the repo.
- `master-test/master-test.ino` — runs on **any second Arduino board**
  (classic Arduino IDE, not App Lab) acting as the I²C master/controller
  for this one test. Not part of the Pocket Bench product — throwaway
  bring-up jig.

## Wiring (bus A, flying leads, no PCB)

Second board used: **Arduino Nano 33 BLE**. Board core: install
"Arduino Mbed OS Nano Boards" in Arduino IDE, select "Arduino Nano 33
BLE".

| UNO Q (STM32U585) | Nano 33 BLE |
|---|---|
| D20 (PB11, SDA) | A4 (SDA) |
| D21 (PB10, SCL) | A5 (SCL) |
| GND | GND |

Just three wires, no pull-up resistors needed: the Nano 33 BLE is
**3.3V-only** (not 5V tolerant) — an exact logic-level match for the
STM32U585 side, no level translation of any kind required — and its
A4/A5 pins have internal pull-ups enabled by default for I2C use.

(Both PB10 and PB11 are also confirmed **FT, 5V-tolerant**, per the
STM32U585 datasheet (DS13086 Rev 10, Table 27) — noted for the record
in case a 5V-logic board is used here later, but not needed for this
particular pairing.)

## Expected result

The master writes `0xA5`, then reads back and should see `0xA5` — proof
the STM32U585 is answering both writes and reads as an I²C peripheral,
not just detected on the bus.
