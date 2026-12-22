# Software Foundations 한국어판 용어 사전

전 7권(LF, PLF, VFA, QC, VC, SLF, SECF)을 장별로 나누어 번역할 때 번역어가
서로 어긋나지 않도록 미리 정해 둔 용어집입니다. 번역 지침은
[translation-guide.md](translation-guide.md)에 있습니다.

## 사용 규칙

1. 아래 표에 있는 용어는 **반드시 표의 번역어**를 씁니다. 문맥상 도저히
   어색할 때만 예외를 두고, 그때도 같은 장 안에서는 일관되게 씁니다.
2. 원어 병기(`한국어(English)`)는 **아껴서** 씁니다. 그 장에서 새로
   도입하거나 정의하는 개념, 그리고 번역어만 봐서는 원어를 떠올리기 어려운
   용어(예: 함축(entailment), 정준형(canonical forms))가 그 장에 처음 나올
   때 한 번만 병기하고, 그 뒤로는 한국어만 씁니다. 누구나 아는 기초
   용어(함수, 타입, 값, 변수, 정의, 증명, 정리, 보조정리, 가설, 목표,
   성질, 명제, 귀납법, 재귀, 리스트, 자연수, 키, 경우 분석, 동등성 등)는
   병기하지 않습니다.
3. "원어 유지"라고 표시한 것은 번역하지 않고 로마자 그대로 씁니다.
4. 코드 식별자, 택틱 이름, 키워드, 파일 이름은 표에 비슷한 낱말이 있더라도
   절대 번역하지 않습니다(`induction`, `rewrite`, `Prop`, `nat` 등).
5. 표에 없는 용어는 한국 전산학계에서 널리 쓰는 번역어를 고르고, 마땅한
   번역어가 없으면 음차한 뒤 처음 한 번 원어를 병기합니다.

## 책·시리즈 관련

| English | 한국어 | 비고 |
|---|---|---|
| Software Foundations | Software Foundations | 책·시리즈 제목은 원어 유지 |
| Logical Foundations, Programming Language Foundations, Verified Functional Algorithms, QuickChick, Verifiable C, Separation Logic Foundations, Security Foundations | (원제 그대로) | 권 제목은 원어 유지 |
| Rocq / Coq / Gallina / Ltac / OCaml / Haskell / CompCert / VST | (그대로) | 원어 유지. "Rocq's"는 "Rocq의" |
| volume | 권 | |
| chapter | 장 | |
| section | 절 | Rocq의 `Section` 기능은 "섹션" |
| Preface | 서문 | |
| Postscript | 후기 | |
| Bibliography | 참고 문헌 | |
| Introduction | 소개 | 장·절 제목일 때 |
| Overview | 개요 | |
| Appendix | 부록 | |
| Further Reading | 더 읽을거리 | |
| Historical Notes | 역사적 배경 | |
| Acknowledgments | 감사의 글 | |
| Summary | 요약 | |
| Additional Exercises | 추가 연습문제 | |
| exercise | 연습문제 | |
| star (난이도) | 별 | "2 stars" → "별 2개" |
| standard / advanced (연습문제 등급) | 표준 / 고급 | |
| optional | 선택 | 연습문제 표시일 때. 본문에서는 "선택 사항" |
| especially useful | 특히 유용 | |
| hint | 힌트 | |
| solution | 해답 | |
| instructor | 강의자 | |
| homework / assignment | 숙제 / 과제 | |
| grade, grading script, autograder | 채점, 채점 스크립트, 자동 채점기 | |
| informal | 비형식적 | informal proof → 비형식적 증명 |
| formal | 형식적 | formal proof → 형식적 증명 |
| formalize / formalization | 형식화하다 / 형식화 | |
| mechanize / machine-checked | 기계화하다 / 기계로 검사한 | |

## 고정 문구 (코드 주석·머리말)

