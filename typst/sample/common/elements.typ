// The other elements of the book, shared by the editions of the sample.

#import "/lib/sf.typ": *
#show: chapter

= Imp: 간단한 명령형 프로그램 <lf-Imp>

이 장은 #link(<lf-Basics>)[앞 장]에서 정의한 #link(<lf-Basics-day>)[#tok("day")] 같은 이름을 장 너머에서 가리키는 링크, 그리고 책의 나머지 요소를 보여 줍니다. 다른 권의 장은 #xlink(<lf-Basics>)[Basics 장]처럼 씁니다. 합본에서는 링크가 되고(없는 레이블이면 빌드 오류), 권 하나만 빌드할 때 그 권에 없는 장이면 글자만 남습니다.

== 문법 <lf-Imp-syntax>

산술식과 불리언식의 구체적인 문법은 다음과 같습니다.

```bnf
a ::= nat
    | a "+" a
    | a "-" a
    | a "*" a ;
b ::= "true"
    | "false"
    | a "=" a
    | a "<=" a
    | "~" b
    | b "&&" b ("논리곱") ;
c ::= "skip"
    | _x ":=" a ("대입")
    | c ";" c
    | "..." ;
```

추론 규칙처럼 코드가 아닌 정형 텍스트는 `display`로 씁니다.

#display(centered: true, ```
           st =[ c1 ]=> st'    st' =[ c2 ]=> st''
           ---------------------------------------  (E_Seq)
                    st =[ c1 ; c2 ]=> st''
```)

#display(```
   x := 2;
   y := x + 1
```)

== 표와 그림 <lf-Imp-tables>

#figure(
  table(
    columns: 3,
    table.header[*명령*][*의미*][*예*],
    [`skip`], [아무것도 하지 않는다], [`skip`],
    [`x := a`], [대입], [`x := 2`],
    [`c1 ; c2`], [순차 실행], [`x := 1; y := 2`],
  ),
  caption: [Imp의 명령],
)

#diagram(width: 80%, image("/sample/figures/roadmap.svg", alt: "장 의존 관계도"))

== 인용과 참고 문헌 <lf-Imp-refs>

호어 논리의 원전은 #citation[Hoare (1969)][#anchor(<lf-Bib-Hoare-1969>)[C. A. R. Hoare. An Axiomatic Basis for Computer Programming. _Communications of the ACM_, 12(10), 1969.]]입니다. 각주 안의 #link(<lf-Bib-Hoare-1969>)[참고 문헌 항목]에는 앵커가 있어 링크할 수 있습니다.

#quote(block: true, attribution: [Tony Hoare])[
  There are two ways of constructing a software design.
]

/ 상태: 변수에서 값으로 가는 함수
/ 명령: 상태를 바꾸는 프로그램 조각

+ 첫째, 식을 정의합니다.
+ 둘째, 명령을 정의합니다.

== 코드의 여러 모양 <lf-Imp-code>

언어 표시가 없는 블록:

```
$ rocq compile -Q . LF Imp.v
```

OCaml 블록:

```ocaml
let rec fact n = if n = 0 then 1 else n * fact (n - 1)
```

백틱이 든 인라인 코드는 #raw("a`b")처럼, 링크가 걸린 인라인 코드는 #link(<lf-Basics-next_working_day>)[`next_working_day`]처럼 씁니다. 특수 문자는 \#, \$, \@, \<, \*, \_ 처럼 escape합니다. 한글 옆의 강조: _강조_은, 함수_형_, *굵게*는.
