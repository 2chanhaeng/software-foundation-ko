import VersoManual
import SFVerso
import LF.ProofObjects.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "ProofObjects: 커리-하워드 대응" =>
%%%
tag := "ProofObjects"
file := "ProofObjects"
number := false
%%%

```coq (links := 1)
Set Warnings "-notation-overridden,-notation-incompatible-prefix".
From LF Require Export IndProp.
```

> "알고리즘은 증명의 계산적 내용이다." (Robert Harper)

지금까지 보았듯이 Rocq에는 `nat`이나 `list` 같은 귀납 데이터 타입과 그 위의 함수를 사용하는 _프로그래밍_ 메커니즘과, (`ev` 같은) 귀납적 명제, 함의, 전칭 양화 등을 사용해 그 프로그램의 성질을 _증명_하는 메커니즘이 모두 있습니다. 지금까지는 이 두 메커니즘을 대체로 서로 꽤 동떨어진 것처럼 다루었고, 많은 경우 이렇게 생각하는 편이 좋습니다. 하지만 Rocq의 프로그래밍 기능과 증명 기능이 밀접하게 관련되어 있다는 단서도 이미 보았습니다. 예를 들어 `Inductive` 키워드는 데이터 타입과 명제를 선언하는 데 모두 쓰이고, `→`는 데이터에 대한 함수의 타입과 논리적 함의를 나타내는 데 모두 쓰입니다. 이것은 단지 구문상의 우연이 아닙니다! 사실 Rocq에서 프로그램과 증명은 거의 같은 것입니다. 이 장에서는 이 연결 관계를 더 자세히 살펴봅니다.

기본 아이디어는 이미 보았습니다. Rocq에서 증명 가능성은 언제나 _증거_로 뒷받침됩니다. 기본적인 명제의 증명을 구성할 때 우리는 실제로 증거의 트리를 만들고 있는 것이며, 이 트리는 구체적인 자료 구조로 생각할 수 있습니다.

명제가 `A` `→` `B` 같은 함의라면, 그 증명은 증거 _변환기_, 즉 A에 대한 증거를 B에 대한 증거로 바꾸는 방법입니다. 따라서 근본적인 수준에서 보면 증명이란 그저 증거를 다루는 프로그램입니다.

질문: 증거가 데이터라면, 명제 자체는 무엇일까요?

답: 명제는 타입입니다!

`ev` 성질의 형식적 정의를 다시 살펴봅시다.

```coq (links := 2)
Inductive ev : nat → Prop :=
  | ev_0                       : ev 0
  | ev_SS (n : nat) (H : ev n) : ev (S (S n)).
```

여기서 ":"는 "타입을 가진다" 또는 "…의 증명이다"라고 읽을 수 있습니다. 예를 들어 `ev`의 정의에서 두 번째 줄은 `ev_0` `:` `ev` `0`임을 선언합니다. "`ev_0`은 `ev` `0` 타입을 가진다" 대신 "`ev_0`은 `ev` `0`의 증명이다"라고 말할 수 있습니다.

타입과 명제 사이의 이 말장난, 즉 "타입을 가진다"라는 뜻으로 쓰인 `:`, 그리고 "…의 증명이다" 또는 "…에 대한 증거이다"라는 뜻으로 쓰인 `:` 사이의 말장난을 _커리-하워드 대응_이라고 합니다. 커리-하워드 대응은 논리의 세계와 계산의 세계 사이에 깊은 연결이 있음을 말해 줍니다.

```
                 명제  ~  타입
                 증명  ~  프로그램
```

간략한 역사와 현대적인 해설은 {anchorRef "Bib-Wadler-2015"}[\[Wadler 2015\]]를 참고하세요.

이 연결로부터 유용한 통찰을 많이 얻을 수 있습니다. 우선 `ev_SS` 생성자의 타입을 자연스럽게 해석할 수 있습니다.

```coq (links := 3)
Check ev_SS
  : ∀ n,
      ev n →
      ev (S (S n)).
```

이것은 "`ev_SS`는 두 인자, 즉 수 `n`과 명제 `ev` `n`에 대한 증거를 받아서 명제 `ev` `(S` `(S` `n))`에 대한 증거를 내놓는 생성자이다"라고 읽을 수 있습니다.

이제 앞에서 보았던 `ev`에 관한 증명을 다시 살펴봅시다.

```coq (links := 4)
Theorem ev_4 : ev 4.
Proof.
  apply ev_SS. apply ev_SS. apply ev_0. Qed.
```

일반적인 데이터 값이나 함수에서 그랬듯이, `Print` 명령을 사용하면 이 증명 스크립트로부터 만들어진 _증명 객체_를 볼 수 있습니다.

```coq
Print ev_4.
(* ===> ev_4 = ev_SS 2 (ev_SS 0 ev_0)
      : ev 4  *)
```

실제로 증명 스크립트를 전혀 쓰지 않고 이 증명 객체를 직접 적을 수도 있습니다.

```coq (links := 5)
Check (ev_SS 2 (ev_SS 0 ev_0))
  : ev 4.
```

식 `ev_SS` `2` `(ev_SS` `0` `ev_0)`은 매개변수화된 생성자 `ev_SS`를 구체적인 인자 `2`와 `0`, 그리고 그 전제인 `ev` `2`와 `ev` `0`에 대응하는 증명 객체로 인스턴스화합니다. 달리 생각하면 `ev_SS`는 특정한 수에 적용되면 그 수가 짝수라는 증거에 다시 적용되기를 기다리는 기본 "증거 생성자"라고 볼 수 있습니다. 그 타입

```coq
∀ n, ev n → ev (S (S n)),
```

은 바로 이 기능을 나타냅니다. 이는 다형적 타입 `∀` `X,` `list` `X`가 생성자 `nil`을 타입으로부터 그 타입의 원소를 담는 빈 리스트로 가는 함수로 생각할 수 있다는 사실을 나타내는 것과 같은 방식입니다.