| English | 한국어 |
|---|---|
| `(* FILL IN HERE *)` | `(* 여기를 채우세요 *)` |
| `(* WORKED IN CLASS *)` | `(* 수업 시간에 풀이함 *)` |
| `(* Do not modify the following line: *)` | `(* 다음 줄은 수정하지 마세요: *)` |
| `(* REPLACE THIS LINE WITH ":= _your_definition_ ." *)` | `(* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *)` |
| `(* ==> … *)` (실행 결과) | 결과 값은 그대로 두고, 섞여 있는 영어 설명만 번역 |
| Exercise: 2 stars, standard, optional (name) | 연습문제: 별 2개, 표준, 선택 (name) |
| Theorem / Lemma / Corollary (비형식적 진술의 머리말) | 정리 / 보조정리 / 따름정리 |
| Proof: … Qed. (비형식적 증명) | 증명: … (끝의 Qed는 "∎"로) |
| Case / Subcase | 경우 / 하위 경우 |
| Recall that … | …임을 떠올려 봅시다 |
| Note that … | …에 유의하세요 / 참고로 … |
| e.g. / i.e. | 예를 들어 / 즉 |

## 논리와 증명

| English | 한국어 | 비고 |
|---|---|---|
| proof | 증명 | 병기 불필요 |
| prove | 증명하다 | |
| proof assistant | 증명 보조기 | |
| theorem prover | 정리 증명기 | |
| automated theorem prover | 자동 정리 증명기 | |
| theorem | 정리 | 병기 불필요 |
| lemma | 보조정리 | |
| corollary | 따름정리 | |
| proposition | 명제 | |
| claim | 주장 | |
| conjecture | 추측 | |
| statement | 진술 | 프로그램의 statement는 "문(statement)" |
| axiom | 공리 | |
| hypothesis (pl. hypotheses) | 가설 | 증명 문맥 안의 가설 |
| assumption | 가정 | |
| premise | 전제 | 추론 규칙의 전제 |
| conclusion | 결론 | |
| goal | 목표 | |
| subgoal | 하위 목표 | |
| proof state | 증명 상태 | |
| context (증명) | 문맥 | proof context도 "증명 문맥" |
| proof script | 증명 스크립트 | |
| tactic | 택틱 | "전술" 쓰지 않음 |
| tactical | 택티컬 | |
| proof term | 증명 항 | |
| proof object | 증명 객체 | |
| evidence | 증거 | |
| witness | 증인 | 존재 증명의 witness |
| proof search | 증명 탐색 | |
| automation | 자동화 | |
| hint database | 힌트 데이터베이스 | |
| forward reasoning / backward reasoning | 순방향 추론 / 역방향 추론 | |
| reasoning | 추론 | |
| induction | 귀납법 | "proof by induction" → 귀납법에 의한 증명 |
| inductive | 귀납적 | |
| inductively defined | 귀납적으로 정의된 | |
| inductive definition | 귀납적 정의 | |
| induction hypothesis | 귀납 가설 | |
| induction principle | 귀납 원리 | |
| structural induction | 구조적 귀납법 | |
| base case | 기저 경우 | |
| inductive case / inductive step | 귀납 경우 / 귀납 단계 | |
| case analysis | 경우 분석 | |
| case | 경우 | |
| contradiction | 모순 | |
| principle of explosion | 폭발 원리 | |
| rewriting / rewrite | 재작성 / 재작성하다 | 택틱 `rewrite`는 그대로 |
| simplification / simplify | 단순화 / 단순화하다 | |
| unfold / fold | 펼치다 / 접다 | 리스트 연산 fold는 "폴드" |
| generalize / generalization | 일반화하다 / 일반화 | |
| specialize / instantiate | 특수화하다 / 인스턴스화하다 | |
| instantiation | 인스턴스화 | |
| equality | 동등성 | 문맥에 따라 "등식"도 가능 |
| equation | 등식 | |
| inequality | 부등식 | `<>`는 "같지 않음" |
| Leibniz equality | 라이프니츠 동등성 | |
| equivalence | 동치 | |
| equivalent | 동치인 | |
| logical connective | 논리 연결사 | |
| conjunction | 논리곱 | |
| disjunction | 논리합 | |
| negation | 부정 | |
| implication | 함의 | |
| if and only if / iff | 필요충분조건, "…일 때 그리고 그때에만" | `iff`, `<->` 는 그대로 |
| truth / falsehood | 참 / 거짓 | |
| quantifier | 양화사 | |
| universal quantification / quantifier | 전칭 양화 / 전칭 양화사 | |
| existential quantification / quantifier | 존재 양화 / 존재 양화사 | |
| universally / existentially quantified | 전칭 양화된 / 존재 양화된 | |
| existential variable (evar) | 존재 변수 | |
| unification | 단일화 | |
| excluded middle | 배중률 | |
| classical logic | 고전 논리 | |
| constructive logic | 구성적 논리 | |
| intuitionistic logic | 직관주의 논리 | |
| functional extensionality | 함수 외연성 | |
| propositional extensionality | 명제 외연성 | |
| proof irrelevance | 증명 무관성 | |
| decidable / decidability | 결정 가능한 / 결정 가능성 | |
| decision procedure | 결정 절차 | |
| reflection | 리플렉션 | |
| injective / injectivity | 단사인 / 단사성 | |
| disjoint | 서로소인 | 생성자의 disjointness → "생성자가 서로 구별됨" |
| relation | 관계 | |
| binary relation | 이항 관계 | |
| reflexive / symmetric / transitive / antisymmetric | 반사적 / 대칭적 / 추이적 / 반대칭적 | 성질 이름은 반사성·대칭성·추이성·반대칭성 |
| equivalence relation | 동치 관계 | |
| partial order / preorder / total order | 부분 순서 / 원순서 / 전순서 | |
| closure | 폐포 | 함수 클로저는 "클로저" |
| reflexive, transitive closure | 반사 추이 폐포 | |
| partial function / total function | 부분 함수 / 전함수 | |
| deterministic / nondeterministic | 결정적 / 비결정적 | |
| inference rule | 추론 규칙 | |
| reasoning rule | 추론 규칙 | |
| derivation / derivation tree | 유도 / 유도 트리 | |
| derivable | 유도 가능한 | |
| judgment | 판단 | |
| soundness / sound | 건전성 / 건전한 | |
| completeness / complete | 완전성 / 완전한 | |
| consistency / consistent | 일관성 / 일관된 | |
| valid / validity | 타당한 / 타당성 | |
| holds | 성립한다 | |
| satisfies | 만족한다 | |
| property | 성질 | QuickChick의 테스트 대상 property는 "속성" |
| predicate | 술어 | |
| invariant | 불변식 | |
| Curry-Howard correspondence | 커리-하워드 대응 | |
| dependent type | 의존 타입 | |
| universe | 유니버스 | |
| regular expression | 정규 표현식 | |
| pumping lemma | 펌핑 보조정리 | |

