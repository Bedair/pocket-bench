# Pocket Bench — Phased Build Plan

Board in hand. Contest deadline: 20 December 2026. ~19 weeks available.
Budget assumption: ~10 hrs/week alongside TensorScope — so phases are
sized to be completable, not aspirational.

The ordering principle: **retire the biggest risk first, spend money
last, polish at the end.** Web app before validation would be building a
UI for a device that might not be able to exist.

---

## Phase 0 — Feasibility Gate  (Week 1–2)  ⛔ EVERYTHING WAITS ON THIS

The one question that decides the product: does the Arduino-on-Zephyr
stack expose hardware peripheral (slave) mode on the STM32U585?

On flying leads, no PCB, no shield:

- [ ] 0.1  Bring up the board, run App Lab examples, confirm the
           Linux ↔ MCU toolchain works at all
- [ ] 0.2  **I²C peripheral mode** — register the U585 as a slave at a
           fixed address, respond to reads from a second board (any
           Arduino/Pi as master). THE gate.
- [ ] 0.3  I²C controller mode — scan, read/write (expected easy; do it
           anyway to learn the API surface)
- [ ] 0.4  UART echo + pattern-match responder in firmware
- [ ] 0.5  Linux ↔ STM32 IPC — send a config blob from a Linux script,
           have the MCU change behavior without reflash. This is the
           architecture's spine; prove it early.
- [ ] 0.6  CAN FD register-level bring-up WITHOUT transceiver — loopback
           mode only (FDCAN has internal loopback; no hardware needed)

**Exit criteria:** 0.2 and 0.5 work, even crudely.
**If 0.2 fails at the Arduino API level:** drop to Zephyr driver APIs.
**If it fails at the Zephyr level:** the product pivots (CAN-first tool,
or bit-banged-I²C-slave with reduced speed) — decide then, not now.
**Deliverable:** a one-page findings note (also becomes Hackster update
content — "validated on wires" is a great progress post).

---

## Phase 1 — Breadboard Prototype  (Week 3–5)

The full product on wires and breakout boards. Ugly is fine.

- [ ] 1.1  CAN FD through a real transceiver (TCAN1044 breakout or
           hand-soldered on adapter) between the UNO Q and one real CAN
           node — respond-to-ID works
- [ ] 1.2  I²C through a PCA9306 breakout at two voltage levels
           (3.3 V and 1.8 V or 5 V target)
- [ ] 1.3  UART through a level translator
- [ ] 1.4  IPC protocol v1 defined and written down: JSON config schema
           for register maps / UART rules / CAN rules — this schema is
           the contract the web app builds against in Phase 3
- [ ] 1.5  MCU firmware skeleton: mode switching (idle / I²C-slave /
           I²C-master / UART / CAN) driven entirely by IPC messages
- [ ] 1.6  End-to-end demo: edit a JSON file on Linux → target board
           sees a different sensor. Film it. (Hackster mid-project post.)

**Exit criteria:** all three protocols work through translation hardware,
configured from the Linux side without reflashing.
**Why before the PCB:** every surprise found here is free; the same
surprise found after ordering boards costs a respin.

---

## Phase 2 — Shield PCBA  (Week 5–9, overlaps Phase 1's tail)

Now spend money. Design in **Fusion Electronics** — this is a third of
the contest prize pool, so the schematic and layout ARE deliverables,
not just means.

- [ ] 2.1  Freeze the connector part numbers FIRST (terminal blocks +
           the stacking headers) and pull their real 3D models/footprints
           — apertures and enclosure cutouts derive from these
- [ ] 2.2  Schematic: PCA9306 (I²C), SN74AXC2T45 ×2 (UART, SPI-reserved),
           TCAN1044A + switchable termination, TVS arrays, VTARGET
           preset regulator + the hardware write-enable switch, 4 status
           LEDs, SPI pads (DNP)
- [ ] 2.3  Layout on the full UNO outline; keep the front strip clear of
           tall parts (JPOWER/JANALOG pins beneath), LED positions
           matching the lid light-pipe coordinates
