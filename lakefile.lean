import Lake
open Lake DSL

package "white" where
  version := v!"0.1.0"

lean_lib «White» where
  -- add library configuration options here

@[default_target]
lean_exe "white" where
  root := `Main
