#import "/lib/sf.typ": *
#import "/common/vc/volume.typ": VC-TITLE
#show: edition.with(
  key: "lean",
  title: VC-TITLE,
  cover: image("../cover.svg"),
  numbered: true,
)

#include "volume.typ"
