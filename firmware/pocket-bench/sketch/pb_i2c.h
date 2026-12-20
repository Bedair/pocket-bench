// Pocket Bench - I2C master on J1 (Wire = I2C2: SCL = PB10 / D21, SDA = PB11 / D20).
// R4/R5 pull-ups are DNP on the shield; the UNO Q has its own 2.2k pull-ups to 3V3.
#pragma once
#include <Wire.h>
#include "pb_common.h"

#define PB_I2C Wire
static StatusLed ledI2c{&LED_I2C};
static uint32_t i2cHz = 100000;

static const int I2C_SCL_PIN = 10, I2C_SDA_PIN = 11;    // on GPIOB
static const uint32_t I2C2_BASE_ADDR = 0x40005800;       // CR1 0x00 (bit 0 = PE)

static void i2cBegin() {
  PB_I2C.begin();
  PB_I2C.setClock(i2cHz);
  ledI2c.setBase(C_BLUE);
}

// pb_i2c_cfg(hz) -> applied clock in Hz
static int pb_i2c_cfg(int hz) {
  if (hz < 10000) hz = 10000;
  if (hz > 1000000) hz = 1000000;
  i2cHz = (uint32_t)hz;
  PB_I2C.setClock(i2cHz);
  return (int)i2cHz;
}

// pb_i2c_scan() -> "3C,42,68" (hex addresses that ACK), "" if none
static String pb_i2c_scan() {
  String out;
  for (uint8_t a = 0x08; a <= 0x77; a++) {
    PB_I2C.beginTransmission(a);
    if (PB_I2C.endTransmission() == 0) {
      if (out.length()) out += ',';
      out += hexByte(a);
    }
  }
  if (out.length()) ledI2c.pulse(C_GREEN, 300); else ledI2c.pulse(C_RED, 300);
  return out;
}

// Write `n` bytes (optionally keeping the bus for a repeated start). 0 = OK, else Wire error code.
static uint8_t i2cWrite(uint8_t addr, const uint8_t *buf, int n, bool stop) {
  PB_I2C.beginTransmission(addr);
  if (n) PB_I2C.write(buf, n);
  return PB_I2C.endTransmission(stop);
}
// Read `len` bytes. Returns bytes read.
static int i2cRead(uint8_t addr, uint8_t *buf, int len) {
  PB_I2C.requestFrom(addr, (size_t)len);
  int i = 0;
  while (PB_I2C.available() && i < len) buf[i++] = PB_I2C.read();
  return i;
}

// pb_i2c_xfer(addr, write_hex, read_len, wait_ms)
//   wait_ms = 0: write, repeated start, read (register read).
//   wait_ms > 0: write, STOP, wait, then read (devices that need time to measure, e.g. HTU21, ultrasonic).
//   -> "OK:<hex read>"  or  "ERR:<code>[:detail]"
//   codes (Wire.endTransmission): 1 too long, 2 NACK on address, 3 NACK on data, 4 other, 5 timeout
static String pb_i2c_xfer(int addr, String wr, int rdLen, int waitMs) {
  uint8_t buf[64];
  if (addr < 0 || addr > 0x7F) return "ERR:addr";
  if (rdLen < 0 || rdLen > 64) return "ERR:len";
  if (waitMs < 0) waitMs = 0;
  if (waitMs > 2000) waitMs = 2000;
  int n = hexDecode(wr, buf, sizeof(buf));
  if (n < 0) return "ERR:hex";
  if (n > 0 || rdLen == 0) {
    uint8_t e = i2cWrite((uint8_t)addr, buf, n, rdLen == 0 || waitMs > 0);
    if (e) { ledI2c.pulse(C_RED); return String("ERR:") + e; }
  }
  if (waitMs > 0 && rdLen > 0) delay(waitMs);
  String out = "OK:";
  if (rdLen > 0) {
    int got = i2cRead((uint8_t)addr, buf, rdLen);
    if (got < rdLen) { ledI2c.pulse(C_RED); return String("ERR:short:") + got; }
    hexAppend(out, buf, got);
  }
  ledI2c.pulse(C_GREEN);
  return out;
}

// pb_i2c_dump(addr, start_reg, count, one_by_one) -> "OK:<hex>" or "ERR:<code>:<reg>"
//   one_by_one = 0: one burst read (device auto-increments the register pointer)
//   one_by_one = 1: one write+read per register (devices without auto-increment)
static String pb_i2c_dump(int addr, int start, int count, int oneByOne) {
  uint8_t buf[64];
  if (addr < 0 || addr > 0x7F || start < 0 || start > 255) return "ERR:arg:0";
  if (count < 1) count = 1;
  if (count > 64) count = 64;
  if (start + count > 256) count = 256 - start;
  if (!oneByOne) {
    uint8_t reg = (uint8_t)start;
    uint8_t e = i2cWrite((uint8_t)addr, &reg, 1, false);
    if (e) { ledI2c.pulse(C_RED); return String("ERR:") + e + ":" + start; }
    int got = i2cRead((uint8_t)addr, buf, count);
    if (got < count) { ledI2c.pulse(C_RED); return String("ERR:short:") + (start + got); }
  } else {
    for (int i = 0; i < count; i++) {
      uint8_t reg = (uint8_t)(start + i);
      uint8_t e = i2cWrite((uint8_t)addr, &reg, 1, false);
      if (e) { ledI2c.pulse(C_RED); return String("ERR:") + e + ":" + (start + i); }
      if (i2cRead((uint8_t)addr, &buf[i], 1) < 1) { ledI2c.pulse(C_RED); return String("ERR:short:") + (start + i); }
    }
  }
  ledI2c.pulse(C_GREEN);
  String out = "OK:";
  hexAppend(out, buf, count);
  return out;
}

