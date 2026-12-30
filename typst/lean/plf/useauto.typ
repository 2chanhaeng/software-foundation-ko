// UseAuto: 이 판의 안내 장. 원래 시리즈의 UseAuto 장을 옮기지 않고, 그 장이 무엇이며 왜
// Lean 판에는 필요 없는지, 원래 장을 어디서 읽을 수 있는지 알립니다. 장 제목은 Coq 판과 함께
// 씁니다(/common/plf/useauto.typ). 본문은 이 판이 쓴 글입니다(MIT). 여기 적은 Lean 택틱은 모두
// 이 판이 쓰는 Lean(v4.37.1)의 코어에 있습니다.
#import "/lib/sf.typ": *
#import "/common/plf/useauto.typ": USEAUTO-TITLE
#show: chapter

= #USEAUTO-TITLE <plf-UseAuto>

원래 시리즈의 이 장은 Rocq에서 증명 자동화가 어떻게 동작하는지 설명합니다. Arthur Charguéraud가 썼습니다. 앞부분은 증명 탐색을 다룹니다. Rocq의 `auto`와 `eauto`, #link(<plf-LibTactics>)[LibTactics]의 `iauto`와 `jauto`가 논리곱, 논리합, 존재 양화, 부정, 등식을 어디까지 다루는지 보이고, 탐색 깊이와 백트래킹, 힌트 데이터베이스에 힌트를 더하는 법을 설명합니다. 이어서 원래 시리즈의 결정성, STLC의 보존과 진행, BigStep과 SmallStep, STLCRef, 서브타이핑 증명을 자동화로 짧게 다시 씁니다. 뒷부분은 결정 절차 `lia`, `ring`, `congruence`를 소개합니다.

이 판에는 이 장을 옮기지 않았습니다. 이 장이 설명하는 것은 Rocq의 `auto`가 탐색하는 방식과 Rocq의 힌트 데이터베이스, 그리고 LibTactics의 택틱이어서 Lean에는 그대로 옮길 수 없습니다. Lean의 자동화는 이 판의 1권에서 배웁니다. Auto 장은 `solve_by_elim`과 `grind`를, AltAuto 장은 택틱 조합자와 직접 만드는 택틱을, Automation 장은 `lia`와 `simp`를 다룹니다. 그러니 Lean 독자가 이 장을 따로 읽을 필요는 없습니다.

아래는 이 장이 다루는 것마다 Lean에서 비슷한 일을 하는 것입니다.

/ `auto`: `solve_by_elim`은 문맥의 가설과 대괄호 안에 준 보조정리를 거듭 적용하며 증명을 찾습니다(`solve_by_elim [L₁, L₂]`). 1권 Auto 장의 #xlink(<lf-Auto--1>)[`solve_by_elim` 택틱] 절에서 배웁니다.
/ `eauto`: `solve_by_elim`과 `apply`는 목표만 보고는 정할 수 없는 인자를 메타변수로 남겨 두었다가 나중에 정합니다. 존재 양화의 증거는 `exists`로 줄 수도 있습니다. 1권 Auto 장의 #xlink(<lf-Auto--3>)[메타변수와 지연된 인스턴스화] 절에서 배웁니다.
/ `iauto`, `jauto`: 논리곱, 논리합, 존재 양화가 섞인 가설을 풀어 목표를 증명하는 일은 `grind`나 `simp_all`이 합니다. 1권 Auto 장의 #xlink(<lf-Auto--5>)[등식 해결기: `grind` 택틱] 절에서 배웁니다.
/ 힌트 데이터베이스: Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로, 쓸 보조정리나 펼칠 정의는 `solve_by_elim [L]`, `simp [f]`, `grind [L]`처럼 택틱을 부를 때마다 적어 줍니다. 다만 `@[simp]`, `@[grind]` 같은 속성을 이용하면 어느 정도 대체할 수 있습니다. 늘 쓸 것은 속성으로 등록합니다. `simp`와 `grind`는 `@[simp]`, `@[grind]` 속성을 붙인 정리를 늘 쓰고, `attribute [local simp] L`이라고 쓰면 그 섹션 안에서만 씁니다. `solve_by_elim`은 `register_label_attr`로 선언한 속성을 붙인 정리들을 `solve_by_elim using 속성`으로 한꺼번에 씁니다. 1권 Automation 장의 #xlink(<lf-Automation--3>)[`simp` 택틱] 절과 이 권 Smallstep 장의 #link(<plf-Smallstep--5-5>)[`solve_by_elim`을 이용한 자동화] 절에서 배웁니다.
/ `Hint Extern`, `auto_star`: 자기만의 자동화 택틱은 `macro`로 만들고, `macro_rules`로 규칙을 덧붙입니다. 새로 덧붙인 규칙이 실패하면 앞서 정의한 규칙을 시도합니다. 택틱 이름 뒤에 `*`를 붙여 자동화를 부르는 LibTactics의 문법에는 `tac <;> try grind`처럼 조합자 `<;>`가 해당합니다. 1권 AltAuto 장의 #xlink(<lf-AltAuto--1-2>)[순차 조합자 `<;>`] 절과 #xlink(<lf-AltAuto--5-1>)[택틱 매크로] 절에서 배웁니다.
/ `info_auto`, `debug auto`: `show_term tac`은 택틱 `tac`이 만든 증명 항을 보여 주고, `simp?`는 `simp`가 쓴 정리를, `exact?`는 목표를 닫는 정리를 찾아 알려 줍니다. `show_term`은 1권 AltAuto 장의 #xlink(<lf-AltAuto--4-1>)[`solve_by_elim` 택틱] 절에, `exact?`는 UsingLean 장의 #xlink(<lf-UsingLean--2>)[표준 라이브러리에서 정리 찾기] 절에, `simp?`는 Automation 장의 #xlink(<lf-Automation--3>)[`simp` 택틱] 절에 나옵니다.
/ `lia`: Lean에도 `lia`가 있고, `omega`도 같은 종류의 목표를 증명합니다. 1권 Automation 장의 #xlink(<lf-Automation--1>)[`lia` 택틱] 절에서 배웁니다.
/ `ring`: `grind`는 `(a + b) * (a + b) = a * a + 2 * a * b + b * b`처럼 곱셈이 들어 있는 자연수와 정수의 등식도 증명합니다.
/ `congruence`: `grind`. 1권 Auto 장의 #xlink(<lf-Auto--5>)[등식 해결기: `grind` 택틱] 절에서 배웁니다.

원래 장이 궁금하다면 이 한국어판의 Coq(Rocq) 판 2권 _프로그래밍 언어 기초_에 있는 "UseAuto: Rocq 증명에서 자동화의 이론과 실제" 장을 읽거나, 원문 #link("https://softwarefoundations.cis.upenn.edu/plf-current/UseAuto.html")을 보세요.
