#!/usr/bin/env python3
"""Verify Pocket_Bench_Sch.sch against expected facts.

EAGLE schematic XML, parsed with the standard library only. Run this
after every schematic edit instead of manually re-checking net
membership and capacitor values by reading screenshots:

    python verify_schematic.py

Exits non-zero if anything doesn't match, so this can be wired into a
pre-commit hook or CI later.
"""

import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

SCHEMATIC_PATH = Path(__file__).parent / "Pocket_Bench_Sch.sch"

# ---------------------------------------------------------------------------
# Expected facts -- edit these as the design evolves (e.g. once PCB layout
# is done and more nets or values legitimately change).
# ---------------------------------------------------------------------------

# All parts named C<digits> are expected to be this value. C1-C8 (8
# decoupling caps total) all target 0.1uF -- no bulk-cap exceptions.
# Add entries here if a future revision needs per-ref overrides again.
DEFAULT_CAP_VALUE = "0.1uF"
CAP_VALUE_OVERRIDES = {}

# Exact expected membership of each net, as "PART.PIN" strings.
EXPECTED_NETS = {
    "VTARGET": [
        "C4.1", "C6.1", "CR1.5", "CR2.5", "CR3.5", "J1.1", "J2.1",
        "R13.2", "R15.2", "R17.2", "R2.2", "U2.VREF2", "U3.VCCB",
        "U4.VOUT", "U4.VOUT_2",
    ],
    "CAN_TERM_EN": ["JP4.1", "U6.IN1"],
    "VTARGET_EN": ["R10.1", "S2.NO", "U4.EN"],
    "I2C_SDA_TGT": ["CR1.1", "CR1.6", "J1.2", "U2.SDA2"],
    "I2C_SCL_TGT": ["CR1.3", "CR1.4", "J1.3", "U2.SCL2"],
    "UART_TX_TGT": ["CR2.1", "CR2.6", "J2.2", "U3.B1"],
    "UART_RX_TGT": ["CR2.3", "CR2.4", "J2.3", "U3.A2"],
    "CAN_H": ["CR3.1", "CR3.6", "J3.2", "U1.CANH", "U6.NO1"],
    "CAN_L": ["CR3.3", "CR3.4", "J3.3", "R1.2", "U1.CANL"],
    "VTARGET_SEL0": ["JP2.2", "U5.S0"],
    "VTARGET_SEL1": ["JP2.6", "U5.S1"],
    "VTARGET_FB": ["U4.FB", "U5.A"],
}

# Safety-critical: VTARGET_EN must route through S2's NO (Normally Open)
# contact, never NC -- see CLAUDE.md "Shield schematic -- as-built". This
# is checked and reported separately from the ordinary net-membership
# diff, regardless of overall pass/fail.
SAFETY_NET = "VTARGET_EN"
SAFETY_REQUIRED_PIN = "S2.NO"
SAFETY_FORBIDDEN_PIN = "S2.NC"

# Known failure mode: a power symbol renamed/mislabeled as VTARGET shows
# up as a separate "VCC" net instead. See CLAUDE.md's net-naming note.
FORBIDDEN_NET_NAMES = {"VCC"}

CAP_NAME_RE = re.compile(r"^C\d+$")


def load_parts(root):
    """part name -> value attribute (None if the part has no value)."""
    parts = {}
    for part in root.iter("part"):
        parts[part.get("name")] = part.get("value")
    return parts


def load_nets(root):
    """net name -> sorted list of 'PART.PIN' strings."""
    nets = {}
    for net in root.iter("net"):
        name = net.get("name")
        members = set()
        for pinref in net.iter("pinref"):
            members.add(f"{pinref.get('part')}.{pinref.get('pin')}")
        nets[name] = sorted(members)
    return nets


def check_capacitors(parts):
    """Returns list of (ref, expected, actual) mismatches."""
    mismatches = []
    for name, value in parts.items():
        if not CAP_NAME_RE.match(name):
            continue
        expected = CAP_VALUE_OVERRIDES.get(name, DEFAULT_CAP_VALUE)
        if value != expected:
            mismatches.append((name, expected, value))
    return sorted(mismatches)


def check_net(name, actual_nets):
    """Returns (ok, missing, extra) for one expected net."""
    expected = set(EXPECTED_NETS[name])
    actual = set(actual_nets.get(name, []))
    missing = sorted(expected - actual)
    extra = sorted(actual - expected)
    return (not missing and not extra), missing, extra


