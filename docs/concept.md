# Pocket Bench — The Missing Hardware, On Demand

## Project Overview

**Pocket Bench** is a compact, wireless embedded-development tool designed to solve a very common problem during hardware and firmware bring-up: **the device you need to communicate with is not ready yet**.

A sensor may not have arrived, another ECU or controller may still be under development, a peripheral board may not be assembled, or another team may not yet have working firmware. In these situations, software development often slows down because engineers are waiting for hardware dependencies.

Pocket Bench is designed to temporarily **become that missing hardware**.

Instead of only monitoring or driving communication buses, Pocket Bench can be configured to operate on either side of the interface. It can act as a controller/master when needed, but its key differentiator is that it can also behave as the peripheral, sensor, ECU, or node that the target system expects to see.

The goal is to let an engineer continue developing and testing firmware even when parts of the real system do not yet exist.

---

## Core Idea

The main concept can be summarized as:

> **A handheld wireless hardware emulator for embedded bring-up that can act as a configurable I²C peripheral, UART device, or CAN FD node, controlled entirely from a browser.**

For example, if a firmware engineer is developing a product that expects an I²C temperature sensor at address `0x48`, but the actual sensor board is unavailable, Pocket Bench can be configured to appear at that address with a predefined register map.

The target firmware can then communicate with Pocket Bench as if the real sensor were connected.

Likewise, if another ECU on a CAN FD network is not yet available, Pocket Bench can emulate that node and respond to selected CAN messages.

The same principle applies to UART devices using scripted request-and-response behavior.

---

## Main Problem Being Solved

Embedded-system development is often dependent on multiple hardware and software teams working in parallel.

Typical blocking situations include:

- a sensor or peripheral has not yet arrived,
- another ECU is still under development,
- a custom PCB has not yet been manufactured,
- a supplier component is delayed,
- another team's firmware is not ready,
- a communication partner is only available in the final system,
- or a physical prototype is too expensive or inconvenient to keep on every engineer's desk.

Traditional bus tools are generally good at sending commands, reading registers, monitoring traffic, or acting as the controlling side of a bus.

Pocket Bench focuses on a different question:

> **What if the missing device itself could be created on demand?**

The engineer defines the behavior of the missing hardware, connects Pocket Bench to the target, and continues development without waiting for the final device.

---

## Key Differentiator

The most important difference between Pocket Bench and a conventional protocol adapter is its **device-emulation capability**.

Pocket Bench is not intended to be just another USB-to-I²C, UART, or CAN interface.

Its main role is to support both sides of development:

### Controller / Host Role

Pocket Bench can be used to communicate with real target devices.

Examples include:

- scanning an I²C bus,
- reading or writing registers,
- using a UART terminal,
- sending CAN or CAN FD frames,
- transmitting periodic CAN messages,
- and logging bus activity.

### Peripheral / Device Role

More importantly, Pocket Bench can emulate the device that the target expects.

Examples include:

- an I²C sensor with a configurable address and register map,
- a UART peripheral that responds to defined commands,
- or a CAN FD ECU/node that reacts to specific message IDs.

This allows the target firmware to be tested before the actual peripheral exists.

---

# Supported Interfaces

The first version of Pocket Bench is intentionally focused on **three communication interfaces**.

## I²C

Pocket Bench is planned to support both controller and peripheral behavior.

Controller-side functions may include:

- bus scanning,
- device-address discovery,
- register read/write,
- register dump,
- repeated transactions,
- and configurable data formats.

Peripheral-emulation functions may include:

- configurable I²C address,
- virtual register map,
- editable register values,
- read-only and read/write registers,
- scripted value changes,
- and predefined sensor-like behavior.

A typical use case would be emulating a temperature sensor, EEPROM, GPIO expander, or other simple register-based peripheral.

---

## UART

UART support will provide both a standard console and configurable responder functionality.

Possible functions include:

- configurable baud rate,
- TX/RX terminal,
- ASCII or hexadecimal display,
- logging,
- manual transmission,
- scripted responses,
- and request/response rules.

For example, the user could define:

> When Pocket Bench receives `GET_TEMP`, respond with `TEMP=24.5`.

This makes it possible to emulate serial peripherals whose firmware or hardware is not yet available.

---

## CAN FD

CAN FD is particularly relevant for automotive and industrial embedded development.

Planned functions include:

