// UseTactics: 이 판의 안내 장. 원래 시리즈의 UseTactics 장을 옮기지 않고, 그 장이 무엇이며
// 왜 Lean 판에는 필요 없는지, 원래 장을 어디서 읽을 수 있는지 알립니다. 장 제목은 Coq 판과 함께
// 씁니다(/common/plf/usetactics.typ). 본문은 이 판이 쓴 글입니다(MIT). 여기 적은 Lean 택틱은
// 모두 이 판이 쓰는 Lean(v4.37.1)의 코어에 있습니다.
#import "/lib/sf.typ": *
#import "/common/plf/usetactics.typ": USETACTICS-TITLE
#show: chapter

= #USETACTICS-TITLE <plf-UseTactics>

원래 시리즈의 이 장은 #link(<plf-LibTactics>)[LibTactics] 라이브러리에서 가장 쓸모 있는 택틱들을 소개하는 입문서입니다. Arthur Charguéraud가 썼으며, 예제는 원래 시리즈의 Imp, Equiv, Stlc, References, Sub 같은 장에서 가져옵니다. 이 택틱들로 증명 스크립트를 더 짧고 읽기 쉽게 만들고, 정의나 진술이 조금 바뀌어도 덜 깨지게 하는 방법을 보여 줍니다.

이 판에는 이 장을 옮기지 않았습니다. 이 장이 소개하는 택틱은 LibTactics 라이브러리에 있으므로 Lean에서는 쓸 수 없습니다. 그리고 이 장이 이 택틱들로 덜어 주는 불편은 대부분 Lean에서는 생기지 않거나, Lean의 코어 택틱으로 비슷하게 덜 수 있습니다. 예를 들어 Lean에서는 정리의 변수와 가설을 콜론 앞에 인자로 적는 일이 많은데, 그러면 증명을 시작할 때 이미 모두 이름이 붙어 문맥에 들어와 있습니다.

아래는 이 장이 소개하는 택틱마다 Lean에서 비슷한 일을 하는 것입니다. 이 판의 1권에서 그것을 배우는 곳도 함께 적었습니다.

