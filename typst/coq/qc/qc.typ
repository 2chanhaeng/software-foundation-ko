// QC: QuickChick의 핵심: 이 판의 몫. 본문은 /common/qc/qc.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/qc/qc.typ": qc
#show: chapter
#let linked = link-table(read("qc.links.tsv"))

#let ids = (
  "QC": <qc-QC>,
  "생성기": <qc-QC-lab52>,
  "G 모나드": <qc-QC-lab53>,
  "기본 생성기": <qc-QC-lab54>,
  "리스트": <qc-QC-lab56>,
  "사용자 정의 생성기": <qc-QC-lab57>,
  "검사기": <qc-QC-lab60>,
  "축소": <qc-QC-lab61>,
  "연습문제: 삼진 트리": <qc-QC-lab62>,
  "모두 합치기": <qc-QC-lab67>,
  "크기 지정 생성기": <qc-QC-lab68>,
  "자동화": <qc-QC-lab70>,
  "통계 수집": <qc-QC-lab71>,
  "사전 조건 다루기": <qc-QC-lab73>,
  "또 다른 사전 조건: 이진 탐색 트리": <qc-QC-lab75>,
)

#let parts = (
  // QC
  // 생성기
  // G 모나드
  "G 모나드 1": [
QuickChick에서 어떤 타입 `A`의 원소를 만드는 생성기는 `G` `A` 타입에 속합니다. 직관적으로 이 타입은 무작위 시드를 받아 `A`의 원소를 내놓는 함수들을 나타냅니다. 아래에서 보겠지만 `G`는 실제로는 이보다 조금 더 많은 것을 담고 있습니다. 하지만 지금은 이 정도 직관으로 충분합니다.
],
  "G 모나드 2": [
QuickChick은 생성기를 만드는 기본 연산을 여럿 제공합니다. 먼저 `returnGen`은 상수 값 하나를 받아, 항상 그 값을 돌려주는 생성기를 만들어 냅니다.
],
  "G 모나드 3": ```coq
Check returnGen.
```,
  "G 모나드 4": ```
     ===> returnGen : ?A -> G ?A
```,
  "G 모나드 5": [
`Sample` 명령을 사용하면 이 생성기가 어떻게 동작하는지 볼 수 있습니다. 이 명령은 생성기 인자에 서로 다른 무작위 시드를 여러 개 넣어 봅니다.
],
  "G 모나드 6": ```coq
(* Sample (returnGen 42). *)
```,
  "G 모나드 7": ```
     ===> [42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42]
```,
  "G 모나드 8": ```coq
Check bindGen.
```,
  "G 모나드 9": ```
     ===> bindGen : G ?A -> (?A -> G ?B) -> G ?B
```,
  "G 모나드 10": [
이 두 기본 연산이 있으면 `G`를 `Monad` 타입클래스의 인스턴스로 만들 수 있습니다.
],
  "GMonad": linked(1)[```coq
Section GMonadDef.

Instance GMonad : `{Monad G} | 3 :=
  {
    ret := @returnGen;
    bind := @bindGen
  }.

End GMonadDef.
```],
  // 기본 생성기
  "기본 생성기 1": [
QuickChick은 "순서가 있는 타입"을 위한 기본 생성기를 여럿 제공하며, 이들은 `choose` 조합자(combinator)를 통해 사용합니다.
],
  "기본 생성기 2": ```coq
Check @choose.
```,
  "기본 생성기 3": ```
     ===>
     @choose
     : forall G : Type -> Type,
       Producer G ->
       forall A : Type,
       ChoosableFromInterval A -> A * A -> G A
```,
  "기본 생성기 4": [
`ChoosableFromInterval` 타입클래스는 자연수나 정수(`Z`)처럼, 주어진 구간에서 원소를 무작위로 생성하는 것이 의미 있는 기본 타입 `A`를 나타냅니다. `Producer` 타입클래스는 생성기를 일반화하면서 열거기(enumerator)까지 아우르는 QuickChick의 또 다른 추상화입니다. 지금은 무시해도 괜찮습니다.
],
  "기본 생성기 5": ```coq
Print ChoosableFromInterval.
```,
  "기본 생성기 6": ```
     ===>
     Record ChoosableFromInterval (A : Type) : Type :=
       Build_ChoosableFromInterval
       { super : Ord A;
         randomR : A * A -> RandomSeed -> A * RandomSeed;
         ...
       }.
```,
  "기본 생성기 7": ```coq
(* Sample (choose (0,10)). *)
```,
  "기본 생성기 8": ```
     ===> [ 1, 2, 1, 9, 8, 10, 3, 6, 0, 1, 8 ]
```,
  "연습문제 cfi": body => [
==== 연습문제: 별 1개, 표준, 선택 (cfi) <qc-QC-lab55>

#body
],
  "기본 생성기 9": [
`ChoosableFromInterval`의 전체 정의를 출력해 보세요. 그 의미를 이해할 수 있나요? ☐
],
  // 리스트
  "리스트 1": [
리스트는 매우 흔히 쓰이는 복합 데이터 타입이기 때문에 QuickChick에는 리스트 전용 조합자 `listOf`와 `vectorOf`가 있습니다.
],
  "리스트 2": ```coq
Check listOf.
```,
  "리스트 3": ```
     ===> listOf : G ?A -> G (list ?A)
```,
  "리스트 4": ```coq
(* Sample (listOf (choose (0,4))). *)
```,
  "리스트 5": ```
     ===>
      [ [ 0, 3, 2, 0 ],
        [ 1, 3, 4, 1, 0, 3, 0, 2, 2, 3, 2, 2, 2, 0, 4, 2, 3, 0, 1 ],
        [ 3, 4, 3, 1, 2, 4, 4, 1, 0, 3, 4, 3, 2, 2, 4, 4, 1 ],
        [ 0 ],
        [ 4, 2, 3 ],
        [ 3, 3, 4, 0, 1, 4, 3, 2, 4, 1 ],
        [ 0, 4 ],
        [  ],
        [ 1, 0, 1, 3, 1 ],
        [ 0, 0 ],
        [ 1, 4 ],
        [ 4, 3, 2, 0, 2, 2, 4, 0 ],
        [ 1, 1, 0, 0, 1, 4 ],
        [ 2, 0, 2, 1, 3, 3 ],
        [ 4, 3, 3, 0, 1 ],
        [ 3, 3, 3 ],
        [ 3, 2, 4 ],
        [ 1, 2 ],
        [  ],
        [  ] ]
```,
  "리스트 6": [
두 번째 조합자 `vectorOf`는 생성할 리스트의 길이를 나타내는 수 인자 `n`을 추가로 받습니다.
],
  "리스트 7": ```coq
Check vectorOf.
```,
  "리스트 8": ```
     ===> vectorOf : nat -> G ?A -> G (list ?A)
```,
  "리스트 9": ```coq
(* Sample (vectorOf 3 (choose (0,4))). *)
```,
  "리스트 10": ```
     ===>
      [ [0, 1, 4],
        [1, 1, 0],
        [3, 3, 3],
        [0, 2, 1],
        [1, 3, 2],
        [3, 3, 0],
        [3, 0, 4],
        [2, 3, 3],
        [3, 2, 4],
        [1, 2, 3],
        [2, 0, 4]  ]
```,
  "리스트 11": [
내부적으로 `G` `A`는 `nat` `→` `RandomSeed` `→` `A`의 동의어일 뿐입니다.
],
  "G": linked(2)[```coq
Module DefineG.

Inductive G (A:Type) : Type :=
| MkG : (nat → RandomSeed → A) → G A.
Arguments MkG {A}.

End DefineG.
```],
  "리스트 12": [
QuickChick은 반례를 찾을 때 크기 상한 `n`에 점점 더 큰 값을 넣어 보면서 탐색 공간의 더 깊은 곳까지 차츰 살펴봅니다.
],
  // 사용자 정의 생성기
  "color": linked(3)[```coq
Inductive color := Red | Green | Blue | Yellow.
```],
  "show_color": linked(4)[```coq
#[export] Instance show_color : Show color :=
  {| show c :=
       match c with
         | Red    ⇒ "Red"
         | Green  ⇒ "Green"
         | Blue   ⇒ "Blue"
         | Yellow ⇒ "Yellow"
       end
  |}.
```],
  "사용자 정의 생성기 1": ```coq
Check elems_.
```,
  "genColor'": linked(5)[```coq
Definition genColor' : G color :=
  elems_ Red [ Red ; Green ; Blue ; Yellow ].

(* Sample genColor'. *)
```],
  "사용자 정의 생성기 2": ```
     ===>
   [Red, Green, Blue, Blue, Red, Yellow, Blue, Red, Blue, Blue, Red]
```,
  "사용자 정의 생성기 3": [
`elems_`의 첫 번째 인자는 기본 결과 역할을 합니다. 리스트 인자가 비어 있지 않으면 `elems_`는 항상 그 리스트의 원소 하나를 고르는 생성기를 돌려주고, 비어 있으면 항상 기본 객체를 돌려주는 생성기를 돌려줍니다. 이렇게 하면 Rocq의 전체성 검사기(totality checker)는 만족하지만, 보통 두 번째 인자로는 비어 있지 않은 상수 리스트를 넘기게 되므로 `elems_`는 쓰기가 조금 번거롭습니다.
],
  "사용자 정의 생성기 4": [
흔한 경우를 더 매끄럽게 처리할 수 있도록, QuickChick은 기본 원소를 자동으로 뽑아내는 편리한 표기법을 제공합니다.
],
  "사용자 정의 생성기 5": ```
     " 'elems' [ x ] "
         := elems_ x (cons x nil)
     " 'elems' [ x ; y ] "
         := elems_ x (cons x (cons y nil))
     " 'elems' [ x ; y ; .. ; z ] "
         := elems_ x (cons x (cons y (.. (cons z nil))))
```,
  "genColor": linked(6)[```coq
Definition genColor : G color :=
  elems [ Red ; Green ; Blue ; Yellow ].

(* Sample genColor. *)
```],
  "사용자 정의 생성기 6": ```
     ===> [Red, Green, Blue, Blue, Red, Yellow, Blue, Red, Blue, Blue, Red]
```,
  "사용자 정의 생성기 7": [
더 복잡한 대수적 데이터 타입(ADT)을 위해 QuickChick은 더 많은 조합자를 제공합니다.
],
  "Tree": linked(7)[```coq
Inductive Tree A :=
| Leaf : Tree A
| Node : A → Tree A → Tree A → Tree A.

Arguments Leaf {A}.
Arguments Node {A} _ _ _.
```],
  "사용자 정의 생성기 8": [
트리 생성기로 넘어가기 전에, 이번에도 간단한 `Show` 인스턴스를 하나 정의합니다. (지역 `let` `fix` 선언이 필요한 이유는 Rocq의 타입클래스가 Haskell의 타입클래스와 달리 자동으로 재귀적이지 않기 때문입니다. 대신 `aux`를 별도의 최상위 `Fixpoint`로 정의해도 됩니다.)
],
  "showTree": linked(8)[```coq
#[export] Instance showTree {A} `{_ : Show A} : Show (Tree A) :=
  {| show := let fix aux t :=
       match t with
         | Leaf ⇒ "Leaf"
         | Node x l r ⇒
             "Node (" ++ show x ++ ") ("
                      ++ aux l ++ ") ("
                      ++ aux r ++ ")"
       end
     in aux
  |}.
```],
  "사용자 정의 생성기 9": ```coq
Check oneOf_.
```,
  "사용자 정의 생성기 10": ```
     ===> oneOf_ : G ?A -> list (G ?A) -> G ?A
```,
  "사용자 정의 생성기 11": [
이 조합자는 기본 생성기 하나와 생성기 리스트를 받아, 리스트에서 생성기 하나를 균등하게 무작위로 고릅니다(리스트가 비어 있으면 기본 생성기에서 고릅니다). `elems_`와 마찬가지로 QuickChick은 이 기본 원소를 감추는 더 편리한 표기법 `oneOf`를 제공합니다.
],
  "사용자 정의 생성기 12": ```
     Fixpoint genTree {A} (g : G A) : G (Tree A) :=
        oneOf [ ret Leaf ;;
                liftM3 Node g (genTree g) (genTree g) ].
```,
  "genTreeSized": linked(9)[```coq
Fixpoint genTreeSized {A} (sz : nat) (g : G A) : G (Tree A) :=
  match sz with
    | O ⇒ ret Leaf
    | S sz' ⇒
        oneOf [
          ret Leaf ;
          liftM3 Node g (genTreeSized sz' g) (genTreeSized sz' g)
        ]
  end.

(* Sample (genTreeSized 3 (choose(0,3))). *)
```],
  "사용자 정의 생성기 13": ```
     ===>
       [ Leaf,
         Leaf,
         Node (3) (Node (0) (Leaf) (Leaf))
                  (Node (2) (Leaf) (Node (3) (Leaf) (Leaf))),
         Leaf,
         Leaf,
         Leaf,
         Node (1) (Leaf) (Node (1) (Leaf) (Node (0) (Leaf) (Leaf))),
         Leaf,
         Node (3) (Leaf) (Leaf),
         Node (1) (Leaf) (Leaf),
         Leaf,
         Leaf,
         Node (0) (Leaf) (Node (0) (Leaf) (Node (2) (Leaf) (Leaf))),
         Node (0) (Node (2) (Node (3) (Leaf) (Leaf)) (Leaf)) (Leaf),
         Node (0) (Leaf) (Leaf),
         Leaf,
         Leaf,
         Leaf,
         Leaf,
         Leaf ]
```,
  "사용자 정의 생성기 14": [
표현력이 더 풍부한 QuickChick 조합자(`freq_`)를 사용해 분포를 `Node` 쪽으로 치우치게 하면 더 큰 트리를 더 자주 얻을 수 있습니다.
],
  "사용자 정의 생성기 15": ```coq
Check freq_.
```,
  "사용자 정의 생성기 16": ```
     ===> freq_ : G ?A -> list (nat * G ?A) -> G ?A
```,
  "사용자 정의 생성기 17": [
`oneOf`와 마찬가지로 보통은 편리한 파생 표기법(`freq`)을 씁니다. 이 표기법은 생성기들의 리스트를 받는데, 각 생성기에는 그 생성기의 가중치 역할을 하는 자연수가 붙어 있습니다. 예를 들어 다음 생성기에서는 1 / (sz + 1)의 비율로 `Leaf`가 생성되고, 나머지 sz / (sz + 1)의 비율로 `Node`가 생성됩니다.
],
  "genTreeSized'": linked(10)[```coq
Fixpoint genTreeSized' {A} (sz : nat) (g : G A) : G (Tree A) :=
  match sz with
    | O ⇒ ret Leaf
    | S sz' ⇒
        freq [ (1,  ret Leaf) ;
               (sz, liftM3 Node g (genTreeSized' sz' g)
                                  (genTreeSized' sz' g))
             ]
  end.

(* Sample (genTreeSized' 3 (choose(0,3))). *)
```],
  "사용자 정의 생성기 18": ```
     ===>
         [ Node (3) (Node (1) (Node (3) (Leaf) (Leaf)) (Leaf))
                    (Node (0) (Leaf) (Node (3) (Leaf) (Leaf))),
           Leaf,
           Node (2) (Node (1) (Leaf) (Leaf)) (Leaf),
           Node (0) (Leaf) (Node (0) (Node (2) (Leaf) (Leaf))
                                     (Node (0) (Leaf) (Leaf))),
           Node (1) (Node (2) (Leaf) (Node (0) (Leaf) (Leaf))) (Leaf),
           Node (0) (Node (0) (Leaf) (Node (3) (Leaf) (Leaf)))
                    (Node (2) (Leaf) (Leaf)),
           Node (1) (Node (3) (Node (2) (Leaf) (Leaf)) (Node (3) (Leaf) (Leaf)))
                    (Node (1) (Leaf) (Node (2) (Leaf) (Leaf))),
           Node (0) (Node (0) (Node (0) (Leaf) (Leaf)) (Node (1) (Leaf) (Leaf)))
                    (Node (2) (Node (3) (Leaf) (Leaf)) (Node (0) (Leaf) (Leaf))),
           Node (2) (Node (2) (Leaf) (Leaf)) (Node (1) (Node (2) (Leaf) (Leaf))
                                                       (Node (2) (Leaf) (Leaf))),
           Node (2) (Node (3) (Node (2) (Leaf) (Leaf)) (Leaf))
                    (Node (0) (Node (2) (Leaf) (Leaf)) (Leaf)),
           Leaf,
           Node (2) (Node (3) (Node (3) (Leaf) (Leaf)) (Leaf)) (Leaf),
           Leaf,
           Node (1) (Leaf) (Leaf),
           Leaf,
           Node (1) (Node (2) (Leaf) (Node (3) (Leaf) (Leaf)))
                    (Node (0) (Leaf) (Node (1) (Leaf) (Leaf))),
           Leaf,
           Node (3) (Node (0) (Node (0) (Leaf) (Leaf)) (Leaf))
                    (Node (0) (Leaf) (Node (2) (Leaf) (Leaf))),
           Node (2) (Node (2) (Node (0) (Leaf) (Leaf)) (Leaf))
                    (Node (1) (Leaf) (Node (2) (Leaf) (Leaf))),
           Leaf ]
```,
  "연습문제 genListSized": body => [
==== 연습문제: 별 2개, 표준 (genListSized) <qc-QC-lab58>

#body
],
  "사용자 정의 생성기 19": ```coq
(* 여기를 채우세요 *)
☐
```,
  "연습문제 genColorOption": body => [
==== 연습문제: 별 3개, 표준 (genColorOption) <qc-QC-lab59>

#body
],
  "사용자 정의 생성기 20": ```coq
(* 여기를 채우세요 *)
☐
```,
  // 검사기
  "mirror": linked(11)[```coq
Fixpoint mirror {A : Type} (t : Tree A) : Tree A :=
  match t with
    | Leaf ⇒ Leaf
    | Node x l r ⇒ Node x (mirror r) (mirror l)
  end.
```],
  "검사기 1": [
`mirror`에 대한 속성을 세우려면 트리에 대한 구조적 동등성 검사가 필요합니다. `Dec` 타입클래스와 `dec_eq` 택틱을 쓰면 최소한의 노력으로 이것을 얻을 수 있습니다.
],
  "eq_dec_tree": linked(12)[```coq
#[export] Instance eq_dec_tree (t₁ t₂ : Tree nat) : Dec (t₁ = t₂).
Proof. constructor; dec_eq. Defined.
```],
  "mirrorP": linked(13)[```coq
Definition mirrorP (t : Tree nat) := (mirror (mirror t)) = t?.
```],
  "검사기 2": [
(실제 QuickChick 정의를 단순화한 버전을 보여 줄 수 있도록 연습용 모듈을 하나 열겠습니다.)
],
  "검사기 3": linked(14)[```coq
Module CheckerPlayground1.
```],
  "Result": linked(15)[```coq
Inductive Result := Success | Failure.

#[export] Instance showResult : Show Result :=
  {
    show r := match r with Success ⇒ "Success" | Failure ⇒ "Failure" end
  }.
```],
  "Checker": linked(16)[```coq
Definition Checker := G Result.
```],
  "Checkable": linked(17)[```coq
Class Checkable A :=
  {
    checker : A → Checker
  }.
```],
  "checkableBool": linked(18)[```coq
#[export] Instance checkableBool : Checkable bool :=
  {
    checker b := if b then ret Success else ret Failure
  }.
```],
  "검사기 4": [
(`Sample`을 하려면 연습용 모듈에서 빠져나와야 합니다. `Sample`은 내부적으로 OCaml로의 추출을 통해 구현되는데, 이 방식은 보통 `Module` 안에서는 동작하지 않기 때문입니다.)
],
  "검사기 5": linked(19)[```coq
End CheckerPlayground1.

(* Sample (CheckerPlayground1.checker true). *)
```],
  "검사기 6": ```
     ===>
      [Success, Success, Success, Success, Success, Success, Success,
       Success, Success, Success, Success]
```,
  "검사기 7": ```coq
(* Sample (CheckerPlayground1.checker false). *)
```,
  "검사기 8": ```
     ===>
      [Failure, Failure, Failure, Failure, Failure, Failure, Failure,
       Failure, Failure, Failure, Failure]
```,
  "checkableDec": linked(20)[```coq
Module CheckerPlayground2.
Export CheckerPlayground1.

#[export] Instance checkableDec `{P : Prop} `{Dec P} : Checkable P :=
  {
    checker p := if P? then ret Success else ret Failure
  }.
```],
  "검사기 9": [
(이 정의는 인자 `p`를 사용하지 않아서 조금 이상해 보입니다. `p`에 담긴 모든 정보는 이미 `P`에 들어 있다는 것이 직관입니다!)
],
  "검사기 10": [
이제 (결정 가능한) 추측을 두어 개 세워 봅시다.
],
  "c₁": linked(21)[```coq
Conjecture c₁ : 0 = 42.
Conjecture c₂ : 41 + 1 = 42.

End CheckerPlayground2.
```],
  "검사기 11": [
결정 가능한 `Prop`에 대한 `Checkable` 인스턴스에서 다소 놀라운 점은, 이것들이 _추측_일 뿐인데도(우리가 증명하지 않았으므로 Rocq가 내부적으로 갖고 있는 "증거"는 인스턴스화되지 않은 "evar"일 뿐입니다) 이것들로부터 검사기를 만들고 그 검사기에서 샘플링할 수 있다는 것입니다! (왜 그럴까요? 기술적으로는 결정 가능한 속성에 대한 `Checkable` 인스턴스가 자신의 인자를 들여다보지 않기 때문입니다.)
],
  "검사기 12": ```coq
(*  Sample (CheckerPlayground1.checker CheckerPlayground2.c1). *)
```,
  "검사기 13": ```
     ===>
      [Failure, Failure, Failure, Failure, Failure, Failure, Failure,
       Failure, Failure, Failure, Failure]
```,
  "검사기 14": ```coq
(* Sample (CheckerPlayground1.checker CheckerPlayground2.c2). *)
```,
  "검사기 15": ```
     ===>
      [Success, Success, Success, Success, Success, Success, Success,
       Success, Success, Success, Success]
```,
  "검사기 16": [
이번에도 직관은 이렇습니다. 우리가 증명을 제시하지는 않았지만(첫 번째 경우에는 제시할 수도 없었겠지요!), 이 추측들은 결정 가능하므로 Rocq는 각각에 대한 증명이나 반증을 이미 "알고" 있습니다.
],
  "검사기 17": linked(22)[```coq
Module CheckerPlayground3.
Import CheckerPlayground2.
```],
  "forAll": linked(23)[```coq
Definition forAll {A B : Type} `{Checkable B}
             (g : G A) (f : A → B)
           : Checker :=
  a <- g ;;
  checker (f a).

End CheckerPlayground3.
```],
  "isRed": linked(24)[```coq
Definition isRed c :=
  match c with
    Red ⇒ true
  | _ ⇒ false
  end.
```],
  "검사기 18": ```coq
(* Sample (CheckerPlayground3.forAll genColor isRed). *)
```,
  "검사기 19": ```
     ===>
      [Success, Failure, Failure, Failure, Success, Failure,
       Failure, Success, Failure, Failure, Success]
```,
  "검사기 20": ```coq
(*
Sample (CheckerPlayground3.forAll
          (genTreeSized' 3 (choose(0,3)))
          mirrorP).
*)
```,
  "검사기 21": ```
     ===>
      [Success, Success, Success, Success, Success, Success, Success,
       Success, Success, Success, Success]
```,
  "faultyMirrorP": linked(25)[```coq
Definition faultyMirrorP (t : Tree nat) := (mirror t) = t ?.

(*
Sample (CheckerPlayground3.forAll
          (genTreeSized' 3 (choose(0,3)))
          faultyMirrorP).
*)
```],
  "검사기 22": ```
     ===>
      [Failure, Success, Failure, Success, Success, Success, Failure,
       Success, Failure, Failure, Success]
```,
  "showResult": linked(26)[```coq
Module CheckerPlayground4.

Inductive Result :=
  | Success : Result
  | Failure : ∀ {A} `{Show A}, A → Result.

#[export] Instance showResult : Show Result :=
  {
    show r := match r with
                Success ⇒ "Success"
              | Failure a ⇒ "Failure: " ++ show a
              end
  }.

Definition Checker := G Result.

Class Checkable A :=
  {
    checker : A → Checker
  }.

#[export] Instance showUnit : Show unit :=
  {
    show u := "tt"
  }.
```],
  "검사기 23": [
`bool` 검사기와 `Dec` 검사기의 실패 경우에는 `Failure` 말고는 기록할 것이 없으므로, "실패 이유"로 `tt`(`unit` 타입의 유일한 값)를 넣습니다.
],
  "검사기 24": linked(27)[```coq
#[export] Instance checkableBool : Checkable bool :=
  {
    checker b := if b then ret Success else ret (Failure tt)
  }.

#[export] Instance checkableDec `{P : Prop} `{Dec P} : Checkable P :=
  {
    checker p := if P? then ret Success else ret (Failure tt)
  }.
```],
  "검사기 25": linked(28)[```coq
Definition forAll {A B : Type} `{Show A} `{Checkable B}
                  (g : G A) (f : A → B)
                : Checker :=
  a <- g ;;
  r <- checker (f a) ;;
  match r with
    Success ⇒ ret Success
  | Failure b ⇒ ret (Failure (a,b))
  end.
```],
  "검사기 26": [
단순히 `Failure` `a`를 돌려주는 대신, `a`를 `f` `a`가 실패한 이유를 설명하는 `b`와 함께 묶어 둔다는 점에 유의하세요. 이렇게 하면 `forAll`을 여러 개 이어서 쓰고 그 결과를 모두 중첩된 튜플에 담을 수 있습니다.
],
  "검사기 27": linked(29)[```coq
End CheckerPlayground4.

(*
Sample (CheckerPlayground4.forAll
          (genTreeSized' 3 (choose(0,3)))
          faultyMirrorP).
*)
```],
  "검사기 28": ```
     ===>
      [Failure: (Node (2) (Node (3) (Node (2) (Leaf) (Leaf)) (Leaf))
                          (Node (0) (Node (2) (Leaf) (Leaf)) (Leaf)), tt),
      Success,
      Failure: (Node (2) (Node (3) (Node (3) (Leaf) (Leaf)) (Leaf)) (Leaf), tt),
      Success, Success, Success,
      Failure: (Node (1) (Node (2) (Leaf) (Node (3) (Leaf) (Leaf)))
                         (Node (0) (Leaf) (Node (1) (Leaf) (Leaf))), tt),
      Success,
      Failure: (Node (3) (Node (0) (Node (0) (Leaf) (Leaf)) (Leaf))
                         (Node (0) (Leaf) (Node (2) (Leaf) (Leaf))), tt),
      Failure: (Node (2) (Node (2) (Node (0) (Leaf) (Leaf)) (Leaf))
                         (Node (1) (Leaf) (Node (2) (Leaf) (Leaf))), tt),
      Success]
```,
  "검사기 29": [
생성기에서 반복해서 샘플링하는 것이 바로 `QuickChick` 명령이 하는 일입니다. 다만 정해진 개수의 테스트를 실행해 그 결과를 리스트로 돌려주는 대신, 첫 번째 반례를 찾을 때까지만 테스트를 실행합니다.
],
  "검사기 30": ```coq
(*
QuickChick
  (forAll
     (genTreeSized' 3 (choose(0,3)))
     faultyMirrorP).
*)
```,
  "검사기 31": ```
     ===>
     QuickChecking (forAll (genTreeSized' 3 (choose (0, 3))) faultyMirrorP)

     Node (0) (Node (0) (Node (2) (Leaf) (Leaf))
                        (Node (1) (Leaf) (Leaf)))
              (Node (1) (Node (0) (Leaf) (Leaf)) (Leaf))

     *** Failed after 1 tests and 0 shrinks. (0 discards)
```,
  // 축소
  "축소 1": [
`A` `→` `list` `A` 타입의 축소 함수 `s`와, 어떤 속성 `P`를 거짓으로 만든다고 알려진 `A` 타입의 값 `x`가 주어지면, QuickChick은 다른 반례를 찾을 때까지 `s` `x`의 모든 원소에 대해 `P`를 시험합니다. 그리고 새 반례에서 출발해 이 과정을 반복하다가, `x`는 속성 `P`를 만족하지 못하지만 `s` `x`의 모든 원소는 만족하는 지점에 이르면 멈춥니다. 이 `x`가 "국소적으로 최소인" 반례입니다.
],
  "축소 2": [
분명히 이 탐욕 알고리즘은 모든 `x`에 대해 `s` `x`의 모든 원소가 `x`보다 엄격하게 "작을" 때만 제대로 동작합니다. 즉 `x`의 타입에 어떤 전순서가 있어서 `s`가 그 순서에 대해 엄격하게 감소해야 합니다. 이것이 축소기가 올바르기 위한 기본 요건입니다. QuickChick이 자동으로 유도하는 축소기는 모두 이 요건을 보장하지만, 축소기를 직접 만든다면 이 요건을 지키도록 주의해야 합니다.
],
  "shrinkColor": linked(30)[```coq
#[export] Instance shrinkColor : Shrink color :=
  {
    shrink c :=
      match c with
      | Red ⇒ [ ]
      | Green ⇒ [ Red ]
      | Blue ⇒ [ Red; Green ]
      | Yellow ⇒ [ Red; Green; Blue ]
      end
  }.
```],
  "축소 3": [
대부분의 경우 축소 함수는 주어진 원소보다 "딱 한 단계" 작은 원소들을 돌려주어야 합니다. 예를 들어 QuickChick이 제공하는 리스트의 기본 축소 함수를 살펴봅시다.
],
  "축소 4": ```coq
Print shrinkList.
```,
  "축소 5": ```
     ===>
       shrinkList =
         fun (A : Type) (H : Shrink A) =>
            {| shrink := shrinkListAux shrink |}
       : forall A : Type, Shrink A -> Shrink (list A)
```,
  "축소 6": ```coq
Print shrinkListAux.
```,
  "축소 7": ```
     ===>
       shrinkListAux =
         fix shrinkListAux (A : Type) (shr : A -> list A) (l : list A) :
           list (list A) :=
           match l with
           | [] => []
           | x :: xs =>
               ((xs :: map (fun xs' : list A => x :: xs')
                           (shrinkListAux A shr xs)) ++
                map (fun x' : A => x' :: xs) (shr x))
           end
       : forall A : Type, (A -> list A) -> list A -> list (list A)
```,
  "축소 8": [
빈 리스트는 그보다 작은 리스트가 없으므로 축소할 수 없습니다. cons 셀은 세 가지 방법으로 축소할 수 있습니다. 리스트의 꼬리를 돌려주거나, 머리는 그대로 두고 꼬리를 축소하거나, 꼬리는 그대로 두고 머리를 축소하는 것입니다. 귀납적으로 생각하면 이 과정으로 더 작은 리스트를 모두 생성할 수 있습니다.
],
  "축소 9": [
(전문가의 팁: 축소기는 "한 단계 작은" 값을 돌려주어야 한다는 조언을 조금 다듬자면, 클 수도 있는 자료 구조의 경우 축소기가 "약간 작은" 구조를 모두 돌려줄 뿐 아니라 "훨씬 작은" 구조도 한두 개 돌려주면 성능이 크게 좋아질 때가 있습니다. 예를 들어 `2`보다 큰 수 `x`는 `0;` `x` `div` `2;` `pred` `x`로 축소할 수 있습니다.)
],
  "shrinkTreeAux": linked(31)[```coq
Open Scope list.
Fixpoint shrinkTreeAux {A}
              (s : A → list A) (t : Tree A)
            : list (Tree A) :=
  match t with
    | Leaf ⇒ []
    | Node x l r ⇒ [l] ++ [r] ++
                    map (fun x' ⇒ Node x' l r) (s x) ++
                    map (fun l' ⇒ Node x l' r) (shrinkTreeAux s l) ++
                    map (fun r' ⇒ Node x l r') (shrinkTreeAux s r)
  end.

#[export] Instance shrinkTree {A} `{Shrink A} : Shrink (Tree A) :=
  {| shrink x := shrinkTreeAux shrink x |}.
```],
  "축소 10": [
`shrinkTree`가 있으면 `forAllShrink` 속성 조합자를 사용해 `faultyMirrorP` 같은 속성을 테스트할 수 있습니다. 이 조합자는 축소기를 추가 인자로 받는 `forAll`의 변형입니다.
],
  "축소 11": ```coq
(*
  QuickChick
       (forAllShrink
          (genTreeSized' 5 (choose (0,5)))
          shrink
          faultyMirrorP).
*)
```,
  "축소 12": ```
     ===>
       Node (0) (Leaf) (Node (0) (Leaf) (Leaf))

       *** Failed! After 1 tests and 8 shrinks
```,
  // 연습문제: 삼진 트리
  "TernaryTree": linked(32)[```coq
Inductive TernaryTree A :=
| TLeaf : TernaryTree A
| TNode :
    A → TernaryTree A → TernaryTree A → TernaryTree A → TernaryTree A.

Arguments TLeaf {A}.
Arguments TNode {A} _ _ _ _.
```],
  "tern_mirror": linked(33)[```coq
Fixpoint tern_mirror {A : Type} (t : TernaryTree A) : TernaryTree A :=
  match t with
    | TLeaf ⇒ TLeaf
    | TNode x l m r ⇒ TNode x (tern_mirror r) m (tern_mirror l)
  end.
```],
  "연습문제 show_tern_tree": body => [
==== 연습문제: 별 1개, 표준 (show\_tern\_tree) <qc-QC-lab63>

#body
],
  "연습문제: 삼진 트리 1": ```coq
(* 여기를 채우세요 *)
☐
```,
  "연습문제 gen_tern_tree": body => [
==== 연습문제: 별 2개, 표준 (gen\_tern\_tree) <qc-QC-lab64>

#body
],
  "연습문제: 삼진 트리 2": ```coq
(* 여기를 채우세요 *)
```,
  "연습문제: 삼진 트리 3": [
다음 줄은 nat 삼진 트리를 여럿 생성해야 합니다.
],
  "연습문제: 삼진 트리 4": ```coq
(* Sample (@genTernTreeSized nat 3 (choose (0,10))). *)
☐
```,
  "연습문제 shrink_tern_tree": body => [
==== 연습문제: 별 2개, 표준 (shrink\_tern\_tree) <qc-QC-lab65>

#body
],
  "연습문제: 삼진 트리 5": ```coq
(* 여기를 채우세요 *)
☐
```,
  "direction": linked(34)[```coq
Inductive direction := Left | Middle | Right.
```],
  "traverse_node": linked(35)[```coq
Definition traverse_node {A} (t:direction) (l m r: TernaryTree A) :=
  match t with
  | Left ⇒ l
  | Middle ⇒ m
  | Right ⇒ r
  end.
```],
  "path": linked(36)[```coq
Definition path := list direction.
```],
  "traverse_path": linked(37)[```coq
Fixpoint traverse_path {A} (p:path) (t: TernaryTree A) :=
  match t with
  | TLeaf ⇒
    TLeaf
  | TNode x l m r ⇒
    match p with
    | h :: tl ⇒ traverse_path tl (traverse_node h l m r)
    | [] ⇒ t
    end
  end.
```],
  "path_mirror": linked(38)[```coq
Definition path_mirror := map (fun t ⇒ match t with
                                     | Left ⇒ Right
                                     | Right ⇒ Left
                                     | _ ⇒ t
                                     end).
```],
  "eq_dec_tern_tree": linked(39)[```coq
#[export] Instance eq_dec_tern_tree (t₁ t₂ : TernaryTree nat) : Dec (t₁ = t₂).
Proof. constructor; dec_eq. Defined.
```],
  "tern_mirror_path_flip": linked(40)[```coq
Definition tern_mirror_path_flip (t:TernaryTree nat) (p:path) :=
  (  traverse_path p t
   = tern_mirror (traverse_path (path_mirror p) (tern_mirror t))) ?.
```],
  "연습문제: 삼진 트리 6": [
이 속성으로 `tern_mirror`를 테스트하려면 경로를 생성하고, 표시하고, 축소할 수 있어야 합니다. 먼저 `directions`에 대해 이것들을 유도하겠습니다. `direction`에 대한 `Show` 정의와 `G` 정의는 작성하기 쉽습니다. `shrink`는 기본적으로 왼쪽으로 갑니다.
],
  "showDirection": linked(41)[```coq
#[export] Instance showDirection : Show direction :=
  {| show x :=
       match x with
       | Left ⇒ "Left"
       | Middle ⇒ "Middle"
       | Right ⇒ "Right"
       end |}.

Definition genDirection : G direction :=
  elems [Left; Middle; Right].

#[export] Instance shrinkDirection : Shrink direction :=
  {| shrink d :=
       match d with
       | Left ⇒ []
       | Right | Middle ⇒ [Left]
       end |}.
```],
  "연습문제: 삼진 트리 7": [
경로의 리스트를 생성하는 데에는 내장 함수 `listOf`를 씁니다. 이 함수는 어떤 타입의 생성기를 받아 그 타입 원소들의 리스트를 생성합니다. `show`와 `shrink`도 각각 `showList`와 `shrinkList`로 똑같이 처리합니다.
],
  "showPath": linked(42)[```coq
#[export] Instance showPath : Show path := showList.

#[export] Instance genPath : Gen path :=
  {arbitrary := listOf genDirection }.

#[export] Instance shrinkPath : Shrink path := shrinkList.
```],
  "연습문제 bug_finding_tern_tree": body => [
==== 연습문제: 별 4개, 표준 (bug\_finding\_tern\_tree) <qc-QC-lab66>

#body
],
  "연습문제: 삼진 트리 8": [
`genTernTreeSized`와 `shrinkTernTree`를 사용해 `tern_mirror`의 버그를 찾아 (고쳐) 보세요!
],
  "연습문제: 삼진 트리 9": ```coq
(* 여기를 채우세요 *)
☐
```,
  // 모두 합치기
  "모두 합치기 1": [
이제 필요한 기본 장치는 거의 다 갖췄습니다. 하지만 `forAllShrink`를 쓰고 생성기와 축소기를 명시적으로 넘겨주는 지금의 속성 작성 방식은 여전히 필요 이상으로 번거롭습니다. 타입클래스 마법을 조금 더 부리면 더 가볍게 만들 수 있습니다.
],
  "모두 합치기 2": [
먼저 `G` `A` 타입의 연산자 `arbitrary` 하나만 가진 타입클래스 `Gen` `A`를 도입합니다.
],
  "Gen": linked(43)[```coq
Module DefineGen.

Class Gen (A : Type) :=
  {
    arbitrary : G A
  }.

End DefineGen.
```],
  "gen_color": linked(44)[```coq
#[export] Instance gen_color : Gen color :=
  {
    arbitrary := genColor
  }.
```],
  "모두 합치기 3": [
다음으로, 편의를 위해 `Gen`과 `Shrink`를 함께 묶어 둘 모두의 하위 클래스인 `Arbitrary` 타입클래스를 만듭니다.
],
  "Arbitrary": linked(45)[```coq
Module DefineArbitrary.
Import DefineGen.

Class Arbitrary (A : Type) `{Gen A} `{Shrink A}.
```],
  "모두 합치기 4": [
(`Arbitrary`의 빈 "본문"은 생략했습니다.)
],
  "모두 합치기 5": linked(46)[```coq
End DefineArbitrary.
```],
  "every_color_is_red": linked(47)[```coq
Conjecture every_color_is_red : ∀ c, c = Red.
```],
  "eq_dec_color": linked(48)[```coq
#[export] Instance eq_dec_color (x y : color) : Dec (x = y).
Proof. dec_eq. Defined.
```],
  "모두 합치기 6": ```coq
(* QuickChick every_color_is_red. *)
```,
  "모두 합치기 7": ```
     ===>
       QuickChecking every_color_is_red
       Green
       *** Failed after 1 tests and 1 shrinks. (0 discards)
```,
  // 크기 지정 생성기
  "크기 지정 생성기 1": [
다시 말해, 크기 지정 생성기를 받아 크기를 받지 않는 생성기를 만들어 내는 연산자 `sized`를 정의할 수 있습니다.
],
  "sized": linked(49)[```coq
Module DefineSized.
Import DefineG.

Definition sized {A : Type} (f : nat → G A) : G A :=
  MkG
      (fun n r ⇒
         match f n with
           MkG g ⇒ g n r
         end).

End DefineSized.
```],
  "GenSized": linked(50)[```coq
Module DefineGenSized.

Class GenSized (A : Type) :=
  {
    arbitrarySized : nat → G A
  }.
```],
  "GenOfGenSized": linked(51)[```coq
#[export] Instance GenOfGenSized {A} `{GenSized A} : Gen A :=
  {
    arbitrary := sized arbitrarySized
  }.

End DefineGenSized.
```],
  "genTree": linked(52)[```coq
#[export] Instance genTree {A} `{Gen A} : GenSized (Tree A) :=
  {| arbitrarySized n := genTreeSized' n arbitrary |}.
```],
  "크기 지정 생성기 2": [
마지막으로, 트리에 대한 `Arbitrary` 인스턴스가 있으니 `QuickChick` 명령에 `faultyMirrorP`만 넘겨주면 됩니다.
],
  "크기 지정 생성기 3": ```coq
(* QuickChick faultyMirrorP. *)
```,
  "연습문제 tern_tree_typeclasses": body => [
=== 연습문제: 별 2개, 표준 (tern\_tree\_typeclasses) <qc-QC-lab69>

#body
],
  "크기 지정 생성기 4": [
`QuickChick` `tern_mirror_path_flip`을 직접 실행할 수 있도록 `GenSized`와 `Shrink`에 대한 타입클래스 인스턴스를 추가하세요.
],
  "크기 지정 생성기 5": ```coq
(* 여기를 채우세요 *)

(*QuickChick tern_mirror_path_flip. *)
☐
```,
  // 자동화
  "자동화 1": [
`Show` 인스턴스와 `Arbitrary` 인스턴스를 작성하는 일은 대개 어렵지 않지만, 새 `Inductive` 타입 선언이 많이 들어 있는 코드를 테스트할 때는 지루해질 수 있습니다. 이 과정을 간소화하기 위해 `QuickChick`은 단순한 데이터 타입에 대해 이런 인스턴스를 자동으로 유도해 주는 자동화 기능을 제공합니다!
],
  "자동화 2": ```coq
QCDerive Arbitrary for Tree.
```,
  "자동화 3": ```
     ===> GenSizedree is defined
     ===> ShrinkTree is defined
```,
  "자동화 4": ```coq
Print GenSizedTree.
Print ShrinkTree.

QCDerive Show for Tree.
```,
  "자동화 5": ```
===> ShowTree is defined
```,
  "자동화 6": ```coq
Print ShowTree.
```,
  // 통계 수집
  "통계 수집 1": [
여기서 또 다른 속성 조합자인 `collect`가 등장합니다.
],
  "통계 수집 2": ```coq
Check @collect.
```,
  "통계 수집 3": ```
     ===>
     @collect
       : forall A prop : Type, Show A -> Checkable prop ->
           A -> prop -> Checker
```,
  "통계 수집 4": [
즉 `collect`는 검사 가능한 명제를 받아 (같은 명제에 대한) 새 `Checker`를 돌려줍니다.
],
  "통계 수집 5": [
그와 함께, `Show`로 표시할 수 있는 어떤 타입 `A`의 값도 하나 받습니다. 이 값은 마지막에 모아서 정리해 표시할 수 있도록 (앞에서 본 `Result` 구조를 확장한 버전 안에) 내부적으로 기억해 둡니다.
],
  "size": linked(53)[```coq
Fixpoint size {A} (t : Tree A) : nat :=
  match t with
    | Leaf ⇒ O
    | Node _ l r ⇒ 1 + size l + size r
  end.
```],
  "통계 수집 6": [
생성하는 트리들의 크기를 모으기 위해 가짜 속성 `treeProp`을 작성할 수 있습니다.
],
  "treeProp": linked(54)[```coq
Definition treeProp (g : nat → G nat → G (Tree nat)) n :=
  forAll (g n (choose (0,n))) (fun t ⇒ collect (size t) true).

(* QuickChick (treeProp genTreeSized 5). *)
```],
  "통계 수집 7": ```
     ===>
       4947 : 0
       1258 : 1
       673 : 2
       464 : 6
       427 : 5
       393 : 3
       361 : 7
       302 : 4
       296 : 8
       220 : 9
       181 : 10
       127 : 11
       104 : 12
       83 : 13
       64 : 14
       32 : 15
       25 : 16
       16 : 17
       13 : 18
       6 : 19
       5 : 20
       2 : 21
       1 : 23

       +++ OK, passed 10000 tests
```,
  "통계 수집 8": [
테스트의 62.5%(4947 + 1258 / 10000)가 `Leaf`이거나 빈 `Node`이고, 크기가 더 큰 테스트는 꽤 적다는 것을 알 수 있습니다.
],
  "통계 수집 9": ```coq
(* QuickChick (treeProp genTreeSized' 5). *)
```,
  "통계 수집 10": ```
     ===>
       1624 : 0
       571 : 10
       564 : 12
       562 : 11
       559 : 9
       545 : 8
       539 : 14
       534 : 13
       487 : 7
       487 : 15
       437 : 16
       413 : 6
       390 : 17
       337 : 5
       334 : 1
       332 : 18
       286 : 19
       185 : 4
       179 : 20
       179 : 2
       138 : 21
       132 : 3
       87 : 22
       62 : 23
       19 : 24
       10 : 25
       6 : 26
       2 : 27

       +++ OK, passed 10000 tests
```,
  "연습문제 genTreeSized''": body => [
=== 연습문제: 별 2개, 표준 (genTreeSized'') <qc-QC-lab72>

#body
],
  "통계 수집 11": ```coq
(* 여기를 채우세요 *)
☐
```,
  // 사전 조건 다루기
  "사전 조건 다루기 1": [
속성 기반 테스팅에서 흔히 마주치는 속성 중 큰 부류가 _사전 조건이 있는 속성_입니다. 타입 정보를 바탕으로 입력을 생성하는 QuickChick의 기본 방식은 이런 속성에 대해 비효율적일 수 있습니다. 특히 사전 조건이 드문드문한 속성(즉 입력 정의역에 비해 사전 조건이 드물게 만족되는 속성)에서 그렇습니다.
],
  "sorted": linked(55)[```coq
Fixpoint sorted (l : list nat) :=
  match l with
  | [] ⇒ true
  | x::xs ⇒ match xs with
             | [] ⇒ true
             | y :: ys ⇒ (x <=? y) && (sorted xs)
             end
  end.

Fixpoint insert (x : nat) (l : list nat) :=
  match l with
  | [] ⇒ [x]
  | y::ys ⇒ if x <=? y then x :: l
             else y :: insert x ys
  end.
```],
  "사전 조건 다루기 2": [
`insert`는 _조건부_ 속성으로 테스트할 수 있습니다. 조건부 속성은 \_==>\_를 사용해 함의를 나타냅니다.
],
  "사전 조건 다루기 3": ```coq
Check implication.
(*
<<
     ===> implication : bool -> Checker -> Checker
>>
*)
```,
  "사전 조건 다루기 4": [
_implication_ 함수는 불리언(사전 조건)과 Checker(속성의 결론)를 받습니다. 불리언이 참이면 Checker를 테스트하고, 그렇지 않으면 현재 테스트를 기각합니다. \_==>\_ 표기법은 _Checker\_scope_에 있습니다.
],
  "insert_spec": linked(56)[```coq
Open Scope Checker_scope.
Definition insert_spec (x : nat) (l : list nat) :=
  sorted l ==> sorted (insert x l).

Definition test_insert_spec :=
  forAll (choose (0,10)) (fun x ⇒
  forAll (listOf (choose (0,10))) (fun l ⇒
  insert_spec x l)).

(* QuickChick test_insert_spec. *)
```],
  "사전 조건 다루기 5": ```
     ===>
       QuickChecking test_insert_spec
       +++ Passed 10000 tests (17325 discards)
```,
  "사전 조건 다루기 6": [
이 속성을 테스트하기 위해 QuickChick은 무작위 정수 `x`와 리스트 `l`을 생성하고, 생성된 `l`이 정렬되어 있는지 _검사_한 다음, 정렬되어 있으면 결론을 검사하러 넘어갑니다. 정렬되어 있지 않으면 생성한 입력을 버리고 다시 시도합니다.
],
  "사전 조건 다루기 7": [
보다시피 이렇게 하면 버려지는 테스트가 많아질 수 있습니다(이 경우에는 성공한 테스트의 약 두 배입니다). 이는 CPU를 많이 낭비하고 테스트를 비효율적으로 만듭니다.
],
  "insert_spec'": linked(57)[```coq
Definition insert_spec' (x : nat) (l : list nat) :=
  collect (List.length l) (insert_spec x l).

Definition test_insert_spec' :=
  forAll (choose (0,10)) (fun x ⇒
  forAll (listOf (choose (0,10))) (fun l ⇒
  insert_spec' x l)).

(* QuickChick test_insert_spec'. *)
```],
  "사전 조건 다루기 8": ```
     ===>
   QuickChecking insert_spec'
   3652 : (Discarded) 7
   3582 : 0
   3568 : (Discarded) 6
   3542 : 1
   3469 : (Discarded) 5
   3200 : (Discarded) 4
   2830 : (Discarded) 3
   1842 : 2
   1606 : (Discarded) 2
   716 : 3
   248 : 4
   61 : 5
   8 : 6
   1 : 7
   +++ Passed 10000 tests (18325 discards)
```,
  "사전 조건 다루기 9": [
대다수 입력의 길이가 2 이하이고, 더 긴 리스트는 거의 항상 버려집니다!
],
  "사전 조건 다루기 10": [
(앞의 통계에서 수상하다고 느꼈을지도 모르는 점, 즉 무작위로 생성한 리스트의 1/3이 이미 정렬되어 있었다는 점이 이것으로 설명됩니다!)
],
  "genSortedList": linked(58)[```coq
Fixpoint genSortedList (low high : nat) (size : nat)
             : G (list nat) :=
  match size with
  | O ⇒ ret []
  | S size' ⇒
    if high <? low then
      ret []
    else
      freq [ (1, ret []) ;
             (size, x <- choose (low, high);;
                    xs <- genSortedList x high size';;
                    ret (x :: xs)) ] end.
```],
  "사전 조건 다루기 11": ```coq
(* Sample (genSortedList 0 10 10). *)
```,
  "사전 조건 다루기 12": [
마지막으로 `forAllShrink`를 사용해 새 생성기로 속성을 정의할 수 있습니다.
],
  "insert_spec_sorted": linked(59)[```coq
Definition insert_spec_sorted (x : nat) :=
  forAllShrink
    (genSortedList 0 10 10)
    shrink
    (fun l ⇒ insert_spec' x l).
```],
  "사전 조건 다루기 13": [
이제 길이 분포가 훨씬 나아 보이고, 버려지는 테스트도 하나도 없습니다!
],
  "사전 조건 다루기 14": linked(60)[```coq
QuickChick insert_spec_sorted.
```],
  "사전 조건 다루기 15": ```
     ===>
       QuickChecking insert_spec_sorted
       947 : 0
       946 : 4
       946 : 10
       938 : 6
       922 : 9
       916 : 2
       900 : 7
       899 : 3
       885 : 8
       854 : 5
       847 : 1
       +++ Passed 10000 tests (0 discards)
```,
  "연습문제 uniform_sorted": body => [
=== 연습문제: 별 5개, 표준, 선택 (uniform\_sorted) <qc-QC-lab74>

#body
],
  "사전 조건 다루기 16": ```coq
(* 여기를 채우세요 *)
☐
```,
  // 또 다른 사전 조건: 이진 탐색 트리
  "isBST": linked(61)[```coq
Fixpoint isBST (low high: nat) (t : Tree nat) :=
  match t with
  | Leaf ⇒ true
  | Node x l r ⇒ (low <? x) && (x <? high)
                  && (isBST low x l) && (isBST x high r)
  end.
```],
  "insertBST": linked(62)[```coq
Fixpoint insertBST (x : nat) (t : Tree nat) :=
  match t with
  | Leaf ⇒ Node x Leaf Leaf
  | Node x' l r ⇒ if x <? x' then Node x' (insertBST x l) r
                   else Node x' l (insertBST x r)
  end.
```],
  "insertBST_spec": linked(63)[```coq
Definition insertBST_spec (low high : nat) (x : nat) (t : Tree nat) :=
  (low <? x) ==>
  (x <? high) ==>
  (isBST low high t) ==>
  isBST low high (insertBST x t).

(* QuickChick insertBST_spec. *)
```],
  "또 다른 사전 조건: 이진 탐색 트리 1": ```
    ===>
      QuickChecking insertBST_spec
      0
      5
      4
      Node (4) (Leaf) (Leaf)
      *** Failed after 85 tests and 1 shrinks. (1274 discards)
```,
  "insertBST'": linked(64)[```coq
Fixpoint insertBST' (x : nat) (t : Tree nat) :=
  match t with
  | Leaf ⇒ Node x Leaf Leaf
  | Node x' l r ⇒ if x <? x' then Node x' (insertBST' x l) r
                   else if x' <? x then Node x' l (insertBST' x r)
                   else t
  end.

Definition insertBST_spec' (low high : nat) (x : nat) (t : Tree nat) :=
  (low <? x) ==> (x <? high) ==> (isBST low high t) ==>
  isBST low high (insertBST' x t).
```],
  "또 다른 사전 조건: 이진 탐색 트리 2": ```coq
(* QuickChick insertBST_spec'. *)
```,
  "또 다른 사전 조건: 이진 탐색 트리 3": ```
     ===>
     QuickChecking insertBST_spec'
     *** Gave up! Passed only 1281 tests
     Discarded: 20000
```,
  "또 다른 사전 조건: 이진 탐색 트리 4": [
\... 테스트의 90%가 버려지고 있다는 것을 알 수 있습니다.
],
  "연습문제 gen_bst": body => [
==== 연습문제: 별 4개, 표준 (gen\_bst) <qc-QC-lab76>

#body
],
  "또 다른 사전 조건: 이진 탐색 트리 5": [
이진 탐색 트리를 직접 만들어 내는 생성기를 작성해, 버려지는 테스트 없이 테스트 10000개를 실행할 수 있게 하세요.
],
  "또 다른 사전 조건: 이진 탐색 트리 6": ```coq
(* 여기를 채우세요 *)
☐
```,
  "또 다른 사전 조건: 이진 탐색 트리 7": ```coq
(* 2026-08-24 10:31 *)
```,
)

#qc(..side(ids, parts))