- transmitting CAN and CAN FD frames,
- receiving and displaying frames,
- periodic transmission,
- configurable arbitration IDs,
- payload editing,
- logging,
- switchable termination,
- and configurable node responses.

A user could define that Pocket Bench should respond whenever a specific request ID appears.

This enables Pocket Bench to emulate a simple ECU or CAN node during system development.

---

# Browser-Based User Interface

Pocket Bench does not require a dedicated desktop application.

The device will expose a local web interface through Wi-Fi.

The engineer can connect using:

- a laptop,
- tablet,
- or smartphone,

and access the interface directly from a standard browser.

This eliminates the need for:

- installing drivers,
- maintaining operating-system-specific software,
- installing a vendor-specific application,
- or carrying a dedicated programming machine.

The browser interface can provide pages for:

- selecting the active protocol,
- configuring device behavior,
- creating virtual devices,
- viewing logs,
- sending commands,
- defining scripts,
- exporting captured data,
- and monitoring device status.

This browser-based design also gives the project a clear reason to use the Linux capability of the Arduino UNO Q.

---

# Arduino UNO Q Architecture

The **Arduino UNO Q** is central to the project rather than simply being used as a generic processor board.

Pocket Bench is specifically designed around the UNO Q's hybrid architecture.

The two processing environments have different responsibilities.

## Dragonwing Linux Side

The Linux side is intended to handle the high-level functions.

These include:

- web server,
- browser-based user interface,
- Wi-Fi connectivity,
- configuration storage,
- scripting engine,
- virtual-device definitions,
- logging,
- data export,
- and potentially more advanced processing later.

The Linux processor is suitable for these tasks because they involve networking, file handling, a richer application environment, and user-interface logic.

---

## STM32U585 Side

The STM32U585 side is intended to handle the timing-sensitive embedded functions.

These include:

- I²C transactions,
- peripheral-emulation timing,
- UART communication,
- CAN FD communication,
- real-time message handling,
- interface state machines,
- and deterministic protocol behavior.

This split is one of the strongest parts of the project.

The Linux processor provides the flexible application layer, while the STM32U585 acts as the real-time communication engine.

Configuration information can be exchanged between the two sides so that the user can define behavior through the browser while the STM32 executes that behavior in real time.

---

# Example Workflow

A typical Pocket Bench workflow could look like this.

An engineer is developing firmware for a controller that expects an I²C temperature sensor.

The sensor PCB has not arrived.

The engineer connects Pocket Bench to the target board using:

- VCC,
- GND,
- SDA,
- and SCL.

The engineer then opens the Pocket Bench web page from a laptop.

Inside the browser, they select:

**I²C → Peripheral Emulator**

They configure:

- address: `0x48`,
- register `0x00`: temperature,
- register `0x01`: configuration,
- register `0x02`: status.

They may choose to make the temperature register slowly change between predefined values.

Pocket Bench then behaves like that sensor.

The target firmware communicates with Pocket Bench and can be developed and tested before the real sensor hardware arrives.

The same concept could later be repeated for UART peripherals and CAN FD nodes.

---

# Hardware Concept

The hardware is based on:

1. the **Arduino UNO Q**,
2. a custom **Pocket Bench shield**,
3. protection and level-translation circuitry,
4. external interface connectors,
5. and a compact enclosure.

The current design intentionally avoids adding a dedicated screen.

The engineer already has a much better display available on their laptop, tablet, or phone.

This reduces:

- cost,
- enclosure complexity,
- power consumption,
- software duplication,
- and manufacturing complexity.

The UNO Q's own LED matrix can instead be used for simple local status indication.

---

# Custom Pocket Bench Shield

The custom shield is planned to contain the electrical interface circuitry required to safely connect Pocket Bench to external target hardware.

Major blocks include:

## I²C Interface

The I²C path is expected to include:

- bidirectional level translation,
- ESD protection,
- series resistance where appropriate,
- target-voltage reference,
- and an external connector.

A part such as the **PCA9306** is being considered because I²C uses open-drain signaling and requires bidirectional translation.

---

## UART Interface

The UART path requires level translation between the UNO Q logic level and the target system.

The design currently considers a translator such as the **SN74AXC2T45** or a similar device.

The interface will provide:

- TX,
- RX,
- GND,
- and target/reference voltage.

---

## CAN FD Interface

The CAN FD interface will include:

