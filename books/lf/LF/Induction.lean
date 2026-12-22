import VersoManual
import SFVerso
import LF.Induction.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Induction: 귀납법에 의한 증명" =>
%%%
tag := "Induction"
file := "Induction"
number := false
%%%

# 분할 컴파일
%%%
tag := "Induction-lab63"
file := "Separate-Compilation"
number := false
%%%

이 장을 시작하기 전에 먼저 이전 장의 정의를 모두 가져와야 합니다.

```coq (links := 1)
From LF Require Export Basics.
```

이 `Require` 명령이 동작하려면 Rocq가 이전 장(`Basics.v`)을 컴파일한 결과물을 찾을 수 있어야 합니다. `Basics.vo`라고 부르는 이 컴파일 결과물은 `.java` 소스 파일을 컴파일해서 얻는 `.class` 파일이나 `.c` 파일을 컴파일해서 얻는 `.o` 파일에 해당합니다.

`Basics.v`를 컴파일해서 `Basics.vo`를 얻으려면, 먼저 `Basics.v`, `Induction.v`, `_CoqProject` 파일이 현재 디렉터리에 있는지 확인합니다.

`_CoqProject` 파일에는 다음 한 줄만 들어 있어야 합니다.

```coq
-Q . LF
```

이 줄은 현재 디렉터리(`Basics.v`, `Induction.v` 등이 들어 있는 "`.`")를 접두어(또는 "논리 디렉터리") "`LF`"에 대응시킵니다. Proof General, CoqIDE, VSCoq는 `_CoqProject`를 자동으로 읽어서, 라이브러리 `LF.Basics`에 해당하는 `Basics.vo` 파일을 어디에서 찾아야 하는지 알아냅니다.

파일이 제자리에 있으면, IDE에서 여러 방법으로 `Basics.vo`를 빌드할 수도 있고 명령줄에서 빌드할 수도 있습니다. 먼저 IDE에서 빌드하는 방법은 이렇습니다.

* Proof General에서: emacs 변수 `coq-compile-before-require`를 `t`로 설정하면, 위의 `Require` 줄을 PG에 보낼 때 컴파일이 자동으로 이루어지게 할 수 있습니다. 이 설정은 메뉴의 "Coq" > "Auto Compilation" > "Compile Before Require"에서도 찾을 수 있습니다.

* CoqIDE에서: 어느 플랫폼에서나 쓸 수 있는 방법은 `Basics.v`를 연 다음 "Compile" 메뉴에서 "Compile Buffer"를 누르는 것입니다.