{ref "Logic"}[Logic] 장에서 보았듯이, 함수 적용 구문을 사용하면 보조정리의 전칭 양화된 변수를 인스턴스화할 수 있을 뿐 아니라 그 보조정리가 요구하는 가정에 대한 증거도 넘겨줄 수 있습니다. 예를 들면 다음과 같습니다.

```coq (links := 6)
Theorem ev_4': ev 4.
Proof.
  apply (ev_SS 2 (ev_SS 0 ev_0)).
Qed.
```

# 증명 스크립트
%%%
tag := "ProofObjects-lab321"
file := "Proof-Scripts"
number := false
%%%

지금까지 이야기한 _증명 객체_는 Rocq가 동작하는 방식의 핵심에 있습니다. Rocq가 증명 스크립트를 따라갈 때 내부에서 일어나는 일은 증명 객체, 즉 증명하려는 명제를 타입으로 가지는 항을 점차 구성해 나가는 것입니다. `Proof`와 `Qed` 사이의 택틱들은 필요한 타입의 항을 어떻게 쌓아 올릴지 Rocq에 알려 줍니다. 이 과정을 실제로 보기 위해, 다음 택틱 증명의 여러 지점에서 `Show` `Proof` 명령으로 증명 트리의 현재 상태를 출력해 봅시다.

```coq (links := 7)
Theorem ev_4'' : ev 4.
Proof.
  Show Proof.
  apply ev_SS.
  Show Proof.
  apply ev_SS.
  Show Proof.
  apply ev_0.
  Show Proof.
Qed.
```

어느 순간이든 Rocq는 "구멍"(여기서는 `?Goal` 등으로 표시됨)이 있는 항을 구성해 둔 상태이며, 이 구멍을 채우려면 어떤 타입의 증거가 필요한지 알고 있습니다.

각 구멍은 하위 목표 하나에 대응하며, 하위 목표가 더 이상 남지 않으면 증명이 끝납니다. 이 시점에 우리가 만든 증거는 `Theorem` 명령에 주어진 이름으로 전역 문맥에 저장됩니다.

택틱 증명은 편리하지만 Rocq에서 꼭 필요한 것은 아닙니다. 원리적으로는 필요한 증거를 언제나 손으로 직접 구성할 수 있습니다. 그런 다음 (`Theorem` 대신) `Definition`을 사용해 이 증거에 전역 이름을 붙이면 됩니다.

```coq (links := 8)
Definition ev_4''' : ev 4 :=
  ev_SS 2 (ev_SS 0 ev_0).
```

증명을 만드는 이 모든 방법은 결국 전역 환경에 정확히 같은 증거를 저장하게 됩니다.

```coq
Print ev_4.
(* ===> ev_4    =   ev_SS 2 (ev_SS 0 ev_0) : ev 4 *)
Print ev_4'.
(* ===> ev_4'   =   ev_SS 2 (ev_SS 0 ev_0) : ev 4 *)
Print ev_4''.
(* ===> ev_4''  =   ev_SS 2 (ev_SS 0 ev_0) : ev 4 *)
Print ev_4'''.
(* ===> ev_4''' =   ev_SS 2 (ev_SS 0 ev_0) : ev 4 *)
```

## 연습문제: 별 2개, 표준 (eight\_is\_even)
%%%
tag := "ProofObjects-lab322"
number := false
%%%

`ev` `8`임을 보이는 택틱 증명과 증명 객체를 작성하세요.

```coq (links := 9)
Theorem ev_8 : ev 8.
Proof.
  (* 여기를 채우세요 *) Admitted.

Definition ev_8' : ev 8
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
☐
```

# 양화사, 함의, 함수
%%%
tag := "ProofObjects-lab323"
file := "Quantifiers-Implications-Functions"
number := false
%%%

(자료 구조와 프로그램이 사는) Rocq의 계산 세계에는 타입에 화살표가 들어 있는 값이 두 종류 있습니다. `Inductive`로 정의된 데이터 타입이 도입하는 _생성자_, 그리고 _함수_입니다.

마찬가지로 (우리가 증명을 수행하는) Rocq의 논리 세계에는 함의에 대한 증거를 내놓는 방법이 두 가지 있습니다. `Inductive`로 정의된 명제가 도입하는 생성자, 그리고... 함수입니다!

예를 들어 다음 진술을 생각해 봅시다.

```coq (links := 10)
Theorem ev_plus4 : ∀ n, ev n → ev (4 + n).
Proof.
  intros n H. simpl.
  apply ev_SS.
  apply ev_SS.
  apply H.
Qed.
```

`ev_plus4`에 대응하는 증명 객체는 무엇일까요?

우리가 찾는 것은 _타입_이 `∀` `n,` `ev` `n` `→` `ev` `(4` `+` `n)`인 식, 즉 두 인자(수 하나와 증거 하나)를 받아 증거 하나를 돌려주는 _함수_입니다!

바로 이것입니다.

```coq (links := 11)
Definition ev_plus4' : ∀ n, ev n → ev (4 + n) :=
  fun (n : nat) ⇒ fun (H : ev n) ⇒
    ev_SS (S (S n)) (ev_SS n H).
```

`fun` `n` `⇒` `blah`는 "`n`이 주어지면 `blah`를 내놓는 함수"를 뜻하고, Rocq는 `4` `+` `n`과 `S` `(S` `(S` `(S` `n)))`를 같은 것으로 취급한다는 점을 떠올려 봅시다. 이 정의를 동치인 다른 방식으로 쓰면 다음과 같습니다.

