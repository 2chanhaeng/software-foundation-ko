// The fonts of the book: the only place that names a font.
//
// The PDF sets text in four roles, each a fallback chain (a character takes
// the first family that has it):
//
// - serif:  body text. Latin from Libertinus Serif (embedded in Typst),
//           Hangul from a Myeongjo face.
// - sans:   headings, labels of boxes, running heads.
// - emph:   emphasis. Latin stays italic serif; Hangul, which has no
//           italic, switches to the sans face so that it still stands out.
// - mono:   code. D2Coding sets Hangul at exactly two columns; DejaVu Sans
//           Mono (embedded) fills in the symbols that D2Coding lacks.
//
// The chains of a build:
//
// - `--input sf-fonts=<set>` (default `macos`) takes them from FONT-SETS,
//   made for one kind of machine. Typst warns about each family of the set
//   that it cannot find.
// - `--input sf-font-<role>=<JSON array of families>` gives the chain of one
//   role, over the set's. With `sf-fonts=auto` every role comes from these
//   inputs. tools/sf_typst_build.py (`--fonts auto`, its default) works them
//   out from CANDIDATES: the candidates that are installed (`typst fonts`),
//   in their order, after the fonts that [fonts] of typst-press.toml names.
//
// A family is a name, or `(name: …, covers: <key of COVERS>)` for a family
// that only sets those characters. Every value here is plain data (JSON), so
// that the build script can read it (`typst eval`, FONT-CATALOG).
//
// The HTML site names no font: its stylesheet (html/sf.css) has generic
// families only, so that the reader's device chooses. The fonts that [fonts]
// names reach the site through `--input sf-site-text-font=…` and
// `sf-site-code-font=…` (site-stylesheet).

#import "style.typ": HTML-STYLESHEET-SOURCE

#let ROLES = ("serif", "sans", "emph", "mono")

// The characters that a family with `covers` sets.
#let COVERS = (
  // Arrows, Supplemental Arrows-A and -B.
  arrows: regex("[\u{2190}-\u{21FF}\u{27F0}-\u{27FF}\u{2900}-\u{297F}]"),
)

// The last fallback of every role: arrows that no face before it has (`↠`
// of the Lean edition's Hoare logic), from the math face embedded in Typst.
// Only arrows, so that it takes nothing else from Typst's own fallback.
#let ARROWS = (name: "New Computer Modern Math", covers: "arrows")

// The families that `--fonts auto` chooses from, in order of preference.
// On a Mac, the installed ones are exactly the `macos` set.
#let CANDIDATES = (
  serif: (
    "Libertinus Serif", // embedded in Typst
    "NanumMyeongjo", // macOS, Linux (fonts-nanum), anywhere it is installed
    "AppleMyungjo", // macOS
    "Noto Serif CJK KR", // Linux (fonts-noto-cjk)
    "Noto Serif KR", // Google Fonts
    "Batang", // Windows (Korean supplemental fonts)
    "Malgun Gothic", // Windows, a sans face where Batang is missing
    "DejaVu Sans", // Linux (fonts-dejavu-core): symbols
    "Segoe UI Symbol", // Windows: symbols
    ARROWS,
  ),
  sans: (
    "Apple SD Gothic Neo", // macOS
    "NanumGothic", // macOS, Linux (fonts-nanum)
    "Noto Sans CJK KR", // Linux (fonts-noto-cjk)
    "Noto Sans KR", // Google Fonts
    "Malgun Gothic", // Windows
    "DejaVu Sans",
    "Segoe UI Symbol",
    ARROWS,
  ),
  emph: (
    "Libertinus Serif",
    "Apple SD Gothic Neo",
    "Noto Sans CJK KR",
    "Noto Sans KR",
    "Malgun Gothic",
    "DejaVu Sans",
    "Segoe UI Symbol",
    ARROWS,
  ),
  mono: (
    "D2Coding", // installed by hand (the release workflow does)
    "DejaVu Sans Mono", // embedded in Typst
    "Noto Sans Mono CJK KR", // Linux (fonts-noto-cjk)
    "Apple SD Gothic Neo", // macOS
    "Malgun Gothic", // Windows
    "Apple Symbols", // macOS
    "DejaVu Sans", // Linux
    "Segoe UI Symbol", // Windows
    "Apple Color Emoji", // macOS
    "Noto Color Emoji", // Linux (fonts-noto-color-emoji)
    "Segoe UI Emoji", // Windows
    ARROWS,
  ),
)

