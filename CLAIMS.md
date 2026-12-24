# CLAIMS — pzf_beal (beal front)

Statute of every item: **verified** = proved inside this package's Lean 4
core (no `sorry`, no custom axiom, no `native_decide`); **declared** = the
author's structural reading, carried as declared text with the verified
cores as its audit anchor.

| File | Claim | Statute |
|---|---|---|
| `GhostRing.lean` | the ring law (AC+AD+BC, AC+BD), commutative, associative, distributive | verified (general proofs) |
| `GhostRing.lean` | the golden equation Phi^2 = Phi + 1 inside the ring | verified (decide) |
| `GhostRing.lean` | Phi is a unit: Phi * (Phi - 1) = 1; Phi - 1 = 1/Phi (the base never changes) | verified (decide) |
| `GhostRing.lean` | the damping: Phi^(n+1) = F(n+1)*Phi + F(n), general | verified (induction) |
| `GhostRing.lean` | the fractal promotion Phi^(n+2) = Phi^(n+1) + Phi^n, general | verified (from the damping) |
| `GhostRing.lean` | the tail law Phi^-m - Phi^-(m+2) = Phi^-(m+1) (the exponent descends in format) | verified (general) |
| `Fermat.lean` | the anchor quadratic 2x^2 - 3x + 1 = 0 at the exact roots x = 1 and x = 1/2 | verified (cleared denominators, decide) |
| `Fermat.lean` | the first regime: Phi^2 + Phi^-2 = 3 and Phi^2 * Phi^-2 = 1, exact pairs | verified (decide) |
| `Fermat.lean` | the anchor sweep B = 2..20: the only perfect-square discriminant is B = 3 | verified (decide, bounded sweep) |
| `Fermat.lean` | the Fermat-Catalan lines 2^5+7^2=3^4, 7^3+13^2=2^9, 2^7+17^3=71^2 | verified (decide) |
| `Fermat.lean` | the Beal family gcds (2^3+2^3=2^4; 3^3+6^3=3^5; 7^3+7^4=14^3; 38^3+19^4=57^3; 4^4+4^4=8^3; 31^5+31^6=62^5) | verified (decide) |
| `BealProblem.lean` | register A: the line x + y = 3 solved in one insertion, zero residue at both pairs | verified |
| `BealProblem.lean` | register B: the seven descending layers phi^-1 .. phi^-7 in exact Fibonacci pairs; inverting a layer returns the layer above | verified |
| `BealProblem.lean` | register B: the second lock sum_{k=2}^{14} Phi^-k = 1 - Phi^-13 (general form in PhiZero.second_lock) | verified |
| `BealProblem.lean` | register C: the damping instances n = 1..12 and the fractal rule as general theorem | verified |
| `BealProblem.lean` | register D (honesty note): phi^3 = 2*Phi + 1; the '+2' of the narration is the constant of phi^4 = 3*Phi + 2 | verified |
| `BealProblem.lean` | register E: format invariance + equal bases (phi - 1 = 1/phi; the two bases merge into the one variable x) | verified |
| `PhiZero.lean` | K_n = Phi^(n+2) - Phi + 1 = (F(n+2)-1)*Phi + (F(n+1)+1), general; vectors K_3=(4,4), K_4=(7,6), K_12=(376,234) | verified |
| `PhiZero.lean` | dilution truncations sum_{k=0}^{n} Phi^-k = Phi^2 - Phi^(1-n), general; registered n = 0..3 | verified |
| `PhiZero.lean` | the second lock sum_{k=2}^{N} Phi^-k = 1 - Phi^(1-N), general | verified |
| `BealProblem.lean` | the equal-base reading of the varied-exponent front (different bases transformed to the same base become the one variable) | author's structural reading |
| `BealProblem.lean` | the common prime factor as the shared containment module | author's structural reading |
| `PhiZero.lean` | the joint closing Psi_Omega = 3 of the omnidirectional waterfall | declared postulate (Part XV; not carried here) |

