# Typst HTML 출력 조사 (Typst 0.15.1)

이 문서는 Typst 0.15.1의 실험 기능인 HTML 출력(`--features html --format html`)과 묶음
출력(`--features html,bundle --format bundle`)이 이 책에 필요한 기능마다 어떻게 동작하는지
**직접 컴파일해서** 확인한 결과입니다. 포크를 고치거나 업스트림에 보고할 때 쓰도록 재현
코드와 정확한 경고 문구를 함께 적습니다. 라이브러리(`typst/lib/`)가 이미 피해 간 것과 아직
남은 문제를 [나눠서](#우회한-것과-남은-문제) 정리했습니다.

재현: 아래 원고 조각을 `x.typ`로 저장하고

```sh
typst compile --features html --format html x.typ x.html
```

그림·참고 문헌 예는 `--root`와 파일(`/img.svg`, `/refs.bib`)이 있어야 합니다. 결과 열은
`<body>` 안쪽만 옮겼습니다.

## 언제나 나오는 경고

HTML 출력은 내용과 관계없이 늘 이 경고를 냅니다.

```
warning: html export is under active development and incomplete
 = hint: its behaviour may change at any time
 = hint: do not rely on this feature for production use cases
 = hint: see https://github.com/typst/typst/issues/5512 for more information
```

묶음 출력은 이것을 하나 더 냅니다.

```
warning: bundle export is experimental
 = hint: its behaviour may change at any time
 = hint: do not rely on this feature for production use cases
```

이 책의 두 판과 견본은 HTML·묶음 출력에서 **이 경고 말고는 경고가 없습니다**(라이브러리가
아래의 무시되는 요소를 HTML에서 쓰지 않음).

## 판정 기호

| 기호 | 뜻 |
|---|---|
| ✅ | 됨 (그대로 쓸 만함) |
| ⚠️ | 경고와 함께 무시됨 (`warning: X was ignored during HTML export`) |
| 🔇 | 경고 없이 사라짐 |
| ❌ | 틀린 출력 또는 오류 |
| 🧩 | `html.elem`으로 직접 만들어야 함 (라이브러리가 그렇게 함) |
| ⛔ | 불가능 (Typst에 방법이 없음) |

## 기능별 결과

### 문서와 제목

| 기능 | 원고 | HTML | 판정 |
|---|---|---|---|
| 문서 언어 | `#set text(lang: "ko", region: "KR")` | `<html lang="ko-KR">` | ✅ |
| 문서 제목 | `#set document(title: [T])` | `<title>T</title>` | ✅ |
| `<head>`에 더 넣기 (CSS, meta) | — | 방법 없음. 문서 전체를 `html.elem("html")[#html.elem("head")[…]#html.elem("body")[…]]`로 직접 만들면 되지만, 그러면 Typst가 넣는 `<meta>`·`<title>`·`lang`과 각주 처리를 잃음 | ⛔ (우회: 본문 첫머리의 `<link rel="stylesheet">`, 표준상 body-ok) |
| 제목 | `= Title` / `== Sub` | `<h2>Title</h2><h3>Sub</h3>` — 1수준이 `h2` (`h1`은 `title()` 몫) | ✅ (설계) |
| 문서 제목 요소 | `#title()` | `<h1>T</h1>` | ✅ |
| 번호 붙은 제목 | `#set heading(numbering: "1.1")` | `<h2>1 Title</h2>` 번호가 글자로 섞임(목차에서는 `<span class="prefix">`) | ✅ (스타일 어려움) |
| 레이블 단 제목, 링크 없음 | `= Title <t>` | `<h2>Title</h2>` — **id가 없음** | ❌ (🧩로 우회) |
| 레이블 단 제목, 링크 있음 | `= Title <t>` + `#link(<t>)[go]` | `<h2 id="t">` | ✅ |
| `.`이 든 레이블 | `= Title <a.b>` + `#link(<a.b>)[go]` | `<h2 id="loc-1">`, `href="#loc-1"` — 레이블 대신 자동 id | ❌ (레이블 규칙으로 피함) |
| `:`이 든 레이블 | `<a:b>` | 위와 같음 (`loc-1`) | ❌ (피함) |
| 자동 id와 겹치는 레이블 | `#footnote[x] = T <loc-1>` + `#link(<loc-1>)[go]` | 레이블은 `loc-1`, 각주는 `loc-2`·`loc-3` — 이 경우엔 피해 갔음. 그래도 `loc-` 레이블은 쓰지 않기로 함 | ✅ |
| `@` 참조 (번호 있는 제목) | `#set text(lang: "ko")` … `@t` | `<a href="#t">Section 1</a>` — **한국어에서도 영어 "Section"** (그림은 "그림 1"로 옳음) | ❌ (원고에서 `@` 안 씀) |
| `@` 참조 (번호 없는 제목) | `= Title <t>` + `@t` | `error: cannot reference heading without numbering` | ❌ (PDF와 같음) |
| 목차 | `#set text(lang: "ko")` `#outline()` | `<nav role="doc-toc"><h2>차 례</h2><ol style="list-style-type: none">…` — 제목이 "차 례"(띄어 씀), `style` 속성 직접 박힘 | ✅ (라이브러리는 "차례") |
| 목차 항목의 번호 | 번호 있는 제목 | `<a href="#loc-1"><span class="prefix">1</span> A</a>` | ✅ |

### 글자와 문단

| 기능 | 원고 | HTML | 판정 |
|---|---|---|---|
| 강조·굵게 | `*s* _e_` | `<strong>`, `<em>` | ✅ |
| 한글 옆 강조 | `_강조_은 함수_형_` | `<em>강조</em>은 함수<em>형</em>` | ✅ |
| 작은 대문자·밑줄·윗줄 | `#smallcaps[…]` `#underline[…]` `#overline[…]` | `<span style="font-variant-caps: small-caps">`, `text-decoration` | ✅ |
| 취소선·형광펜·위첨자·아래첨자 | `#strike` `#highlight` `#super` `#sub` | `<s>`, `<mark>`, `<sup>`, `<sub>` | ✅ |
| 글자색·굵기·크기·글꼴 | `#text(fill: red)[…]` `#text(weight: "bold")` `#text(size: 2em)` `#text(font: …)` | 글자만 남음 (`<p>red bold big mono</p>`) | 🔇 |
| 부분 언어 | `#text(lang: "en")[English]` | `lang` 속성 없음 | 🔇 |
| 첫 줄 들여쓰기·양쪽 맞춤 | `#set par(first-line-indent: 1em, justify: true)` | `<p>A</p><p>B</p>` | 🔇 |
| 강제 줄바꿈 | `a \ b` | `<p>a<br>b</p>` | ✅ |
| 스마트 따옴표 | `"q" 'q'` | `“q” ‘q’` (라이브러리는 끔) | ✅ |
| 약물 | `a~b -- --- ... -?` | 줄 안 바뀌는 공백, –, —, …, 줄임 하이픈 | ✅ |
| 끝 공백 | `-?` 앞 공백 등 | `<span style="white-space: pre-wrap">&#x20;</span>` 같은 군더더기 | ❌ (작음) |
| 외부 링크 | `#link("https://…")[ex]` | `<a href="https://…">` | ✅ |
| 문단 하나뿐인 요소 | `#html.elem("div")[one]` | `<div>one</div>` (`<p>` 없음). 문단이 둘이면 `<div><p>one</p><p>two</p></div>` | ✅ (일관성 없음 주의) |

### 목록·인용·각주·표·그림

| 기능 | 원고 | HTML | 판정 |
|---|---|---|---|
| 목록 | `- a` | `<ul><li>` | ✅ |
| 번호 목록 | `+ one`, `#enum(start: 3)` | `<ol>`, `<ol start="3">` | ✅ |
| 정의 목록 | `/ t: d` | `<dl><dt>t</dt><dd>d</dd></dl>` | ✅ |
| 목록 항목 속 여러 문단 | `- a` / 빈 줄 / `  b` | `<li><p>a</p><p>b</p></li>` | ✅ |
| 인용 블록 | `#quote(block: true, attribution: [A])[Q]` | `<blockquote>Q</blockquote><p>— A</p>` — 출처가 **인용 밖의 문단** | ❌ (작음) |
| 인라인 인용 | `#quote[Q]` | `“Q”` | ✅ |
| 각주 | `a#footnote[note]` | `<sup id="loc-1" role="doc-noteref"><a href="#loc-3">1</a></sup>` + 문서 끝 `<section role="doc-endnotes">` | ✅ |
| 표 | `#table(columns: 2, table.header[H1][H2], [a], [b])` | `<table><thead><tr><th>…</th></tr></thead><tbody>…` | ✅ |
| 칸 합치기 | `table.cell(colspan: 2)`, `rowspan` | `colspan="2"`, `rowspan="2"` | ✅ |
| 표 모양 | `stroke`, `align`, `fill` | 사라짐 | 🔇 |
| 그림(그림 파일) | `#figure(image("/img.svg", width: 50%), caption: [Cap])` | `<figure><img src="data:image/svg+xml;base64,…" width="10" height="10" style="display: block; width: 50%"><figcaption>Figure 1: Cap</figcaption>` (한국어면 "그림 1:") | ✅ |
| 그림 파일 위치 | `image(…)` | **언제나 base64 data URI로 박음.** 따로 둔 파일을 가리키게 할 방법 없음(묶음 출력에서도) | ❌ (용량·캐시) |
| 대체 글 | `image(…, alt: "…")` | `alt="…"` | ✅ |
| 표 그림 | `#figure(table(…), caption: […])` | `<figure><table>…</table><figcaption>Table 1: T</figcaption>` | ✅ |
| 참고 문헌 | `#cite(<a>)` + `#bibliography("/refs.bib")` | `<a role="doc-biblioref">[1]</a>`, `<section role="doc-bibliography">` | ✅ |
| 한국어 참고 문헌 | `#set text(lang: "ko")` 위와 같이 | "Z. Manna **와/과** R. Waldinger" — CSL 한국어 접속 조사가 풀리지 않음 | ❌ (PDF도 같음. 원고는 `#citation` 사용) |

### 코드

| 기능 | 원고 | HTML | 판정 |
|---|---|---|---|
| 코드 블록 | ```` ```coq ```` (구문 정의 없음) | `<pre><code data-lang="coq">Definition x := 1.</code></pre>` — 클래스 없이 `data-lang` | ✅ |
| 강조되는 코드 블록 | ```` ```ocaml ```` 또는 `set raw(syntaxes: …)` | `<span style="color: #d73948">let</span>` — **색을 `style` 속성으로 박음**(클래스 없음, CSS로 바꿀 수 없음) | ❌ (🧩: 라이브러리는 `pre.language-X`에 글만) |
| 언어 없는 블록 | ```` ``` ```` | `<pre><code>plain</code></pre>` | ✅ |
| 인라인 코드 | `` `code` ``, ```` ```coq Check x.``` ```` | `<code>`, `<code data-lang="coq">` | ✅ |
| 줄바꿈 든 인라인 코드 | `#raw("a\nb")` | `<code>a<br>b</code>` | ✅ |
| 값 표시 | `#context measure[abc].width` | `<code data-lang="typc"><span style="color: #b60157">15.27pt</span></code>` | ✅ (참고) |
| 코드 속 링크·앵커 | (Typst에 없는 기능) | — | 🧩 `html.elem("pre")` 안에 `link`와 `html.elem("span", attrs: (id: …))` |
| `html.elem("pre")`의 공백 | `#html.elem("pre", "  a\n\n  b  ")` | `<pre>  a⏎⏎  b  </pre>` 그대로 | ✅ |

### 쪽·배치 (PDF 전용 요소)

**주의: "ignored"라는 경고와 달리 `align`, `grid`, `pad`, `columns`, `place`, `scale`,
`rotate`, `move`, `rect`, `line`은 요소만이 아니라 그 안의 내용까지 버립니다.**
`before` / `#align(center)[centred text]` / `#pad(x: 1em)[padded]` / `after`의 결과는
`<p>before</p><p>after</p>`입니다. 원고가 이런 요소로 글을 감싸면 HTML에서 글이 사라집니다.

| 기능 | 원고 | 경고 | 판정 |
|---|---|---|---|
| 쪽 설정 | `#set page(width: 10cm)` | `warning: page set rule was ignored during HTML export` | ⚠️ (라이브러리는 PDF에서만 `set page`) |
| 쪽 나눔 | `#pagebreak()` | `warning: pagebreak was ignored during HTML export` | ⚠️ (PDF에서만) |
| 정렬 | `#align(center)[c]` | `warning: align was ignored during HTML export` (내용도 사라짐) | ⚠️ |
| 격자 | `#grid(columns: 2, [a], [b])` | `warning: grid was ignored during HTML export` (내용도 사라짐) | ⚠️ |
| 간격 | `#h(1em)`, `#v(1em)` | `warning: h was ignored during HTML export`, `warning: v was ignored during HTML export` | ⚠️ |
| 선·사각형 | `#line(…)`, `#rect[r]` | `warning: line was ignored …`, `warning: rect was ignored …` (내용도 사라짐) | ⚠️ |
| 단 | `#columns(2)[…]` | `warning: columns was ignored …` (내용도 사라짐) | ⚠️ |
| 띄워 놓기 | `#place(top + right)[p]` | `warning: place was ignored …` (내용도 사라짐) | ⚠️ |
| 여백 | `#pad(x: 1em)[p]` | `warning: pad was ignored …` (내용도 사라짐) | ⚠️ |
| 변형 | `#scale`, `#rotate`, `#move` | `warning: scale was ignored …` 등 (내용도 사라짐) | ⚠️ |
| 숨김·반복 | `#hide[h]`, `#repeat[.]` | `warning: hide was ignored …`, `warning: repeat was ignored …` | ⚠️ |
| 크기 재기 | `#layout(size => …)` | `warning: layout was ignored during HTML export` | ⚠️ (라이브러리는 PDF에서만) |
| `measure` | `#context measure[abc]` | 경고 없이 PDF 기준 값 | ✅ |
| 블록·상자 | `#block(fill: gray, inset: 4pt)[b]`, `#box(stroke: 1pt)[x]` | `<div>b</div>`, `<span style="display: inline-block">x</span>` — 모양은 사라짐 | 🔇 |
| 쪽 번호 | `#context counter(page).display()` | `1` | ✅ (의미 없음) |
| 그림으로 굳히기 | `#html.frame(rect(…))` | 인라인 `<svg …>` | ✅ |

### 수식

| 기능 | 원고 | HTML | 판정 |
|---|---|---|---|
| 인라인 수식 | `$x^2$` | `<math><msup>…</msup></math>` + `<head>`에 큰 `<style>` | ✅ |
| 블록 수식 | `$ sum_(i=1)^n i $` | `<math display="block">…` | ✅ |

### `html.elem`

| 기능 | 원고 | HTML | 판정 |
|---|---|---|---|
| 요소와 속성 | `#html.elem("div", attrs: (class: "x", "data-k": "v"))[d]` | 그대로 | ✅ |
| 불리언 속성 | `attrs: (hidden: true)` | `error: expected string, found boolean` (`hidden: ""`로 써야 함) | ❌ (작음) |
| 레이블 | `#html.elem("span")[x] <lbl>` + 링크 | `<span id="lbl">` | ✅ |
| 레이블, 링크 없음 | `#html.elem("span")[x] <lbl>` | id 없음 → `attrs: (id: …)`를 직접 줌 | 🧩 |
| 메타데이터 레이블 | `#metadata(none) <m>` + 링크 | `<span id="m"></span>` | ✅ |
| 중첩 검사 | `#html.elem("p")[- item]` | `<p><ul><li>item</li></ul></p>` — **잘못된 HTML을 그대로 냄** | ❌ |
| `<link>` 요소 | `#html.elem("link", attrs: (rel: "stylesheet", href: "x.css"))` | 본문에 `<link …>` | ✅ (우회에 씀) |
| 요소 안의 제목·각주 | `#html.elem("section")[= In]`, `#html.elem("div")[a#footnote[n]]` | `<section><h2>`, 각주는 문서 끝 | ✅ |

## 묶음 출력 (bundle)

`#document("lf/Basics.html", title: […])[…]`로 문서 여럿을 한 번에 냅니다. 라이브러리는
`index.html`(판), `lf/index.html`(권), `lf/Basics.html`(장)을 만듭니다(권 하나만 빌드하면
`index.html`, `Basics.html`).

| 확인한 것 | 결과 | 판정 |
|---|---|---|
| 문서 사이 링크 | `<a href="sub/b.html#b">`, `<a href="../a.html#a">` — 상대 경로로 바르게 바뀜 | ✅ |
| 레이블 범위 | 묶음 전체에서 하나 (다른 문서의 레이블을 바로 가리킴) | ✅ |
| 목차 | 묶음 전체의 제목을 모아 각 문서로 링크 | ✅ |
| PDF 문서 끼우기 | `#document("a.pdf")[…]` 가능, 링크는 `a.pdf#p` | ✅ |
| 자산 | `#asset("sf.css", read(…, encoding: none))` | ✅ (라이브러리가 CSS를 이렇게 냄) |
| 그림 | 문서 안 `image`는 여전히 data URI. 자산으로 빼서 가리키게 할 수 없음 | ❌ |
| 맨 위의 글 | `Top text` + `#document(…)` | `error: text is not allowed at the top-level in bundle export` (set·show 규칙, 카운터·상태 갱신, `metadata`는 됨) | ✅ (설계) |
| 같은 경로 두 번 | `#document("a.html")` + `#asset("a.html", …)` | ``error: path `a.html` occurs multiple times in the bundle`` | ✅ |
| 묶음 밖의 `document` | HTML 출력에서 `#document("a.html")[x]` | `error: constructing a document is only supported in the bundle target` | ✅ |
| `title:` 없는 문서 | `#document("b.html")[…]` | `<title>` 없음 | ❌ (작음, 라이브러리는 늘 줌) |
| 각주 번호 | 문서마다 다시 세지 **않음** (둘째 문서의 첫 각주가 2) | ❌ (🧩: 장마다 `counter(footnote).update(0)`) |
| 그림·표 번호 | 문서를 건너 이어 셈 | ✅ (책에는 맞음) |
| 자동 id | `loc-1`부터 문서마다 새로 셈 | ✅ |
| `target()` | 묶음 맨 위에서는 `"bundle"`, `document` 안에서는 `"html"` | ✅ (설계). 그래서 "지금 묶음인가"는 맨 위에서 알아내 넘겨야 함 |

## 성능 (이 맥, 실측)

| 대상 | PDF | HTML 파일 하나 | 묶음 |
|---|---|---|---|
| Coq 판 7권 합본 (4,547쪽, 링크 코드 블록 4,700여 개) | 89–108 s, 107 MB (태그 포함) / 73 s, 41 MB (`--no-pdf-tags`) | 19 s | 42–45 s |
| Coq 판 1권(lf, 874쪽) | 10–12 s, 17 MB (태그 없이 6.8 MB) | 2.3 s | 8 s |
| Lean 판 3권 합본 (1,585쪽) | 5–10 s, 12 MB | 2.4–3.1 s | 6.4–6.8 s |

PDF 크기의 대부분은 코드 링크(주석 객체)와 접근성 태그입니다. `--no-pdf-tags`로 줄일 수
있습니다(빌드 스크립트 옵션).

## 우회한 것과 남은 문제

### 라이브러리가 우회한 것

1. **링크 없는 레이블에 id가 없음** → 제목은 `show heading`에서 `html.elem("hN", attrs: (id: …))`로,
   본문 앵커·코드 정의 앵커는 `html.elem("span", attrs: (id: …))`로 id를 직접 씀.
2. **`.`·`:`이 든 레이블이 `loc-N`이 됨** → 레이블 규칙을 `<권-태그>`, `A–Z a–z 0–9 _ -`로 제한.
3. **코드 강조가 `style` 속성의 색** → HTML에서는 강조를 버리고 `<pre class="language-coq">`에 글만
   (링크 블록은 글 + `<a>` + `<span id>`).
4. **코드 속 링크·앵커가 없음** → 링크 표(TSV)와 배치 알고리즘을 라이브러리에 구현.
5. **`<head>`를 못 건드림** → 본문 맨 앞에 `<link rel="stylesheet">`(표준상 body-ok), 묶음은
   CSS를 자산으로.
6. **책 요소(연습문제·퀴즈·해답·접는 상자·BNF·디스플레이)** → `html.elem`으로 Verso와 같은
   요소·클래스를 냄. `details`/`summary`도 직접.
7. **쪽 관련 요소 경고** → `set page`, `pagebreak`, `layout`, `align`, `v`/`h` 등은
   `context`에서 `target()`을 보고 PDF에서만 씀. 결과: 두 판 전체가 HTML에서 경고 0개(늘 나오는
   실험 경고 제외).
8. **묶음의 각주 번호가 이어짐** → 장마다 다시 셈. 반대로 HTML 파일 하나에서는 각주가 문서 끝
   한 목록에 모이므로 다시 세지 않음.
9. **목차 제목 "차 례"** → `outline(title: "차례")`.
10. **`@` 참조의 영어 "Section"** → 원고는 `@`를 쓰지 않고 `#link(<…>)[글]`.
11. **합본 표지의 차례 제목이 `h3`** → 합본은 `heading.offset`이 1이라 `outline`의 제목이 2수준(`h3`)이
    됨. 표지의 차례만 HTML에서 `set heading(offset: 0)`으로 `h2`(PDF는 그대로).
12. **글이 아닌 것이 글에 섞이면 안 됨**(EPUB·Markdown 등 글로 읽는 도구) → 저자 이름 사이의 ", "는
    CSS `::before`가 아니라 글로, 접힌 해답의 " 보기"는 글이 아니라 `data-label`과 CSS `content:
    attr(data-label)`로, `diagram`의 폭은 `style`뿐 아니라 클래스(`diagram-width-28em`)로도.
13. **바깥 주소의 `<` `>`**(Rocq 표준 라이브러리 링크의 조각) → 링크 표를 읽을 때 퍼센트 부호화
    (`code.typ`의 `url-encode`). Typst는 `link()`의 주소를 그대로 `href`에 씀.

### 아직 남은 문제 (포크·업스트림 후보)

| 문제 | 영향 | 비고 |
|---|---|---|
| 무시되는 배치 요소(`align`, `grid`, `pad`, `columns`, `place`, 변형, `rect`)가 **내용까지** 버림 | 글이 조용히 사라짐 (경고는 "ignored") | 내용은 남기고 감싸기만 버리는 것이 기대 동작. 라이브러리는 HTML에서 이것들을 쓰지 않음 |
| 그림이 늘 base64 data URI | 큰 SVG가 HTML마다 박힘, 캐시 안 됨, EPUB 변환 시 Pandoc이 다시 파일로 뺌 | `image`가 묶음의 자산 경로를 가리키게 하는 옵션이 필요 |
| 레이블에 `.`·`:`이 있으면 id를 버림 | Verso id(`Day.monday` 꼴)를 그대로 못 씀 | HTML id로 유효한 글자이므로 버릴 이유 없음 |
| 링크 없는 레이블의 id 생략 | 바깥에서 들어오는 링크(`…#lf-Basics-lab22`)가 깨짐 | 우회 중. 옵션으로 늘 쓰게 하면 좋음 |
| 구문 강조가 인라인 `style` | CSS 테마·다크 모드 불가 | `class`로 내는 옵션 |
| `<head>` 확장 불가 | CSS·`<meta>`·`<link rel=icon>`·스크립트를 머리에 못 넣음 | 우회 중 |
| `text(fill/weight/size/font)`, `par(first-line-indent)`, 표 `stroke`/`align`/`fill`, `block`/`box` 모양이 경고 없이 사라짐 | 원고가 의도한 모양이 HTML에서 조용히 사라짐 | 적어도 경고, 가능하면 `style` |
| `text(lang:)`이 `lang` 속성이 되지 않음 | 섞인 영어 문장의 하이픈·발음 | — |
| `quote(attribution:)`이 인용 밖의 `<p>` | 의미 구조 | `<figure><blockquote>…<figcaption>` 꼴이 표준적 |
| 한국어 `@` 참조가 "Section" | PDF·HTML 공통 | 번역 누락으로 보임 |
| 한국어 CSL의 "와/과" | PDF·HTML 공통 | hayagriva/CSL 쪽 |
| `html.elem` 중첩 검사 없음 (`<p><ul>`) | 잘못된 HTML | — |
| `html.elem` 불리언 속성 | `hidden: true` 오류 | — |
| 끝 공백의 `<span style="white-space: pre-wrap">` | 군더더기 | — |
| 묶음의 각주 번호 이어짐 | 우회 중 | 문서마다 다시 세는 것이 자연스러움 |

## Pandoc으로 EPUB·Markdown (Pandoc 3.15)

견본(`_typst/sample/coq/book.html`, `site/`)으로 시험했습니다.

```sh
pandoc -f html _typst/sample/coq/book.html -o book.epub --split-level=2 \
  --epub-cover-image=cover.png --css _typst/sample/coq/sf.css
pandoc -f html -t gfm _typst/sample/coq/book.html -o book.md
```

| 항목 | EPUB | GFM | 판정 |
|---|---|---|---|
| 메타데이터 | `<title>` → `dc:title`, `lang="ko-KR"` → `dc:language` | — | ✅ |
| 표지 | `--epub-cover-image`(PNG)로 됨 | — | ✅ |
| 장 나누기 | 장이 `h2`라 기본(`h1`에서 나눔)이면 한 파일에 몰림 → `--split-level=2` 필요 | — | ✅ (옵션) |
| 본문 링크·id (파일 하나 입력) | 장을 나눈 뒤에도 `ch004.xhtml#lf-Basics-day`로 바르게 고침 | `[day](#lf-Basics-day)`, `<span id>` 유지 | ✅ |
| **여러 파일 입력(묶음)** | `Basics.html#lf-Basics` 같은 파일 사이 링크를 고치지 않음 → 깨짐 | 같음 | ❌ (파일 하나 출력을 입력으로 써야 함) |
| **링크 코드 블록 `<pre class="language-coq">…<a>…</pre>`** | Pandoc은 `<pre><code>`만 코드 블록으로 읽음. `<code>` 없는 `<pre>`는 **보통 문단**이 됨(공백은 NBSP, 줄은 `<br>`, 고정폭 사라짐). 링크·id는 남음 | 문단 + `\` 줄바꿈, `<span id>` | ❌ |
| `<pre><code class="language-coq">` (링크 포함) | 코드 블록이 되지만 **링크·id가 사라짐**(Pandoc 코드 블록은 글만) | ```` ```coq ```` | ❌ (Pandoc 모델의 한계) |
| `<details>`/`<summary>` | 요소가 사라지고 안의 글만 남음(`+raw_html`이면 원시 HTML로 남음) | 같음 | ❌ |
| 연습문제·퀴즈 등 `div.class` | `Div` 클래스로 남음(EPUB은 `<div class>`) | `<div class="sf-exercise …">` 원시 HTML | ✅ |
| BNF 표 | 표로 남음 | 파이프 표 | ✅ |
| 표 (`thead`) | ✅ | 파이프 표 | ✅ |
| 각주 | EPUB 각주로 | GFM 각주 | ✅ |
| 그림 (data URI) | 파일(`media/file0.svg`)로 빼냄 | data URI 그대로 | ✅ |

결론: Pandoc은 **글·제목·표·각주·그림·메타데이터·표지**에는 충분하지만, 이 책의 핵심인
**링크 달린 코드**를 EPUB·Markdown 어느 쪽에서도 보존하지 못합니다(`<pre>`만이면 코드
모양을 잃고, `<pre><code>`면 링크를 잃음). 묶음 입력의 파일 사이 링크도 고치지 않습니다.
따라서 EPUB은 verso-press의 로직을 옮긴 전용 변환기(Typst 묶음 HTML → XHTML + OPF)로
만드는 편이 맞고, Markdown은 링크 코드를 원시 `<pre>`로 두거나 링크를 버리는 정책을 정해야
합니다.