def check_forbidden_net_names(actual_nets):
    return sorted(FORBIDDEN_NET_NAMES & actual_nets.keys())


def check_safety(actual_nets):
    """Returns (status, detail) for the S2 NO/NC safety check."""
    members = set(actual_nets.get(SAFETY_NET, []))
    has_no = SAFETY_REQUIRED_PIN in members
    has_nc = SAFETY_FORBIDDEN_PIN in members

    if has_nc:
        return "CRITICAL", (
            f"{SAFETY_FORBIDDEN_PIN} is on net {SAFETY_NET} -- this is a "
            "BUILD-BLOCKING SAFETY REGRESSION. VTARGET would default to "
            "ENABLED instead of disabled. Do not proceed until this is "
            "rewired to the NO contact."
        )
    if not has_no:
        return "CRITICAL", (
            f"{SAFETY_REQUIRED_PIN} is NOT present on net {SAFETY_NET} -- "
            "the write-enable switch isn't wired where expected at all. "
            "Treat as a safety regression until confirmed."
        )
    return "OK", f"{SAFETY_REQUIRED_PIN} confirmed on net {SAFETY_NET}."


def main():
    if not SCHEMATIC_PATH.exists():
        print(f"FAIL: schematic file not found: {SCHEMATIC_PATH}")
        return 1

    tree = ET.parse(SCHEMATIC_PATH)
    root = tree.getroot()

    parts = load_parts(root)
    actual_nets = load_nets(root)

    overall_ok = True

    # --- Capacitor values -----------------------------------------------
    print("=== Capacitor values ===")
    cap_mismatches = check_capacitors(parts)
    if cap_mismatches:
        overall_ok = False
        for ref, expected, actual in cap_mismatches:
            print(f"  FAIL {ref}: expected {expected!r}, found {actual!r}")
    else:
        print("  PASS: all capacitors match expected values.")

    # --- Net memberships --------------------------------------------------
    print("\n=== Net memberships ===")
    nets_checked = 0
    nets_matching = 0
    for name in sorted(EXPECTED_NETS):
        nets_checked += 1
        ok, missing, extra = check_net(name, actual_nets)
        if ok:
            nets_matching += 1
            print(f"  PASS {name}")
        else:
            overall_ok = False
            print(f"  FAIL {name}")
            if name not in actual_nets:
                print(f"    net {name!r} does not exist in the schematic at all")
            if missing:
                print(f"    missing: {', '.join(missing)}")
            if extra:
                print(f"    unexpected extra: {', '.join(extra)}")
    nets_mismatched = nets_checked - nets_matching

    # --- Forbidden net names ----------------------------------------------
    print("\n=== Forbidden net names ===")
    forbidden_found = check_forbidden_net_names(actual_nets)
    if forbidden_found:
        overall_ok = False
        for bad_name in forbidden_found:
            print(f"  FAIL: net named {bad_name!r} exists.")
            if "VTARGET" not in actual_nets or not actual_nets["VTARGET"]:
                print(
                    "    KNOWN FAILURE MODE: this looks like the "
                    "mislabeled-power-symbol bug -- a VCC power symbol "
                    "masquerading as VTARGET, alongside a missing/empty "
                    "VTARGET net. Check for a power symbol where a plain "
                    "net label belongs."
                )
    else:
        print(f"  PASS: none of {sorted(FORBIDDEN_NET_NAMES)} found.")

    # --- Safety-critical check (always printed, regardless of pass/fail) --
    safety_status, safety_detail = check_safety(actual_nets)
    if safety_status == "CRITICAL":
        overall_ok = False

    # --- Summary ------------------------------------------------------
    print("\n=== Summary ===")
    print(f"  Nets checked:    {nets_checked}")
    print(f"  Nets matching:   {nets_matching}")
    print(f"  Nets mismatched: {nets_mismatched}")
    print(f"  Capacitor mismatches: {len(cap_mismatches)}")
    print(f"  Forbidden net names found: {len(forbidden_found)}")
    print(f"  SAFETY CHECK (S2 NO/NC): {safety_status} -- {safety_detail}")
    print()
    print("RESULT: " + ("PASS" if overall_ok else "FAIL"))

    return 0 if overall_ok else 1


if __name__ == "__main__":
    sys.exit(main())
