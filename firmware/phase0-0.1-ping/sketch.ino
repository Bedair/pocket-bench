// Phase 0 / task 0.1 — Bridge round-trip smoke test, verified working
// on-device via SSH against the real "Pocket-Bench" App Lab project
// (~/ArduinoApps/pocket-bench on Uno-Q-Test). Reference copy for the
// repo; see docs/findings/phase0-0.1.md for the run evidence.
//
// Ground truth for the Bridge API is /etc/arduino-app-cli/AGENTS.md on
// the board itself (App Lab's own agent-instructions file) — it is
// Bridge.provide(), not Bridge.provide_safe() (that name doesn't exist
// and was a wrong guess from conflicting third-party docs found online).

#include "Arduino_RouterBridge.h"

void say_hello(String name) {
    Monitor.print("Hello from ");
    Monitor.println(name);
}

void setup() {
    Monitor.begin(115200);

    Bridge.begin();
    Bridge.provide("say_hello", say_hello);
}

void loop() {
    // Nothing to do here: say_hello runs whenever Python calls it.
}
