# Pocket Bench Shield — Schematic Build Guide

Use alongside `BOM.md`. This gives WIRING INTENT (which pin function
connects to which net) using each part's documented pin NAMES. Pin
NUMBERS are not given here — Fusion's own imported symbol carries the
correct numbers from the manufacturer; re-typing them by hand from a
guide risks a transcription error the symbol import can't make.

## Net naming convention

Match `CLAUDE.md`'s pin map exactly so schematic, firmware, and docs
never drift apart the way the connector-type documentation once did:

- MCU-side signal nets: `D0`, `D1`, `D4`, `D5`, `D10`–`D13`, `D20`, `D21`,
  `A0`, `A4`, `A5`, `D2`, `D3`, `D6`, `D7` (matches the UNO header pin,
  not the STM32 peripheral name)
- Power: `5V`, `3V3`, `VTARGET`, `GND`
- Bus-side (target-facing, post-translation) nets: `I2C_SDA_TGT`,
  `I2C_SCL_TGT`, `UART_TX_TGT`, `UART_RX_TGT`, `CAN_H`, `CAN_L`
- Control: `VTARGET_SEL0`, `VTARGET_SEL1` (mux select, 2 lines for 4
  presets), `VTARGET_EN` (firmware-side enable, ANDed with the physical
  switch if U7 is populated), `CAN_TERM_EN`, `SPI_DIR_MAIN`,
  `SPI_DIR_MISO` (routed, DNP — SPI translator not yet selected)

## Build order

### 1. Place the fixed-function ICs (confirms library coverage first)

Search and drop, in this order: TCAN1044ADRQ1, PCA9306DCUR,
SN74AXC2T45DCUR, TPS63020DSJR, 74HC4051PW118, TS5A23157DBVR,
USBLC6-2SC6 ×4. If any search comes back empty, note it and keep going —
don't stop to build a custom symbol yet, finish placing everything
findable first so you know the real gap size.

### 2. Power and ground

- `5V` from the UNO header's 5V pin → TPS63020 VIN, and to one side of
  every bulk/decoupling cap.
- `3V3` from the UNO header's 3V3 pin → PCA9306 VREF1 (MCU side),
  SN74AXC2T45 VCCA (MCU side), 74HC4051 VCC, TS5A23157 VCC, logic
  supply pins generally.
- `VTARGET` — TPS63020's regulated output → PCA9306 VREF2 (target side),
  SN74AXC2T45 VCCB (target side). **Not** to TCAN1044 (CAN needs no
  VTARGET reference — see the protection-design writeup).
- `GND` — star it back to one point near the UNO header's ground pin;
  don't daisy-chain ground through the ICs.

### 3. I²C (U2 — PCA9306)

- SCL1/SDA1 (MCU side, VREF1) → `D20`, `D21`
- SCL2/SDA2 (target side, VREF2) → J1 (I²C terminal block) →
  `I2C_SCL_TGT`, `I2C_SDA_TGT`
- EN → tie to `3V3` (always enabled; VTARGET's own gate is the real
  safety interlock, not this pin)
- Switched pull-ups: two 4.7k resistors from `I2C_SCL_TGT`/`I2C_SDA_TGT`
  up to `VTARGET`, each in series with a GPIO-controlled switch (or a
  populate/DNP jumper if you'd rather set this at assembly, not runtime)

### 4. UART (U3 — SN74AXC2T45)

- **DIR → tie fixed to VCCA (`3V3`).** Not a GPIO — see the finding
  above. This is a deliberate simplification, not an oversight.
- Bit 1: A1 = `D0` (MCU TX out), B1 = J2 pin → `UART_TX_TGT`
- Bit 2: A2 = J2 pin → `UART_RX_TGT` side (target's TX), B2 = `D1` (MCU
  RX in) — **note the crossing**: bit 2's "A" side is the target, not
  the MCU, which is what makes the fixed DIR produce the correct
  opposite-direction result on this channel. Double check this against
  the datasheet's logic diagram before routing, not just this note.
- VCCA = `3V3`, VCCB = `VTARGET`

### 5. CAN FD (U1 — TCAN1044A)

- TXD/RXD → `D4`/`D5` directly (TTL, no translation needed)
- CANH/CANL → J3 (CAN terminal block) → `CAN_H`/`CAN_L`
- VCC → `5V` (check datasheet supply range — likely 5V, not VTARGET;
  confirm before wiring, since this transceiver is NOT translated
  through VTARGET the way I²C/UART are)
- Termination: U6 (TS5A23157) gates a 120Ω resistor across CAN_H/CAN_L,
  one channel used, control = `CAN_TERM_EN`

### 6. VTARGET generation (U4 — TPS63020, U5 — 74HC4051)

- TPS63020: VIN = `5V`, VOUT = `VTARGET`, FB → mux common (Y) output
- 74HC4051: four of its eight channels wired to four fixed resistor
  dividers (one per preset: 1.8/2.5/3.3/5.0V), common output → TPS63020
  FB, select lines = `VTARGET_SEL0`/`VTARGET_SEL1`
- EN (TPS63020) → through the physical write-enable switch SW1, and
  optionally ANDed with `VTARGET_EN` via U7 if populated. **Firmware
  alone must never be able to close this path — verify SW1 sits in
  series with EN, not in parallel with a firmware-controlled path.**

### 7. TVS placement

One USBLC6-2SC6 per bus, placed between each terminal block and its
translator — as close to the terminal block as layout allows, protecting
the translator from whatever gets connected to the target.

### 8. Status LEDs

Four LEDs + series resistors, driven from spare MCU GPIO (`D8`, `D9`,
plus two more — confirm against the current free-pin list in
`CLAUDE.md` before assigning, since it may have changed).

## ERC checkpoints

Run Electrical Rules Check after each numbered section above, not just
at the end — catch an unconnected pin while you still remember why it's
there. Specifically check for:

- Every VCCA/VCCB, VREF1/VREF2 pin actually landed on a net (easy to
  leave floating when a symbol has both pins nearby)
- No net named `VTARGET` accidentally touching TCAN1044A
- DIR pins landed where intended — the UART one especially, since a
  fixed-tie DIR pin floating instead of connected will silently disable
  the whole translator

## What's deliberately not in this guide

Exact pin numbers (see intro), the SPI translator (deferred, DNP),
board layout (separate step, after schematic ERC is clean), and part
footprints for anything not yet MPN-confirmed (SW1) — wire the net,
leave the footprint choice for when that part is verified.
