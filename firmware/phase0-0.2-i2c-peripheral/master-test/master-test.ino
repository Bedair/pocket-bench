// SPDX-FileCopyrightText: Copyright (C) Pocket Bench project
//
// SPDX-License-Identifier: MIT
//
// Phase 0 / task 0.2 -- throwaway I2C master/controller test jig.
// Runs on any second Arduino board (classic Arduino IDE, standard
// Wire library) -- NOT part of the Pocket Bench product. Writes a
// byte to the UNO Q peripheral (see ../pocket-bench-peripheral.ino,
// addr 0x42 on its bus A / D20-D21), then reads it back and prints
// the round-trip result over Serial.
//
// Wiring: this board's SDA/SCL -> UNO Q D20/D21, common GND, pull-ups
// to 3.3V if not already present. See ../README.md.

#include <Wire.h>

#define PERIPHERAL_ADDR 0x42

void setup() {
    Serial.begin(115200);
    while (!Serial) {
        ; // wait for USB serial on boards that need it (e.g. Leonardo/R4)
    }
    delay(1000);

    Wire.begin(); // master mode
    Serial.println("Pocket Bench I2C master test -- writing/reading addr 0x42");
}

void loop() {
    const uint8_t testValue = 0xA5;

    Wire.beginTransmission(PERIPHERAL_ADDR);
    Wire.write(testValue);
    uint8_t writeResult = Wire.endTransmission();
    Serial.print("Write 0x");
    Serial.print(testValue, HEX);
    Serial.print(" -> endTransmission() = ");
    Serial.print(writeResult);
    Serial.println(writeResult == 0 ? " (OK)" : " (ERROR)");

    delay(100);

    uint8_t received = Wire.requestFrom(PERIPHERAL_ADDR, (uint8_t)1);
    if (received && Wire.available()) {
        uint8_t val = Wire.read();
        Serial.print("Read back: 0x");
        Serial.print(val, HEX);
        Serial.println(val == testValue ? "  ROUND-TRIP OK" : "  MISMATCH");
    } else {
        Serial.println("No response from peripheral (NACK/timeout)");
    }

    Serial.println();
    delay(1500);
}
