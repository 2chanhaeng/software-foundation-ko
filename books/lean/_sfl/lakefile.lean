import Lake
open Lake DSL

/-!
Code shared by the three volumes of the Korean *Software Foundations in Lean*:
the `SFLMeta` Verso extensions and the `SFLCompat` commands of upstream, the
bibliography and the credits, and the export step of verso-press.

Each book in `books/lean/<volume>/` requires this package by path and keeps its
dependencies in this package's `.lake/packages`, so Verso is checked out and
built once for all volumes.  The directory name starts with `_` so that
verso-press does not take it for a book.
-/

package sfl where
  version := v!"0.1.0"
  leanOptions := #[⟨`weak.verso.code.warnLineLength, (0 : Nat)⟩]

require verso from git "https://github.com/leanprover/verso" @ "v4.34.0-patch1"
require batteries from git "https://github.com/leanprover-community/batteries" @ "v4.34.0"

@[default_target]
lean_lib SFLMeta

lean_lib SFLCompat

lean_lib Bib

-- The `Credits` section that every volume's Preface includes
lean_lib Credits

-- The license page (upstream's NOTICE and LICENSE) that ends every volume
lean_lib License

-- A copy of verso-press's export step; see the comment at the top of the file
lean_lib VersoPressExport
