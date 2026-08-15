// SPDX-FileCopyrightText: Copyright (C) Pocket Bench project
//
// SPDX-License-Identifier: MIT
//
// Phase 0 / task 0.5 -- Linux <-> STM32 IPC, the architecture's spine.
// This sketch is flashed ONCE. It polls a config value from Python
// every loop (Bridge.call("get_config"), same pull idiom as Arduino's
// own bundled mascot-jump-game example) and changes the LED matrix
// pattern accordingly. Python re-reads config.json from disk on every
// poll -- so both the MCU behavior AND the Python-side config can
// change live, with zero reflash and not even a Python restart.
//
// Live copy: ~/ArduinoApps/pocket-bench/sketch/sketch.ino on the board.

#include <Arduino_RouterBridge.h>
#include <Arduino_LED_Matrix.h>

Arduino_LED_Matrix matrix;

const uint8_t FRAME_SIZE = 8 * 13;

uint8_t heart_bright[FRAME_SIZE] = {
    0, 7, 7, 0, 0, 0, 0, 0, 0, 0, 7, 7, 0,
    7, 7, 7, 7, 0, 0, 0, 0, 0, 7, 7, 7, 7,
    7, 7, 7, 7, 7, 0, 0, 0, 7, 7, 7, 7, 7,
    7, 7, 7, 7, 7, 7, 0, 7, 7, 7, 7, 7, 7,
    0, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 0,
    0, 0, 7, 7, 7, 7, 7, 7, 7, 7, 7, 0, 0,
    0, 0, 0, 7, 7, 7, 7, 7, 7, 7, 0, 0, 0,
    0, 0, 0, 0, 7, 7, 7, 7, 7, 0, 0, 0, 0
};

uint8_t heart_dim[FRAME_SIZE] = {
    0, 3, 3, 0, 0, 0, 0, 0, 0, 0, 3, 3, 0,
    3, 3, 3, 3, 0, 0, 0, 0, 0, 3, 3, 3, 3,
    3, 3, 3, 3, 3, 0, 0, 0, 3, 3, 3, 3, 3,
    3, 3, 3, 3, 3, 3, 0, 3, 3, 3, 3, 3, 3,
    0, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 0,
    0, 0, 3, 3, 3, 3, 3, 3, 3, 3, 3, 0, 0,
    0, 0, 0, 3, 3, 3, 3, 3, 3, 3, 0, 0, 0,
    0, 0, 0, 0, 3, 3, 3, 3, 3, 0, 0, 0, 0
};

uint8_t all_on[FRAME_SIZE];
uint8_t all_off[FRAME_SIZE];

unsigned long lastUpdate = 0;
bool blinkState = false;
String currentPattern = "off";

void setup() {
    Monitor.begin(115200);
    matrix.begin();
    matrix.setGrayscaleBits(3);
    matrix.clear();

    for (uint8_t i = 0; i < FRAME_SIZE; i++) {
        all_on[i] = 7;
        all_off[i] = 0;
    }

    Bridge.begin();
}

void loop() {
    String cfg;
    bool ok = Bridge.call("get_config").result(cfg);
    if (ok) {
        currentPattern = cfg;
    }

    unsigned long now = millis();

    if (currentPattern == "heart") {
        if (now - lastUpdate >= 500) {
            lastUpdate = now;
            blinkState = !blinkState;
            matrix.draw(blinkState ? heart_bright : heart_dim);
        }
    } else if (currentPattern == "blink") {
        if (now - lastUpdate >= 150) {
            lastUpdate = now;
            blinkState = !blinkState;
            matrix.draw(blinkState ? all_on : all_off);
        }
    } else {
        matrix.clear();
    }

    delay(50);
}
