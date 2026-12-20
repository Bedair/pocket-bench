"""
Pocket Bench fit check for Autodesk Fusion (Python API).

Run it in the design that already contains Enclosure_Box and Enclosure_Cover
(created by Pocket_Bench_Enclosure_v2.py). It:
  1. inserts 'Custom_Shield' and 'UNO Q simplified' from your Fusion project,
  2. finds each PCB body (the thin ~68.58 x 53.34 mm body) and moves the boards so
       UNO Q PCB: lower-left corner at (0, 0), underside at Z = 0
       shield PCB: lower-left corner at (0, 0), underside at Z = SHIELD_BOT
  3. grounds both,
  4. runs Fusion's interference analysis against the box and cover,
  5. prints a fit report (clearances, overhangs, anything that touches).

The constants below must match the enclosure script. If the UNO Q model comes in
rotated by 180 degrees (USB-C on the wrong side), set ROTATE_UNOQ_DEG = 180 and re-run
after deleting the two inserted boards. Not executed in Fusion by the author.
"""
import math
import adsk.core
import adsk.fusion
import traceback

# ---- must match Pocket_Bench_Enclosure_v2.py ---------------------------------
BOARD_W, BOARD_H, PCB_T = 68.58, 53.34, 1.6
UNOQ_PCB_T = 1.0
SOCKET_H, HDR_PLASTIC = 8.5, 2.54
TALL_TOP, TOP_CLEAR, COVER_T = 3.0, 1.0, 2.5
STANDOFF_H, FLOOR_T = 6.0, 2.0
CLR, WALL = 0.5, 4.0

# ---- file names in the Fusion project ---------------------------------------
SHIELD_NAME = 'Custom_Shield'
UNOQ_NAME = 'UNO Q simplified'
ROTATE_UNOQ_DEG = 0          # set to 180 if the USB-C ends up on the +X side

SHIELD_BOT = UNOQ_PCB_T + SOCKET_H + HDR_PLASTIC
SHIELD_TOP = SHIELD_BOT + PCB_T
INNER_CEIL = SHIELD_TOP + TALL_TOP + TOP_CLEAR
FLOOR_TOP = -STANDOFF_H
IN_X0, IN_X1 = -CLR, BOARD_W + CLR
IN_Y0, IN_Y1 = -CLR, BOARD_H + CLR


def cm(v):
    return v / 10.0


def mm(v):
    return v * 10.0


def find_file(folder, name):
    for df in folder.dataFiles:
        if df.name == name:
            return df
    for sub in folder.dataFolders:
        r = find_file(sub, name)
        if r:
            return r
    return None


def locate(app, name):
    """Search the project of the open document first, then every project in the hub."""
    projects = []
    try:
        # the open document's own project (works even when no 'active project' is set)
        projects.append(app.activeDocument.dataFile.parentProject)
    except Exception:
        pass
    try:
        for i in range(app.data.dataProjects.count):
            projects.append(app.data.dataProjects.item(i))
    except Exception:
        pass
    seen = set()
    for p in projects:
        try:
            if p.id in seen:
                continue
            seen.add(p.id)
            r = find_file(p.rootFolder, name)
            if r:
                return r
        except Exception:
            continue
    return None


def top_occ(root, df, rotate_deg=0):
    m = adsk.core.Matrix3D.create()
    occ = root.occurrences.addByInsert(df, m, True)
    return occ


def bodies_of(root, top):
    """All BRep body proxies that belong to the inserted occurrence (world coordinates)."""
    prefix = top.fullPathName
    out = []
    for o in root.allOccurrences:
        if o.fullPathName == prefix or o.fullPathName.startswith(prefix + '+'):
            for b in o.bRepBodies:
                out.append(b)
    return out


def pcb_box(root, top):
    """Bounding box (mm) of the board body: thin, close to 68.58 x 53.34."""
    best = None
    for b in bodies_of(root, top):
        bb = b.boundingBox
        sx = mm(bb.maxPoint.x - bb.minPoint.x)
        sy = mm(bb.maxPoint.y - bb.minPoint.y)
        sz = mm(bb.maxPoint.z - bb.minPoint.z)
        if sz < 3.0 and abs(sx - BOARD_W) < 1.0 and abs(sy - BOARD_H) < 1.0:
            area = sx * sy
            if best is None or area > best[0]:
                best = (area, bb)
    return None if best is None else best[1]


