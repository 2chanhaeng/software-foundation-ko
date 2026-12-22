# 번역 중 수집된 추가 용어

[glossary.md](glossary.md)에 없어서 장별 번역자가 직접 번역어를 정했다고
보고한 용어를 기계적으로 모은 목록입니다. 한 용어에 번역어가 둘 이상이면
장마다 다르게 옮겨진 것이니, 통일하려면 여기서 하나를 골라 `glossary.md`
에 올리고 해당 장의 `work/<권>/<장>/ko/` 를 고친 뒤 다시 빌드하면 됩니다.

## 장마다 번역어가 갈린 용어

| English | 번역어 (사용한 장) |
|---|---|
| Abstract Specification Interface (ASI) | 추상 명세 인터페이스(Abstract Specification Interface) (vc/VSU_stdlib2) / 추상 명세 인터페이스(ASI) (vc/VSU_stack, vc/Spec_stack, vc/Spec_stdlib, vc/Spec_triang) |
| arity | 인자 수 (slf/LibSepReference) / 인자 개수 (slf/Records) / 항수 (slf/LibSepSimpl) |
| associativity | 결합성 (lf/Basics) / 결합 법칙 (vfa/Perm) |
| backtrack | 백트래킹하다 (lf/AltAuto) / 되돌아가다(backtrack) (lf/Auto) |
| boilerplate | 상용구 (vc/Verif_sumarray, vc/Verif_strlib) / 상용구 코드 (qc/TImp) / 상투적인 준비 코드 (vc/VSU_stdlib2) |
| Calculus of Constructions | 구성 계산법 (lf/Preface) / 구성 계산법(Calculus of Constructions) (plf/Stlc) |
| Calculus of Inductive Constructions (CiC) | 귀납적 구성 계산법 (vfa/Decide) / 귀납적 구성의 계산법(CiC) (vc/Postscript) |
| combinator | 조합자 (qc/QC, slf/Hprop, qc/QuickChickInterface) / 조합기 (qc/TImp, lf/ImpParser) |
| continuation | 연속 (plf/LibTactics, slf/Repr) / 계속 (plf/References) |
| DEPRECATED | 더 이상 권장하지 않음 (plf/LibTactics) / 사용 중단 (qc/QuickChickInterface) |
| derived form | 유도 형식 (plf/References) / 파생 형식 (plf/Sub) |
| discard (test) | 버리다 / 버려지는 테스트 (qc/QC) / 폐기 (qc/QuickChickInterface) |
| First Pass / More Details / Optional Material | 첫 번째 훑어보기 / 더 자세히 / 선택 자료 (slf/Repr, slf/Affine) / 첫 번째 훑어보기 / 더 자세한 내용 / 선택 사항 (slf/Wand) |
| free list | 자유 리스트 (vc/VSU_stdlib2) / 가용 리스트 (vc/Spec_stdlib) |
| funspec | funspec (VST 용어라 원어 유지, 처음 나올 때 함수 명세(funspec)) (vc/VSU_main) / 함수 명세(funspec) (vc/Verif_triang) / funspec (원어 유지) (vc/Spec_stack, vc/VSU_triang, vc/Spec_triang, vc/VSU_stdlib) |
| heaplet | 부분 힙 (vc/Verif_hash) / 힙 조각 (vc/Verif_reverse, vc/Verif_append2) |
| in-place | 제자리 (slf/Repr) / 제자리에서 (vc/Verif_append1) |
| intro pattern | 도입 패턴 (lf/Basics) / 인트로 패턴 (vfa/Redblack) |
| loop test | 루프 조건식 (vc/Verif_sumarray) / 루프 조건 검사 (vc/Verif_strlib) |
| meta-variable | 메타 변수 (slf/Records) / 메타변수 (slf/LibSepMinimal) |
| modus ponens | 전건 긍정 (lf/CurryHoward) / 모두스 포넨스 (vc/Verif_append2) |
| overflow | 넘치다(overflow) (vc/Verif_triang) / 오버플로 (vfa/Extract) |
| pointer arithmetic | 포인터 산술 (plf/References, slf/Records) / 포인터 연산 (slf/Arrays) |
| Practicalities | 실용 정보 (lf/Preface, vc/Preface, qc/Preface) / 실제 사용 안내 (vfa/Preface) |
| predecessor | 바로 앞 수 (lf/Tactics) / 직전 수 (plf/Types) |
| sanity check | 정상 여부 검사 (qc/TImp) / 온전성 검사 (vfa/Trie, vfa/Binom) / 기본 점검 (vfa/Priqueue) |
| side condition | 부수 조건 (slf/WPgen) / 부가 조건 (plf/RecordSub) |
| side-condition | 부수 조건 (slf/Basic, slf/Affine, vc/VSU_main, slf/LibSepFmap) / 부가 조건 (qc/TImp) |
| singleton heap | 단일 셀 힙 (slf/LibSepReference) / 원소가 하나인 힙 (slf/LibSepMinimal) |
| singleton map | 단일 원소 맵 (slf/Himpl) / 원소가 하나인 맵 (slf/LibSepFmap) |
| subtree | 하위 트리 (slf/Repr, lf/IndPrinciples) / 서브트리 (vfa/SearchTree) / 부분 트리 (vfa/Redblack) |
| successor / predecessor | 후자 / 전자 (lf/Basics) / 후속자 / 선행자 (plf/StlcProp) |
| syntax directed | 구문 주도적 (plf/Hoare2, plf/RecordSub) / 구문 지향적 (plf/Typechecking) |
| term construct | 항 구성자 (slf/LibSepReference) / 항 구성 요소 (slf/Rules) |
| turnstile | 턴스타일 (plf/References, lf/CurryHoward, plf/Types) / 턴스타일 기호 (lf/AltAuto) |
| typeclass resolution | 타입클래스 해소 (qc/Typeclasses, qc/TImp) / 타입클래스 해결 (vc/VSU_main) |
| unary / binary representation | 일진 / 이진 표현 (lf/Basics) / 일진 표현 / 이진 표현 (vfa/Trie) |
| uncurry | 언커링 (vfa/SearchTree) / 언커링하다 (vc/Verif_reverse) |
| well-formed | 올바른 형태를 갖춘 (vfa/Trie) / 올바른 형태의 (plf/Records) |

## 그 밖의 용어

