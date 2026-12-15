#!/usr/bin/env python3
"""Turn the Lean build and axiom audit logs into kernel/report.json.

usage: kernel_report.py BUILD_STATUS BUILD_LOG AUDIT_STATUS AUDIT_LOG OUT_JSON
A theorem is KERNEL_VERIFIED only when the build and the audit succeeded and its axioms are a
subset of propext, Classical.choice and Quot.sound.
"""
import datetime
import json
import os
import re
import sys

ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
build_status, build_log, audit_status, audit_log, out = sys.argv[1:6]
audit = open(audit_log, encoding="utf-8", errors="replace").read() if os.path.exists(audit_log) else ""
build_ok = build_status == "0"
audit_ok = audit_status == "0"

expected = re.findall(r"(?m)^#print axioms\s+(\S+)", open("Audit.lean", encoding="utf-8").read())
found = {}
for m in re.finditer(r"'([^']+)' depends on axioms: \[([^\]]*)\]", audit):
    found[m.group(1)] = [a.strip() for a in m.group(2).split(",") if a.strip()]
for m in re.finditer(r"'([^']+)' does not depend on any axioms", audit):
    found[m.group(1)] = []

theorems = []
for name in expected:
    axioms = found.get(name)
    if axioms is None:
        status = "NOT_CHECKED"
    elif set(axioms) <= ALLOWED and build_ok and audit_ok:
        status = "KERNEL_VERIFIED"
    else:
        status = "REJECTED"
    theorems.append({"name": name, "axioms": axioms, "status": status,
                     "extra_axioms": sorted(set(axioms or []) - ALLOWED)})

report = {
    "repository": os.environ.get("GITHUB_REPOSITORY", ""),
    "commit": os.environ.get("GITHUB_SHA", ""),
    "run_id": os.environ.get("GITHUB_RUN_ID", ""),
    "checked_at": datetime.datetime.now(datetime.timezone.utc).isoformat(),
    "build": "success" if build_ok else "failure",
    "audit": "success" if audit_ok else "failure",
    "allowed_axioms": sorted(ALLOWED),
    "theorems": theorems,
    "verified": sum(t["status"] == "KERNEL_VERIFIED" for t in theorems),
    "total": len(theorems),
}
json.dump(report, open(out, "w"), indent=1)
print(json.dumps(report, indent=1))
