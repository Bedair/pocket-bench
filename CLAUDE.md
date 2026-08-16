# Pocket Bench — Project Context

Read this before doing anything. These are settled facts and decisions.
Do not relitigate them; if something here seems wrong, ask before changing.

## What this is

Pocket Bench: a handheld bring-up tool built on the Arduino UNO Q that can
**be the missing device** on a target bus — an I²C peripheral with a
user-defined register map, a scripted UART responder, or a CAN FD node —
configured entirely from a browser over Wi-Fi. No driver, no desktop app.

Contest entry: Hackster.io Autodesk University 2027 Product contest.
Submission deadline: 2026-12-20. Fusion (mechanical + Electronics) work is
judged, not just the firmware.

Hackster page: https://www.hackster.io/MohamedAliBedair/pocket-bench-the-missing-hardware-on-demand-74a734

## Architecture (fixed)

- **Dragonwing QRB2210 (Linux):** web UI server, Wi-Fi (AP mode default,
  `pocketbench.local` via mDNS; STA as settings option), config model,
  profiles, logging/export, IPC to the MCU.
- **STM32U585 (Arduino-on-Zephyr):** ALL bus timing. Peripheral roles run
  on hardware I²C/SPI blocks, never bit-banged.
- IPC contract: JSON config blobs, schema lives in `shared/` — the single
  source of truth both sides code against. Firmware walks tables; it does
  not interpret scripts (that is the v1/v2 boundary).

## Pin map (verified against the official pinout + Gerbers — do not guess)

| Function | Pins | STM32U585 peripheral |
|---|---|---|
| UART | D0 / D1 | USART1 |
| SPI (reserved, DNP in v1) | D10–D13 | SPI2 |
| I²C bus A | D20 / D21 | I2C2 |
| I²C bus B | A4 / A5 | I2C3 |
| CAN FD | D4 / D5 | FDCAN1 (TTL — external transceiver required) |
| VTARGET set/enable + SPI dir + CAN term | D2, D3, D6, D7, A0 | GPIO/DAC |

