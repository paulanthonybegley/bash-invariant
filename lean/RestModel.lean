-- REST Endpoint Model in Lean 4

-- 1. HTTP Status Codes
inductive HttpStatus where
  | ok           : HttpStatus -- 200
  | bad_request  : HttpStatus -- 400
  | not_found    : HttpStatus -- 404
  | server_error : HttpStatus -- 500
  | connection_error : HttpStatus -- 0 (Network Fail)
deriving Repr, DecidableEq

-- 2. The Server State
structure Resource where
  id : Nat
  data : String
deriving Repr, DecidableEq

structure ServerState where
  network_available : Bool
  resources : List Resource
deriving Repr

-- 3. The Operation: GET /resource/:id
def rest_get (state : ServerState) (id : Nat) : HttpStatus × String :=
  if ¬state.network_available then
    (HttpStatus.connection_error, "Network Unreachable")
  else
    match state.resources.find? (fun r => r.id == id) with
    | some r => (HttpStatus.ok, r.data)
    | none   => (HttpStatus.not_found, "Resource Not Found")

-- 4. Proofs

-- Theorem 1: Network Integrity
-- "If the network is down, the result IS ALWAYS connection_error"
theorem network_fail_proof (s : ServerState) (id : Nat) :
  s.network_available = false → (rest_get s id).1 = HttpStatus.connection_error := by
  intro h_down
  simp [rest_get, h_down]

-- Theorem 2: 404 Integrity
-- "If the resource is missing (and network is up), the result IS ALWAYS not_found"
  intro h_up h_missing
  simp [rest_get, h_up]
  -- Convert logical "not any" to "for all not"
  rw [List.find?_eq_none]
  intro r hr
  -- The hypothesis says "It is NOT true that ANY element matches"
  -- We need to show "THIS element does NOT match"
  rw [List.any_eq_false] at h_missing
  have h_ne := h_missing r hr
  -- h_ne is mismatching bool, we need Prop equality
  simp_all
