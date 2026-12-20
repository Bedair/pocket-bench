// Pocket Bench companion firmware - Arduino Nano 33 BLE / BLE Sense (nRF52840, 3.3 V logic)
//
// Acts as a known, scriptable target for the automated regression suite (dev/regression).
// Pocket Bench controls it through its own I2C command register, so no extra cable is needed.
//
// Wiring (Nano powered from its own USB; Pocket Bench S1 = OFF):
//   Pocket Bench J1 SDA -> Nano A4 (SDA)      Pocket Bench J1 SCL -> Nano A5 (SCL)
//   Pocket Bench J2 TX  -> Nano D0 (RX)       Pocket Bench J2 RX  -> Nano D1 (TX)    (TX/RX crossed!)
//   GND -> GND (one wire is enough)
// The UNO Q's 2.2k pull-ups on SDA/SCL are used; nothing to add.
// USB serial (115200): every 2 s prints UART1 byte counters, so you can see whether the J2 link works.
//
// I2C target at 0x42 - register map (8-bit register pointer, auto-increment on writes):
//   0x00 WHO_AM_I = 0xB5 (read-only)          0x01 counter, +1 every 100 ms (read-only)
//   0x02 firmware version = 0x04              0x10-0x1F scratch, read/write
//   0x03 stuck-SDA status (read-only): bit1 = SDA really went low during the last fault,
//        bit2 = released by SCL clocks, bit3 = released by the 2 s timeout,
//        bit4 = I2C target peripheral not found   0x04 SCL edges counted
//   0x20-0x22 "measurement": writing any value to 0x20 (e.g. "20 01") starts one. Reads of 0x20-0x22
//             return 00 00 00 until 50 ms have passed, then C0 FF EE (tests "write, wait, read").
//             Selecting 0x20 without data (a normal register read) does not start a measurement.
//   0xF1 argument for commands (read/write)   0xF0 command (write):
//     0x01  hold SDA low until SCL is clocked (stuck-bus fault), released after 4 SCL edges or 2 s.
//           No extra wiring: the I2C target is switched off for the fault and A4/A5 are driven as GPIOs.
//     0x02  switch the UART to the rate selected by 0xF1 and print "PB-COMPANION <baud>" every 100 ms
//           0xF1: 0 = 9600, 1 = 57600, 2 = 74880, 3 = 230400, 4 = 460800, 5 = 921600
//           (the nRF52 has no 74880 setting; it is programmed directly into the UARTE baud register)
//     0x03  print a fake boot log (contains one "ERROR:" and one "panic" line) at the current rate
//     0x05  back to defaults: 115200 8N1, echo mode
//     0x06  send a 512-byte test pattern once (byte i = (i * 13 + 7) & 0xFF) at the current rate
//     0x07  sink mode: count received bytes without echoing; counters reset (see 0x30-0x33)
//     0x08  like 0x01, but SDA stays held for up to 60 s (for filming the stuck-bus demo)
//   0x30-0x31 bytes received in sink mode (little-endian)   0x32 XOR of them   0x33 sum of them (mod 256)
// UART default: 115200 8N1, echoes every byte (UART loopback and self-test pass through it).
// The Nano's serial receive buffer is 256 bytes and echo is full-duplex, so sink mode and the
// pattern test each direction on its own; echo is only used for short bursts.
//
// Built-in LED: blinks slowly when idle, fast while a fault or a test mode is active.
#include <Wire.h>
#include "nrf.h"

static const uint8_t ADDR = 0x42;
static const uint32_t RATES[] = {9600, 57600, 74880, 230400, 460800, 921600};

static volatile uint8_t regs[256];
static volatile uint8_t ptr = 0;
static volatile bool cmdPending = false;
static volatile uint8_t cmd = 0;
static volatile bool measuring = false;
static volatile uint32_t measStart = 0;
static uint32_t u1Rx = 0, u1Tx = 0, lastDiag = 0;
// stuck-SDA fault, handled in loop() without blocking
static bool holding = false;                     // only true inside holdSda()
static uint32_t customBaudReg = 0;               // non-zero: value forced into the UARTE BAUDRATE register
static uint16_t sinkCount = 0;
static uint8_t sinkXor = 0, sinkSum = 0;

static void sinkPublish() {
  regs[0x30] = sinkCount & 0xFF; regs[0x31] = sinkCount >> 8; regs[0x32] = sinkXor; regs[0x33] = sinkSum;
}

enum UartMode { ECHO, ANNOUNCE, SINK };
static UartMode uartMode = ECHO;
static uint32_t uartBaud = 115200;
static uint32_t lastAnnounce = 0, lastCounter = 0;

static bool writable(uint8_t r) { return r > 0x04 && !(r >= 0x20 && r <= 0x22) && !(r >= 0x30 && r <= 0x33); }

