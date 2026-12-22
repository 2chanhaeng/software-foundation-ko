import Lake
open Lake DSL

package qc where
  -- Shared with every volume, so that Verso is built only once
  packagesDir := "../../../sfverso/.lake/packages"

require sfverso from "../../../sfverso"

lean_lib QC where

@[default_target]
lean_exe qc where
  root := `Main
