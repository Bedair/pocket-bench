// Pocket Bench - CAN / CAN FD on J3 (FDCAN1: D4 = PA12 TX, D5 = PA11 RX, NXP TJA1051T/3).
// The core's CAN library is only used once for pin muxing + device init; after that this file
// drives the controller with the Zephyr CAN API so it can use listen-only, loopback, filters,
// non-blocking TX and its own RX queue with a drop counter.
#pragma once
#include <CAN.h>
#include <zephyr/drivers/can.h>
#include <Arduino_RouterBridge.h>
#include "pb_common.h"

static const struct device *canDev = DEVICE_DT_GET(DT_PHANDLE_BY_IDX(DT_PATH(zephyr_user), cans, 0));
static StatusLed ledCan{&LED_CAN};

// Mode bits used on the wire (pb_can_cfg "mode" argument)
enum : int { M_FD = 1, M_LISTEN = 2, M_LOOPBACK = 4, M_ONESHOT = 8 };
// Frame flag bits used on the wire
enum : int { F_EXT = 1, F_FD = 2, F_BRS = 4, F_RTR = 8, F_ESI = 16 };

struct CanCfg { int mode; uint32_t br, dbr; uint32_t fid, fmask; bool fext, filtered; };
static CanCfg canCfg = { 0, 500000, 2000000, 0, 0, false, false };
static can_mode_t canCaps = 0;

struct RxRec { uint32_t ts; /* micros() */ uint32_t id; uint8_t flags; uint8_t len; uint8_t data[64]; };
static struct k_msgq canQ;
static __aligned(4) uint8_t canQBuf[sizeof(RxRec) * 48];

static volatile uint32_t canRxCnt = 0, canDropCnt = 0, canTxCnt = 0, canTxErrCnt = 0, canNoAckCnt = 0;
static volatile uint32_t canErrEvents = 0;               // bus error codes seen (stuff, form, bit, CRC; sampled)
static volatile int canTxInflight = 0, canTxLastErr = 0; // frames handed to the controller, not yet done
static volatile uint32_t canTxProgressMs = 0;            // last time a frame completed (or the first was queued)
static uint32_t canLastErrMs = 0;                        // last time an error code (not ACK) was seen
static volatile uint32_t canWireX10 = 0;                 // time frames spent on the wire, in 0.1 us (wraps; deltas only)
static int canFiltStd = -1, canFiltExt = -1;
static bool canStreaming = true;
static String canHint = "";

// ---- raw FDCAN1 registers (read-only diagnostics; STM32U585 non-secure alias) ----
static const uint32_t FDCAN1_BASE_ADDR = 0x4000A400;     // ECR 0x40, PSR 0x44
static uint8_t canLecSeen = 0;                            // LEC codes seen since last pb_can_status (bit mask)
static uint8_t canLecHealth = 0;                          // LEC codes seen since last health check

static void canSamplePsr() {
  uint32_t psr = PB_REG(FDCAN1_BASE_ADDR + 0x44);         // reading resets LEC to 7 ("no change")
  uint8_t lec = psr & 7;
  if (lec != 0 && lec != 7) {
    canLecSeen |= (1u << lec); canLecHealth |= (1u << lec);
    canErrEvents++;
    if (lec != 3) canLastErrMs = millis();
  }
}

// Approximate time on the wire for one frame, in 0.1 us. Includes ~10 % bit stuffing.
// Classic: 47 (std) / 67 (ext) overhead bits + 8 per byte, all at the nominal rate.
// FD: arbitration + ACK/EOF/IFS at the nominal rate; control, data and CRC at the data rate if BRS.
static uint32_t canWireTime(bool ext, bool fd, bool brs, uint8_t len) {
  uint32_t br = canCfg.br >= 1000 ? canCfg.br : 500000, dbr = (fd && brs && canCfg.dbr >= 1000) ? canCfg.dbr : br;
  if (!fd) {
    uint32_t bits = (ext ? 67u : 47u) + 8u * len;
    bits += bits / 10;
    return bits * 100000u / (br / 100u);               // 32-bit math only (runs in the RX interrupt)
  }
  uint32_t crc = len <= 16 ? 17u : 21u;
  uint32_t nom = (ext ? 36u : 17u) + 12u;
  uint32_t dat = 1u + 4u + 8u * len + 4u + crc + crc / 4u + 1u;
  dat += (8u * len) / 10u;
  return nom * 100000u / (br / 100u) + dat * 100000u / (dbr / 100u);
}

