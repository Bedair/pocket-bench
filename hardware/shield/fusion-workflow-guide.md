# Pocket Bench Shield — Fusion Electronics Workflow Guide

From an empty Electronics Design document to Gerbers ready for PCBWay
Turnkey Assembly. Use alongside `BOM.md` and `schematic-build-guide.md`
in this same folder.

Honest caveat up front: Fusion has shipped at least two feature updates
in the time since my training data — an Electronics Browser was added,
and general UI polish landed more recently. Menu locations below are my
best current understanding, not something I've clicked through myself
this week. If a command isn't where I say, use Fusion's search bar
(magnifying glass, top of the window) and type the command name — it
will find it regardless of which menu it's actually in.

---

## Part A — Schematic capture

You've already done this: **Electronics Design → name it → Create New**
opens directly into the Schematic workspace.

### A1. Place every fixed-function part (library coverage test)

Use the **Insert Component** / parts-search panel (usually a magnifying
glass or "+" icon in the schematic toolbar). Search each MPN from
`BOM.md` by exact part number, not description — exact MPN search is
far more reliable than a generic search like "I2C level shifter."

Place all seven in one pass: TCAN1044ADRQ1, PCA9306DCUR,
SN74AXC2T45DCUR, TPS63020DSJR, 74HC4051PW118, TS5A23157DBVR,
USBLC6-2SC6. Note anything that returns no result — don't stop to fix
it yet, finish the pass first.

**If a part isn't found:** you have three options, in order of
preference — (1) search by manufacturer name instead of exact MPN, some
libraries index that way; (2) use a close sibling part's symbol
temporarily (same pinout, different package suffix) and swap later;
(3) build a custom symbol in the **Electronics Library** tile from the
dialog you saw earlier. Don't default to (3) first — it's the slowest
path and most parts in this BOM are common enough to be indexed.

### A2. Add connectors and passives

- 3× Phoenix 1840382 terminal blocks (search "1840382" or "MC 1,5/4-ST")
- 4× UNO Q mating headers — search "2.54mm female header 10 position"
  etc., or use a generic female header symbol and set pin count manually
- Generic symbols for LEDs, resistors, capacitors — Fusion's basic
  symbol library has these under passive/generic categories, no MPN
  search needed for values you'll finalize later

### A3. Wire it up

Follow `schematic-build-guide.md` section by section (power/ground →
I²C → UART → CAN → VTARGET → LEDs). Two mechanics worth knowing:

- **Net labels beat long wires.** For nets that travel far across the
  sheet (5V, 3V3, VTARGET, GND), use a net-name label on each pin
  instead of drawing a wire across the whole page — same electrical
  net, far more readable schematic. This is what the build guide's net
  names (`I2C_SDA_TGT`, `VTARGET_SEL0`, etc.) are for — type the same
  label at both ends and Fusion treats them as connected.
- **Power/ground symbols**, not floating wire stubs. Drop a proper GND
  symbol (usually in a "Power" symbol category) rather than leaving a
  wire end unconnected-looking — this is what makes ERC meaningful
  rather than just checking your own labels.

### A4. Run ERC after each section

**Inspect → Electrical Rules Check** (or search "ERC"). Run it after
finishing each bus (I²C, then UART, then CAN, then VTARGET) rather than
only at the very end — a mistake caught right after you make it takes
thirty seconds to fix; the same mistake found after wiring six more
things takes longer to trace back.

Common ERC noise at this stage: unconnected pins on parts you haven't
wired yet (expected, ignore until that section is done), and "no power
source" warnings if you haven't placed power/ground symbols yet (fix by
A3's second point).

---

## Part B — Transition to PCB

Once ERC is clean (or clean enough — SPI's DNP pads may still show as
unconnected, that's fine, they're genuinely unconnected in v1):

**Push/Update to PCB** — usually a toolbar button labeled something like
"Update PCB from Schematic" or found under a Board/PCB menu. This
generates a matching PCB document with every footprint present but
unplaced, and every net waiting to be routed. This is a one-way sync
from schematic to board on first use; after that, running it again
brings across any schematic changes without disturbing footprints
you've already placed — safe to re-run whenever you add/change
something in the schematic.

You're now in the **PCB** workspace, a different view within the same
Electronics document.

---

## Part C — Board outline & mechanical setup

This is where the project's Gerber-derived geometry earns its keep —
you're not guessing at any of this.

### C1. Draw the board outline

On the **Board Outline** or **Mechanical** layer, draw a rectangle
**68.58 × 53.34 mm** — the full UNO outline, not an inset shape (an
inset outline was V7's original enclosure mistake; the same trap
applies here: the four mounting holes are only valid on the true UNO
footprint).

### C2. Place the four mounting holes

Non-plated (or plated, your choice — plated is more common for
mechanical-only holes too) 3.2 mm holes at these exact board-local
coordinates, origin at the board's bottom-left corner:

| Hole | X | Y |
|---|---|---|
| 1 | 13.97 | 2.54 |
| 2 | 15.24 | 50.80 |
| 3 | 66.04 | 7.62 |
| 4 | 66.04 | 35.56 |

### C3. Reserve the stacking-header footprint zones

Both LONG edges carry the male headers that plug into the UNO Q's own
female sockets. Place four male header footprints (matching the four
female connectors you added to the schematic in A2) at:

| Header | Y-centre | X-span |
|---|---|---|
| 10-pin | 50.80 | 18.80 – 41.66 |
| 8-pin | 50.80 | 45.72 – 63.50 |
| 8-pin (power) | 2.54 | 27.94 – 45.72 |
| 6-pin | 2.54 | 50.80 – 63.50 |

