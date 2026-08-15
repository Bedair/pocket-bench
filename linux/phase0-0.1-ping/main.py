# Phase 0 / task 0.1 — Bridge round-trip smoke test, verified working
# on-device via SSH against the real "Pocket-Bench" App Lab project
# (~/ArduinoApps/pocket-bench on Uno-Q-Test). Reference copy for the
# repo; see docs/findings/phase0-0.1.md for the run evidence.
#
# App Lab's App framework owns the process lifecycle: initialize at
# module level and end with App.run(user_loop=...) — no __main__ guard,
# no return-value handling of Bridge.call() needed for this smoke test.

import time

from arduino.app_utils import App, Bridge


def loop():
    time.sleep(1)
    Bridge.call("say_hello", "Python")  # calls say_hello() registered in sketch.ino


App.run(user_loop=loop)
