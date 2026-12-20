"""
Pocket Bench enclosure v3 - rounded box with a flush inset cover, plug-sized USB-C opening, engraved logo (Autodesk Fusion, Python API).

Creates two components in the active design:
  Enclosure_Box    rounded one-piece box (floor + walls), open on top with a rebate
  Enclosure_Cover  flat cover plate that sits flush inside the rebate, 4 corner screws

COORDINATE FRAME (mm)
  X, Y : board frame, origin = lower-left corner of the UNO Q / shield outline
         (KiCad X-100, 153.34-Y). +X = side with J1, J2, S1. Y up.
  Z    : 0 = underside of the UNO Q PCB, +Z up.

Parameters marked VERIFY are assumptions: check them in Fusion with Inspect > Measure
on your aligned shield + UNO Q models, edit below, delete the two components, run again.
Not executed in Fusion by the author: if it errors, send the message.
"""
import math
import adsk.core
import adsk.fusion
import traceback

# ---------------------------------------------------------------- PARAMETERS
BOARD_W, BOARD_H, PCB_T = 68.58, 53.34, 1.6      # PCB_T = shield PCB
UNOQ_PCB_T = 1.0        # UNO Q PCB thickness, measured on the UNO Q model by the fit check

# Stack (VERIFY)
SOCKET_H = 8.5          # UNO Q socket height above UNO Q PCB top          VERIFY (fit check reports it)
HDR_PLASTIC = 2.54      # male header plastic under the shield
TALL_TOP = 3.0          # tallest part on shield top (measured 2.56 mm)
TOP_CLEAR = 1.0         # air above tallest part
STANDOFF_H = 6.0        # UNO Q lowest point is 5.02 mm below its PCB underside (measured)

# Box and cover
CLR = 0.5               # board edge to inner wall
WALL = 4.0
FLOOR_T = 2.0
OUT_R = 5.0             # outer corner radius
IN_R = 1.0              # cavity corner radius (kept small: board corners are square)
RIM = 1.0               # dark rim visible around the cover
COVER_T = 2.5           # cover thickness = rebate depth (cover sits flush)
TOL = 0.2               # cover clearance in rebate

# Corner screws: M2 self-tapping
SCREW_FROM_OUTER = 3.2  # screw centre distance from the outer faces (both axes)
PILOT_D = 1.7
CLEAR_D = 2.2
HEAD_D = 3.6
HEAD_DEPTH = 1.2        # counterbore depth in cover
PILOT_DEPTH = 8.0

# UNO Q mounting holes (official CAD, board frame): posts + locating pins
UNOQ_HOLES = [(13.97, 2.54), (15.24, 50.8), (66.04, 7.62), (66.04, 35.56)]
POST_D, PIN_D, PIN_H = 6.0, 2.9, 1.4

# Windows in the walls (board frame, from KiCad fab layer): (name, wall, y_min, y_max)
WINDOW_PAD = 0.7
WINDOWS = [
    ('J2', 'R', 35.68, 45.84),
    ('S1', 'R', 23.32, 30.02),
    ('J1', 'R', 7.48, 17.64),
    ('J3', 'L', 18.26, 28.42),
    ('S2', 'L', 5.89, 12.59),
]
WIN_Z_BELOW, WIN_Z_ABOVE = 0.5, 3.5   # around the shield top surface

# Status LED holes in the cover: D1 power, D2 I2C, D3 UART, D4 CAN
LEDS = [(31.5, 40.17), (31.5, 31.17), (31.5, 22.17), (31.5, 13.17)]
LED_HOLE_D = 3.0

# UNO Q USB-C opening, -X wall. Y centre from the two USB-C drills (5.373, 34.446/41.246) VERIFY
# USB-C opening = receptacle (8.94 x 3.26 mm) + margin, centred on the port.
# Get USBC_Y and USBC_Z (port centre, board frame) from Pocket_Bench_Fit_Check.py, which
# prints them from the UNO Q model. Defaults: Y from the CAD drill pair, Z = PCB top + 1.63.
USBC_Y = 37.86                  # measured on the UNO Q model
USBC_Z = 2.50                   # measured on the UNO Q model
USBC_MARGIN = 1.0               # clearance added around the receptacle on each side
USBC_W = 8.94 + 2 * USBC_MARGIN
USBC_H = 3.26 + 2 * USBC_MARGIN
USBC_Z0, USBC_Z1 = USBC_Z - USBC_H / 2.0, USBC_Z + USBC_H / 2.0
# NOTE: plug overmolds are up to 12.35 x 6.5 mm and the opening is 4.5 mm deep. If your
# cable does not seat fully, add a larger outer pocket or thin the wall here.

