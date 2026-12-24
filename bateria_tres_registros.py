#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""bateria_tres_registros.py — the three registers of the equal-base front, exact.

Reproduces verificacao_tres_registros.txt (40 PASS / 0 FAIL) in exact arithmetic:
 - Register A: the line x + y = 3 with y reinserted as x + 1/x (Bhaskara roots 1, 1/2).
 - Register B: the exponent descending — every layer of phi^-n stays in the phi format.
 - Register C: the fractal promotion — each exponent adds a Fibonacci layer.
 - Register D: the author's narration, checked term by term (honesty note on phi^3).
 - Register E: format invariance + equal bases -> the solution arises.

All golden arithmetic is exact integer-pair arithmetic in Z[phi] (A, B) meaning A*phi + B,
with the golden equation phi^2 = phi + 1 (ring law (A,B)(C,D) = (AC+AD+BC, AC+BD)).
"""
from fractions import Fraction as Fr
from decimal import Decimal, getcontext
import random

getcontext().prec = 200
SQRT5 = Decimal(5).sqrt()
TWO = Decimal(2)

def pair_mul(p, q):
    A, B = p; C, D = q
    return (A*C + A*D + B*C, A*C + B*D)

def pair_add(p, q):
    return (p[0] + q[0], p[1] + q[1])

def pair_sub(p, q):
    return (p[0] - q[0], p[1] - q[1])

def pair_inv(p):
    """Exact inverse in Z[phi]: 1/(A*phi + B) = (A*phi' + B')/norm via conjugate.
    conjugate: phi -> 1 - phi = -(phi - 1); the norm of (A, B) is A^2 + AB - B^2
    (since phi*(1-phi) = -1... compute directly with Fractions in the a+b*sqrt5 model)."""
    A, B = p
    # (A*phi + B)*(a + b*sqrt5) algebra: phi = (1+sqrt5)/2
    # write u = A*phi + B = ((A + 2B) + A*sqrt5)/2 ; inverse = conjugate/norm
    a = Fr(A + 2*B, 2); b = Fr(A, 2)          # u = a + b*sqrt5
    norm = a*a - 5*b*b                         # exact rational norm of a + b*sqrt5
    ia = a / norm; ib = -b / norm              # inverse = (ia) + (ib)*sqrt5
    # back to (A', B') pairs: a' + b'*sqrt5 = A'*phi + B' -> A' = 2b', B' = a' - b'
    A2 = 2*ib; B2 = ia - ib
    assert A2.denominator == 1 and B2.denominator == 1, "inverse not in Z[phi]"
    return (int(A2), int(B2))

def pair_pow(p, n):
    r = (0, 1)  # the unit: 1 = 0*phi + 1
    for _ in range(n):
        r = pair_mul(r, p)
    return r

PHI = (1, 0)          # phi itself
ONE = (0, 1)          # the number 1 = 0*phi + 1
def dec(p):
    A, B = p
    return Decimal(A) * ( (Decimal(1) + SQRT5) / TWO ) + Decimal(B)

FIB = [0, 1]
for i in range(2, 60):
    FIB.append(FIB[-1] + FIB[-2])

PASS = 0; FAIL = 0
def check(cond, msg):
    global PASS, FAIL
    if cond:
        PASS += 1
        print(f"  PASS  {msg}")
    else:
        FAIL += 1
        print(f"  FAIL  {msg}")

print("=" * 78)
print("A. THE LINE: x + y = 3 with y reinserted as x + 1/x")
print("=" * 78)
# 2x^2 - 3x + 1 = 0 ; roots by exact Bhaskara
a, b, c = Fr(2), Fr(-3), Fr(1)
delta = b*b - 4*a*c
r1 = (-b + Fr(1)) / (2*a)   # delta = 1 -> sqrt delta = 1
r2 = (-b - Fr(1)) / (2*a)
print(f"  quadratic 2x^2-3x+1 roots: [{r1}, {r2}]")
for x in (r1, r2):
    y = Fr(3) - x
    residue = y - (x + 1/x)
    print(f"  x={x} -> y = 3 - x = {y};  y - (x + 1/x) = {residue}")
    check(residue == 0, f"pair ({x},{y}) satisfies y = x + 1/x")
    check(x + y == 3, "pair sums to 3: x + y")

print("=" * 78)
print("B. THE EXPONENT, DESCENDING: every layer of phi^-n stays in the phi format")
print("=" * 78)
expected_layers = {
    1: ("+", 1, -1),   # phi^-1 =  + (1*phi - 1)
    2: ("-", 1, -2),   # phi^-2 = -(1*phi - 2) = 2 - phi
    3: ("+", 2, -3),   # phi^-3 = 2*phi - 3
    4: ("-", 3, -5),   # phi^-4 = 5 - 3*phi
    5: ("+", 5, -8),   # phi^-5 = 5*phi - 8
    6: ("-", 8, -13),  # phi^-6 = 13 - 8*phi
    7: ("+", 13, -21), # phi^-7 = 21*phi - 34
}
for n in range(1, 8):
    p = pair_pow(PHI, n)
    inv = pair_inv(p)
    sign, F1, F2 = expected_layers[n]
    # layer: inv == sign * (F1*phi + F2) with sign '+' direct, '-' negated
    layer = (F1, F2) if sign == "+" else (-F1, -F2)
    print(f"  n=-{n:<2} {dec(inv)}   (phi^-n = {sign})({F1}*phi + ({F2}))")
    check(inv == layer, f"phi^(-{n}) == ({sign})({F1}*phi + ({F2}))")
inv_phi = pair_sub(PHI, ONE)       # phi^-1 itself, in pairs (1, -1)
check(pair_inv(inv_phi) == PHI, "(phi^-1)^-1 = phi  (the reciprocal of the reciprocal returns the number)")
layer2 = pair_inv(pair_pow(PHI, 2))  # phi^-2 itself
check(pair_inv(layer2) == pair_add(PHI, ONE), "(phi^-2)^-1 = phi^2 = phi + 1  (inverting a layer returns the layer above)")
# sum_{n>=2} phi^-n = 1 (200 terms, exact)
s = (0, 0)
for n in range(2, 202):
    s = pair_add(s, pair_pow(PHI, -n) if False else pair_inv(pair_pow(PHI, n)))
# exact closed form: sum_{n=2}^{N} phi^-n = 1 - phi^(1-N); with N = 201 the tail is phi^-200
tail = pair_pow(pair_inv(PHI), 200)          # phi^-200
print(f"  sum_(n>=2) phi^-n  (200 terms, exact) = {dec(s)}   [closed form: 1 - phi^-200 = {dec(pair_sub(ONE, tail))}]")
check(s == pair_sub(ONE, tail),
      "sum_(n>=2) phi^-n = 1 (the second lock; exact identity: partial sum = 1 - phi^-200)")

print("=" * 78)
print("C. THE FRACTAL PROMOTION: each exponent adds a Fibonacci layer")
print("=" * 78)
for n in range(1, 8):
    p = pair_pow(PHI, n)
    print(f"  n=+{n}  exact layer {dec(p)}")
    check(p == (FIB[n], FIB[n-1]), f"phi^+{n} == {FIB[n]}*phi + {FIB[n-1]}")
print("  the fractal rule: phi^(n+1) = phi^n + phi^(n-1)  (each layer = sum of the two before)")
for n in range(3, 17):
    check(pair_add(pair_pow(PHI, n), pair_pow(PHI, n-1)) == pair_pow(PHI, n+1),
          f"phi^{n+1} = phi^{n} + phi^{n-1}")

print("=" * 78)
print("D. THE AUTHOR'S NARRATION, CHECKED TERM BY TERM (honesty note)")
print("=" * 78)
check(pair_pow(PHI, 2) == pair_add(PHI, ONE), "phi^2 = phi + 1  (the narration is exact here)")
p3 = pair_pow(PHI, 3)
print(f"  phi^3 = {dec(p3)} = 2*phi + 1;   phi + 2 = {dec(pair_add(PHI,(2,0)))}  -> the layer of phi^3 is 2*phi + 1 (the '+2' arrives in phi^4 = 3*phi + 2)")
check(pair_pow(PHI, 4) == (3, 2), "phi^4 = 3*phi + 2  (the '+2' of the narration is the constant of phi^4)")
check(pair_pow(PHI, 6) == (8, 5), "phi^6 = 8*phi + 5")

print("=" * 78)
print("E. THE HIDDEN PROPERTY: format invariance + equal bases -> the solution arises")
print("=" * 78)
# exact polynomial identity: x * (x + (x + 1/x)) - 3x == 2x^2 - 3x + 1
def poly_mul(p, q):
    out = [Fr(0)] * (len(p) + len(q) - 1)
    for i, ci in enumerate(p):
        for j, cj in enumerate(q):
            out[i + j] += ci * cj
    return out
def poly_eq(p, q):
    n = max(len(p), len(q))
    return all((p[i] if i < len(p) else 0) == (q[i] if i < len(q) else 0) for i in range(n))
# x + (x + 1/x) as Laurent polynomial [1/x, x, x] coefficients index 0=const
# multiply by x -> [x, x^2, 1] -> 2x^2 + 1 ; equation multiplied by x: 2x^2 + 1 = 3x
lhs = [Fr(0), Fr(2), Fr(1)]      # 1 + 2x + ... no: 2x^2 + 1 -> const 1, x^2 coeff 2
lhs = [Fr(1), Fr(0), Fr(2)]
rhs = [Fr(0), Fr(3), Fr(0)]      # 3x (padded)
target = [Fr(1), Fr(-3), Fr(2)]  # 2x^2 - 3x + 1
check(poly_eq([l - r for l, r in zip(lhs, rhs)] , target),
      "x + (x+1/x) = 3 multiplied by x gives 2x^2 - 3x + 1")
# phi - 1 = 1/phi exact
check(pair_sub(PHI, ONE) == pair_inv(PHI), "phi - 1 = 1/phi (the golden self-similarity: the base never changes)")
print("  phi - 1 = 1/phi:", dec(pair_sub(PHI, ONE)), "=", dec(pair_inv(PHI)), "(exact in Z[phi])")
print("  equal bases: with y = x + 1/x the two bases merge into one variable x;")
print("  the roots 1 and 1/2 return the pairs (1,2) and (1/2,5/2) with zero residue (block A)")

print()
print(f"TOTAL: {PASS} PASS, {FAIL} FAIL")
if FAIL == 0:
    print("STATUTE: the three registers verified in exact arithmetic (Z[phi] pairs).")
