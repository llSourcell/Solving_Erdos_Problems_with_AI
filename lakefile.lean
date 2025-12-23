import Lake
open Lake DSL

package «ErdosAI» where
  leanOptions := #[]
  moreLeanArgs := #[]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git"

@[default_target]
lean_lib «ErdosAI» where
  roots := #[`ErdosAI]




