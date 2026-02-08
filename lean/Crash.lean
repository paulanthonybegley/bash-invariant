structure GoogleState where
  ui_elements : List (Int × Int)
  search_results : List String
deriving Repr

def trigger_crash (s : GoogleState) : GoogleState :=
  { s with search_results := [] }

-- This theorem mimics the others but claims safety for a destructive action.
-- it is EXPECTED to fail.
theorem crash_integrity (s : GoogleState) :
  (trigger_crash s).search_results = s.search_results := by
  -- rfl will fail here because [] != s.search_results for all s
  rfl
