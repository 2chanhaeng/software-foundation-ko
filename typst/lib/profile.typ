// The language profile: what differs between the editions of a text that
// is otherwise shared (typst/common/). An edition is keyed by its proof
// assistant language (`coq`, `lean`, … — the name of its directory under
// typst/), passed by the build as `--input sf-lang=<key>`. Its profile is
// <edition>/profile.toml, where <edition> is typst/<key>/ (or the directory
// given by `--input sf-edition=/path`, e.g. /sample/coq):
//
//   key = "coq"
//   name = "Rocq"      # the language's name in running text
//   batchim = true     # whether the name ends in a final consonant (록)
//   rieul = false      # whether that consonant is ㄹ (으로/로)
//   code = "coq"       # the language of the edition's code blocks
//   [tokens]           # words of the language that shared text names
//   admitted = "Admitted"
//
// Nothing here knows the keys: a third edition only needs a directory with
// a profile.toml (and its snippets).

// The key of this build's edition, or none outside an edition build.
#let sf-lang = sys.inputs.at("sf-lang", default: none)

// The directory of this build's edition (absolute in the project root), or
// none.
#let edition-dir = sys.inputs.at(
  "sf-edition",
  default: if sf-lang == none { none } else { "/" + sf-lang },
)

// The profile of this build's edition, or none.
#let profile = if edition-dir == none { none } else {
  toml(edition-dir + "/profile.toml")
}

#if profile != none and sf-lang != none and profile.key != sf-lang {
  panic(
    edition-dir + "/profile.toml is the profile of '" + profile.key
      + "', but the build says sf-lang=" + sf-lang,
  )
}

#let need-profile(what) = {
  if profile == none {
    panic(
      what + " needs the edition's language: build with "
        + "`--input sf-lang=<key>` (tools/sf_typst_build.py does)",
    )
  }
}

// Content for some languages only: `#only("coq")[…]`, `#only("coq", "lean")[…]`.
#let only(..args) = {
  let (..keys, body) = args.pos()
  need-profile("only")
  if sf-lang in keys { body }
}

// Content for all languages but some: `#except("lean")[…]`.
#let except(..args) = {
  let (..keys, body) = args.pos()
  need-profile("except")
  if sf-lang not in keys { body }
}

// One of several contents by language:
// `#variant(coq: […], lean: […], default: […])`.
#let variant(..cases) = {
  need-profile("variant")
  let named = cases.named()
  if sf-lang in named { named.at(sf-lang) } else if "default" in named {
    named.default
  } else {
    panic("variant has no case for '" + sf-lang + "' and no default")
  }
}

// Korean particles whose form depends on the sound that ends the word
// before them: (after a final consonant, after a vowel). In the 으로
// families a final ㄹ counts as a vowel. tools/sfko/typst_share_inline.py
// holds the same table.
#let JOSA-FAMILIES = (
  ("은", "는"),
  ("이", "가"),
  ("을", "를"),
  ("과", "와"),
  ("으로", "로"),
  ("으로서", "로서"),
  ("으로써", "로써"),
  ("이나", "나"),
  ("이랑", "랑"),
  ("이에요", "예요"),
  ("아", "야"),
  ("이다", "다"),
  ("이고", "고"),
  ("이며", "며"),
  ("이면", "면"),
  ("이므로", "므로"),
  ("이지만", "지만"),
  ("이거나", "거나"),
  ("이라", "라"),
  ("이라고", "라고"),
  ("이라는", "라는"),
  ("이든", "든"),
)

// The particle `josa` (either form, e.g. "은" or "는") as it goes after a
// word with the given final sound; `batchim: none` keeps it as written.
#let josa-for(josa, batchim: true, rieul: false) = {
  let family = JOSA-FAMILIES.find(f => josa in f)
  if family == none or batchim == none { return josa }
  let (consonant, vowel) = family
  if batchim and not (rieul and consonant.starts-with("으로")) { consonant } else { vowel }
}

// The language's name, with a particle if given: `#langname()`,
// `#langname("은")`. A profile without `batchim` keeps the particle as
// written (an edition whose words the shared text is written in).
#let langname(..args) = {
  need-profile("langname")
  let josa = args.pos().at(0, default: "")
  profile.name + josa-for(
    josa,
    batchim: profile.at("batchim", default: none),
    rieul: profile.at("rieul", default: false),
  )
}

// A token of the language as inline code: `#tok("admitted")`.
#let tok(key) = {
  need-profile("tok")
  let tokens = profile.at("tokens", default: (:))
  if key not in tokens {
    panic("the profile of '" + sf-lang + "' has no token '" + key + "'")
  }
  raw(tokens.at(key), lang: profile.at("code", default: none))
}

// A snippet of the edition: <edition>/snippets/<path>.typ, included. Shared
// text names a piece of code (or anything else that differs) by its path,
// and each edition supplies its own.
#let snippet(path) = {
  need-profile("snippet")
  include edition-dir + "/snippets/" + path + ".typ"
}