Board facts (measured from Arduino's Gerber release, ABX00162):
- Board 68.58 × 53.34 mm; mounting holes at (13.97, 2.54), (15.24, 50.80),
  (66.04, 7.62), (66.04, 35.56).
- USB-C on the LEFT short edge, centre 37.85 mm from the power/analog edge.
- Stacking headers: 10-pin x 18.80–41.66 and 8-pin x 45.72–63.50 at
  y = 50.80; 8-pin power x 27.94–45.72 and 6-pin x 50.80–63.50 at y = 2.54.
- Only ONE 26.67 mm gap free on the front edge → target connectors are on
  the RIGHT short edge. USB in one end, signals out the other.
- The shield covers the UNO Q's LED matrix and power button. Status = four
  LEDs ON THE SHIELD through lid light pipes. The matrix is NOT usable.

## Frozen design decisions (2026-08)

1. Target connectors: Molex 22122041 right-angle male 1×4 headers,
   2.54 mm pitch (KK 254 series), ×3. CHANGED 2026-08-16 from the
   originally planned 3.5 mm pluggable terminal blocks during shield
   schematic capture — deliberate UX call, see "Shield schematic —
   as-built" below. Older docs/scripts saying "terminal blocks" are now
   the stale ones (the reverse of the previous note here). The Hackster
   story still says pluggable terminal blocks — that page is stale and
   needs a manual update; do not fix it from this repo.
2. VTARGET: four fixed presets 1.8/2.5/3.3/5.0 V, browser-selected. Not
   continuously adjustable. Gated by a PHYSICAL write-enable switch —
   firmware alone must never be able to drive voltage onto a target.
3. Level translation: PCA9306 (I²C, open-drain), SN74AXC2T45 (UART/SPI),
   TCAN1044A (CAN FD, switchable 120 Ω termination). TVS + series R on
   every target-facing line. VTARGET references ONLY the two translators,
   never the CAN transceiver.
4. SPI: pads routed on the shield, everything DNP, no firmware in v1.
5. Power: USB-C only. No battery in v1.
6. Enclosure: base wall runs full height; lid is a snap-fit insert resting
   on an internal shelf, recessed 1.5 mm (visible rim). No screws for the
   lid. Generator script V14 in `hardware/enclosure/` is the dimensional
   reference; the contest submission gets a NATIVE Fusion rebuild.
7. v1 scope: I²C (controller + peripheral), UART (terminal + pattern→
   response), CAN FD (TX/RX, periodic, respond-to-ID). Config = static
   tables + value cycling. NO conditional scripting, no logic analyzer,
   no scope, no battery, no display. The v1 test for any new feature:
   "does v1 need it to prove 'be the missing device'?" If no → v2 list.

## Shield schematic — as-built (2026-08-16)

Captured in Fusion Electronics. Where this section conflicts with the
frozen decisions above or with anything in `hardware/shield/BOM.md`,
`schematic-build-guide.md`, or `fusion-workflow-guide.md`, THIS section
is correct — those other docs predate capture and are known stale in
places (part numbers, connector type); not yet swept for consistency.

**Part substitutions** (library availability forced these; electrically
equivalent or better than originally specified):

- CAN transceiver: TCAN1044ADRQ1 → **TCAN1044AVDRQ1** (V-variant). The
  plain TCAN1044A has NO VIO pin (confirmed via TI E2E forum); the V
  variant does, enabling onboard 3.3 V/5 V level translation with no
  external translator needed for CAN.
- UART translator: SN74AXC2T45DCUR (VSSOP-8) → **SN74AXC2T45DCTR**
  (SSOP-8). Same die, larger package, no functional change.
- CAN termination switch: TS5A23157DBVR (SOT-23-6) → **TS5A23157DGSR**
  (VSSOP-10). Same die, larger package, only channel 1 used.
- VTARGET preset mux: **CD74HC4051PWR** (TSSOP-16), TI's version of the
  originally specified 74HC4051 family. Only 4 of 8 channels used
  (A0–A3); S2 tied to GND permanently since binary 00–11 covers all
  four presets with 2 select lines.
- Target connectors: changed from pluggable terminal blocks to
  **Molex 22122041** right-angle male 1×4 headers, 2.54 mm pitch
  (KK 254 series) — see frozen decision 1, above.

**VTARGET preset select codes** (firmware-critical — S1,S0 GPIO state
to the CD74HC4051 determines which voltage divider is selected):

| S1 | S0 | U5 pin | VTARGET | Divider |
|---|---|---|---|---|
| 0 | 0 | A0 | 1.8 V | R15=523k / R16=200k |
| 0 | 1 | A1 | 2.5 V | R13=806k / R14=200k |
| 1 | 0 | A2 | 3.3 V | R2=1.13M / R12=200k |
| 1 | 1 | A3 | 5.0 V | R17=1.8M / R18=200k |

Regulator: TPS63020DSJR, VFB = 500 mV nominal (495–505 mV per TI
datasheet), R_low fixed at 200k for all four dividers,
R_high = R_low × (VTARGET/VFB − 1).

S0 driven by ARD_D6, S1 driven by ARD_D7 (via the UNO Q header).

**Safety-critical wiring — VTARGET write-enable:** switch S2 (SPDT,
CL-SB-12B-01T) wires to the **NO** (Normally Open) contact, NOT NC
(Normally Closed). This is deliberate: NO means VTARGET is DISABLED by
default (fail-safe) and requires the operator to physically flip the
switch to enable it. Wiring to NC would invert this — enabled by
default, requiring deliberate action to disable — which defeats the
purpose of a physical safety interlock. **If this schematic is ever
touched again, verify S2 still connects to NO, not NC, before trusting
the safety behavior.**

Full path: 3V3 → S2.COM, S2.NO → VTARGET_EN, R10 (100k) pulldown from
VTARGET_EN to GND, VTARGET_EN → U4 (TPS63020) EN pin.

**Net naming convention used in the schematic:**

- Raw Arduino header pins: `ARD_` prefix (`ARD_D0`, `ARD_D21`,
  `ARD_A0`, etc.)
- Power rails: plain, no prefix — 5V is the "+5V" power symbol, 3V3 is
  the "+3.3V" power symbol, GND is the "GND" power symbol
- VTARGET: plain NET LABEL, not a power symbol — it's a generated
  rail, not an external supply. (A mislabeled VCC-power-symbol version
  of this caused 17 ERC errors during capture; if VTARGET ever shows
  "OUTPUT and SUPPLY pins mixed" ERC errors again, check for a power
  symbol masquerading as VTARGET rather than a plain label.)
- Target-side protected signals: `_TGT` suffix (`I2C_SDA_TGT`,
  `UART_TX_TGT`, etc.)

**Known accepted ERC false positive:** "More than one OUTPUT pin on
net VTARGET" (2 instances) — this is U4's VOUT and VOUT_2, two
legitimate output pins on the same physical net per the TPS63020's own
datasheet application circuit. Not a bug. If this schematic is
regenerated and this error reappears alongside OTHER new VTARGET
errors, investigate — but these two specific instances are expected
and approved.

## Current phase

Phase 0 — feasibility gate, board in hand. The single gating question:
**does Arduino-on-Zephyr expose I²C peripheral (slave) mode on the U585?**
Wire + second board as master, no PCB, no purchases until this passes.
Fallback ladder if the Arduino API refuses: Zephyr driver level → then
re-scope (decide only if reached). Full plan: `docs/build-plan.md`.

## Working style

- Propose before producing: for any non-trivial artifact, outline the
  approach and wait for a yes before writing it in full.
- Verify numerically before trusting geometry or timing claims.
- Every phase ends with something filmable (Hackster progress posts).
- German keyboard/locale on the dev machine; comments and docs in English.
