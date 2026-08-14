# Pocket Bench V14 - Autodesk Fusion concept generator
# =====================================================
# FIXATION CHANGE FROM V13: shelf + snap-fit insert, not screws.
#
# V13 was a tub + cap: the base was an open-top tub, the lid was a thin
# flat cap that RESTED ON TOP of the base's outer wall (like a lid resting
# on the rim of a box), held down with four M2 corner screws.
#
# V14 changes how the lid sits and how it's held:
#
#   - The base's outer wall now runs the FULL enclosure height, so it forms
#     a visible rim/border all the way round - what you see in the
#     reference cover image.
#   - The lid is smaller than the base's outer footprint and drops down
#     INSIDE that wall, resting on an internal shelf moulded into the
#     wall partway down. Its top face sits recessed below the top edge by
#     pb_lid_reveal, which is the visible border you see framing it.
#   - Retention is two cantilever snap tabs (front and back long edges),
#     not screws. No screw bosses, no clearance holes, no fasteners in the
#     BOM for this joint.
#
# Everything below the shelf - the UNO Q, the shield, every side-wall
# aperture - is unchanged from V13's base-only-carries-everything approach.
#
# Units: millimetres. Fusion internal units are centimetres, so every
# literal goes through mm().

import adsk.core
import adsk.fusion
import traceback
import os

APP = adsk.core.Application.get()
UI = APP.userInterface if APP else None


# --------------------------------------------------------------- appearance

THEME = "signal"

THEMES = {
    # Dark graphite body with a signal-orange lid. Reads as an instrument,
    # photographs well against a bench, and the orange makes the tool easy
    # to spot in a box of dark hardware.
    "signal": {
        "base":   (36, 40, 46),
        "lid":    (226, 104, 40),
        "boss":   (58, 63, 70),
        "uno":    (10, 92, 78),
        "shield": (18, 74, 108),
        "conn":   (26, 26, 28),
        "socket": (8, 8, 8),
        "silicon": (48, 48, 54),
        "metal":  (176, 180, 186),
    },
    # All-graphite, two tones. Subtle; better if you want the PCB to be the
    # visual subject in renders.
    "stealth": {
        "base":   (28, 31, 36),
        "lid":    (60, 66, 74),
        "boss":   (46, 50, 56),
        "uno":    (10, 92, 78),
        "shield": (18, 74, 108),
        "conn":   (24, 24, 26),
        "socket": (8, 8, 8),
        "silicon": (44, 44, 50),
        "metal":  (170, 174, 180),
    },
    # Light body, dark lid. Looks like lab equipment; good for a hero shot
    # on a white background.
    "lab": {
        "base":   (226, 228, 232),
        "lid":    (44, 48, 55),
        "boss":   (198, 201, 206),
        "uno":    (10, 92, 78),
        "shield": (18, 74, 108),
        "conn":   (30, 30, 32),
        "socket": (10, 10, 10),
        "silicon": (52, 52, 58),
        "metal":  (150, 154, 160),
    },
}

def C(key):
    return THEMES.get(THEME, THEMES["signal"])[key]


# --------------------------------------------------------------- parameters

P = {
    # Shell
    "pb_wall":          2.0,
    "pb_clear_xy":      4.5,
    "pb_corner_r":      5.0,
    "pb_draft":         1.5,

    # Board stack
    "pb_boss_h":        3.0,    # standoff under the UNO Q (its bottom-side
                                # parts are under 2 mm per the datasheet)
    "pb_uno_t":         1.6,
    "pb_stack_gap":     8.5,    # measure your actual stacking header
    "pb_shield_t":      1.6,
    "pb_hdr_h":         8.5,    # right-angle 1x4 body height above shield
    "pb_headroom":      1.5,    # clear air above the tallest component,
                                # before the snap notch / shelf begin

    # Interface headers
    "pb_hdr_w":        10.2,
    "pb_hdr_d":         8.9,
    "pb_hdr_gap":       0.7,

    # Board-mounting standoffs (UNO Q / shield stack). Unrelated to lid
    # fixation - kept from earlier versions.
    "pb_screw_pilot":   1.6,    # M2 self-tapper pilot, for the UNO Q bosses

    # V14: shelf + snap-fit lid, no screws.
    "pb_lid_t":           3.0,    # lid insert thickness
    "pb_lid_reveal":      1.5,    # how far the lid sits below the top edge
                                  # - the visible rim in the reference image
    "pb_ledge_w":         1.4,    # shelf width, sticking in from the wall
    "pb_ledge_t":         1.2,    # shelf thickness
    "pb_lid_fit":         0.25,   # per-side clearance, lid sliding down
                                  # inside the wall above the shelf

    "pb_snap_w":          7.0,    # snap tab width
    "pb_snap_blade_t":    1.2,    # snap tab blade thickness
    "pb_snap_gap":        0.3,    # flex clearance behind the blade
    "pb_snap_notch_h":    1.4,    # snap catch pocket height (Z)
    "pb_snap_notch_d":    0.7,    # how far the catch cuts into the wall
    "pb_snap_engage_gap": 0.3,    # clear air between the catch and the
                                  # underside of the shelf
}

