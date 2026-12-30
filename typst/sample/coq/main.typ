// The Rocq sample: one volume of two shared chapters.
// uv run tools/sf_typst_build.py sample/coq --format pdf,html,bundle
#import "/lib/sf.typ": *
#show: edition.with(
  key: "coq",
  title: [표본: 논리적 기초 (Rocq 판)],
  cover: image("/sample/figures/cover.svg"),
  numbered: false,
)

#include "volume.typ"