```coq (links := 12)
Definition ev_plus4'' (n : nat) (H : ev n)
                    : ev (4 + n) :=
  ev_SS (S (S n)) (ev_SS n H).

Check ev_plus4'' : ∀ n : nat, ev n → ev (4 + n).
```

`ev_plus4`가 증명하는 명제를 함수 타입으로 보면 흥미로운 점이 하나 드러납니다. 두 번째 인자의 타입인 `ev` `n`이 첫 번째 인자 `n`의 _값_을 언급한다는 것입니다.

이런 _의존 타입_은 대부분의 주류 프로그래밍 언어에서는 찾아볼 수 없지만, 지난 수십 년간 함수형 프로그래밍 커뮤니티에서 활발하게 이루어진 연구들이 보여 주듯 프로그래밍에서도 꽤 유용할 수 있습니다.

함의(`→`)와 양화(`∀`)가 모두 증거에 대한 함수에 대응한다는 점에 유의하세요. 사실 이 둘은 정말로 같은 것입니다. `→`는 의존성이 없는, 즉 화살표 왼쪽에 있는 타입에 이름을 붙일 필요가 없는 경우에 `∀`를 퇴화된 방식으로 쓴 것을 줄여 쓴 표기일 뿐입니다.

```coq
   ∀ (x:nat), nat
=  ∀ (_:nat), nat
=  nat          → nat
```

예를 들어 다음 명제를 생각해 봅시다.

```coq (links := 13)
Definition ev_plus2 : Prop :=
  ∀ n, ∀ (E : ev n), ev (n + 2).
```

이 명제에 속하는 증명 항은 두 인자, 즉 수 `n`과 `n`이 짝수라는 어떤 증거 `E`를 받는 함수일 것입니다. 하지만 이 증거의 이름 `E`는 `ev_plus2`의 진술 나머지 부분에서 쓰이지 않으므로, 굳이 이름을 지어 주는 것은 좀 쓸데없는 일입니다. 대신 실제 이름 자리에 더미 식별자 `_`를 써서 다음과 같이 적을 수 있습니다.

```coq (links := 14)
Definition ev_plus2' : Prop :=
  ∀ n, ∀ (_ : ev n), ev (n + 2).
```

또는 똑같은 것을 좀 더 익숙한 방식으로 적을 수도 있습니다.

```coq (links := 15)
Definition ev_plus2'' : Prop :=
  ∀ n, ev n → ev (n + 2).
```

일반적으로 "`P` `→` `Q`"는 "`∀` `(_:P),` `Q`"에 대한 문법적 설탕일 뿐입니다.

# 택틱으로 프로그래밍하기
%%%
tag := "ProofObjects-lab324"
file := "Programming-with-Tactics"
number := false
%%%

택틱 스크립트를 실행하는 대신 명시적인 항을 주어 증명을 만들 수 있다면, 반대로 명시적인 항을 적는 대신 택틱을 사용해 _프로그램_을 만들 수도 있는지 궁금할 것입니다.

물론 답은 '그렇다'입니다!

```coq (links := 16)
Definition add2 : nat → nat.
intros n.
Show Proof.
apply S.
Show Proof.
apply S.
Show Proof.
apply n. Defined.

Print add2.
(* ==>
    add2 = fun n : nat => S (S n)
          : nat -> nat
*)

Compute add2 2.
(* ==> 4 : nat *)
```

`Definition`을 `:=`와 항으로 끝내지 않고 `.`으로 끝냈다는 점에 유의하세요. 이렇게 하면 Rocq는 `nat` `→` `nat` 타입의 객체를 만들기 위해 _증명 스크립트 모드_로 들어갑니다. 또한 증명을 `Qed` 대신 `Defined`로 끝냈는데, 이렇게 하면 정의가 _투명_해져서 일반적으로 정의한 함수처럼 계산에 사용할 수 있습니다. (`Qed`로 정의한 객체는 계산할 때 불투명합니다.)

이 기능은 주로 의존 타입을 가진 함수를 작성할 때 유용한데, 이 책에서는 그런 함수를 더 깊이 다루지 않습니다. 하지만 이 기능은 Rocq의 기본 아이디어들이 얼마나 균일하고 서로 직교하는지를 잘 보여 줍니다.

# 귀납 타입으로서의 논리 연결사
%%%
tag := "ProofObjects-lab325"
file := "Logical-Connectives-as-Inductive-Types"
number := false
%%%

귀납적 정의는 지금까지 본 논리 연결사 대부분을 표현할 수 있을 만큼 강력합니다. 실제로 Rocq에 내장된 것은 (함의를 특수한 경우로 포함하는) 전칭 양화뿐이고, 나머지는 모두 귀납적으로 정의됩니다.

어떻게 정의되는지 살펴봅시다.

```coq (links := 17)
Module Props.
```

## 논리곱
%%%
tag := "ProofObjects-lab326"
number := false
%%%

`P` `∧` `Q`가 성립함을 증명하려면 `P`와 `Q` 모두에 대한 증거를 제시해야 합니다. 따라서 `P` `∧` `Q`에 대한 증명 객체를 두 증명, 즉 `P`에 대한 증명과 `Q`에 대한 증명의 쌍으로 정의하는 것이 자연스럽습니다. 이로부터 다음 정의가 나옵니다.

```coq (links := 18)
Module And.

Inductive and (P Q : Prop) : Prop :=
  | conj : P → Q → and P Q.

Arguments conj [P] [Q].

Notation "P /\ Q" := (and P Q) : type_scope.
```

{ref "Poly"}[Poly] 장에서 정의한 `prod` 타입과 비슷하다는 점에 주목하세요. 유일한 차이는 `prod`는 `Type` 인자를 받는 반면 `and`는 `Prop` 인자를 받는다는 것뿐입니다.

```coq
Print prod.
(* ===>
   Inductive prod (X Y : Type) : Type :=
   | pair : X -> Y -> X * Y. *)
```