## 함수형 프로그래밍과 Rocq

| English | 한국어 | 비고 |
|---|---|---|
| functional programming | 함수형 프로그래밍 | |
| function | 함수 | 병기 불필요 |
| argument | 인자 | |
| parameter | 매개변수 | |
| index (귀납 타입의) | 인덱스 | |
| return value / result | 반환값 / 결과 | |
| function application | 함수 적용 | |
| extensional / extensionality | 외연적 / 외연성 | |
| program variable | 프로그램 변수 | |
| case study | 사례 연구 | |
| expression | 식 | arithmetic expression → 산술식 |
| term | 항 | |
| value | 값 | |
| definition | 정의 | |
| declaration | 선언 | |
| type | 타입 | "형", "유형" 쓰지 않음. 병기 불필요 |
| type annotation | 타입 표기 | |
| type inference | 타입 추론 | |
| type checking / typechecker | 타입 검사 / 타입 검사기 | |
| data type | 데이터 타입 | |
| algebraic data type | 대수적 데이터 타입 | |
| inductive type | 귀납 타입 | |
| enumerated type | 열거 타입 | |
| constructor | 생성자 | |
| pattern matching | 패턴 매칭 | |
| pattern | 패턴 | |
| wildcard pattern | 와일드카드 패턴 | |
| recursion / recursive | 재귀 / 재귀적 | recursive function → 재귀 함수 |
| recursive call | 재귀 호출 | |
| structural recursion | 구조적 재귀 | |
| decreasing argument | 감소 인자 | |
| termination / terminate | 종료 / 종료하다 | |
| termination checker | 종료 검사기 | |
| fixpoint | 고정점 | 키워드 `Fixpoint`는 그대로 |
| higher-order function | 고차 함수 | |
| first-class | 일급 | |
| anonymous function | 익명 함수 | |
| partial application | 부분 적용 | |
| currying | 커링 | |
| polymorphism / polymorphic | 다형성 / 다형적 | |
| type argument / type parameter | 타입 인자 / 타입 매개변수 | |
| implicit argument | 암묵적 인자 | |
| explicit | 명시적 | |
| notation | 표기법 | |
| syntactic sugar | 문법적 설탕 | |
| scope (표기법·변수의) | 스코프 | |
| binder | 바인더 | |
| bound variable / free variable | 속박 변수 / 자유 변수 | |
| natural number | 자연수 | |
| boolean | 불리언 | |
| list | 리스트 | |
| pair / tuple | 쌍 / 튜플 | |
| option | 옵션 | `option` 타입 |
| string / character | 문자열 / 문자 | |
| map (자료 구조) | 맵 | total map → 전체 맵, partial map → 부분 맵 |
| key | 키 | |
| association list | 연관 리스트 | |
| dictionary | 사전 | |
| data structure | 자료 구조 | |
| element | 원소 | |
| entry (맵·표의) | 항목 | |
| default value / default element | 기본값 / 기본 원소 | |
| key-value pair | 키-값 쌍 | |
| look up / update | 조회하다 / 갱신하다 | |
| binding | 바인딩 | |
| fold / filter / map (리스트 연산) | 폴드 / 필터 / 맵 | |
| head / tail | 머리 / 꼬리 | |
| append | 이어 붙이기 | |
| length | 길이 | |
| record / field | 레코드 / 필드 | |
| projection | 사영 | |
| module / module type / functor | 모듈 / 모듈 타입 / 펑터 | |
| typeclass / type class | 타입클래스 | |
| instance | 인스턴스 | |
| coercion | 강제 변환 | |
| side effect | 부수 효과 | |
| pure | 순수 | |
| mutable / immutable | 가변 / 불변 | |
| evaluate / evaluation | 평가하다 / 평가 | |
| compute / computation | 계산하다 / 계산 | |
| reduce / reduction | 축약하다 / 축약 | |
| normal form | 정규형 | |
| convertible | 변환 가능한 | |
| extraction / extract | 추출 / 추출하다 | |
| standard library | 표준 라이브러리 | |
| compile / compiler | 컴파일하다 / 컴파일러 | |
| interpreter | 인터프리터 | |
| parser / lexer / token | 파서 / 렉서 / 토큰 | |
| identifier | 식별자 | |
| keyword | 키워드 | |
| command (Rocq의 Vernacular) | 명령 | |
| opaque / transparent | 불투명한 / 투명한 | |