| English | 한국어 | 장 |
|---|---|---|
| 63-bit cyclic arithmetic | 63비트 순환 산술 | vfa/Extract |
| abbreviation | 약어 | vc/Verif_sumarray |
| abstract machine | 추상 기계 | plf/Smallstep, qc/Postscript |
| abstract predicate | 추상 술어 | vc/VSU_stdlib2, vc/Spec_stdlib |
| Abstract Predicate Declaration (APD) | 추상 술어 선언(APD) | vc/Spec_stack, vc/Spec_triang |
| Abstract Predicate Definition (APD) | 추상 술어 정의(APD) | vc/VSU_main, vc/Spec_stdlib |
| access permission | 접근 권한 | vc/Verif_sumarray |
| accumulator | 누산기 | slf/LibSepSimpl |
| address anti-aliasing | 주소 별칭 배제 | vc/Verif_reverse |
| addressible | 주소를 취할 수 있는 | vc/Verif_hash |
| adequacy | 적합성 | plf/Norm |
| adjacency set | 인접 집합 | vfa/Color |
| adjoint property | 수반 성질 | vc/Verif_append2 |
| admit (a subgoal/fact) | 인정하다 (처음에 "인정한(admitted)") | plf/UseTactics |
| affine top (\GC) | 아핀 탑 | slf/Affine |
| affinity | 아핀성 | slf/Affine |
| air-gapped machine | 에어갭 기계 | secf/Postscript |
| algebraic specification | 대수적 명세 | vfa/SearchTree |
| alias | 별칭 | plf/References |
| aliased argument | 별칭 인자 | slf/Basic |
| alpha-renaming | 알파 이름 바꾸기 | slf/Basic |
| alternative characterization | 다른 특성화 | slf/Repr |
| amortized | 분할 상환 | vfa/ADT |
| annotation (QuickChick test/mutant/section comment) | 표기 | qc/QuickChickTool |
| annotation (QuickChick tool) | 어노테이션 | qc/QuickChickInterface |
| antecedent | 전건 | lf/ProofObjects, vfa/Sort |
| APD (Abstract Predicate Declaration) | APD (원어 유지) | vc/VSU_stdlib |
| API specification | API 명세 | vc/VSU_intro |
| appears free in | 자유롭게 나타난다 | plf/StlcProp |
| approximately balanced | 대략 균형 잡힌 | vfa/Redblack |
| arbitrary-precision | 임의 정밀도 | vfa/Trie |
| arity (N-ary) | 인자 개수 / N항 | plf/LibTactics |
| arm (of a match) | 갈래 | vfa/Merge |
| arm / branch (of match) | 갈래 | lf/ProofObjects |
| array segment | 배열 세그먼트 | slf/Arrays |
| array subscript | 배열 첨자 (접근) | vc/Verif_sumarray |
| assertion implication | 단언 함의 | plf/Hoare |
| assertion language | 단언 언어 | vc/Postscript |
| assertion substitution | 단언 치환 | plf/Hoare |
| association table | 연관 테이블 | vfa/ADT |
| associative | 결합 법칙 | lf/Induction |
| associativity / commutativity | 결합 법칙 / 교환 법칙 | slf/Hprop |
| asymptotic cost | 점근적 비용 | vfa/Merge |
| asymptotic penalty | 점근적 불이익 | vfa/Trie |
| atom (atomic proposition) | 원자 (원자 명제) | lf/CurryHoward |
| attacker model | 공격자 모델 | secf/Preface |
| author of record | 공식 저자 | lf/Preface |
| automatic instance derivation | 인스턴스 자동 유도 | qc/Preface |
| automatic solver | 자동 해결기 | lf/AltAuto |
| auxiliary lemma | 보조 보조정리 | slf/WPsound, vfa/Sort |
| auxiliary space | 보조 공간 | vfa/Merge |
| axiomatize | 공리화하다 | vc/VSU_main2 |
| axiomatize / axiomatization | 공리로 두다 / 공리화 | vc/VSU_stdlib |
| backtracking | 백트래킹 | plf/UseAuto |
| backwards compiler correctness | 역방향 컴파일러 정확성 | secf/SpecCT |
| baked-in frame rule | 내장된 프레임 규칙 | slf/Triples |
| base development | 기준 개발 | qc/QuickChickTool |
| basic block | 기본 블록 | plf/PE |
| beta-reduction | 베타 축약 | slf/Rules, plf/Stlc |
| bi-implication | 쌍방향 함의 | lf/AltAuto |
| bijection | 전단사 | vfa/Trie |
| binary representation | 이진 표현 | vfa/Extract |
| binary trie | 이진 트라이 | vfa/Trie |
| binding time | 바인딩 시간 | plf/PE |
| binding-time improvement | 바인딩 시간 개선 | plf/PE |
| binomial heap | 이항 힙 | vfa/Binom |
| black height | 검은 높이 | vfa/Redblack |
| blacken | 검게 칠하다 | vfa/Redblack |
| block allocation | 블록 할당 | slf/Records |
| bogus (code comment) | 엉터리 | lf/ImpCEvalFun |
| bogus value | 가짜 값 | vfa/Binom |
| bookkeeping | 뒷정리 | lf/IndPrinciples |
| boolean destruction | 불리언 분해 | vfa/Perm |
| boolean satisfiability | 불리언 충족 가능성 | vfa/Decide |
| borrow (Rust) | 빌림 | slf/Postscript |
| borrowing (Rust) | 빌림 | slf/Arrays |
| bottom-up approach | 상향식 접근 | lf/AltAuto |
| bound check | 경계 검사 | slf/Arrays |
| brute-force | 무식하게 밀어붙이는 | qc/TImp |
| bubble sort | 버블 정렬 | vfa/Selection |
| bucket | 버킷 | vc/Hashfun |
| bullet (proof structuring) | 글머리 기호 | lf/Basics, lf/Induction |
| bullet (proof) | 불릿 | plf/Hoare |
| bullet (Rocq) | 불릿 | vc/Verif_reverse |
| bullet / sub-bullet | 불릿 / 하위 불릿 | vc/Verif_hash |
| bytecode interpreter / native compiler | 바이트코드 인터프리터 / 네이티브 컴파일러 | vfa/Redblack, vfa/Extract |
| Calculus of Inductive Constructions | 귀납적 구성 계산법 | lf/Logic |
| call by value | 값에 의한 호출 | plf/Stlc |
| call-by-value | 값에 의한 호출 | plf/MoreStlc |
| calling convention | 호출 규약 | vc/VSU_stdlib |
| cancel (a common part) | 소거하다 | vfa/Perm |
| cancel (heap predicates in xsimpl) | 상쇄하다 | slf/LibSepReference |
| cancel / cancellation (in entailments) | 상쇄하다 / 상쇄 | slf/LibSepSimpl |
| cancel out | 소거하다 | slf/Himpl |
| cancellation rule / lemma | 소거 규칙 / 소거 보조정리 | slf/Wand |
| canonical structure | 정준 구조 | qc/Typeclasses |
| capstone exercise | 마무리 연습문제 | vc/VSU_intro |
| cardinality | 기수 | vfa/Color |
| carry (arithmetic) | 받아올림 | vfa/Trie |
| case arm | case 갈래 | plf/MoreStlc |
| certified | 인증된 | lf/Extraction |
| certified (software) | 인증된 | plf/Postscript |
| Chapter Dependencies | 장 사이의 의존 관계 | vfa/Preface |
| chapter dependency diagram | 장 의존 관계 도표 | lf/Postscript |
| characteristic equivalence | 특성 동치 | slf/Wand |
| characteristic equivalence/property | 특징적인 동치/성질 | slf/WPsem |
| characteristic formula generator | 특성식 생성기 | slf/WPsem |
| characterization | 특성화 | slf/Wand, slf/WPsem, slf/LibSepSimpl |
| characterization predicate | 특성 술어 | vfa/Binom |
| characterize (decision procedures) | 특성화하다 | vfa/Decide |
| checkable | 검사 가능한 | qc/QC |
| chromatic number | 채색수 | vfa/Color |
| Church numeral | 처치 수 | lf/Poly |
| Church numerals | 처치 수 | lf/Extraction |
| class constraint | 클래스 제약 | qc/Typeclasses |
| closed under (rules) | (규칙에 대해) 닫혀 있는 | lf/Rel |
| coinduction / coinduction hypothesis | 공귀납법 / 공귀납 가설 | plf/LibTactics |
| coinductive | 공귀납적 | slf/Triples |
| Collatz conjecture | 콜라츠 추측 | lf/IndProp |
| collectable predicate | 수거 가능한 술어 | slf/Affine |
| collection | 컬렉션 | vfa/BagPerm |
| combinatory logic | 조합 논리 | lf/CurryHoward |
| combined structural rule | 결합된 구조 규칙 | slf/WPsem |
| command invariant | 명령 불변식 | plf/Hoare |
| commutative monoid | 가환 모노이드 | slf/LibSepSimpl |
| commutativity / commutative | 교환 법칙 / 교환 법칙을 만족한다 | lf/Induction |
| commute (diagram) | 가환하다 | vfa/SearchTree |
| companion course notes | 짝을 이루는 강의 노트 | slf/Bib |
| compatibility / compatible (agree) | 호환성 / 호환되는 | slf/LibSepFmap |
| complete binary tree | 완전 이진 트리 | vfa/Binom |
| component | 컴포넌트 | vc/VSU_stdlib2 |
| component (VST Component) | 컴포넌트 | vc/VSU_main, vc/VSU_stdlib |
| composite specifications (CompSpecs) | 합성 명세 | vc/VSU_stack |
| compound expression | 복합 식 | lf/Tactics |
| comprehension (set-builder) | 조건 제시법 | plf/MoreStlc |
| computability | 계산 가능성 | vfa/Decide |
| computational effect | 계산 효과 | plf/References |
| computational geometry | 계산 기하학 | vfa/Priqueue |
| computational reflection | 계산적 리플렉션 | vfa/Decide |
| concrete value / abstract value | 구체적인 값 / 추상적인 값 | vfa/ADT |
| concurrency | 동시성 | plf/Preface |
| concurrent | 동시성 | plf/Smallstep |
| concurrent separation logic | 동시성 분리 논리 | vc/Preface, slf/Postscript |
| conditional hypothesis/statement | 조건부 가설 / 조건부 진술 | lf/Tactics |
| configuration (program configuration) | 구성 | slf/Triples, slf/LibSepReference |
| configuration (semantics) | 구성 | slf/WPsem |
| confinement property | 가둠 성질 | secf/StaticIFC |
| congruence lemma | 합동 보조정리 | plf/Smallstep |
| conjunct | 논리곱 항 | vc/Verif_reverse, vc/Verif_strlib |
| conjunct (SEP conjunct) | 논리곱 항 (SEP 논리곱 항) | vc/Verif_hash |
| conjunct / disjunct | 논리곱 항 / 논리합 항 | plf/Hoare2 |
| cons cell | cons 셀 | qc/QC, vc/Verif_hash |
| consecutive locations | 연속된 위치 | slf/LibSepFmap |
| consequence-frame rule | 귀결-프레임 규칙 | slf/Triples, slf/Wand, slf/Himpl, slf/WPsound |
| conservative approximation | 보수적인 근사 | plf/Types |
| constant factor | 상수 인자 | vfa/Trie |
| constant-time conditional | 상수 시간 조건식 | secf/SpecCT |
| constructor expression | 생성자 식 | lf/Basics |
| contents (of a list) | 내용물 | vfa/Multiset |
| context (list of bindings, ctx) | 문맥 | slf/LibSepReference |
| context invariance | 문맥 불변성 | plf/StlcProp |
| continuation-passing style | 연속 전달 스타일 | slf/Postscript |
| continuation-passing style (CPS) | 연속 전달 스타일(CPS) | slf/Repr |
| contract checker | 계약 검사기 | plf/Preface |
| control flow | 제어 흐름 | plf/PE |
| Control Flow (CF) security | 제어 흐름(CF) 보안 | secf/StaticIFC |
| control-flow hijacking | 제어 흐름 탈취 | secf/Postscript |
| convex hull | 볼록 껍질 | vfa/Priqueue |
| count-table | 개수 테이블 | vc/Hashfun |
| counter function | 카운터 함수 | slf/Repr |
| covariance | 공변성 | slf/WPsem |
| cryptographic primitive | 암호 기본 연산 | vc/Preface |
| curried / uncurried | 커링된 / 언커링된 | slf/Wand |
| custom grammar | 사용자 정의 문법 | slf/LibSepReference |
| custom grammar / custom syntax | 사용자 정의 문법 / 사용자 정의 구문 | slf/Basic |
| dangling (reference cell) | 매달린 (참조 셀) | slf/WPsem |
| dangling reference | 허상 참조 | plf/References |
| data abstraction | 데이터 추상화 | vc/Spec_stack, vc/VSU_intro |
| data flow | 데이터 흐름 | plf/PE |
| data-structure-with-a-hole | 구멍이 있는 자료 구조 | vc/Verif_hash |
| De Morgan's Laws | 드모르간 법칙 | lf/Logic |
| decidable / undecidable | 결정 가능한 / 결정 불가능한 | vfa/Decide |
| declarative | 선언적 | lf/Postscript |
| decorated command | 장식된 명령 | plf/Hoare2 |
| deep embedding | 깊은 임베딩 | slf/Preface |
| deeply-embedded | 깊게 임베딩된 | slf/LibSepVar |
| degree (of a node) | 차수 | vfa/Color |
| delta debugging | 델타 디버깅 | qc/QC |
| demo | 데모 | slf/LibSepSimpl |
| dependent pair | 의존 쌍 | slf/LibSepFmap |
| dependent sum | 의존 합 | vfa/ADT |
| depth subtyping | 깊이 서브타이핑 | plf/Sub |
| depth-first search | 깊이 우선 탐색 | plf/UseAuto |
| derivability | 유도 가능성 | plf/HoareAsLogic |
| derivative (of a regular expression) | 미분 | lf/IndProp |
| design exercise | 설계 연습문제 | lf/Imp |
| desugar | 문법적 설탕을 걷어 내다 / 풀어 쓰다 | vfa/Merge |
| desugared | 설탕을 걷어 낸 | plf/Hoare |
| determinism (of step) | 결정성 | plf/StlcProp |
| Deterministic Finite Automaton (DFA) | 결정적 유한 오토마톤(DFA) | vfa/Trie |
| Dev Containers extension | Dev Containers 확장 | lf/Preface |
| diagonal (relation) | 대각 (관계) | lf/IndProp |
| diagram commutes | 도식이 가환하다 | lf/Induction |
| digression | 여담 | vc/VSU_stdlib2, vc/VSU_main2 |
| direction (adversary-provided) | 지시 | secf/SpecCT |
| directive (extraction directive) | 지시문 (추출 지시문) | vfa/Extract |
| discharge (a proof obligation) | 해소하다 | slf/Basic |
| discrete math | 이산수학 | lf/Rel |
| discrete-event simulation | 이산 사건 시뮬레이션 | vfa/Priqueue |
| disjointness | 서로소성 | slf/LibSepFmap |
| disjointness (heaps) | 서로소성 | slf/LibSepMinimal |
| diverge | 발산하다 | plf/Equiv |
| diverging element | 발산하는 원소 | plf/MoreStlc |
| divide-and-conquer | 분할 정복 | slf/Arrays |
| domain | 정의역 | slf/Hprop |
| domain (of a context) | 정의역 | slf/WPsound |
| domain (of a map) | 정의역 | slf/LibSepFmap |
| domain / range (of a map) | 정의역 / 치역 | vfa/Color |
| domain-specific language | 도메인 특화 언어 | secf/Postscript |
| domain-specific logic | 영역 특화 논리 | plf/Preface |
| driver program | 구동 프로그램 | lf/Extraction |
| duplicate (a goal) | 복제하다 | plf/UseTactics |
| edge | 간선 | vfa/Color |
| empty type | 빈 타입 | lf/CurryHoward |
| encapsulate / encapsulation | 캡슐화하다 / 캡슐화 | vfa/ADT |
| enclave | 엔클레이브 | secf/Postscript |
| enforcement | 강제 | secf/Preface |
| enumerator | 열거기 | qc/QC |
| environment (substitution list) | 환경 | plf/Norm |
| equational specification | 등식 명세 | vfa/ADT |
| equitermination | 동등 종료 | secf/StaticIFC |
| erasure / monotonicity (mkstruct properties) | 소거 / 단조성 | slf/Affine |
| evar | evar (원어 유지, 처음에 'Rocq의 단일화 변수' 설명) | slf/Wand |
| evidence constructor | 증거 생성자 | lf/IndProp |
| evidence transformer | 증거 변환기 | lf/ProofObjects |
| executable property | 실행 가능한 속성 | qc/Introduction |
| exhaustive (match) | 완전한 | lf/ProofObjects |
| existentials (in hypotheses/goals) | 존재 양화 | plf/UseAuto |
| exponentiation | 거듭제곱 | lf/Poly |
| export (module function) | 내보내다 | vc/Spec_triang |
| exports (of a VSU) | 익스포트 목록 (Exports는 원어 유지) | vc/VSU_main2 |
| expressive power / expressiveness | 표현력 | slf/WPsound |
| Extended Exercise | 확장 연습문제 | plf/Equiv |
| external chaining | 외부 체이닝 | vc/Verif_sumarray, vc/Hashfun |
| external hint (Hint Extern) | 외부 힌트 | plf/UseAuto |
| external oracle | 외부 오라클 | vc/VSU_main |
| external specification | 외부 명세 | vc/Verif_sumarray |
| External Specification (Espec) | 외부 명세 | vc/VSU_stack |
| extrude (existentials out of stars) | 끄집어내다 | slf/Hprop |
| factorial | 팩토리얼 | slf/Basic, plf/Hoare2 |
| falsify | 반증하다 | qc/Introduction |
| family (of propositions) | 족 | lf/ProofObjects |
| family (of types/propositions) | 모임 | lf/IndPrinciples |
| fault tolerance / fault model | 결함 허용 / 결함 모델 | plf/Postscript |
| field-path | 필드 경로 | vc/Verif_hash |
| file handle / lock | 파일 핸들 / 락 | slf/Affine |
| finite mapping | 유한 매핑 | vc/Hashfun |
| First Pass (section name) | 첫 번째 훑어보기 | slf/Preface |
| First Pass (section title) | 첫 번째 훑어보기 | slf/Triples |
| First Pass (SLF section heading) | 첫 번째 훑어보기 | slf/Records |
| First Pass / More Details (section headings) | 첫 번째 훑어보기 / 더 자세히 | slf/Himpl |
| First Pass / More Details / Optional Material (h1) | 첫 번째 훑어보기 / 더 자세히 / 선택 사항 | slf/Rules |
| First Pass / More Details / Optional Material (section headings) | 첫 번째 훑어보기 / 더 자세히 / 선택 사항 | slf/WPgen |
| First Pass / More Details / Optional Material (SLF part headings) | 첫 번째 훑어보기 / 더 자세히 / 선택 사항 | slf/Arrays |
| first-order logic | 1차 논리 | vc/Postscript |
| fixed-point operator | 고정점 연산자 | plf/MoreStlc |
| flow-sensitive | 흐름 민감 | secf/SpecCT |
| flowchart | 순서도 | plf/PE |
| Floyd-Hoare Logic | 플로이드-호어 논리 | plf/Hoare |
| focus lemma | 초점 보조정리 | slf/Arrays |
| forced bullets | 강제 불릿 | plf/Smallstep |
| formal methods | 형식 기법 | plf/Postscript |
| formal verification | 형식 검증 | lf/Postscript |
| formulate | 정식화하다 | plf/Smallstep |
| forward / backward compiler correctness | 순방향 / 역방향 컴파일러 정확성 | secf/StaticIFC |
| forward / backward direction | 정방향 / 역방향 | vfa/Multiset |
| forward direction / other direction | 정방향 / 반대 방향 | vfa/BagPerm |
| forward symbolic execution | 순방향 기호 실행 | vc/Verif_sumarray |
| forward-chaining / backward chaining | 순방향 연쇄 / 역방향 연쇄 | plf/LibTactics |
| foundational soundness | 기초적 건전성 | vc/Postscript |
| four-color theorem | 4색 정리 | vfa/Color |
| fractional permissions | 분수 권한 | slf/Arrays |
| frame property | 프레임 성질 | slf/Triples |
| free-list | 자유 리스트 | vc/VSU_main |
| fresh (reference/cell) | 새 (참조/셀) | slf/Basic |
| fresh (variable) | 새로운 (변수), 처음에 새로운(fresh) | slf/LibSepVar |
| fresh location / fresh key | 새 위치 / 새 키 | slf/LibSepFmap |
| fuel | 연료 | qc/TImp, vfa/Selection |
| fuel (idiom) | 연료 | qc/QC |
| full state | 완전한 상태 | plf/PE |
| functional abstraction | 함수 추상화 | plf/Stlc |
| functional correctness | 기능적 정확성 | vc/Verif_sumarray, vc/Postscript |
| functional specification | 기능 명세 | vfa/Sort |
| Future Directions | 앞으로의 방향 | qc/Postscript |
| fuzz-testing | 퍼즈 테스팅 | plf/Postscript |
| garbage collector | 가비지 컬렉터 | slf/Basic, slf/Affine, vc/Postscript, vc/Preface |
| garbage-collected | 가비지 컬렉션으로 회수되다 | vfa/Sort |
| gas (fuel for step-indexed evaluation) | 연료(gas) | lf/ImpCEvalFun |
| general-purpose logic | 범용 논리 | vc/Postscript |
| ghost state | 고스트 상태 | slf/WPsem |
| ghost variable | 유령 변수 | slf/Basic |
| global variable | 전역 변수 | vc/VSU_stdlib |
| global-variable specifier | 전역 변수 지정자 | vc/VSU_stack |
| grant (NSF) | 연구비 | qc/Preface |
| guard (of a conditional) | 조건식 | plf/Hoare2 |
| guard (secret guard) | 조건 (비밀 조건) | secf/StaticIFC |
| Halting Problem | 정지 문제 | vfa/Decide, plf/HoareAsLogic |
| halting state | 정지 상태 | plf/Smallstep, plf/PE |
| handle | 핸들 | vc/Verif_stack |
| harden / hardened program | 강화하다 / 강화된 프로그램 | secf/SpecCT |
| head constant | 머리 상수 | plf/LibTactics |
| head constant / head definition | 맨 앞의 상수 / 맨 앞의 정의 | plf/UseTactics |
| head normal form | 머리 정규형 | plf/LibTactics, slf/Hprop |
| head symbol | 머리 기호 | slf/LibSepSimpl |
| header (record header) | 헤더 | slf/Records |
| header cell / header field | 헤더 셀 / 헤더 필드 | slf/Arrays |
| header file | 헤더 파일 | vc/Spec_stack |
| header node | 헤더 노드 | vc/Verif_stack |
| heap sort | 힙 정렬 | vfa/Priqueue |
| helper function | 보조 함수 | vfa/Selection |
| helper lemma | 보조 보조정리 | plf/StlcProp |
| helper theorem | 도우미 정리 | lf/Induction |
| higher-order impredicative concurrent separation logic | 고차 비서술적 동시성 분리 논리 | vc/Preface |
| higher-order logic | 고차 논리 | lf/Preface, slf/Preface, vc/Postscript |
| higher-order programming | 고차 프로그래밍 | vfa/Maps |
| hole (_) | 구멍 | lf/Poly |
| hook (tactic hook) | 훅 | slf/Records |
| hyper-automation | 초자동화(hyper-automation) | lf/Auto |
| ideal semantics | 이상적 의미론 | secf/SpecCT |
| idempotence | 멱등성 | slf/WPsound |
| idempotent | 멱등적 | vfa/Perm |
| identity representation predicate | 항등 표현 술어 | slf/LibSepSimpl |
| identity tactic | 항등 택틱 | lf/AltAuto |
| ill-formed | 잘못된 형태의 | plf/Records |
| implicit generalization | 암묵적 일반화 | qc/Typeclasses |
| implies introduction / elimination | 함의 도입 / 함의 제거 | lf/CurryHoward |
| import (module) | 임포트하다 | slf/LibSepVar |
| import (Require Import) | 임포트 | vc/VSU_triang |
| impredicative | 비서술적 | vc/Preface |
| impredicativity | 비서술성 | slf/Repr |
| in-order merge | 순서 보존 병합 | lf/IndProp |
| in-order traversal | 중위 순회 | vfa/SearchTree |
| increment (for-loop) | 증가 부분 | vc/Verif_strlib |
| induction on derivations | 유도에 대한 귀납법 | lf/IndPrinciples |
| induction scheme | 귀납 원리(induction scheme) | vc/Verif_triang |
| inductive relation | 귀납적 관계 | qc/Postscript |
| inequivalence (proving) | 동치가 아님(을 증명하기) | plf/Equiv |
| infix operator | 중위 연산자 | lf/Lists |
| inhabited | 원소가 존재하는 | slf/Triples |
| inhabited (type) | 원소가 있는 (타입) | slf/LibSepMinimal |
| inhabited type | 원소가 있는 타입 | secf/Noninterference, slf/Affine, slf/LibSepFmap |
| inheritance | 상속 | plf/Sub |
| initializer (global variable) | 초기화 식 | vc/VSU_main |
| inject / injection | 주입하다 / 주입 | plf/MoreStlc |
| injection (sum types) | 주입 | lf/CurryHoward |
| injective function | 단사 함수 | lf/Lists |
| inline (a function) | 인라인하다 | slf/WPgen |
| instruction (stack machine) | 명령어 | lf/Imp |
| instruction / instruction set | 명령어 / 명령어 집합 | qc/QuickChickTool |
| instrumented semantics | 계측된 의미론 | secf/StaticIFC, secf/SpecCT |
| integer linear arithmetic | 정수 선형 산술 | vfa/Perm |
| integer overflow | 정수 오버플로 | vc/Verif_sumarray |
| interactive proof | 대화형 증명 | slf/Preface |
| interference constraint | 간섭 제약 | vfa/Color |
| internal function | 내부 함수 | vc/VSU_stack |
| Internals (heading) | 내부 구현 | lf/ImpParser |
| introduced / eliminated (connective rules) | 도입 / 제거 | lf/Logic |
| introduction / elimination lemma | 도입 보조정리 / 제거 보조정리 | slf/Rules |
| introduction lemma / elimination lemma | 도입 보조정리 / 제거 보조정리 | slf/Affine |
| introduction lemma / inversion lemma | 도입 보조정리 / 역전 보조정리 | slf/Hprop |
| introduction pattern | 도입 패턴 | plf/LibTactics |
| introduction rule / elimination rule | 도입 규칙 / 제거 규칙 | slf/Wand |
| inverse (function) | 역함수 | lf/Tactics |
| inversion principle | 역전 원리 | lf/Imp |
| invert (a hypothesis) | 역전하다 | lf/ProofObjects |
| involution | 대합(involution) | lf/IndPrinciples, lf/Lists |
| involutive | 대합적 | lf/Basics |
| isomorphic | 동형 | vc/Verif_strlib |
| iterated substitution | 반복 치환 | slf/WPgen, slf/WPsound |
| iterator | 반복자 | slf/Repr |
| join (label) | 조인 | secf/StaticIFC |
| join-semilattice | 조인 반격자 | secf/StaticIFC |
| jump / conditional jump / unconditional jump | 점프 / 조건부 점프 / 무조건 점프 | plf/PE |
| label (jump target) | 레이블 | plf/PE |
| label (record field) | 레이블 | plf/MoreStlc, plf/RecordSub |
| label map | 레이블 맵 | secf/Noninterference |
| labeling | 레이블 지정 | secf/Noninterference |
| lambda cube | 람다 큐브 | plf/Stlc |
| large-footprint | 큰 풋프린트 | slf/Records |
| large-footprint / small-footprint | 큰 풋프린트 / 작은 풋프린트 | slf/Arrays |
| late days | 지각 일수 | lf/Basics |
| leakage model | 누출 모델 | secf/SpecCT |
| least upper bound | 최소 상계 | secf/StaticIFC |
| left-hand side / right-hand side (LHS/RHS) | 좌변 / 우변 | slf/LibSepSimpl |
| left-leaning red-black tree | 왼쪽으로 기운 레드-블랙 트리 | vfa/Redblack |
| left-over (reference/predicate) | 남은 (참조/술어) | slf/Affine |
| less-than (comparison) | 미만 (비교) | vfa/Decide |
| less-than order | 미만 순서 | vfa/Perm |
| let-frame rule | let-프레임 규칙 | slf/Rules |
| letter grade | 문자 등급 | lf/Basics |
| lexical analysis / lexing | 어휘 분석 | lf/ImpParser |
| lexical analyzer | 어휘 분석기 | lf/Imp, lf/ImpParser |
| lexicographic ordering | 사전식 순서 | lf/Basics |
| LHS / left-hand side | 좌변 | slf/Himpl |
| LHS / RHS | 좌변 / 우변 | slf/Repr, slf/Wand |
| lift | 끌어올리다 | qc/QuickChickInterface |
| lift (lemmas to partial maps) | 끌어올리다 | vfa/Maps |
| lifting (monadic) | 끌어올리기 | qc/Typeclasses |
| light automation / strong automation | 가벼운 자동화 / 강한 자동화 | plf/LibTactics |
| lightweight formal methods | 경량 형식 기법 | plf/Preface |
| linear order | 전순서 | plf/Sub |
| linearithmic | 선형 로그 시간 | vfa/SearchTree |
| linearity / linear / non-linear (pattern variables) | 선형성 / 선형 / 비선형 | lf/AltAuto |
| linked list box | 연결 리스트 상자 | vc/Verif_append2 |
| load path | 로드 경로 | lf/Induction |
| local consistency / locally consistent | 국소 일관성 / 국소적으로 일관된 | plf/Hoare2 |
| local fact (saturate_local) | 지역 사실 | vc/Verif_reverse |
| local form (of ;) | 국소적 형태 | lf/AltAuto |
| local function | 지역 함수 | slf/WPgen |
| local invariant / global invariant | 국소 불변식 / 전역 불변식 | vfa/Redblack |
| local lemma | 지역 보조정리 | lf/Tactics |
| locality | 지역성 | vc/VSU_intro |
| lock-step | 보조를 맞춰(lock-step) | secf/SpecCT |
| logic of bunched implications | 묶음 함의 논리 | slf/Basic |
| logical directory | 논리 디렉터리 | lf/Induction |
| logical equivalence | 논리적 동치 | lf/Logic |
| logical predicate | 논리적 술어 | plf/Norm |
| loop unrolling / unroll | 루프 펼치기 / 펼치다 | plf/Equiv |
| loop-free / loopy (list segment) | 순환 없는 / 순환이 있는 | vc/Verif_append1 |
| low-order / high-order bit | 낮은 자리 비트 / 높은 자리 비트 | vfa/Trie |
| machine state | 기계 상태 | lf/Imp |
| magic wand for postconditions | 사후 조건용 마법 지팡이 | slf/Wand |
| mask / masking | 마스킹하다 / 마스킹 | secf/SpecCT |
| match (regex matches a string) | 매치되다 / 매칭 | lf/IndProp |
| mathematical logic | 수리 논리학 | plf/HoareAsLogic |
| maximally inserted | 최대로 삽입되는 | qc/Typeclasses |
| measure (termination measure) | 척도 | vfa/Merge |
| measure (termination) | 척도 | vfa/Selection |
| mega-tactic | 메가 택틱 | plf/Typechecking |
| memory layout | 메모리 배치 | vc/Verif_append1 |
| memory manager | 메모리 관리자 | vc/Spec_stdlib |
| merge (of states) | 합치기 | secf/Noninterference |
| mergeable (priority queue) | 병합 가능한 | vfa/Priqueue |
| mergeable priority queue | 병합 가능한 우선순위 큐 | vfa/Binom |
| metaprogram | 메타프로그램 | plf/Preface |
| metatheoretic property | 메타이론적 성질 | plf/Hoare |
| metatheory | 메타이론 | plf/MoreStlc, plf/Norm, plf/Postscript |
| metavariable | 메타변수 | lf/Imp, plf/MoreStlc, lf/AltAuto |
| method | 메서드 | plf/Sub |
| microkernel | 마이크로커널 | plf/Postscript |
| minimal footprint specification | 최소 풋프린트 명세 | slf/Rules |
| mirror (a tree) | 뒤집다 | qc/QC |
| misspeculation flag / bit | 추측 실패 플래그 / 비트 | secf/SpecCT |
| model checker | 모델 검사기 | lf/Preface, plf/Preface |
| model theory / model-theoretic | 모델 이론 / 모델 이론적 | plf/HoareAsLogic |
| model-based specification | 모델 기반 명세 | vfa/SearchTree, vfa/ADT |
| modifier (grade) | 수식어 | lf/Basics |
| modular verification | 모듈식 검증 | vc/VSU_intro |
| module signature | 모듈 시그니처 | vfa/Priqueue |
| module system | 모듈 시스템 | vfa/ADT |
| monad | 모나드 | qc/QC, qc/QuickChickInterface |
| monad / monadic | 모나드 / 모나드(의) | qc/Typeclasses |
| monad / monadic notation | 모나드 / 모나드 표기법 | qc/TImp |
| monadic | 모나드식 | lf/ImpParser |
| monadic notation | 모나드 표기법 | plf/Typechecking |
| monotone / monotonicity | 단조적 / 단조성 | slf/Himpl |
| More Details (section name) | 더 자세히 | slf/Preface |
| More Details (section title) | 더 자세히 | slf/Triples |
| most general specification | 가장 일반적인 명세 | slf/WPgen |
| multi-step closure | 다단계 폐포 | plf/Smallstep |
| multi-substitution | 다중 치환 | plf/Norm, slf/LibSepReference, slf/WPsound |
| multiple pattern | 다중 패턴 | lf/Lists |
| multiplicity | 중복도 | vfa/Multiset |
| multistep | 다단계 진행 | plf/Norm |
| mutation | 변이 | qc/TImp |
| n-ary conjunction / disjunction | n항 논리곱 / n항 논리합 | plf/UseTactics |
| namespace | 이름공간 | qc/QuickChickTool |
| natural deduction | 자연 연역 | lf/CurryHoward |
| neutral element | 항등원 | lf/Induction, slf/Hprop |
| Next Chapter | 다음 장 | vc/VSU_stdlib2 |
| no-touch | 닿지 않음 | vc/Verif_append1 |
| non-separating conjunction | 비분리 논리곱 | slf/Wand |
| non-standard induction principle | 비표준적인 귀납 원리 | lf/IndPrinciples |
| nondeterminism | 비결정성 | plf/Equiv |
| nonexample (untypable term example) | 타입을 가질 수 없는 예 | plf/Stlc |
| nontermination | 비종료 | plf/References, secf/Noninterference |
| normalizable | 정규화 가능한 | plf/Norm |
| normalizing (relation) | 정규화한다 | plf/Smallstep |
| notation scope | 표기법 스코프 | lf/Basics |
| null character | 널 문자 | vc/Verif_strlib |
| null-terminated string | 널로 끝나는 문자열 | vc/Verif_strlib |
| nybble | 니블 | lf/Basics |
| object | 객체 | plf/References |
| object-oriented | 객체 지향 | plf/Sub |
| observation trace | 관측 트레이스 | secf/SpecCT |
| OCaml top level | OCaml 톱레벨 | vfa/Redblack |
| occurrence | 출현 | plf/LibTactics, lf/Tactics |
| occurrence count | 출현 횟수 | vc/Hashfun |
| offset | 오프셋 | slf/Records, slf/LibSepVar |
| offshoot chapter | 곁가지 장 | lf/Preface |
| on the shelf | 선반에 치워 둔 | lf/Auto |
| one-shot proof | 한 방 증명 | lf/AltAuto |
| one-sided conditional | 한쪽 조건문 | plf/Hoare |
| opacity / opaque theorem | 불투명성 / 불투명한 정리 | vfa/Decide |
| operand | 피연산자 | plf/Types |
| optimizer | 최적화기 | plf/Equiv, qc/QuickChickTool, plf/Preface |
| Optional Material (section heading) | 선택 학습 자료 | slf/Himpl |
| Optional Material (section name) | 선택 자료 | slf/Preface |
| Optional Material (section title) | 선택 학습 자료 | slf/Triples |
| Optional Material (SLF section heading) | 선택 학습 자료 | slf/Records |
| out-of-bounds access | 범위 밖 접근 | secf/SpecCT |
| outfix notation | 외위(outfix) 표기법 | lf/Lists |
| over-approximation | 과대 근사 | slf/Rules |
| overapproximate | 과대 근사하다 | secf/StaticIFC, secf/SpecCT |
| overapproximation | 과대 근사 | slf/Triples, secf/Noninterference |
| overlapping instances | 겹치는 인스턴스 | qc/Typeclasses |
| overloaded | 오버로딩된 | qc/Typeclasses |
| ownership | 소유권 | slf/Arrays |
| ownership share | 소유 지분 | vc/Verif_strlib |
| padding | 패딩 | vc/Verif_hash |
| palindrome | 회문 | lf/IndProp |
| parameterized | 매개변수화된 | lf/IndPrinciples |
| parametricity | 매개변수성 | secf/Postscript |
| parity | 홀짝성 | plf/Hoare2 |
| parsing | 구문 분석 | lf/ImpParser |
| partial data structure | 부분 자료 구조 | vc/Verif_append2 |
| partial linked list | 부분 연결 리스트 | vc/Verif_append1 |
| partial state | 부분 상태 | plf/PE |
| pattern variable | 패턴 변수 | lf/Auto |
| Peano naturals | 페아노 자연수 | lf/Poly |
| permutation subtyping | 순열 서브타이핑 | plf/Sub |
| persistent (data structure) | 영속적 | vfa/SearchTree |
| pigeonhole principle | 비둘기집 원리 | lf/IndProp |
| pivot | 피벗 | slf/Arrays |
| planar graph | 평면 그래프 | vfa/Color |
| playground module | 연습용 모듈 | qc/QC |
| pointer offset | 포인터 오프셋 | vc/Verif_strlib |
| pointwise | 점별 | vfa/Multiset |
| portable | 이식 가능한 | vc/Verif_strlib |
| position (of a label) | 위치 | plf/MoreStlc |
| postfix notation | 후위 표기법 | vfa/Trie |
| power-of-2 heap | 2의 거듭제곱 힙 | vfa/Binom |
| preamble | 서두 | vc/VSU_main2 |
| precedence level | 우선순위 수준 | lf/Basics |
| predicate extensionality | 술어 외연성 | slf/Hprop |
| predicate transformer | 술어 변환기 | slf/LibSepReference, slf/WPsound |
| prefix (of a list) | 접두부 | slf/Repr |
| prerequisites | 선수 지식 | lf/Postscript |
| Presburger arithmetic | 프레스버거 산술 | lf/Imp |
| pretty-printer | 보기 좋은 출력기 | lf/Basics |
| primitive operation | 기본 연산 | slf/LibSepMinimal |
| principle of disjointness | 서로 구별됨의 원리 | lf/Tactics |
| principle of explosion / ex falso quodlibet | 폭발 원리 (ex falso quodlibet는 원어 유지) | lf/Logic |
| printer (QuickChick) | 출력기 | qc/Introduction |
| printer (Show) | 프린터 | qc/QuickChickTool |
| priority (instance) | 우선순위 | qc/Typeclasses |
| private function / private variable | 비공개 함수 / 비공개 변수 | vc/VSU_intro |
| private internal function | 비공개 내부 함수 | vc/VSU_triang |
| privatize (exports) | 비공개로 만들다 | vc/VSU_main |
| product (polymorphic pair) | 곱 | lf/Poly |
| product program | 곱 프로그램 | secf/Noninterference |
| productivity check | 생산성 검사 | plf/LibTactics |
| program approximation / approximates | 프로그램 근사 / 근사한다 | plf/Equiv |
| program partitioning | 프로그램 분할 | secf/StaticIFC, secf/Noninterference |
| projection (first/second) | 첫째 사영 / 둘째 사영 | plf/MoreStlc |
| proof by contradiction (argument by contradiction) | 귀류법 | lf/Logic |
| proof by reflection | 리플렉션에 의한 증명 | lf/Logic |
| proof checker | 증명 검사기 | lf/Preface |
| proof mode | 증명 모드 | vfa/Merge |
| proof obligation | 증명 의무 | slf/WPgen, plf/UseAuto, slf/Basic, lf/Logic, plf/Hoare2, slf/Triples, slf/LibSepReference, slf/Wand, slf/Affine, slf/Rules, slf/Himpl, lf/Auto, slf/Preface, vc/VSU_main, slf/WPsound, vc/Verif_triang |
| proof scripting mode | 증명 스크립트 모드 | lf/ProofObjects |
| proof strategy | 증명 전략 | lf/Tactics |
| proof system | 증명 체계 | lf/CurryHoward, plf/HoareAsLogic |
| proof theory / proof-theoretic | 증명 이론 / 증명 이론적 | plf/HoareAsLogic |
| proof tree | 증명 트리 | plf/HoareAsLogic |
| proper types / proper terms | 본래의 타입 / 본래의 항 | plf/RecordSub |
| propositional (formula) | 명제적 | lf/AltAuto |
| provability / provable | 증명 가능성 / 증명 가능한 | lf/CurryHoward |
| prover (the Rocq prover) | 증명기 (Rocq 증명기) | lf/Preface |
| public slice | 공개 슬라이스 | secf/StaticIFC, secf/Noninterference |
| pumping constant | 펌핑 상수 | lf/IndProp |
| push / pop (stack) | 푸시 / 팝 | vc/Verif_stack |
| quadratic time | 이차 시간 | vfa/SearchTree, vfa/Selection |
| quadratic-time | 이차 시간 | vfa/Sort |
| qualifier (eqn:) | 한정자 | lf/Tactics |
| quasi-deterministic | 준결정적 | slf/Triples |
| queue | 큐 | vfa/ADT |
| quicksort / heapsort | 퀵 정렬 / 힙 정렬 | vfa/Sort |
| random access | 임의 접근 | vfa/Trie |
| random seed | 무작위 시드 | qc/QuickChickInterface |
| random-number generation | 난수 생성 | slf/Rules |
| re-generalize | 다시 일반화하다 | lf/Tactics |
| reader monad | 리더 모나드 | qc/QC |
| realization (of a predicate) | 실현 | slf/Arrays |
| rebalance | 균형을 다시 잡다 | vfa/Redblack |
| Recap (section heading) | 되짚어 보기 | lf/Logic |
| Recommended Citation Format | 권장 인용 형식 | vc/Preface, vfa/Preface, qc/Preface |
| Recommended Reading | 추천 읽을거리 | qc/Postscript |
| recursive-descent parser | 재귀 하강 파서 | lf/ImpParser |
| recursor | 재귀자 | lf/Extraction |
| red-black invariant | 레드-블랙 불변식 | vfa/Redblack |
| redex | 축약 대상식 | plf/Norm |
| reducibility candidates | 축약 가능성 후보 | plf/Norm |
| reducible | 축약 가능한 | slf/Triples |
| Redux (section title) | 다시 보기 | plf/Equiv |
| reference cell | 참조 셀 | slf/Repr |
| reference implementation | 참조 구현 | vc/Hashfun |
| reference manual | 참조 매뉴얼 | qc/Preface |
| reference solution | 참조 해답 | plf/Typechecking |
| reference type | 참조 타입 | plf/References |
| refine (C program refines the functional model) | 정제하다 | vc/VSU_intro |
| refine / refinement | 정제하다 / 정제 | slf/Postscript |
| refinement proof | 정제 증명 | vc/Postscript |
| reflected in / reflects | 반영된다 / 반영한다 | lf/IndProp |
| regex matcher | 정규 표현식 매처 | lf/IndProp |
| register allocation | 레지스터 할당 | vfa/Color |
| register coalescing | 레지스터 병합 | vfa/Color |
| related work | 관련 연구 | slf/Bib |
| Relational Hoare Logic | 관계형 호어 논리 | secf/Noninterference |
| relative security | 상대적 보안 | secf/Postscript |
| release version | 배포판 | vfa/Preface |
| remains true / becomes false | 여전히 참 / 거짓이 됨 | plf/StlcProp |
| representation relation | 표현 관계 | vc/VSU_stdlib2 |
| representation type | 표현 타입 | vfa/ADT |
| residual program / residual command | 잔여 프로그램 / 잔여 명령 | plf/PE |
| Resources cited | 인용한 자료 | lf/Bib |
| RHS / right-hand side | 우변 | slf/Himpl |
| right adjoint | 오른쪽 수반 | vc/Verif_append2 |
| right-associative | 오른쪽 결합적 | lf/Poly |
| ring / field (algebraic structures) | 환 / 체 | lf/AltAuto |
| RO-permissions | 읽기 전용 권한 | slf/LibSepFmap |
| rule of thumb | 경험 법칙 | plf/UseAuto |
| run-time monitoring | 실행 시간 모니터링 | plf/Preface |
| runtime system | 런타임 시스템 | slf/Arrays, vc/Preface |
| runtime type error | 실행 시간 타입 오류 | plf/Types |
| safe substitution principle | 안전한 대체 원리 | plf/Sub |
| safety | 안전성 | slf/Triples |
| sample (a generator) | 표본을 뽑다 | qc/QuickChickInterface |
| sanity condition | 기본적인 정합성 조건 | plf/Records |
| saturated sets | 포화 집합 | plf/Norm |
| scrutinee | 조사 대상(scrutinee) | lf/Lists |
| scrutinee (of a match) | 검사 대상 식 | lf/Tactics |
| search depth | 탐색 깊이 | plf/UseAuto, lf/Auto |
| section (QuickChick test section) | 섹션 | qc/QuickChickTool |
| section (QuickChick tool Section annotation) | 섹션 | qc/QuickChickInterface |
| sectioning | 섹션 나누기 | qc/QuickChickTool |
| security type system | 보안 타입 시스템 | secf/Preface |
| selective SLH | 선택적 SLH | secf/SpecCT |
| self-composition | 자기 합성 | secf/Noninterference |
| semantic typing / semantic type | 의미론적 타이핑 / 의미론적 타입 | plf/Norm |
| sentinel / marker | 보초 / 표지 | plf/LibTactics |
| SEP clause / WITH clause | SEP 절 / WITH 절 | vc/VSU_main |
| SEP conjunct | SEP 논리곱 항 | vc/Verif_triang |
| separate compilation | 분할 컴파일 | lf/Induction |
| separating conjunct | 분리 논리곱 항 | vc/Verif_append2, vc/Verif_append1 |
| separating implication | 분리 함의 | vc/Verif_hash, vc/Verif_append2 |
| Separation Logic combinators | 분리 논리 조합자 | slf/WPsem |
| Separation Triple | 분리 삼중쌍 | slf/Hprop |
| sequence | 시퀀스 | vc/Verif_hash |
| sequence tactical | 순차 택티컬 | lf/AltAuto |
| sequent calculus | 시퀀트 계산법 | lf/CurryHoward |
| set | 집합 | vfa/BagPerm |
| set-builder notation | 조건 제시법 | vfa/ADT |
| setoid | 세토이드 | lf/Logic, lf/ProofObjects |
| Setup | 설치 | qc/Preface |
| shadowing (variable) | 변수 가림(shadowing) | slf/WPgen, lf/Imp |
| shallow embedding | 얕은 임베딩 | slf/Hprop, slf/Preface |
| sharing constraint | 공유 제약 | vfa/ADT |
| short circuit | 단락 | plf/Smallstep |
| short-circuit evaluation | 단락 평가 | lf/Imp |
| shorthand | 약칭 | plf/UseTactics |
| side condition / side equality | 곁가지 조건 / 곁가지 등식 | plf/LibTactics |
| sigma type | 시그마 타입 | vfa/ADT |
| singleton cell | 단일 셀 | vc/Verif_append2 |
| singleton heap (predicate) | 단일 힙 (술어) | slf/Hprop |
| singly / doubly linked list | 단일 연결 리스트 / 이중 연결 리스트 | vc/Verif_stack |
| sized generator | 크기 지정 생성기 | qc/QC, qc/TImp |
| skeleton (of a proof) | 골격 | plf/Hoare2 |
| smart constructor | 스마트 생성자 | slf/Repr, slf/LibSepReference |
| SMT solver | SMT 솔버 | slf/Preface, slf/Postscript |
| software artifact | 소프트웨어 산출물 | qc/QuickChickTool |
| software engineering | 소프트웨어 공학 | lf/Postscript |
| SOLUTION (non-exercise, problem/solution list) | 해결책 | vfa/SearchTree |
| solver | 해결기 | lf/Auto |
| sortedness | 정렬됨 / 정렬되어 있다는 사실 | vfa/Sort |
| source language | 소스 언어 | slf/LibSepMinimal |
| source program | 소스 프로그램 | slf/Triples |
| space leak | 공간 누수 | vc/VSU_triang |
| spatial (predicate/operator) | 공간 (술어/연산자) | vc/Verif_reverse |
| spatial assertion | 공간 단언 | vc/Verif_sumarray |
| specification triple / verification triple | 명세 삼중쌍 / 검증 삼중쌍 | slf/Basic |
| Spectre attacker | Spectre 공격자 | secf/Preface |
| spill | 스필 | vfa/Color |
| splittable / splittability | 분할 가능한 / 분할 가능성 | secf/Noninterference |
| star rating | 별점 | lf/Preface, vfa/Preface |
| star symbol (LibTactics tactic suffix) | 별 기호 | plf/UseAuto |
| state machine | 상태 기계 | lf/IndProp |
| state transformer | 상태 변환기 | secf/Noninterference |
| static analysis | 정적 분석 | slf/Postscript |
| static analyzer | 정적 분석기 | vc/Postscript |
| step-indexed | 단계 인덱스 | lf/ImpParser |
| step-indexed (evaluator/evaluation) | 단계 인덱스 (평가기/평가) | lf/ImpCEvalFun |
| stepping function | 단계 함수 | plf/Typechecking |
| strict order | 엄격한 순서 | vfa/Color |
| strict positivity requirement | 엄격한 양성 조건 | plf/Norm |
| strict subterm | 진부분항 | slf/WPgen |
| string converter / combinator | 문자열 변환기 / 조합자 | qc/Typeclasses |
| strong progress | 강한 진행 | plf/Smallstep, plf/Types |
| structurally decreasing | 구조적으로 감소하는 | vfa/Selection |
| stub definition | 임시 정의 | lf/Induction |
| stutter | 말을 더듬다 | lf/IndProp |
| subclass / superclass | 서브클래스 / 슈퍼클래스 | plf/Sub |
| subderivation | 하위 유도 | plf/Sub, plf/StlcProp, plf/RecordSub |
| subexpression | 부분식 | plf/MoreStlc |
| subinterface / superinterface | 서브인터페이스 / 슈퍼인터페이스 | plf/Sub |
| sublist | 부분 리스트 | vfa/Merge |
| subscript (an array) | 첨자를 붙이다 | vc/Verif_strlib |
| subscript (array) | 첨자 | vc/Verif_hash |
| subsequence | 부분 수열 | lf/IndProp |
| substitution context | 치환 문맥 | slf/WPgen |
| substructure | 하위 구조 | qc/Typeclasses |
| subterm | 부분항 | plf/StlcProp, plf/Typechecking |
| subtype relation | 서브타입 관계 | plf/Sub |
| successor | 후속자 | vc/Verif_triang |
| successor (Church/Peano) | 다음 수 | lf/Poly |
| successor case | 후속자 경우 | lf/Lists |
| superclass / subclass | 슈퍼클래스 / 서브클래스 | qc/Typeclasses |
| surface syntax | 표면 구문 | lf/Imp |
| symbol table | 심볼 테이블 | vfa/Trie |
| syntactic embedding | 구문적 임베딩 | vfa/Decide |
| table (ADT) | 테이블 | vfa/ADT |
| tagging / tagged value | 태그 붙이기 / 태그 붙은 값 | plf/MoreStlc |
| tail recursive | 꼬리 재귀적 | lf/Logic |
| tail-recursive | 꼬리 재귀 | vfa/SearchTree |
| taint tracking | 오염 추적 | secf/Noninterference |
| tautology | 항진식 | plf/LibTactics, lf/AltAuto, slf/Wand |
| teaching unit | 교육 단위 | slf/Preface |
| template (informal proof template) | 틀 | lf/IndPrinciples |
| term construct / language construct | 항 구성 요소 / 언어 구성 요소 | slf/WPsound |
| ternary tree | 삼진 트리 | qc/QC |
| Texan triple | 텍사스 삼중쌍 | slf/WPsem |
| thunk | 썽크 | plf/References |
| tilde (LibTactics tactic suffix) | 물결표 | plf/UseAuto |
| timing isolation | 타이밍 격리 | secf/Postscript |
| top (\Top) | 탑 | slf/Affine |
| top share | 최상위 지분 | vc/Verif_strlib |
| top-level function | 최상위 함수 | slf/WPgen |
| toplevel (OCaml) | 톱레벨 | vfa/Extract |
| totality | 전체성 | vfa/Merge |
| totality checker | 전체성 검사기 | qc/QC |
| totally ordered | 전순서로 정렬된 | vfa/Multiset |
| transition lemma | 전이 보조정리 | slf/LibSepSimpl |
| transparency (of an enforcement mechanism) | 투명성 | secf/Noninterference |
| transparent / transparency (enforcement) | 투명한 / 투명성 | secf/StaticIFC |
| triangular number | 삼각수 | vc/VSU_main, vc/Verif_triang, vc/Spec_triang |
| triple-dot mechanism (Proof with) | 점 세 개 메커니즘 | plf/UseAuto |
| triple-underscore / double-underscore symbol | 세 겹 밑줄 기호 / 두 겹 밑줄 기호 | plf/UseTactics |
| trivial (cycle) | 자명한 | lf/Rel |
| trusted computing base | 신뢰 컴퓨팅 기반 | lf/ProofObjects |
| Turing machine | 튜링 기계 | vfa/Decide |
| tutorial | 길잡이 | qc/Typeclasses |
| typability / typable | 타입 지정 가능성 / 타입을 지정할 수 있는 | lf/CurryHoward |
| type annotation inference | 타입 표기 추론 | lf/Poly |
| type argument synthesis | 타입 인자 합성 | lf/Poly |
| type assignment | 타입 할당 | plf/Norm |
| type cast | 타입 캐스트 | lf/CurryHoward |
| type environment | 타입 환경 | lf/CurryHoward |
| type former | 타입 형성자 | lf/ProofObjects |
| type operator | 타입 연산자 | plf/Stlc |
| type signature | 타입 시그니처 | vc/Spec_stack |
| type-checker | 타입 검사기 | secf/StaticIFC |
| type-checking assertion | 타입 검사 단언 | vc/Verif_hash |
| type-checking condition | 타입 검사 조건 | vc/Verif_sumarray |
| type-indexed | 타입으로 인덱스된 | plf/Norm |
| typing environment | 타이핑 환경 | lf/CurryHoward, qc/TImp |
| unary representation | 단항(unary) 표현 | vfa/Extract |
| unbundle / unbundling | 묶음 풀기 | qc/Typeclasses |
| uncurrying | 언커링 | lf/Poly |
| undefined behavior | 정의되지 않은 동작 | vc/Verif_reverse |
| underspecification | 덜 명시한 것 | vc/Verif_strlib |
| undirected graph | 무방향 그래프 | vfa/Color |
| unification variable | 단일화 변수 | plf/UseTactics, slf/Himpl |
| uninitialized | 초기화되지 않은 | vc/Verif_stack |
| uninitialized variable | 초기화되지 않은 변수 | plf/Equiv |
| uninterpreted function | 해석되지 않은 함수 | lf/Auto |
| union (C) | 공용체 | vc/VSU_stack, vc/Spec_stdlib |
| union (multiset) | 합집합 | vfa/Multiset |
| union (of maps) | 합집합 | vfa/SearchTree, slf/LibSepFmap |
| union (of maps/heaps) | 합집합 | slf/Hprop |
| uniqueness of types | 타입의 유일성 | plf/StlcProp |
| universal read gadget | 범용 읽기 가젯 | secf/Postscript |
| unroll (a loop) | (루프를) 펼치다 | plf/PE |
| untrusted host | 신뢰할 수 없는 호스트 | secf/StaticIFC |
| vacuous substitution | 공허한 치환 | plf/Stlc |
| valid pointer | 유효 포인터 | vc/Verif_reverse |
| value interpretation / term interpretation | 값 해석 / 항 해석 | plf/Norm |
| variable binding | 변수 바인딩 | plf/Stlc |
| vector | 벡터 | vfa/ADT |
| verification condition generator | 검증 조건 생성기 | plf/Hoare2 |
| vertical composition | 수직 합성 | vc/Verif_append2 |
| wand expression | 마법 지팡이 식 | vc/Verif_append2 |
| wand frame | 마법 지팡이 프레임 | vc/Verif_append2 |
| weakening rule | 약화 규칙 | slf/WPgen |
| weakest-precondition form | 최약 사전 조건 형태 | slf/Records |
| well-formedness | 올바른 형태 | plf/Records |
| well-formedness / well-formed | 올바른 형태 / 올바른 형태의 | plf/RecordSub |
| well-founded induction / well-founded order | 정초 귀납법 / 정초 순서 | slf/Repr |
| well-founded induction / well-founded relation | 정초 귀납법 / 정초 관계 | slf/Basic |
| well-founded relation | 정렬된(well-founded) 관계 | slf/LibSepReference |
| well-founded relation / well-founded induction | 정초 관계 / 정초 귀납 원리 | plf/LibTactics |
| width / depth / permutation subtyping | 너비 / 깊이 / 순열 서브타이핑 | plf/RecordSub |
| width subtyping | 너비 서브타이핑 | plf/Sub |
| work-around | 임시방편 | vc/VSU_triang |
| worklist | 작업 리스트 | vfa/Color |
| workload | 작업 부하 | vfa/Extract |
| worst-case performance | 최악의 경우 성능 | vfa/Extract |
| wrapper | 래퍼(wrapper) | lf/IndPrinciples |
| x-lemma | x-보조정리 | slf/WPgen |
| x-tactic | x-택틱 | slf/WPgen |
| x-tactics | x-택틱 | slf/Basic, slf/Rules |
