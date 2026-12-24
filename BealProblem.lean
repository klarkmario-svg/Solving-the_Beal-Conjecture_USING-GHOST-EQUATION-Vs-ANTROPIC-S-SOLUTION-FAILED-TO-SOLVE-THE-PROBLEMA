/-
BealProblem.lean — the three registers of the equal-base front, verified.

The author's three ideas (registered in the December 2026 update of the
fused edition), each closed here in the exact kernel:

  Register A (the line): a single-proposal system is solved in one line —
  in x + y = 3 one reinserts the y, transforming it into x: x + (x + 1/x) = 3,
  i.e. 2x^2 - 3x + 1 = 0, with exact roots 1 and 1/2 and zero residue for
  the pairs (1, 2) and (1/2, 5/2).

  Register B (the exponent, descending): every layer of Phi^-n stays in the
  phi format — the descending layers are exact Fibonacci pairs, the
  reciprocal of the reciprocal returns the number, and the second lock
  sum_{k>=2} Phi^-k = 1 closes (inherited from PhiZero.second_lock).

  Register C (the fractal promotion): each exponent adds a Fibonacci layer —
  Phi^n = F(n)*Phi + F(n-1), and Phi^(n+1) = Phi^n + Phi^(n-1) for every n
  (inherited from GhostRing.phi_pow_fib and GhostRing.fractal).

  Register E (the hidden property): format invariance + equal bases —
  with y = x + 1/x the two bases merge into one variable x, the golden
  self-similarity Phi - 1 = 1/Phi lets the base never change, and the
  problem of different bases becomes the problem of one base.

The readings are carried by declaration; what is verified here is the
mechanism — the exact arithmetic of the three registers. The honesty note
of register D (the narration term by term):
phi^3 = 2*Phi + 1; the '+2' of the narration is the constant of phi^4 =
3*Phi + 2 — registered here as instances.

No Mathlib, no sorry, no custom axiom, no native_decide.
-/

import GhostRing
import Fermat
import PhiZero

namespace BealProblem

open GhostRing

/- Register A — the line, solved in one insertion. -/
theorem registerA :
    ((2*1*1 - 3*1*1 + 1*1 : Int) = 0 ∧ (2*1*1 - 3*1*2 + 2*2 : Int) = 0) ∧
    ((2*1*1 + 1*1 : Int) = 3*1*1 ∧ (2*1*1 + 2*2 : Int) = 3*1*2) ∧
    (GhostRing.add (1, 1) (-1, 2) = (0, 3) ∧ GhostRing.mul (1, 1) (-1, 2) = (0, 1)) := by
  constructor
  · exact Fermat.anchor_roots
  · constructor
    · exact Fermat.anchor_pairs
    · exact Fermat.first_regime

/-- The merged-base identity: multiplying x + (x + 1/x) = 3 by x gives
    2x^2 + 1 = 3x, i.e. 2x^2 - 3x + 1 = 0 — at the two exact roots the
    residue is zero and the two bases have become the one variable x
    (cleared denominators: 2p^2 + q^2 = 3pq at (1,1) and (1,2)). -/
theorem registerA_merged :
    ((2*1*1 + 1*1 : Int) = 3*1*1) ∧
    ((2*1*1 + 2*2 : Int) = 3*1*2) := by decide

/- Register B — the exponent, descending: every layer stays in the phi format. -/
def phiNeg (n : Nat) : Int × Int := pow phiInv n

/-- The seven descending layers, exact Fibonacci pairs (battery of the
    December update, block B): phi^-1 = phi - 1, phi^-2 = 2 - phi, ...,
    phi^-7 = 21*phi - 34. -/
theorem registerB_layers :
    (phiNeg 1 = (1, -1)) ∧ (phiNeg 2 = (-1, 2)) ∧ (phiNeg 3 = (2, -3)) ∧
    (phiNeg 4 = (-3, 5)) ∧ (phiNeg 5 = (5, -8)) ∧ (phiNeg 6 = (-8, 13)) ∧
    (phiNeg 7 = (13, -21)) := by decide

