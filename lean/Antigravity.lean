structure GoogleState where
  ui_elements : List (Int × Int)
  search_results : List String
deriving Repr

def trigger_antigravity (s : GoogleState) : GoogleState :=
  { s with ui_elements := s.ui_elements.map (fun _ => (0, 0)) }

theorem search_integrity (s : GoogleState) :
  (trigger_antigravity s).search_results = s.search_results := by
  rfl

def trigger_wind (s : GoogleState) (strength : Int) : GoogleState :=
  { s with ui_elements := s.ui_elements.map (fun (x, y) => (x + strength, y)) }

theorem wind_integrity (s : GoogleState) (strength : Int) :
  (trigger_wind s strength).search_results = s.search_results := by
  rfl
