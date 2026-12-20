# Pocket Bench — The Missing Hardware, On Demand

A pocket bring-up tool for **I²C, UART and CAN FD**: plug it into the board on
your desk, open a browser, and see what the bus is really doing. It can scan,
read and write registers, recover a stuck bus, detect a baud rate, decode a
CAN bus with a DBC file, and send the periodic frames of a node that is not on
your bench.

Built on the **Arduino UNO Q** with a custom interface shield. An entry in the
Hackster.io **Autodesk University 2027 Product** contest:
<https://www.hackster.io/MohamedAliBedair/pocket-bench-the-missing-hardware-on-demand-74a734>

Demo video: <https://youtu.be/dtLlt3y8QyU>

## Status (v0.2.3, December 2026)

- Shield made by PCBWay, assembled and verified on all three buses.
- Software v0.2.3 passes all 19 automated checks on hardware
  (`dev/regression/run_regression.py`, against an Arduino Nano 33 BLE Sense
  acting as a known target).
- Enclosure designed in Autodesk Fusion, printed by PCBWay, assembled around
  the shield and the UNO Q.
- The dashboard runs over the USB link through Arduino App Lab. The Wi-Fi
  radio on my UNO Q has a hardware fault, so Wi-Fi access is not yet tested.

## What it does

| Bus | Features |
|---|---|
| I²C | Bus scan, register explorer with change marking, stuck-bus detection and recovery (up to 9 clocks, then STOP) |
| UART | Terminal, auto-baud, boot-log capture with highlighted lines, pattern send |
| CAN FD | Live trace with per-ID period and changing bytes, internal loopback, periodic scheduler with alive counter and checksum, DBC decoding with live plots |
| All | Built-in self-test, status LEDs on the shield |

## Repository layout

```
firmware/pocket-bench/      The UNO Q app (install with Arduino App Lab)
  app.yaml                  App manifest (web_ui brick)
  sketch/                   STM32U585 side: bus timing, I²C / UART / CAN FD, scheduler, self-test
  python/                   Linux side: socket.io server, DBC parser
  assets/                   Browser dashboard (HTML / JS / CSS)
  PROTOCOL.md               RPCs, notifications and messages between the three layers
  dev/companion/            Nano 33 BLE Sense companion firmware (test target)
  dev/regression/           Automated regression suite (19 checks)
  dev/sim/                  Simulator to run the dashboard without the board
  dev/example.dbc           DBC file used in the demo
hardware/shield/            KiCad 10 project, Gerbers, drill, pick-and-place, BOM, STEP
hardware/enclosure/         Autodesk Fusion design (.f3z), 3MF print files, Fusion API scripts
docs/                       Concept, build plan, early validation findings
Test_Firmware/              Phase 0 I²C master test jig (not part of the product)
```

## Getting started

1. Fit the shield on the UNO Q.
2. Copy `firmware/pocket-bench/` into Arduino App Lab as an app and run it.
3. Open the dashboard App Lab shows (port 7000).
4. Wire the target to J1 (I²C), J2 (UART) or J3 (CAN FD), set the target
   voltage, and start.

To run the regression suite, flash `dev/companion/Nano33_Companion` to a
Nano 33 BLE Sense, wire it to J1 and J2 with a common ground, then run:

```
pip install "python-socketio[client]"
python firmware/pocket-bench/dev/regression/run_regression.py --url http://<board>:7000
```

## Hardware summary

- Arduino UNO Q (Qualcomm QRB2210 Linux + STM32U585 MCU)
- Custom shield: PCA9306 (I²C level shifting), SN74AXC2T45 (UART),
  TCAN1044A (CAN FD, switchable termination), TVS protection, selectable
  target voltage behind a write-enable switch, status LEDs
- Three 4-way right-angle headers (Molex KK 254) for I²C, UART and CAN FD
- Two-part printed enclosure designed in Autodesk Fusion

## License

- Software (firmware, web app): MIT, see [LICENSE](LICENSE)
- Hardware (schematics, PCB, enclosure): CERN-OHL-P-2.0
- Documentation: CC-BY-4.0