// ---- bus health and recovery ----
// The pins stay in I2C alternate-function mode; their input buffers can still be read.
static int i2cSampleHigh(int pin, int n) {
  int h = 0;
  for (int i = 0; i < n; i++) { h += gpiobIn(pin); delayMicroseconds(2); }
  return h;
}

// pb_i2c_health() -> "sda=<0..100>,scl=<0..100>,pu_sda=<0|1>,pu_scl=<0|1>"
//   sda/scl: % of 500 samples the line was high while the bus is idle (100 = healthy idle)
//   pu_*: 1 when the line stays high against the MCU's internal pull-down (external pull-up present)
static String pb_i2c_health() {
  int sda = i2cSampleHigh(I2C_SDA_PIN, 500) / 5, scl = i2cSampleHigh(I2C_SCL_PIN, 500) / 5;
  uint32_t pupdr = PB_REG(GPIOB_BASE_ADDR + 0x0C);
  uint32_t down = (pupdr & ~((3u << (2 * I2C_SDA_PIN)) | (3u << (2 * I2C_SCL_PIN)))) |
                  (2u << (2 * I2C_SDA_PIN)) | (2u << (2 * I2C_SCL_PIN));
  PB_REG(GPIOB_BASE_ADDR + 0x0C) = down;
  delayMicroseconds(200);
  int puSda = i2cSampleHigh(I2C_SDA_PIN, 50) > 45, puScl = i2cSampleHigh(I2C_SCL_PIN, 50) > 45;
  PB_REG(GPIOB_BASE_ADDR + 0x0C) = pupdr;
  if (sda < 90 || scl < 90) ledI2c.pulse(C_RED, 600); else ledI2c.pulse(C_GREEN, 300);
  return String("sda=") + sda + ",scl=" + scl + ",pu_sda=" + puSda + ",pu_scl=" + puScl;
}

// pb_i2c_recover() -> "OK:<clocks>" | "ERR:scl_low" | "ERR:sda_low:<clocks>"
// Standard recovery (NXP UM10204 section 3.1.16): if a target holds SDA low because it was
// interrupted mid-byte, clock SCL until it lets go (up to 16 times), then send a STOP.
// Afterwards the I2C2 peripheral is reset (PE toggle) so the driver starts from a clean state.
static String pb_i2c_recover() {
  const uint32_t mSda = 1u << I2C_SDA_PIN, mScl = 1u << I2C_SCL_PIN;
  uint32_t moder = PB_REG(GPIOB_BASE_ADDR + 0x00), otyper = PB_REG(GPIOB_BASE_ADDR + 0x04);
  // Open-drain outputs, both released (high)
  PB_REG(GPIOB_BASE_ADDR + 0x18) = mSda | mScl;                                   // BSRR set
  PB_REG(GPIOB_BASE_ADDR + 0x04) = otyper | mSda | mScl;
  PB_REG(GPIOB_BASE_ADDR + 0x00) = (moder & ~((3u << (2 * I2C_SDA_PIN)) | (3u << (2 * I2C_SCL_PIN)))) |
                                   (1u << (2 * I2C_SDA_PIN)) | (1u << (2 * I2C_SCL_PIN));
  delayMicroseconds(50);
  String result;
  if (!gpiobIn(I2C_SCL_PIN)) {
    result = "ERR:scl_low";                       // a target stretches the clock forever: power-cycle it
  } else {
    int clocks = 0;
    while (clocks < 16 && !gpiobIn(I2C_SDA_PIN)) {
      PB_REG(GPIOB_BASE_ADDR + 0x18) = mScl << 16; delayMicroseconds(5);       // SCL low
      PB_REG(GPIOB_BASE_ADDR + 0x18) = mScl;       delayMicroseconds(5);       // SCL high
      clocks++;
    }
    // STOP: SDA low -> high while SCL is high
    PB_REG(GPIOB_BASE_ADDR + 0x18) = mSda << 16; delayMicroseconds(5);
    PB_REG(GPIOB_BASE_ADDR + 0x18) = mSda;       delayMicroseconds(5);
    result = gpiobIn(I2C_SDA_PIN) ? String("OK:") + clocks : String("ERR:sda_low:") + clocks;
  }
  // Give the pins back to the I2C peripheral and reset it
  PB_REG(GPIOB_BASE_ADDR + 0x04) = otyper;
  PB_REG(GPIOB_BASE_ADDR + 0x00) = moder;
  PB_REG(I2C2_BASE_ADDR) &= ~1u;
  delayMicroseconds(10);
  PB_REG(I2C2_BASE_ADDR) |= 1u;
  PB_I2C.end();
  PB_I2C.begin();
  PB_I2C.setClock(i2cHz);
  ledI2c.pulse(result.startsWith("OK") ? C_GREEN : C_RED, 600);
  return result;
}
