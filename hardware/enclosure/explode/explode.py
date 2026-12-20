"""
Pocket Bench exploded view toggle for Autodesk Fusion (Python API).

Run once  -> lifts UNO Q, shield and cover straight up above the box (exploded view).
Run again -> puts everything back (assembled view).

The box stays where it is. Offsets are in mm and are applied along +Z. Edit them below.
It also sets an isometric camera and fits the view. Not executed in Fusion by the author:
if positions snap back after a recompute, or you get an error, send me the message.
"""
import adsk.core
import adsk.fusion
import traceback

# name prefix of each top-level occurrence -> lift in mm
LIFTS = [
    ('Enclosure_Box', 0.0),          # stays
    ('UNO Q simplified', 30.0),
    ('Custom_Shield', 55.0),
    ('Enclosure_Cover', 85.0),
]
ATTR_GROUP, ATTR_NAME = 'PocketBench', 'exploded'
SET_CAMERA = True


def cm(v):
    return v / 10.0


def find_occ(root, prefix):
    for o in root.occurrences:
        if o.name.startswith(prefix) or o.component.name.startswith(prefix):
            return o
    return None


def shift(occ, dz_mm):
    grounded = occ.isGrounded
    if grounded:
        occ.isGrounded = False
    m = occ.transform2
    t = m.translation
    m.translation = adsk.core.Vector3D.create(t.x, t.y, t.z + cm(dz_mm))
    occ.transform2 = m
    if grounded:
        occ.isGrounded = True


def run(context):
    ui = None
    try:
        app = adsk.core.Application.get()
        ui = app.userInterface
        design = adsk.fusion.Design.cast(app.activeProduct)
        root = design.rootComponent

        found = []
        missing = []
        for prefix, lift in LIFTS:
            o = find_occ(root, prefix)
            if o is None:
                missing.append(prefix)
            else:
                found.append((o, lift))
        if missing:
            ui.messageBox('Could not find: ' + ', '.join(missing))
            return

        attr = design.attributes.itemByName(ATTR_GROUP, ATTR_NAME)
        exploding = attr is None
        sign = 1.0 if exploding else -1.0
        for o, lift in found:
            if lift:
                shift(o, sign * lift)
        if exploding:
            design.attributes.add(ATTR_GROUP, ATTR_NAME, '1')
        else:
            attr.deleteMe()

        if SET_CAMERA:
            vp = app.activeViewport
            cam = vp.camera
            cam.viewOrientation = adsk.core.ViewOrientations.IsoTopRightViewOrientation
            cam.isSmoothTransition = False
            vp.camera = cam
            vp.fit()
        app.activeViewport.refresh()
        ui.messageBox('Exploded view ON. Run the script again to restore.' if exploding
                      else 'Assembled view restored.')
    except Exception:
        if ui:
            ui.messageBox('Failed:\n{}'.format(traceback.format_exc()))