// The candidates that set Hangul. `--fonts auto` fails for a role that has
// none of them installed, unless [fonts] names an installed font for it.
#let HANGUL = (
  "NanumMyeongjo",
  "AppleMyungjo",
  "Noto Serif CJK KR",
  "Noto Serif KR",
  "Batang",
  "Malgun Gothic",
  "Apple SD Gothic Neo",
  "NanumGothic",
  "Noto Sans CJK KR",
  "Noto Sans KR",
  "D2Coding",
  "Noto Sans Mono CJK KR",
)

// Fixed sets, for builds that should not depend on what is installed. Each
// family of a set should be installed (or embedded in Typst, as Libertinus
// Serif, DejaVu Sans Mono and New Computer Modern Math are).
#let FONT-SETS = (
  macos: (
    serif: ("Libertinus Serif", "NanumMyeongjo", "AppleMyungjo", ARROWS),
    sans: ("Apple SD Gothic Neo", "NanumGothic", ARROWS),
    emph: ("Libertinus Serif", "Apple SD Gothic Neo", ARROWS),
    mono: (
      "D2Coding",
      "DejaVu Sans Mono",
      "Apple SD Gothic Neo",
      "Apple Symbols",
      "Apple Color Emoji",
      ARROWS,
    ),
  ),
  // For machines with the Noto CJK fonts (e.g. Linux).
  noto: (
    serif: ("Libertinus Serif", "Noto Serif CJK KR", ARROWS),
    sans: ("Noto Sans CJK KR", ARROWS),
    emph: ("Libertinus Serif", "Noto Sans CJK KR", ARROWS),
    mono: (
      "DejaVu Sans Mono",
      "Noto Sans Mono CJK KR",
      "Noto Color Emoji",
      ARROWS,
    ),
  ),
)

// What tools/sf_typst_build.py reads (`typst eval`).
#let FONT-CATALOG = (
  roles: ROLES,
  covers: COVERS.keys(),
  candidates: CANDIDATES,
  hangul: HANGUL,
  sets: FONT-SETS,
)

// A family as Typst's `text(font:)` takes it.
#let family(entry) = if type(entry) == dictionary {
  assert(
    entry.at("covers", default: none) in COVERS,
    message: "a family with `covers` takes one of: " + COVERS.keys().join(", "),
  )
  (name: entry.name, covers: COVERS.at(entry.covers))
} else { entry }

// The font set of this build (`--input sf-fonts=…`), and its chains.
#let font-set = sys.inputs.at("sf-fonts", default: "macos")
#let fonts = {
  assert(
    font-set == "auto" or font-set in FONT-SETS,
    message: "unknown font set '" + font-set + "'; known: auto, "
      + FONT-SETS.keys().join(", "),
  )
  ROLES
    .map(role => {
      let key = "sf-font-" + role
      let chain = if key in sys.inputs {
        json(bytes(sys.inputs.at(key)))
      } else {
        assert(
          font-set != "auto",
          message: "sf-fonts=auto takes the chain of every role from --input "
            + key + "=<JSON array> (tools/sf_typst_build.py gives them)",
        )
        FONT-SETS.at(font-set).at(role)
      }
      (role, chain.map(family))
    })
    .to-dict()
}

// --- The site ------------------------------------------------------------------

// The stylesheet's variables that each font of [fonts] sets: the text with
// the headings and the table of contents, and code.
#let SITE-FONT-VARIABLES = (
  text: ("--serif", "--sans"),
  code: ("--mono",),
)

// The fonts of the site: values of CSS's `font-family` from [fonts] of
// typst-press.toml, which tools/sf_typst_build.py checks before it passes
// them (`--input sf-site-text-font=…`, `sf-site-code-font=…`).
#let site-fonts = (
  SITE-FONT-VARIABLES
    .keys()
    .map(key => (key, sys.inputs.at("sf-site-" + key + "-font", default: "")))
    .filter(((key, value)) => value.trim() != "")
    .to-dict()
)

// The rules that the site's fonts add to its stylesheet ("" without them).
#let site-fonts-css = if site-fonts.len() == 0 { "" } else {
  let declarations = site-fonts
    .pairs()
    .map(((key, value)) => SITE-FONT-VARIABLES
      .at(key)
      .map(variable => "  " + variable + ": " + value.trim() + ";\n")
      .join())
    .join()
  (
    "\n/* The fonts that [fonts] of typst-press.toml names */\n:root {\n"
      + declarations
      + "}\n"
  )
}

// The site's stylesheet: the library's, then the rules of its fonts. Bytes,
// as `asset` takes them; without fonts, the library's file as it is.
#let site-stylesheet() = if site-fonts-css == "" {
  read(HTML-STYLESHEET-SOURCE, encoding: none)
} else {
  bytes(read(HTML-STYLESHEET-SOURCE) + site-fonts-css)
}
