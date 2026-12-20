// Pocket Bench - shared pin map, status LEDs, hex helpers.
// Shield V1. LED colour order measured on the real parts: pad 2 = blue, pad 3 = red, pad 4 = green.
// LEDs are common-anode on +5V: ON = pin OUTPUT LOW, OFF = pin INPUT (never drive HIGH: 3.3 V GPIO).
#pragma once
#include <Arduino.h>

#define PB_FW_VERSION "0.2.3"

struct RgbLed { int r; int g; int b; };
//                          red  green blue
static const RgbLed LED_I2C  = {   3,    2,    6  };   // D2 on the shield
static const RgbLed LED_UART = {   8,    7,    9  };   // D3
static const RgbLed LED_CAN  = {  A3,   A2,   A4  };   // D4

// Colours as RGB bit masks
enum : uint8_t { C_OFF = 0, C_RED = 4, C_GREEN = 2, C_BLUE = 1, C_AMBER = 6, C_MAGENTA = 5, C_CYAN = 3, C_WHITE = 7 };

static inline void ledPin(int p, bool on) {
  if (on) { pinMode(p, OUTPUT); digitalWrite(p, LOW); }
  else    { pinMode(p, INPUT); }
}

// One status LED: a steady "base" colour plus short flashes on top of it.
// Pins are only touched when the colour changes, so update() is cheap to call every loop.
struct StatusLed {
  const RgbLed *pins;
  uint8_t base = C_OFF, flash = C_OFF, shown = 0xFF;
  uint32_t flashUntil = 0;
  bool blink = false;                       // base colour blinks at 2 Hz (warnings)

  void setBase(uint8_t c, bool blinking = false) { base = c; blink = blinking; }
  void pulse(uint8_t c, uint16_t ms = 60) { flash = c; flashUntil = millis() + ms; }
  void update() {
    uint32_t now = millis();
    uint8_t c = base;
    if (blink && ((now / 250) & 1)) c = C_OFF;
    if (flash != C_OFF && (int32_t)(flashUntil - now) > 0) c = flash; else flash = C_OFF;
    if (c == shown) return;
    shown = c;
    ledPin(pins->r, c & C_RED); ledPin(pins->g, c & C_GREEN); ledPin(pins->b, c & C_BLUE);
  }
};

// ---- hex helpers (all Bridge payloads are strings: robust and easy to debug) ----
static inline int hexNib(char c) {
  if (c >= '0' && c <= '9') return c - '0';
  if (c >= 'a' && c <= 'f') return c - 'a' + 10;
  if (c >= 'A' && c <= 'F') return c - 'A' + 10;
  return -1;
}
// Decodes "0A1b 2C" style text (spaces/colons ignored). Returns byte count or -1 on bad input.
static inline int hexDecode(const String &s, uint8_t *out, int maxLen) {
  int n = 0, hi = -1;
  for (unsigned i = 0; i < s.length(); i++) {
    char ch = s[i];
    if (ch == ' ' || ch == ':' || ch == ',' || ch == '-') continue;
    int v = hexNib(ch);
    if (v < 0) return -1;
    if (hi < 0) hi = v;
    else { if (n >= maxLen) return -1; out[n++] = (uint8_t)((hi << 4) | v); hi = -1; }
  }
  return (hi < 0) ? n : -1;
}
static inline void hexAppend(String &s, const uint8_t *d, int n) {
  static const char H[] = "0123456789ABCDEF";
  for (int i = 0; i < n; i++) { s += H[d[i] >> 4]; s += H[d[i] & 15]; }
}
static inline String hexByte(uint8_t b) { String s; hexAppend(s, &b, 1); return s; }

// ---- raw register access (STM32U585, non-secure aliases) ----
#define PB_REG(a) (*(volatile uint32_t *)(a))
static const uint32_t GPIOB_BASE_ADDR = 0x42020400;      // MODER 0x00, OTYPER 0x04, PUPDR 0x0C, IDR 0x10, ODR 0x14, BSRR 0x18
static const uint32_t DWT_CTRL_ADDR = 0xE0001000, DWT_CYCCNT_ADDR = 0xE0001004, DEMCR_ADDR = 0xE000EDFC;

static inline void cycEnable() { PB_REG(DEMCR_ADDR) |= (1u << 24); PB_REG(DWT_CTRL_ADDR) |= 1u; }
static inline uint32_t cycNow() { return PB_REG(DWT_CYCCNT_ADDR); }
static inline int gpiobIn(int pin) { return (PB_REG(GPIOB_BASE_ADDR + 0x10) >> pin) & 1; }
