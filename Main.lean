
def is_space (c : Char) : Bool :=
  decide (c = ' ')


def trim_left : List Char → List Char
  | []      => []
  | c :: cs => if is_space c then trim_left cs else c :: cs


def trim (s : String) : String :=
  (trim_left s.toList).asString


theorem trim_left_output_does_not_start_with_space : ∀ cs : List Char, (trim_left cs).head? ≠ some ' '
| []      => by
  simp [trim_left]
| c :: cs => by
  by_cases h : is_space c
  ·
    have : trim_left (c :: cs) = trim_left cs := by simp [trim_left, h]
    simpa [this] using trim_left_output_does_not_start_with_space cs
  ·
    simp [trim_left, h]
    intro hs
    unfold is_space at h
    simp at h
    let haha := h hs
    contradiction


partial def main : IO Unit := do
  let stdin  ← IO.getStdin
  let stdout ← IO.getStdout

  -- Inline function definition
  let rec loop : IO Unit := do
    let line ← stdin.getLine
    if line.isEmpty then
      return ()
    else
      stdout.putStr (trim line)
      loop

  -- Call it
  loop