# Logo engraved in the cover top (board frame), two lines, centred on LOGO_X/LOGO_Y
LOGO_TEXT = 'POCKET\nBENCH'
LOGO_X, LOGO_Y = 51.0, 26.67
LOGO_W, LOGO_H = 26.0, 15.0     # text box size
LOGO_TEXT_H = 5.5               # letter height
LOGO_DEPTH = 0.6                # engraving depth
LOGO_FONT = 'Arial Black'       # falls back to the default font if not installed

# ------------------------------------------------------------- DERIVED VALUES
SHIELD_BOT = UNOQ_PCB_T + SOCKET_H + HDR_PLASTIC
SHIELD_TOP = SHIELD_BOT + PCB_T
INNER_CEIL = SHIELD_TOP + TALL_TOP + TOP_CLEAR     # underside of the cover
TOP_Z = INNER_CEIL + COVER_T                       # flush top of box and cover
FLOOR_BOT = -STANDOFF_H - FLOOR_T

IN_X0, IN_Y0 = -CLR, -CLR
IN_X1, IN_Y1 = BOARD_W + CLR, BOARD_H + CLR
OUT_X0, OUT_Y0 = IN_X0 - WALL, IN_Y0 - WALL
OUT_X1, OUT_Y1 = IN_X1 + WALL, IN_Y1 + WALL

WARNINGS = []
NEW = adsk.fusion.FeatureOperations.NewBodyFeatureOperation
JOIN = adsk.fusion.FeatureOperations.JoinFeatureOperation
CUT = adsk.fusion.FeatureOperations.CutFeatureOperation


# ---------------------------------------------------------------- API HELPERS
def cm(v):
    return v / 10.0


def P(x, y):
    return adsk.core.Point3D.create(cm(x), cm(y), 0)


def new_component(root, name):
    occ = root.occurrences.addNewComponent(adsk.core.Matrix3D.create())
    occ.component.name = name
    return occ.component


def sketch_at(comp, z):
    planes = comp.constructionPlanes
    pin = planes.createInput()
    pin.setByOffset(comp.xYConstructionPlane, adsk.core.ValueInput.createByReal(cm(z)))
    return comp.sketches.add(planes.add(pin))


def extrude(comp, sk, z0, z1, op):
    ext = comp.features.extrudeFeatures
    inp = ext.createInput(sk.profiles.item(0), op)
    inp.setDistanceExtent(False, adsk.core.ValueInput.createByReal(cm(z1 - z0)))
    return ext.add(inp)


def draw_rrect(sk, x0, y0, x1, y1, r):
    """Closed rounded rectangle from 4 arcs + 4 lines (all connected by shared points)."""
    arcs = sk.sketchCurves.sketchArcs
    lines = sk.sketchCurves.sketchLines
    q = math.pi / 2.0
    a_bl = arcs.addByCenterStartSweep(P(x0 + r, y0 + r), P(x0, y0 + r), q)
    a_br = arcs.addByCenterStartSweep(P(x1 - r, y0 + r), P(x1 - r, y0), q)
    a_tr = arcs.addByCenterStartSweep(P(x1 - r, y1 - r), P(x1, y1 - r), q)
    a_tl = arcs.addByCenterStartSweep(P(x0 + r, y1 - r), P(x0 + r, y1), q)
    lines.addByTwoPoints(a_bl.endSketchPoint, a_br.startSketchPoint)     # bottom
    lines.addByTwoPoints(a_br.endSketchPoint, a_tr.startSketchPoint)     # right
    lines.addByTwoPoints(a_tr.endSketchPoint, a_tl.startSketchPoint)     # top
    lines.addByTwoPoints(a_tl.endSketchPoint, a_bl.startSketchPoint)     # left


def rrect(comp, x0, y0, x1, y1, r, z0, z1, op):
    sk = sketch_at(comp, z0)
    draw_rrect(sk, x0, y0, x1, y1, r)
    return extrude(comp, sk, z0, z1, op)


