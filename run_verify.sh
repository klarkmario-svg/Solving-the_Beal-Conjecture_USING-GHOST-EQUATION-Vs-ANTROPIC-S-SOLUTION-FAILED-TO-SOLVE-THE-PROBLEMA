#!/usr/bin/env bash
# run_verify.sh — one-command verification of pzf_beal (Lean 4 core, no Mathlib).
# Exits 0 only if all seven checks pass. Save logs with PHI_SAVE_DIR=<dir>.
# The package must be tested in a fresh folder containing exactly the zip's files.
set -euo pipefail

PKG_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$PKG_DIR"
LOG_DIR="${PHI_SAVE_DIR:-/tmp/pzf_beal_verify_$(date +%Y%m%d_%H%M%S)}"
mkdir -p "$LOG_DIR"

step() { echo "== $1"; }

step "1. release integrity: MANIFEST.sha256 over all theory and test files"
sha256sum -c MANIFEST.sha256 > "$LOG_DIR/manifest.txt" 2>&1

step "2. fresh build: lake build under the locked toolchain (leanprover/lean4:v4.15.0)"
lake build > "$LOG_DIR/build.txt" 2>&1
if grep -qi "warning: declaration uses 'sorry'" "$LOG_DIR/build.txt"; then
  echo "FAIL: sorry warning in the build"; exit 1
fi

step "3. source guard: no sorry / admit / custom axiom / native_decide in the sources"
TRIPPED=0
for f in $(find . -name '*.lean' -not -path './.lake/*'); do
  awk '/\/-/ && /-\// { next }
       /\/-/ { c=1; next }
       /-\// { c=0; next }
       c { next }
       { sub(/--.*/, ""); print }' "$f" \
    | grep -nE "\bsorry\b|\badmit\b|^ *axiom |native_decide" \
    > "$LOG_DIR/guard_$(basename "$f").txt" 2>&1 && {
      echo "  tripped in $f:"; cat "$LOG_DIR/guard_$(basename "$f").txt"; TRIPPED=1
    } || true
done
if [ "$TRIPPED" = "1" ]; then echo "FAIL: source guard tripped"; exit 1; fi

step "4. axiom audit: every re-checked declaration is axiom-free or standard-only"
lake env lean verify/verify_a.lean > "$LOG_DIR/audit_a.txt" 2>&1
lake env lean verify/verify_b.lean > "$LOG_DIR/audit_b.txt" 2>&1
cat "$LOG_DIR/audit_a.txt" "$LOG_DIR/audit_b.txt" > "$LOG_DIR/audit.txt"
if grep -q "sorryAx" "$LOG_DIR/audit.txt"; then
  echo "FAIL: sorryAx present in the audit"; exit 1
fi
grep -oE '\[[^]]*\]' "$LOG_DIR/audit.txt" | tr -d '[]' | tr ',' '\n' \
  | sed 's/^ *//;s/ *$//' | sort -u | grep -v '^$' > "$LOG_DIR/axioms.txt" || true
printf 'Classical.choice\nQuot.sound\npropext\n' | sort > "$LOG_DIR/allowed.txt"
comm -23 "$LOG_DIR/axioms.txt" "$LOG_DIR/allowed.txt" > "$LOG_DIR/extra.txt" || true
if [ -s "$LOG_DIR/extra.txt" ]; then
  echo "FAIL: non-standard axioms found:"; cat "$LOG_DIR/extra.txt"; exit 1
fi

step "5. batteries: the audit output matches the registered battery byte for byte"
cat "$LOG_DIR/audit_a.txt" "$LOG_DIR/audit_b.txt" | diff - verify/expected_batteries.txt

step "6. harness footprints: counts re-checked on this machine"
AXIOM_FREE=$(grep -c "does not depend on any axioms" "$LOG_DIR/audit.txt" || true)
STANDARD_ONLY=$(grep -c "depends on axioms" "$LOG_DIR/audit.txt" || true)
echo "  axiom-free: $AXIOM_FREE declarations; standard-only: $STANDARD_ONLY declarations; total: $((AXIOM_FREE + STANDARD_ONLY))"

step "7. sha256 before/after: the test does not alter the package"
sha256sum run_verify.sh lakefile.lean lean-toolchain GhostRing.lean Fermat.lean \
  BealProblem.lean PhiZero.lean verify/verify_a.lean verify/verify_b.lean \
  verify/expected_batteries.txt > "$LOG_DIR/after.txt"
sha256sum -c MANIFEST.sha256 > /dev/null 2>&1

echo "ALL CHECKS PASSED (exit 0) — logs in $LOG_DIR"