static void canRxCb(const struct device *, struct can_frame *f, void *) {
  RxRec r;
  r.ts = micros();
  r.id = f->id;
  r.flags = ((f->flags & CAN_FRAME_IDE) ? F_EXT : 0) | ((f->flags & CAN_FRAME_FDF) ? F_FD : 0) |
            ((f->flags & CAN_FRAME_BRS) ? F_BRS : 0) | ((f->flags & CAN_FRAME_RTR) ? F_RTR : 0) |
            ((f->flags & CAN_FRAME_ESI) ? F_ESI : 0);
  r.len = can_dlc_to_bytes(f->dlc);
  if (r.len > 64) r.len = 64;
  memcpy(r.data, f->data, (f->flags & CAN_FRAME_RTR) ? 0 : r.len);
  canWireX10 += canWireTime(r.flags & F_EXT, r.flags & F_FD, r.flags & F_BRS, (r.flags & F_RTR) ? 0 : r.len);
  if (k_msgq_put(&canQ, &r, K_NO_WAIT) == 0) canRxCnt++; else canDropCnt++;
}

static void canTxCb(const struct device *, int err, void *) {
  canTxLastErr = err;
  if (err == 0) canTxCnt++; else canTxErrCnt++;
  if (canTxInflight > 0) canTxInflight--;
  canTxProgressMs = millis();
}

// Hands one frame to the controller without blocking. Shared by manual sends and the scheduler.
static int canSendFrame(const struct can_frame &f) {
  if (canTxInflight == 0) canTxProgressMs = millis();
  canTxInflight++;
  int r = can_send(canDev, &f, K_NO_WAIT, canTxCb, nullptr);
  if (r != 0) { canTxInflight--; canTxErrCnt++; }
  else canWireX10 += canWireTime(f.flags & CAN_FRAME_IDE, f.flags & CAN_FRAME_FDF, f.flags & CAN_FRAME_BRS,
                                 (f.flags & CAN_FRAME_RTR) ? 0 : can_dlc_to_bytes(f.dlc));
  return r;
}

static void canRemoveFilters() {
  if (canFiltStd >= 0) { can_remove_rx_filter(canDev, canFiltStd); canFiltStd = -1; }
  if (canFiltExt >= 0) { can_remove_rx_filter(canDev, canFiltExt); canFiltExt = -1; }
}

// Applies canCfg. Returns "OK" or "ERR:<step>:<errno>".
static String canApply() {
  can_stop(canDev);
  canRemoveFilters();
  can_mode_t m = CAN_MODE_NORMAL;
  if (canCfg.mode & M_FD) m |= CAN_MODE_FD;
  if (canCfg.mode & M_LISTEN) m |= CAN_MODE_LISTENONLY;
  if (canCfg.mode & M_LOOPBACK) m |= CAN_MODE_LOOPBACK;
#ifdef CAN_MODE_ONE_SHOT
  if (canCfg.mode & M_ONESHOT) m |= CAN_MODE_ONE_SHOT;
#endif
  if ((m & ~canCaps) != 0) return "ERR:mode_unsupported";
  int r;
  if ((r = can_set_mode(canDev, m)) != 0) return String("ERR:set_mode:") + r;
  if ((r = can_set_bitrate(canDev, canCfg.br)) != 0) return String("ERR:bitrate:") + r;
#if defined(CONFIG_CAN_FD_MODE)
  if (canCfg.mode & M_FD) {
    if ((r = can_set_bitrate_data(canDev, canCfg.dbr)) != 0) return String("ERR:data_bitrate:") + r;
  }
#else
  if (canCfg.mode & M_FD) return "ERR:fd_not_built";
#endif
  if (canCfg.filtered) {
    struct can_filter f = {};
    f.id = canCfg.fid; f.mask = canCfg.fmask; f.flags = canCfg.fext ? CAN_FILTER_IDE : 0;
    r = can_add_rx_filter(canDev, canRxCb, nullptr, &f);
    if (r < 0) return String("ERR:filter:") + r;
    if (canCfg.fext) canFiltExt = r; else canFiltStd = r;
  } else {
    struct can_filter fs = {}; fs.id = 0; fs.mask = 0; fs.flags = 0;
    struct can_filter fe = {}; fe.id = 0; fe.mask = 0; fe.flags = CAN_FILTER_IDE;
    canFiltStd = can_add_rx_filter(canDev, canRxCb, nullptr, &fs);
    canFiltExt = can_add_rx_filter(canDev, canRxCb, nullptr, &fe);
    if (canFiltStd < 0 || canFiltExt < 0) return "ERR:filter";
  }
  r = can_start(canDev);
  if (r != 0 && r != -EALREADY) return String("ERR:start:") + r;
  canTxInflight = 0;
  ledCan.setBase(C_BLUE);
  return "OK";
}

