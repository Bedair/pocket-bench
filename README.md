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

**Phase 0 — feasibility validation.** Board in hand; currently proving
that the Arduino-on-Zephyr stack exposes hardware I²C peripheral (slave)
mode on the STM32U585, on flying leads, before any PCB is committed.
Findings land in [`docs/findings/`](docs/findings/).

Full phased plan: [`docs/build-plan.md`](docs/build-plan.md)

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
- Three 4-way pluggable terminal blocks (I²C / UART / CAN FD), right edge
- USB-C (power + development), left edge
- Snap-fit two-part enclosure, ~82 × 66 × 34 mm, designed in Autodesk
  Fusion for production at volume

## License

- Software (firmware, web app): MIT
- Hardware (schematics, PCB, enclosure): CERN-OHL-P-2.0
- Documentation: CC-BY-4.0
