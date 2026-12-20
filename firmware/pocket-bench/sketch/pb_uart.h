// Pocket Bench - UART on J2 (D0 = RX from target, D1 = TX to target). Header UART is Serial1.
#pragma once
#include "pb_common.h"
#include <Arduino_RouterBridge.h>
#include <zephyr/kernel.h>

#define PB_UART Serial1
static StatusLed ledUart{&LED_UART};
static uint32_t uartBaud = 115200;
static String uartFmt = "8N1";
static uint32_t uartRxBytes = 0, uartTxBytes = 0, uartDropped = 0;

static uint16_t uartConfigFor(const String &f) {
  if (f == "8E1") return SERIAL_8E1;
  if (f == "8O1") return SERIAL_8O1;
  if (f == "8N2") return SERIAL_8N2;
  if (f == "7E1") return SERIAL_7E1;
  return SERIAL_8N1;
}

// ---- receive path ----
// The core's Serial1 receive buffer is small and loop() is blocked for ~15 ms each time a chunk is
// sent to Linux (Bridge.notify on the 115200 link). A work item on the system work queue (it
// preempts loop()) therefore moves received bytes every millisecond into a larger buffer here.
// Single producer (work item) / single consumer (loop): no lock needed.
static const uint16_t UART_RING = 2048;                   // power of two
static uint8_t uartRing[UART_RING];
static volatile uint16_t uartHead = 0, uartTail = 0;
static volatile bool uartDrainPaused = false;
static struct k_work_delayable uartWork;

static void uartDrainTick(struct k_work *) {
  if (!uartDrainPaused) {
    while (PB_UART.available()) {
      int c = PB_UART.read();
      if (c < 0) break;
      uint16_t h = uartHead, nx = (uint16_t)((h + 1) & (UART_RING - 1));
      if (nx == uartTail) { uartDropped++; continue; }    // our buffer full: Linux link too slow
      uartRing[h] = (uint8_t)c;
      uartHead = nx;
    }
  }
  k_work_schedule(&uartWork, K_MSEC(1));
}
static inline bool uartAvail() { return uartHead != uartTail; }
static inline int uartGet() {
  uint16_t t = uartTail;
  if (t == uartHead) return -1;
  uint8_t c = uartRing[t];
  uartTail = (uint16_t)((t + 1) & (UART_RING - 1));
  return c;
}
static void uartFlushRx() {
  uartDrainPaused = true;
  while (PB_UART.available()) PB_UART.read();
  uartTail = uartHead;
  uartDrainPaused = false;
}

static void uartBegin() {
  PB_UART.begin(uartBaud, uartConfigFor(uartFmt));
  ledUart.setBase(C_BLUE);
  k_work_init_delayable(&uartWork, uartDrainTick);
  k_work_schedule(&uartWork, K_MSEC(10));
}

// pb_uart_cfg(baud, "8N1") -> applied baud
static int pb_uart_cfg(int baud, String fmt) {
  if (baud < 300) baud = 300;
  if (baud > 3000000) baud = 3000000;
  uartBaud = (uint32_t)baud;
  uartFmt = fmt.length() ? fmt : String("8N1");
  uartDrainPaused = true;
  PB_UART.end();
  PB_UART.begin(uartBaud, uartConfigFor(uartFmt));
  uartDrainPaused = false;
  uartFlushRx();
  return (int)uartBaud;
}

// pb_uart_tx(hex) -> bytes written, -1 bad hex
static int pb_uart_tx(String hex) {
  uint8_t buf[100];
  int n = hexDecode(hex, buf, sizeof(buf));
  if (n < 0) return -1;
  PB_UART.write(buf, n);
  PB_UART.flush();
  uartTxBytes += n;
  if (n) ledUart.pulse(C_CYAN);
  return n;
}

// Called from loop(): forward received bytes to Linux in chunks.
// The Bridge link to Linux is 115200 baud and the payload is hex, so sustained target output
// above ~4 kB/s will overflow; bursts are fine thanks to the local buffer.
static uint8_t uartChunk[80];
static int uartChunkLen = 0;
static uint32_t uartChunkT0 = 0;

static void uartPoll(bool streaming) {
  while (uartAvail()) {
    int c = uartGet();
    if (c < 0) break;
    uartRxBytes++;
    if (!streaming) continue;
    if (uartChunkLen == 0) uartChunkT0 = millis();
    if (uartChunkLen < (int)sizeof(uartChunk)) uartChunk[uartChunkLen++] = (uint8_t)c;
    else uartDropped++;
    if (uartChunkLen >= (int)sizeof(uartChunk)) break;
  }
  if (uartChunkLen && (uartChunkLen >= (int)sizeof(uartChunk) || millis() - uartChunkT0 > 15)) {
    String s; s.reserve(uartChunkLen * 2 + 2);
    hexAppend(s, uartChunk, uartChunkLen);
    Bridge.notify("pb_uart_rx", s);
    uartChunkLen = 0;
    ledUart.pulse(C_GREEN);
  }
}

// pb_uart_stats() -> "rx,tx,dropped,baud,fmt"   (dropped: bytes lost because Linux could not keep up)
static String pb_uart_stats() {
  return String(uartRxBytes) + "," + uartTxBytes + "," + uartDropped + "," + uartBaud + "," + uartFmt;
}