* VSCode 사용자는 아래쪽의 터미널 창을 연 다음 아래의 명령줄 안내를 따르면 됩니다. (프로젝트 설정용 .tgz 파일을 내려받았다면 \`make\`만 실행해도 모든 코드가 빌드됩니다.)

명령줄에서 `Basics.v`를 컴파일하는 방법은 이렇습니다.

* 먼저 Rocq와 함께 설치되는 `rocq` `makefile` 유틸리티로 `Makefile`을 만듭니다. (권 전체를 하나의 압축 파일로 받았다면 `Makefile`이 이미 있을 테니 이 단계는 건너뛰어도 됩니다.)

  ```coq
  rocq makefile -f _CoqProject *.v -o Makefile
  ```

  이 디렉터리에 Rocq 파일을 추가하거나 지울 때마다 이 명령을 다시 실행해야 합니다.

* 이제 해당 `.vo` 파일을 대상으로 지정해 `make`를 실행하면 `Basics.v`를 컴파일할 수 있습니다.

  ```coq
  make Basics.vo
  ```

  인자를 주지 않으면 디렉터리의 모든 파일을 컴파일합니다.

  ```coq
  make
  ```

* `make`는 내부적으로 Rocq 컴파일러인 `rocq` `compile`을 사용합니다. `rocq` `compile`을 직접 실행할 수도 있습니다.

  ```coq
  rocq compile -Q . LF Basics.v
  ```

* `make`는 소스 파일 사이의 의존 관계도 계산해서 올바른 순서로 컴파일해 주므로, 대개는 `rocq` `compile`을 직접 실행하기보다 `make`를 쓰는 편이 좋습니다. 하지만 최후의 수단으로(그렇다고 아주 나쁜 방법도 아닙니다), 진도를 나가면서 파일을 하나씩 손으로 컴파일해도 됩니다. 예를 들어 이 장을 시작하기 전에 다음 명령을 실행해야 합니다.

  ```coq
  rocq compile -Q . LF Basics.v
  ```

  그리고 이 장을 마친 뒤에는 다음 장을 시작할 준비로

  ```coq
  rocq compile -Q . LF Induction.v
  ```

  를 실행합니다. 혹시 .vo 파일을 지웠다면 두 명령을 (이 순서대로) 다시 실행해야 합니다.

문제 해결:

* 위의 방법 가운데 상당수는 `rocq` 실행 파일이 `PATH`에 들어 있어야 합니다.

* 식별자를 찾을 수 없다는 오류가 나온다면 Rocq의 "로드 경로(load path)"가 제대로 설정되지 않았기 때문일 수 있습니다. 이런 문제를 해결할 때는 `Print` `LoadPath.` 명령이 도움이 될 수 있습니다.

* 뒤쪽 장을 컴파일하려는데

  ```coq
  Compiled library Induction makes inconsistent assumptions over
  library Basics
  ```

  같은 메시지가 나온다면, 흔한 원인은 `Basics` 라이브러리를 고쳐서 다시 컴파일하고는 그것에 의존하는 `Induction`은 다시 컴파일하지 않은 것입니다. `Induction`을 다시 컴파일하거나, 영향을 받는 파일이 너무 많다면 전부 다시 컴파일하세요(예를 들어 `make`를 실행하고, 그래도 안 되면 `make` `clean;` `make`를 실행합니다).

* 이 파일 뒷부분에서 식별자를 찾을 수 없다는 오류가 나온다면 Rocq의 "로드 경로"가 제대로 설정되지 않았기 때문일 수 있습니다. 이런 문제를 해결할 때는 `Print` `LoadPath.` 명령이 도움이 될 수 있습니다.

  특히

  ```coq
  Compiled library Foo makes inconsistent assumptions over
  library Bar
  ```

  같은 메시지가 나온다면, 컴퓨터에 Rocq가 여러 벌 설치되어 있지 않은지 확인해 보세요. 터미널 창에서 실행하는 명령(`rocq` `compile` 등)이 Proof General이나 CoqIDE가 실행하는 명령과 다른 버전의 Rocq를 쓰고 있을 수도 있습니다.

* CoqIDE 사용자를 위한 팁이 하나 더 있습니다. `Error:` `Unable` `to` `locate` `library` `Basics` 같은 메시지가 나온다면, _CoqIDE 안에서_ 컴파일한 것과 _명령줄에서 `rocq`로_ 컴파일한 것이 서로 맞지 않는 것이 원인일 가능성이 큽니다. 이런 일은 대개 시스템에 서로 호환되지 않는 두 버전의 Rocq(하나는 CoqIDE에 딸린 것, 다른 하나는 터미널의 `rocq`에 딸린 것)가 설치되어 있을 때 일어납니다. 이럴 때는 CoqIDE로만 컴파일하고(즉 메뉴에서 "make"를 선택하고) `rocq`는 아예 직접 쓰지 않는 것으로 문제를 피할 수 있습니다.

# 귀납법에 의한 증명
%%%
tag := "Induction-lab64"
file := "Proof-by-Induction"
number := false
%%%

`0`이 `+`의 _왼쪽_ 항등원이라는 것은 `reflexivity`만으로 증명할 수 있습니다. 하지만 `0`이 _오른쪽_ 항등원이기도 하다는 증명은...

```coq (links := 2)
Theorem add_0_r_firsttry : ∀ n:nat,
  n + 0 = n.
```

... 같은 식으로 간단히 해낼 수 없습니다. `n` `+` `0`의 `n`은 임의의 알 수 없는 수이므로 `+`의 정의에 있는 `match`를 단순화할 수 없고, 따라서 `reflexivity`만 적용해서는 증명되지 않습니다.

```coq
Proof.
  intros n.
  simpl. (* 아무 일도 하지 않습니다! *)
Abort.
```

`destruct` `n`으로 경우를 나누어 추론해도 별로 나아가지 못합니다. 경우 분석에서 `n` `=` `0`이라고 가정하는 갈래는 문제없이 통과하지만, 어떤 `n'`에 대해 `n` `=` `S` `n'`인 갈래에서는 똑같은 방식으로 막혀 버립니다.

```coq (links := 3)
Theorem add_0_r_secondtry : ∀ n:nat,
  n + 0 = n.
Proof.
  intros n. destruct n as [| n'] eqn:E.
  - (* n = 0 *)
    reflexivity. (* 여기까지는 좋습니다... *)
  - (* n = S n' *)
    simpl. (* ...하지만 여기서 또 막힙니다 *)
Abort.
```

`destruct` `n'`을 쓰면 조금 더 나아갈 수는 있지만, `n`은 얼마든지 클 수 있으므로 이런 식으로 계속해서는 결코 끝에 닿을 수 없습니다.

수, 리스트, 그 밖의 귀납적으로 정의된 집합에 대한 흥미로운 사실을 증명하려면 더 강력한 추론 원리가 필요할 때가 많습니다. 바로 _귀납법_입니다.

(아마 이산 수학 수업에서 배웠을) _자연수에 대한 귀납 원리_를 떠올려 봅시다. `P(n)`이 자연수 `n`에 관한 어떤 명제이고 모든 수 `n`에 대해 `P`가 성립함을 보이고 싶다면, 다음과 같이 추론할 수 있습니다.

* `P(O)`가 성립함을 보입니다.

* 임의의 `n'`에 대해 `P(n')`이 성립하면 `P(S` `n')`도 성립함을 보입니다.

* 따라서 모든 `n`에 대해 `P(n)`이 성립한다고 결론짓습니다.

Rocq에서도 단계는 같지만, 보통은 거꾸로 된 순서로 마주치게 됩니다. 모든 `n`에 대해 `P(n)`을 증명한다는 목표에서 출발해 `induction` 택틱을 적용하면, 목표가 두 개의 하위 목표로 나뉩니다. 하나는 `P(O)`를 보여야 하는 하위 목표이고, 다른 하나는 `P(n')` `→` `P(S` `n')`을 보여야 하는 하위 목표입니다. 지금 다루는 정리에서는 이렇게 동작합니다.

```coq (links := 4)
Theorem add_0_r : ∀ n:nat, n + 0 = n.
Proof.
  intros n. induction n as [| n' IHn'].
  - (* n = 0 *)    reflexivity.
  - (* n = S n' *) simpl. rewrite → IHn'. reflexivity. Qed.
```

`destruct`와 마찬가지로 `induction` 택틱도 하위 목표에 도입할 변수의 이름을 지정하는 `as...` 절을 받습니다. 하위 목표가 두 개이므로 `as...` 절은 세로 막대 `|`로 구분된 두 부분으로 이루어집니다. (엄밀히 말하면 `as...` 절을 생략해도 Rocq가 알아서 이름을 골라 줍니다. 하지만 Rocq가 자동으로 고른 이름은 헷갈리기 쉬우므로 실제로는 좋지 않은 습관입니다.)

첫 번째 하위 목표에서는 `n`이 `0`으로 바뀝니다. 새로 도입되는 변수는 없고(그래서 `as...`의 첫 부분은 비어 있습니다), 목표는 `0` `=` `0` `+` `0`이 되는데, 이는 단순화로 쉽게 증명됩니다.

두 번째 하위 목표에서는 `n`이 `S` `n'`으로 바뀌고, 가정 `n'` `+` `0` `=` `n'`이 `IHn'`이라는 이름으로 문맥에 추가됩니다(즉 `n'`에 대한 귀납 가설(Induction Hypothesis)이라는 뜻입니다). 이 두 이름은 `as...` 절의 두 번째 부분에서 지정한 것입니다. 이 경우 목표는 `S` `n'` `=` `(S` `n')` `+` `0`이 되고, 이를 단순화하면 `S` `n'` `=` `S` `(n'` `+` `0)`이 되며, 이것은 다시 `IHn'`으로부터 따라 나옵니다.

```coq (links := 5)
Theorem minus_n_n : ∀ n,
  minus n n = 0.
Proof.
  (* 수업 시간에 풀이함 *)
  intros n. induction n as [| n' IHn'].
  - (* n = 0 *)
    simpl. reflexivity.
  - (* n = S n' *)
    simpl. rewrite → IHn'. reflexivity. Qed.
```

(사실 이 증명들에서 `intros` 택틱을 쓴 것은 불필요합니다. 양화된 변수가 들어 있는 목표에 `induction` 택틱을 적용하면, 필요에 따라 그 변수들을 자동으로 문맥으로 옮겨 줍니다.)

## 연습문제: 별 2개, 표준, 특히 유용 (basic\_induction)
%%%
tag := "Induction-lab65"
number := false
%%%

다음을 귀납법으로 증명하세요. 앞에서 증명한 결과가 필요할 수도 있습니다.

```coq (links := 6)
Theorem mul_0_r : ∀ n:nat,
  n × 0 = 0.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem plus_n_Sm : ∀ n m : nat,
  S (n + m) = n + (S m).
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem add_comm : ∀ n m : nat,
  n + m = m + n.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem add_assoc : ∀ n m p : nat,
  n + (m + p) = (n + m) + p.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (double\_plus)
%%%
tag := "Induction-lab66"
number := false
%%%

인자를 두 배로 만드는 다음 함수를 생각해 봅시다.

```coq (links := 7)
Fixpoint double (n:nat) :=
  match n with
  | O ⇒ O
  | S n' ⇒ S (S (double n'))
  end.
```

귀납법을 써서 `double`에 관한 다음의 간단한 사실을 증명하세요.

```coq (links := 8)
Lemma double_plus : ∀ n, double n = n + n .
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (eqb\_refl)
%%%
tag := "Induction-lab67"
number := false
%%%

다음 정리는 `nat`에 대한 계산적 동등성 `=?`를 `bool`에 대한 정의상의 동등성 `=`와 연결합니다.

```coq (links := 9)
Theorem eqb_refl : ∀ n : nat,
  (n =? n) = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준, 선택 (even\_S)
%%%
tag := "Induction-lab68"
number := false
%%%

우리가 정의한 `even` `n`의 불편한 점 하나는 `n` `-` `2`에 대해 재귀 호출을 한다는 것입니다. 이 때문에 `even` `n`에 관한 증명을 `n`에 대한 귀납법으로 하면 `n` `-` `2`에 대한 귀납 가설이 필요해질 수 있어서 증명이 더 어려워집니다. 다음 보조정리는 귀납법과 더 잘 맞는, `even` `(S` `n)`의 또 다른 특징을 보여 줍니다.

```coq (links := 10)
Theorem even_S : ∀ n : nat,
  even (S n) = negb (even n).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 증명 속의 증명
%%%
tag := "Induction-lab69"
file := "Proofs-Within-Proofs"
number := false
%%%

비형식적인 수학에서와 마찬가지로 Rocq에서도 큰 증명은 흔히 여러 정리로 나누고, 뒤의 증명에서 앞의 정리를 참조합니다. 하지만 때로는 증명에 필요한 자잘한 사실이 너무 사소하고 일반적인 쓸모도 적어서 굳이 최상위 수준의 이름을 따로 붙여 줄 가치가 없을 때가 있습니다. 이런 경우에는 필요한 사실을 "그 자리에서" 그냥 쓰고 나서 별도의 단계로 증명할 수 있으면 편리합니다. `replace` 택틱이 바로 이런 일을 해 줍니다.

```coq (links := 11)
Theorem mult_0_plus' : ∀ n m : nat,
  (n + 0 + 0) × m = n × m.
Proof.
  intros n m.
  replace (n + 0 + 0) with n.
  - reflexivity.
  - rewrite add_comm. simpl. rewrite add_comm. reflexivity.
Qed.
```

`replace` `e₁` `with` `e₂` 택틱은 하위 목표 두 개를 만듭니다.

첫 번째 하위 목표는 `replace`를 호출한 시점의 목표와 같되 `e₁`이 `e₂`로 바뀐 것입니다. 두 번째 하위 목표는 등식 `e₁` `=` `e₂` 자체입니다.

또 다른 예로, `(n` `+` `m)` `+` `(p` `+` `q)` `=` `(m` `+` `n)` `+` `(p` `+` `q)`를 증명하고 싶다고 해 봅시다. `=` 양쪽의 차이는 안쪽 첫 번째 `+`의 인자 `m`과 `n`이 서로 바뀌어 있다는 것뿐이므로, 덧셈의 교환 법칙(`add_comm`)을 써서 한쪽을 다른 쪽으로 재작성할 수 있을 것 같습니다. 그런데 `rewrite` 택틱은 재작성을 _어디에_ 적용할지에 대해 그다지 똑똑하지 않습니다. 여기에는 `+`가 세 번 쓰였는데, `rewrite` `→` `add_comm`을 실행하면 _바깥쪽_ `+`에만 영향을 준다는 것을 알 수 있습니다...

```coq (links := 12)
Theorem plus_rearrange_firsttry : ∀ n m p q : nat,
  (n + m) + (p + q) = (m + n) + (p + q).
Proof.
  intros n m p q.
  (* (n + m)을 (m + n)으로 바꾸기만 하면 됩니다... add_comm이면
    될 것 같네요! *)
  rewrite add_comm.
  (* 안 되네요... Rocq가 엉뚱한 덧셈을 재작성합니다! :-( *)
Abort.
```

`add_comm`을 필요한 자리에 쓰려면, `replace`로 `n` `+` `m`을 `m` `+` `n`으로 재작성한 다음 `add_comm`으로 `n` `+` `m` `=` `m` `+` `n`을 증명하면 됩니다.

```coq (links := 13)
Theorem plus_rearrange : ∀ n m p q : nat,
  (n + m) + (p + q) = (m + n) + (p + q).
Proof.
  intros n m p q.
  replace (n + m) with (m + n).
  - reflexivity.
  - rewrite add_comm. reflexivity.
Qed.
```

# 형식적 증명과 비형식적 증명
%%%
tag := "Induction-lab70"
file := "Formal-vs-Informal-Proof"
number := false
%%%

> "비형식적 증명은 알고리즘이고, 형식적 증명은 코드다."

수학적 주장을 증명하는 데 성공했다는 것은 무엇을 뜻할까요?

이 질문은 수천 년 동안 철학자들을 괴롭혀 왔지만, 대략적이고 실용적인 답은 다음과 같을 것입니다. 수학적 명제 `P`의 증명이란 읽는 사람이나 듣는 사람에게 `P`가 참이라는 확신을 심어 주는 글(또는 말), 즉 `P`가 참이라는 것에 대한 반박할 수 없는 논증입니다. 다시 말해 증명은 의사소통 행위입니다.

의사소통 행위에는 여러 종류의 독자가 있을 수 있습니다. 한편으로 "독자"는 Rocq 같은 프로그램일 수 있습니다. 이 경우 심어지는 "믿음"은 `P`를 정해진 형식적 논리 규칙들로부터 기계적으로 유도할 수 있다는 것이고, 증명은 프로그램이 이 사실을 검사하도록 이끄는 레시피입니다. 이런 레시피가 _형식적_ 증명입니다.

한편 독자가 사람일 수도 있습니다. 이 경우 증명은 아마 영어나 다른 자연어로 쓰일 것이고, 따라서 필연적으로 _비형식적_일 수밖에 없습니다. 여기서는 성공의 기준이 그렇게 명확하지 않습니다. "타당한" 증명이란 독자가 `P`를 믿게 만드는 증명입니다. 하지만 같은 증명을 여러 독자가 읽을 수 있고, 어떤 독자는 논증을 특정한 방식으로 표현하면 납득하지만 다른 독자는 그렇지 않을 수 있습니다. 어떤 독자는 유난히 깐깐하거나, 경험이 부족하거나, 그냥 머리가 좀 둔할 수도 있습니다. 이런 독자를 납득시키는 유일한 방법은 논증을 아주 세세하게 펼쳐 보이는 것입니다. 반면 그 분야에 더 익숙한 독자는 이런 세부 사항에 압도되어 전체 흐름을 놓쳐 버릴 수도 있습니다. 이런 독자는 핵심 아이디어만 듣고 싶어 하는데, 그들에게는 글로 적힌 세부 사항을 힘들게 헤쳐 나가는 것보다 직접 세부 사항을 채우는 편이 더 쉽기 때문입니다. 결국 보편적인 기준은 없습니다. 상상할 수 있는 모든 독자를 납득시키는 비형식적 증명 작성법이 하나로 정해져 있지 않기 때문입니다.

하지만 실제로 수학자들은 복잡한 수학적 대상에 관해 글을 쓰는 풍부한 관례와 관용 표현을 발전시켜 왔고, 이 덕분에 적어도 특정 공동체 안에서는 의사소통이 상당히 믿을 만하게 이루어집니다. 이렇게 정형화된 의사소통 방식의 관례는 증명이 좋은지 나쁜지 판단하는 꽤 명확한 기준이 되어 줍니다.

이 과정에서는 Rocq를 사용하므로 형식적 증명을 많이 다루게 됩니다. 그렇다고 비형식적 증명을 완전히 잊어도 된다는 뜻은 아닙니다! 형식적 증명은 여러모로 유용하지만, 사람 사이에서 아이디어를 전달하는 데는 그다지 효율적인 방법이 _아닙니다_.

예를 들어 다음은 덧셈의 결합 법칙을 증명한 것입니다.

```coq (links := 14)
Theorem add_assoc' : ∀ n m p : nat,
  n + (m + p) = (n + m) + p.
Proof. intros n m p. induction n as [| n' IHn']. reflexivity.
  simpl. rewrite IHn'. reflexivity. Qed.
```

Rocq는 이것으로 충분히 만족합니다. 하지만 사람이 이것을 이해하기는 어렵습니다. 주석과 글머리 기호를 쓰면 구조를 조금 더 분명하게 보여 줄 수 있습니다...

```coq (links := 15)
Theorem add_assoc'' : ∀ n m p : nat,
  n + (m + p) = (n + m) + p.
Proof.
  intros n m p. induction n as [| n' IHn'].
  - (* n = 0 *)
    reflexivity.
  - (* n = S n' *)
    simpl. rewrite IHn'. reflexivity. Qed.
```

... 그리고 Rocq에 익숙하다면 머릿속으로 택틱을 하나씩 차례로 따라가며 각 시점의 문맥과 목표 스택의 상태를 그려 볼 수 있을지도 모릅니다. 하지만 증명이 조금만 더 복잡해져도 이는 거의 불가능합니다.

(깐깐한) 수학자라면 이 증명을 대략 다음과 같이 쓸 것입니다.

* _정리_: 임의의 `n`, `m`, `p`에 대해

  ```coq
  n + (m + p) = (n + m) + p.
  ```

  _증명_: `n`에 대한 귀납법으로 증명합니다.

  * 먼저 `n` `=` `0`이라고 합시다. 다음을 보여야 합니다.

    ```coq
    0 + (m + p) = (0 + m) + p.
    ```

    이는 `+`의 정의로부터 바로 따라 나옵니다.

  * 다음으로 `n` `=` `S` `n'`이고

    ```coq
    n' + (m + p) = (n' + m) + p.
    ```

    라고 합시다. 이제 다음을 보여야 합니다.

    ```coq
    (S n') + (m + p) = ((S n') + m) + p.
    ```

    `+`의 정의에 따라 이는

    ```coq
    S (n' + (m + p)) = S ((n' + m) + p),
    ```

    로부터 따라 나오는데, 이것은 귀납 가설로부터 곧바로 얻어집니다. _∎_

증명의 전체적인 형태는 기본적으로 비슷한데, 이는 물론 우연이 아닙니다. Rocq는 `induction` 택틱이 수학자가 보통 쓰는 글머리 항목과 같은 하위 목표를 같은 순서로 만들어 내도록 설계되었습니다. 하지만 세부적으로는 중요한 차이가 있습니다. 형식적 증명은 어떤 면에서는 훨씬 더 명시적이지만(예를 들어 `reflexivity`를 쓰는 것), 다른 면에서는 훨씬 덜 명시적입니다(특히 Rocq 증명의 각 시점에서 "증명 상태"는 완전히 암묵적인 반면, 비형식적 증명은 지금 상황이 어떤지를 독자에게 여러 번 상기시켜 줍니다).

## 연습문제: 별 2개, 고급, 선택 (add\_comm\_informal)
%%%
tag := "Induction-lab71"
number := false
%%%

`add_comm`에 대한 여러분의 해답을 비형식적 증명으로 옮겨 보세요.

정리: 덧셈은 교환 법칙을 만족한다.

증명: `(* 여기를 채우세요 *)`

```coq (links := 16)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_add_comm_informal : option (nat×string) := None.
☐
```

## 연습문제: 별 2개, 표준, 선택 (eqb\_refl\_informal)
%%%
tag := "Induction-lab72"
number := false
%%%

`add_assoc`의 비형식적 증명을 본보기로 삼아 다음 정리의 비형식적 증명을 써 보세요. Rocq 택틱을 그저 우리말로 바꿔 쓰기만 해서는 안 됩니다!

정리: 임의의 `n`에 대해 `(n` `=?` `n)` `=` `true`이다.

증명: `(* 여기를 채우세요 *)`

```coq (links := 17)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_eqb_refl_informal : option (nat×string) := None.
☐
```

# 추가 연습문제
%%%
tag := "Induction-lab73"
file := "More-Exercises"
number := false
%%%

## 연습문제: 별 3개, 표준, 특히 유용 (mul\_comm)
%%%
tag := "Induction-lab74"
number := false
%%%

`replace`를 활용해 `add_shuffle3`를 증명하세요. 아직은 귀납법을 쓸 필요가 없습니다.

```coq (links := 18)
Theorem add_shuffle3 : ∀ n m p : nat,
  n + (m + p) = m + (n + p).
Proof.
  (* 여기를 채우세요 *) Admitted.
```

이제 곱셈의 교환 법칙을 증명하세요. 이 정리를 증명하는 데 쓸 "도우미" 정리를 찾아보거나 직접 정의하고 증명해야 할 것입니다. 힌트: `n` `×` `(1` `+` `k)`는 무엇일까요?

```coq (links := 19)
Theorem mul_comm : ∀ m n : nat,
  m × n = n × m.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준, 선택 (more\_exercises)
%%%
tag := "Induction-lab75"
number := false
%%%

종이 한 장을 준비하세요. 다음 각 정리에 대해, 먼저 그 정리가 (a) 단순화와 재작성만으로 증명되는지, (b) 경우 분석(`destruct`)도 필요한지, (c) 귀납법도 필요한지 _생각해_ 보세요. 예측한 것을 적어 둔 다음 증명을 채워 넣으세요. (종이는 제출하지 않아도 됩니다. 무작정 코드부터 두드리기 전에 한번 생각해 보도록 권하려는 것일 뿐입니다!)

```coq (links := 20)
Theorem leb_refl : ∀ n:nat,
  (n <=? n) = true.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem zero_neqb_S : ∀ n:nat,
  0 =? (S n) = false.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem andb_false_r : ∀ b : bool,
  andb b false = false.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem S_neqb_0 : ∀ n:nat,
  (S n) =? 0 = false.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem mult_1_l : ∀ n:nat, 1 × n = n.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem all3_spec : ∀ b c : bool,
  orb
    (andb b c)
    (orb (negb b)
         (negb c))
  = true.
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem mult_plus_distr_r : ∀ n m p : nat,
  (n + m) × p = (n × p) + (m × p).
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem mult_assoc : ∀ n m p : nat,
  n × (m × p) = (n × m) × p.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# nat에서 bin으로, 다시 nat으로
%%%
tag := "Induction-lab76"
file := "Nat-to-Bin-and-Back-to-Nat"
number := false
%%%

{ref "Basics"}[Basics]에서 정의한 `bin` 타입을 떠올려 봅시다.

```coq (links := 21)
Inductive bin : Type :=
  | Z
  | B₀ (n : bin)
  | B₁ (n : bin)
.
```

다음 연습문제를 시작하기 전에, 아래에 있는 `incr`와 `bin_to_nat`의 임시 정의를 {ref "Basics"}[Basics]에서 작성한 여러분의 해답으로 바꾸세요. 그래야 이 파일만으로 채점할 수 있습니다.

```coq (links := 22)
Fixpoint incr (m:bin) : bin
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Fixpoint bin_to_nat (m:bin) : nat
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```

{ref "Basics"}[Basics]에서 `bin_to_nat`을 단위 테스트해 보기는 했지만 그 정확성을 증명하지는 않았습니다. 이제 그것을 증명해 봅시다.

## 연습문제: 별 3개, 표준, 특히 유용 (binary\_commute)
%%%
tag := "Induction-lab77"
number := false
%%%

다음 도식이 가환함을 증명하세요.

```
                            incr
              bin ----------------------> bin
               |                           |
    bin_to_nat |                           |  bin_to_nat
               |                           |
               v                           v
              nat ----------------------> nat
                             S
```

즉 이진수를 1 증가시킨 다음 (일진법) 자연수로 변환한 결과는, 먼저 자연수로 변환한 다음 1 증가시킨 결과와 같습니다.

이 성질을 더 쉽게 증명하려고 앞에서 작성한 `incr`나 `bin_to_nat`의 정의를 바꾸고 싶다면 얼마든지 그렇게 해도 됩니다!

```coq (links := 23)
Theorem bin_to_nat_pres_incr : ∀ b : bin,
  bin_to_nat (incr b) = 1 + bin_to_nat b.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (nat\_bin\_nat)
%%%
tag := "Induction-lab78"
number := false
%%%

자연수를 이진수로 변환하는 함수를 작성하세요.

```coq (links := 24)
Fixpoint nat_to_bin (n:nat) : bin
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```

임의의 `nat`에서 시작해 `bin`으로 변환했다가 다시 되돌리면 처음 시작한 것과 같은 `nat`을 얻는다는 것을 증명하세요.

힌트: 앞의 `incr`에 관한 연습문제를 보조정리로 쓰면 이 증명은 순조롭게 진행될 것입니다. 그렇지 않다면 관련된 함수들의 정의를 다시 살펴보고, 필요 이상으로 복잡하지 않은지 생각해 보세요. 귀납법에 의한 증명의 모양은 검증하려는 프로그램의 재귀 구조를 그대로 따르므로, 재귀를 가능한 한 단순하게 만드세요.

```coq (links := 25)
Theorem nat_bin_nat : ∀ n, bin_to_nat (nat_to_bin n) = n.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# bin에서 nat으로, 다시 bin으로 (고급)
%%%
tag := "Induction-lab79"
file := "Bin-to-Nat-and-Back-to-Bin-Advanced"
number := false
%%%

반대 방향, 즉 `bin`에서 시작해 `nat`으로 변환했다가 다시 `bin`으로 되돌리는 것은 문제가 있습니다. 다시 말해 다음 정리는 성립하지 않습니다.

```coq (links := 26)
Theorem bin_nat_bin_fails : ∀ b, nat_to_bin (bin_to_nat b) = b.
Abort.
```

이 정리가 왜 성립하지 않는지, 그리고 이를 고친 버전은 어떻게 증명하는지 살펴봅시다. 얼핏 관계없어 보이지만 나중에 필요해지는 보조정리 몇 개부터 시작하겠습니다.

## 연습문제: 별 2개, 고급 (double\_bin)
%%%
tag := "Induction-lab80"
number := false
%%%

이 장 앞부분에서 정의한 `double`에 관한 다음 보조정리를 증명하세요.

```coq (links := 27)
Lemma double_incr : ∀ n : nat, double (S n) = S (S (double n)).
Proof.
  (* 여기를 채우세요 *) Admitted.
```

이제 `bin`에 대해서도 비슷한, 두 배로 만드는 함수를 정의하세요.

```coq (links := 28)
Definition double_bin (b:bin) : bin
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```

여러분의 함수가 0을 올바르게 두 배로 만드는지 확인하세요.

```coq (links := 29)
Example double_bin_zero : double_bin Z = Z.
(* 여기를 채우세요 *) Admitted.
```

`double_incr`에 대응하는 다음 보조정리를 증명하세요.

```coq (links := 30)
Lemma double_incr_bin : ∀ b,
    double_bin (incr b) = incr (incr (double_bin b)).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

우리가 원하던 정리로 돌아가 봅시다.

```coq (links := 31)
Theorem bin_nat_bin_fails : ∀ b, nat_to_bin (bin_to_nat b) = b.
Abort.
```

이 정리가 성립하지 않는 이유는, 어떤 `bin`은 변환했다가 되돌렸을 때 반드시 _원래의_ `bin`으로 돌아오지 않고 그와 "동치인" 다른 `bin`이 되기 때문입니다. (여러분이 생각해 볼 수 있도록 여기서는 일부러 이 개념을 정의하지 않고 남겨 둡니다.)

이런 실패가 왜 일어나는지 아래 주석에 설명해 보세요. 이 설명은 채점하지 않지만, 다음 부분으로 넘어가기 전에 머릿속에서 분명히 정리해 두는 것이 중요합니다. 막힌다면, `double_bin_zero`를 만족하지 못했을 뿐 다른 면에서는 올바른 것처럼 보이는 `double_bin`의 다른 구현들을 생각해 보세요.

```coq
(* 여기를 채우세요 *)
```

이 문제를 해결하려면, 서로 동치인 모든 `bin` 가운데 가장 단순한 `bin`을 골라내는 _정규화_ 함수를 도입하면 됩니다. 그러면 `bin`을 `nat`으로 변환했다가 다시 되돌리면 정규화된, 가장 단순한 `bin`이 나온다는 것을 증명할 수 있습니다.

## 연습문제: 별 4개, 고급 (bin\_nat\_bin)
%%%
tag := "Induction-lab81"
number := false
%%%

`normalize`를 정의하세요. 이후의 증명이 순조롭게 진행되려면 정의를 가능한 한 단순하게 유지해야 합니다. `bin_to_nat`이나 `nat_to_bin`은 쓰지 말고, `double_bin`은 꼭 쓰세요.

힌트: 재귀가 _항상_ `bin`의 끝까지 도달하고 각 비트를 _딱 한 번만_ 처리하도록 구성하세요. 앞으로 나올 비트를 "미리 내다보려고" 하지 마세요.

```coq (links := 32)
Fixpoint normalize (b:bin) : bin
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```

진행하기 전에 `Example` 증명을 몇 개 해 보면서 여러분이 정의한 `normalize`가 의도한 대로 동작하는지 확인하는 것이 좋습니다. 채점하지는 않지만 아래에 채워 넣으세요.

```coq
(* 여기를 채우세요 *)
```

마지막으로 주 정리를 증명하세요. 귀납 경우가 조금 까다로울 수 있습니다.

힌트: 먼저 주 진술을 증명해 보면서 어디서 막히는지 확인하고, 주 증명을 진전시켜 줄 보조정리(어쩌면 그 자체로 귀납법에 의한 증명이 필요할 수도 있습니다)를 찾을 수 있는지 살펴보세요. 우리는 `B₀` 경우를 위한 보조정리 하나(이 보조정리는 `double_incr_bin`도 사용합니다)와 `B₁` 경우를 위한 보조정리 하나를 두었습니다.

```coq (links := 33)
Theorem bin_nat_bin : ∀ b, nat_to_bin (bin_to_nat b) = normalize b.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

```coq
(* 2026-08-24 09:55 *)
```
