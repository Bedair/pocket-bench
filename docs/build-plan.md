# Pocket Bench — Phased Build Plan

Board in hand. Contest deadline: 20 December 2026. ~19 weeks available.
Budget assumption: ~10 hrs/week alongside TensorScope — so phases are
sized to be completable, not aspirational.

The ordering principle: **retire the biggest risk first, spend money
last, polish at the end.** Web app before validation would be building a
UI for a device that might not be able to exist.

---

## Execution order (updated 2026-08-15)

Phase 0's exit criteria are met (0.2 and 0.5 both PASSED — see below),
so the original phase *numbers* below are kept as-is (findings files
already reference them, e.g. `docs/findings/phase0-0.2.md`), but the
**order they're worked in** now diverges from the numbering, because
the shield doesn't exist yet and there's no reason to wait on it for
work that doesn't need it:

1. **Phase 3, tasks 3.1–3.3 only** (webserver core: stack choice,
   AP-mode Wi-Fi/mDNS, UI shell) — next up. Zero hardware dependency
   beyond the UNO Q itself, built against a **draft, explicitly
   provisional** config schema.
2. **Phase 1** (breadboard prototype) — first real hardware step:
   small breakout-board spend (PCA9306, SN74AXC2T45, TCAN1044), *not*
   the shield. This is where 1.4 finalizes the real IPC schema against
   observed protocol behavior — the draft schema from step 1 gets
   reconciled here, not treated as final before this point.
3. **Phase 2** (shield PCBA) — real money, Fusion Electronics design,
   ordering boards.
4. **Phase 3, remainder** (3.4 backend↔IPC plumbing against the real
   schema, 3.5 live traffic view, 3.6 status LEDs — LEDs are
   physically on the shield, so this task hard-depends on Phase 2) +
   **Phase 4** (enclosure, needs the real assembled stack height).
5. **Phase 5** (submission).

Phase 0's remaining, non-gating tasks (0.3 I²C controller mode, 0.4
UART, 0.6 CAN FD loopback) need no purchases and don't block anything
above — do them opportunistically, in parallel, whenever convenient.

Everything below keeps its original phase number and content for
reference; the note above is the actual plan of record for what to do
next.

---

## Phase 0 — Feasibility Gate — **DONE (2026-08-15)**

The one question that decided the product: does the Arduino-on-Zephyr
stack expose hardware peripheral (slave) mode on the STM32U585?

On flying leads, no PCB, no shield:

- [x] 0.1  Bring up the board, run App Lab examples, confirm the
           Linux ↔ MCU toolchain works at all — PASS,
           `docs/findings/phase0-0.1.md`
- [x] 0.2  **I²C peripheral mode** — register the U585 as a slave at a
           fixed address, respond to reads from a second board (any
           Arduino/Pi as master). THE gate. — **PASS**,
           `docs/findings/phase0-0.2.md`
- [ ] 0.3  I²C controller mode — scan, read/write (expected easy; do it
           anyway to learn the API surface) — not started, non-gating
- [ ] 0.4  UART echo + pattern-match responder in firmware — not
           started, non-gating
- [x] 0.5  Linux ↔ STM32 IPC — send a config blob from a Linux script,
           have the MCU change behavior without reflash. This is the
           architecture's spine; prove it early. — **PASS**,
           `docs/findings/phase0-0.5.md`
- [ ] 0.6  CAN FD register-level bring-up WITHOUT transceiver — loopback
           mode only (FDCAN has internal loopback; no hardware needed)
           — not started, non-gating

**Exit criteria:** 0.2 and 0.5 work, even crudely. **Met.**
**Deliverable:** a one-page findings note (also becomes Hackster update
content — "validated on wires" is a great progress post). Done for
0.1/0.2/0.5; 0.3/0.4/0.6 still get their own notes whenever they're
tackled.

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
           the contract the web app builds against in Phase 3 (and
           reconciles whatever draft schema Phase 3.1–3.3 used first)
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

**Now (no hardware dependency — see "Execution order" above):**

- [ ] 3.1  Stack choice: lightweight Python (FastAPI + static files) or
           Node — pick whatever's already comfortable; served on the
           Dragonwing, rendered in any browser
- [ ] 3.2  AP-mode Wi-Fi with captive onboarding + mDNS
           (pocketbench.local); STA join as a settings page
- [ ] 3.3  Pages: protocol select → per-protocol config (register-map
           editor, UART rules, CAN rules) → live log view → profile
           save/load as JSON download/upload — build against a **draft**
           config schema, explicitly labeled provisional until 1.4 lands

**Later (blocked on Phase 1's real schema / Phase 2's shield):**

- [ ] 3.4  Backend bridges browser ⇄ IPC (the Phase 1.4 schema — no new
           invention here, just plumbing; reconcile against whatever
           draft 3.3 used)
- [ ] 3.5  Live traffic view (poll or websocket) + CSV/JSON log export
- [ ] 3.6  Four status LEDs driven from real state — **hard-depends on
           Phase 2**, the LEDs are physically on the shield

**Exit criteria:** the Phase 1.6 demo, but from a phone browser, no
laptop, no files edited by hand. (This full exit criteria needs 3.4/3.6,
i.e. needs Phase 1 and 2 done — 3.1–3.3 alone get a working, navigable
UI shell against mock/local data, which is real filmable progress on
its own but isn't the full phase exit.)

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
P0 (gate, DONE) ──> P3.1-3.3 (webserver core, no HW) ──> P1 (breadboard, $) ──> P2 (shield PCB, $$) ──┐
                                                                                                        ├──> P3.4-3.6 ──> P4 ──> P5
                                                                                                        └──> P4 (enclosure)
```

Two deliberate overlaps still make the schedule work:
- Phase 3's webserver-core slice (3.1–3.3) now runs *before* Phase 1/2
  instead of during the PCB wait, since it has no hardware dependency
  at all — no reason to leave that idle time unused
- Phase 2 schematic work can start during Phase 1's tail once the part
  choices are proven on breadboard

## Standing rules

1. Nothing is ordered before Phase 0 passes. (Phase 0 passed
   2026-08-15 — 0.3/0.4/0.6 remain optional and non-gating.)
2. Every phase ends with something filmable — each one is a Hackster
   progress update, and judges reward visible momentum on WIP projects.
3. Scope changes get tested against one question: does v1 need it to
   prove "be the missing device"? If no, it goes to the v2 list, not
   the schedule.
4. Work that has no hardware dependency can be pulled forward ahead of
   its original phase number — the phase numbers describe risk/spend
   order, not a strict calendar. Anything schema- or hardware-shaped
   built early (e.g. Phase 3's draft config schema) must be clearly
   labeled provisional until the phase that actually defines it
   (Phase 1.4) is done.
