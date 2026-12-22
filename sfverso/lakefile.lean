import Lake
open Lake DSL

/-!
Verso extensions shared by every volume of the Coq (Rocq) edition of the
Korean *Software Foundations*.

Each book in `books/coq/<volume>/` requires this package by path and keeps its
dependencies in this package's `.lake/packages`, so Verso is checked out and
built once for all volumes.
-/

package sfverso where
  version := v!"0.1.0"

-- The revision of Verso that verso-press and its export step are checked with
require verso from git "https://github.com/leanprover/verso.git"@"a40afc8c44badcc1e58f060ec70a2aa5cb6243c6"

-- verso-press's export step (`VersoPress.Export.step`), which the `main` of
-- every book runs so that verso-press can read the book.  verso-press is not
-- published yet, so `verso-press-export/` is a copy of its `export/`
-- directory (with its LICENSE), from verso-press commit 98131294dc9f.  Once
-- verso-press's `v1` is published, require it from Git instead, delete the
-- copy, and run `lake update verso-press-export` here:
--   require «verso-press-export» from git
--     "https://github.com/2chanhaeng/verso-press" @ "v1" / "export"
require «verso-press-export» from "verso-press-export"

@[default_target]
lean_lib SFVerso where