## 프로그래밍 언어 이론 (Imp, 호어 논리, 타입 시스템)

| English | 한국어 | 비고 |
|---|---|---|
| programming language | 프로그래밍 언어 | |
| imperative | 명령형 | |
| syntax | 구문 | abstract syntax → 추상 구문, concrete syntax → 구체 구문 |
| abstract syntax tree | 추상 구문 트리 | |
| semantics | 의미론 | |
| operational semantics | 연산 의미론 | |
| denotational semantics | 표시 의미론 | |
| axiomatic semantics | 공리 의미론 | |
| big-step / small-step | 큰 걸음 / 작은 걸음 | big-step semantics → 큰 걸음 의미론 |
| natural semantics | 자연 의미론 | |
| evaluation relation | 평가 관계 | |
| step / takes a step | 단계 / 한 단계 진행한다 | step relation → 단계 관계 |
| single-step / multi-step reduction | 단일 단계 / 다단계 축약 | |
| state | 상태 | |
| store | 저장소 | |
| variable | 변수 | |
| command (Imp) | 명령 | |
| assignment | 대입 | |
| sequencing / sequence | 순차 실행 / 순차 | |
| conditional | 조건문 | |
| loop | 루프 | |
| loop body / loop guard | 루프 본문 / 루프 조건 | |
| arithmetic expression / boolean expression | 산술식 / 불리언 식 | |
| evaluator | 평가기 | |
| stack machine | 스택 기계 | |
| program equivalence | 프로그램 동치 | |
| behavioral equivalence | 행동 동치 | |
| congruence | 합동 | |
| program transformation | 프로그램 변환 | |
| optimization | 최적화 | |
| constant folding | 상수 접기 | |
| Hoare logic | 호어 논리 | |
| Hoare triple | 호어 삼중쌍 | |
| triple | 삼중쌍 | |
| assertion | 단언 | |
| precondition / postcondition | 사전 조건 / 사후 조건 | |
| weakest precondition | 최약 사전 조건 | |
| strongest postcondition | 최강 사후 조건 | |
| loop invariant | 루프 불변식 | |
| rule of consequence / consequence rule | 귀결 규칙 | |
| proof rule | 증명 규칙 | |
| decorated program / decoration | 장식된 프로그램 / 장식 | |
| verification condition | 검증 조건 | |
| partial correctness / total correctness | 부분 정확성 / 완전 정확성 | |
| correctness | 정확성 | |
| specification / spec | 명세 | |
| verification / verify | 검증 / 검증하다 | |
| program logic | 프로그램 논리 | |
| type system | 타입 시스템 | |
| typing relation | 타이핑 관계 | |
| typing rule | 타이핑 규칙 | |
| typing judgment | 타이핑 판단 | |
| typing derivation | 타이핑 유도 | |
| typing context | 타이핑 문맥 | |
| well-typed / ill-typed | 타입이 올바른 / 타입이 잘못된 | |
| has type | 타입을 가진다 | |
| type safety / type soundness | 타입 안전성 / 타입 건전성 | |
| progress | 진행 | 정리 이름. 처음에 "진행(progress)" |
| preservation | 보존 | 정리 이름. 처음에 "보존(preservation)" |
| subject reduction / subject expansion | 주어 축약 / 주어 확장 | |
| stuck | 막힌 | stuck term → 막힌 항 |
| canonical forms | 정준형 | |
| inversion lemma | 역전 보조정리 | 택틱 `inversion`은 그대로 |
| lambda-calculus | 람다 계산법 | |
| simply typed lambda-calculus (STLC) | 단순 타입 람다 계산법(STLC) | 이후에는 "STLC" |
| abstraction (함수) | 추상화 | |
| application | 적용 | |
| substitution | 치환 | substitution lemma → 치환 보조정리 |
| capture / capture-avoiding | 포획 / 포획 회피 | |
| closed term / open term | 닫힌 항 / 열린 항 | |
| weakening | 약화 | |
| base type | 기본 타입 | |
| arrow type / function type | 화살표 타입 / 함수 타입 | |
| product type / sum type | 곱 타입 / 합 타입 | |
| unit type | 유닛 타입 | |
| variant | 배리언트 | |
| let-binding | let 바인딩 | |
| general recursion | 일반 재귀 | |
| subtyping / subtype / supertype | 서브타이핑 / 서브타입 / 슈퍼타입 | |
| subsumption | 포섭 | |
| covariant / contravariant | 공변 / 반변 | |
| top type / bottom type | 최상위 타입 / 최하위 타입 | |
| reference | 참조 | |
| dereference | 역참조 | |
| location | 위치 | |
| store typing | 저장소 타이핑 | |
| allocation / deallocation | 할당 / 해제 | |
| aliasing | 별칭 | |
| garbage collection | 가비지 컬렉션 | |
| normalization / strong normalization | 정규화 / 강한 정규화 | |
| logical relation | 논리적 관계 | |
| partial evaluation / partial evaluator | 부분 평가 / 부분 평가기 | |
| static / dynamic | 정적 / 동적 | |
| halt | 정지하다 | |

