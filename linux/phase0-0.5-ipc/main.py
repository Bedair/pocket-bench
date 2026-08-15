# SPDX-FileCopyrightText: Copyright (C) Pocket Bench project
#
# SPDX-License-Identifier: MIT
#
# Phase 0 / task 0.5 -- Linux <-> STM32 IPC, the architecture's spine.
# Reads config.json fresh on every poll from the sketch -- editing that
# file (a JSON config blob, same idea as the real shared/ schema will
# be) changes MCU behavior with zero reflash and no Python restart.
#
# Live copy: ~/ArduinoApps/pocket-bench/python/main.py on the board.

import json
import os

from arduino.app_utils import App, Bridge

CONFIG_PATH = os.path.join(os.path.dirname(__file__), "config.json")


def get_config():
    try:
        with open(CONFIG_PATH) as f:
            cfg = json.load(f)
        return str(cfg.get("pattern", "off"))
    except Exception:
        return "off"


Bridge.provide("get_config", get_config)

App.run()
