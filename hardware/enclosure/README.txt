POCKET BENCH - V14 Fusion Concept Generator
=============================================
Fixation change: shelf + snap-fit insert lid. No screws.

RUN: Fusion > Utilities > Scripts and Add-Ins > "+" > this folder >
     Run PocketBenchFusionV14.py


THE CHANGE
==========
V13 was a tub + cap: the lid rested ON TOP of the base's outer wall, like
a lid resting on a box rim, held down with four M2 corner screws.

V14 changes both HOW the lid sits and HOW it's held, matching your
reference image (a recessed lid with a visible border, no visible
fasteners):

  - The base's outer wall now runs the FULL enclosure height. It is the
    visible rim you see all the way round.
  - The lid is smaller than the base's outer footprint and drops down
    INSIDE that wall, resting on an internal shelf moulded partway down.
    Its top face sits recessed below the top edge by pb_lid_reveal - the
    visible border framing it.
  - Retention is two cantilever snap tabs, front and back, not screws. No
    screw bosses, no clearance holes, nothing in the BOM for this joint.


GEOMETRY
========
Envelope        81.6 x 66.3 x 34.1 mm   (V13 was 81.6 x 66.3 x 32.7)
Shelf top       z = 29.60   (lid's underside rests here)
Lid             3.0 mm thick, top face at z = 32.60
Visible reveal  1.5 mm       (lid recessed below the top edge)
Snap notch      z = 26.70 .. 28.10, cut into the front and back walls
UNO Q PCB       z =  5.00 .. 6.60
Shield PCB      z = 15.10 .. 16.70
Interface hdrs  z = 16.70 .. 25.20, apertures 17.20 .. 24.70, cut in BASE
USB aperture    z =  4.48 .. 11.98, cut in BASE, left wall

Height grew from 32.7 to 34.1 mm. That's the real cost of the shelf and
the snap-catch pocket: both are physical features that need physical
clearance above the tallest component, and V14 states each one as an
explicit parameter rather than folding it into an unlabelled margin.


HOW THE SHELF AND LID FIT TOGETHER
====================================
The shelf is a ring of material added partway up the wall, narrowing the
opening by pb_ledge_w on each side (2.8 mm total at the defaults). The lid
is sized to be WIDER than the shelf's narrowed opening (so it can't fall
through) but NARROWER than the wall's plain opening above the shelf (so it
can slide down into position). At the defaults this gives 1.15 mm of
bearing surface per side - real material contact, not a knife edge.

Verified numerically before this was written to the script:
  - shelf inner opening (74.78 mm) < cavity opening (77.58 mm): the shelf
    actually narrows the passage.
  - lid width (77.08 mm) is between those two: it rests without falling
    through and without jamming against the wall above the shelf.


HOW THE SNAP TABS WORK
========================
Two cantilever tabs, one on the front long wall, one on the back, each at
the footprint's X midpoint - the long edges are the only walls with no
aperture on them (USB-C occupies the left short wall, the interface
connectors the right).

Each tab is a thin blade hanging from the lid's underside, with a small
nub near its tip that sits inside a matching notch pocket cut into the
base's wall. The notch is a blind pocket (0.7 mm deep into a 2.0 mm wall -
it does not breach the outside).

IMPORTANT - this is illustrative geometry, not a flex simulation. The tab
is modelled in its assembled, already-engaged position, the same way the
wall thickness or any other static feature in this file is modelled.
Fusion's solid geometry doesn't need to enact the flex motion to show a
structurally correct assembly, but a script also cannot tell you whether
your chosen material and blade thickness will actually survive repeated
flexing without fatiguing or snapping. Before relying on this for real
hardware:
  - Nylon or POM flexes well at this thickness; PLA and most resins do
    not - a 3D print in PLA is likely to crack the first few times you
    open it. Consider a printed test tab before committing the full part.
  - pb_snap_blade_t (1.2 mm) and pb_snap_gap (0.3 mm) are the two numbers
    that trade off flex effort against durability. Thinner flexes easier
    but fatigues faster.


WHAT WAS REMOVED
===================
- pb_screw_boss_d, pb_screw_clear, and all four corner screw bosses.
- pb_lid_lip / pb_lid_lip_t / pb_lid_lip_fit (V13's register-lip
  mechanism - no longer needed; the shelf does that job now).
- The "diag_clearance" check and screw_pts list (both were only used for
  the corner screw bosses).

pb_screw_pilot is KEPT - it is still used for the UNO Q / shield mounting
standoffs inside the enclosure, which is a completely separate concern
from lid fixation.


NEW PARAMETERS
===============
pb_lid_t             3.0 mm   lid insert thickness
pb_lid_reveal         1.5 mm   how far the lid sits below the top edge
pb_ledge_w             1.4 mm   shelf width, sticking in from the wall
pb_ledge_t             1.2 mm   shelf thickness
pb_lid_fit             0.25 mm  per-side clearance, lid sliding into place
pb_snap_w              7.0 mm   snap tab width
pb_snap_blade_t        1.2 mm   snap tab blade thickness
pb_snap_gap            0.3 mm   flex clearance behind the blade
pb_snap_notch_h        1.4 mm   snap catch pocket height
pb_snap_notch_d        0.7 mm   how far the catch cuts into the wall
pb_snap_engage_gap     0.3 mm   air gap between the catch and the shelf


STILL TO DO BY HAND
====================
* USB-C edge and USB_Y_CENTER are unchanged from V12/V13 - still worth
  confirming against the official STEP if you haven't already.
* pb_stack_gap (8.5 mm) - measure your actual stacking header.
* Print a single snap tab in isolation before committing the full part, to
  confirm your material and thickness choice actually flexes without
  cracking.
* Replace component 03 with the real UNO Q STEP if you have not already.
* Build the shield in Fusion Electronics.


A NOTE ON THIS APPROACH
=========================
Still a generated timeline with no sketch constraints and no design
intent - same caveat as every version before this one. Use this to lock
the envelope, the Z-stack, and the retention concept, then rebuild
natively for the real submission - and in particular, model the snap
tab's flex properly (or validate it physically) rather than trusting the
static geometry shown here.
