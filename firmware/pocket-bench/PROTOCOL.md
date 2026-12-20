# Pocket Bench software, v0.2.2

App Lab app for the Arduino UNO Q with the Pocket Bench shield V1.

```
browser ──socket.io──► python/main.py ──Bridge.call("pb_*")──► sketch (STM32U585) ──► I²C / UART / CAN FD
browser ◄──────────── python/main.py ◄─Bridge.notify(...)─────  sketch
```

| Part | Files | Job |
|---|---|---|
| MCU | `sketch/sketch.ino`, `pb_common.h`, `pb_i2c.h`, `pb_uart.h`, `pb_can.h`, `pb_sched.h`, `pb_selftest.h` | All real-time bus work: transfers, recovery, edge timing, CAN scheduling, status LEDs, self-test |
| Linux | `python/main.py`, `python/dbc.py` | Turns browser requests into MCU calls, forwards live traffic, keeps logs, per-ID CAN statistics, DBC decoding, downloads |
| Browser | `assets/index.html`, `app.js`, `style.css` | I²C, UART, CAN and Self-test pages. Works offline (no CDN, system fonts) |

## Changes in v0.2.2 (from the second hardware regression run)

- UART receive: a 1 ms work item now moves bytes from the core's small Serial1 buffer into a 2 kB buffer in the sketch. Before, bytes were lost while `loop()` was blocked sending a chunk to Linux (512-byte burst: 304 arrived, loss started at byte 144). `uart_stats.dropped` now counts real losses (our buffer full).
- Companion: the stuck-SDA fault ends after at most 2 s (it used to block for 5 s, which broke the first auto-baud rates). No extra jumpers: for the fault the companion switches its I2C target peripheral off at register level and drives A4/A5 as GPIOs (companion firmware 3). Status in registers 0x03/0x04 tells the runner what happened.
- Companion: 74880 baud is programmed directly into the nRF baud register (mbed rounded it down to 57600, so auto-baud was right to report 57600).
- Runner: A1 shows the companion firmware version; A3b and A5 explain their failures.

## Changes in v0.2.1 (from the first hardware regression run)