def box(comp, x0, y0, z0, x1, y1, z1, op):
    sk = sketch_at(comp, z0)
    sk.sketchCurves.sketchLines.addTwoPointRectangle(P(x0, y0), P(x1, y1))
    return extrude(comp, sk, z0, z1, op)


def cyl(comp, cx, cy, z0, z1, d, op):
    sk = sketch_at(comp, z0)
    sk.sketchCurves.sketchCircles.addByCenterRadius(P(cx, cy), cm(d / 2.0))
    return extrude(comp, sk, z0, z1, op)


def _cut_down(comp, entities, depth):
    """Cut `depth` mm downward (-Z) from the sketch plane using a profile/text collection."""
    ext = comp.features.extrudeFeatures
    inp = ext.createInput(entities, CUT)
    dist = adsk.fusion.DistanceExtentDefinition.create(adsk.core.ValueInput.createByReal(cm(depth)))
    inp.setOneSideExtent(dist, adsk.fusion.ExtentDirections.NegativeExtentDirection)
    return ext.add(inp)


def engrave_text(comp, text, cx, cy, w, h, text_h, z_top, depth, font):
    """Engrave multi-line text into the face at z_top (cut downward). Tries the text
    object first, then the individual sketch profiles one by one."""
    sk = sketch_at(comp, z_top)
    texts = sk.sketchTexts
    ti = texts.createInput2(text, cm(text_h))
    ti.setAsMultiLine(P(cx - w / 2.0, cy + h / 2.0), P(cx + w / 2.0, cy - h / 2.0),
                      adsk.core.HorizontalAlignments.CenterHorizontalAlignment,
                      adsk.core.VerticalAlignments.MiddleVerticalAlignment, 0)
    try:
        ti.fontName = font
    except Exception:
        pass
    st = texts.add(ti)

    # attempt 1: extrude the SketchText object itself
    try:
        col = adsk.core.ObjectCollection.create()
        col.add(st)
        _cut_down(comp, col, depth)
        return 'text object'
    except Exception:
        pass

    # attempt 2: cut each sketch profile separately (skip the ones Fusion rejects)
    ok = 0
    for i in range(sk.profiles.count):
        try:
            col = adsk.core.ObjectCollection.create()
            col.add(sk.profiles.item(i))
            _cut_down(comp, col, depth)
            ok += 1
        except Exception:
            continue
    if ok == 0:
        raise RuntimeError('No usable text profile (profiles in sketch: %d)' % sk.profiles.count)
    return '%d profiles' % ok


def screw_points():
    s = SCREW_FROM_OUTER
    return [(OUT_X0 + s, OUT_Y0 + s), (OUT_X1 - s, OUT_Y0 + s),
            (OUT_X0 + s, OUT_Y1 - s), (OUT_X1 - s, OUT_Y1 - s)]


# Colours matched to the Pocket Bench artwork: dark charcoal box, orange cover
BOX_RGB = (58, 63, 71)
COVER_RGB = (232, 84, 24)


def set_body_color(app, design, comp, rgb, name):
    """Give the component's body a custom solid colour (copy of a library plastic)."""
    try:
        base = None
        for lib in app.materialLibraries:
            for ap in lib.appearances:
                if 'plastic' in ap.name.lower():
                    for pr in ap.appearanceProperties:
                        if pr.name == 'Color':
                            base = ap
                            break
                if base:
                    break
            if base:
                break
        if base is None:
            return False
        cp = design.appearances.itemByName(name)
        if cp is None:
            cp = design.appearances.addByCopy(base, name)
        for pr in cp.appearanceProperties:
            if pr.name == 'Color':
                pr.value = adsk.core.Color.create(rgb[0], rgb[1], rgb[2], 255)
        comp.bRepBodies.item(0).appearance = cp
        return True
    except Exception:
        return False