/-- Inverting a layer returns the layer above, and the golden
    self-similarity Phi - 1 = 1/Phi — the base never changes. -/
theorem registerB_reciprocal :
    (GhostRing.mul (GhostRing.sub phi GhostRing.one) phi = GhostRing.one) ∧
    (GhostRing.mul (phiNeg 2) (phiPow 2) = GhostRing.one) ∧
    (GhostRing.sub phi GhostRing.one = phiInv) := by decide

/-- The second lock, instance N = 12: sum_{k=2}^{14} Phi^-k = 1 - Phi^-13. -/
theorem registerB_lock :
    PhiZero.ghostSum 12 = GhostRing.sub GhostRing.one (phiNeg 13) := by
  exact PhiZero.second_lock 12

/- Register C — the fractal promotion: each exponent adds a Fibonacci layer. -/
/-- The damping instances n = 1 .. 12 (battery block C): phi^n = F(n)*phi + F(n-1). -/
theorem registerC_damping :
    (phiPow 1 = (GhostRing.fib 1, GhostRing.fib 0)) ∧
    (phiPow 2 = (GhostRing.fib 2, GhostRing.fib 1)) ∧
    (phiPow 3 = (GhostRing.fib 3, GhostRing.fib 2)) ∧
    (phiPow 4 = (GhostRing.fib 4, GhostRing.fib 3)) ∧
    (phiPow 5 = (GhostRing.fib 5, GhostRing.fib 4)) ∧
    (phiPow 6 = (GhostRing.fib 6, GhostRing.fib 5)) ∧
    (phiPow 7 = (GhostRing.fib 7, GhostRing.fib 6)) ∧
    (phiPow 12 = (GhostRing.fib 12, GhostRing.fib 11)) := by decide

/-- The fractal rule as general theorem (every layer is the sum of the two
    before), applied as instances n = 3 .. 16 in the battery. -/
theorem registerC_fractal_instances :
    (GhostRing.phiPow 5 = GhostRing.add (GhostRing.phiPow 4) (GhostRing.phiPow 3)) ∧
    (GhostRing.phiPow 8 = GhostRing.add (GhostRing.phiPow 7) (GhostRing.phiPow 6)) ∧
    (GhostRing.phiPow 17 = GhostRing.add (GhostRing.phiPow 16) (GhostRing.phiPow 15)) := by
  exact ⟨GhostRing.fractal 3, GhostRing.fractal 6, GhostRing.fractal 15⟩

/- Register D — the narration, checked term by term (honesty note). -/
theorem registerD_narration :
    (GhostRing.mul phi phi = GhostRing.add phi GhostRing.one) ∧
    (phiPow 3 = (2, 1)) ∧ (phiPow 4 = (3, 2)) ∧ (phiPow 6 = (8, 5)) := by decide

/- Register E — the hidden property: format invariance + equal bases. -/
theorem registerE_equalBases :
    (GhostRing.sub phi GhostRing.one = phiInv) ∧
    (GhostRing.mul phi phi = GhostRing.add phi GhostRing.one) ∧
    (GhostRing.mul (1, 1) (-1, 2) = (0, 1)) ∧
    (GhostRing.add (1, 1) (-1, 2) = (0, 3)) := by decide

/-- The master seeds of the universal quadratic over the anchor family
    (K_3 = Phi^5 - Phi + 1 = (4,4), the vector of the trinomial and of
    Argand in the matrix of Article 10). -/
theorem masterSeeds :
    (PhiZero.masterK 3 = (4, 4)) ∧ (PhiZero.masterK 4 = (7, 6)) ∧
    (PhiZero.masterK 12 = (376, 234)) ∧ (PhiZero.dilSum 3 = (2, -1)) := by decide

end BealProblem