이 유사성을 보면 왜 논리곱 가설에 `destruct`와 `intros` 패턴을 쓸 수 있는지 분명해질 것입니다. 경우 분석을 하면 `P` `∧` `Q`가 증명될 수 있었던 모든 방법을 고려할 수 있는데, 여기서는 그 방법이 (`conj` 생성자) 하나뿐입니다.

```coq (links := 19)
Theorem proj1' : ∀ P Q,
  P ∧ Q → P.
Proof.
  intros P Q HPQ. destruct HPQ as [HP HQ]. apply HP.
  Show Proof.
Qed.
```

마찬가지로 `split` 택틱은 사실 생성자가 정확히 하나인 귀납적으로 정의된 명제라면 무엇에든 쓸 수 있습니다. 특히 `and`에도 쓸 수 있습니다.

```coq (links := 20)
Lemma and_comm : ∀ P Q : Prop, P ∧ Q ↔ Q ∧ P.
Proof.
  intros P Q. split.
  - intros [HP HQ]. split.
    + apply HQ.
    + apply HP.
  - intros [HQ HP]. split.
    + apply HP.
    + apply HQ.
Qed.

End And.
```

이를 보면 `and`의 귀납적 정의를 왜 지금까지 해 온 것처럼 택틱으로 다룰 수 있는지 알 수 있습니다. 또한 패턴 매칭을 사용해 이 정의로 증명을 직접 만들 수도 있습니다. 예를 들면 다음과 같습니다.

```coq (links := 21)
Definition proj1'' P Q (HPQ : P ∧ Q) : P :=
  match HPQ with
  | conj HP HQ ⇒ HP
  end.

Definition and_comm'_aux P Q (H : P ∧ Q) : Q ∧ P :=
  match H with
  | conj HP HQ ⇒ conj HQ HP
  end.

Definition and_comm' P Q : P ∧ Q ↔ Q ∧ P :=
  conj (and_comm'_aux P Q) (and_comm'_aux Q P).
```

### 연습문제: 별 2개, 표준 (conj\_fact)
%%%
tag := "ProofObjects-lab327"
number := false
%%%

다음 명제에 대한 증명 객체를 구성하세요.

```coq (links := 22)
Definition conj_fact : ∀ P Q R, P ∧ Q → Q ∧ R → P ∧ R
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
☐
```

## 논리합
%%%
tag := "ProofObjects-lab328"
number := false
%%%

논리합의 귀납적 정의는 논리합의 양쪽에 하나씩, 생성자 두 개를 사용합니다.

```coq (links := 23)
Module Or.

Inductive or (P Q : Prop) : Prop :=
  | or_introl : P → or P Q
  | or_intror : Q → or P Q.

Arguments or_introl [P] [Q].
Arguments or_intror [P] [Q].

Notation "P \/ Q" := (or P Q) : type_scope.
```

이 선언을 보면 논리합 가설에 `destruct` 택틱을 쓸 때 어떻게 동작하는지 설명됩니다. 생성되는 하위 목표들이 `or_introl`과 `or_intror` 생성자의 모양과 일치하기 때문입니다.

이번에도 택틱에 기대지 않고 `or`가 들어간 정리의 증명 객체를 직접 작성할 수 있습니다.

```coq (links := 24)
Definition inj_l : ∀ (P Q : Prop), P → P ∨ Q :=
  fun P Q HP ⇒ or_introl HP.

Theorem inj_l' : ∀ (P Q : Prop), P → P ∨ Q.
Proof.
  intros P Q HP. left. apply HP.
  Show Proof.
Qed.

Definition or_elim : ∀ (P Q R : Prop), (P ∨ Q) → (P → R) → (Q → R) → R :=
  fun P Q R HPQ HPR HQR ⇒
    match HPQ with
    | or_introl HP ⇒ HPR HP
    | or_intror HQ ⇒ HQR HQ
    end.

Theorem or_elim' : ∀ (P Q R : Prop), (P ∨ Q) → (P → R) → (Q → R) → R.
Proof.
  intros P Q R HPQ HPR HQR.
  destruct HPQ as [HP | HQ].
  - apply HPR. apply HP.
  - apply HQR. apply HQ.
Qed.

End Or.
```

### 연습문제: 별 2개, 표준 (or\_commut')
%%%
tag := "ProofObjects-lab329"
number := false
%%%

다음 명제에 대한 증명 객체를 구성하세요.

```coq (links := 25)
Definition or_commut' : ∀ P Q, P ∨ Q → Q ∨ P
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
☐
```

## 존재 양화
%%%
tag := "ProofObjects-lab330"
number := false
%%%

존재 양화사에 대한 증거를 내놓으려면 증인 `x`를 `x`가 성질 `P`를 만족한다는 증명과 함께 묶어 줍니다.

```coq (links := 26)
Module Ex.

Inductive ex {A : Type} (P : A → Prop) : Prop :=
  | ex_intro : ∀ x : A, P x → ex P.

Notation "'exists' x , p" :=
  (ex (fun x ⇒ p))
    (at level 200, right associativity) : type_scope.

End Ex.
```

이 부분은 조금 풀어서 설명할 필요가 있겠습니다. 핵심 정의는 `ex` `P` 꼴의 명제를 만드는 데 쓰이는 타입 형성자 `ex`에 대한 것인데, 여기서 `P` 자체는 타입 `A`에 속하는 증인 값을 명제로 보내는 _함수_입니다. 그리고 `ex_intro` 생성자는 증인 `x`와 `P` `x`의 증명이 주어졌을 때 `ex` `P`에 대한 증거를 구성하는 방법을 제공합니다.

표준 라이브러리의 표기법은 위의 것을 조금 확장한 것으로, `∃` `x` `y,` `P` `x` `y` 같은 구문 형태도 쓸 수 있게 해 줍니다.