# HEIGHT AUDIT (V14 shelf + snap)
# --------------------------------
# The internal stack (floor, UNO Q, stacking header gap, shield, interface
# connectors) is unchanged from V12/V13:
#
#   floor top          z =  2.00
#   UNO Q PCB          z =  5.00 .. 6.60
#   shield PCB         z = 15.10 .. 16.70
#   interface headers  z = 16.70 .. 25.20
#
# Above that, V14 stacks four real features, each built on top of the
# previous one's maximum Z - additively, so there is no way to end up with
# a negative or overlapping gap the way an independently-guessed height
# could:
#
#   notch_z0    = z_hdr_top + pb_headroom            (clear air)
#   notch_z1    = notch_z0  + pb_snap_notch_h         (snap catch pocket)
#   shelf_bot   = notch_z1  + pb_snap_engage_gap      (more clear air)
#   z_ledge_top = shelf_bot + pb_ledge_t              (shelf - lid rests here)
#   lid_top_z   = z_ledge_top + pb_lid_t              (lid's visible face)
#   H           = lid_top_z + pb_lid_reveal           (outside height)
#
# With the defaults below: 25.20 + 1.5 = 26.70 -> 28.10 -> 28.40 -> 29.60
# -> 32.60 -> 34.10 mm outside height.
#
# MEASURE YOUR ACTUAL STACKING HEADER before trusting pb_stack_gap = 8.5.
# It is still the single largest term feeding into z_hdr_top.

UNO_W, UNO_H = 68.58, 53.34
UNO_HOLES = [(13.97, 2.54), (15.24, 50.80), (66.04, 7.62), (66.04, 35.56)]

# USB-C. Measured off your board photo AND cross-checked against the
# official Gerbers (ABX00162-cad-files) - see the V11/V12 change notes in
# earlier versions of this file for the full derivation.
#
#   edge                        LEFT (-X)
#   centre, from the POWER/ANALOG (-Y) edge      37.85 mm
#   shell protrusion past the board edge          0.88 mm
#   shell width across the edge                   ~9.0 mm (spec 8.94)
USB_EDGE = "left"
USB_Y_CENTER = 37.85
USB_W = 9.0
USB_BODY_H = 3.26
USB_PROTRUDE = 0.88

# The aperture is sized for the PLUG, not the receptacle. With pb_clear_xy
# at 4.5 mm the connector face sits behind the inner wall, so a
# receptacle-sized hole would stop the plug overmold from ever seating.
# A typical USB-C plug overmold is about 12.5 x 6.5 mm.
USB_AP_W = 13.0
USB_AP_H = 7.5

STATUS_BAND = 14.0
LOGO_TEXT = "POCKET BENCH"
LOGO_FONT = "Arial"
INTERFACES = ["I2C", "UART", "CAN FD"]

# Header pin-centre spans, from top.art. (name, y_centre, x_first, x_last)
UNO_HEADERS = [
    ("UNO_JDIGITAL_D8_D13", 50.80, 18.80, 41.66),   # 10 pins
    ("UNO_JDIGITAL_D0_D7",  50.80, 45.72, 63.50),   #  8 pins
    ("UNO_JPOWER",           2.54, 27.94, 45.72),   #  8 pins
    ("UNO_JANALOG",          2.54, 50.80, 63.50),   #  6 pins
]

# Interface connectors sit on the RIGHT short edge - the stacking headers
# occupy both long edges, leaving only a single 26.67 mm gap on the front
# edge, and three connectors need far more than that. Both short edges are
# free of stacking pins; USB-C owns the left one, so signals go out the
# right.
IFACE_EDGE_GAP = 6.0            # clear space between adjacent connectors


# ------------------------------------------------------------------ helpers

def mm(v):
    return v / 10.0


def val(v):
    return adsk.core.ValueInput.createByReal(mm(v))


def new_component(root, name):
    occ = root.occurrences.addNewComponent(adsk.core.Matrix3D.create())
    occ.component.name = name
    return occ.component