def move_to(occ, dx, dy, dz):
    m = occ.transform2
    cur = m.translation
    m.translation = adsk.core.Vector3D.create(cur.x + cm(dx), cur.y + cm(dy), cur.z + cm(dz))
    occ.transform2 = m


def rotate_z(occ, deg, cx, cy):
    m = occ.transform2
    r = adsk.core.Matrix3D.create()
    r.setToRotation(math.radians(deg), adsk.core.Vector3D.create(0, 0, 1),
                    adsk.core.Point3D.create(cx, cy, 0))
    r.transformBy(m)
    occ.transform2 = r


def place(root, top, target_z, rotate_deg, log, label):
    bb = pcb_box(root, top)
    if bb is None:
        log.append('%s: could not find a PCB body (thin ~%.2f x %.2f mm). '
                   'Place it manually.' % (label, BOARD_W, BOARD_H))
        return False
    if rotate_deg:
        rotate_z(top, rotate_deg, (bb.minPoint.x + bb.maxPoint.x) / 2.0,
                 (bb.minPoint.y + bb.maxPoint.y) / 2.0)
        bb = pcb_box(root, top)
    move_to(top, -mm(bb.minPoint.x), -mm(bb.minPoint.y), target_z - mm(bb.minPoint.z))
    bb = pcb_box(root, top)
    log.append('%s PCB: %.2f x %.2f x %.2f mm, lower-left at (%.2f, %.2f), underside Z=%.2f' % (
        label, mm(bb.maxPoint.x - bb.minPoint.x), mm(bb.maxPoint.y - bb.minPoint.y),
        mm(bb.maxPoint.z - bb.minPoint.z), mm(bb.minPoint.x), mm(bb.minPoint.y),
        mm(bb.minPoint.z)))
    top.isGrounded = True
    return True


def find_comp_occ(root, name):
    for o in root.allOccurrences:
        if o.component.name == name:
            return o
    return None


