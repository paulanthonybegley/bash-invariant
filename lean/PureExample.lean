-- The Pure Function Example in Lean 4

-- 1. Definition of the "Environment" (a constant)
def global_val : Nat := 10

-- 2. Definition of the Function
def safe_add (n : Nat) : Nat :=
  n + global_val

-- 3. Proof of Behavior (Specification)
-- "For any input n, the output is ALWAYS n + 10"
theorem safe_add_spec (n : Nat) :
  safe_add n = n + 10 := by
  rfl -- True by definition

-- 4. Proof of Invariance (Zero-Interference)
-- "The global_val remains 10, regardless of what safe_add does"
theorem global_invariant :
  global_val = 10 := by
  rfl -- True by definition (It looks silly, but this is the proof!)