def move_body(comp, body, dx=0.0, dy=0.0, dz=0.0):
    if abs(dx) < 1e-9 and abs(dy) < 1e-9 and abs(dz) < 1e-9:
        return
    coll = adsk.core.ObjectCollection.create()
    coll.add(body)
    t = adsk.core.Matrix3D.create()
    t.translation = adsk.core.Vector3D.create(mm(dx), mm(dy), mm(dz))
    mi = comp.features.moveFeatures.createInput2(coll)
    mi.defineAsFreeMove(t)
    comp.features.moveFeatures.add(mi)


def _rect_profile(comp, name, x, y, sx, sy):
    sk = comp.sketches.add(comp.xYConstructionPlane)
    sk.name = name + "_Sketch"
    sk.sketchCurves.sketchLines.addTwoPointRectangle(
        adsk.core.Point3D.create(mm(x), mm(y), 0),
        adsk.core.Point3D.create(mm(x + sx), mm(y + sy), 0))
    return sk.profiles.item(0)


def add_box(comp, name, x, y, z, sx, sy, sz):
    prof = _rect_profile(comp, name, x, y, sx, sy)
    ext = comp.features.extrudeFeatures
    inp = ext.createInput(prof, adsk.fusion.FeatureOperations.NewBodyFeatureOperation)
    inp.setDistanceExtent(False, val(sz))
    body = ext.add(inp).bodies.item(0)
    body.name = name
    move_body(comp, body, dz=z)
    return body


def add_drafted_box(comp, name, x, y, z_start, sx, sy, height, draft_deg, up=True):
    """Tapers inward moving AWAY from z_start - the single-pull draft a
    tray/tub needs when the mould separates at its open top."""
    prof = _rect_profile(comp, name, x, y, sx, sy)
    ext = comp.features.extrudeFeatures
    inp = ext.createInput(prof, adsk.fusion.FeatureOperations.NewBodyFeatureOperation)
    try:
        dist = adsk.fusion.DistanceExtentDefinition.create(val(height))
        direction = (adsk.fusion.ExtentDirections.PositiveExtentDirection if up
                     else adsk.fusion.ExtentDirections.NegativeExtentDirection)
        inp.setOneSideExtent(dist, direction,
                             adsk.core.ValueInput.createByString("-{} deg".format(draft_deg)))
        body = ext.add(inp).bodies.item(0)
    except:
        inp2 = ext.createInput(prof, adsk.fusion.FeatureOperations.NewBodyFeatureOperation)
        inp2.setDistanceExtent(not up, val(height))
        body = ext.add(inp2).bodies.item(0)
    body.name = name
    move_body(comp, body, dz=z_start)
    return body


def add_cylinder(comp, name, cx, cy, z, diameter, height):
    sk = comp.sketches.add(comp.xYConstructionPlane)
    sk.name = name + "_Sketch"
    sk.sketchCurves.sketchCircles.addByCenterRadius(
        adsk.core.Point3D.create(mm(cx), mm(cy), 0), mm(diameter / 2.0))
    ext = comp.features.extrudeFeatures
    inp = ext.createInput(sk.profiles.item(0),
                          adsk.fusion.FeatureOperations.NewBodyFeatureOperation)
    inp.setDistanceExtent(False, val(height))
    body = ext.add(inp).bodies.item(0)
    body.name = name
    move_body(comp, body, dz=z)
    return body


def boolean(comp, target, tool, op):
    tools = adsk.core.ObjectCollection.create()
    tools.add(tool)
    inp = comp.features.combineFeatures.createInput(target, tools)
    inp.operation = op
    inp.isKeepToolBodies = False
    comp.features.combineFeatures.add(inp)


def cut(comp, target, tool):
    boolean(comp, target, tool, adsk.fusion.FeatureOperations.CutFeatureOperation)


def join(comp, target, tool):
    boolean(comp, target, tool, adsk.fusion.FeatureOperations.JoinFeatureOperation)


def cut_box(comp, target, name, x, y, z, sx, sy, sz):
    cut(comp, target, add_box(comp, name + "_Tool", x, y, z, sx, sy, sz))