/ `introv`: 꼭 맞는 택틱은 없습니다. `intro`나 `rintro`에 이름을 모두 적되, 이름이 필요 없는 것은 `_`로 둡니다. `intro`, `obtain`, `rintro`에 `⟨h₁, h₂⟩` 같은 패턴을 쓰면 논리곱과 존재 양화를 풀면서 이름을 붙일 수 있습니다. 원래 장이 쓰는 Rocq의 패턴 `(H₁ & H₂ & H₃)`에 해당합니다. 1권 Logic 장의 #xlink(<lf-Logic--2-1>)[논리곱] 절과 #xlink(<lf-Logic--2-6>)[존재 양화] 절에서 배우고, `rintro`는 AltAuto 장의 #xlink(<lf-AltAuto--1-2>)[순차 조합자 `<;>`] 절에 나옵니다.
/ `inverts`: 귀납적으로 정의된 가설에 `cases`를 쓰면, 생성자의 인덱스를 맞추며 생기는 등식을 Lean이 치환해 없애고 원래 가설은 문맥에서 지웁니다. 새 가설에는 `cases h with | 생성자 x h' => …`처럼 이름을 붙입니다. 생성자끼리의 등식에서 인자의 등식을 얻을 때는 `injection`을 씁니다. 1권 IndProp 장의 #xlink(<lf-IndProp--2-1>)[증거 분해와 역전] 절과 Tactics 장의 #xlink(<lf-Tactics--1>)[`injection` 택틱과 `contradiction` 택틱] 절에서 배웁니다.
/ `splits`: `constructor`는 논리곱을 둘로 나누고, `and_intros`는 겹친 논리곱을 한 번에 모두 나눕니다. `refine ⟨?_, ?_, ?_⟩`처럼 익명 생성자로 나눌 수도 있습니다.
/ `branch`: n항 논리합에서 몇 번째 것을 증명할지 고르는 택틱은 없습니다. `left`와 `right`를 거듭 씁니다. 1권 Logic 장의 #xlink(<lf-Logic--2-2>)[논리합] 절에서 배웁니다.
/ `asserts_rewrite`, `cuts_rewrite`: `rw [show a = b by …]`나 `rw [show a = b from …]`로 재작성에 쓸 등식을 그 자리에서 세우고 증명합니다. `have h : a = b := …`로 등식을 먼저 세운 뒤 `rw [h]`를 써도 됩니다.
/ `fequals`: `congr`. 1권 Tactics 장의 #xlink(<lf-Tactics--1-4>)[`congr` 택틱] 절에서 배웁니다.
/ `applys_eq`: 꼭 맞는 택틱은 없습니다. 등식을 따로 증명하고 `rw`로 목표를 가설의 꼴로 바꾼 다음 `exact`를 씁니다.
/ `unfolds`: 인자 없이 맨 앞의 정의를 알아서 펼치는 택틱은 없습니다. `unfold f`나 `simp only [f]`에 펼칠 정의의 이름을 적습니다. 1권 UsingLean 장의 #xlink(<lf-UsingLean--4>)[`rw`로 정의 펼치기] 절도 참고하세요.
/ `false`, `tryfalse`: `exfalso`는 목표를 `False`로 바꾸고, `contradiction`은 문맥의 가설이 모순이면 목표를 닫습니다. `tryfalse`처럼 되면 닫고 안 되면 그대로 두려면 `try contradiction`이라고 씁니다. 1권 Logic 장의 #xlink(<lf-Logic--2-3>)[거짓과 부정] 절에서 배웁니다.
/ `gen`: `revert x`는 변수 `x`와 함께 `x`를 언급하는 가설도 목표로 되돌립니다. 귀납 가설을 일반화할 때는 `induction n generalizing m`처럼 쓰는 일이 많습니다. 1권 Tactics 장의 #xlink(<lf-Tactics--5>)[귀납 가설 일반화하기] 절에서 배웁니다.
/ `admits`, `admit_rewrite`: `sorry`(같은 뜻으로 `admit`)는 어떤 목표든 증명 없이 닫습니다. `have h : P := sorry`나 `rw [show a = b from sorry]`처럼 쓰면 됩니다. Lean은 `sorry`를 쓴 선언마다 경고를 냅니다.
/ `admit_goal`: Lean에서는 정리를 증명하는 도중에 그 정리 자신을 더 작은 인자에 적용해 귀납 가설처럼 쓸 수 있습니다. 재귀가 끝난다는 증명은 증명 뒤에 `decreasing_by sorry`라고 적어 미룰 수 있습니다.
/ `sort`: 문맥의 가설을 다시 늘어놓는 택틱은 없습니다.
/ `lets`, `forwards`: `have h := L a h₁`이나 `obtain ⟨x, hx⟩ := L h₁`처럼 보조정리를 인자에 적용해 새 가설을 얻습니다. Lean이 알아낼 수 있는 인자는 암묵적 인자로 두면 적지 않아도 되고, `L (x := a)`처럼 이름을 붙여 일부 인자만 줄 수도 있습니다. 1권 Logic 장의 #xlink(<lf-Logic--5>)[정리를 인자에 적용하기] 절에서 배웁니다.
/ `specializes`: `specialize h a h₁`. 1권 Tactics 장의 #xlink(<lf-Tactics--4>)[가설 특수화하기] 절에서 배웁니다.
/ `applys`: `apply`와 `refine`. `refine`은 `?_`로 남긴 자리를 하위 목표로 만들고, `apply`는 채우지 못한 인자를 하위 목표나 메타변수로 남깁니다. 1권 Tactics 장의 #xlink(<lf-Tactics--3-1>)[`apply`에 인자 제공하기] 절과 Auto 장의 #xlink(<lf-Auto--3>)[메타변수와 지연된 인스턴스화] 절에서 배웁니다.

원래 장이 궁금하다면 이 한국어판의 Coq(Rocq) 판 2권 _프로그래밍 언어 기초_에 있는 "UseTactics: Tactic Library for Rocq: 부드러운 입문" 장을 읽거나, 원문 #link("https://softwarefoundations.cis.upenn.edu/plf-current/UseTactics.html")을 보세요.
