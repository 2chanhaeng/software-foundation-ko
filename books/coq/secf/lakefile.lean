import Lake
open Lake DSL

package secf where
  -- Shared with every volume, so that Verso is built only once
  packagesDir := "../../../sfverso/.lake/packages"

require sfverso from "../../../sfverso"

lean_lib SECF where

@[default_target]
lean_exe secf where
  root := `Main