# ---------------------------------------------------------------------- BUILD
def build_box(root):
    comp = new_component(root, 'Enclosure_Box')
    rrect(comp, OUT_X0, OUT_Y0, OUT_X1, OUT_Y1, OUT_R, FLOOR_BOT, TOP_Z, NEW)
    comp.bRepBodies.item(0).name = 'Box'
    # cavity, floor top up through the open top
    rrect(comp, IN_X0, IN_Y0, IN_X1, IN_Y1, IN_R, -STANDOFF_H, TOP_Z + 0.1, CUT)
    # rebate for the cover (flush inset), leaves a RIM-wide dark border
    rrect(comp, OUT_X0 + RIM, OUT_Y0 + RIM, OUT_X1 - RIM, OUT_Y1 - RIM, OUT_R - RIM,
          TOP_Z - COVER_T, TOP_Z + 0.1, CUT)
    # UNO Q posts and locating pins
    for (hx, hy) in UNOQ_HOLES:
        cyl(comp, hx, hy, -STANDOFF_H, 0.0, POST_D, JOIN)
        cyl(comp, hx, hy, 0.0, PIN_H, PIN_D, JOIN)
    # screw pilot holes in the corner ledges
    for (sx, sy) in screw_points():
        cyl(comp, sx, sy, TOP_Z - COVER_T - PILOT_DEPTH, TOP_Z - COVER_T, PILOT_D, CUT)
    # wall windows: connectors and switches on the shield level
    z0, z1 = SHIELD_TOP - WIN_Z_BELOW, SHIELD_TOP + WIN_Z_ABOVE
    for (_n, wall, ya, yb) in WINDOWS:
        if wall == 'R':
            xa, xb = IN_X1 - 0.1, OUT_X1 + 0.1
        else:
            xa, xb = OUT_X0 - 0.1, IN_X0 + 0.1
        box(comp, xa, ya - WINDOW_PAD, z0, xb, yb + WINDOW_PAD, z1, CUT)
    # USB-C opening
    box(comp, OUT_X0 - 0.1, USBC_Y - USBC_W / 2.0, USBC_Z0, IN_X0 + 0.1,
        USBC_Y + USBC_W / 2.0, USBC_Z1, CUT)
    return comp


def build_cover(root):
    comp = new_component(root, 'Enclosure_Cover')
    g = RIM + TOL
    rrect(comp, OUT_X0 + g, OUT_Y0 + g, OUT_X1 - g, OUT_Y1 - g, OUT_R - g,
          TOP_Z - COVER_T, TOP_Z, NEW)
    comp.bRepBodies.item(0).name = 'Cover'
    for (lx, ly) in LEDS:
        cyl(comp, lx, ly, TOP_Z - COVER_T - 0.1, TOP_Z + 0.1, LED_HOLE_D, CUT)
    for (sx, sy) in screw_points():
        cyl(comp, sx, sy, TOP_Z - COVER_T - 0.1, TOP_Z + 0.1, CLEAR_D, CUT)
        cyl(comp, sx, sy, TOP_Z - HEAD_DEPTH, TOP_Z + 0.1, HEAD_D, CUT)
    try:
        engrave_text(comp, LOGO_TEXT, LOGO_X, LOGO_Y, LOGO_W, LOGO_H, LOGO_TEXT_H,
                     TOP_Z, LOGO_DEPTH, LOGO_FONT)
    except Exception:
        # keep the cover if the text step fails, but tell the user
        WARNINGS.append('LOGO NOT ENGRAVED:\n' + traceback.format_exc())
    return comp


def run(context):
    ui = None
    try:
        app = adsk.core.Application.get()
        ui = app.userInterface
        design = adsk.fusion.Design.cast(app.activeProduct)
        if design is None:
            ui.messageBox('Open a Design workspace first.')
            return
        root = design.rootComponent
        box_c = build_box(root)
        cov_c = build_cover(root)
        set_body_color(app, design, box_c, BOX_RGB, 'PocketBench_Charcoal')
        set_body_color(app, design, cov_c, COVER_RGB, 'PocketBench_Orange')
        ui.messageBox(
            'Enclosure created (box + flush cover).\n\n'
            'Outer size: %.1f x %.1f x %.1f mm\n'
            'Shield PCB underside Z=%.2f, top Z=%.2f\n'
            'Cover underside Z=%.2f, top Z=%.2f\n\n'
            'Check every parameter marked VERIFY.%s' % (
                OUT_X1 - OUT_X0, OUT_Y1 - OUT_Y0, TOP_Z - FLOOR_BOT,
                SHIELD_BOT, SHIELD_TOP, INNER_CEIL, TOP_Z,
                ('\n\n' + '\n'.join(WARNINGS)) if WARNINGS else '\n\nLogo engraved OK.'))
    except Exception:
        if ui:
            ui.messageBox('Failed:\n{}'.format(traceback.format_exc()))