def fillet_vertical(comp, body, radius, min_dz=3.0):
    """min_dz lets thin parts (the lid plate) still get their corner edges
    caught; tall walls use the 3.0 mm default."""
    try:
        edges = adsk.core.ObjectCollection.create()
        for i in range(body.edges.count):
            e = body.edges.item(i)
            bb = e.boundingBox
            dx = abs(bb.maxPoint.x - bb.minPoint.x)
            dy = abs(bb.maxPoint.y - bb.minPoint.y)
            dz = abs(bb.maxPoint.z - bb.minPoint.z)
            if dz > mm(min_dz) and dx < mm(1.0) and dy < mm(1.0):
                edges.add(e)
        if edges.count:
            fin = comp.features.filletFeatures.createInput()
            fin.edgeSetInputs.addConstantRadiusEdgeSet(edges, val(radius), True)
            comp.features.filletFeatures.add(fin)
    except:
        pass


def set_appearance(body, rgb):
    try:
        design = adsk.fusion.Design.cast(APP.activeProduct)
        name = "PB_%d_%d_%d" % rgb
        appearance = design.appearances.itemByName(name)
        if not appearance:
            base = None
            for lib_name in ("Fusion Appearance Library", "Fusion 360 Appearance Library"):
                lib = APP.materialLibraries.itemByName(lib_name)
                if not lib:
                    continue
                for cand in ("Plastic - Matte (Black)",
                             "Plastic - Glossy (Black)",
                             "Paint - Enamel Glossy (Black)"):
                    base = lib.appearances.itemByName(cand)
                    if base:
                        break
                if base:
                    break
            if base:
                appearance = design.appearances.addByCopy(base, name)
                prop = appearance.appearanceProperties.itemByName("Color")
                cp = adsk.core.ColorProperty.cast(prop) if prop else None
                if cp:
                    cp.value = adsk.core.Color.create(rgb[0], rgb[1], rgb[2], 255)
        if appearance:
            body.appearance = appearance
    except:
        pass


def deboss_text(comp, target, text, plane, x, y, height, depth,
                font=LOGO_FONT, name="Text"):
    try:
        sk = comp.sketches.add(plane)
        sk.name = name + "_Sketch"
        texts = sk.sketchTexts
        inp = texts.createInput2(text, mm(height))
        inp.setAsMultiLine(
            adsk.core.Point3D.create(mm(x), mm(y), 0),
            adsk.core.Point3D.create(mm(x + len(text) * height * 0.72),
                                     mm(y + height * 1.35), 0),
            adsk.core.HorizontalAlignments.LeftHorizontalAlignment,
            adsk.core.VerticalAlignments.BottomVerticalAlignment, 0)
        try:
            inp.fontName = font
        except:
            pass
        txt = texts.add(inp)
        ext = comp.features.extrudeFeatures
        ei = ext.createInput(txt, adsk.fusion.FeatureOperations.CutFeatureOperation)
        ei.setDistanceExtent(False, val(-depth))
        ei.participantBodies = [target]
        ext.add(ei)
        return True
    except:
        return False


# --------------------------------------------------------------------- main

