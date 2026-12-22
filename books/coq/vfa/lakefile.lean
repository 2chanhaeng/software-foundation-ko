import Lake
open Lake DSL

package vfa where
  -- Shared with every volume, so that Verso is built only once
  packagesDir := "../../../sfverso/.lake/packages"

require sfverso from "../../../sfverso"

lean_lib VFA where

@[default_target]
lean_exe vfa where
  root := `Main