// ---- auto-baud ----
// Times the low pulses on the RX pin (D0 = PB7) with the CPU cycle counter while the target talks,
// then picks the standard rate whose bit time explains the most pulse widths (each width must be
// a whole number of bits). Needs the target to be sending; listens for up to 1.5 s.
static const int UART_RX_PIN = 7;                         // PB7
static const uint32_t UART_RATES[] = {300, 1200, 2400, 4800, 9600, 14400, 19200, 28800, 38400, 57600,
                                      74880, 76800, 115200, 128000, 230400, 250000, 460800, 500000,
                                      921600, 1000000, 1500000, 2000000};

static uint32_t cyclesPerUs() {
  cycEnable();
  uint32_t c0 = cycNow(), u0 = micros();
  delay(5);
  uint32_t c1 = cycNow(), u1 = micros();
  uint32_t us = u1 - u0;
  return us ? (c1 - c0) / us : 160;
}

// pb_uart_autobaud() -> "<baud>,<score%>,<ones%>,<pulses>,<shortest_ns>,<measured>"
//   baud = 0: not enough traffic or no UART timing found. baud is a standard rate when one is within
//   1.5 % of the measurement, otherwise the measured rate itself (non-standard targets).
static String pb_uart_autobaud() {
  static uint32_t widths[400];
  const uint32_t cpu = cyclesPerUs();
  const uint32_t maxW = cpu * 15000;                      // ignore lows longer than 15 ms (breaks)
  const uint32_t limit = cpu * 1500000u;                  // listen for at most 1.5 s
  int n = 0;
  uint32_t iters = 0;
  const uint32_t tStart = cycNow();
  uartDrainPaused = true;                                 // keep the 1 ms work item from stretching pulses
  int prev = gpiobIn(UART_RX_PIN);
  uint32_t tFall = 0;
  bool haveFall = false;
  // Only LOW pulses are timed: a low run (start bit + 0-bits) always lies inside one character, so it
  // is a whole number of bits. High runs include the idle gap between characters, which is arbitrary.
  // No millis() in this loop: one pass is a few tens of nanoseconds.
  while (n < (int)(sizeof(widths) / sizeof(widths[0]))) {
    uint32_t t = cycNow();
    if (t - tStart > limit) break;
    int v = gpiobIn(UART_RX_PIN);
    iters++;
    if (v != prev) {
      if (!v) { tFall = t; haveFall = true; }
      else if (haveFall) { uint32_t w = t - tFall; if (w < maxW) widths[n++] = w; }
      prev = v;
    }
  }
  const uint32_t loopCyc = iters ? (cycNow() - tStart) / iters : 20;
  uartDrainPaused = false;
  if (n < 20) return String("0,0,0,") + n + ",0,0";
  uint32_t minW = 0xFFFFFFFF;
  for (int i = 0; i < n; i++) if (widths[i] < minW) minW = widths[i];
  const float slack = 2.0f * loopCyc + cpu * 0.05f;       // two polling periods + 50 ns
  // 1) Which standard rate explains the most widths as whole numbers of bits?
  uint32_t best = 0; int bestScore = -1, bestOnes = 0;
  for (uint32_t rate : UART_RATES) {
    float bit = (float)cpu * 1e6f / rate;                 // bit time in cycles
    int fit = 0, ones = 0;
    for (int i = 0; i < n; i++) {
      int ki = (int)((float)widths[i] / bit + 0.5f);
      if (ki < 1 || ki > 10) continue;
      float err = fabsf((float)widths[i] - ki * bit);
      if (err <= 0.15f * bit + slack) { fit++; if (ki == 1) ones++; }
    }
    int score = fit * 100 / n, onesPct = ones * 100 / n;
    if (onesPct >= 3 && score > bestScore) { best = rate; bestScore = score; bestOnes = onesPct; }
  }
  // 2) Measure the bit time precisely (least squares over the fitting widths). Close neighbours such
  //    as 74880 / 76800 are separated here. Non-standard rates fall back to the shortest pulses.
  float bit = 0;
  if (bestScore >= 70) {
    bit = (float)cpu * 1e6f / best;
  } else {
    for (int i = 1; i < n; i++) {                         // insertion sort (n <= 400, runs once)
      uint32_t v = widths[i]; int j = i - 1;
      while (j >= 0 && widths[j] > v) { widths[j + 1] = widths[j]; j--; }
      widths[j + 1] = v;
    }
    bit = (float)widths[n / 10];                          // 10th percentile ~ one bit
  }
  int fit = 0;
  for (int pass = 0; pass < 2; pass++) {
    float sw = 0, sk = 0; fit = 0;
    for (int i = 0; i < n; i++) {
      int ki = (int)((float)widths[i] / bit + 0.5f);
      if (ki < 1 || ki > 10) continue;
      if (fabsf((float)widths[i] - ki * bit) <= 0.15f * bit + slack) { sw += widths[i]; sk += ki; fit++; }
    }
    if (sk > 0) bit = sw / sk;
  }
  int score = fit * 100 / n;
  uint32_t measured = (score >= 70 && bit > 0) ? (uint32_t)((float)cpu * 1e6f / bit + 0.5f) : 0;
  best = measured;                                        // snap to the nearest standard rate within 1.5 %
  float bestErr = 0.015f;
  for (uint32_t rate : UART_RATES) {
    float e = measured ? fabsf((float)rate - measured) / rate : 1.0f;
    if (e <= bestErr) { best = rate; bestErr = e; }
  }
  bestScore = score;
  ledUart.pulse(best ? C_GREEN : C_RED, 400);
  return String(best) + "," + bestScore + "," + bestOnes + "," + n + "," + (minW * 1000 / cpu) + "," + measured;
}
