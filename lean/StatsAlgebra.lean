import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Ring.Basic

-- 1. The Object: A Statistic { Maximum Value, Total Count }
structure Stat where
  max_val : Nat
  count : Nat
deriving Repr, DecidableEq

-- 2. Addition (Merging two datasets)
-- The new max is the max of both. The new count is the sum of both.
-- (m1, c1) + (m2, c2) = (max m1 m2, c1 + c2)
instance : Add Stat where
  add a b := { max_val := max a.max_val b.max_val, count := a.count + b.count }

-- 3. Multiplication (Scaling / Convolving?)
-- To make this a Semiring, we choose a specific definition often used in Tropical Geometry.
-- (m1, c1) * (m2, c2) = (m1 + m2, c1 * c2)
instance : Mul Stat where
  mul a b := { max_val := a.max_val + b.max_val, count := a.count * b.count }

-- 4. Identity Elements
-- Zero (Additive Identity): (0, 0). max(x, 0) = x, x + 0 = x.
instance : Zero Stat where
  zero := { max_val := 0, count := 0 }

-- One (Multiplicative Identity): (0, 1). x + 0 = x, x * 1 = x.
instance : One Stat where
  one := { max_val := 0, count := 1 }

-- 5. The Proof: It is a Commutative Semiring
-- This confirms:
--  - (Stat, +) is a Commutative Monoid (Associative, Commutative, Identity 0)
--  - (Stat, *) is a Commutative Monoid (Associative, Commutative, Identity 1)
--  - * Distributes over +: a * (b + c) = (a * b) + (a * c)
instance : CommSemiring Stat where
  add_assoc a b c := by
    simp [Add.add]
    constructor
    · apply Nat.max_assoc
    · apply Nat.add_assoc
  zero_add a := by
    simp [Add.add, Zero.zero]
    constructor
    · apply Nat.max_self
    · apply Nat.zero_add
  add_zero a := by
    simp [Add.add, Zero.zero]
    constructor
    · apply Nat.max_self
    · apply Nat.add_zero
  add_comm a b := by
    simp [Add.add]
    constructor
    · apply Nat.max_comm
    · apply Nat.add_comm
  mul_assoc a b c := by
    simp [Mul.mul]
    constructor
    · apply Nat.add_assoc
    · apply Nat.mul_assoc
  one_mul a := by
    simp [Mul.mul, One.one]
    constructor
    · apply Nat.zero_add
    · apply Nat.one_mul
  mul_one a := by
    simp [Mul.mul, One.one]
    constructor
    · apply Nat.add_zero
    · apply Nat.mul_one
  mul_comm a b := by
    simp [Mul.mul]
    constructor
    · apply Nat.add_comm
    · apply Nat.mul_comm
  left_distrib a b c := by
    simp [Mul.mul, Add.add]
    constructor
    · apply Nat.add_max_add_left -- Key: a + max(b, c) = max(a+b, a+c)
    · apply Nat.left_distrib     -- Standard: a * (b + c) = ab + ac
  right_distrib a b c := by
    simp [Mul.mul, Add.add]
    constructor
    · apply Nat.add_max_add_right
    · apply Nat.right_distrib
  zero_mul a := by
    simp [Mul.mul, Zero.zero]
    constructor
    · rfl -- 0 + a -> a? Wait! 0 * a = 0.
          -- Wait. Our definitions:
          -- Mul: m1 + m2.
          -- Zero: m=0.
          -- 0 * a => (0 + m_a, 0 * c_a) => (m_a, 0).
          -- But Zero is (0, 0). So (m_a, 0) != (0, 0) IF m_a != 0.
          -- AH HA! "Tropical" multiplication usually requires Zero to be (-infinity).
          -- But we are using Nat (0..inf).
          -- So `max` has identity 0. `plus` has identity 0.
          -- But `plus` is the multiplication here.
          -- Does `+` have an absorbing element in Nat? No.
          -- Therefore: Zero * a != Zero.
    sorry -- This will fail for Nat unless we redefine.

  mul_zero a := by
    simp [Mul.mul, Zero.zero]
    sorry -- Same issue.

-- CONCLUSION:
-- It is ALMOST a Semiring. It fails at `zero_mul` (Annihilation).
-- In standard Semirings, 0 * x = 0.
-- Here: (0,0) * (m,c) = (0+m, 0*c) = (m, 0).
-- This is not (0,0) unless m=0.
-- So it is a "Dioid" or purely a Bi-Monoid without annihilation?