- a CAN FD transceiver,
- protection,
- CAN_H,
- CAN_L,
- ground,
- and switchable 120 Ω termination.

A transceiver such as the **TCAN1044A-Q1** is currently considered.

---

# External Connectors

The current enclosure direction uses **three separate 1×4, 2.54 mm female headers** for the bus interfaces.

The expected pin arrangement is approximately:

## I²C

- VCC / VREF
- GND
- SDA
- SCL

## UART

- VCC / VREF
- GND
- TX
- RX

## CAN FD

- VCC / reference
- GND
- CAN_H
- CAN_L

The design currently favors **female headers** rather than exposed male pins because they are more suitable for a device that may be carried in a pocket or toolbox.

The final connector part will be selected later, and the enclosure openings will then be adjusted to the manufacturer's exact mechanical dimensions.

---

# USB-C

The native Arduino UNO Q USB-C connector remains separately accessible through the enclosure.

It can be used for:

- power,
- development,
- debugging,
- firmware loading,
- and direct board access where needed.

It is intentionally separate from the three target-bus connectors.

---

# Enclosure Design

The enclosure is being developed in **Autodesk Fusion** as part of the Autodesk University 2027 Product contest.

The current concept uses a compact two-part handheld enclosure around the UNO Q and Pocket Bench shield.

The design direction includes:

- rounded outer corners,
- a recessed top panel,
- four status indicators,
- an opening for the UNO Q LED matrix,
- three separate bus-interface openings,
- a dedicated USB-C opening,
- recessed connector bezels,
- and Pocket Bench branding on the top surface.

The enclosure is intended to look like a finished engineering tool rather than a development board placed inside a generic box.

The Fusion design will continue to be refined before the final project submission.

---

# UNO Q Mechanical Integration

The current Fusion design uses the official UNO Q board dimensions:

**68.58 mm × 53.34 mm**

The enclosure and mounting structure are also being aligned to the official UNO-compatible mounting-hole pattern rather than using approximate corner mounting points.

This is important because the final enclosure must physically fit the actual UNO Q without requiring modifications.

The custom shield follows the same mechanical reference so that both boards can be mounted correctly inside the enclosure.

---

# Status Indication

Pocket Bench intentionally avoids a full display.

Instead, the product uses simple local indicators.

The concept currently includes:

- four small status indicators on the top enclosure,
- and access to the UNO Q LED matrix through a dedicated window.

The exact meaning of the four indicators is still flexible, but possibilities include:

- Power,
- Wi-Fi,
- Active Bus,
- Activity / Error.

The LED matrix could show:

- currently selected interface,
- connection status,
- simple symbols,
- activity,
- or error conditions.

---

# Software Concept

The Pocket Bench software is expected to be divided into two main layers.

## Linux Application

The Linux application will manage:

- browser UI,
- configuration,
- logging,
- device profiles,
- scripts,
- saved projects,
- data export,
- and communication with the STM32 side.

A user could save reusable virtual-device profiles such as:

- temperature sensor,
- EEPROM,
- UART modem,
- custom CAN ECU,
- or other test devices.

---

## STM32 Real-Time Firmware

The STM32 firmware will implement:

- protocol drivers,
- peripheral-emulation state machines,
- deterministic response behavior,
- CAN FD frame processing,
- UART RX/TX handling,
- I²C peripheral behavior,
- and communication with the Linux side.

The STM32 is therefore not just an I/O expander. It is the real-time execution engine for the virtual devices.

---

# Scripting and Virtual Devices

One of the most important future software features is a simple scripting or rule system.

The user should be able to define behaviors without recompiling firmware.

Examples might include:

- when register `0x10` is written with `0x01`, set status register `0x11` to `0x80`,
- when UART receives `STATUS?`, respond with `READY`,
- every 100 ms transmit CAN ID `0x321`,
- when CAN ID `0x700` is received, reply with ID `0x708`.

This transforms Pocket Bench from a protocol adapter into a **configurable hardware emulator**.

---

# Logging and Export

Pocket Bench will also provide logging through the Linux side.

Logs may include:

- timestamps,
- transmitted messages,
- received messages,
- bus errors,
- virtual-device state changes,
- and configuration events.

Because the interface is browser-based, logs can later be downloaded in formats such as:

- CSV,
- JSON,
- or plain text.

This allows test results to be saved or included in engineering documentation.

---

# What Pocket Bench Is Not

