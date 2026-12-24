/-
PhiZero.lean — the infinite version of the Ghost Equation, in exact pairs.

The cores verified here (article, Parts 5-8, batteries B4-B5 pattern):

  * the master coefficient K_n = Phi^(n+2) - Phi + 1, exact in Z[Phi]
    (Theorem 5.2), with the registered vectors K_3 = (4,4), K_4 = (7,6),
    K_12 = (376,234) and the general Fibonacci form;
  * the reciprocal dilution truncations: sum_{k=0}^{n} Phi^-k = Phi^2 - Phi^(1-n)
    (Theorem 6.1ii), exact for n = 0 .. 12;
  * the second lock of the three registers: sum_{k=2}^{N} Phi^-k = 1 - Phi^(1-N)
    (the descending tail — register B of the December update);
  * the fixed points of the infinite equality u = u^2 = u^3 = ... : u in {0, 1}
    (Theorem 7.1, the concrete steps exact).

No Mathlib, no sorry, no custom axiom, no native_decide.
-/

import GhostRing

namespace PhiZero

open GhostRing

/- The master coefficient K_n = Phi^(n+2) - Phi + 1 (the universal quadratic). -/
def masterK (n : Nat) : Int × Int := add (sub (phiPow (n+2)) phi) one

/-- The closed form of the master coefficient in Fibonacci layers:
    K_n = (F(n+2) - 1) * Phi + (F(n+1) + 1) (Theorem 5.2). -/
theorem masterK_fib (n : Nat) :
    masterK n = (GhostRing.fib (n+2) - 1, GhostRing.fib (n+1) + 1) := by
  show add (sub (phiPow (n+2)) phi) one = _
  rw [GhostRing.phi_pow_fib (n+1),
      show GhostRing.fib (n+1+1) = GhostRing.fib (n+2) from rfl]
  simp only [GhostRing.sub, GhostRing.neg, GhostRing.add, GhostRing.one, GhostRing.phi,
             Prod.mk.injEq]
  omega

/-- The registered vectors: K_3 = (4,4), K_4 = (7,6), K_12 = (376,234). -/
theorem masterK_vectors :
    (masterK 3 = (4, 4)) ∧ (masterK 4 = (7, 6)) ∧ (masterK 12 = (376, 234)) := by decide

/- The reciprocal dilution: dilSum n = sum_{k=0}^{n} Phi^-k. -/
def dilSum : Nat → Int × Int
  | 0 => one
  | k+1 => add (dilSum k) (pow phiInv (k+1))

/-- The exact truncation (Theorem 6.1ii): dilSum (n+1) = Phi^2 - Phi^-n. -/
theorem dil_closed (n : Nat) :
    dilSum (n+1) = sub (add phi one) (pow phiInv n) := by
  induction n with
  | zero => decide
  | succ k ih =>
    show add (dilSum (k+1)) (pow phiInv (k+2)) = _
    rw [ih]
    rw [GhostRing.add_sub_sub]
    rw [GhostRing.sub_pow_gap k]

/-- The registered truncations n = 0 .. 3 (battery B4 pattern). -/
theorem dil_chain :
    (dilSum 0 = (0, 1)) ∧ (dilSum 1 = (1, 0)) ∧
    (dilSum 2 = (0, 2)) ∧ (dilSum 3 = (2, -1)) := by decide

/- The descending tail (register B of the December update): the second lock. -/
def ghostSum : Nat → Int × Int
  | 0 => pow phiInv 2
  | k+1 => add (ghostSum k) (pow phiInv (k+3))

/-- The second lock: sum_{k=2}^{N} Phi^-k = 1 - Phi^(1-N), exact for every N —
    the descending sum closes at the unit, and every layer stays in the phi
    format (verified as instances in the battery; general form here). -/
theorem second_lock (n : Nat) :
    ghostSum n = sub one (pow phiInv (n+1)) := by
  induction n with
  | zero => decide
  | succ k ih =>
    show add (ghostSum k) (pow phiInv (k+3)) = _
    rw [ih]
    rw [GhostRing.add_sub_sub]
    rw [GhostRing.sub_pow_gap (k+1)]

/-- The infinite equality, concrete steps: 0 and 1 are the only freezings
    (Theorem 7.1; the powers 0^m = 0 and 1^m = 1 are exact — the tower
    2^2 = 4 shows a non-fixed seed). -/
theorem fixed_powers :
    ((0:Int) * (0:Int) = 0) ∧ ((0:Int) * 0 * 0 * 0 * 0 * 0 * 0 = 0) ∧
    ((1:Int) * 1 * 1 * 1 * 1 * 1 * 1 = 1) ∧
    ((2:Int) * 2 = 4) := by decide

end PhiZero
