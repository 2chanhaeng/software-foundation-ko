import Lake
open Lake DSL

package slf where
  -- Shared with every volume, so that Verso is built only once
  packagesDir := "../../../sfverso/.lake/packages"

require sfverso from "../../../sfverso"

lean_lib SLF where

@[default_target]
lean_exe slf where
  root := `Main
