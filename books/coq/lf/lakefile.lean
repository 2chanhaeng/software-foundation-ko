import Lake
open Lake DSL

package lf where
  -- Shared with every volume, so that Verso is built only once
  packagesDir := "../../../sfverso/.lake/packages"

require sfverso from "../../../sfverso"

lean_lib LF where

@[default_target]
lean_exe lf where
  root := `Main
