// Where the chapters of a volume come from, for its license chapter: those
// this edition ported to Lean from Software Foundations (the series written
// in Coq/Rocq; MIT), those translated from Software Foundations in Lean
// (Apache License 2.0), and the notice chapters this edition wrote in the
// place of chapters of the original it does not port (MIT). A volume's
// license chapter calls `ported-chapters("lf")`, `upstream-chapters("lf")`
// and `notice-chapters("plf")`: the lists are read from the volume's chapter
// table (`modules.toml`: entries with `ported-from`, entries with
// `upstream`, and entries with `notice-of`), so a chapter that
// lean/tools/integrate.py adds is listed without more ado.
#import "/lib/sf.typ": *

// The volumes of Software Foundations the ported chapters come from (as the
// Coq edition's colophons name them).
#let ORIGINALS = (
  lf: [_Logical Foundations_ (Version 7.1)],
  plf: [_Programming Language Foundations_ (Version 7.1)],
  vfa: [_Verified Functional Algorithms_ (Version 2.1)],
  qc: [_QuickChick: Property-Based Testing in Rocq_ (Version 2.1)],
  slf: [_Separation Logic Foundations_ (Version 3.1)],
  secf: [_Security Foundations_ (Version 1.2)],
)

// The volumes of Software Foundations in Lean the translated chapters come
// from (its version 0.1.0).
#let UPSTREAMS = (
  lf: [_Logical Foundations_],
  hl: [_Hoare Logic_],
  ts: [_Type Systems_],
)

// The licence of Software Foundations, with its copyright notice, as the
// Coq edition's colophons give it.
#let MIT-NOTICE = ```
Copyright (c) 2026

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in
all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
THE SOFTWARE.
```

// The kinds of entries of a volume's chapter table: chapters with Lean code,
// chapters of prose only, and notice chapters.
#let KINDS = ("chapters", "prose", "notice")

// The entries of a volume's chapter table that satisfy `keep`, in the
// volume's order (`#include` lines of its volume.typ).
#let entries(vol, keep) = {
  let table = toml("/lean/" + vol + "/modules.toml")
  let volume = read("/lean/" + vol + "/volume.typ")
  let place(entry) = volume.position("#include \"" + entry.file + "\"")
  KINDS
    .map(kind => table.at(kind, default: (:)).pairs())
    .join()
    .filter(((_, entry)) => keep(entry))
    .sorted(key: ((_, entry)) => place(entry))
}

// The ported chapters of a volume, as a list (with where each comes from).
// A chapter that also has `upstream` holds passages of Software Foundations
// in Lean as well (the volume's preface).
#let ported-chapters(vol) = {
  let ported = entries(vol, entry => "ported-from" in entry)
  if ported.len() == 0 {
    [이 권에는 아직 그런 장이 없습니다.]
  } else {
    list(..ported.map(((name, entry)) => {
      let original = entry.at("ported-from").split("/").first()
      let code = if "imports" in entry { [] } else { [ (Lean 코드가 없는 장)] }
      let mixed = if "upstream" in entry { [. 몇몇 절은 Software Foundations in Lean의 #UPSTREAMS.at(entry.upstream) 가운데 #name 장에서 왔습니다] } else { [] }
      [#link(label(vol + "-" + name))[#name]: 원래 시리즈의 #ORIGINALS.at(original) 가운데 #name 장#code#mixed]
    }))
  }
}

// The chapters of a volume translated from Software Foundations in Lean, as
// a list (with the volume of Software Foundations in Lean each comes from).
#let upstream-chapters(vol) = {
  let translated = entries(vol, entry => "upstream" in entry)
  list(..translated.map(((name, entry)) => {
    let code = if "imports" in entry { [] } else { [ (Lean 코드가 없는 장)] }
    let part = if "ported-from" in entry { [의 몇몇 절] } else { [] }
    [#link(label(vol + "-" + name))[#name]#part: 원문의 #UPSTREAMS.at(entry.upstream) 가운데 #name 장#code]
  }))
}

// The notice chapters of a volume, as a list (with the chapter of Software
// Foundations each stands for).
#let notice-chapters(vol) = {
  let notices = entries(vol, entry => "notice-of" in entry)
  list(..notices.map(((name, entry)) => {
    let original = entry.at("notice-of").split("/").first()
    [#link(label(vol + "-" + name))[#name]: 원래 시리즈의 #ORIGINALS.at(original) 가운데 #name 장을 옮기지 않은 까닭을 알리는 장]
  }))
}
