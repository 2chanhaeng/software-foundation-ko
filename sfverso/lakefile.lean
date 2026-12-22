import Lake
open Lake DSL

/-!
Verso extensions shared by every volume of the Korean *Software Foundations*.

Each book in `books/<volume>/` requires this package by path and keeps its
dependencies in this package's `.lake/packages`, so Verso is checked out and
built once for all volumes.
-/

package sfverso where
  version := v!"0.1.0"

require verso from git "https://github.com/leanprover/verso.git"@"main"

@[default_target]
lean_lib SFVerso where