더 익숙한 형태인 `∃` `x,` `ev` `x`는 문법적 설탕을 벗기면 `ex`가 들어간 식이 됩니다.

```coq (links := 27)
Check ex (fun n ⇒ ev n) : Prop.
```

`ex`가 들어간 증명 객체를 명시적으로 정의하는 방법은 다음과 같습니다.

```coq (links := 28)
Definition some_nat_is_even : ∃ n, ev n :=
  ex_intro ev 4 (ev_SS 2 (ev_SS 0 ev_0)).
```

### 연습문제: 별 2개, 표준 (ex\_ev\_Sn)
%%%
tag := "ProofObjects-lab331"
number := false
%%%

다음 명제에 대한 증명 객체를 구성하세요.

```coq (links := 29)
Definition ex_ev_Sn : ex (fun n ⇒ ev (S n))
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
☐
```

증명 항에서 존재 양화를 분해하려면 그냥 match를 쓰면 됩니다.

```coq (links := 30)
Definition dist_exists_or_term (X:Type) (P Q : X → Prop) :
  (∃ x, P x ∨ Q x) → (∃ x, P x) ∨ (∃ x, Q x) :=
  fun H ⇒ match H with
           | ex_intro _ x Hx ⇒
               match Hx with
               | or_introl HPx ⇒ or_introl (ex_intro _ x HPx)
               | or_intror HQx ⇒ or_intror (ex_intro _ x HQx)
               end
           end.
```

### 연습문제: 별 2개, 표준 (ex\_match)
%%%
tag := "ProofObjects-lab332"
number := false
%%%

다음 명제에 대한 증명 객체를 구성하세요.

```coq (links := 31)
Definition ex_match : ∀ (A : Type) (P Q : A → Prop),
  (∀ x, P x → Q x) →
  (∃ x, P x) → (∃ x, Q x)
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
☐
```

## `True`와 `False`
%%%
tag := "ProofObjects-lab333"
number := false
%%%

`True` 명제의 귀납적 정의는 간단합니다.

```coq (links := 32)
Inductive True : Prop :=
  | I : True.
```

생성자가 하나뿐입니다(그러므로 `True`의 증명은 모두 같고, 따라서 `True`의 증명을 받는다고 해서 얻는 정보는 없습니다).

### 연습문제: 별 1개, 표준 (p\_implies\_true)
%%%
tag := "ProofObjects-lab334"
number := false
%%%

다음 명제에 대한 증명 객체를 구성하세요.

```coq (links := 33)
Definition p_implies_true : ∀ P, P → True
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
☐
```

`False`도 똑같이 간단합니다. 사실 너무 간단해서 언뜻 보면 구문이 잘못된 것처럼 보일 정도입니다!

```coq (links := 34)
Inductive False : Prop := .
```

즉 `False`는 생성자가 _하나도 없는_ 귀납 타입, 다시 말해 그에 대한 증거를 만들 방법이 전혀 없는 타입입니다. 예를 들어 다음 정의를 성공하도록 완성할 방법은 없습니다.

```coq (links := 35)
Fail
  Definition contra : False :=
  42.
```

하지만 패턴 매칭으로 `False`를 분해하는 것은 가능합니다. 생성자가 없으므로 이와 매칭되는 패턴도 있을 수 없습니다. 그래서 이 패턴 매칭 역시 너무 간단해서 언뜻 보면 구문이 잘못된 것처럼 보일 정도입니다.

```coq (links := 36)
Definition false_implies_zero_eq_one : False → 0 = 1 :=
  fun contra ⇒ match contra with end.
```

평가할 갈래가 하나도 없으므로 이 `match` 식은 `0` `=` `1`을 포함해 우리가 원하는 어떤 타입이든 가진다고 볼 수 있습니다. 다행히도 이 `match`가 평가되게 만드는 것은 절대 불가능합니다. 함수에 넘겨줄 `False` 타입의 값을 결코 만들 수 없기 때문입니다.

### 연습문제: 별 1개, 표준 (ex\_falso\_quodlibet')
%%%
tag := "ProofObjects-lab335"
number := false
%%%

다음 명제에 대한 증명 객체를 구성하세요.

```coq (links := 37)
Definition ex_falso_quodlibet' : ∀ P, False → P
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
☐
```

```coq (links := 38)
End Props.
```

# 동등성
%%%
tag := "ProofObjects-lab336"
file := "Equality"
number := false
%%%

Rocq의 동등성 관계조차도 내장된 것이 아닙니다. 우리가 직접 정의할 수 있습니다.

```coq (links := 39)
Module EqualityPlayground.

Inductive eq {X:Type} : X → X → Prop :=
  | eq_refl : ∀ x, eq x x.

Notation "x == y" := (eq x y)
                       (at level 70, no associativity)
                     : type_scope.
```

(표준 라이브러리의 정의를 조금 변형했을 뿐인) 이 정의는 다음과 같이 이해하면 됩니다. 집합 `X`가 주어지면, 이 정의는 `X`의 값 쌍(`x`와 `y`)으로 인덱스가 매겨진 명제 "`x`는 `y`와 같다"의 _족_을 정의합니다. 이 족에 속하는 명제에 대한 증거를 구성하는 방법은 단 하나뿐입니다. 바로 생성자 `eq_refl`을 타입 `X`와 값 하나 `x` `:` `X`에 적용하는 것으로, 그러면 `x`가 `x`와 같다는 증거가 나옵니다.

따라서 `x`와 `y`가 같지 않은 `eq` `x` `y` 꼴의 다른 타입에는 원소가 없습니다.

`eq_refl`을 사용하면 예를 들어 `2` `=` `2`에 대한 증거를 구성할 수 있습니다. 그렇다면 `1` `+` `1` `=` `2`에 대한 증거를 구성하는 데에도 쓸 수 있을까요? 네, 쓸 수 있습니다. 사실 그 둘은 완전히 같은 증거입니다!

