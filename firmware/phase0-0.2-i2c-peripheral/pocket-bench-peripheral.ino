// SPDX-FileCopyrightText: Copyright (C) Pocket Bench project
//
// SPDX-License-Identifier: MIT
//
// Phase 0 / task 0.2 -- THE gate. Registers the STM32U585 as an I2C
// peripheral (slave) on bus A (D20=SDA/PB11, D21=SCL/PB10, I2C2),
// fixed address 0x42. Single-byte "register": a master write stores
// a byte, a master read returns whatever was last stored (starts at
// 0x00). Logs over Monitor (arduino-app-cli monitor) for visibility,
// though monitor didn't cooperate over non-interactive SSH in 0.1 --
// rely on the master board's own Serial output as the primary signal.
//
// Live copy: ~/ArduinoApps/pocket-bench/sketch/sketch.ino on the board.

#include <Wire.h>

#define I2C_PERIPHERAL_ADDR 0x42

volatile uint8_t reg = 0x00;

void onReceiveHandler(int numBytes) {
    while (Wire.available()) {
        reg = Wire.read();
    }
}

void onRequestHandler() {
    Wire.write(reg);
}

void setup() {
    Monitor.begin(115200);
    Monitor.println("Pocket Bench: I2C peripheral mode, addr 0x42, bus A (D20/D21)");

    Wire.begin(I2C_PERIPHERAL_ADDR);
    Wire.onReceive(onReceiveHandler);
    Wire.onRequest(onRequestHandler);
}

void loop() {
}
