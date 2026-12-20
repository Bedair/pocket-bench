# Pocket Bench — The Missing Hardware, On Demand

A pocket bring-up tool for **I²C, UART and CAN FD**. Plug it into the board on
your desk, open a browser, and see what the bus is really doing: scan and poke
I²C devices, free a stuck bus, find an unknown baud rate, read a boot log,
analyse a CAN bus by ID, decode it with a DBC file, and send the periodic frames
of an ECU that is not on your bench.

Built on the **Arduino UNO Q** with a custom interface shield (KiCad) and a
printed enclosure (Autodesk Fusion). An entry in the Hackster.io
**Autodesk University 2027 Product** contest.

- Project page: <https://www.hackster.io/MohamedAliBedair/pocket-bench-the-missing-hardware-on-demand-74a734>
- Demo video (3 min, seven bring-up stories): <https://youtu.be/dtLlt3y8QyU>

---

## Contents

1. [Status](#1-status)
2. [What it does](#2-what-it-does)
3. [How it works](#3-how-it-works)
4. [Hardware](#4-hardware)
5. [Installing the app](#5-installing-the-app)
6. [Using Pocket Bench](#6-using-pocket-bench)
7. [Bring-up recipes](#7-bring-up-recipes)
8. [Troubleshooting](#8-troubleshooting)
9. [Testing: companion target and regression suite](#9-testing-companion-target-and-regression-suite)
10. [Developing without the board (simulator)](#10-developing-without-the-board-simulator)
11. [Limits and known issues](#11-limits-and-known-issues)
12. [Repository layout](#12-repository-layout)
13. [Roadmap](#13-roadmap)
14. [License](#14-license)

---

## 1. Status

| Part | State |
|---|---|
| Shield V1 | Made and assembled by PCBWay; verified on I²C, UART and CAN FD |
| Software | **v0.2.3**; passes all 19 automated checks on hardware |
| Enclosure | Designed in Autodesk Fusion, printed by PCBWay, assembled |
| Wi-Fi access | Not yet tested: the Wi-Fi radio on my UNO Q has a hardware fault, so the dashboard is used over USB through Arduino App Lab |

---

## 2. What it does

| Bus | Connector | Features |
|---|---|---|
| **I²C** | J1 | Bus scan at 100 kHz / 400 kHz / 1 MHz. Bus health check (SDA/SCL levels, pull-ups present). One-click recovery of a stuck bus. Register explorer for all 256 registers with change and baseline marking and auto-refresh. Free-form transactions, including write → wait → read for sensors that need conversion time, with repeat. |
| **UART** | J2 | Terminal from 300 baud to 3 Mbaud in 8N1, 8E1, 8O1, 8N2 and 7E1. **Auto-baud** from the line itself, including non-standard rates such as 74880. Highlight lines, show only matching lines, restart timing on a pattern (e.g. a boot banner). Hex view, timestamps, text or hex send, log download. |
| **CAN / CAN FD** | J3 | Classic CAN 20 kbit/s – 1 Mbit/s, CAN FD data phase up to 8 Mbit/s. Live trace; **per-ID view** with measured period, jitter, rate and changing bytes; bus load and error-rate gauges with plain-language hints. Bitrate detection. Acceptance filter. Listen-only and internal loopback modes. Single frames (11/29-bit, FD, BRS, remote). **Up to 8 periodic frames** timed on the MCU with an alive counter and checksum, plus a counter freeze. **DBC decoding** with up to 4 live plots. CSV downloads. |
| **All** | – | Built-in self-test of all three buses. One RGB status LED per bus on the box. |

---

## 3. How it works

```
browser ──socket.io──► Linux (python/main.py) ──Bridge RPC──► MCU (sketch, STM32U585) ──► I²C / UART / CAN FD
browser ◄────────────  Linux                  ◄─Bridge notify─  MCU
```

The UNO Q has two processors, and Pocket Bench uses both:

- **STM32U585 (Zephyr-based Arduino sketch)** does everything with timing:
  I²C transfers and bus recovery, UART receive and auto-baud, CAN frames,
  the periodic scheduler, error counters, bus-load measurement, status LEDs
  and the self-test.
- **Qualcomm QRB2210 (Debian Linux, Python)** serves the dashboard, turns
  browser requests into MCU calls, keeps per-ID CAN statistics, decodes DBC
  files, keeps logs and offers the downloads.
- **Browser dashboard** is plain HTML, CSS and JavaScript with no CDN, so it
  works offline.

Some details that make the numbers trustworthy:

- **Periodic CAN frames hold 20 ms.** Each slot is woken by a Zephyr work item
  about 1.2 ms early, then waits out the rest on the CPU cycle counter.
  Measured over 150 frames: every period between 19.987 and 20.010 ms.
- **Bus load is measured on the MCU.** It adds up each frame's time on the wire
  as it is sent or received, so the gauge doesn't depend on how fast Linux reads.
- **No lost UART bytes.** A 1 ms work item moves received bytes into a 2 kB
  buffer, so a 512-byte burst arrives complete.
- **Auto-baud times only low pulses** with the cycle counter, fits every
  standard rate and refines by least squares. That's what separates 74880
  from 76800.
- **The sketch owns the CAN controller.** The Arduino CAN library is used only
  to set up the pins. After that, FDCAN1 is driven through Zephyr's CAN API
  with its own filters and timestamps.
- **The DBC decoder has no dependencies.** It handles Intel and Motorola byte
  order, signed signals, multiplexing, value tables and 29-bit IDs. It was
  checked against cantools on 7,230 decoded values.

The full message protocol between the three layers is in
[`firmware/pocket-bench/PROTOCOL.md`](firmware/pocket-bench/PROTOCOL.md).

---

## 4. Hardware

### 4.1 Parts

| Part | Notes |
|---|---|
| Arduino UNO Q | QRB2210 Linux processor + STM32U585 MCU |
| Pocket Bench shield V1 | Custom, KiCad 10, UNO form factor, made and assembled by PCBWay |
| Enclosure | Box and cover, 3D printed from [`hardware/enclosure/Out/`](hardware/enclosure/Out/) |
| USB-C cable | Power and the App Lab connection |

Fabrication files are in [`hardware/shield/Pocket_Bench/Out/`](hardware/shield/Pocket_Bench/Out/):
Gerbers, drill file, pick-and-place, assembly BOM and a STEP model.

### 4.2 Shield V1 at a glance

Version 1 is deliberately simple: **3.3 V targets only, no level translators,
every line protected.**

| Function | MCU pins | Circuit |
|---|---|---|
| I²C | I2C2: D20 (SDA), D21 (SCL) | 22 Ω series resistors, USBLC6-2SC6 TVS. Pull-up footprints not fitted (the UNO Q already has 2.2 kΩ pull-ups on this bus) |
| UART | USART1: D0 (RX), D1 (TX) | 22 Ω series resistors, USBLC6-2SC6 TVS |
| CAN FD | FDCAN1: D4 (TX), D5 (RX) | NXP TJA1051T/3 transceiver (5 V supply, 3.3 V logic), USBLC6-2SC6 TVS, 120 Ω termination on switch S2 |
| Target power | – | S1 switches the board's 3.3 V out to pin 1 of J1 and J2; red LED D1 shows it is on |
| Status LEDs | I²C: D2, D3, D6 · UART: D7, D8, D9 · CAN: A2, A3, A4 | One common-anode RGB LED per bus |

### 4.3 Connectors

All three are 4-way right-angle 2.54 mm headers on the board edge, reachable
through the side of the box. Pin 1 is marked on the silkscreen.

| Pin | J1 — I²C | J2 — UART | J3 — CAN |
|---|---|---|---|
| 1 | VTARGET (3.3 V out when S1 is ON) | VTARGET (3.3 V out when S1 is ON) | not connected |
| 2 | GND | GND | GND |
| 3 | SDA | TX (Pocket Bench → target RX) | CAN_H |
| 4 | SCL | RX (target TX → Pocket Bench) | CAN_L |

> **3.3 V logic only.** J1 and J2 connect directly to the STM32 (through
> protection). Do not connect 5 V or 1.8 V logic to them on shield V1. CAN is
> differential and works with any CAN bus.

### 4.4 Switches

| Switch | ON | OFF |
|---|---|---|
| **S1 — target power** | J1/J2 pin 1 supplies 3.3 V to a small module (sensor breakout, GPS module). The red LED lights. | The target has its own supply. **Use OFF whenever the target is powered separately.** |
| **S2 — CAN termination** | 120 Ω between CAN_H and CAN_L: Pocket Bench is one end of the bus, or the bus has only one other node. | Pocket Bench sits in the middle of an already terminated bus (e.g. a vehicle harness). |

### 4.5 Enclosure

A rounded box with a flush, inset cover, designed in Autodesk Fusion and
generated by a Python script from the board stack, so the openings follow the
KiCad positions exactly.

- **Cover:** four holes over the power LED and the three bus LEDs, the
  engraved name and four corner screws.
- **Side walls:** openings for J1–J3, S1, S2 and the UNO Q's USB-C.
- **Files:**
  - Fusion archive: `hardware/enclosure/Pocket_Bench_Enclosure.f3z`
  - Print files: `Out/Enclosure_Box.3mf`, `Out/Enclosure_Cover.3mf`
  - Fusion API scripts: `Create/` (builds the model), `Align/` and `explode/`
    (exploded view)

Assembly: the UNO Q sits on the four bosses in the floor of the box, the
shield stacks on its headers, and the cover closes the box with four screws.

---

## 5. Installing the app

Pocket Bench is a single **Arduino App Lab** app in
[`firmware/pocket-bench/`](firmware/pocket-bench/). It contains the sketch,
the Python app and the dashboard, and App Lab builds and starts all three
together.

1. Set up the UNO Q with Arduino App Lab as described by Arduino, and update
   the board.
2. Copy the folder `firmware/pocket-bench/` onto the board as a new app. Use
   App Lab's own import, or copy it into the apps folder of the `arduino`
   user (normally `~/ArduinoApps/`).
3. Open the app in App Lab and press **Run**. The first run compiles the
   sketch and installs the Python dependencies, which takes a few minutes.
4. Open the dashboard from the link App Lab shows. The web UI listens on port
   **7000** (`http://<board address>:7000`).
5. The status line at the top changes from "Connecting…" to the firmware
   version. All three LEDs sweep red → green → blue at boot, then turn blue
   when the board is ready.

The app manifest is `app.yaml` and uses the `arduino:web_ui` brick. Data the
app keeps, currently the last DBC you loaded, is stored in `python/data/` on
the board.

---

## 6. Using Pocket Bench

The dashboard has four pages: **I²C**, **UART**, **CAN** and **Self-test**.
Every button that talks to the hardware is disabled while its request runs,
and errors appear as a short message at the bottom of the page.

### 6.1 Status bar and status LEDs

The top bar shows the connection state and the firmware version. Each bus also
has an RGB LED on the box:

| LED | Colour | Meaning |
|---|---|---|
| All | Red → green → blue sweep | Booting |
| CAN | White | Waiting for the Linux side |
| Any | Blue | Configured and idle |
| I²C | Green flash / red flash | ACK / NACK; health check OK / problem |
| UART | Green flash / cyan flash | Byte received / sent; auto-baud found / not found |
| CAN | Green flash / cyan flash | Frame received / sent |
| CAN | Amber blinking | Noise: termination missing or wrong bitrate |
| CAN | Magenta blinking | No ACK: nobody else on the bus |
| CAN | Amber steady | Error counters rising |
| CAN | Red | Bus-off |

### 6.2 I²C page

Wire the target to **J1**: SDA, SCL, GND, and 3.3 V on pin 1 if S1 powers it.

**Bus controls**

- **Clock:** 100 kHz, 400 kHz or 1 MHz. Applies to everything on the page.
- **Scan bus:** lists every 7-bit address that acknowledges.
- **Check bus:** samples SDA and SCL while the bus is idle and tests for
  external pull-ups. It reports, for example, "Bus idle: SDA and SCL high,
  pull-ups present", or which line is held low.
- **Recover bus:** for a bus stuck with SDA low (a target was interrupted mid-byte). Pocket Bench:
  1. switches SDA/SCL to open-drain GPIO;
  2. clocks SCL up to 16 times until the target lets go;
  3. sends a STOP and restarts the I²C controller.

  It reports how many clocks it took. If SCL itself is held low, it says so,
  because that can't be clocked free (power-cycle the target).

**Register explorer**

1. Enter the **Device** address and the register range (**From**, **To**,
   default the full 0x00–0xFF).
2. Choose **Read mode**:
   - *Auto-increment (one burst):* fast; for devices whose register pointer
     auto-increments.
   - *One register at a time:* for devices that don't auto-increment, or
     that return junk on burst reads.
3. Press **Read**. Optionally set **Refresh every … ms** to keep reading.
4. Registers that **changed since the last read** are marked. Press **Set
   baseline** to save the current values; registers that **differ from the
   baseline** get a second mark. **Clear marks** resets both.
5. Hover a register to see its value in hex, decimal and binary. Click it to
   write: enter a **New value** and press **Write**.

The typical use: read the device, change something on the target (tilt it,
heat it, enable a mode), and see which registers move.

**Transaction**

A free-form transfer: **Address**, **Write bytes (hex)**, **Wait (ms)**,
**Read bytes**, then **Run**.

- With *wait = 0*, Pocket Bench writes and reads with a repeated start (the
  usual register read).
- With *wait > 0*, it writes, sends a STOP, waits, and then reads. Use this
  for sensors that need conversion time (humidity sensors, ultrasonic
  rangers).
- **Repeat every … ms** runs the same transaction continuously.

The possible errors:

| Error | Meaning |
|---|---|
| NACK on address | No device answered at that address |
| NACK on data | The device refused a written byte |
| Bus error | Arbitration lost or bus fault |
| Timeout | The bus didn't complete the transfer |

### 6.3 UART page

Wire the target to **J2**: Pocket Bench **TX (pin 3) → target RX**, **target
TX → Pocket Bench RX (pin 4)**, GND to GND.

- **Baud and Frame:**
  - pick a standard rate or type any rate from 300 to 3,000,000;
  - choose 8N1, 8E1, 8O1, 8N2 or 7E1;
  - press **Apply**.
- **Detect baud:** listens for up to 1.5 s while the target is sending:
  1. it times the low pulses on RX and picks the standard rate that explains
     them best;
  2. it refines the fit;
  3. if the fit is poor, it reports the measured rate (e.g. a non-standard
     100 kbaud, or a module that runs 2 % fast);
  4. it applies the result straight away.

  It needs traffic during the measurement, so start it just before the target
  talks (reset the target, or press its button).
- **Terminal view:**
  - *Hex view* shows raw bytes;
  - *Timestamps* prefixes each line with the time since the start or since
    the last trigger;
  - *Clear* and *Download log*.
- **Triggers:**
  - *Highlight:* lines containing these words are coloured and counted. Use
    `ERROR`, `panic`, `assert` and so on.
  - *Show only lines with:* hides everything else.
  - *Restart timing on:* resets the timestamps when this text appears (e.g.
    the boot banner), so every line shows its time since boot.
- **Send:**
  - choose the line ending (LF, CR LF, CR or none);
  - type text, or tick **Send as hex** to send bytes such as `55 AA 01`;
  - long text is sent in chunks.

### 6.4 CAN page

Wire **J3**: CAN_H, CAN_L and GND to the bus. Set **S2** for termination (see
[4.4](#44-switches)).

**Gauges.** The top row is always live:
- controller **State** (error active / warning / error passive / bus-off);
- **Bus load** in %;
- **TX errors** and **RX errors** (the controller's counters);
- **Error events / s**;
- **Frames rx / tx**;
- **Dropped** (frames that didn't reach the browser).

Under them, a hint explains a problem in plain language (see
[Troubleshooting](#8-troubleshooting)).

**Bus settings**

- **Bitrate:** 20 kbit/s to 1 Mbit/s for the arbitration phase.
- **CAN FD** with a **Data bitrate** of 1, 2, 4, 5 or 8 Mbit/s.
- **Listen only (never ACK or transmit):** safe for connecting to a bus you
  must not disturb.
- **Internal loopback (no bus needed):** frames go round inside the
  controller, so you can test the scheduler, DBC decoding and the per-ID view
  with nothing on J3.
- **Filter ID / Mask / 29-bit filter:** a hardware acceptance filter. A frame
  is received when `(ID & mask) == (filter & mask)`. Mask 0 accepts
  everything.
- Press **Apply** after changing anything.
- **Detect bitrate:** listens (listen-only) at each standard bitrate for a
  moment, about 2.5 s in total. It reports the bitrate with valid frames and
  no errors, and how many frames and errors each rate produced.

**Trace, Per ID, Signals.** Three views of the same traffic:

- **Trace:** every frame with time, ID, type, length and data. **Pause view**
  freezes the display while recording goes on. **Clear** empties it.
  **Download CSV** saves the trace (last 20,000 frames).
- **Per ID:** one row per ID with **count**, **average period**, **min–max
  period** (jitter), **rate**, and the data bytes. Bytes that changed in the
  last second are marked, and so are bytes that have changed since you last
  cleared. That makes counters, checksums and live signals stand out and
  constant bytes stay plain. This is the fastest way to answer "which of these
  20 IDs is the one I care about?".
- **Signals:**
  1. press **Load DBC** and pick a `.dbc` file; frames are then decoded into
     named signals with units and value labels;
  2. tick up to **four** signals to plot them live (30 s window);
  3. **Download signals CSV** saves the decoded history;
  4. **Remove DBC** unloads it.

  The DBC is remembered across restarts. Try it with
  [`dev/example.dbc`](firmware/pocket-bench/dev/example.dbc) in internal
  loopback (see the recipe in [7.5](#75-what-is-on-this-bus-and-what-do-the-bytes-mean)).

**Send frame**

Set the **ID**, then tick **29-bit**, **FD**, **Bit-rate switch** or
**Remote** as needed. Enter **Data (hex)** and press **Send**. If nobody
acknowledges the frame, it is cancelled after 250 ms and the page says so.

**Periodic frames**

Up to **eight** frames sent on time by the MCU. They keep running when the
browser is closed.

1. Fill in **Name**, **ID** (tick 29-bit or FD if needed), **Data (hex)** and
   **Period (ms)**.
2. **Alive counter:**
   - None, low nibble, high nibble or whole byte, and **in byte** *n*;
   - it counts up on every send.
3. **Checksum:**
   - None, **CRC-8 SAE J1850**, XOR of bytes or sum of bytes, and **in byte**
     *n*;
   - it is recomputed on every send over all other bytes. CRC-8 SAE J1850 uses
     poly 0x1D, init 0xFF, final XOR 0xFF.
4. Press **Add**. The table shows each frame's period, counter, checksum,
   **Sent** and **Skipped** counts and state.
5. Each row has **Start/Stop**, **Edit**, **Delete** and **Freeze
   counter**. Freezing the counter keeps sending the same value, which is how
   you provoke an ECU's "alive counter error" reaction on purpose. **Stop
   all** stops every slot.

Typical use: an ECU goes into limp mode on the bench because a message it
expects from another ECU is missing. Add that message with its counter and
checksum, and the ECU sees a healthy partner (see [7.6](#76-keep-an-ecu-happy-on-the-bench)).

### 6.5 Self-test page

Checks the shield the same way it was brought up. Each test says what it
needs:

| Test | Needs | Checks |
|---|---|---|
| UART loopback | A jumper from **J2 pin 3 (TX) to J2 pin 4 (RX)** | Bytes sent come back unchanged |
| I²C bus | Any I²C target with pull-ups on J1 | At least one address acknowledges |
| CAN controller, CAN FD and transceiver | **Nothing on J3, S2 ON** | Internal loopback (classic and FD), then one real frame through the transceiver with nobody to ACK it. The bits read back correctly with only ACK errors, so the transceiver and wiring work. |

Press **Run all tests**, or **UART only**, **I²C only** or **CAN only**. The
CAN test leaves the transmit error counter at about 128 (error passive). The
CAN page then shows the "stale" hint, which means the counters are left over
from the test, not a live problem. They fall as soon as frames are exchanged
on a real bus, or reset at power-up.

### 6.6 Downloads

| What | Where | Content |
|---|---|---|
| CAN trace | CAN → Trace → Download CSV (`/api/can_log.csv`) | Last 20,000 frames: time, ID, flags, data |
| Decoded signals | CAN → Signals → Download signals CSV (`/api/signals.csv`) | Signal history with timestamps |
| UART log | UART → Download log (`/api/uart_log.txt`) | Received text |

---

## 7. Bring-up recipes

These are the seven stories from the demo video, written as steps.

### 7.1 The sensor stopped answering (stuck I²C bus)

1. I²C → **Scan bus** finds nothing, although the sensor was there a minute ago.
2. **Check bus** reports that SDA is held low.
3. **Recover bus** frees it with a few clocks and a STOP.
4. **Scan bus** finds the sensor again, with no power-cycle.

### 7.2 Which register is it?

1. Enter the address and press **Read** with **Refresh every** 200 ms.
2. Press **Set baseline**, then change one thing on the target (tilt it, warm
   it, switch a mode).
3. The registers that move are marked; the rest stay plain.
4. Click a register to write a configuration value and watch the effect.

### 7.3 What is this console?

1. Connect TX/RX/GND to the unknown console. Press **Detect baud** and reset
   the target so it talks during the measurement.
2. Pocket Bench applies the rate it found. Rates like 74880 (ESP8266 boot
   ROM) are found too.

### 7.4 It crashes during boot

1. Set **Highlight** to `ERROR, panic` and **Restart timing on** to the boot
   banner.
2. Tick **Timestamps** and reset the target.
3. The failing lines stand out with their time since boot. **Download log**
   for the bug report.

### 7.5 What is on this bus, and what do the bytes mean?

1. On an unknown bus: tick **Listen only**, press **Detect bitrate**, then
   **Apply**.
2. Open **Per ID** to see every ID with its period and which bytes change.
3. Load the project's DBC in **Signals** to see names, units and value labels
   instead of hex, and plot up to four signals.

To try it with nothing connected: tick **Internal loopback**, apply, and add
two periodic frames:
- 0x100 every 20 ms with a counter in byte 0 (low nibble) and CRC-8 in
  byte 7;
- 0x200 every 100 ms.

Then load `dev/example.dbc`.

### 7.6 Keep an ECU happy on the bench

1. Find the message the ECU expects (from the DBC or a trace of the car).
2. Add it under **Periodic frames** with the right period, alive counter and
   checksum position.
3. The ECU leaves limp mode. Press **Freeze counter** to check that the ECU
   detects a dead partner, which is often the test you actually need.

---

## 8. Troubleshooting

| Symptom | Likely cause | What to do |
|---|---|---|
| I²C: "No device answered" | Target unpowered, wrong wiring, no pull-ups | **Check bus**; is S1 ON for a module without its own supply? SDA/SCL swapped? |
| I²C: SDA stays low after recovery | A target or a short holds SDA | Power-cycle the target; check for a short to GND |
| I²C: "SCL is held low" | A target is clock-stretching forever, or SCL is shorted | Power-cycle the target |
| UART: garbage characters | Wrong baud or frame format | **Detect baud** while the target sends; try 8E1 or 7E1 for industrial devices |
| UART: nothing received | TX/RX crossed the wrong way, no common GND | Pocket Bench TX (J2 pin 3) goes to target RX |
| UART: "Dropped" counter rising | Sustained traffic above about 4 kB/s | The link to Linux is the limit; see [Limits](#11-limits-and-known-issues) |
| CAN hint "Receive errors but no valid frames" | Termination missing or wrong bitrate | S2 ON at the end of the bus; **Detect bitrate** |
| CAN hint "Nobody acknowledges our frames" | No other node, or it runs another bitrate | Connect a second node; check the bitrate |
| CAN hint "Bus-off" | Too many transmit errors | Check wiring, a CAN_H/CAN_L swap, and the bitrate |
| CAN hint "Error counters are rising" | Marginal bus | Check bitrate, termination and wiring |
| CAN hint "No new errors for 5 s…" | Counters left over from a self-test or no-ACK test | Nothing to fix; they fall as frames are exchanged |
| Dashboard stuck on "Connecting…" | App not running, or the sketch failed to start | Check the App Lab console for the sketch and Python logs; restart the app |
| CAN LED white | Linux side not started | Wait for the app to finish starting |

---

## 9. Testing: companion target and regression suite

A bring-up tool that reports wrong numbers is worse than none, so every feature
is checked automatically against a known target.

### 9.1 The companion

[`dev/companion/Nano33_Companion/Nano33_Companion.ino`](firmware/pocket-bench/dev/companion/Nano33_Companion/Nano33_Companion.ino)
turns an **Arduino Nano 33 BLE / BLE Sense** into a scriptable target: an I²C
device at **0x42** and a UART partner (default 115200 8N1, echo). Flash it with
the classic Arduino IDE.

| Register | Content |
|---|---|
| 0x00 | WHO_AM_I = 0xB5 |
| 0x01 | Counter, +1 every 100 ms |
| 0x02 | Firmware version (0x04) |
| 0x03 / 0x04 | Stuck-SDA status / SCL edges counted |
| 0x10–0x1F | Scratch, read/write |
| 0x20–0x22 | "Measurement": write 0x20, then reads return C0 FF EE after 50 ms (tests write → wait → read) |
| 0x30–0x33 | Sink-mode byte count, XOR and sum |
| 0xF1 | Command argument |
| 0xF0 | Command |

Commands (write `F1 <arg>` first if needed, then `F0 <cmd>`):

| Cmd | Action |
|---|---|
| 0x01 | Hold SDA low (stuck bus), released after 4 SCL edges or 2 s |
| 0x08 | Same, but held for up to 60 s (for demos) |
| 0x02 | Switch UART to the rate in 0xF1 (0 = 9600, 1 = 57600, 2 = 74880, 3 = 230400, 4 = 460800, 5 = 921600) and print a line every 100 ms |
| 0x03 | Print a fake boot log containing one `ERROR:` and one `panic` line |
| 0x05 | Back to 115200 8N1 echo |
| 0x06 | Send a 512-byte test pattern |
| 0x07 | Sink mode: count received bytes without echoing |

**Wiring:** five wires, no jumpers on the Nano. The Nano runs on its own USB.
Set S1 OFF and S2 ON, with nothing on J3.

| Pocket Bench | Nano 33 |
|---|---|
| J1 SDA | A4 |
| J1 SCL | A5 |
| J2 TX (pin 3) | D0 (RX) |
| J2 RX (pin 4) | D1 (TX) |
| GND | GND |

### 9.2 The regression suite

[`dev/regression/run_regression.py`](firmware/pocket-bench/dev/regression/run_regression.py)
drives the dashboard exactly as the browser does and runs **19 checks in about
25 seconds**:

- **I²C:** scan, read/write, register explorer, write → wait → read, stuck-SDA
  detection and recovery.
- **UART:** 1000 bytes out, 512 bytes in, 64-byte echo, auto-baud at 9600,
  57600, 74880, 230400, 460800 and 921600.
- **CAN (internal loopback):** scheduler period, counter and CRC-8, freeze,
  per-ID timing, DBC decoding and bus load; one real no-ACK frame.
- **Self-test.**

```
pip install "python-socketio[client]"
python firmware/pocket-bench/dev/regression/run_regression.py --url http://<board>:7000
python firmware/pocket-bench/dev/regression/run_regression.py --url http://<board>:7000 --only A9 C1
```

It prints PASS/FAIL per check and saves HTML and JSON reports in
`regression_reports/`. It exits with code 1 if anything failed, so it can gate
a release.

The nRF52840 on the Nano can't produce 460800 and 921600 exactly (it runs
about 2 % fast). Auto-baud reports the measured rate, which is the correct
answer, and the check allows 3 %.

---

## 10. Developing without the board (simulator)

[`dev/sim/arduino/router_bridge.py`](firmware/pocket-bench/dev/sim/arduino/router_bridge.py)
is a fake MCU that speaks the same protocol. It simulates:

- **CAN:** 0x100 every 10 ms with an alive counter and CRC-8, 0x200 every
  100 ms, and a multiplexed 29-bit message, all matching `dev/example.dbc`;
- **I²C:** a register device at 0x42 (write `F0 01` to make it hold SDA low);
- **UART:** heartbeat and error lines.

```
cd firmware/pocket-bench
git clone https://github.com/arduino/app-bricks-py
pip install fastapi fastapi-socketio python-socketio "uvicorn[standard]"
PB_ASSETS=assets PB_DATA=/tmp/pbdata PYTHONPATH=dev/sim:app-bricks-py/src python3 python/main.py
# open http://localhost:7000
```

On Windows PowerShell, set the variables with
`$env:PB_ASSETS="assets"; $env:PB_DATA="$env:TEMP\pbdata"; $env:PYTHONPATH="dev/sim;app-bricks-py/src"`.

With `PB_SIM_COMPANION=1` the simulator behaves like the companion rig, so the
regression suite also runs on a PC (19/19).

---

## 11. Limits and known issues

- **3.3 V logic only on J1 and J2** (shield V1, no level translators).
- **Link between the MCU and Linux:** about 11 kB/s.
  - Sustained UART receive above about 4 kB/s, or a very busy CAN bus, can
    drop data on the way to the browser. Drops are counted in **Dropped**.
  - Bus load and the MCU's own statistics are not affected.
  - The browser shows at most 300 CAN frames per 100 ms; all frames still go
    to the log and statistics.
- **Long operations pause live forwarding while they run:**
  - CAN bitrate detection, about 2.5 s;
  - UART auto-baud, up to 1.5 s;
  - self-test, about 1 s.

  Periodic CAN frames keep running during all three.
- **CAN frames nobody acknowledges are cancelled after 250 ms**, scheduled
  ones included.
- **Wi-Fi:** the dashboard is designed to be opened from any device on the
  network, but this hasn't been tested yet (see [Status](#1-status)).
- **Not yet tested against a second real CAN node.** CAN echo, bitrate
  detection against a peer and full-load bursts are checked with the
  controller's internal loopback so far.

---

## 12. Repository layout

```
firmware/pocket-bench/          The App Lab app
├── app.yaml                    App manifest (web_ui brick)
├── PROTOCOL.md                 All messages between browser, Linux and MCU
├── sketch/                     STM32U585 side
│   ├── sketch.ino              Setup, RPC registration, main loop
│   ├── pb_common.h             Pin map, status LEDs, hex helpers
│   ├── pb_i2c.h                Transfers, register dumps, health check, recovery
│   ├── pb_uart.h               Receive buffer, transmit, auto-baud
│   ├── pb_can.h                FDCAN setup, receive, transmit, status, bitrate detection
│   ├── pb_sched.h              Periodic frames with counter and checksum
│   └── pb_selftest.h           Built-in self-test
├── python/
│   ├── main.py                 Socket.io server, statistics, logs, downloads
│   └── dbc.py                  DBC parser and decoder
├── assets/                     Dashboard (index.html, app.js, style.css)
└── dev/
    ├── companion/              Nano 33 BLE Sense test target
    ├── regression/             Automated regression suite
    ├── sim/                    Simulated MCU for development on a PC
    └── example.dbc             DBC for the companion and simulator traffic
hardware/
├── shield/Pocket_Bench/        KiCad 10 project + Out/ (Gerbers, drill, PnP, BOM, STEP)
└── enclosure/                  Fusion archive, 3MF print files, Fusion API scripts
docs/                           Original concept, build plan, early validation findings
Test_Firmware/                  Phase 0 I²C test jig (not part of the product)
```

`docs/` records how the project started: the original concept of Pocket Bench
acting *as* the missing device, and the Phase 0 findings that proved the UNO Q
could do it. The shipped V1 is the bring-up tool described above. The target
roles are on the roadmap.

---

## 13. Roadmap

- Test against third-party targets: MPU6050, NEO-6M GPS, a Raspberry Pi
  console and an AURIX TC275 ECU.
- CAN checks against a real second node: echo, bitrate detection, full-load
  bursts.
- Wi-Fi access from a phone on the same network.
- **Target roles**, where Pocket Bench answers instead of asking:
  - an I²C target with a register map you define;
  - a UART that replies to patterns;
  - a CAN node that responds to chosen IDs.

---

## 14. License

- Software (firmware, web app): MIT, see [LICENSE](LICENSE)
- Hardware (schematics, PCB, enclosure): CERN-OHL-P-2.0
- Documentation: CC-BY-4.0