## 분리 논리 (SLF, VC)

| English | 한국어 | 비고 |
|---|---|---|
| separation logic | 분리 논리 | |
| heap | 힙 | |
| heap predicate | 힙 술어 | |
| entailment / heap entailment | 함축 / 힙 함축 | implication(함의)과 구별 |
| entails | 함축한다 | |
| separating conjunction | 분리 논리곱 | |
| star (`\*`) | 스타 | 연산자 이름 |
| magic wand | 마법 지팡이 | 처음에 "마법 지팡이(magic wand)" |
| points-to | 가리킴 | points-to predicate → 가리킴 술어 |
| empty heap | 빈 힙 | |
| pure fact / pure heap predicate | 순수 사실 / 순수 힙 술어 | |
| frame rule | 프레임 규칙 | |
| frame | 프레임 | |
| ramified frame rule | 분기 프레임 규칙 | 처음에 "(ramified frame rule)" |
| structural rule | 구조 규칙 | |
| extraction rule | 추출 규칙 | |
| representation predicate | 표현 술어 | |
| footprint / small-footprint | 풋프린트 / 작은 풋프린트 | |
| affine / linear | 아핀 / 선형 | |
| discard | 폐기하다 | discard rule → 폐기 규칙 |
| garbage | 쓰레기 | |
| weakest-precondition generator | 최약 사전 조건 생성기 | |
| characteristic formula | 특성식 | |
| A-normal form | A-정규형 | |
| omni-big-step semantics | 옴니 큰 걸음 의미론 | |
| disjoint union | 서로소 합집합 | |
| finite map | 유한 맵 | |
| mutable list / linked list | 가변 리스트 / 연결 리스트 | |
| list segment | 리스트 세그먼트 | |
| cell | 셀 | |
| pointer | 포인터 | |
| null pointer | 널 포인터 | |
| array | 배열 | |
| memory / address | 메모리 / 주소 | |
| symbolic execution | 기호 실행 | |
| function specification | 함수 명세 | |
| Verified Software Unit (VSU) | 검증된 소프트웨어 단위(VSU) | 이후에는 "VSU" |
| functional model | 함수형 모델 | |
| struct | 구조체 | |
| linking | 링킹 | |
| client | 클라이언트 | |
| implementation | 구현 | |
| interface | 인터페이스 | |
| external function | 외부 함수 | |

