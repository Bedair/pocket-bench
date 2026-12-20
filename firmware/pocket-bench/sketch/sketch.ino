// Pocket Bench - MCU firmware (STM32U585 on the Arduino UNO Q)
// Does all bus work in real time and exposes it to the Linux side through the Arduino Bridge.
// Every RPC argument and result is a plain string or int (see PROTOCOL.md).
//
// Rules for this file:
//  - loop() must never block: provide_safe handlers only run between two loop() passes.
//  - Bridge.notify() only from loop(), never from ISRs or Zephyr callbacks.
#include <Arduino_RouterBridge.h>
#include "pb_common.h"
#include "pb_i2c.h"
#include "pb_uart.h"
#include "pb_can.h"
#include "pb_sched.h"
#include "pb_selftest.h"

// pb_hello() -> "PocketBench,<fw>,fd=<0|1>,oneshot=<0|1>"
static String pb_hello() {
  String s = "PocketBench," PB_FW_VERSION ",fd=";
  s += (canCaps & CAN_MODE_FD) ? 1 : 0;
#ifdef CAN_MODE_ONE_SHOT
  s += ",oneshot="; s += (canCaps & CAN_MODE_ONE_SHOT) ? 1 : 0;
#else
  s += ",oneshot=0";
#endif
  return s;
}

// pb_stream(bus, on): turn live forwarding of "uart" or "can" traffic to Linux on/off
static bool uartStreaming = true;
static int pb_stream(String bus, bool on) {
  if (bus == "uart") uartStreaming = on;
  else if (bus == "can") canStreaming = on;
  else return -1;
  return on ? 1 : 0;
}

static void bootSweep() {
  StatusLed *all[] = {&ledI2c, &ledUart, &ledCan};
  static const uint8_t seq[] = {C_RED, C_GREEN, C_BLUE};
  for (uint8_t c : seq) {
    for (StatusLed *l : all) { l->setBase(c); l->update(); }
    delay(120);
  }
  for (StatusLed *l : all) { l->setBase(C_OFF); l->update(); }
}

void setup() {
  bootSweep();
  ledCan.setBase(C_WHITE); ledCan.update();      // white on CAN LED = waiting for Linux side

  i2cBegin();
  uartBegin();
  canBegin();
  schedBegin();

  Bridge.begin();
  Bridge.provide_safe("pb_hello", pb_hello);
  Bridge.provide_safe("pb_stream", pb_stream);
  Bridge.provide_safe("pb_i2c_cfg", pb_i2c_cfg);
  Bridge.provide_safe("pb_i2c_scan", pb_i2c_scan);
  Bridge.provide_safe("pb_i2c_xfer", pb_i2c_xfer);
  Bridge.provide_safe("pb_i2c_dump", pb_i2c_dump);
  Bridge.provide_safe("pb_i2c_health", pb_i2c_health);
  Bridge.provide_safe("pb_i2c_recover", pb_i2c_recover);
  Bridge.provide_safe("pb_uart_cfg", pb_uart_cfg);
  Bridge.provide_safe("pb_uart_tx", pb_uart_tx);
  Bridge.provide_safe("pb_uart_stats", pb_uart_stats);
  Bridge.provide_safe("pb_uart_autobaud", pb_uart_autobaud);
  Bridge.provide_safe("pb_can_cfg", pb_can_cfg);
  Bridge.provide_safe("pb_can_tx", pb_can_tx);
  Bridge.provide_safe("pb_can_status", pb_can_status);
  Bridge.provide_safe("pb_can_clear", pb_can_clear);
  Bridge.provide_safe("pb_can_autobaud", pb_can_autobaud);
  Bridge.provide_safe("pb_can_sched_set", pb_can_sched_set);
  Bridge.provide_safe("pb_can_sched_ctl", pb_can_sched_ctl);
  Bridge.provide_safe("pb_can_sched_list", pb_can_sched_list);
  Bridge.provide_safe("pb_selftest", pb_selftest);

  ledCan.setBase(C_BLUE);
}

static uint32_t lastHealth = 0;

void loop() {
  uartPoll(uartStreaming);
  canPoll();
  uint32_t now = millis();
  if (now - lastHealth >= 100) { lastHealth = now; canHealth(); }
  ledI2c.update();
  ledUart.update();
  ledCan.update();
}