그 이유는 Rocq가 간단한 계산 규칙들에 따라 _변환 가능한(convertible)_ 두 항을 "같은" 것으로 취급하기 때문입니다.

`Compute`가 사용하는 규칙과 비슷한 이 규칙들에는 함수 적용의 평가, 정의의 인라인화, `match`의 단순화 등이 있습니다.

```coq (links := 40)
Lemma four: 2 + 2 == 1 + 3.
Proof.
  apply eq_refl.
Qed.
```

지금까지 등식을 증명하는 데 사용해 온 `reflexivity` 택틱은 본질적으로 `apply` `eq_refl`을 줄여 쓴 것에 지나지 않습니다.

택틱 기반의 동등성 증명에서는 이 변환 규칙들이 보통 `simpl`을 사용하는 부분(명시적으로 쓰든, `reflexivity` 같은 다른 택틱 안에서 암묵적으로 쓰이든)에 감춰져 있습니다.

하지만 다음과 같은 명시적인 증명 객체에서는 이 규칙들이 작동하는 모습을 직접 볼 수 있습니다.

```coq (links := 41)
Definition four' : 2 + 2 == 1 + 3 :=
  eq_refl 4.

Definition singleton : ∀ (X:Type) (x:X), []++[x] == x::[]  :=
  fun (X:Type) (x:X) ⇒ eq_refl [x].
```

동등성 증명에 대해 패턴 매칭을 할 수도 있습니다.

```coq (links := 42)
Definition eq_add : ∀ (n₁ n₂ : nat), n₁ == n₂ → (S n₁) == (S n₂) :=
  fun n₁ n₂ Heq ⇒
    match Heq with
    | eq_refl n ⇒ eq_refl (S n)
    end.
```

`n₁` `==` `n₂`에 대해 패턴 매칭을 하면, 만들어야 할 타입에서 `n₁`과 `n₂`를 대신하는 항 `n`을 얻습니다. 그러므로 이제 `(S` `n₁)` `==` `(S` `n₂)` 대신 `(S` `n)` `==` `(S` `n)` 타입의 무언가를 만들어야 하고, 이것은 `eq_refl` `(S` `n)`으로 얻을 수 있습니다.

`rewrite`나 `reflexivity` 같은 늘 쓰던 택틱들을 사용하려 하면 택틱 기반 증명은 몇 가지 어려움에 부딪힙니다. 이 택틱들은 `=`처럼 Rocq가 알고 있는 \*세토이드(setoid)\* 관계에는 통하지만, 우리가 만든 `==`에는 통하지 않습니다. Rocq에게 `==`가 세토이드임을 증명해 줄 수도 있지만, 대신 `destruct`와 `apply`를 쓰는 편이 더 간단합니다.

```coq (links := 43)
Theorem eq_add' : ∀ (n₁ n₂ : nat), n₁ == n₂ → (S n₁) == (S n₂).
Proof.
  intros n₁ n₂ Heq.
  Fail rewrite Heq. (* _우리의_ == 관계에는 통하지 않음 *)
  destruct Heq as [n]. (* 목표에서 n1과 n2가 n으로 바뀜! *)
  Fail reflexivity. (* _우리의_ == 관계에는 통하지 않음 *)
  apply eq_refl.
Qed.
```

## 연습문제: 별 2개, 표준 (eq\_cons)
%%%
tag := "ProofObjects-lab337"
number := false
%%%

다음 정리에 대한 증명 객체를 구성하세요. 동등성 가설에 대해 패턴 매칭을 사용하세요.

```coq (links := 44)
Definition eq_cons : ∀ (X : Type) (h₁ h₂ : X) (t₁ t₂ : list X),
    h₁ == h₂ → t₁ == t₂ → h₁ :: t₁ == h₂ :: t₂
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
☐
```

## 연습문제: 별 2개, 표준 (equality\_\_leibniz\_equality)
%%%
tag := "ProofObjects-lab338"
number := false
%%%

동등성의 귀납적 정의는 _라이프니츠 동등성_을 함의합니다. "`x`와 `y`가 같다"라고 말할 때 우리가 뜻하는 바는, `x`에 대해 참인 `P`에 대한 모든 성질이 `y`에 대해서도 참이라는 것입니다. 이를 증명하세요.

```coq (links := 45)
Lemma equality__leibniz_equality : ∀ (X : Type) (x y: X),
  x == y → ∀ (P : X → Prop), P x → P y.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (equality\_\_leibniz\_equality\_term)
%%%
tag := "ProofObjects-lab339"
number := false
%%%

앞 연습문제의 증명 객체를 구성하세요. 필요한 것은 익명 함수와 패턴 매칭뿐입니다. 앞 연습문제에서 택틱으로 구성한 커다란 증명 항은 쓸데없이 복잡합니다. 힌트: 가능한 한 빨리 패턴 매칭을 하세요.

```coq (links := 46)
Definition equality__leibniz_equality_term : ∀ (X : Type) (x y: X),
    x == y → ∀ P : (X → Prop), P x → P y
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
☐
```

## 연습문제: 별 3개, 표준, 선택 (leibniz\_equality\_\_equality)
%%%
tag := "ProofObjects-lab340"
number := false
%%%

사실 동등성의 귀납적 정의가 라이프니츠 동등성과 _동치_임을 보이세요. 힌트: 증명은 꽤 짧습니다. 전건을 인스턴스화할 영리한 성질 `P`를 고안하기만 하면 거의 다 된 것입니다.

```coq (links := 47)
Lemma leibniz_equality__equality : ∀ (X : Type) (x y: X),
  (∀ P:X→Prop, P x → P y) → x == y.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 48)