// Master wrote: first byte = register pointer, the rest are data (auto-increment)
static void onReceive(int n) {
  if (n <= 0) return;
  ptr = Wire.read();
  n--;
  uint8_t r = ptr;
  while (n-- > 0 && Wire.available()) {
    uint8_t v = Wire.read();
    if (r == 0xF0) { cmd = v; cmdPending = true; }
    else if (r == 0x20) {                         // any data written to 0x20 starts a measurement
      regs[0x20] = regs[0x21] = regs[0x22] = 0;
      measuring = true; measStart = millis();
    }
    else if (writable(r)) regs[r] = v;
    r++;
  }
}

// Master reads: send up to 64 bytes from the pointer (the master stops when it has enough)
static void onRequest() {
  uint8_t buf[64];
  for (int i = 0; i < 64; i++) buf[i] = regs[(uint8_t)(ptr + i)];
  Wire.write(buf, 64);
}

static void i2cStart() {
  Wire.begin(ADDR);
  Wire.onReceive(onReceive);
  Wire.onRequest(onRequest);
}

// Fault: hold SDA low like a target interrupted mid-byte. Pocket Bench's recovery clocks SCL;
// after a few clock edges we let go, exactly as a real stuck target would.
// The nRF52 I2C target (TWIS) owns A4/A5, so for the fault it is disabled at register level, A4 is
// driven low as an open-drain GPIO and A5 is polled for clock edges; then everything is restored.
// Blocks for at most 2 s - the I2C target cannot answer during the fault anyway.
static void holdSda(uint32_t timeoutMs) {
  const uint32_t sda = (uint32_t)digitalPinToPinName(A4), scl = (uint32_t)digitalPinToPinName(A5);
  NRF_GPIO_Type *pSda = sda < 32 ? NRF_P0 : NRF_P1, *pScl = scl < 32 ? NRF_P0 : NRF_P1;
  const uint32_t bSda = 1u << (sda & 31), bScl = 1u << (scl & 31);
  NRF_TWIS_Type *tw = nullptr;
  if (NRF_TWIS0->ENABLE == 9) tw = NRF_TWIS0; else if (NRF_TWIS1->ENABLE == 9) tw = NRF_TWIS1;
  delay(2);                                       // let the command's STOP finish
  const uint32_t cfgSda = pSda->PIN_CNF[sda & 31], cfgScl = pScl->PIN_CNF[scl & 31];
  uint32_t pselSda = 0, pselScl = 0;
  if (tw) { pselSda = tw->PSEL.SDA; pselScl = tw->PSEL.SCL; tw->ENABLE = 0; tw->PSEL.SDA = 0xFFFFFFFF; tw->PSEL.SCL = 0xFFFFFFFF; }
  // SCL: plain input, no pull (Pocket Bench has the pull-ups). SDA: output, standard 0 / disconnect 1.
  pScl->PIN_CNF[scl & 31] = 0;
  pSda->OUTCLR = bSda;
  pSda->PIN_CNF[sda & 31] = 1u | (6u << 8);       // DIR = output, DRIVE = S0D1 (open drain)
  holding = true;
  delayMicroseconds(20);
  const bool low = (pSda->IN & bSda) == 0;
  uint32_t edges = 0, t0 = millis(), n = 0;
  bool prev = (pScl->IN & bScl) != 0;
  while (edges < 4) {                             // tight poll: recovery clocks are ~10 us wide
    bool v = (pScl->IN & bScl) != 0;
    if (prev && !v) edges++;
    prev = v;
    if (++n == 4096) { n = 0; if (millis() - t0 > timeoutMs) break; }
  }
  pSda->PIN_CNF[sda & 31] = cfgSda;               // ... release, and hand the pins back to the I2C target
  pScl->PIN_CNF[scl & 31] = cfgScl;
  if (tw) { tw->PSEL.SDA = pselSda; tw->PSEL.SCL = pselScl; tw->ENABLE = 9; }
  holding = false;
  regs[0x03] = (low ? 0x02 : 0) | (edges >= 4 ? 0x04 : 0x08) | (tw ? 0 : 0x10);
  regs[0x04] = edges > 255 ? 255 : edges;
  if (Serial) {
    Serial.print(low ? "stuck-SDA: held SDA low, released after " : "stuck-SDA: SDA did NOT go low; ");
    Serial.print((unsigned long)edges);
    Serial.println(edges >= 4 ? " SCL edges" : " SCL edges (2 s timeout)");
  }
}

