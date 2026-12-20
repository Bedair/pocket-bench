// Pocket Bench - CAN TX scheduler: periodic frames timed on the MCU, with alive counter and checksum.
//
// Why: an ECU on the bench often needs "rest-of-car" frames to arrive on time, and many reject
// frames whose alive counter does not move or whose checksum is wrong (E2E protection).
//
// Timing: a Zephyr delayable work item wakes up ~1 tick before the next frame is due, then
// busy-waits the last few hundred microseconds, so the period does not depend on the kernel tick.
// Frames are handed to the controller with K_NO_WAIT; if no TX buffer is free the frame is counted
// as skipped instead of blocking.
#pragma once
#include "pb_can.h"

static const int SCHED_SLOTS = 8;
enum : int { CNT_OFF = 0, CNT_LOW_NIBBLE = 1, CNT_HIGH_NIBBLE = 2, CNT_BYTE = 3 };
enum : int { CRC_NONE = 0, CRC_J1850 = 1, CRC_XOR = 2, CRC_SUM = 3 };

struct SchedSlot {
  bool used, running, freeze;
  struct can_frame f;
  uint32_t periodUs, nextUs;
  int8_t cntByte, crcByte;
  uint8_t cntMode, crcType, counter;
  uint32_t sent, skipped;
};
static SchedSlot sched[SCHED_SLOTS];
static struct k_work_delayable schedWork;
static bool schedInit = false;

// CRC-8 SAE J1850: polynomial 0x1D, init 0xFF, final XOR 0xFF
static uint8_t crc8J1850(const uint8_t *d, int n, int skip) {
  uint8_t crc = 0xFF;
  for (int i = 0; i < n; i++) {
    if (i == skip) continue;
    crc ^= d[i];
    for (int b = 0; b < 8; b++) crc = (crc & 0x80) ? (uint8_t)((crc << 1) ^ 0x1D) : (uint8_t)(crc << 1);
  }
  return crc ^ 0xFF;
}

static void schedStamp(SchedSlot &s) {
  uint8_t len = can_dlc_to_bytes(s.f.dlc);
  if (s.cntMode != CNT_OFF && s.cntByte >= 0 && s.cntByte < len) {
    if (!s.freeze) s.counter++;
    uint8_t &b = s.f.data[s.cntByte];
    if (s.cntMode == CNT_LOW_NIBBLE)       b = (b & 0xF0) | (s.counter & 0x0F);
    else if (s.cntMode == CNT_HIGH_NIBBLE) b = (b & 0x0F) | ((s.counter & 0x0F) << 4);
    else                                   b = s.counter;
  }
  if (s.crcType != CRC_NONE && s.crcByte >= 0 && s.crcByte < len) {
    uint8_t v = 0;
    if (s.crcType == CRC_J1850) v = crc8J1850(s.f.data, len, s.crcByte);
    else for (int i = 0; i < len; i++) { if (i == s.crcByte) continue; v = (s.crcType == CRC_XOR) ? (v ^ s.f.data[i]) : (uint8_t)(v + s.f.data[i]); }
    s.f.data[s.crcByte] = v;
  }
}

static void schedTick(struct k_work *) {
  uint32_t now = micros();
  // Busy-wait the last stretch so frames leave on time regardless of the kernel tick
  int32_t soonest = INT32_MAX;
  for (auto &s : sched) if (s.used && s.running) { int32_t d = (int32_t)(s.nextUs - now); if (d < soonest) soonest = d; }
  if (soonest > 0 && soonest < 1500) { delayMicroseconds((uint32_t)soonest); now = micros(); }

  uint32_t nextDelay = 10000;                        // idle: look again in 10 ms
  for (auto &s : sched) {
    if (!s.used || !s.running) continue;
    if ((int32_t)(now - s.nextUs) >= 0) {
      schedStamp(s);
      if (canSendFrame(s.f) == 0) s.sent++; else s.skipped++;
      s.nextUs += s.periodUs;
      if ((int32_t)(now - s.nextUs) > (int32_t)s.periodUs) s.nextUs = now + s.periodUs;   // fell far behind: resync
    }
    int32_t d = (int32_t)(s.nextUs - now);
    if (d < 0) d = 0;
    if ((uint32_t)d < nextDelay) nextDelay = (uint32_t)d;
  }
  // Wake ~1.2 ms early; the busy-wait above does the rest
  uint32_t wake = nextDelay > 1200 ? nextDelay - 1200 : 0;
  k_work_schedule(&schedWork, K_USEC(wake));
}