End EqualityPlayground.
```

## 다시 보는 inversion
%%%
tag := "ProofObjects-lab341"
number := false
%%%

지금까지 `inversion`을 동등성 가설과 귀납적으로 정의된 명제에 관한 가설 양쪽에 사용하는 것을 보았습니다. 이제 이 둘이 실은 같은 것임을 알았으니, `inversion`이 어떻게 동작하는지 좀 더 자세히 들여다볼 수 있습니다.

일반적으로 `inversion` 택틱은...

* 타입 `P`가 귀납적으로 정의된 가설 `H`를 받고,

* `P`의 정의에 있는 각 생성자 `C`에 대해

  * `H`가 `C`로 만들어졌다고 가정하는 새 하위 목표를 생성하고,

  * `C`의 인자(전제)들을 추가 가설로서 하위 목표의 문맥에 더하고,

  * `C`의 결론(결과 타입)을 현재 목표와 맞춰 보고, `C`를 적용할 수 있으려면 성립해야 하는 등식들의 집합을 계산하고,

  * 이 등식들을 문맥에 더하고 (편의를 위해 목표에서 이 등식들로 재작성도 하며),

  * 등식들을 만족시킬 수 없다면(예를 들어 `S` `n` `=` `O` 같은 것이 들어 있다면) 그 하위 목표를 즉시 해결합니다.

_예_: `or`로 만들어진 가설을 역전하면, 생성자가 두 개이므로 하위 목표가 두 개 생성됩니다. 생성자의 결론(결과 타입)인 `P` `∨` `Q`는 `P`나 `Q`의 형태에 아무런 제약을 두지 않으므로, 하위 목표의 문맥에 추가되는 등식은 없습니다.

_예_: `and`로 만들어진 가설을 역전하면, 생성자가 하나뿐이므로 하위 목표도 하나만 생성됩니다. 이번에도 생성자의 결론(결과 타입)인 `P` `∧` `Q`는 `P`나 `Q`의 형태에 아무런 제약을 두지 않으므로, 하위 목표의 문맥에 추가되는 등식은 없습니다. 하지만 이 생성자는 인자를 두 개 가지며, 이 인자들은 하위 목표의 문맥에서 볼 수 있습니다.

_예_: `eq`로 만들어진 가설을 역전하면, 이번에도 생성자가 하나뿐이므로 하위 목표도 하나만 생성됩니다. 하지만 이번에는 `eq_refl` 생성자의 형태가 추가 정보를 줍니다. `eq`의 두 인자가 반드시 같아야 한다는 것입니다! `inversion` 택틱은 이 사실을 문맥에 더해 줍니다.

# Rocq의 신뢰 컴퓨팅 기반
%%%
tag := "ProofObjects-lab342"
file := "Rocq-s-Trusted-Computing-Base"
number := false
%%%

자동화된 증명 보조기라면 어느 것에나 따라오는 질문이 하나 있습니다. "왜 이것을 믿어야 하는가?" 즉, 구현에 버그가 있어서 그 모든 추론을 의심스럽게 만든다면 어떻게 할 것인가?

이런 우려를 완전히 잠재우는 것은 불가능하지만, Rocq가 커리-하워드 대응에 기반하고 있다는 사실은 Rocq에 튼튼한 토대를 마련해 줍니다. 명제는 그저 타입이고 증명은 그저 항이므로, 어떤 명제의 증명이라고 주장되는 것이 타당한지 검사하는 일은 결국 그 항을 _타입 검사_하는 일이 됩니다. 타입 검사기는 비교적 작고 단순한 프로그램이므로, Rocq의 "신뢰 컴퓨팅 기반(trusted computing base)", 즉 올바르게 동작한다고 믿어야만 하는 코드 부분 역시 작습니다.

타입 검사기는 무엇을 해야 할까요? 주된 일은 각 함수 적용에서 기대하는 인자 타입과 실제 인자 타입이 일치하는지, `match` 식의 갈래들이 매칭 대상인 귀납 타입에 속한 생성자 패턴인지, `match`의 모든 갈래가 같은 타입을 반환하는지 등을 확인하는 것입니다.

몇 가지 까다로운 점이 더 있습니다.

첫째, Rocq의 타입은 그 자체로 식일 수 있으므로, 검사기는 타입들을 비교하기 전에 (계산 규칙을 사용해) 정규화해야 합니다.

둘째, 검사기는 `match` 식이 _완전한지(exhaustive)_ 확인해야 합니다. 즉, 가능한 모든 생성자에 대해 갈래가 있어야 합니다. 왜 그래야 하는지 보려면, 증명 객체라고 주장되는 다음 정의를 생각해 봅시다.

```coq (links := 49)
Fail Definition or_bogus : ∀ P Q, P ∨ Q → P :=
  fun (P Q : Prop) (A : P ∨ Q) ⇒
    match A with
    | or_introl H ⇒ H
    end.
```

여기서 타입은 모두 올바르게 맞아떨어지지만, 이 `match`는 `or`의 가능한 생성자 중 하나만 고려합니다. Rocq의 완전성 검사는 이 정의를 거부합니다.

셋째, 검사기는 각 재귀 함수가 종료하는지 확인해야 합니다. 이는 각 재귀 호출이 원래 인자의 부분식에 대해 이루어지는지 구문적으로 검사하는 방식으로 이루어집니다. 이것이 왜 꼭 필요한지 보려면, 증명이라고 주장되는 다음 코드를 생각해 봅시다.

```coq (links := 50)
Fail Fixpoint infinite_loop {X : Type} (n : nat) {struct n} : X :=
  infinite_loop n.

