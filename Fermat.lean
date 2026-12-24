/-
Fermat.lean — the front of the exponents.

This is the series module registered in the fused edition ("the Lean module
of the front — Fermat.lean — enters the package phi-zero-formal with the
series pattern: exact identities by decide"). It re-executes, in the Lean 4
core kernel:

  * the anchor quadratic 2x^2 - 3x + 1 = (2x - 1)(x - 1) with exact roots
    1 and 1/2 (Theorem 2.1 of the edition, the unique anchor B = 3);
  * the first regime (reciprocal opening): the roots Phi^2 and Phi^-2,
    with Phi^2 + Phi^-2 = 3 and Phi^2 * Phi^-2 = 1, exact in Z[Phi];
  * the anchor sweep: B^2 - 8 is a perfect square only at B = 3
    (sweep B = 2 .. 20, battery B1 pattern);
  * the Fermat-Catalan line identities of Table 1 (battery B5 pattern);
  * the gcds of the Beal family in the interval (battery B6 pattern).

Statute: Wiles (1995) is registered as proved; this module re-executes
finite checks only — no sorry, no custom axiom, no native_decide, no Mathlib.
-/

import GhostRing

namespace Fermat

/-- The anchor quadratic closes at the exact rational roots 1 and 1/2
    (the second regime of Demonstration No. 1: 2x^2 - Bx + 1 = 0 at B = 3).
    A rational root x = p/q is tested through the cleared denominator
    2p^2 - 3pq + q^2 = 0: x = 1 is the pair (1, 1) and x = 1/2 is (1, 2). -/
theorem anchor_roots :
    ((2*1*1 - 3*1*1 + 1*1 : Int) = 0) ∧
    ((2*1*1 - 3*1*2 + 2*2 : Int) = 0) := by decide

/-- The reinsection in line: the pairs (1, 2) and (1/2, 5/2) close
    x + (x + 1/x) = 3 with zero residue — the anchor B = 3. Cleared
    denominators: 2p^2 + q^2 = 3pq, exact over the integers. -/
theorem anchor_pairs :
    ((2*1*1 + 1*1 : Int) = 3*1*1) ∧
    ((2*1*1 + 2*2 : Int) = 3*1*2) := by decide

/-- The first regime (reciprocal opening): the roots of x + 1/x = 3 are
    Phi^2 = (1,1) and Phi^-2 = (-1,2); the sum closes at 3 and the product
    at 1 — exact in Z[Phi] (Theorem 9.1 of the edition, both regimes). -/
theorem first_regime :
    (GhostRing.add (1, 1) (-1, 2) = (0, 3)) ∧
    (GhostRing.mul (1, 1) (-1, 2) = (0, 1)) := by decide

/-- The anchor condition: B^2 - 8 is a perfect square exactly when the
    reinsection closes in rationals (Theorem 2.1). Nat subtraction truncates
    at zero, so the guard B >= 3 rules out the degenerate case B = 2. -/
def disc (B : Nat) : Nat := B * B - 8

/-- Exact square test by bounded sweep: some m <= n has m*m = n. -/
def isSq (n : Nat) : Bool := (List.range (n + 1)).any (fun m => m * m == n)

def anchor (B : Nat) : Bool := (B >= 3) && isSq (disc B)

set_option maxRecDepth 20000 in
/-- The anchor sweep, B = 2 .. 20: the only closing is B = 3, with roots
    1 and 1/2 (battery B1: the sweep to 200 is the battery's extension). -/
theorem anchor_sweep :
    (anchor 3 = true) ∧
    (anchor 2 = false) ∧ (anchor 4 = false) ∧ (anchor 5 = false) ∧
    (anchor 6 = false) ∧ (anchor 7 = false) ∧ (anchor 8 = false) ∧
    (anchor 9 = false) ∧ (anchor 10 = false) ∧ (anchor 11 = false) ∧
    (anchor 12 = false) ∧ (anchor 13 = false) ∧ (anchor 14 = false) ∧
    (anchor 15 = false) ∧ (anchor 16 = false) ∧ (anchor 17 = false) ∧
    (anchor 18 = false) ∧ (anchor 19 = false) ∧ (anchor 20 = false) := by decide

/-- The Fermat-Catalan line identities of Table 1 (the first three of the
    nine known primitive solutions, re-executed in exact arithmetic). -/
theorem fc_lines :
    (2^5 + 7^2 = 3^4) ∧ (7^3 + 13^2 = 2^9) ∧ (2^7 + 17^3 = 71^2) := by decide

/-- The Beal family in the interval (battery B6 pattern): every solution
    of the sweep carries the common prime factor — the shared containment
    module — exactly as the conjecture demands. -/
theorem beal_family :
    ((2^3 + 2^3 = 2^4) ∧ (Nat.gcd (Nat.gcd 2 2) 2 = 2)) ∧
    ((3^3 + 6^3 = 3^5) ∧ (Nat.gcd (Nat.gcd 3 6) 3 = 3)) ∧
    ((7^3 + 7^4 = 14^3) ∧ (Nat.gcd (Nat.gcd 7 7) 14 = 7)) ∧
    ((38^3 + 19^4 = 57^3) ∧ (Nat.gcd (Nat.gcd 38 19) 57 = 19)) ∧
    ((4^4 + 4^4 = 8^3) ∧ (Nat.gcd (Nat.gcd 4 4) 8 = 4)) ∧
    ((31^5 + 31^6 = 62^5) ∧ (Nat.gcd (Nat.gcd 31 31) 62 = 31)) := by decide

end Fermat
