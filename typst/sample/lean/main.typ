// The Lean sample: one volume of two shared chapters.
// uv run tools/sf_typst_build.py sample/lean --format pdf,html,bundle
#import "/lib/sf.typ": *
#show: edition.with(
  key: "lean",
  title: [표본: 논리적 기초 (Lean 판)],
  cover: image("/sample/figures/cover.svg"),
  numbered: true,
)

#include "volume.typ"
