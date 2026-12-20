// Pocket Bench - built-in self-test (same checks used during board bring-up).
//   uart : needs a jumper J2 pin 3 (TX) <-> J2 pin 4 (RX)
//   i2c  : needs any I2C target on J1 (passes if at least one address ACKs)
//   can  : needs nothing on J3, S2 (termination) ON
// Result string: "uart=PASS;i2c=FAIL:no device;can=PASS"
#pragma once
#include "pb_i2c.h"
#include "pb_uart.h"
#include "pb_can.h"
#include "pb_sched.h"

static String selftestUart() {
  static const char pat[] = "POCKET-BENCH-UART";
  uartFlushRx();
  PB_UART.write((const uint8_t *)pat, sizeof(pat) - 1);
  PB_UART.flush();
  char got[sizeof(pat)] = {0};
  unsigned n = 0; uint32_t t0 = millis();
  while (n < sizeof(pat) - 1 && millis() - t0 < 200) {
    if (uartAvail()) got[n++] = (char)uartGet();
  }
  if (n == 0) return "FAIL:nothing received (fit jumper J2 TX-RX)";
  if (n < sizeof(pat) - 1 || memcmp(got, pat, sizeof(pat) - 1) != 0) return String("FAIL:got ") + n + " bytes, wrong data";
  return "PASS";
}

static String selftestI2c() {
  String found = pb_i2c_scan();
  if (!found.length()) return "FAIL:no device answered (connect a target with pull-ups)";
  return String("PASS:") + found;
}

// Loopback inside the controller: proves controller + driver (+ FD when fd=true).
static String canLoopback(bool fd) {
  canCfg = { M_LOOPBACK | (fd ? M_FD : 0), 500000, 2000000, 0, 0, false, false };
  String r = canApply();
  if (r != "OK") return r;
  pb_can_clear();
  uint8_t len = fd ? 64 : 8;
  String hex; for (int i = 0; i < len; i++) { uint8_t b = (uint8_t)(0x10 + i * 7); hexAppend(hex, &b, 1); }
  int e = pb_can_tx(0x5B1, fd ? (F_FD | F_BRS) : 0, hex);
  if (e != 0) return String("tx error ") + e;
  RxRec rec; uint32_t t0 = millis(); bool got = false;
  while (millis() - t0 < 200) { if (k_msgq_get(&canQ, &rec, K_NO_WAIT) == 0) { got = true; break; } delay(1); }
  if (!got) return "no frame back";
  if (rec.id != 0x5B1 || rec.len != len) return "wrong id/len";
  for (int i = 0; i < len; i++) if (rec.data[i] != (uint8_t)(0x10 + i * 7)) return String("data mismatch @") + i;
  return "OK";
}

// One real frame through the TJA1051 with nobody to ACK it (this leaves TEC at ~128 afterwards;
// the health check reports that as "stale" instead of a live problem):
// ACK errors only (error passive, TEC >= 128, no bus-off) = all bits read back correctly.
static String canTransceiver() {
  canCfg = { 0, 500000, 2000000, 0, 0, false, false };
  String r = canApply();
  if (r != "OK") return r;
  int e = pb_can_tx(0x5B2, 0, "A55A0102");
  if (e != 0) return String("tx error ") + e;
  delay(300);
  enum can_state st; struct can_bus_err_cnt ec = {};
  can_get_state(canDev, &st, &ec);
  int txr = canTxInflight ? 1 : canTxLastErr;
  can_stop(canDev);
  if (txr == 0) return "OK:acked by another node";
  if (st == CAN_STATE_ERROR_PASSIVE && ec.tx_err_cnt >= 128) return "OK";
  if (st == CAN_STATE_BUS_OFF) return "bus-off: bit errors, TX->bus->RX path broken";
  if (ec.tx_err_cnt == 0 && ec.rx_err_cnt > 64) return "bus never idle (noise): turn S2 termination ON";
  return String("state ") + canStateName(st) + " TEC " + ec.tx_err_cnt + " REC " + ec.rx_err_cnt;
}

static String selftestCan() {
  CanCfg saved = canCfg;
  bool streamWas = canStreaming; canStreaming = false;
  bool wasRunning[SCHED_SLOTS];                       // the scheduler must not send into the loopback tests
  for (int i = 0; i < SCHED_SLOTS; i++) { wasRunning[i] = sched[i].used && sched[i].running; sched[i].running = false; }
  String t1 = canLoopback(false);
  String t2 = (canCaps & CAN_MODE_FD) ? canLoopback(true) : String("FD not supported");
  String t3 = canTransceiver();
  canCfg = saved; canApply(); pb_can_clear();
  canStreaming = streamWas;
  for (int i = 0; i < SCHED_SLOTS; i++) if (wasRunning[i]) { sched[i].running = true; sched[i].nextUs = micros() + 1000; }
  if (t1 == "OK" && t2 == "OK" && t3.startsWith("OK")) return "PASS";
  String f = "FAIL:";
  if (t1 != "OK") f += String("classic loopback: ") + t1 + " ";
  if (t2 != "OK") f += String("FD loopback: ") + t2 + " ";
  if (!t3.startsWith("OK")) f += String("transceiver: ") + t3;
  return f;
}

// pb_selftest("all" | "uart" | "i2c" | "can")
static String pb_selftest(String which) {
  String out;
  bool all = which == "all" || which.length() == 0;
  if (all || which == "uart") { out += "uart="; out += selftestUart(); out += ';'; }
  if (all || which == "i2c")  { out += "i2c=";  out += selftestI2c();  out += ';'; }
  if (all || which == "can")  { out += "can=";  out += selftestCan();  out += ';'; }
  return out;
}
