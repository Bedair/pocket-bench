# Pocket Bench — The Missing Hardware, On Demand

A handheld bring-up tool that can **be the device that isn't built yet**.

Embedded work stalls when part of the hardware isn't available — the
sensor hasn't arrived, the ECU at the other end of the bus belongs to
another team, the peripheral firmware exists only as a datasheet. Pocket
Bench temporarily becomes that missing part: an I²C peripheral with a
user-defined register map, a scripted UART responder, or a CAN FD node —
configured from any browser over Wi-Fi. No driver, no client application.

Built on the **Arduino UNO Q**: the Dragonwing Linux processor serves the
web interface, Wi-Fi, configuration and logging; the STM32U585 executes
all bus timing in hardware, because a peripheral role must answer within
microseconds and Linux can't promise that.

An entry in the Hackster.io **Autodesk University 2027 Product** contest.
Project page: <https://www.hackster.io/MohamedAliBedair/pocket-bench-the-missing-hardware-on-demand-74a734>

## Status

**Phase 0 passed (2026-08-15).** I²C peripheral (slave) mode on the
STM32U585 is confirmed working via the Arduino `Wire` API, and Linux↔MCU
IPC (config blob → MCU behavior change, no reflash) is confirmed too —
the two questions that decided whether this product could exist at all.
Findings in [`docs/findings/`](docs/findings/).

Currently building the webserver core (Phase 3.1–3.3) — no shield
hardware exists yet, and that slice of work doesn't need it. Breadboard
bring-up through real translation hardware (Phase 1) and the shield PCB
(Phase 2) come next.

Full phased plan, including the current execution order:
[`docs/build-plan.md`](docs/build-plan.md)

## Layout

```
firmware/            STM32U585 side (Arduino-on-Zephyr)
linux/               Dragonwing side: web app + IPC bridge
shared/              IPC / config JSON schema — the contract both sides use
hardware/shield/     Interface shield (Fusion Electronics)
hardware/enclosure/  Enclosure generator scripts + exports
docs/                Concept, build plan, validation findings
```

## Hardware summary

- Arduino UNO Q (QRB2210 + STM32U585)
- Custom shield: PCA9306 (I²C), SN74AXC2T45 (UART/SPI), TCAN1044A
  (CAN FD + switchable termination), TVS protection, preset VTARGET rail
  (1.8/2.5/3.3/5 V) behind a physical write-enable switch
- Three 4-way right-angle pin headers (Molex 22122041, KK 254) for
  I²C / UART / CAN FD, right edge — changed from pluggable terminal
  blocks during schematic capture (2026-08-16), see CLAUDE.md
- USB-C (power + development), left edge
- Snap-fit two-part enclosure, ~82 × 66 × 34 mm, designed in Autodesk
  Fusion for production at volume

## License

- Software (firmware, web app): MIT
- Hardware (schematics, PCB, enclosure): CERN-OHL-P-2.0
- Documentation: CC-BY-4.0
