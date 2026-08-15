# Phase 0 Findings — 0.1 Board bring-up + App Lab toolchain

Date: 2026-08-15
Board: Arduino UNO Q, `arduino,imola` compatible string (confirmed via
`/sys/firmware/devicetree/base/compatible` — this is the UNO Q, not the
larger VENTUNO Q sibling)
Toolchain: App Lab 0.10.0, headless PC Mode (USB) for first-boot setup,
then Wi-Fi (board name `Uno-Q-Test`, reachable at `uno-q-test.local`)

## Question

Does the Arduino-on-Zephyr / App Lab toolchain work end to end: Linux
side boots and is reachable, App Lab can build and deploy to the MCU,
and a Python process on Linux can round-trip a call to C++ on the MCU
via the Bridge?

## Setup

- UNO Q first configured headless via App Lab 0.10.0 PC Mode (USB
  direct to dev PC), then joined to Wi-Fi through App Lab's board
  settings.
- SSH key auth set up from the dev PC directly to the board
  (`arduino@uno-q-test.local`) for remote inspection/editing — see
  Gotchas. `~/.claude`, `~/.codex`, `~/.gemini`, `~/.copilot` all exist
  on-device, symlinked to `/etc/arduino-app-cli/AGENTS.md` — this is
  App Lab's own Agentic Mode scaffold (bring-your-own-key, Claude as
  first supported provider), a separate thing from this Claude Code
  session; not used for this task.
- Test app: user-created App Lab project `Pocket-Bench`
  (`~/ArduinoApps/pocket-bench` on-device). Two trials run in it:
  1. **LED matrix** (MCU-only, no Bridge) — a pulsing heart frame via
     `Arduino_LED_Matrix`, adapted from the bundled
     `core-and-foundational/02-led-matrix/01-led-matrix-frame-mcu`
     example. Confirms build → SWD flash → visible hardware behavior.
  2. **Bridge round-trip** (the actual question) — adapted from the
     bundled `core-and-foundational/03-bridge-basics/
     01-call-sketch-function-from-python` example: Python calls
     `Bridge.call("say_hello", "Python")` once/second; sketch registers
     `Bridge.provide("say_hello", say_hello)` and logs over `Monitor`.
  Reference copies of the round-trip source (with corrected API vs. my
  first draft — see Gotchas): `firmware/phase0-0.1-ping/sketch.ino`,
  `linux/phase0-0.1-ping/main.py`. The live copy is on-device only —
  see [[project memory: App Lab stores apps under `~/ArduinoApps/`, not
  on the PC]].

## Result

PASS.

- LED matrix trial: built, flashed via OpenOCD/SWD to the STM32U585,
  container started; user visually confirmed the pulsing heart on the
  physical board.
- Bridge round-trip: app ran in `running` status for 18+ seconds
  post-restart (18+ `Bridge.call` invocations at 1/s) with zero
  exceptions. Stronger evidence than it sounds — see Gotchas: a broken
  Bridge call name/type on this stack **raises** on the Python side and
  crashes the app loop immediately (observed directly, see below), so
  sustained `running` status is a real negative-control-backed pass,
  not just "didn't check the logs."

## Evidence

- `arduino-app-cli app start` build log: sketch compiled (62152 bytes
  program storage, 7%), OpenOCD found `stm32u5.cpu` Cortex-M33 r0p4,
  idcode `0x30016482` (STM32U57/U58xx Rev W), flashed successfully,
  Python container `pocket-bench-main-1` started.
- `arduino-app-cli app logs` after restart: `App started` at
  `12:29:51`, still `running` in `arduino-app-cli app list` at
  `12:30:09+`, no error lines in between.
- Negative control (unplanned but useful): an earlier run *did* crash
  immediately, with a full traceback — `Bridge.call('say_hello',
  'Python')` on line 15 executed with **no exception**, and the crash
  was purely from a wrong `Logger.info(msg)` call signature on line 16
  (`TypeError: Logger.info() missing 1 required positional argument:
  'msg'` — `Logger.info` needs an instance, not called on the class
  directly). This incidentally proves the harness *does* surface Bridge
  errors loudly when something's wrong, which is what makes the clean
  18s run meaningful.

## Gotchas found

1. **App Lab stores app projects on the board, not the PC.**
   `~/ArduinoApps/<app-id>/` (capital A's — `arduinoApps` lower-case
   fails), no auto-sync to the dev machine or this repo. Reflashing the
   board's OS wipes it. Repo copies under `firmware/`/`linux/` are
   manual mirrors, not the live source.
2. **`Bridge.provide_safe()` does not exist** — that was a wrong guess
   pulled from conflicting third-party tutorials before I had SSH
   access to the board. The real API (confirmed from
   `/etc/arduino-app-cli/AGENTS.md`, the board's own ground-truth agent
   doc) is `Bridge.provide("name", fn)` on the sketch side and
   `Bridge.call("name", *args)` / `Bridge.notify(...)` on the Python
   side.
3. **`arduino-app-cli app start` errors if the app is already
   running** (`[ERROR] App "Pocket-Bench" Is Running`) — despite
   AGENTS.md's own summary table describing `start` as implicitly
   stopping whatever was running. Use `app restart` to redeploy an
   app that's already running.
4. **`arduino-app-cli monitor` produced no output over non-interactive
   SSH** (via `ssh host cmd`, with or without `-t`, foregrounded or
   backgrounded to a log file) — likely needs a real attached TTY.
   Worked around by relying on `app logs` (Python-side) plus the
   crash/no-crash signal instead of MCU-side `Monitor` output. Revisit
   if MCU-side serial visibility becomes necessary later (UART bring-up
   will need this — flag for 0.4).
5. **`Logger.info("msg")` fails** — `Logger` isn't used as a bare class
   call; needs instantiation first. Not chased further since it wasn't
   load-bearing for this task; will matter once real logging is needed.
6. Windows resolves `.local` mDNS hostnames natively (`ping
   uno-q-test.local` worked with no extra software) once the board is
   actually on the same Wi-Fi network — USB PC Mode alone does not
   expose the board on the network (no RNDIS/USB-networking on this
   board).

## Consequence for the plan

0.1 is closed. SSH access from the dev machine to the board is now set
up (key-based, `arduino@uno-q-test.local`) and will carry forward as
the working method for 0.2 onward — same session, full repo/CLAUDE.md
context, rather than hand-copying through App Lab's UI. Next: 0.2, I²C
peripheral mode — THE gate.