- **UART auto-baud times only low pulses.** High runs include the idle gap between characters, which real UARTs (the Nano's included) make arbitrary. The polling loop no longer calls `millis()`, and the timing slack is measured from the actual loop speed.
- **Companion:** stuck-SDA through a D2 jumper (the nRF52 I²C target never releases A4), D3 with a pull-up, a sink mode and a pattern command so each UART direction is tested on its own, and USB prints only while a monitor is open.
- **Runner:** the DBC is embedded; the UART check is split into A3a (to the companion), A3b (from the companion) and A3c (64-byte echo); auto-baud failures print pulses, fit and shortest pulse.

## What's new in v0.2

| Feature | Where | What it does |
|---|---|---|
| I²C bus health | MCU `pb_i2c_health` | Samples SDA/SCL while idle, and tests for external pull-ups against the MCU's internal pull-down |
| I²C bus recovery | MCU `pb_i2c_recover` | Clocks SCL (up to 16 times) until a stuck target releases SDA, sends a STOP, resets the I2C2 peripheral |
| Register explorer | MCU `pb_i2c_dump` + UI | Reads 0x00–0xFF in bursts or one register at a time; highlights changes since the last read and differences from a baseline; click a register to write it |
| Write, wait, read | MCU `pb_i2c_xfer(…, wait_ms)` | Write, STOP, wait, then read, for sensors that need measurement time |
| UART auto-baud | MCU `pb_uart_autobaud` | Times RX edges with the CPU cycle counter. Picks the standard rate that explains the most pulse widths, refines it by least squares, reports non-standard rates as measured |
| UART custom baud | UI | Any rate from 300 to 3,000,000 |
| UART triggers | UI | Highlight lines matching patterns (with a count), show only matching lines, restart timing on a pattern (e.g. a boot banner) |
| CAN per-ID analysis | Python + UI | Per ID: count, average period, min–max (jitter), rate, bytes that changed in the last second or since clearing |
| CAN bus load | MCU + Python | The MCU adds up each frame's time on the wire (RX and TX, including frames dropped on the way to Linux); Python turns it into % |
| CAN error events | MCU | Counts bus error codes (stuff, form, bit, CRC) as sampled; shown per second |
| CAN TX scheduler | MCU `pb_sched.h` | Up to 8 periodic frames timed on the MCU (delayable work item plus a short busy-wait), with alive counter (nibble or byte) and checksum (CRC-8 SAE J1850, XOR, sum). The counter can be frozen to test the ECU's reaction |
| DBC decoding | Python `dbc.py` + UI | Load a DBC in the browser; signals decoded with names, units and value labels; up to 4 live plots (30 s window); signals CSV. The DBC is remembered across restarts |
| Stale CAN counters | MCU | After a no-ACK test (e.g. the self-test), the counters stay high. With no new errors for 5 s the hint says so and the LED goes back to blue |

The DBC reader is checked against cantools on 7,230 decoded values: Intel and Motorola byte order, signed, multiplexed, 29-bit. The auto-baud algorithm is checked on synthetic traffic at 13 rates including 74880 and a non-standard 100 kbaud, with timing jitter and interrupt delays.

## Design rules

- **Strings on the Bridge.** Every RPC argument and result is an `int`, `bool` or `String`. Byte data is hex text.
- **Messages under 256 bytes** (the Bridge limit). UART TX is split into 100-byte chunks, CAN RX batched to about 120 characters, register dumps to 64 bytes per call.
- **Bridge bandwidth is about 11 kB/s** (LPUART at 115200). Sustained UART RX above roughly 4 kB/s, or very busy CAN buses, drops data on the way to Linux. Drops are counted (`dropped`); bus load and per-frame statistics on the MCU are not affected.
- **`provide_safe` everywhere.** Handlers run between two `loop()` passes. Long ones (CAN autobaud ~2.5 s, UART autobaud ≤1.5 s, self-test ~1 s) pause live forwarding while they run. The TX scheduler keeps running, because it runs in the system work queue, not in `loop()`.
- **The CAN library is used once, for pin mux and init** (`CAN.begin()` then `CAN.end()`). After that the sketch drives FDCAN1 through the Zephyr CAN API.
- **CAN frames nobody acknowledges are cancelled after 250 ms** by stopping and restarting the controller (this applies to scheduled frames too).
- **Raw registers are touched only where the Arduino API has no equivalent:** GPIOB input/mode for I²C recovery and auto-baud, I2C2 CR1.PE for the I²C reset, FDCAN1 PSR for error codes, DWT cycle counter for edge timing.

## MCU RPCs (Linux → MCU, `Bridge.call`)

| Name | Arguments | Returns |
|---|---|---|
| `pb_hello` | – | `"PocketBench,0.2.0,fd=1,oneshot=0"` |
| `pb_stream` | `bus "uart"\|"can"`, `on bool` | `1` on, `0` off, `-1` unknown bus |
| `pb_i2c_cfg` | `hz` | Applied clock in Hz |
| `pb_i2c_scan` | – | `"3C,42"`: hex addresses that ACK |
| `pb_i2c_xfer` | `addr`, `write_hex`, `read_len`, `wait_ms` | `"OK:<hex>"` or `"ERR:<code>"`: 2 address NACK, 3 data NACK, 4 bus error, 5 timeout, `short:<n>` |
| `pb_i2c_dump` | `addr`, `start_reg`, `count ≤ 64`, `one_by_one` | `"OK:<hex>"` or `"ERR:<code>:<reg>"` |
| `pb_i2c_health` | – | `"sda=<0..100>,scl=<0..100>,pu_sda=<0\|1>,pu_scl=<0\|1>"` (% of samples high; pull-up present) |
| `pb_i2c_recover` | – | `"OK:<clocks>"`, `"ERR:scl_low"`, `"ERR:sda_low:<clocks>"` |
| `pb_uart_cfg` | `baud`, `fmt "8N1"\|"8E1"\|"8O1"\|"8N2"\|"7E1"` | Applied baud |
| `pb_uart_tx` | `hex` (≤100 bytes) | Bytes written, `-1` bad hex |
| `pb_uart_stats` | – | `"rx,tx,dropped,baud,fmt"` |
| `pb_uart_autobaud` | – | `"<baud>,<score%>,<ones%>,<pulses>,<shortest_ns>,<measured>"`; baud 0 = no traffic or no UART timing |
| `pb_can_cfg` | `mode`, `bitrate`, `data_bitrate`, `filter_id`, `filter_mask`, `filter_ext` | `"OK"` or `"ERR:<step>:<errno>"` |
| `pb_can_tx` | `id`, `flags`, `hex` | `0` queued; `-16` busy; `-22` bad frame; `-95` FD frame while not in FD mode |
| `pb_can_status` | – | `"state,tec,rec,lecmask,rx,tx,drop,txerr,noack,hint,mode,br,dbr,inflight,errev,wire_x10us,now_us"` |
| `pb_can_clear` | – | `0` |
| `pb_can_autobaud` | – | `"best=500000;1000000:0:127;…"` as `rate:frames:rx_errors` (listen-only) |
| `pb_can_sched_set` | `slot 0..7`, `id`, `flags`, `hex`, `period_ms`, `cnt_byte`, `cnt_mode`, `crc_type`, `crc_byte` | `"OK"` or `"ERR:slot\|period\|frame\|fd_mode_off\|counter_byte\|crc_byte\|counter_is_crc"` |
| `pb_can_sched_ctl` | `slot` (−1 = all), `cmd` 0 stop, 1 start, 2 delete, 3 freeze counter, 4 unfreeze | `0` / `-1` |
| `pb_can_sched_list` | – | `"slot,id_hex,flags,period_ms,running,freeze,sent,skipped,counter;…"` |
| `pb_selftest` | `"all"\|"uart"\|"i2c"\|"can"` | `"uart=PASS;i2c=PASS:42;can=FAIL:<reason>;"` (pauses the scheduler while it runs) |

**Constants:**
- **CAN mode bits:** 1 FD, 2 listen-only, 4 loopback, 8 one-shot.
- **Frame flags:** 1 29-bit, 2 FD, 4 BRS, 8 remote, 16 ESI.
- **`cnt_mode`:** 0 off, 1 low nibble, 2 high nibble, 3 byte.
- **`crc_type`:** 0 none, 1 CRC-8 SAE J1850 (poly 0x1D, init 0xFF, xor 0xFF, over all bytes except the checksum byte), 2 XOR, 3 sum.
- **`hint`:** `noise`, `noack`, `busoff`, `errors`, `stale`, or empty.
- **`wire_x10us`** is cumulative time on the wire in 0.1 µs units (wraps; use deltas). **`now_us`** is the MCU's `micros()`.

## MCU notifications (MCU → Linux, `Bridge.notify`)

| Name | Payload |
|---|---|
| `pb_can_rx` | `"ts_us,id_hex,flags,data_hex;…"`; ts is the MCU's `micros()` (wraps every ~71 min), a remote frame ends with `r<len>` |
| `pb_uart_rx` | Hex of received bytes, up to 80 per message |
| `pb_event` | `"can_noack"` (at most every 2 s) |

## Browser ↔ Linux (socket.io via the WebUI brick)

- **Request:** `rpc` with `{rid, op, args}`; **answer:** `rpc_response` with `{rid, ok, result | error}`.
- **Ops:** `hello`, `stream`, `selftest`, `i2c_scan`, `i2c_xfer`, `i2c_cfg`, `i2c_dump`, `i2c_health`, `i2c_recover`, `uart_cfg`, `uart_tx`, `uart_stats`, `uart_autobaud`, `can_cfg`, `can_tx`, `can_status`, `can_clear`, `can_autobaud`, `sched_set`, `sched_ctl`, `sched_list`, `dbc_load`, `dbc_clear`, `dbc_series`.
- **Pushes:**
  - `can_rx` `{frames[], skipped}` every 100 ms (≤300 frames to the view; all go to the log and statistics)
  - `can_ids` `{ids[], signals[], now}` every 500 ms
  - `can_status` every 500 ms (includes `load` % and `err_rate`)
  - `uart_rx` `{host, hex}`
  - `event` `{name}`
- **Downloads:** `GET /api/can_log.csv` (last 20,000 frames), `/api/uart_log.txt`, `/api/signals.csv` (decoded signal history).
- **Stored on the board:** the last DBC, in `python/data/` (ignored by git).

## Status LEDs on the shield

| LED | Colour | Meaning |
|---|---|---|
| All | Red → green → blue sweep | Boot |
| CAN | White | Waiting for the Linux side |
| Any | Blue | Configured and idle |
| I²C | Green / red flash | ACK / NACK; health check OK / problem |
| UART | Green / cyan flash | Received / sent; auto-baud found / not found |
| CAN | Green / cyan flash | Frame received / sent |
| CAN | Amber blinking | Noise: termination missing or wrong bitrate |
| CAN | Magenta blinking | No ACK |
| CAN | Amber steady | Error counters rising |
| CAN | Red | Bus-off |

## Developing without the board

`dev/sim/arduino/router_bridge.py` is a fake MCU that speaks the exact `pb_*` protocol and behaves like the planned companion board:
- **CAN:** 0x100 every 10 ms with an alive counter and CRC-8, 0x200 ramp every 100 ms, a multiplexed 29-bit message
- **I²C:** a register device at 0x42; writing `F0 01` makes it hold SDA low
- **UART:** heartbeat and error lines

`dev/example.dbc` decodes that traffic.

```
git clone https://github.com/arduino/app-bricks-py
pip install fastapi fastapi-socketio python-socketio "uvicorn[standard]"
PB_ASSETS=assets PB_DATA=/tmp/pbdata PYTHONPATH=dev/sim:app-bricks-py/src python3 python/main.py    # open http://localhost:7000
```

On Windows PowerShell: `$env:PB_ASSETS="assets"; $env:PB_DATA="$env:TEMP\pbdata"; $env:PYTHONPATH="dev/sim;app-bricks-py/src"`.

## Not yet verified on hardware (check first on the board)

- The sketch is compiled only against mocked Zephyr headers here. The first App Lab build is the real test. Most likely issue: a Zephyr symbol the sketch loader does not export (`k_work_init_delayable` and `k_work_schedule` are in its export list).
- Scheduler timing precision (target ±0.5 ms at 20 ms) needs measuring, ideally with the companion board.
- I²C recovery bit-bangs PB10/PB11 and toggles I2C2 PE; test it with a target forced to hold SDA low.
- Auto-baud polls PB7 without disabling interrupts. It tolerates interrupt delays in the simulation; real accuracy at 921600 needs confirming.

## Automated regression (dev/companion + dev/regression)

The **companion** is `dev/companion/Nano33_Companion/Nano33_Companion.ino`, an Arduino Nano 33 BLE / BLE Sense acting as a scriptable I²C target at 0x42 and a UART peer. It causes faults on command: hold SDA low, switch baud rate, print a boot log. The register map and commands are in the sketch header.

**Wiring** (Nano on its own USB, S1 OFF, S2 ON, nothing on J3):
- J1 SDA → A4, J1 SCL → A5
- No jumpers on the Nano: the stuck-SDA fault uses A4/A5 directly (companion firmware 3)
- J2 TX → D0, J2 RX → D1
- GND → GND

**Run:**

```
pip install "python-socketio[client]"
python dev/regression/run_regression.py --url <dashboard URL>
python dev/regression/run_regression.py --url <dashboard URL> --only A9 C1   # selected checks
```

The runner prints PASS/FAIL per check and saves an HTML and JSON report in `regression_reports/`. It exits with 1 if anything failed, so it can gate a commit.

**What runs without a second CAN node:** the CAN checks use the controller's internal loopback for the scheduler, counter, CRC, freeze, per-ID timing, DBC and bus load; one real no-ACK frame; and the built-in self-test. Checks that need a real peer (classic/FD echo, bitrate detection against a peer, bus-load burst) wait for a CAN-capable companion.

**Note:** an nRF52840 cannot produce 460800 and 921600 exactly. Its UART runs about 2 % fast (470588 and 941176 baud). Auto-baud reports the measured rate in that case, which is the honest answer, and the check allows 3 %.

**Simulated companion:** `PB_SIM_COMPANION=1` makes `dev/sim` behave like this setup, so the suite also runs on a PC (19/19 pass there).