static void canBegin() {
  k_msgq_init(&canQ, (char *)canQBuf, sizeof(RxRec), sizeof(canQBuf) / sizeof(RxRec));
  CAN.begin(CanBitRate::BR_500k);   // pin mux (PA11/PA12 -> AF9) + deferred device init
  CAN.end();                        // drop the library's accept-all filters, we install our own
  can_get_capabilities(canDev, &canCaps);
  canApply();
}

// pb_can_cfg(mode, bitrate, data_bitrate, filter_id, filter_mask, filter_ext) -> "OK" / "ERR:..."
//   filter_mask 0 = accept everything (standard + extended)
static String pb_can_cfg(int mode, int br, int dbr, int fid, int fmask, int fext) {
  canCfg.mode = mode;
  canCfg.br = (uint32_t)br;
  canCfg.dbr = (uint32_t)dbr;
  canCfg.fid = (uint32_t)fid;
  canCfg.fmask = (uint32_t)fmask;
  canCfg.fext = fext != 0;
  canCfg.filtered = fmask != 0;
  return canApply();
}

static bool canValidFdLen(int n) {
  static const uint8_t ok[] = {0,1,2,3,4,5,6,7,8,12,16,20,24,32,48,64};
  for (uint8_t v : ok) if (v == n) return true;
  return false;
}

// Builds a frame from wire arguments. 0 = OK, -22 bad frame, -95 FD frame while not in FD mode.
static int canBuildFrame(struct can_frame &f, int id, int flags, const String &hex) {
  f = {};
  bool ext = flags & F_EXT, fd = flags & F_FD;
  if (ext ? ((uint32_t)id > CAN_EXT_ID_MASK) : ((uint32_t)id > CAN_STD_ID_MASK)) return -22;
  int n = hexDecode(hex, f.data, fd ? 64 : 8);
  if (n < 0) return -22;
  if (fd && !canValidFdLen(n)) return -22;
  if (fd && !(canCfg.mode & M_FD)) return -95;                 // controller not in FD mode
  f.id = (uint32_t)id;
  f.dlc = can_bytes_to_dlc(n);
  f.flags = (ext ? CAN_FRAME_IDE : 0) | (fd ? CAN_FRAME_FDF : 0) |
            ((fd && (flags & F_BRS)) ? CAN_FRAME_BRS : 0) | ((!fd && (flags & F_RTR)) ? CAN_FRAME_RTR : 0);
  return 0;
}

// pb_can_tx(id, flags, hex) -> 0 queued; -16 busy (TX buffers full / nobody ACKs); -22 bad frame
static int pb_can_tx(int id, int flags, String hex) {
  if (canTxInflight >= 3) return -16;
  struct can_frame f;
  int r = canBuildFrame(f, id, flags, hex);
  if (r != 0) return r;
  r = canSendFrame(f);
  if (r == -EAGAIN) return -16;
  if (r != 0) return r;
  ledCan.pulse(C_CYAN);
  return 0;
}

static String canStateName(enum can_state s) {
  switch (s) {
    case CAN_STATE_ERROR_ACTIVE:  return "active";
    case CAN_STATE_ERROR_WARNING: return "warning";
    case CAN_STATE_ERROR_PASSIVE: return "passive";
    case CAN_STATE_BUS_OFF:       return "busoff";
    case CAN_STATE_STOPPED:       return "stopped";
    default:                      return "?";
  }
}

// Health check (runs every 100 ms from loop): sets the hint and the CAN LED base colour.
static uint32_t canHealthRx = 0;
static void canHealth() {
  enum can_state st; struct can_bus_err_cnt ec = {};
  if (can_get_state(canDev, &st, &ec) != 0) return;
  uint32_t rx = canRxCnt;
  bool newFrames = rx != canHealthRx;
  canHealthRx = rx;
  uint8_t lec = canLecHealth;
  canLecHealth = 0;
  if (st == CAN_STATE_BUS_OFF) {
    canHint = "busoff"; ledCan.setBase(C_RED);
  } else if (!newFrames && ec.rx_err_cnt >= 96 && ec.tx_err_cnt < 96 && (lec & ((1 << 1) | (1 << 2) | (1 << 6)))) {
    canHint = "noise";  ledCan.setBase(C_AMBER, true);            // errors but no valid frames
  } else if (ec.tx_err_cnt >= 96 && (lec & (1 << 3))) {
    canHint = "noack";  ledCan.setBase(C_MAGENTA, true);          // nobody acknowledges our frames
  } else if ((st == CAN_STATE_ERROR_PASSIVE || st == CAN_STATE_ERROR_WARNING) && millis() - canLastErrMs > 5000) {
    canHint = "stale";  ledCan.setBase(C_BLUE);                    // counters left over from an earlier no-ACK test
  } else if (st == CAN_STATE_ERROR_PASSIVE || st == CAN_STATE_ERROR_WARNING) {
    canHint = "errors"; ledCan.setBase(C_AMBER);
  } else {
    canHint = ""; ledCan.setBase(st == CAN_STATE_STOPPED ? C_OFF : C_BLUE);
  }
}

