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

1. Target connectors: 3.5 mm pluggable terminal blocks, 4-pos, ×3. NOT
   pin headers (older docs/scripts may still say headers — they are wrong).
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