// The nRF52 UARTE only offers fixed rates (mbed rounds 74880 down to 57600). For a rate without its
// own setting, write the baud register directly: value = baud * 2^32 / 16 MHz, low 12 bits zero.
static void applyCustomBaud() {
  if (!customBaudReg) return;
  if (NRF_UARTE0->ENABLE && NRF_UARTE0->BAUDRATE != customBaudReg) NRF_UARTE0->BAUDRATE = customBaudReg;
  if (NRF_UARTE1->ENABLE && NRF_UARTE1->BAUDRATE != customBaudReg) NRF_UARTE1->BAUDRATE = customBaudReg;
}

static void uartRate(uint32_t baud) {
  Serial1.end();
  Serial1.begin(baud);
  uartBaud = baud;
  customBaudReg = 0;
  if (baud == 74880) {
    customBaudReg = (uint32_t)(((uint64_t)baud << 32) / 16000000ull + 0x800) & 0xFFFFF000u;
    applyCustomBaud();
  }
}

static void bootLog() {
  static const char *lines[] = {
    "", "ESP-ROM:pb-companion-20261129", "rst:0x1 (POWERON),boot:0x0", "load:0x40080000,len:4321",
    "I (32) boot: Pocket Bench companion v1", "I (45) sensor: init", "ERROR: sensor timeout (code 7)",
    "W (51) sensor: retry 1", "Guru Meditation Error: Core 0 panic'ed (LoadProhibited)", "I (60) main: restarting"};
  for (const char *l : lines) { Serial1.print(l); Serial1.print("\r\n"); delay(20); }
}

void setup() {
  for (int i = 0; i < 256; i++) regs[i] = (uint8_t)(i * 37 + 11);   // stable, recognisable pattern
  regs[0x00] = 0xB5; regs[0x01] = 0; regs[0x02] = 0x04; regs[0x03] = 0; regs[0x04] = 0;
  regs[0x20] = 0xC0; regs[0x21] = 0xFF; regs[0x22] = 0xEE;
  regs[0xF0] = 0; regs[0xF1] = 0;
  pinMode(LED_BUILTIN, OUTPUT);
  Serial.begin(115200);                           // USB: human-readable log, optional
  uartRate(115200);
  i2cStart();
}

void loop() {
  uint32_t now = millis();

  if (now - lastCounter >= 100) { lastCounter = now; regs[0x01]++; }

  if (measuring && now - measStart >= 50) {
    regs[0x20] = 0xC0; regs[0x21] = 0xFF; regs[0x22] = 0xEE;
    measuring = false;
  }

  applyCustomBaud();

  if (cmdPending) {
    cmdPending = false;
    uint8_t c = cmd;
    if (Serial) { Serial.print("command 0x"); Serial.println(c, HEX); }   // never block when no monitor is open
    switch (c) {
      case 0x01: holdSda(2000); break;                 // regression: released by recovery, else 2 s
      case 0x08: holdSda(60000); break;                // demo: stays stuck up to 60 s, until Recover bus
      case 0x02: {
        uint8_t i = regs[0xF1];
        if (i < sizeof(RATES) / sizeof(RATES[0])) { uartRate(RATES[i]); uartMode = ANNOUNCE; }
        break;
      }
      case 0x03: bootLog(); break;
      case 0x05: uartRate(115200); uartMode = ECHO; break;
      case 0x06:
        for (int i = 0; i < 512; i++) Serial1.write((uint8_t)((i * 13 + 7) & 0xFF));
        u1Tx += 512;
        break;
      case 0x07:
        uartMode = SINK; sinkCount = 0; sinkXor = 0; sinkSum = 0; sinkPublish();
        while (Serial1.available()) Serial1.read();
        break;
    }
  }

  if (uartMode == ECHO) {
    while (Serial1.available()) { Serial1.write(Serial1.read()); u1Rx++; u1Tx++; }
  } else if (uartMode == SINK) {
    bool any = false;
    while (Serial1.available()) {
      uint8_t v = Serial1.read();
      sinkCount++; sinkXor ^= v; sinkSum += v; u1Rx++; any = true;
    }
    if (any) sinkPublish();
  } else {
    while (Serial1.available()) { Serial1.read(); u1Rx++; }
    if (now - lastAnnounce >= 100) {
      lastAnnounce = now;
      u1Tx += Serial1.print("PB-COMPANION "); u1Tx += Serial1.print(uartBaud); u1Tx += Serial1.print("\r\n");
    }
  }

  if (Serial && now - lastDiag >= 2000) {          // link diagnostics, only while a serial monitor is open
    lastDiag = now;
    Serial.print("UART1 "); Serial.print(uartBaud);
    Serial.print(uartMode == ECHO ? " echo" : uartMode == SINK ? " sink" : " announce");
    Serial.print(": received "); Serial.print(u1Rx); Serial.print(" bytes from Pocket Bench, sent ");
    Serial.println(u1Tx);
  }

  digitalWrite(LED_BUILTIN, (uartMode == ECHO && !holding) ? ((now / 500) & 1) : ((now / 100) & 1));
}