def run(context):
    try:
        APP.documents.add(adsk.core.DocumentTypes.FusionDesignDocumentType)
        design = adsk.fusion.Design.cast(APP.activeProduct)
        design.designType = adsk.fusion.DesignTypes.ParametricDesignType
        root = design.rootComponent

        for key, v in P.items():
            try:
                if not design.userParameters.itemByName(key):
                    design.userParameters.add(
                        key, adsk.core.ValueInput.createByString("{} mm".format(v)),
                        "mm", "Pocket Bench")
            except:
                pass

        wall     = P["pb_wall"]
        clear    = P["pb_clear_xy"]
        corner_r = P["pb_corner_r"]
        draft    = P["pb_draft"]

        # ---- derived Z stack (internal, unchanged from V12/V13)
        z_floor    = wall
        z_uno_bot  = z_floor + P["pb_boss_h"]
        z_uno_top  = z_uno_bot + P["pb_uno_t"]
        z_shld_bot = z_uno_top + P["pb_stack_gap"]
        z_shld_top = z_shld_bot + P["pb_shield_t"]
        z_hdr_top  = z_shld_top + P["pb_hdr_h"]

        # ---- V14: shelf + snap-fit, built additively - see HEIGHT AUDIT.
        headroom   = P["pb_headroom"]
        notch_h    = P["pb_snap_notch_h"]
        engage_gap = P["pb_snap_engage_gap"]
        ledge_t    = P["pb_ledge_t"]
        lid_t      = P["pb_lid_t"]
        reveal     = P["pb_lid_reveal"]

        notch_z0    = z_hdr_top + headroom     # clear air above tallest part
        notch_z1    = notch_z0 + notch_h       # snap catch pocket
        shelf_bot   = notch_z1 + engage_gap    # more clear air
        z_ledge_top = shelf_bot + ledge_t      # shelf top - lid rests here
        lid_top_z   = z_ledge_top + lid_t      # lid's visible top face
        H           = round(lid_top_z + reveal, 2)   # outside height

        usb_open_cz = z_uno_top + USB_BODY_H / 2.0
        usb_ap_z0 = usb_open_cz - USB_AP_H / 2.0
        usb_ap_z1 = usb_open_cz + USB_AP_H / 2.0

        # Tripwire in case pb_headroom or pb_stack_gap is shrunk a lot -
        # the additive derivation above already guarantees the shelf/notch
        # stack itself is self-consistent, but not that the apertures below
        # it stay clear.
        if usb_ap_z1 > notch_z0 - 0.3 or z_hdr_top > notch_z0 - 0.1:
            raise RuntimeError(
                "Side-wall apertures leave no clearance below the snap "
                "notch (notch starts at {:.2f}). Increase pb_headroom."
                .format(notch_z0))

        L = UNO_W + 2 * clear + 2 * wall
        W = UNO_H + 2 * clear + 2 * wall
        uno_x = (L - UNO_W) / 2.0
        uno_y = (W - UNO_H) / 2.0

        inner_r = max(corner_r - wall, 0.5)

        # ================================================== 01 BASE
        # The base's outer wall now runs the FULL height (0..H) - it is the
        # visible rim in the reference image, not just the lower tub.
        base = new_component(root, "01_Base_Enclosure")
        base_body = add_drafted_box(base, "BaseShell", 0, 0, H, L, W, H, draft, up=False)
        cav = add_box(base, "BaseCavity_Tool", wall, wall, z_floor,
                      L - 2 * wall, W - 2 * wall, H)
        fillet_vertical(base, cav, inner_r)
        cut(base, base_body, cav)
        fillet_vertical(base, base_body, corner_r)
        set_appearance(base_body, C("base"))

        # ---- UNO Q / shield mounting bosses - unchanged from earlier
        # versions, unrelated to lid fixation.
        for i, (hx, hy) in enumerate(UNO_HOLES, 1):
            cx, cy = uno_x + hx, uno_y + hy
            boss = add_cylinder(base, "Boss_%d" % i, cx, cy, z_floor, 6.0,
                                P["pb_boss_h"])
            cut(base, boss, add_cylinder(base, "BossPilot_%d" % i, cx, cy,
                                         z_floor - 0.2, P["pb_screw_pilot"],
                                         P["pb_boss_h"] + 0.4))
            join(base, base_body, boss)

        # ---- USB-C aperture in whichever short wall the connector faces.
        if USB_EDGE in ("left", "right"):
            cy = uno_y + USB_Y_CENTER
            if not (corner_r < cy - USB_AP_W / 2.0 and
                    cy + USB_AP_W / 2.0 < W - corner_r):
                raise RuntimeError(
                    "USB aperture runs into a corner radius. Check "
                    "USB_Y_CENTER / USB_AP_W.")
            wz = usb_ap_z1 - usb_ap_z0
            x_open = -0.6 if USB_EDGE == "left" else L - wall - 0.8
            x_bez  = -0.5 if USB_EDGE == "left" else L - wall - 0.4
            cut_box(base, base_body, "USBC_Bezel",
                    x_bez, cy - USB_AP_W / 2.0 - 1.2, usb_ap_z0 - 1.0,
                    wall * 0.45, USB_AP_W + 2.4, wz + 2.0)
            cut_box(base, base_body, "USBC_Opening",
                    x_open, cy - USB_AP_W / 2.0, usb_ap_z0,
                    wall + 1.4, USB_AP_W, wz)

        # ---- Shelf (ledge) ring - the internal shoulder the lid rests on.
        # Built as an outer box minus a smaller inner box, then joined back
        # into the base, adding a ring of material into what was previously
        # open cavity.
        ledge_w = P["pb_ledge_w"]
        shelf_outer = add_box(base, "Shelf_Outer", wall, wall, shelf_bot,
                              L - 2 * wall, W - 2 * wall, ledge_t)
        shelf_inner_cut = add_box(base, "Shelf_InnerCut",
                                  wall + ledge_w, wall + ledge_w, shelf_bot - 0.5,
                                  L - 2 * (wall + ledge_w), W - 2 * (wall + ledge_w),
                                  ledge_t + 1.0)
        fillet_vertical(base, shelf_inner_cut, inner_r)
        cut(base, shelf_outer, shelf_inner_cut)
        join(base, base_body, shelf_outer)

        # ---- Snap catch notches - shallow pockets cut into the plain wall
        # just below the shelf, on the two long edges (front y=0, back
        # y=W). The lid's cantilever tabs hook into these. Positioned at
        # the footprint's X midpoint, clear of every aperture: USB is on
        # the left short wall, interface connectors on the right - the
        # long edges are unobstructed.
        snap_w, notch_d = P["pb_snap_w"], P["pb_snap_notch_d"]
        snap_x0 = L / 2.0 - snap_w / 2.0
        if notch_d >= wall - 0.3:
            raise RuntimeError(
                "pb_snap_notch_d ({:.2f}) is too deep for pb_wall ({:.2f}) "
                "- it would breach the outer wall.".format(notch_d, wall))
        cut_box(base, base_body, "SnapNotch_Front",
                snap_x0, wall - notch_d, notch_z0, snap_w, notch_d, notch_h)
        cut_box(base, base_body, "SnapNotch_Back",
                snap_x0, W - wall, notch_z0, snap_w, notch_d, notch_h)

        # ================================================== 02 LID
        # A flat insert that drops down INSIDE the base wall and rests on
        # the shelf above - no lip ring needed, the shelf itself is the
        # resting surface. Two cantilever snap tabs, built below, replace
        # the four corner screws used in V13.
        lid = new_component(root, "02_Lid")
        lid_fit = P["pb_lid_fit"]
        lid_x0 = wall + lid_fit
        lid_y0 = wall + lid_fit
        lid_w  = L - 2 * lid_x0
        lid_span_y = W - 2 * lid_y0
        if lid_w <= P["pb_ledge_w"] * 2 or lid_span_y <= P["pb_ledge_w"] * 2:
            raise RuntimeError(
                "Lid footprint too small to rest on the shelf - check "
                "pb_lid_fit and pb_ledge_w.")
        lid_body = add_box(lid, "LidPlate", lid_x0, lid_y0, z_ledge_top,
                           lid_w, lid_span_y, lid_t)
        fillet_vertical(lid, lid_body, inner_r, min_dz=1.0)
        set_appearance(lid_body, C("lid"))

        # ---- Snap tabs: two cantilever blades hanging from the lid's
        # underside, each with a small outward nub that engages the notch
        # cut into the base wall above. Modelled in their assembled
        # (already-snapped) position, the same way earlier retention
        # features in this project were - Fusion does not need to simulate
        # the flex to show a correct static assembly.
        blade_t = P["pb_snap_blade_t"]
        snap_gap = P["pb_snap_gap"]

        def add_snap_tab(name, is_front):
            if is_front:
                blade_y0 = wall + snap_gap
                blade_y1 = blade_y0 + blade_t
                nub_y0, nub_y1 = wall - notch_d, blade_y0
            else:
                blade_y1 = W - wall - snap_gap
                blade_y0 = blade_y1 - blade_t
                nub_y0, nub_y1 = blade_y1, W - wall + notch_d
            blade = add_box(lid, name + "_Blade", snap_x0, blade_y0, notch_z0,
                            snap_w, blade_y1 - blade_y0, z_ledge_top - notch_z0)
            nub = add_box(lid, name + "_Nub", snap_x0, min(nub_y0, nub_y1),
                         notch_z0, snap_w, abs(nub_y1 - nub_y0), notch_h)
            join(lid, blade, nub)
            join(lid, lid_body, blade)

        add_snap_tab("SnapTab_Front", True)
        add_snap_tab("SnapTab_Back", False)

        hdr_w, hdr_d, hdr_gap = P["pb_hdr_w"], P["pb_hdr_d"], P["pb_hdr_gap"]
        n_if = len(INTERFACES)
        block = n_if * hdr_w + (n_if - 1) * IFACE_EDGE_GAP
        hdr_y = [(W - block) / 2.0 + i * (hdr_w + IFACE_EDGE_GAP)
                 for i in range(n_if)]
        for y in hdr_y:
            if not (corner_r < y - hdr_gap and y + hdr_w + hdr_gap < W - corner_r):
                raise RuntimeError("Interface aperture runs into a corner radius.")
            if not (uno_y - 0.01 <= y and y + hdr_w <= uno_y + UNO_H + 0.01):
                raise RuntimeError("Interface connector overhangs the shield.")

        ap_z0 = z_shld_top + 0.5
        ap_z1 = z_hdr_top - 0.5
        # Cut into the BASE - the right short wall carrying these
        # connectors is entirely within the base's tub.
        for name, y in zip(INTERFACES, hdr_y):
            tag = name.replace(" ", "")
            cut_box(base, base_body, tag + "_Bezel",
                    L - wall * 0.45, y - hdr_gap - 1.2, ap_z0 - 1.0,
                    wall * 0.45 + 0.5, hdr_w + 2 * hdr_gap + 2.4,
                    (ap_z1 - ap_z0) + 2.0)
            cut_box(base, base_body, tag + "_Opening",
                    L - wall - 0.8, y - hdr_gap, ap_z0,
                    wall + 1.4, hdr_w + 2 * hdr_gap, ap_z1 - ap_z0)

        status_n, status_d, status_pitch = 4, 3.2, 8.0
        status_y = W - wall - STATUS_BAND / 2.0
        status_x0 = (L - (status_n - 1) * status_pitch) / 2.0
        for i in range(status_n):
            # Cut spans from just below the lid's underside to just above
            # its top, so it punches all the way through regardless of
            # pb_lid_t. It opens into the recess above the lid (open air up
            # to H), so the LEDs stay visible from outside even though the
            # lid itself sits below the top edge.
            cut(lid, lid_body,
                add_cylinder(lid, "StatusPipe_%d" % (i + 1),
                             status_x0 + i * status_pitch, status_y,
                             z_ledge_top - 0.5, status_d, lid_t + 1.0))

        try:
            pin = lid.constructionPlanes.createInput()
            pin.setByOffset(lid.xYConstructionPlane, val(lid_top_z))
            top_plane = lid.constructionPlanes.add(pin)
            top_plane.name = "LidTopPlane"
        except:
            top_plane = None

        if top_plane:
            logo_h = 5.0
            logo_w = len(LOGO_TEXT) * logo_h * 0.72
            usable_top = W - wall - STATUS_BAND
            deboss_text(lid, lid_body, LOGO_TEXT, top_plane,
                        (L - logo_w) / 2.0,
                        wall + (usable_top - wall - logo_h * 1.35) / 2.0,
                        logo_h, 0.4, name="Logo")

        try:
            # Labels go on the BASE - the right wall carrying the
            # connectors is entirely within the base's tub, not the lid.
            fin = base.constructionPlanes.createInput()
            fin.setByOffset(base.yZConstructionPlane, val(L))
            right_plane = base.constructionPlanes.add(fin)
            right_plane.name = "BaseRightPlane"
            for name, y in zip(INTERFACES, hdr_y):
                deboss_text(base, base_body, name, right_plane, y, ap_z1 + 1.0,
                            2.6, 0.3, name="Lbl_" + name.replace(" ", ""))
        except:
            pass

        # ================================================== 03 UNO Q
        uno = new_component(root, "03_Arduino_UNO_Q_PLACEHOLDER")
        pcb = add_box(uno, "UNO_Q_PCB", uno_x, uno_y, z_uno_bot,
                      UNO_W, UNO_H, P["pb_uno_t"])
        set_appearance(pcb, C("uno"))
        for i, (hx, hy) in enumerate(UNO_HOLES, 1):
            cut(uno, pcb, add_cylinder(uno, "UNO_Hole_%d" % i,
                                       uno_x + hx, uno_y + hy, z_uno_bot - 0.5,
                                       3.2, P["pb_uno_t"] + 1.0))

        for nm, y_c, x0, x1 in UNO_HEADERS:
            seg = add_box(uno, nm,
                          uno_x + x0 - 1.27, uno_y + y_c - 1.27, z_uno_top,
                          (x1 - x0) + 2.54, 2.54, P["pb_stack_gap"])
            set_appearance(seg, C("conn"))

        if USB_EDGE in ("left", "right"):
            depth = 7.5
            ux = (uno_x - USB_PROTRUDE if USB_EDGE == "left"
                  else uno_x + UNO_W + USB_PROTRUDE - depth)
            usb = add_box(uno, "UNO_Q_USB_C", ux,
                          uno_y + USB_Y_CENTER - USB_W / 2.0, z_uno_top,
                          depth, USB_W, USB_BODY_H)
            set_appearance(usb, C("metal"))

        # JSPI (1.21 mm drills, 2x3 @ 2.54) sits at board x 63.67..66.21,
        # y 25.41..30.49 - under the right-hand interface connectors. No
        # clash (different Z) but keep the shield's underside clear there.
        jspi = add_box(uno, "JSPI_2x3_FROM_DRILL", uno_x + 62.40,
                       uno_y + 24.14, z_uno_top, 5.08, 7.62, 2.5)
        set_appearance(jspi, C("conn"))

        # ================================================== 04 SHIELD
        shield = new_component(root, "04_Pocket_Bench_Shield")
        spcb = add_box(shield, "Shield_PCB", uno_x, uno_y, z_shld_bot,
                       UNO_W, UNO_H, P["pb_shield_t"])
        set_appearance(spcb, C("shield"))
        for i, (hx, hy) in enumerate(UNO_HOLES, 1):
            cut(shield, spcb, add_cylinder(shield, "Shield_Hole_%d" % i,
                                           uno_x + hx, uno_y + hy,
                                           z_shld_bot - 0.5, 3.2,
                                           P["pb_shield_t"] + 1.0))

        for name, y in zip(INTERFACES, hdr_y):
            tag = name.replace(" ", "")
            b = add_box(shield, tag + "_Header",
                        uno_x + UNO_W - hdr_d, y, z_shld_top,
                        hdr_d, hdr_w, P["pb_hdr_h"])
            set_appearance(b, C("conn"))
            for k in range(4):
                sk_ = add_cylinder(shield, "%s_Socket_%d" % (tag, k + 1),
                                   uno_x + UNO_W - 0.6, y + 1.29 + k * 2.54,
                                   z_shld_top + P["pb_hdr_h"] / 2.0 - 0.5, 1.0, 1.0)
                set_appearance(sk_, C("socket"))

        for nm, px, py, sx, sy, sz in [
            ("CANFD_Transceiver", 46.0, 22.0, 10.0, 7.0, 2.0),
            ("I2C_Translator_PCA9306", 14.0, 22.0, 8.0, 6.0, 2.0),
            ("UART_Translator", 29.0, 22.0, 9.0, 6.0, 2.0),
            ("VTARGET_Regulator", 14.0, 33.0, 12.0, 9.0, 3.5),
            ("Protection_Array", 30.0, 33.0, 26.0, 6.0, 2.0),
            ("Termination_Switch", 48.0, 33.0, 9.0, 5.0, 3.0),
        ]:
            b = add_box(shield, nm, uno_x + px, uno_y + py, z_shld_top,
                        sx, sy, sz)
            set_appearance(b, C("silicon"))

        APP.activeViewport.fit()

        desktop = os.path.join(os.path.expanduser("~"), "Desktop")
        if not os.path.isdir(desktop):
            desktop = os.path.expanduser("~")
        path = os.path.join(desktop, "Pocket_Bench_Concept_V14.f3d")
        try:
            em = design.exportManager
            em.execute(em.createFusionArchiveExportOptions(path))
            msg = "Exported to:\n" + path
        except:
            msg = "Export manually: File > Export > Fusion 360 Archive (*.f3d)"

        if UI:
            UI.messageBox(
                "Pocket Bench V14 built.  Theme: {}\n\n"
                "Fixation: SNAP-FIT insert (V13 was 4 corner screws)\n"
                "Envelope       {:.1f} x {:.1f} x {:.1f} mm   (V13 was 81.6 x 66.3 x 32.7)\n"
                "Shelf top      z = {:.2f}  (lid rests here)\n"
                "Lid            {:.2f} mm thick, top face at z = {:.2f}\n"
                "Visible reveal {:.2f} mm  (lid recessed below the top edge)\n"
                "Snap notch     z = {:.2f} .. {:.2f}, on the front/back walls\n"
                "UNO Q PCB      z = {:.2f} .. {:.2f}\n"
                "Shield PCB     z = {:.2f} .. {:.2f}\n"
                "Headers        z = {:.2f} .. {:.2f}\n"
                "USB aperture   z = {:.2f} .. {:.2f}   edge: {}\n\n"
                "Interface connectors: RIGHT edge, cut into the BASE.\n"
                "USB-C: LEFT edge, cut into the BASE.\n\n"
                "Still to confirm: pb_stack_gap ({} mm) - measure your\n"
                "stacking header. The snap tabs are illustrative geometry -\n"
                "shown in their assembled/engaged position, not a flex\n"
                "simulation. Verify the catch actually releases with the\n"
                "material you print or mould before relying on it.\n\n{}"
                .format(THEME, L, W, H, z_ledge_top, lid_t, lid_top_z, reveal,
                        notch_z0, notch_z1,
                        z_uno_bot, z_uno_top, z_shld_bot, z_shld_top,
                        ap_z0, ap_z1, usb_ap_z0, usb_ap_z1, USB_EDGE,
                        P["pb_stack_gap"], msg))

    except:
        if UI:
            UI.messageBox("Failed:\n{}".format(traceback.format_exc()))


def stop(context):
    pass