def run(context):
    ui = None
    try:
        app = adsk.core.Application.get()
        ui = app.userInterface
        design = adsk.fusion.Design.cast(app.activeProduct)
        root = design.rootComponent
        log = []

        df_s = locate(app, SHIELD_NAME)
        df_u = locate(app, UNOQ_NAME)
        if df_s is None or df_u is None:
            ui.messageBox('Could not find the files in your Fusion projects:\n%s: %s\n%s: %s' % (
                SHIELD_NAME, 'found' if df_s else 'MISSING',
                UNOQ_NAME, 'found' if df_u else 'MISSING'))
            return

        shield = top_occ(root, df_s)
        unoq = top_occ(root, df_u)
        ok_u = place(root, unoq, 0.0, ROTATE_UNOQ_DEG, log, 'UNO Q')
        ok_s = place(root, shield, SHIELD_BOT, 0, log, 'Shield')
        app.activeViewport.refresh()

        # ---- clearances from bounding boxes ----------------------------------
        if ok_s:
            sb = shield.boundingBox
            log.append('Shield tallest point: Z=%.2f -> %.2f mm below the cover underside '
                       '(want >= 1.0)' % (mm(sb.maxPoint.z), INNER_CEIL - mm(sb.maxPoint.z)))
            log.append('Shield extent X %.2f..%.2f, Y %.2f..%.2f (inner walls X %.2f..%.2f, '
                       'Y %.2f..%.2f; connector tails may pass through the wall windows)' % (
                           mm(sb.minPoint.x), mm(sb.maxPoint.x), mm(sb.minPoint.y),
                           mm(sb.maxPoint.y), IN_X0, IN_X1, IN_Y0, IN_Y1))
        if ok_u:
            ub = unoq.boundingBox
            log.append('UNO Q lowest point: Z=%.2f -> %.2f mm above the box floor top '
                       '(Z=%.2f)' % (mm(ub.minPoint.z), mm(ub.minPoint.z) - FLOOR_TOP, FLOOR_TOP))
            log.append('UNO Q extent X %.2f..%.2f, Y %.2f..%.2f (USB-C overhang on the -X side '
                       'is normal; if it is on the +X side set ROTATE_UNOQ_DEG = 180)' % (
                           mm(ub.minPoint.x), mm(ub.maxPoint.x), mm(ub.minPoint.y),
                           mm(ub.maxPoint.y)))

        # ---- socket top / header seating -------------------------------------
        if ok_u and ok_s:
            tops = []
            for b in bodies_of(root, unoq):
                bb = b.boundingBox
                sx, sy = mm(bb.maxPoint.x - bb.minPoint.x), mm(bb.maxPoint.y - bb.minPoint.y)
                cy = (mm(bb.minPoint.y) + mm(bb.maxPoint.y)) / 2.0
                if sx > 14.0 and sy < 3.5 and (abs(cy - 50.8) < 1.6 or abs(cy - 2.54) < 1.6):
                    tops.append(mm(bb.maxPoint.z))
            pcb_top_u = UNOQ_PCB_T
            if tops:
                st = max(tops)
                log.append('UNO Q socket top: Z=%.2f (SOCKET_H = %.2f above the UNO Q PCB top). '
                           'Header plastic bottom of the shield is at Z=%.2f -> gap %.2f mm '
                           '(want about 0). If not, set SOCKET_H = %.2f in the enclosure script.' % (
                               st, st - pcb_top_u, SHIELD_BOT - HDR_PLASTIC,
                               (SHIELD_BOT - HDR_PLASTIC) - st, st - pcb_top_u))
            else:
                log.append('Socket top not auto-detected: measure it with Inspect > Measure.')
            log.append('Shield lowest point (pin tips): Z=%.2f' % mm(shield.boundingBox.minPoint.z))

        # ---- USB-C receptacle position (for the enclosure opening) --------------
        if ok_u:
            cands = []
            for b in bodies_of(root, unoq):
                bb = b.boundingBox
                sx, sy, sz = (mm(bb.maxPoint.x - bb.minPoint.x), mm(bb.maxPoint.y - bb.minPoint.y),
                              mm(bb.maxPoint.z - bb.minPoint.z))
                if mm(bb.minPoint.x) < 3.0 and 7.5 < sy < 10.5 and 2.5 < sz < 4.5 and sx > 4.0:
                    cands.append((mm(bb.minPoint.x), b.name, (mm(bb.minPoint.y) + mm(bb.maxPoint.y)) / 2.0,
                                  (mm(bb.minPoint.z) + mm(bb.maxPoint.z)) / 2.0, sy, sz))
            if cands:
                for c in cands[:3]:
                    log.append('USB-C candidate "%s": centre Y=%.2f Z=%.2f, size %.2f x %.2f '
                               '-> set USBC_Y / USBC_Z in the enclosure script' % (c[1], c[2], c[3], c[4], c[5]))
            else:
                log.append('USB-C body not auto-detected: use Inspect > Measure on the port '
                           '(centre Y, centre Z) and enter them as USBC_Y / USBC_Z.')

        # ---- interference ----------------------------------------------------
        box_o = find_comp_occ(root, 'Enclosure_Box')
        cov_o = find_comp_occ(root, 'Enclosure_Cover')
        if box_o and cov_o:
            for label, board in (('Shield', shield), ('UNO Q', unoq)):
                col = adsk.core.ObjectCollection.create()
                for o in (board, box_o, cov_o):
                    col.add(o)
                inp = design.createInterferenceInput(col)
                inp.areCoincidentFacesIncluded = False
                res = design.analyzeInterference(inp)
                if res.count == 0:
                    log.append('Interference %s + box + cover: none' % label)
                else:
                    log.append('Interference %s + box + cover: %d overlaps' % (label, res.count))
                    for i in range(min(res.count, 12)):
                        r = res.item(i)
                        log.append('   %s  <->  %s' % (r.entityOne.name, r.entityTwo.name))
        else:
            log.append('Enclosure_Box / Enclosure_Cover not found: skipped interference check.')

        ui.messageBox('\n'.join(log), 'Pocket Bench fit check')
    except Exception:
        if ui:
            ui.messageBox('Failed:\n{}'.format(traceback.format_exc()))