These aren't routed to anything electrically interesting on their own —
they're the mechanical/electrical link to the UNO Q. Their pins carry
the `D0`–`D21`, `A0`–`A5`, power, and ground nets straight into your
schematic's MCU-side connections.

### C4. Convert enclosure apertures to board-local connector positions

**Do this before placing the terminal blocks** — don't eyeball it,
that's exactly the mistake the enclosure work corrected twice already.

The enclosure generator script (`hardware/enclosure/PocketBenchFusionV14.py`)
computes `hdr_y` — the three interface-connector Y positions — but in
*enclosure-frame* coordinates, which include the board's offset inside
the enclosure (`uno_y`, currently 6.5 mm in V14's defaults). To get the
board-local Y position for each terminal block:

```
board_local_Y = hdr_y[i] - uno_y
```

Run the script (or just read its printed output) to get current
`hdr_y` and `uno_y` values, subtract, and use those three results as
your terminal-block Y-centres along the board's right edge (X ≈
68.58 mm, connector body extending outward from there). This keeps the
PCB's connectors and the enclosure's apertures guaranteed to agree,
because they're derived from the same source rather than measured
twice by eye.

### C5. Set the board thickness / stack info

Standard 1.6 mm, 2-layer is almost certainly right for this board —
nothing here needs more layers (no BGAs, no high-speed differential
pairs, CAN FD at these lengths doesn't need controlled impedance on a
board this small). If Fusion asks for a layer stack, pick 2-layer,
1.6 mm, and move on; don't over-engineer the stack for a shield this
simple.

---

## Part D — Placing the remaining footprints

With the mechanical anchors (outline, holes, headers, connectors) fixed,
place everything else:

1. The four IC footprints (TCAN1044A, PCA9306, SN74AXC2T45, TPS63020) —
   put them roughly near the connector/header they primarily serve, to
   keep trace lengths short and the layout readable
2. 74HC4051, TS5A23157 — near VTARGET generation and CAN respectively
3. TVS array ×4 — as close to each terminal block as placement allows
   (this matters electrically, not just cosmetically — protection
   devices work best placed before the signal travels far onto the
   board)
4. Passives — decoupling caps tight against their IC's power pins,
   bulk caps near the regulator
5. LEDs — positioned to match the enclosure's status-pipe coordinates,
   same conversion logic as C4 (subtract the appropriate offset from
   the enclosure script's pipe positions)

**Keep the front strip (both long edges, where the stacking headers
are) clear of tall components on the shield's underside** — this was
flagged back when the shield's footprint first went into the enclosure
model, and it's still true: don't stack anything tall directly behind
the header rows.

---

## Part E — Routing

For a board this size and complexity, manual routing is genuinely
faster than fighting an autorouter's opinions, but Fusion's autorouter
is fine for a first pass if you want a starting point to clean up.

Order that avoids rework:
1. Power and ground first — GND ideally as a poured copper zone/plane
   rather than traced, if the layer stack supports it
2. VTARGET — this line matters more than most; keep it short and
   reasonably wide (it's driving a regulated rail, not a logic signal)
3. Each bus's signal traces (I²C, UART, CAN differential-ish pair, SPI
   reserved-but-unrouted is fine to leave as ratsnest lines since
   nothing's populated there)
4. Control/GPIO lines last (mux select, write-enable, termination
   switch) — least timing-sensitive, most forgiving of routing later

---

## Part F — DRC and 3D check

1. **Design Rule Check** (search "DRC") against PCBWay's published
   design rules (minimum trace/space, minimum drill, etc. — check
   PCBWay's capability page for their current standard-service numbers
   rather than assuming; these do change).
2. **Push to 3D** — this drops the routed board into the same document
   space as a 3D model, which is what lets you check it against the
   enclosure.
3. **Fit-check against the enclosure**: insert or reference the shield's
   3D model into your enclosure assembly (same mechanism you used for
   the UNO Q STEP file) and verify the terminal blocks actually reach
   their apertures — this is the "4.5 mm recess" question flagged
   earlier in the project, now something you can check for real instead
   of estimating.

---

## Part G — Manufacturing outputs

For PCBWay Turnkey Assembly you need, typically from an Export/
Manufacturing menu:
- Gerber files (all copper, mask, silkscreen, outline layers)
- Drill file (NC drill / Excellon)
- Pick-and-place / CPL file (component positions + rotation, for
  assembly)
- BOM export — cross-check this against `BOM.md` before sending; Fusion
  generates it from what's actually placed on the board, which is the
  authoritative source once the layout is done, but a quick diff
  against `BOM.md` catches anything that silently didn't make it onto
  the board

Zip these together per PCBWay's submission format (check their current
upload requirements — this is exactly the kind of detail worth
verifying live on their site rather than assuming it matches what a
guide from six months ago says).

---

## Part H — Save, version, commit

Fusion Electronics documents live in Fusion's cloud data structure, not
as loose files — there isn't a `.fusion_shield` file to `git add`.
What you commit to the repo instead:
- The exported Gerbers/drill/CPL/BOM from Part G, once you have a
  working revision
- Screenshots of the schematic and board layout (for the Hackster
  Fusion Electronics section — this is a third of the contest prize
  pool, so these screenshots are a deliverable, not an afterthought)
- Update `hardware/shield/BOM.md` if the as-placed BOM diverged from
  the frozen one during layout (footprint substitutions, added
  passives, etc.) — keep it as the single source of truth, same
  discipline as everywhere else in this repo

---

## If something doesn't match this guide

Two most likely causes: (1) a UI update moved a menu — use the search
bar; (2) a genuine design question came up that this guide didn't
anticipate — that's normal for a first PCB pass, bring it back and we
work through it with the same verify-before-trusting approach used for
everything else in this project.
