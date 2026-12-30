// The Agda sample: one volume of two shared chapters, in a third language.
// uv run tools/sf_typst_build.py sample/agda --format pdf,html,bundle
#import "/lib/sf.typ": *
#show: edition.with(
  key: "agda",
  title: [표본: 논리적 기초 (Agda 판)],
  cover: image("/sample/figures/cover.svg"),
  numbered: false,
)

#include "volume.typ"
