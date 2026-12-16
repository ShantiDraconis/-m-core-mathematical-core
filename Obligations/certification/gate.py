#!/usr/bin/env python3
"""FINAL_ROOT_MATH gate, computed from the kernel report and the obligation records.

usage: gate.py [REPORT_JSON]   (prints the gate as JSON)

An obligation counts only when every constant it lists under `kernel` is KERNEL_VERIFIED in the
report of this repository's kernel workflow. A line closes when all the obligations it needs
count (OBLIGATIONS.md). FINAL_ROOT_MATH is VERIFIED only when every line closes. No other input
can change it.
"""
import glob
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
LINES = {
    'RH': ['O1m'],
    'Beal': ['O2'],
    'Navier–Stokes': ['L1', 'B3', 'O3'],
    'P vs NP': ['L2', 'B4', 'O4'],
    'Hodge': ['L3', 'B5', 'O5'],
    'BSD': ['L4', 'B6', 'O6', 'O7'],
    'Yang–Mills': ['L5', 'B7', 'O8'],
}

report = {}
if len(sys.argv) > 1 and os.path.exists(sys.argv[1]):
    report = json.load(open(sys.argv[1]))
verified = {t['name'] for t in report.get('theorems', []) if t.get('status') == 'KERNEL_VERIFIED'}

records = {}
for f in glob.glob(os.path.join(HERE, '*.json')):
    if os.path.basename(f) in ('index.json', 'gate.json'):
        continue
    d = json.load(open(f))
    k = d.get('kernel', {})
    consts = k.get('constants') or k.get('reproduction', {}).get('constants') or []
    records[d['id']] = {
        'constants': consts,
        'verified_here': bool(consts) and all(c in verified for c in consts),
        'status': d.get('status'),
    }

lines = {}
for line, needs in LINES.items():
    missing = [o for o in needs if not records.get(o, {}).get('verified_here')]
    lines[line] = {'needs': needs, 'missing': missing, 'closed': not missing}

gate = {
    'report_commit': report.get('commit'),
    'report_checked_at': report.get('checked_at'),
    'kernel_verified_constants': sorted(verified),
    'lines': lines,
    'lines_closed': sum(v['closed'] for v in lines.values()),
    'FINAL_ROOT_MATH': 'VERIFIED' if all(v['closed'] for v in lines.values()) else 'NOT_VERIFIED',
}
print(json.dumps(gate, ensure_ascii=False, indent=1))