static void schedBegin() {
  if (schedInit) return;
  memset(sched, 0, sizeof(sched));
  k_work_init_delayable(&schedWork, schedTick);
  schedInit = true;
  k_work_schedule(&schedWork, K_MSEC(100));
}

// pb_can_sched_set(slot, id, flags, hex, period_ms, cnt_byte, cnt_mode, crc_type, crc_byte) -> "OK" | "ERR:<why>"
//   cnt_mode: 0 off, 1 low nibble, 2 high nibble, 3 whole byte.  crc_type: 0 none, 1 CRC-8 SAE J1850, 2 XOR, 3 SUM.
//   cnt_byte / crc_byte = -1 when unused. Replaces the slot's frame; a running slot keeps running.
static String pb_can_sched_set(int slot, int id, int flags, String hex, int periodMs, int cntByte, int cntMode,
                               int crcType, int crcByte) {
  if (slot < 0 || slot >= SCHED_SLOTS) return "ERR:slot";
  if (periodMs < 1 || periodMs > 60000) return "ERR:period";
  SchedSlot n = {};
  int r = canBuildFrame(n.f, id, flags, hex);
  if (r == -95) return "ERR:fd_mode_off";
  if (r != 0) return "ERR:frame";
  uint8_t len = can_dlc_to_bytes(n.f.dlc);
  if (cntMode != CNT_OFF && (cntByte < 0 || cntByte >= len)) return "ERR:counter_byte";
  if (crcType != CRC_NONE && (crcByte < 0 || crcByte >= len)) return "ERR:crc_byte";
  if (cntMode != CNT_OFF && crcType != CRC_NONE && cntByte == crcByte) return "ERR:counter_is_crc";
  n.used = true;
  n.periodUs = (uint32_t)periodMs * 1000u;
  n.cntByte = (int8_t)cntByte; n.cntMode = (uint8_t)cntMode;
  n.crcType = (uint8_t)crcType; n.crcByte = (int8_t)crcByte;
  unsigned key = irq_lock();
  n.running = sched[slot].used && sched[slot].running;
  n.freeze = sched[slot].freeze;
  n.counter = sched[slot].counter;
  n.nextUs = n.running ? sched[slot].nextUs : 0;
  n.sent = sched[slot].used ? sched[slot].sent : 0;
  n.skipped = sched[slot].used ? sched[slot].skipped : 0;
  sched[slot] = n;
  irq_unlock(key);
  return "OK";
}

// pb_can_sched_ctl(slot, cmd) -> 0 | -1.  cmd: 0 stop, 1 start, 2 delete, 3 freeze counter, 4 unfreeze.
// slot = -1 applies to every slot (e.g. stop all).
static int pb_can_sched_ctl(int slot, int cmd) {
  if (slot < -1 || slot >= SCHED_SLOTS || cmd < 0 || cmd > 4) return -1;
  unsigned key = irq_lock();
  for (int i = 0; i < SCHED_SLOTS; i++) {
    if (slot != -1 && i != slot) continue;
    SchedSlot &s = sched[i];
    if (!s.used) continue;
    switch (cmd) {
      case 0: s.running = false; break;
      case 1: if (!s.running) { s.running = true; s.nextUs = micros() + 1000; } break;
      case 2: s = {}; break;
      case 3: s.freeze = true; break;
      case 4: s.freeze = false; break;
    }
  }
  irq_unlock(key);
  k_work_schedule(&schedWork, K_NO_WAIT);   // no-op if already queued; it then wakes within 10 ms
  return 0;
}

// pb_can_sched_list() -> "slot,id_hex,flags,period_ms,running,freeze,sent,skipped,counter;..."  (used slots only)
static String pb_can_sched_list() {
  String out;
  for (int i = 0; i < SCHED_SLOTS; i++) {
    const SchedSlot &s = sched[i];
    if (!s.used) continue;
    if (out.length()) out += ';';
    int fl = ((s.f.flags & CAN_FRAME_IDE) ? F_EXT : 0) | ((s.f.flags & CAN_FRAME_FDF) ? F_FD : 0) |
             ((s.f.flags & CAN_FRAME_BRS) ? F_BRS : 0) | ((s.f.flags & CAN_FRAME_RTR) ? F_RTR : 0);
    out += i; out += ','; out += String(s.f.id, HEX); out += ','; out += fl; out += ',';
    out += s.periodUs / 1000; out += ','; out += (int)s.running; out += ','; out += (int)s.freeze; out += ',';
    out += s.sent; out += ','; out += s.skipped; out += ','; out += s.counter;
  }
  return out;
}
