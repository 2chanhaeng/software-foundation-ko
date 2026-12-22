import VersoManual
import SFVerso
import QC.QC.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "QC: QuickChick의 핵심" =>
%%%
tag := "QC"
file := "QC"
number := false
%%%

# 생성기
%%%
tag := "QC-lab52"
file := "Generators"
number := false
%%%

속성 기반 무작위 테스팅의 핵심은 무작위 입력을 생성하는 데 있습니다.

## `G` 모나드
%%%
tag := "QC-lab53"
number := false
%%%

QuickChick에서 어떤 타입 `A`의 원소를 만드는 생성기는 `G` `A` 타입에 속합니다. 직관적으로 이 타입은 무작위 시드를 받아 `A`의 원소를 내놓는 함수들을 나타냅니다. 아래에서 보겠지만 `G`는 실제로는 이보다 조금 더 많은 것을 담고 있습니다. 하지만 지금은 이 정도 직관으로 충분합니다.

QuickChick은 생성기를 만드는 기본 연산을 여럿 제공합니다. 먼저 `returnGen`은 상수 값 하나를 받아, 항상 그 값을 돌려주는 생성기를 만들어 냅니다.

```coq
Check returnGen.
```

```
     ===> returnGen : ?A -> G ?A
```

`Sample` 명령을 사용하면 이 생성기가 어떻게 동작하는지 볼 수 있습니다. 이 명령은 생성기 인자에 서로 다른 무작위 시드를 여러 개 넣어 봅니다.

```coq
(* Sample (returnGen 42). *)
```

```
     ===> [42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42]
```

다음으로, `A`에 대한 무작위 생성기와 `A`를 받아 `B`에 대한 무작위 생성기를 내놓는 _함수_ `f`가 주어지면, 이 둘을 연결해 `B`에 대한 생성기를 만들 수 있습니다. 이 생성기는 내부적으로 무작위 `A`를 하나 생성하고 거기에 `f`를 적용하는 방식으로 동작합니다.

```coq
Check bindGen.
```

```
     ===> bindGen : G ?A -> (?A -> G ?B) -> G ?B
```

당연히 `bindGen`의 구현은 두 하위 생성기에 서로 다른 무작위 시드를 넘겨주도록 신경 써야 합니다!

이 두 기본 연산이 있으면 `G`를 `Monad` 타입클래스의 인스턴스로 만들 수 있습니다.

```coq (links := 1)
Section GMonadDef.

Instance GMonad : `{Monad G} | 3 :=
  {
    ret := @returnGen;
    bind := @bindGen
  }.

End GMonadDef.
```

## 기본 생성기
%%%
tag := "QC-lab54"
number := false
%%%

QuickChick은 "순서가 있는 타입"을 위한 기본 생성기를 여럿 제공하며, 이들은 `choose` 조합자(combinator)를 통해 사용합니다.

```coq
Check @choose.
```

```
     ===>
     @choose
     : forall G : Type -> Type,
       Producer G ->
       forall A : Type,
       ChoosableFromInterval A -> A * A -> G A
```

`ChoosableFromInterval` 타입클래스는 자연수나 정수(`Z`)처럼, 주어진 구간에서 원소를 무작위로 생성하는 것이 의미 있는 기본 타입 `A`를 나타냅니다. `Producer` 타입클래스는 생성기를 일반화하면서 열거기(enumerator)까지 아우르는 QuickChick의 또 다른 추상화입니다. 지금은 무시해도 괜찮습니다.

```coq
Print ChoosableFromInterval.
```

```
     ===>
     Record ChoosableFromInterval (A : Type) : Type :=
       Build_ChoosableFromInterval
       { super : Ord A;
         randomR : A * A -> RandomSeed -> A * RandomSeed;
         ...
       }.
```

```coq
(* Sample (choose (0,10)). *)
```

```
     ===> [ 1, 2, 1, 9, 8, 10, 3, 6, 0, 1, 8 ]
```

### 연습문제: 별 1개, 표준, 선택 (cfi)
%%%
tag := "QC-lab55"
number := false
%%%

`ChoosableFromInterval`의 전체 정의를 출력해 보세요. 그 의미를 이해할 수 있나요? ☐

## 리스트
%%%
tag := "QC-lab56"
number := false
%%%

리스트는 매우 흔히 쓰이는 복합 데이터 타입이기 때문에 QuickChick에는 리스트 전용 조합자 `listOf`와 `vectorOf`가 있습니다.

`listOf` 조합자는 `A` 타입 원소에 대한 생성기를 입력으로 받아 `A`의 리스트에 대한 생성기를 돌려줍니다.

```coq
Check listOf.
```

```
     ===> listOf : G ?A -> G (list ?A)
```

```coq
(* Sample (listOf (choose (0,4))). *)
```

```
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
```

두 번째 조합자 `vectorOf`는 생성할 리스트의 길이를 나타내는 수 인자 `n`을 추가로 받습니다.

```coq
Check vectorOf.
```

```
     ===> vectorOf : nat -> G ?A -> G (list ?A)
```

```coq
(* Sample (vectorOf 3 (choose (0,4))). *)
```

```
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
```

여기서 의문이 하나 생깁니다. `vectorOf`가 리스트의 크기를 어떻게 정하는지는 분명합니다(우리가 알려 주니까요!). 그런데 `listOf`는 어떻게 정할까요? 답은 `G` 안에 숨어 있습니다.

`G` 모나드는 무작위 시드를 넘겨주는 일 말고도 "현재 최대 크기"를 관리합니다("리더 모나드(reader monad)" 방식이라고 할 수 있습니다. 이런 용어를 좋아한다면 말이죠). 이 값은 생성되는 객체의 깊이에 대한 상한으로 쓸 수 있는 자연수입니다.

내부적으로 `G` `A`는 `nat` `→` `RandomSeed` `→` `A`의 동의어일 뿐입니다.

```coq (links := 2)
Module DefineG.

Inductive G (A:Type) : Type :=
| MkG : (nat → RandomSeed → A) → G A.
Arguments MkG {A}.

End DefineG.
```

QuickChick은 반례를 찾을 때 크기 상한 `n`에 점점 더 큰 값을 넣어 보면서 탐색 공간의 더 깊은 곳까지 차츰 살펴봅니다.

각 생성기는 크기 상한을 원하는 대로 해석할 수 있으며, 생성기가 이 값에 조금이라도 주의를 기울인다는 _강제된_ 보장은 없습니다. 하지만 생성기를 프로그래밍할 때는 이 상한을 지키는 것이 좋은 관례입니다.

## 사용자 정의 생성기
%%%
tag := "QC-lab57"
number := false
%%%

당연히 사용자가 정의한 데이터 타입에 대한 생성기도 필요합니다. 가지고 놀 간단한 예를 하나 들어 보겠습니다.

```coq (links := 3)
Inductive color := Red | Green | Blue | Yellow.
```

`Sample` 같은 명령이 색을 표시할 수 있도록 `color`를 `Show` 타입클래스의 인스턴스로 만들어야 합니다.

```coq (links := 4)
#[export] Instance show_color : Show color :=
  {| show c :=
       match c with
         | Red    ⇒ "Red"
         | Green  ⇒ "Green"
         | Blue   ⇒ "Blue"
         | Yellow ⇒ "Yellow"
       end
  |}.
