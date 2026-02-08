import Mathlib.Data.List.Basic

-- 1. Definitions
inductive DBResult (α : Type) where
  | success (val : α) : DBResult α
  | error (msg : String) : DBResult α
deriving Repr, DecidableEq

structure Record where
  id : Nat
  content : String
deriving Repr, DecidableEq

structure Database where
  available : Bool
  records : List Record
deriving Repr

-- Helper: Check if ID exists
def exists_id (id : Nat) (recs : List Record) : Bool :=
  recs.any (fun r => r.id == id)

-- 2. Operations

-- Query: Get content by ID
def db_get (db : Database) (id : Nat) : DBResult String :=
  if ¬db.available then
    DBResult.error "Database Unavailable"
  else
    match db.records.find? (fun r => r.id == id) with
    | some r => DBResult.success r.content
    | none   => DBResult.error "Not Found"

-- Transaction: Insert new record
-- Returns (New State, Result)
def db_insert (db : Database) (r : Record) : Database × DBResult Unit :=
  if ¬db.available then
    (db, DBResult.error "Database Unavailable")
  else if exists_id r.id db.records then
    (db, DBResult.error "Constraint Violation: Duplicate ID")
  else
    ({ db with records := r :: db.records }, DBResult.success ())

-- 3. Proofs

-- Theorem 1: Availability Safety
-- "If the DB is down, you ALWAYS get an error."
theorem get_fail_if_down (db : Database) (id : Nat) :
  db.available = false → ∃ msg, db_get db id = DBResult.error msg := by
  intro h_down
  exists "Database Unavailable"
  simp [db_get, h_down]

-- Theorem 2: Constraint Preservation (Zero-Interference on Failure)
-- "If you try to insert a duplicate, the State DOES NOT CHANGE."
theorem insert_fail_state_invariant (db : Database) (r : Record) :
  db.available = true → exists_id r.id db.records = true →
  (db_insert db r).1 = db := by
  intro _ h_exists
  simp [db_insert, h_exists]

-- Theorem 3: Result Correctness on Violation
theorem insert_fail_result_error (db : Database) (r : Record) :
  db.available = true → exists_id r.id db.records = true →
  (db_insert db r).2 = DBResult.error "Constraint Violation: Duplicate ID" := by
  intro h_avail h_exists
  simp [db_insert, h_avail, h_exists]
