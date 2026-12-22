import Lake
open Lake DSL

/-!
*Software Foundations in Lean*, volume Type Systems, in Korean.

The release facts of upstream's `lakefile.toml` reach the text through the roles
of `SFLMeta/Version.lean` (`{sflVersion}[]`, `{sflYear}[]`), and
`weak.sfl.volume` tells the chapters which volume they belong to (see
`SFLMeta/Volume.lean`); `HL/Slang.lean` and `TS/Slang.lean` are one file, so the
compiling library is the only thing that can tell the volumes apart.
-/

package ts where
  -- Shared with every volume of the Lean edition, so that Verso is built only once
  packagesDir := "../_sfl/.lake/packages"
  leanOptions := #[
    ⟨`weak.verso.code.warnLineLength, (0 : Nat)⟩,
    ⟨`weak.sfl.version, "0.1.0"⟩,
    ⟨`weak.sfl.year, (2026 : Nat)⟩
  ]

require sfl from "../_sfl"

-- `LF.CustomTactics` and `LF.Typeclasses`, which chapters of this volume import
require lf from "../lf"

lean_lib TS where
  leanOptions := #[⟨`weak.sfl.volume, "ts"⟩]

@[default_target]
lean_exe ts where
  root := `Main
