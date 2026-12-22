import Lake
open Lake DSL

package plf where
  -- Shared with every volume, so that Verso is built only once
  packagesDir := "../../../sfverso/.lake/packages"

require sfverso from "../../../sfverso"

lean_lib PLF where

@[default_target]
lean_exe plf where
  root := `Main