The scope has intentionally been kept under control.

The first version is **not** intended to be:

- an oscilloscope,
- a logic analyzer,
- a protocol-quality analyzer,
- an analog measurement instrument,
- or a replacement for professional validation equipment.

Logic capture and analog measurement are deliberately outside the initial scope.

The focus is:

> **communication and device emulation during embedded-system bring-up.**

---

# Current Development Scope

The initial target is three reliable protocols rather than a long list of partially implemented features.

The planned first release is therefore:

### I²C
Controller + peripheral emulation

### UART
Terminal + scripted responder

### CAN FD
Transmit/receive + configurable node behavior

SPI has been discussed but is currently considered a possible later extension rather than a requirement for the first version.

---

# Main Technical Risk

The largest technical risk is not the enclosure or the web interface.

It is whether the Arduino UNO Q software stack exposes the required **peripheral/device modes** through the STM32U585 environment.

The hardware capabilities are promising, but the software support—particularly through the Arduino-on-Zephyr stack—must be validated.

The planned validation order is:

1. I²C peripheral mode
2. CAN FD functionality and responder behavior
3. UART scripted operation
4. communication between Linux and STM32
5. SPI only if time allows

This validation should happen before finalizing the custom shield PCB.

---

# Contest Strategy

Pocket Bench is designed specifically to fit the Autodesk University 2027 Product contest well.

It demonstrates several contest-relevant areas at once.

## Arduino UNO Q

The hybrid processor architecture is genuinely useful rather than being included only because the contest requires the board.

Linux handles the rich application environment while the STM32 handles deterministic bus behavior.

## Autodesk Fusion

Fusion is used for:

- enclosure design,
- internal component placement,
- mechanical integration,
- custom PCB development,
- connector alignment,
- and manufacturability work.

## PCBWay

The custom shield and final enclosure are intended to be designed around realistic manufacturing rather than remaining as a breadboard prototype.

## Real Product Potential

Pocket Bench is intended to be useful beyond the contest or Autodesk University.

Possible users include:

- embedded software engineers,
- hardware engineers,
- firmware developers,
- automotive engineers,
- electronics makers,
- students,
- and system-integration teams.

---

# Current Project Status

The project is currently in the **design and feasibility stage**.

Completed or started so far:

- project concept defined,
- primary use case identified,
- three initial protocols selected,
- UNO Q Linux/STM32 architecture defined,
- initial component concept created,
- preliminary BOM started,
- Fusion enclosure designed,
- UNO Q board dimensions corrected,
- mounting-hole pattern aligned with the UNO Q,
- separate external interface openings designed,
- preliminary 2.54 mm female-header concept added,
- Pocket Bench branding added,
- `.f3d` Fusion source file created,
- Hackster project created and marked Work in Progress.

The next major technical step is to receive and validate the Arduino UNO Q, particularly the required peripheral/device modes.

After that, the custom shield schematic, exact connectors, protection circuitry, PCB layout, web UI, and firmware can be finalized.

---

# Final Product Vision

The final Pocket Bench should be a tool an embedded engineer can keep in a laptop bag or on a workbench.

When a project is blocked because some hardware is missing, the engineer should be able to connect Pocket Bench, open a browser, define the missing device, and continue working.

The product is therefore not primarily about examining a communication bus.

Its core purpose is:

> **to remove hardware dependencies from early embedded development by turning the missing device into software-configurable hardware on demand.**

That is the central identity of Pocket Bench:

# **Pocket Bench — The Missing Hardware, On Demand.**
---

# CORRECTIONS TO THIS DOCUMENT (2026-08-14)

Two statements above describe decisions that were later reversed. The
frozen versions (see CLAUDE.md, "Frozen design decisions"):

1. **Status indication.** The shield covers the UNO Q's LED matrix and
   power button — the matrix is NOT usable and the enclosure has no
   matrix window. Status = four LEDs on the shield, read through light
   pipes in the lid.
2. **Connectors.** Target connections are 3.5 mm pluggable TERMINAL
   BLOCKS (4-position, ×3), not 2.54 mm female headers.

Additionally frozen after this document was written: VTARGET is four
fixed presets (1.8/2.5/3.3/5.0 V) behind a physical write-enable switch;
SPI gets routed-but-DNP pads only; USB-C power only, no battery; lid is
a snap-fit insert on an internal shelf, no screws.