```

무작위 색을 생성하려면 생성자 `Red`, `Green`, `Blue`, `Yellow` 중 하나를 고르기만 하면 됩니다. 이 일은 `elems_`로 합니다.

```coq
Check elems_.
```

```
     ===> elems_ : ?A -> list ?A -> G ?A
```

```coq (links := 5)
Definition genColor' : G color :=
  elems_ Red [ Red ; Green ; Blue ; Yellow ].

(* Sample genColor'. *)
```

```
     ===>
   [Red, Green, Blue, Blue, Red, Yellow, Blue, Red, Blue, Blue, Red]
```

`elems_`의 첫 번째 인자는 기본 결과 역할을 합니다. 리스트 인자가 비어 있지 않으면 `elems_`는 항상 그 리스트의 원소 하나를 고르는 생성기를 돌려주고, 비어 있으면 항상 기본 객체를 돌려주는 생성기를 돌려줍니다. 이렇게 하면 Rocq의 전체성 검사기(totality checker)는 만족하지만, 보통 두 번째 인자로는 비어 있지 않은 상수 리스트를 넘기게 되므로 `elems_`는 쓰기가 조금 번거롭습니다.

흔한 경우를 더 매끄럽게 처리할 수 있도록, QuickChick은 기본 원소를 자동으로 뽑아내는 편리한 표기법을 제공합니다.

```
     " 'elems' [ x ] "
         := elems_ x (cons x nil)
     " 'elems' [ x ; y ] "
         := elems_ x (cons x (cons y nil))
     " 'elems' [ x ; y ; .. ; z ] "
         := elems_ x (cons x (cons y (.. (cons z nil))))
```

`elems`를 손에 쥐었으니 이제 바라던 대로 `color` 생성기를 작성할 수 있습니다.

```coq (links := 6)
Definition genColor : G color :=
  elems [ Red ; Green ; Blue ; Yellow ].

(* Sample genColor. *)
```

```
     ===> [Red, Green, Blue, Blue, Red, Yellow, Blue, Red, Blue, Blue, Red]
```

더 복잡한 대수적 데이터 타입(ADT)을 위해 QuickChick은 더 많은 조합자를 제공합니다.

모두가 좋아하는 데이터 타입인 트리로 이 조합자들을 선보이겠습니다!

여기서 쓸 트리는 표준적인 다형적 이진 트리입니다. 즉 `Leaf`이거나, `A` 타입의 값 하나와 하위 트리 두 개를 담은 `Node`입니다.

```coq (links := 7)
Inductive Tree A :=
| Leaf : Tree A
| Node : A → Tree A → Tree A → Tree A.

Arguments Leaf {A}.
Arguments Node {A} _ _ _.
```

트리 생성기로 넘어가기 전에, 이번에도 간단한 `Show` 인스턴스를 하나 정의합니다. (지역 `let` `fix` 선언이 필요한 이유는 Rocq의 타입클래스가 Haskell의 타입클래스와 달리 자동으로 재귀적이지 않기 때문입니다. 대신 `aux`를 별도의 최상위 `Fixpoint`로 정의해도 됩니다.)

```coq (links := 8)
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
```

이제 첫 번째 생성기 _조합자_인 `oneOf_`를 살펴봅시다.

```coq
Check oneOf_.
```

```
     ===> oneOf_ : G ?A -> list (G ?A) -> G ?A
```

이 조합자는 기본 생성기 하나와 생성기 리스트를 받아, 리스트에서 생성기 하나를 균등하게 무작위로 고릅니다(리스트가 비어 있으면 기본 생성기에서 고릅니다). `elems_`와 마찬가지로 QuickChick은 이 기본 원소를 감추는 더 편리한 표기법 `oneOf`를 제공합니다.

다음으로, Rocq의 종료 검사기가 우리가 제 발등을 찍지 않도록 막아 줄 것입니다!

생성기를 만드는 "뻔한" 첫 시도는 다음 함수 `genTree`입니다. 이 함수는 `Leaf`를 생성하거나, 아니면 하위 트리를 재귀적으로 생성한 `Node`를 생성합니다(노드에 담을 값은 `A` 타입 원소의 생성기 `g`로 만듭니다).

```
     Fixpoint genTree {A} (g : G A) : G (Tree A) :=
        oneOf [ ret Leaf ;;
                liftM3 Node g (genTree g) (genTree g) ].
```

물론 이 고정점은 Rocq의 종료 검사기를 통과하지 못합니다. 이 고정점을 비형식적으로 정당화하려 한다면, 먼저 무작위 생성이 언젠가는 `Leaf`를 고를 테니 결국 종료할 것이라고 말할지도 모릅니다. 하지만 종료 검사기는 이런 확률적 추론을 이해하지 못합니다. 게다가 비형식적으로 보더라도 이 추론은 틀렸습니다. `Node`를 생성하기로 할 때마다 가지가 두 개 따로 생기고, 그 둘이 모두 리프로 끝나야 합니다. 생성된 트리의 크기의 _기댓값_이 실제로는 무한하다는 것을 보이기란 어렵지 않습니다!

해결책은 Rocq 사용자에게 익숙한 표준적인 "연료(fuel)" 관용구를 쓰는 것입니다. 자연수 `sz`를 매개변수로 추가합니다. 재귀 호출마다 이 크기를 줄이고, `O`에 도달하면 항상 `Leaf`를 생성합니다. 따라서 처음에 주는 `sz` 매개변수가 트리 깊이의 상한 역할을 합니다.

```coq (links := 9)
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
```

```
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
```

이 생성기는 비종료를 피하는 데는 성공했지만, `Sample`의 결과만 봐도 문제가 있다는 것을 알 수 있습니다. `Leaf`가 지나치게 많이 나옵니다! 사실 놀랄 일은 아닙니다. 절반의 확률로 맨 처음부터 `Leaf`를 생성하니까요.

표현력이 더 풍부한 QuickChick 조합자(`freq_`)를 사용해 분포를 `Node` 쪽으로 치우치게 하면 더 큰 트리를 더 자주 얻을 수 있습니다.

```coq
Check freq_.
```

```
     ===> freq_ : G ?A -> list (nat * G ?A) -> G ?A
```

`oneOf`와 마찬가지로 보통은 편리한 파생 표기법(`freq`)을 씁니다. 이 표기법은 생성기들의 리스트를 받는데, 각 생성기에는 그 생성기의 가중치 역할을 하는 자연수가 붙어 있습니다. 예를 들어 다음 생성기에서는 1 / (sz + 1)의 비율로 `Leaf`가 생성되고, 나머지 sz / (sz + 1)의 비율로 `Node`가 생성됩니다.

```coq (links := 10)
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
```

```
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
```

훨씬 나아 보입니다.

### 연습문제: 별 2개, 표준 (genListSized)
%%%
tag := "QC-lab58"
number := false
%%%

`genTreeSized'`를 본떠 리스트에 대한 크기 지정 생성기를 작성하세요.

```coq
(* 여기를 채우세요 *)
☐
```

### 연습문제: 별 3개, 표준 (genColorOption)
%%%
tag := "QC-lab59"
number := false
%%%

`option` `color` 타입의 값을 만드는 사용자 정의 생성기를 작성하세요. `None`은 대략 10분의 1의 비율로 생성되게 하고, `Some` `Red`는 다른 색보다 세 배 자주 생성되게 하세요.

```coq
(* 여기를 채우세요 *)
☐
```

## 검사기
%%%
tag := "QC-lab60"
number := false
%%%

이런 생성기로 반례를 찾는 방법을 보여 주기 위해, 트리를 "뒤집는" 함수, 즉 왼쪽과 오른쪽 하위 트리를 재귀적으로 맞바꾸는 함수를 정의했다고 해 봅시다.

```coq (links := 11)
Fixpoint mirror {A : Type} (t : Tree A) : Tree A :=
  match t with
    | Leaf ⇒ Leaf
    | Node x l r ⇒ Node x (mirror r) (mirror l)
  end.
```

`mirror`에 대한 속성을 세우려면 트리에 대한 구조적 동등성 검사가 필요합니다. `Dec` 타입클래스와 `dec_eq` 택틱을 쓰면 최소한의 노력으로 이것을 얻을 수 있습니다.

```coq (links := 12)
#[export] Instance eq_dec_tree (t₁ t₂ : Tree nat) : Dec (t₁ = t₂).
Proof. constructor; dec_eq. Defined.
```

트리를 두 번 뒤집으면 원래 트리가 나와야 한다고 기대할 수 있습니다.

```coq (links := 13)
Definition mirrorP (t : Tree nat) := (mirror (mirror t)) = t?.
```

이제 생성기를 사용해 무작위 트리를 많이 만들고, 각각에 대해 `mirrorP`가 `true`를 돌려주는지 `false`를 돌려주는지 검사하고 싶습니다.

달리 말하면 `mirrorP`를 사용해 _테스트 결과의 생성기_를 만들고 싶은 것입니다.

이것이 어떻게 동작하는지 봅시다.

(실제 QuickChick 정의를 단순화한 버전을 보여 줄 수 있도록 연습용 모듈을 하나 열겠습니다.)

```coq (links := 14)
Module CheckerPlayground1.
```

먼저 테스트 결과를 나타내는 타입이 필요합니다. 이 타입을 `Result`라고 부릅시다. 당분간은 `Result`를 생성자 `Success`와 `Failure`를 가진 열거 타입이라고만 생각하세요.

```coq (links := 15)
Inductive Result := Success | Failure.

#[export] Instance showResult : Show Result :=
  {
    show r := match r with Success ⇒ "Success" | Failure ⇒ "Failure" end
  }.
```

그러면 `Checker` 타입을 `G` `Result`로 정의할 수 있습니다.

```coq (links := 16)
Definition Checker := G Result.
```

즉 `Checker`는 어떤 명제가 참인지를 무작위로 테스트하는 방법을 담고 있습니다. 이것을 무작위 시드에 적용하면 `Success`(명제가 이 테스트를 견뎌 냈다는 뜻)나 `Failure`(이 테스트로 명제가 거짓임이 드러났다는 뜻) 중 하나를 내놓습니다.

`Checker`를 서로 다른 시드로 여러 번 샘플링하면 서로 다른 테스트가 많이 수행됩니다.

`mirrorP`를 검사하려면 트리에서 불리언으로 가는 함수로부터 `Checker`를 만드는 방법이 필요합니다.

사실 우리는 여러 가지 타입을 바탕으로 `Checker`를 만들고 싶을 것입니다. 그러니 먼저 `Checkable` 타입클래스를 정의하는 것부터 시작합시다. `Checkable` `A`의 인스턴스는 `A`를 `Checker`로 변환하는 방법을 제공합니다.

```coq (links := 17)
Class Checkable A :=
  {
    checker : A → Checker
  }.
```

`Checkable`의 `bool` 인스턴스는 쉽게 정의할 수 있습니다.

```coq (links := 18)
#[export] Instance checkableBool : Checkable bool :=
  {
    checker b := if b then ret Success else ret Failure
  }.
```

즉 불리언 값 `true`는 우리가 해 볼 수 있는 모든 테스트를 통과하고(즉 `checker`의 결과는 모든 시드에 대해 `true`를 돌려주는 `G`입니다), `false`는 모든 테스트에 실패합니다.

우리가 가장 좋아하는 불리언 `true`와 `false`에 대한 검사기를 샘플링하면 어떻게 되는지 봅시다.

(`Sample`을 하려면 연습용 모듈에서 빠져나와야 합니다. `Sample`은 내부적으로 OCaml로의 추출을 통해 구현되는데, 이 방식은 보통 `Module` 안에서는 동작하지 않기 때문입니다.)

```coq (links := 19)
End CheckerPlayground1.

(* Sample (CheckerPlayground1.checker true). *)
```

```
     ===>
      [Success, Success, Success, Success, Success, Success, Success,
       Success, Success, Success, Success]
```

```coq
(* Sample (CheckerPlayground1.checker false). *)
```

```
     ===>
      [Failure, Failure, Failure, Failure, Failure, Failure, Failure,
       Failure, Failure, Failure, Failure]
```

이 검사기들은 항상 같은 결과를 생성하니, 지금까지 한 일이 조금 이상해 보일 수도 있습니다. 곧 더 흥미롭게 만들겠지만, 그 전에 잠시 멈추고 `Checkable`의 기본 인스턴스를 하나 더 정의해 봅시다.

결정 가능한 `Prop`은 불리언과 크게 다르지 않으므로, 이것으로부터도 검사기를 만들 수 있어야 합니다.

```coq (links := 20)
Module CheckerPlayground2.
Export CheckerPlayground1.

#[export] Instance checkableDec `{P : Prop} `{Dec P} : Checkable P :=
  {
    checker p := if P? then ret Success else ret Failure
  }.
```

(이 정의는 인자 `p`를 사용하지 않아서 조금 이상해 보입니다. `p`에 담긴 모든 정보는 이미 `P`에 들어 있다는 것이 직관입니다!)

이제 (결정 가능한) 추측을 두어 개 세워 봅시다.

```coq (links := 21)
Conjecture c₁ : 0 = 42.
Conjecture c₂ : 41 + 1 = 42.

End CheckerPlayground2.
```

결정 가능한 `Prop`에 대한 `Checkable` 인스턴스에서 다소 놀라운 점은, 이것들이 _추측_일 뿐인데도(우리가 증명하지 않았으므로 Rocq가 내부적으로 갖고 있는 "증거"는 인스턴스화되지 않은 "evar"일 뿐입니다) 이것들로부터 검사기를 만들고 그 검사기에서 샘플링할 수 있다는 것입니다! (왜 그럴까요? 기술적으로는 결정 가능한 속성에 대한 `Checkable` 인스턴스가 자신의 인자를 들여다보지 않기 때문입니다.)

```coq
(*  Sample (CheckerPlayground1.checker CheckerPlayground2.c1). *)
```

```
     ===>
      [Failure, Failure, Failure, Failure, Failure, Failure, Failure,
       Failure, Failure, Failure, Failure]
```

```coq
(* Sample (CheckerPlayground1.checker CheckerPlayground2.c2). *)
```

```
     ===>
      [Success, Success, Success, Success, Success, Success, Success,
       Success, Success, Success, Success]
```

이번에도 직관은 이렇습니다. 우리가 증명을 제시하지는 않았지만(첫 번째 경우에는 제시할 수도 없었겠지요!), 이 추측들은 결정 가능하므로 Rocq는 각각에 대한 증명이나 반증을 이미 "알고" 있습니다.

```coq (links := 22)
Module CheckerPlayground3.
Import CheckerPlayground2.
```

이제 `mirrorP`로 돌아갑시다.

`mirrorP`의 결과가 검사 가능하다(`Checkable`)는 것은 이미 보았습니다. 필요한 것은 검사 가능한 무언가를 돌려주는 함수를 받아, 그 함수 자체를 검사 가능하게 만드는 방법입니다.

함수의 인자 타입이 우리가 생성하는 방법을 아는 타입이기만 하면 이 일은 쉽게 할 수 있습니다!

```coq (links := 23)
Definition forAll {A B : Type} `{Checkable B}
             (g : G A) (f : A → B)
           : Checker :=
  a <- g ;;
  checker (f a).

End CheckerPlayground3.
```

한번 해 봅시다!

먼저 색 예제로 돌아가 간단한 검사를 실행해 봅시다. `Red`에 대해서는 `true`를, 다른 색에 대해서는 `false`를 돌려주는 불리언 테스트를 정의할 수 있습니다.

```coq (links := 24)
Definition isRed c :=
  match c with
    Red ⇒ true
  | _ ⇒ false
  end.
```

`color`의 원소는 생성할 수 있고 `bool`에 대한 `Checkable` 인스턴스도 있으므로, `isRed`에 `forAll`을 적용하고 그 결과로 나온 `Checker`에서 샘플링해 테스트를 몇 개 실행할 수 있습니다.

```coq
(* Sample (CheckerPlayground3.forAll genColor isRed). *)
```

```
     ===>
      [Success, Failure, Failure, Failure, Success, Failure,
       Failure, Success, Failure, Failure, Success]
```

모든 색이 `Red`인 것은 아닌 모양입니다.

알아 두면 좋겠네요.

이제 좀 더 현실적인 예로 돌아갑시다. `mirrorP`는 어떨까요?

```coq
(*
Sample (CheckerPlayground3.forAll
          (genTreeSized' 3 (choose(0,3)))
          mirrorP).
*)
```

```
     ===>
      [Success, Success, Success, Success, Success, Success, Success,
       Success, Success, Success, Success]
```

훌륭합니다. 테스트가 많이 성공하는 것 같으니, 어쩌면 이 속성은 참일지도 모릅니다.

이번에는 잘못된 속성을 정의해 보고, 그것이 잘못되었다는 것을 알아낼 수 있는지 봅시다...

```coq (links := 25)
Definition faultyMirrorP (t : Tree nat) := (mirror t) = t ?.

(*
Sample (CheckerPlayground3.forAll
          (genTreeSized' 3 (choose(0,3)))
          faultyMirrorP).
*)
```

```
     ===>
      [Failure, Success, Failure, Success, Success, Success, Failure,
       Success, Failure, Failure, Success]
```

좋습니다. 예상대로 이제 꽤 많은 테스트가 실패하는 것 같습니다.

작은 문제가 하나 있을 뿐입니다. 실패하는 테스트가 _무엇_일까요? 샘플을 보면 속성이 잘못되었다는 것은 알 수 있지만, 반례는 볼 수 없습니다!

처음으로 돌아가 실패한 반례를 기록하도록 `Result` 타입을 확장하면 이 문제를 해결할 수 있습니다.

```coq (links := 26)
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
```

`bool` 검사기와 `Dec` 검사기의 실패 경우에는 `Failure` 말고는 기록할 것이 없으므로, "실패 이유"로 `tt`(`unit` 타입의 유일한 값)를 넣습니다.

```coq (links := 27)
#[export] Instance checkableBool : Checkable bool :=
  {
    checker b := if b then ret Success else ret (Failure tt)
  }.

#[export] Instance checkableDec `{P : Prop} `{Dec P} : Checkable P :=
  {
    checker p := if P? then ret Success else ret (Failure tt)
  }.
```

흥미로운 경우는 `forAll` 조합자입니다. 여기서는 실패 경우에 기록할 쓸모 있는 정보가 _정말로_ 있습니다. 바로 실패를 일으킨 인자입니다.

```coq (links := 28)
Definition forAll {A B : Type} `{Show A} `{Checkable B}
                  (g : G A) (f : A → B)
                : Checker :=
  a <- g ;;
  r <- checker (f a) ;;
  match r with
    Success ⇒ ret Success
  | Failure b ⇒ ret (Failure (a,b))
  end.
```

단순히 `Failure` `a`를 돌려주는 대신, `a`를 `f` `a`가 실패한 이유를 설명하는 `b`와 함께 묶어 둔다는 점에 유의하세요. 이렇게 하면 `forAll`을 여러 개 이어서 쓰고 그 결과를 모두 중첩된 튜플에 담을 수 있습니다.

```coq (links := 29)
End CheckerPlayground4.

(*
Sample (CheckerPlayground4.forAll
          (genTreeSized' 3 (choose(0,3)))
          faultyMirrorP).
*)
```

```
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
```

버그가 여러 번 발견되고 실제 반례가 보고됩니다. 멋지네요!

생성기에서 반복해서 샘플링하는 것이 바로 `QuickChick` 명령이 하는 일입니다. 다만 정해진 개수의 테스트를 실행해 그 결과를 리스트로 돌려주는 대신, 첫 번째 반례를 찾을 때까지만 테스트를 실행합니다.

```coq
(*
QuickChick
  (forAll
     (genTreeSized' 3 (choose(0,3)))
     faultyMirrorP).
*)
```

```
     ===>
     QuickChecking (forAll (genTreeSized' 3 (choose (0, 3))) faultyMirrorP)

     Node (0) (Node (0) (Node (2) (Leaf) (Leaf))
                        (Node (1) (Leaf) (Leaf)))
              (Node (1) (Node (0) (Leaf) (Leaf)) (Leaf))

     *** Failed after 1 tests and 0 shrinks. (0 discards)
```

하지만 이 반례들 자체에도 여전히 아쉬운 점이 있습니다. `faultyMirrorP`의 잘못된 동작을 보여 주는 데 정말로 필요한 것보다 _훨씬_ 큽니다.

여기서 _축소_가 등장합니다.

# 축소
%%%
tag := "QC-lab61"
file := "Shrinking"
number := false
%%%

축소(shrinking, "델타 디버깅"이라고도 합니다)는 어떤 속성의 반례가 주어졌을 때 더 작은 반례를 (탐욕적으로) 찾는 과정입니다.

`A` `→` `list` `A` 타입의 축소 함수 `s`와, 어떤 속성 `P`를 거짓으로 만든다고 알려진 `A` 타입의 값 `x`가 주어지면, QuickChick은 다른 반례를 찾을 때까지 `s` `x`의 모든 원소에 대해 `P`를 시험합니다. 그리고 새 반례에서 출발해 이 과정을 반복하다가, `x`는 속성 `P`를 만족하지 못하지만 `s` `x`의 모든 원소는 만족하는 지점에 이르면 멈춥니다. 이 `x`가 "국소적으로 최소인" 반례입니다.

분명히 이 탐욕 알고리즘은 모든 `x`에 대해 `s` `x`의 모든 원소가 `x`보다 엄격하게 "작을" 때만 제대로 동작합니다. 즉 `x`의 타입에 어떤 전순서가 있어서 `s`가 그 순서에 대해 엄격하게 감소해야 합니다. 이것이 축소기가 올바르기 위한 기본 요건입니다. QuickChick이 자동으로 유도하는 축소기는 모두 이 요건을 보장하지만, 축소기를 직접 만든다면 이 요건을 지키도록 주의해야 합니다.

다음은 `color`에 대한 축소기입니다.

```coq (links := 30)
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
```

대부분의 경우 축소 함수는 주어진 원소보다 "딱 한 단계" 작은 원소들을 돌려주어야 합니다. 예를 들어 QuickChick이 제공하는 리스트의 기본 축소 함수를 살펴봅시다.

```coq
Print shrinkList.
```

```
     ===>
       shrinkList =
         fun (A : Type) (H : Shrink A) =>
            {| shrink := shrinkListAux shrink |}
       : forall A : Type, Shrink A -> Shrink (list A)
```

```coq
Print shrinkListAux.
```

```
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
```

빈 리스트는 그보다 작은 리스트가 없으므로 축소할 수 없습니다. cons 셀은 세 가지 방법으로 축소할 수 있습니다. 리스트의 꼬리를 돌려주거나, 머리는 그대로 두고 꼬리를 축소하거나, 꼬리는 그대로 두고 머리를 축소하는 것입니다. 귀납적으로 생각하면 이 과정으로 더 작은 리스트를 모두 생성할 수 있습니다.

(전문가의 팁: 축소기는 "한 단계 작은" 값을 돌려주어야 한다는 조언을 조금 다듬자면, 클 수도 있는 자료 구조의 경우 축소기가 "약간 작은" 구조를 모두 돌려줄 뿐 아니라 "훨씬 작은" 구조도 한두 개 돌려주면 성능이 크게 좋아질 때가 있습니다. 예를 들어 `2`보다 큰 수 `x`는 `0;` `x` `div` `2;` `pred` `x`로 축소할 수 있습니다.)

트리에 대한 축소 인스턴스를 작성하는 것도 마찬가지로 간단합니다. `Leaf`는 축소하지 않고, `Node`는 왼쪽이나 오른쪽 하위 트리를 돌려주거나, 담긴 값을 축소하거나, 하위 트리 중 하나를 축소하면 됩니다.

```coq (links := 31)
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
```

`shrinkTree`가 있으면 `forAllShrink` 속성 조합자를 사용해 `faultyMirrorP` 같은 속성을 테스트할 수 있습니다. 이 조합자는 축소기를 추가 인자로 받는 `forAll`의 변형입니다.

```coq
(*
  QuickChick
       (forAllShrink
          (genTreeSized' 5 (choose (0,5)))
          shrink
          faultyMirrorP).
*)
```

```
     ===>
       Node (0) (Leaf) (Node (0) (Leaf) (Leaf))

       *** Failed! After 1 tests and 8 shrinks
```

이제 꽤 단순한 반례를 얻었습니다(사실 진짜로 최소인 반례 두 개 중 하나입니다). 이 반례를 보면 `Node`의 두 하위 트리가 서로 다를 때 잘못된 동작이 일어난다는 것을 쉽게 알 수 있습니다.

## 연습문제: 삼진 트리
%%%
tag := "QC-lab62"
number := false
%%%

지금까지 본 내용 대부분을 아우르면서도 비교적 간단한 종합 연습문제로, 노드가 자식을 두 개가 아니라 세 개 가지는 삼진 트리(ternary tree)를 생각해 봅시다.

```coq (links := 32)
Inductive TernaryTree A :=
| TLeaf : TernaryTree A
| TNode :
    A → TernaryTree A → TernaryTree A → TernaryTree A → TernaryTree A.

Arguments TLeaf {A}.
Arguments TNode {A} _ _ _ _.
```

다음과 같은 (잘못된?) 뒤집기 함수도 생각해 봅시다. 이 함수에 대해 무엇을 알아낼 수 있는지 테스트를 좀 해 보겠습니다.

```coq (links := 33)
Fixpoint tern_mirror {A : Type} (t : TernaryTree A) : TernaryTree A :=
  match t with
    | TLeaf ⇒ TLeaf
    | TNode x l m r ⇒ TNode x (tern_mirror r) m (tern_mirror l)
  end.
```

### 연습문제: 별 1개, 표준 (show\_tern\_tree)
%%%
tag := "QC-lab63"
number := false
%%%

삼진 트리에 대한 `Show` 인스턴스를 작성하세요.

```coq
(* 여기를 채우세요 *)
☐
```

### 연습문제: 별 2개, 표준 (gen\_tern\_tree)
%%%
tag := "QC-lab64"
number := false
%%%

삼진 트리에 대한 생성기를 작성하세요.

```coq
(* 여기를 채우세요 *)
```

다음 줄은 nat 삼진 트리를 여럿 생성해야 합니다.

```coq
(* Sample (@genTernTreeSized nat 3 (choose (0,10))). *)
☐
```

### 연습문제: 별 2개, 표준 (shrink\_tern\_tree)
%%%
tag := "QC-lab65"
number := false
%%%

삼진 트리에 대한 축소기를 작성하세요.

```coq
(* 여기를 채우세요 *)
☐
```

삼진 트리에서 루트 노드로부터 시작하는 경로를 정의하려면, 먼저 어느 자식 트리를 고를지에 해당하는 방향을 정의해야 합니다...

```coq (links := 34)
Inductive direction := Left | Middle | Right.
```

방향은 어느 자식 노드를 방문할지를 알려 줍니다. `traverse_node` 함수는 `direction`을 사용해 해당 자식을 방문합니다.

```coq (links := 35)
Definition traverse_node {A} (t:direction) (l m r: TernaryTree A) :=
  match t with
  | Left ⇒ l
  | Middle ⇒ m
  | Right ⇒ r
  end.
```

삼진 트리의 `path`는 `direction`의 리스트입니다.

```coq (links := 36)
Definition path := list direction.
```

경로는 그 안의 `direction`을 차례로 훑으면서 해당 노드를 따라가는 방식으로 순회할 수 있습니다.

```coq (links := 37)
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
```

그리고 경로 전체에서 왼쪽과 오른쪽을 맞바꾸기만 하면 경로를 뒤집을 수 있습니다.

```coq (links := 38)
Definition path_mirror := map (fun t ⇒ match t with
                                     | Left ⇒ Right
                                     | Right ⇒ Left
                                     | _ ⇒ t
                                     end).
```

삼진 트리의 경로에 대한 속성을 진술하기 전에, `nat` 삼진 트리에 대한 결정 가능한 동등성이 있으면 편리합니다.

```coq (links := 39)
#[export] Instance eq_dec_tern_tree (t₁ t₂ : TernaryTree nat) : Dec (t₁ = t₂).
Proof. constructor; dec_eq. Defined.
```

트리에서 경로를 따라가는 것은, 뒤집은 트리에서 뒤집은 경로를 따라간 다음 그 결과 트리를 뒤집은 것과 같아야 합니다.

```coq (links := 40)
Definition tern_mirror_path_flip (t:TernaryTree nat) (p:path) :=
  (  traverse_path p t
   = tern_mirror (traverse_path (path_mirror p) (tern_mirror t))) ?.
```

이 속성으로 `tern_mirror`를 테스트하려면 경로를 생성하고, 표시하고, 축소할 수 있어야 합니다. 먼저 `directions`에 대해 이것들을 유도하겠습니다. `direction`에 대한 `Show` 정의와 `G` 정의는 작성하기 쉽습니다. `shrink`는 기본적으로 왼쪽으로 갑니다.

```coq (links := 41)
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
```

경로의 리스트를 생성하는 데에는 내장 함수 `listOf`를 씁니다. 이 함수는 어떤 타입의 생성기를 받아 그 타입 원소들의 리스트를 생성합니다. `show`와 `shrink`도 각각 `showList`와 `shrinkList`로 똑같이 처리합니다.

```coq (links := 42)
#[export] Instance showPath : Show path := showList.

#[export] Instance genPath : Gen path :=
  {arbitrary := listOf genDirection }.

#[export] Instance shrinkPath : Shrink path := shrinkList.
```

### 연습문제: 별 4개, 표준 (bug\_finding\_tern\_tree)
%%%
tag := "QC-lab66"
number := false
%%%

`genTernTreeSized`와 `shrinkTernTree`를 사용해 `tern_mirror`의 버그를 찾아 (고쳐) 보세요!

```coq
(* 여기를 채우세요 *)
☐
```

# 모두 합치기
%%%
tag := "QC-lab67"
file := "Putting-it-all-Together"
number := false
%%%

이제 필요한 기본 장치는 거의 다 갖췄습니다. 하지만 `forAllShrink`를 쓰고 생성기와 축소기를 명시적으로 넘겨주는 지금의 속성 작성 방식은 여전히 필요 이상으로 번거롭습니다. 타입클래스 마법을 조금 더 부리면 더 가볍게 만들 수 있습니다.

먼저 `G` `A` 타입의 연산자 `arbitrary` 하나만 가진 타입클래스 `Gen` `A`를 도입합니다.

```coq (links := 43)
Module DefineGen.

Class Gen (A : Type) :=
  {
    arbitrary : G A
  }.

End DefineGen.
```

직관적으로 `Gen`은 여러 타입의 생성기를 한결같은 방식으로 포장해서 각각의 이름을 기억할 필요가 없게 해 주는 수단입니다. 모두 그냥 `arbitrary`라고 부르면 됩니다.

```coq (links := 44)
#[export] Instance gen_color : Gen color :=
  {
    arbitrary := genColor
  }.
```

다음으로, 편의를 위해 `Gen`과 `Shrink`를 함께 묶어 둘 모두의 하위 클래스인 `Arbitrary` 타입클래스를 만듭니다.

```coq (links := 45)
Module DefineArbitrary.
Import DefineGen.

Class Arbitrary (A : Type) `{Gen A} `{Shrink A}.
```

(`Arbitrary`의 빈 "본문"은 생략했습니다.)

```coq (links := 46)
End DefineArbitrary.
```

결론이 생성 가능하고 결정 가능한, 양화된 명제에 대해 최상위 `QuickChick` 명령을 쓸 수 있습니다. 속성만 진술하면 나머지는 타입클래스 장치가 알아서 처리합니다.

예를 들어 다음을 테스트하고 싶다고 합시다.

```coq (links := 47)
Conjecture every_color_is_red : ∀ c, c = Red.
```

`color`에 대한 `Gen` 인스턴스와 `Shrink` 인스턴스는 이미 정의했으므로 `Arbitrary` 인스턴스는 자동으로 얻어집니다. 이 중 `Gen` 부분은 "forall" 명제에 대한 검사기 인스턴스가 무작위 `color` 인자를 생성하는 데 사용합니다.

결론이 결정 가능하다는 것을 보이려면 색에 대한 동등성의 `Dec` 인스턴스를 정의해야 합니다.

```coq (links := 48)
#[export] Instance eq_dec_color (x y : color) : Dec (x = y).
Proof. dec_eq. Defined.
```

모두 합치면 다음과 같습니다.

```coq
(* QuickChick every_color_is_red. *)
```

```
     ===>
       QuickChecking every_color_is_red
       Green
       *** Failed after 1 tests and 1 shrinks. (0 discards)
```

# 크기 지정 생성기
%%%
tag := "QC-lab68"
file := "Sized-Generators"
number := false
%%%

트리에 대한 `Arbitrary` 인스턴스를 만들고 싶다고 합시다.

`genTreeSized'`를 쓰고 싶지만, 이 생성기는 `size` 인자를 추가로 받습니다.

다행히 `G` 모나드 자체에 크기 인자가 들어 있으므로, 이 인자를 `genTreeSized'` 같은 생성기에 "연결해" 넘겨줄 수 있습니다.

다시 말해, 크기 지정 생성기를 받아 크기를 받지 않는 생성기를 만들어 내는 연산자 `sized`를 정의할 수 있습니다.

```coq (links := 49)
Module DefineSized.
Import DefineG.

Definition sized {A : Type} (f : nat → G A) : G A :=
  MkG
      (fun n r ⇒
         match f n with
           MkG g ⇒ g n r
         end).

End DefineSized.
```

생성기 조립을 간소화하려면 타입클래스를 하나 더 도입하는 것이 편리합니다. 인스턴스가 크기 지정 생성기인 `GenSized`입니다.

```coq (links := 50)
Module DefineGenSized.

Class GenSized (A : Type) :=
  {
    arbitrarySized : nat → G A
  }.
```

그러면 `sized`를 사용해, `GenSized` 인스턴스가 있는 타입에 대한 범용 `Gen` 인스턴스를 정의할 수 있습니다.

```coq (links := 51)
#[export] Instance GenOfGenSized {A} `{GenSized A} : Gen A :=
  {
    arbitrary := sized arbitrarySized
  }.

End DefineGenSized.
```

이제 `arbitrarySized`의 구현만 제공하면 트리에 대한 `Gen` 인스턴스를 만들 수 있습니다.

```coq (links := 52)
#[export] Instance genTree {A} `{Gen A} : GenSized (Tree A) :=
  {| arbitrarySized n := genTreeSized' n arbitrary |}.
```

마지막으로, 트리에 대한 `Arbitrary` 인스턴스가 있으니 `QuickChick` 명령에 `faultyMirrorP`만 넘겨주면 됩니다.

```coq
(* QuickChick faultyMirrorP. *)
```

## 연습문제: 별 2개, 표준 (tern\_tree\_typeclasses)
%%%
tag := "QC-lab69"
number := false
%%%

`QuickChick` `tern_mirror_path_flip`을 직접 실행할 수 있도록 `GenSized`와 `Shrink`에 대한 타입클래스 인스턴스를 추가하세요.

```coq
(* 여기를 채우세요 *)

(*QuickChick tern_mirror_path_flip. *)
☐
```

# 자동화
%%%
tag := "QC-lab70"
file := "Automation"
number := false
%%%

`Show` 인스턴스와 `Arbitrary` 인스턴스를 작성하는 일은 대개 어렵지 않지만, 새 `Inductive` 타입 선언이 많이 들어 있는 코드를 테스트할 때는 지루해질 수 있습니다. 이 과정을 간소화하기 위해 `QuickChick`은 단순한 데이터 타입에 대해 이런 인스턴스를 자동으로 유도해 주는 자동화 기능을 제공합니다!

```coq
QCDerive Arbitrary for Tree.
```

```
     ===> GenSizedree is defined
     ===> ShrinkTree is defined
```

```coq
Print GenSizedTree.
Print ShrinkTree.

QCDerive Show for Tree.
```

```
===> ShowTree is defined
```

```coq
Print ShowTree.
```

# 통계 수집
%%%
tag := "QC-lab71"
file := "Collecting-Statistics"
number := false
%%%

이 튜토리얼 앞부분에서 우리가 처음 정의한 `genTreeSized`가 `Leaf` 생성자를 너무 많이 만들어 내는 것 같다는 점을 관찰했습니다.

그때는 `Sample`의 결과 몇 개를 눈으로 훑어보기만 해도 테스트 케이스의 분포에 뭔가 문제가 있다는 것을 알 수 있었습니다. 하지만 더 큰 샘플 집합에서 더 폭넓은 통계를 모으는 것이 유용할 때가 많습니다.

여기서 또 다른 속성 조합자인 `collect`가 등장합니다.

```coq
Check @collect.
```

```
     ===>
     @collect
       : forall A prop : Type, Show A -> Checkable prop ->
           A -> prop -> Checker
```

즉 `collect`는 검사 가능한 명제를 받아 (같은 명제에 대한) 새 `Checker`를 돌려줍니다.

그와 함께, `Show`로 표시할 수 있는 어떤 타입 `A`의 값도 하나 받습니다. 이 값은 마지막에 모아서 정리해 표시할 수 있도록 (앞에서 본 `Result` 구조를 확장한 버전 안에) 내부적으로 기억해 둡니다.

예를 들어 `Tree`의 `size`를 다음과 같이 잰다고 합시다.

```coq (links := 53)
Fixpoint size {A} (t : Tree A) : nat :=
  match t with
    | Leaf ⇒ O
    | Node _ l r ⇒ 1 + size l + size r
  end.
```

생성하는 트리들의 크기를 모으기 위해 가짜 속성 `treeProp`을 작성할 수 있습니다.

```coq (links := 54)
Definition treeProp (g : nat → G nat → G (Tree nat)) n :=
  forAll (g n (choose (0,n))) (fun t ⇒ collect (size t) true).

(* QuickChick (treeProp genTreeSized 5). *)
```

```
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
```

테스트의 62.5%(4947 + 1258 / 10000)가 `Leaf`이거나 빈 `Node`이고, 크기가 더 큰 테스트는 꽤 적다는 것을 알 수 있습니다.

이것을 `genTreeSized'`와 비교해 봅시다.

```coq
(* QuickChick (treeProp genTreeSized' 5). *)
```

```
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
```

이 생성기는 아주 작은 예를 훨씬 적게 만들어 내므로, 흥미로운 속성을 더 효율적으로 테스트할 수 있을 것입니다. 하지만 여전히 빈 트리가 많이 생성됩니다. 이 점을 어떻게 할 수 있을까요?

## 연습문제: 별 2개, 표준 (genTreeSized'')
%%%
tag := "QC-lab72"
number := false
%%%

빈 트리를 더 적게 생성하는 생성기 `genTreeSized''`를 작성하세요. `collect`를 사용해 결과를 확인하세요.

```coq
(* 여기를 채우세요 *)
☐
```

# 사전 조건 다루기
%%%
tag := "QC-lab73"
file := "Dealing-with-Preconditions"
number := false
%%%

속성 기반 테스팅에서 흔히 마주치는 속성 중 큰 부류가 _사전 조건이 있는 속성_입니다. 타입 정보를 바탕으로 입력을 생성하는 QuickChick의 기본 방식은 이런 속성에 대해 비효율적일 수 있습니다. 특히 사전 조건이 드문드문한 속성(즉 입력 정의역에 비해 사전 조건이 드물게 만족되는 속성)에서 그렇습니다.

정렬된 리스트에 자연수를 삽입하는 함수를 생각해 봅시다.

```coq (links := 55)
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
```

`insert`는 _조건부_ 속성으로 테스트할 수 있습니다. 조건부 속성은 \_==>\_를 사용해 함의를 나타냅니다.

```coq
Check implication.
(*
<<
     ===> implication : bool -> Checker -> Checker
>>
*)
```

_implication_ 함수는 불리언(사전 조건)과 Checker(속성의 결론)를 받습니다. 불리언이 참이면 Checker를 테스트하고, 그렇지 않으면 현재 테스트를 기각합니다. \_==>\_ 표기법은 _Checker\_scope_에 있습니다.

```coq (links := 56)
Open Scope Checker_scope.
Definition insert_spec (x : nat) (l : list nat) :=
  sorted l ==> sorted (insert x l).

Definition test_insert_spec :=
  forAll (choose (0,10)) (fun x ⇒
  forAll (listOf (choose (0,10))) (fun l ⇒
  insert_spec x l)).

(* QuickChick test_insert_spec. *)
```

```
     ===>
       QuickChecking test_insert_spec
       +++ Passed 10000 tests (17325 discards)
```

이 속성을 테스트하기 위해 QuickChick은 무작위 정수 `x`와 리스트 `l`을 생성하고, 생성된 `l`이 정렬되어 있는지 _검사_한 다음, 정렬되어 있으면 결론을 검사하러 넘어갑니다. 정렬되어 있지 않으면 생성한 입력을 버리고 다시 시도합니다.

보다시피 이렇게 하면 버려지는 테스트가 많아질 수 있습니다(이 경우에는 성공한 테스트의 약 두 배입니다). 이는 CPU를 많이 낭비하고 테스트를 비효율적으로 만듭니다.

하지만 낭비되는 노력은 문제 축에도 끼지 못합니다! `collect`를 사용해 생성된 리스트의 길이 분포를 살짝 들여다봅시다.

```coq (links := 57)
Definition insert_spec' (x : nat) (l : list nat) :=
  collect (List.length l) (insert_spec x l).

Definition test_insert_spec' :=
  forAll (choose (0,10)) (fun x ⇒
  forAll (listOf (choose (0,10))) (fun l ⇒
  insert_spec' x l)).

(* QuickChick test_insert_spec'. *)
```

```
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
```

대다수 입력의 길이가 2 이하이고, 더 긴 리스트는 거의 항상 버려집니다!

(앞의 통계에서 수상하다고 느꼈을지도 모르는 점, 즉 무작위로 생성한 리스트의 1/3이 이미 정렬되어 있었다는 점이 이것으로 설명됩니다!)

사전 조건이 있는 속성을 다룰 때는, 그 속성을 만족하면서 분포가 고른 무작위 데이터를 만드는 사용자 정의 생성기를 작성하는 것이 일반적인 관행입니다.

예를 들어 원소가 `low`와 `high` 사이에 있는 정렬된 리스트는 다음과 같이 생성할 수 있습니다...

```coq (links := 58)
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
```

생성되는 리스트의 길이를 조절하기 위해 늘 하던 대로 `size` 매개변수를 씁니다.

`size`가 0이면 빈 리스트만 돌려줄 수 있는데, 빈 리스트는 항상 정렬되어 있습니다. `size`가 0이 아니면 `high`가 `low`보다 작은지 추가로 검사해야 합니다(그렇다면 이때도 빈 리스트를 돌려줍니다). 그렇지 않으면 cons 셀을 생성하는 쪽을 고를 수 있습니다. 이때 머리는 `low`와 `high` 사이에서 생성하고 꼬리는 재귀적으로 생성합니다.

```coq
(* Sample (genSortedList 0 10 10). *)
```

마지막으로 `forAllShrink`를 사용해 새 생성기로 속성을 정의할 수 있습니다.

```coq (links := 59)
Definition insert_spec_sorted (x : nat) :=
  forAllShrink
    (genSortedList 0 10 10)
    shrink
    (fun l ⇒ insert_spec' x l).
```

이제 길이 분포가 훨씬 나아 보이고, 버려지는 테스트도 하나도 없습니다!

```coq (links := 60)
QuickChick insert_spec_sorted.
```

```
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
```

그럼 이제 만족해도 될까요?

## 연습문제: 별 5개, 표준, 선택 (uniform\_sorted)
%%%
tag := "QC-lab74"
number := false
%%%

"collect"를 사용해, 0과 5 사이의 수로 이루어진 정렬된 리스트를 생성할 때 생성된 리스트에 서로 다른 _수_들이 나타나는 빈도가 균등한지 알아보세요.

균등하지 않다면 그 이유를 알아내세요. 그런 다음 (길이의 균등성은 유지하면서) 더 균등한 분포를 얻는 다른 생성기를 작성하세요.

```coq
(* 여기를 채우세요 *)
☐
```

## 또 다른 사전 조건: 이진 탐색 트리
%%%
tag := "QC-lab75"
number := false
%%%

이 장을 마무리하며 _이진 탐색 트리_를 살펴봅시다.

`isBST` 술어는 원소가 `low`와 `high` 사이에 있는 트리를 규정합니다.

```coq (links := 61)
Fixpoint isBST (low high: nat) (t : Tree nat) :=
  match t with
  | Leaf ⇒ true
  | Node x l r ⇒ (low <? x) && (x <? high)
                  && (isBST low x l) && (isBST x high r)
  end.
```

다음은 이진 탐색 트리에 대한 (잘못된?) 삽입 함수입니다.

```coq (links := 62)
Fixpoint insertBST (x : nat) (t : Tree nat) :=
  match t with
  | Leaf ⇒ Node x Leaf Leaf
  | Node x' l r ⇒ if x <? x' then Node x' (insertBST x l) r
                   else Node x' l (insertBST x r)
  end.
```

경계 `low`와 `high` 안에 있는 원소를 이진 탐색 트리에 삽입하면 그 결과도 이진 탐색 트리이리라고 기대할 수 있습니다.

```coq (links := 63)
Definition insertBST_spec (low high : nat) (x : nat) (t : Tree nat) :=
  (low <? x) ==>
  (x <? high) ==>
  (isBST low high t) ==>
  isBST low high (insertBST x t).

(* QuickChick insertBST_spec. *)
```

```
    ===>
      QuickChecking insertBST_spec
      0
      5
      4
      Node (4) (Leaf) (Leaf)
      *** Failed after 85 tests and 1 shrinks. (1274 discards)
```

담긴 값이 같은 `Node`에 원소를 삽입할 때 버그가 있다는 것을 알 수 있습니다. 원소가 이미 이진 탐색 트리에 있다면 트리를 바꾸지 말아야 합니다.

하지만 테스트에 드는 노력을 너무 많이 낭비하고 있습니다. 실제로 버그를 고치고 ...

```coq (links := 64)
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
```

... 다시 시도해 보면 ...

```coq
(* QuickChick insertBST_spec'. *)
```

```
     ===>
     QuickChecking insertBST_spec'
     *** Gave up! Passed only 1281 tests
     Discarded: 20000
```

... 테스트의 90%가 버려지고 있다는 것을 알 수 있습니다.

### 연습문제: 별 4개, 표준 (gen\_bst)
%%%
tag := "QC-lab76"
number := false
%%%

이진 탐색 트리를 직접 만들어 내는 생성기를 작성해, 버려지는 테스트 없이 테스트 10000개를 실행할 수 있게 하세요.

```coq
(* 여기를 채우세요 *)
☐
```

```coq
(* 2026-08-24 10:31 *)
```
