import Lake
open Lake DSL

package vc where
  -- Shared with every volume, so that Verso is built only once
  packagesDir := "../../../sfverso/.lake/packages"

require sfverso from "../../../sfverso"

lean_lib VC where

@[default_target]
lean_exe vc where
  root := `Main