Fail Definition falso : False := infinite_loop 0.
```

재귀 함수 `infinite_loop`는 여러분이 원하는 어떤 타입 `X`의 값이든 돌려준다고 자처합니다. (함수에 붙은 `struct` 표기는 이 함수가 `X`가 아니라 인자 `n`에 대해 재귀한다고 Rocq에 알려 줍니다.) 만약 Rocq가 `infinite_loop`를 허용한다면 `falso`를 정의할 수 있게 되고, 따라서 `False`에 대한 증거가 생기게 됩니다. 그래서 Rocq는 `infinite_loop`를 거부합니다.

Rocq의 건전성은 택틱 장치가 아니라 오직 이 타입 검사 엔진의 정확성에만 달려 있다는 점에 유의하세요. 택틱 구현에 버그가 있다면(실제로 가끔 일어납니다) 그 택틱은 타당하지 않은 증명 항을 구성할 수도 있습니다. 하지만 여러분이 `Qed`를 입력하면 Rocq는 그 항이 타당한지 처음부터 다시 검사합니다. 증명이 타입 검사기를 통과한 정리만 이후의 증명 개발에 사용할 수 있습니다.

# 추가 연습문제
%%%
tag := "ProofObjects-lab343"
file := "More-Exercises"
number := false
%%%

다음 정리 대부분은 {ref "Logic"}[Logic] 장에서 이미 택틱으로 증명했습니다. 이번에는 이 정리들의 증명 객체를 직접 구성하세요.

## 연습문제: 별 2개, 표준 (and\_assoc)
%%%
tag := "ProofObjects-lab344"
number := false
%%%

```coq (links := 51)
Definition and_assoc : ∀ P Q R : Prop,
    P ∧ (Q ∧ R) → (P ∧ Q) ∧ R
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
☐
```

## 연습문제: 별 3개, 표준 (or\_distributes\_over\_and)
%%%
tag := "ProofObjects-lab345"
number := false
%%%

```coq (links := 52)
Definition or_distributes_over_and : ∀ P Q R : Prop,
    P ∨ (Q ∧ R) ↔ (P ∨ Q) ∧ (P ∨ R)
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
☐
```

## 연습문제: 별 3개, 표준 (negations)
%%%
tag := "ProofObjects-lab346"
number := false
%%%

```coq (links := 53)
Definition double_neg : ∀ P : Prop,
    P → ~~P
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Definition contradiction_implies_anything : ∀ P Q : Prop,
    (P ∧ ¬P) → Q
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Definition de_morgan_not_or : ∀ P Q : Prop,
    ¬ (P ∨ Q) → ¬P ∧ ¬Q
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
☐
```

## 연습문제: 별 2개, 표준 (currying)
%%%
tag := "ProofObjects-lab347"
number := false
%%%

```coq (links := 54)
Definition curry : ∀ P Q R : Prop,
    ((P ∧ Q) → R) → (P → (Q → R))
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Definition uncurry : ∀ P Q R : Prop,
    (P → (Q → R)) → ((P ∧ Q) → R)
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
☐
```

# 증명 무관성 (고급)
%%%
tag := "ProofObjects-lab348"
file := "Proof-Irrelevance-Advanced"
number := false
%%%

{ref "Logic"}[Logic] 장에서 함수 외연성을 Rocq에 추가할 수 있음을 보았습니다. 명제에 대해서도 비슷한 개념을 정의할 수 있습니다(원한다면 공리로 추가할 수도 있습니다).

```coq (links := 55)
Definition propositional_extensionality : Prop :=
  ∀ (P Q : Prop), (P ↔ Q) → P = Q.
```

명제 외연성은 두 명제가 동치이면, 즉 서로가 서로를 함의하면 그 두 명제가 실제로 같다고 주장합니다. 두 명제의 _증명 객체_는 구문적으로 서로 다른 항일 수도 있습니다. 하지만 함수 외연성이 함수 사이의 구문적 차이를 무시하듯, 명제 외연성은 그런 차이를 무시합니다.

## 연습문제: 별 1개, 고급 (pe\_implies\_or\_eq)
%%%
tag := "ProofObjects-lab349"
number := false
%%%

명제 외연성으로부터 따라 나오는 다음 결과를 증명하세요.

```coq (links := 56)
Theorem pe_implies_or_eq :
  propositional_extensionality →
  ∀ (P Q : Prop), (P ∨ Q) = (Q ∨ P).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 고급 (pe\_implies\_true\_eq)
%%%
tag := "ProofObjects-lab350"
number := false
%%%

명제 외연성의 결과로서, 명제 `P`가 증명 가능하다면 `P`는 `True`와 같음을 증명하세요.

```coq (links := 57)
Lemma pe_implies_true_eq :
  propositional_extensionality →
  ∀ (P : Prop), P → True = P.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 고급 (pe\_implies\_pi)
%%%
tag := "ProofObjects-lab351"
number := false
%%%

(감사의 글: 이 정리와 그 증명 기법은 Gert Smolka의 원고 Modeling and Proving in Computational Type Theory Using the Coq Proof Assistant, 2021에서 영감을 받았습니다.

명제 외연성의 또 다른, 어쩌면 놀라운 결과는 명제 외연성이 _증명 무관성_을 함의한다는 것입니다. 증명 무관성이란 한 명제에 대한 증명 객체는 모두 같다는 주장입니다.

```coq (links := 58)
Definition proof_irrelevance : Prop :=
  ∀ (P : Prop) (pf₁ pf₂ : P), pf₁ = pf₂.
```

이 사실을 증명하세요. `pe_implies_true_eq`를 사용해 `proof_irrelevance`의 명제 `P`가 `True`와 같음을 보이세요. 그 등식을 활용해 두 증명 객체 `pf₁`과 `pf₂`가 모두 `I`일 수밖에 없음을 보이세요.

```coq (links := 59)
Theorem pe_implies_pi :
  propositional_extensionality → proof_irrelevance.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

```coq
(* 2026-08-24 09:55 *)
```