- [ ] 2.4  Push to 3D, drop into the enclosure assembly, check the
           terminal blocks actually reach their apertures (the 4.5 mm
           recess issue — resolve it here with real connector depth)
- [ ] 2.5  DRC against PCBWay rules; order boards + stencil + parts
           (order early in the phase — shipping to Germany is 1–2 weeks
           of dead time you run Phase 3 inside)
- [ ] 2.6  Assemble, smoke-test rails first, then port Phase 1 firmware

**Exit criteria:** Phase 1's demo runs on the shield instead of the
breadboard.
**Deliverable:** the Fusion Electronics project — screenshots go straight
into the Hackster "Fusion Electronics" section.

---

## Phase 3 — Web Application + Webserver  (Week 8–13, starts during the
PCB wait)

Your two phases, merged deliberately: on the UNO Q there is no useful
distinction — the "webserver" is just the Linux app serving the UI. Split
them and you'd build an API twice.

- [ ] 3.1  Stack choice: lightweight Python (FastAPI + static files) or
           Node — pick whatever's already comfortable; served on the
           Dragonwing, rendered in any browser
- [ ] 3.2  AP-mode Wi-Fi with captive onboarding + mDNS
           (pocketbench.local); STA join as a settings page
- [ ] 3.3  Pages: protocol select → per-protocol config (register-map
           editor, UART rules, CAN rules) → live log view → profile
           save/load as JSON download/upload
- [ ] 3.4  Backend bridges browser ⇄ IPC (the Phase 1.4 schema — no new
           invention here, just plumbing)
- [ ] 3.5  Live traffic view (poll or websocket) + CSV/JSON log export
- [ ] 3.6  Four status LEDs driven from real state

**Exit criteria:** the Phase 1.6 demo, but from a phone browser, no
laptop, no files edited by hand.

---

## Phase 4 — Enclosure Finalization  (Week 12–15)

Only now — because apertures depend on the real connector parts (2.1)
and the assembled board stack's true height.

- [ ] 4.1  Measure the actual assembled stack (real stacking header, real
           terminal blocks) — replace pb_stack_gap's assumption
- [ ] 4.2  Rebuild the enclosure NATIVELY in Fusion (constrained
           sketches, real Shell/draft/fillet features) using the script
           model only as the dimensional reference — this is what judges
           open
- [ ] 4.3  Print, fit, iterate — snap-fit tabs especially: print a
           test-tab coupon first, verify the material survives flexing
- [ ] 4.4  Final print/finish for photos

**Exit criteria:** real hardware inside a real enclosure, closed with
snaps, everything reachable.

---

## Phase 5 — Submission Package  (Week 15–18, buffer week 19)

- [ ] 5.1  Hackster story final pass: replace concept renders with real
           photos, add the validation findings, the Fusion Electronics
           section, the demo video
- [ ] 5.2  Demo video: the 90-second version of Phase 1.6 — target board
           thinks a sensor exists; camera pans to Pocket Bench
- [ ] 5.3  Exploded render + section views from the NATIVE Fusion model
- [ ] 5.4  `.f3d` + Gerbers + firmware + web app to the repo
- [ ] 5.5  Submit BEFORE the deadline week — Hackster's uploader under
           deadline load is a known misery

---

## The dependency picture

```
P0 (gate) ──> P1 ──> P2 (PCB $) ──┐
                └──> P3 (web, runs during PCB wait) ──> P4 ──> P5
```

Two deliberate overlaps make the schedule work:
- Phase 3 starts while Phase 2's boards are in transit (dead time)
- Phase 2 schematic work can start during Phase 1's tail once the part
  choices are proven on breadboard

## Standing rules

1. Nothing is ordered before Phase 0 passes.
2. Every phase ends with something filmable — each one is a Hackster
   progress update, and judges reward visible momentum on WIP projects.
3. Scope changes get tested against one question: does v1 need it to
   prove "be the missing device"? If no, it goes to the v2 list, not
   the schedule.
```