// pb_can_status() -> "state,tec,rec,lecmask,rx,tx,drop,txerr,noack,hint,mode,br,dbr,inflight,errev,wire_x10us,now_us"
static String pb_can_status() {
  enum can_state st; struct can_bus_err_cnt ec = {};
  can_get_state(canDev, &st, &ec);
  canSamplePsr();
  uint8_t lec = canLecSeen; canLecSeen = 0;
  String s = canStateName(st);
  s += ','; s += ec.tx_err_cnt; s += ','; s += ec.rx_err_cnt; s += ','; s += lec;
  s += ','; s += canRxCnt; s += ','; s += canTxCnt; s += ','; s += canDropCnt;
  s += ','; s += canTxErrCnt; s += ','; s += canNoAckCnt; s += ','; s += canHint;
  s += ','; s += canCfg.mode; s += ','; s += canCfg.br; s += ','; s += canCfg.dbr;
  s += ','; s += (int)canTxInflight; s += ','; s += canErrEvents;
  s += ','; s += canWireX10; s += ','; s += (uint32_t)micros();
  return s;
}

static int pb_can_clear() {
  canRxCnt = canTxCnt = canDropCnt = canTxErrCnt = canNoAckCnt = canErrEvents = 0;
  RxRec r; while (k_msgq_get(&canQ, &r, K_NO_WAIT) == 0) {}
  return 0;
}

// Called from loop(): abort frames nobody ACKs, forward received frames in batches.
static void canPoll() {
  canSamplePsr();
  static uint32_t lastNoAckNote = 0;
  if (canTxInflight > 0 && millis() - canTxProgressMs > 250) {
    canNoAckCnt++;
    can_stop(canDev);                 // aborts the endless retransmission (callbacks get -ENETDOWN)
    can_start(canDev);
    canTxInflight = 0;
    canTxProgressMs = millis();
    if (millis() - lastNoAckNote > 2000) { lastNoAckNote = millis(); Bridge.notify("pb_event", String("can_noack")); }
  }
  if (!canStreaming) return;
  RxRec r;
  for (int notifies = 0; notifies < 3; notifies++) {
    String batch;
    while (batch.length() < 120 && k_msgq_get(&canQ, &r, K_NO_WAIT) == 0) {
      if (batch.length()) batch += ';';
      batch += r.ts; batch += ','; batch += String(r.id, HEX); batch += ','; batch += r.flags; batch += ',';
      hexAppend(batch, r.data, (r.flags & F_RTR) ? 0 : r.len);
      if (r.flags & F_RTR) { batch += 'r'; batch += r.len; }
    }
    if (!batch.length()) break;
    Bridge.notify("pb_can_rx", batch);
    ledCan.pulse(C_GREEN);
  }
}

// pb_can_autobaud() -> "best=<bitrate>;<rate>:<frames>:<rec>;..."  (listen-only, never disturbs the bus)
static String pb_can_autobaud() {
  static const uint32_t rates[] = {1000000, 800000, 500000, 250000, 125000, 100000, 50000, 20000};
  CanCfg saved = canCfg;
  String out; uint32_t best = 0, bestFrames = 0;
  for (uint32_t br : rates) {
    canCfg = { M_LISTEN | ((canCaps & CAN_MODE_FD) ? M_FD : 0), br, 2000000, 0, 0, false, false };
    if (canApply() != "OK") { out += ';'; out += br; out += ":x:x"; continue; }
    pb_can_clear();
    delay(300);
    enum can_state st; struct can_bus_err_cnt ec = {};
    can_get_state(canDev, &st, &ec);
    uint32_t n = canRxCnt;
    out += ';'; out += br; out += ':'; out += n; out += ':'; out += ec.rx_err_cnt;
    if (n > bestFrames && ec.rx_err_cnt < 8) { best = br; bestFrames = n; }
  }
  canCfg = saved;
  canApply();
  pb_can_clear();
  return String("best=") + best + out;
}
