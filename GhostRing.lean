/-
GhostRing.lean — the exact golden ring Z[Phi], from integer pairs.

An element of Z[Phi] is a pair (A, B) of integers meaning A*Phi + B, where
Phi is the golden number satisfying the golden equation Phi^2 = Phi + 1.
The ring law is Lemma 3 of Article 10 of the Ghost Equation series:

  (A*Phi + B) * (C*Phi + D) = (AC + AD + BC)*Phi + (AC + BD).

The square Phi^2 that a development seems to create dies on the spot,
replaced by Phi + 1: no degree ever passes 1. Every power of Phi lands on
the plane with Fibonacci coefficients (the damping, Lemma 2 of Article 10):

  Phi^(n+1) = F(n+1)*Phi + F(n)   (n >= 0),   F(0) = 0, F(1) = 1.

Only the Lean 4 core library is used: no Mathlib, no sorry, no custom
axiom, no native_decide. Concrete identities are discharged by decide;
general laws are proved by induction with core tactics (simp / omega).
-/

namespace GhostRing

/- The ring operations on pairs. -/
def mul : Int × Int → Int × Int → Int × Int
  | (a, b), (c, d) => (a*c + a*d + b*c, a*c + b*d)

def add : Int × Int → Int × Int → Int × Int
  | (a, b), (c, d) => (a + c, b + d)

def neg : Int × Int → Int × Int
  | (a, b) => (-a, -b)

def sub (p q : Int × Int) : Int × Int := add p (neg q)

/- The units of the ghost world. -/
def one : Int × Int := (0, 1)     -- the number 1
def phi : Int × Int := (1, 0)     -- the golden number Phi
def phiInv : Int × Int := (1, -1) -- the reciprocal: 1/Phi = Phi - 1

/- Fibonacci, as the damping requires. -/
def fib : Nat → Int
  | 0 => 0
  | 1 => 1
  | k+2 => GhostRing.fib k + GhostRing.fib (k+1)

def pow : Int × Int → Nat → Int × Int
  | _, 0 => one
  | p, n+1 => mul (pow p n) p

def phiPow (n : Nat) : Int × Int := pow phi n

/-- Definitional unfolding of the power, one step. -/
theorem pow_succ (p : Int × Int) (m : Nat) : pow p (m+1) = mul (pow p m) p := rfl

/-- The golden equation inside the ring: Phi^2 = Phi + 1. -/
theorem golden : mul phi phi = add phi one := by decide

/-- The ring law is commutative. -/
theorem mul_comm (p q : Int × Int) : mul p q = mul q p := by
  cases p with
  | mk a b =>
  cases q with
  | mk c d =>
  simp only [mul, Prod.mk.injEq]
  simp [Int.mul_comm, Int.mul_left_comm, Int.mul_assoc,
        Int.add_comm, Int.add_left_comm, Int.add_assoc]

/-- Right distributivity: p * (q + r) = p*q + p*r. -/
theorem mul_add (p q r : Int × Int) :
    mul p (add q r) = add (mul p q) (mul p r) := by
  cases p with
  | mk a b =>
  cases q with
  | mk c d =>
  cases r with
  | mk e f =>
  simp only [mul, add, Prod.mk.injEq]
  simp [Int.mul_add, Int.add_mul, Int.mul_comm, Int.mul_left_comm, Int.mul_assoc,
        Int.add_comm, Int.add_left_comm, Int.add_assoc]

/-- Multiplying by the unit one leaves the element fixed. -/
theorem mul_one (p : Int × Int) : mul p one = p := by
  cases p with
  | mk a b =>
  simp only [mul, one, Prod.mk.injEq]
  omega

/-- The ring law is associative. -/
theorem mul_assoc (p q r : Int × Int) :
    mul (mul p q) r = mul p (mul q r) := by
  cases p with
  | mk a b =>
  cases q with
  | mk c d =>
  cases r with
  | mk e f =>
  simp only [mul, Prod.mk.injEq]
  simp [Int.mul_add, Int.add_mul, Int.mul_comm, Int.mul_left_comm, Int.mul_assoc,
        Int.add_comm, Int.add_left_comm, Int.add_assoc]

/-- Phi is a unit of the ghost ring: Phi * (Phi - 1) = 1. -/
theorem phi_mul_selfInv : mul phi phiInv = one := by decide

/-- The golden self-similarity: Phi - 1 = 1/Phi (the base never changes). -/
theorem selfSim : sub phi one = phiInv := by decide

/-- Phi = 1 + 1/Phi: the seed carries its own reciprocal. -/
theorem phi_is_sum : phi = add one phiInv := by decide

