# Pocket Bench Shield — Bill of Materials (final, schematic-verified 2026-08-16)

Verified against manufacturer/distributor pages this session unless noted.
PCBWay Turnkey Assembly sources parts from the open market — availability
checks below are about the part existing and being in production, not
about any specific assembly-house library.

This reflects the actual captured schematic in Fusion Electronics —
reference designators, MPNs, and values below are schematic-verified,
not planning-stage estimates. Reconciled against CLAUDE.md's "Shield
schematic — as-built" section; where the two might ever disagree,
CLAUDE.md is the safety/behavior authority (VTARGET select codes, the
S2 NO/NC wiring) and this file is the ordering/procurement authority.

## Verified ICs

All confirmed via SnapEDA/Ultra Librarian catalog data during schematic
capture — real MPNs with full symbol + footprint + 3D model available.

| Ref | Function | MPN | Package | Qty |
|---|---|---|---|---|
| U1 | CAN FD transceiver | TCAN1044AVDRQ1 | SOIC-8 | 1 |
| U2 | I²C level translator | PCA9306DCUR | VSSOP-8 | 1 |
| U3 | UART translator | SN74AXC2T45DCTR | SSOP-8 | 1 |
| U4 | Buck-boost regulator (VTARGET) | TPS63020DSJR | VSON-14, exp. pad | 1 |
| U5 | VTARGET preset select mux (8:1 analog mux) | CD74HC4051PWR | TSSOP-16 | 1 |
| U6 | CAN termination switch | TS5A23157DGSR | VSSOP-10 | 1 |
| CR1–CR3 | TVS array, one per bus (I²C, UART, CAN) | USBLC6-2SC6 | SOT-23-6 | 3 |

## Connectors

| Ref | Function | MPN | Package | Qty |
|---|---|---|---|---|
| J1–J3 | Target connector (I²C / UART / CAN), right-angle 1×4 header | Molex 22122041 (KK 254) | 2.54 mm, THT | 3 |
| JP1 | UNO Q mating header, 10-pos | generic 2.54 mm female | THT | 1 |
| JP2 | UNO Q mating header, 8-pos | generic 2.54 mm female | THT | 1 |
| JP3 | UNO Q mating header, 8-pos | generic 2.54 mm female | THT | 1 |
| JP4 | UNO Q mating header, 6-pos | generic 2.54 mm female | THT | 1 |

## Passives — power path (U4 TPS63020)

| Ref | Function | Value | Qty |
|---|---|---|---|
| L2 | Inductor | 2.2 µH | 1 |

C1 and C6 sit electrically at U4's VIN/VOUT but are **not** separate
bulk caps — they're part of the uniform 0.1 µF decoupling group below,
schematic-verified (no bulk-cap exception).

## Passives — VTARGET preset dividers

All R_low = 200k fixed; R_high varies per preset. Full S1/S0 select
code table (which U5 channel maps to which preset) lives in CLAUDE.md
"Shield schematic — as-built" — this is the load-bearing reference for
firmware, don't duplicate/drift it here.

| Ref (high/low) | Values | VTARGET | U5 channel |
|---|---|---|---|
| R15 / R16 | 523k / 200k | 1.8 V | A0 |
| R13 / R14 | 806k / 200k | 2.5 V | A1 |
| R2 / R12 | 1.13M / 200k | 3.3 V | A2 |
| R17 / R18 | 1.8M / 200k | 5.0 V | A3 |

## Passives — CAN termination

| Ref | Function | Value | Qty |
|---|---|---|---|
| R1 | 120 Ω termination (gated by U6) | 120 Ω | 1 |

## Passives — safety

| Ref | Function | MPN/Value | Qty |
|---|---|---|---|
| S2 | VTARGET write-enable switch, SPDT | CL-SB-12B-01T | 1 |
| R10 | Pulldown on VTARGET_EN | 100k | 1 |

S2 wires to its **NO** contact — this is load-bearing fail-safe
behavior (VTARGET disabled unless the operator deliberately enables
it), not an arbitrary choice. See CLAUDE.md's safety-critical wiring
note before touching this part of the schematic.

## Passives — status LEDs

| Ref | Function | MPN/Value | Qty |
|---|---|---|---|
| D1–D4 | Status LEDs | LED_WHITE | 4 |
| R5, R7, R8, R9 | LED series resistors | 330 Ω | 4 |

**FLAG FOR REVIEW:** the 330 Ω value was calculated assuming ~2 V Vf
LEDs, but the white LEDs actually placed have ~3.0–3.2 V Vf. At the
3.3 V supply this gives under 1 mA — likely too dim or unreliable.
Recommend 68–100 Ω instead; get the exact value from the specific
white LED's datasheet before ordering (see "Still open" below — this
is blocked on picking that exact LED part).

## Passives — decoupling

0.1 µF, one per IC power pin. All eight (C1–C8) are the same value —
no bulk-cap exception on C1/C6, confirmed against the actual schematic
by `hardware/shield/verify_schematic.py` (run it after any schematic
edit to re-check this).

| Ref | Value | Qty |
|---|---|---|
| C1–C8 | 0.1 µF | 8 |

## SPI translator — DEFERRED, not selected

SPI is DNP in v1 (reserved pads only). Its real topology needs two
INDEPENDENT direction groups — SCK/MOSI/CS together one way, MISO alone
the other way, simultaneously — which a single 2-bit SN74AXC2T45 cannot
do (that part shares one DIR pin across both its bits). Do not populate
this until SPI is actually implemented; pick the real part then (likely
a 3-bit + 1-bit combination, or two separate 2-bit devices with
independent DIR pins).

## Removed from earlier BOM versions — do not order

- **Phoenix Contact 1840382** terminal blocks — replaced by the Molex
  22122041 headers above.
- **SN74LVC1G08** write-enable AND gate — double-gating deemed
  unnecessary; the physical switch (S2) alone satisfies the safety
  requirement.
- **MCP2551** and any associated second-translator parts — only ever a
  tentative substitute during CAN chip sourcing; TCAN1044AVDRQ1 with
  its own VIO pin made this unnecessary.

## Still open

1. Exact white LED part number and its real Vf — blocks the D1–D4
   series-resistor value fix noted above.
2. Confirm S2's exact mechanical mounting (panel-mount vs PCB-mount)
   against the enclosure's aperture plan.