## 알고리즘 (VFA)

| English | 한국어 | 비고 |
|---|---|---|
| algorithm | 알고리즘 | |
| insertion sort / selection sort / merge sort | 삽입 정렬 / 선택 정렬 / 병합 정렬 | |
| sorted | 정렬된 | |
| permutation | 순열 | |
| multiset | 다중집합 | |
| bag | 백 | |
| binary search tree (BST) | 이진 탐색 트리(BST) | |
| red-black tree | 레드-블랙 트리 | |
| balanced | 균형 잡힌 | |
| tree / node / leaf | 트리 / 노드 / 리프 | |
| abstract data type (ADT) | 추상 데이터 타입(ADT) | |
| representation invariant | 표현 불변식 | |
| abstraction function / abstraction relation | 추상화 함수 / 추상화 관계 | |
| priority queue | 우선순위 큐 | |
| binomial queue | 이항 큐 | |
| trie | 트라이 | |
| lookup table | 조회 테이블 | |
| lookup / insert / delete | 조회 / 삽입 / 삭제 | |
| graph coloring | 그래프 색칠 | |
| subset type | 부분집합 타입 | |
| efficiency / efficient | 효율 / 효율적 | |
| linear time / logarithmic time | 선형 시간 / 로그 시간 | |
| hash table | 해시 테이블 | |

## 테스팅 (QC)

| English | 한국어 | 비고 |
|---|---|---|
| property-based testing | 속성 기반 테스팅 | |
| random testing | 무작위 테스팅 | |
| property (테스트 대상) | 속성 | |
| test / unit test | 테스트 / 단위 테스트 | |
| generator | 생성기 | |
| shrinker / shrinking | 축소기 / 축소 | |
| checker | 검사기 | |
| counterexample | 반례 | |
| mutation testing / mutant | 변이 테스팅 / 변이체 | |
| seed | 시드 | |
| distribution | 분포 | |
| command-line tool | 명령줄 도구 | |

## 보안 (SECF)

| English | 한국어 | 비고 |
|---|---|---|
| security | 보안 | |
| noninterference | 비간섭성 | |
| noninterferent | 비간섭적인 | |
| information-flow control (IFC) | 정보 흐름 제어(IFC) | |
| secrecy / confidentiality | 기밀성 | |
| integrity | 무결성 | |
| public / secret | 공개 / 비밀 | public variable → 공개 변수 |
| publicly equivalent | 공개 동치인 | |
| explicit flow / implicit flow | 명시적 흐름 / 암묵적 흐름 | |
| label / security level | 레이블 / 보안 수준 | |
| secure multi-execution | 안전한 다중 실행 | 처음에 "(secure multi-execution, SME)" |
| termination-sensitive / -insensitive | 종료 민감 / 종료 비민감 | |
| declassification | 기밀 해제 | |
| constant-time | 상수 시간 | |
| cryptographic constant-time (CCT) | 암호학적 상수 시간(CCT) | |
| speculative execution | 추측 실행 | |
| speculative constant-time | 추측 상수 시간 | |
| speculative load hardening (SLH) | 추측 로드 강화(SLH) | |
| side channel | 부채널 | |
| leak / leakage | 누출하다 / 누출 | |
| attacker / adversary | 공격자 | |
| observation / observer | 관측 / 관측자 | |
| enforcement mechanism | 강제 메커니즘 | |
| program counter | 프로그램 카운터 | |
| misspeculation | 추측 실패 | |