/-- Inverting a layer returns the layer above: 1/(Phi^-2) = Phi^2 = Phi + 1,
    exact in the ring — Phi^-2 * Phi^2 = 1. -/
theorem reciprocal_layer : mul (pow phiInv 2) (pow phi 2) = one := by decide

/-- The damping (Lemma 2 of Article 10): Phi^(n+1) = F(n+1)*Phi + F(n). -/
theorem phi_pow_fib (n : Nat) : phiPow (n+1) = (GhostRing.fib (n+1), GhostRing.fib n) := by
  induction n with
  | zero => decide
  | succ k ih =>
    rw [show phiPow (k+1+1) = mul (phiPow (k+1)) phi from rfl, ih]
    rw [show phi = (1, 0) from rfl]
    simp only [mul, Prod.mk.injEq, Int.mul_one, Int.mul_zero, Int.add_zero, and_true]
    have hr : GhostRing.fib (k+2) = GhostRing.fib k + GhostRing.fib (k+1) := rfl
    rw [hr]
    omega

/-- The fractal promotion: Phi^(n+2) = Phi^(n+1) + Phi^n (each layer is the
    sum of the two before; verified as instances n = 3 .. 16 in the battery). -/
theorem fractal (n : Nat) :
    phiPow (n+2) = add (phiPow (n+1)) (phiPow n) := by
  rw [show phiPow (n+2) = mul (phiPow (n+1)) phi from rfl,
      phi_is_sum, mul_add, mul_one]
  have hback : mul (phiPow (n+1)) phiInv = phiPow n := by
    cases n with
    | zero => decide
    | succ k =>
      rw [show phiPow (k+2) = mul (phiPow (k+1)) phi from rfl, mul_assoc,
          phi_mul_selfInv, mul_one]
  rw [hback]

/- Helpers for the infinite sums (used by PhiZero). -/

/-- pow p (m+2) = (pow p m) * (p*p). -/
theorem pow_succ2 (p : Int × Int) (m : Nat) :
    pow p (m+2) = mul (pow p m) (mul p p) := by
  rw [show pow p (m+2) = mul (mul (pow p m) p) p from rfl, mul_assoc]

/-- p * (q - r) = p*q - p*r (right subtraction law). -/
theorem mul_sub (p q r : Int × Int) :
    mul p (sub q r) = sub (mul p q) (mul p r) := by
  cases p with
  | mk a b =>
  cases q with
  | mk c d =>
  cases r with
  | mk e f =>
  simp only [mul, sub, neg, add, Prod.mk.injEq]
  simp only [Int.sub_eq_add_neg, Int.mul_add, Int.add_mul, Int.mul_comm, Int.mul_left_comm,
        Int.mul_assoc, Int.add_comm, Int.add_left_comm, Int.add_assoc,
        Int.mul_neg, Int.neg_mul]
  omega

/-- p - p*s = p*(1 - s): the tail of a geometric tower keeps the format. -/
theorem mul_sub_left_swap (p s : Int × Int) :
    sub p (mul p s) = mul p (sub one s) := by
  cases p with
  | mk a b =>
  cases s with
  | mk c d =>
  simp only [mul, sub, neg, add, one, Prod.mk.injEq]
  simp only [Int.sub_eq_add_neg, Int.mul_add, Int.add_mul, Int.mul_comm, Int.mul_left_comm,
        Int.mul_assoc, Int.add_comm, Int.add_left_comm, Int.add_assoc,
        Int.mul_neg, Int.neg_mul]
  omega

/-- (1 - x) + y = 1 - (x - y). -/
theorem add_sub_sub (p a b : Int × Int) :
    add (sub p a) b = sub p (sub a b) := by
  cases p with
  | mk u v =>
  cases a with
  | mk c d =>
  cases b with
  | mk e f =>
  simp only [sub, neg, add, Prod.mk.injEq]
  omega

/-- Phi^2 - 1 = Phi (the golden equation, one step down). -/
theorem phi_sq_minus_one : sub (mul phi phi) one = phi := by decide

/-- 1 - Phi^-2 = Phi^-1: the lock that lets the exponent descend. -/
theorem inv_sq : sub one (mul phiInv phiInv) = phiInv := by decide

/-- The tail law: Phi^-m - Phi^-(m+2) = Phi^-(m+1) — the exponent descends
    without ever leaving the phi format (register B / register E). -/
theorem sub_pow_gap (m : Nat) :
    sub (pow phiInv m) (pow phiInv (m+2)) = pow phiInv (m+1) := by
  have h2 : pow phiInv (m+2) = mul (pow phiInv m) (mul phiInv phiInv) :=
    pow_succ2 phiInv m
  rw [h2, mul_sub_left_swap, inv_sq]
  rfl

end GhostRing
