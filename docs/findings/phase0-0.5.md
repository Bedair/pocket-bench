# Phase 0 Findings — 0.5 Linux↔STM32 IPC (architecture's spine)

Date: 2026-08-15
Board: Arduino UNO Q (`arduino,imola`), App Lab 0.10.0

## Question

Can a config blob sent from the Linux side change the MCU's behavior
without reflashing the sketch? Per `docs/build-plan.md`, this is one of
Phase 0's two named exit-criteria items (alongside 0.2) and "the
architecture's spine" — the whole product model (Dragonwing serves a
web UI and pushes config; STM32U585 just walks tables) depends on this
working.

## Setup

- Sketch flashed **once**: `firmware/phase0-0.5-ipc/sketch.ino`. Polls
  `Bridge.call("get_config").result(cfg)` every loop iteration and
  switches the LED matrix pattern (`off` / `heart` pulse / `blink` all
  8x13 pixels) based on the returned string. Same sketch-side pull
  idiom as Arduino's own bundled `mascot-jump-game` example
  (`Bridge.call("get_led_state").result(...)`), reused instead of
  inventing a new pattern.
- Python: `linux/phase0-0.5-ipc/main.py`. Registers
  `Bridge.provide("get_config", get_config)`, where `get_config()`
  re-reads `config.json` from disk **on every single poll** — no
  caching, no restart needed to pick up a change.
- "Sending a config blob from a Linux script":
  `linux/phase0-0.5-ipc/send_config.sh <off|heart|blink>` — an SSH
  one-liner that overwrites `config.json` on the board. Crude stand-in
  for what the real Phase 3 web backend will do (write a JSON blob per
  the eventual `shared/` schema); not touching `shared/` yet since the
  real schema is Phase 1.4, not Phase 0.

## Result

**PASS.**

## Evidence

Sequence run live, one flash, app never restarted in between:

1. Flashed sketch + started app with `config.json = {"pattern": "off"}`
   — matrix blank.
2. `send_config.sh heart` (edited `config.json` only) — user confirmed:
   "I see the heart blinking."
3. `send_config.sh blink` (edited `config.json` only, same running
   app, same flash) — user confirmed: "I see the full matrix
   blinking."
4. Reset to `off` for a clean end state.

Three distinct, visually confirmed MCU behaviors from one flash,
driven entirely by editing a file on the Linux side. No `app restart`,
no `app start`, no reflash between steps 2 and 3.

## Gotchas found

- `arduino-app-cli app restart` on this run printed
  `[ERROR] App "Pocket-Bench" Is Running` immediately after also
  printing a successful `Stopping... Stopped` sequence — looked like
  the command's own post-stop status check raced against the stop it
  had just issued. Actual state (checked via `app list`) was correctly
  `stopped`; a plain `app start` right after worked fine. Not chased
  further — noted here in case it recurs on 0.3/0.4/0.6.
- No new Bridge/API surprises — `Bridge.provide`/`Bridge.call(...).
  result(...)` behaved exactly as documented in
  `/etc/arduino-app-cli/AGENTS.md` and demonstrated in the bundled
  example, per [[app_lab_ground_truth]].

## Consequence for the plan

**Phase 0's exit criteria are now fully met** — both 0.2 (I²C
peripheral mode) and 0.5 (Linux↔STM32 IPC) pass. Per `docs/build-plan.md`,
Phase 1 (breadboard prototype) can start. 0.3 (I²C controller mode),
0.4 (UART), and 0.6 (CAN FD loopback) are still worth doing for their
own findings and to de-risk Phase 1, but are no longer gating anything.
