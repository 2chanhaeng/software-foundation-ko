import VersoManual
import SFVerso
import SLF.Rules.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Rules: 항 구성 요소에 대한 추론 규칙" =>
%%%
tag := "Rules"
file := "Rules"
number := false
%%%

```coq (links := 1)
Set Implicit Arguments.

From SLF Require Export LibSepReference.
From SLF Require Basic.

Implicit Types n : int.
Implicit Types t : trm.
Implicit Types r v : val.
Implicit Types p : loc.
Implicit Types H : hprop.
Implicit Types Q : val→hprop.
```

# 첫 번째 훑어보기
%%%
tag := "Rules-lab196"
file := "First-Pass"
number := false
%%%

이 장에서는 분리 논리의 나머지 추론 규칙들을 확립합니다. 언어의 각 구성 요소에 대해 추론하는 규칙과, 기본 연산에 대해 추론하는 규칙입니다. 이 추론 규칙들은 모두 술어 `triple`로 표현되며, 앞 장({ref "Triples"}[Triples])에서 소개한 술어 `eval`이 담고 있는 형식적 의미론을 기준으로 증명됩니다. 이 장을 읽는 내내 `triple`의 정의를 염두에 두어야 합니다.

```coq
Definition triple (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ s, H s → eval s t Q.
```

추론 규칙들을 확립한 뒤에는 구체적인 프로그램 하나를 증명하는 예를 보여 줍니다. 이때 처음 두 장에서처럼 고수준의 "x-택틱"을 쓰는 대신 이 추론 규칙들을 직접 사용합니다. 이 증명 예는 x-택틱이 사용하는 증명 패턴을 드러내 줍니다. 또한 지루하고 반복적인 증명 패턴을 피하려면 x-택틱을 도입해야 하는 이유도 보여 줍니다.

## 항 생성자에 대한 규칙
%%%
tag := "Rules-lab197"
number := false
%%%

### 순차
%%%
tag := "Rules-lab198"
number := false
%%%

순차 `t₁;t₂`에 대한 분리 논리의 추론 규칙은 호어 논리의 규칙과 본질적으로 같습니다. 아래 규칙에서 밑줄 기호는, 규칙 `eval_seq`에 담겨 있듯이 `t₁`이 만들어 내는 출력 값이 의미론과 무관하다는 것을 나타냅니다.

```
{H} t₁ {fun _ => H₁}     {H₁} t₂ {Q}
------------------------------------
          {H} (t₁;t₂) {Q}
```

위 규칙에 대응하는 Rocq 진술은 다음과 같습니다.

```coq (links := 2)
Lemma triple_seq : ∀ t₁ t₂ H Q H₁,
  triple t₁ H (fun _ ⇒ H₁) →
  triple t₂ H₁ Q →
  triple (trm_seq t₁ t₂) H Q.
```

#### 연습문제: 별 2개, 표준, 특히 유용 (triple\_seq)
%%%
tag := "Rules-lab199"
number := false
%%%

`triple`을 펼치고 `eval_seq`를 사용하여 `triple_seq`를 증명하세요.

```coq
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

### let 바인딩
%%%
tag := "Rules-lab200"
number := false
%%%

다음으로 let 바인딩에 대한 추론 규칙을 보입니다. 여기서도 분리 논리에만 해당하는 내용은 없습니다. 이 규칙은 호어 논리의 규칙과 정확히 같습니다. `let` 바인딩 `let` `x` `=` `t₁` `in` `t₂`에 대한 규칙은 비형식적으로 다음과 같은 형태로 진술할 수 있을 것입니다.

```
{H} t₁ {Q₁}     (forall x, {Q₁ x} t₂ {Q})
-----------------------------------------
       {H} (let x = t₁ in t₂) {Q}
```

하지만 이렇게 나타내면 `let` `x` `=` `t₁` `in` `t₂`에서 프로그램 변수를 가리키는 `x`와 전칭 양화된 Rocq 값을 가리키는 `x`가 뒤섞입니다. 올바른 진술에는 변수 `x`를 `∀` `(v:val)`로 양화된 값으로 바꾸는 치환이 들어갑니다.

```
{H} t₁ {Q₁}     (forall v, {Q₁ v} (subst x v t₂) {Q})
-----------------------------------------------------
             {H} (let x = t₁ in t₂) {Q}
```

따라서 이에 대응하는 Rocq 진술은 다음과 같습니다.

```coq (links := 3)
Lemma triple_let : ∀ x t₁ t₂ Q₁ H Q,
  triple t₁ H Q₁ →
  (∀ v₁, triple (subst x v₁ t₂) (Q₁ v₁) Q) →
  triple (trm_let x t₁ t₂) H Q.
Proof using. introv M₁ M₂ Hs. applys* eval_let. Qed.
```

실제로 증명을 할 때 규칙 `triple_let`을 적용하면 두 번째 하위 목표가 예를 들어 `∀` `v₁,` `triple` `(subst` `"a"` `v₁` `rest_of_the_program)` `(post1` `v₁)` `post2`와 같은 형태로 생깁니다. 여기서 "a"는 원래 소스 코드에서 let 바인딩으로 묶인 프로그램 변수의 이름입니다. 이 시점에서 사용자는 보통 `intros` `a`를 입력하여 Rocq 변수 `v₁`을 소스 코드에서와 같은 이름으로 도입합니다. 이 연산은 `triple` `(subst` `"a"` `a` `rest_of_the_program)` `(post1` `a)` `post2`를 만들어 냅니다. 그다음 사용자는 `simpl`을 호출하여 프로그램 변수 `"a"`가 나타나는 모든 곳을 `val` 타입의 Rocq 변수 `a`로 실제로 바꿀 수 있습니다. 그러면 `triple` `rest_of_the_program_updated` `(post1` `a)` `post2`가 되는데, 여기서 `rest_of_the_program_updated`는 Rocq 변수 `a`를 가리킵니다. 이 과정은 뒤에 나올 `triple_incr`의 증명에서 보여 줄 것입니다.

### 조건문
%%%
tag := "Rules-lab201"
number := false
%%%

조건문에 대한 규칙 역시 호어 논리의 규칙과 정확히 같습니다.

```
b = true -> {H} t₁ {Q}     b = false -> {H} t₂ {Q}
--------------------------------------------------
           {H} (if b then t₁ in t₂) {Q}
```

이에 대응하는 Rocq 진술은 다음과 같습니다.

```coq (links := 4)
Lemma triple_if_case : ∀ b t₁ t₂ H Q,
  (b = true → triple t₁ H Q) →
  (b = false → triple t₂ H Q) →
  triple (trm_if (val_bool b) t₁ t₂) H Q.
```

#### 연습문제: 별 2개, 표준, 특히 유용 (triple\_if\_case)
%%%
tag := "Rules-lab202"
number := false
%%%

`triple`을 펼치고 `eval_if`를 사용하여 `triple_if_case`를 증명하세요. 힌트: 경우 분석을 하려면 택틱 `case_if`를 사용하세요.

```coq
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

if 문에 대한 규칙의 두 전제는 `eval_if`에서처럼 Rocq의 조건 구문을 사용하면 하나로 묶을 수 있습니다.

```coq (links := 5)
Lemma triple_if : ∀ (b:bool) t₁ t₂ H Q,
  triple (if b then t₁ else t₂) H Q →
  triple (trm_if b t₁ t₂) H Q.
Proof using. introv M Hs. applys* eval_if. Qed.
```

### 값
%%%
tag := "Rules-lab203"
number := false
%%%

값 `v`의 동작을 명세하는 삼중쌍은, 사전 조건이 비어 있고 사후 조건은 빈 힙에서 결과 값 `r`이 `v`와 같다고 단언하는 삼중쌍으로 쓸 수 있습니다. 형식적으로는 다음과 같습니다.

```
---------------------------
{\[]} v {fun r => \[r = v]}
```

하지만 실제로는 임의의 사전 조건 `H`와 사후 조건 `Q`에 대해 결론이 `{H}` `v` `{Q}` 형태인 판단을 다루는 편이 더 편리합니다.

```
H ==> Q v
---------
{H} v {Q}
```

따라서 값에 대한 규칙의 Rocq 진술은 다음과 같습니다.

```coq (links := 6)
Lemma triple_val : ∀ v H Q,
  H ==> Q v →
  triple (trm_val v) H Q.
Proof using. introv M Hs. applys* eval_val. Qed.
```

`triple_val`이 왜 "최소한의" 규칙 `{\[]}` `v` `{fun` `r` `⇒` `\[r` `=` `v]}`와 동치인지는 처음 봐서는 분명하지 않을 수 있습니다. 이 동치를 증명해 봅시다.

#### 연습문제: 별 1개, 표준, 특히 유용 (triple\_val\_minimal)
%%%
tag := "Rules-lab204"
number := false
%%%

값에 대한 첫 번째 규칙이 `triple_val`로부터 유도 가능함을 증명하세요. 힌트: 증명을 마무리하려면 택틱 `xsimpl`을 사용하세요.

```coq (links := 7)
Lemma triple_val_minimal : ∀ v,
  triple (trm_val v) \[] (fun r ⇒ \[r = v]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

#### 연습문제: 별 2개, 표준, 특히 유용 (triple\_val')
%%%
tag := "Rules-lab205"
number := false
%%%

더 흥미로운 것으로, `triple_val`이 `triple_val_minimal`로부터 유도 가능함을 증명하세요. 구체적으로 말하면, `triple`의 정의를 펼치지 않고 `triple_val'`을 증명하는 것이 목표입니다. `triple_conseq_frame`, `triple_val_minimal`, `xsimpl`을 사용하세요.

```coq (links := 8)
Lemma triple_val' : ∀ v H Q,
  H ==> Q v →
  triple (trm_val v) H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

#### 연습문제: 별 4개, 표준, 특히 유용 (triple\_let\_val)
%%%
tag := "Rules-lab206"
number := false
%%%

`let` `x` `=` `v₁` `in` `t₂` 형태의 항, 즉 let 바인딩의 인자가 이미 값인 항을 생각해 봅시다. 다음 형태의 추론 규칙을 진술하고 증명하세요.

```coq
Lemma triple_let_val : ∀ x v₁ t₂ H Q,
  ... →
  triple (trm_let x v₁ t₂) H Q.
```

```coq
(* 여기를 채우세요 *)
☐
```

### 함수 정의
%%%
tag := "Rules-lab207"
number := false
%%%

앞 장에서 닫힌 값을 나타내는 `val_fun` `x` `t₁`과 자유 변수를 포함할 수 있는 항에 해당하는 `trm_fun` `x` `t₁`을 구별했던 것을 떠올려 봅시다. 프로그램의 평가가 `trm_fun`에 이를 즈음에는 그 안의 모든 자유 변수가 이미 값으로 치환되어 있어야 합니다. 이 시점에서 규칙 `eval_fun`은 `trm_fun`을 `val_fun`으로 축약합니다.

프로그램 논리에도 `trm_fun`에서 `val_fun`으로 넘어가는 이 전이를 흉내 내는 규칙이 필요합니다. 이 규칙을 진술하는 방법은 두 가지이며, 값에 대해 추론하는 규칙을 진술하는 두 가지 방법과 비슷합니다. 첫 번째 방법은 사전 조건이 비어 있는 규칙을 생각하는 것입니다.

```
---------------------------------------------------
{\[]} (trm_fun x t₁) {fun r => \[r = val_fun x t₁]}
```

두 번째 방법은 더 실용적인 규칙으로 이어지는데, 결론이 `{H}` `(trm_fun` `x` `t₁)` `{Q}` 형태이고 `H`와 `Q`에는 아무 제약이 없습니다. 이렇게 얻은 규칙 `triple_fun`은 `triple_val`과 비슷한 구조를 가집니다.

```coq (links := 9)
Lemma triple_fun : ∀ x t₁ H Q,
  H ==> Q (val_fun x t₁) →
  triple (trm_fun x t₁) H Q.
Proof using. introv M Hs. applys* eval_fun. Qed.
```

함수에 대한 이 추론 규칙은 재귀 함수로 일반화됩니다. 재귀 함수를 나타내는 항은 `trm_fix` `f` `x` `t₁`로 쓰고, 이에 대응하는 값은 `val_fix` `f` `x` `t₁`로 씁니다.

```coq (links := 10)
Lemma triple_fix : ∀ f x t₁ H Q,
  H ==> Q (val_fix f x t₁) →
  triple (trm_fix f x t₁) H Q.
Proof using. introv M Hs. applys* eval_fix. Qed.
```

### 함수 호출
%%%
tag := "Rules-lab208"
number := false
%%%

마지막으로, 그러나 결코 덜 중요하지 않은 것으로, 함수 적용에 대해 추론하는 추론 규칙이 필요합니다. 적용 `trm_app` `v₁` `v₂`를 생각해 봅시다. `v₁`이 함수, 즉 `val_fun` `x` `t₁` 형태라고 가정합시다. 그러면 베타 축약 규칙에 따라 `trm_app` `v₁` `v₂`의 의미는 `subst` `x` `v₂` `t₁`의 의미와 같습니다. 따라서 이 추론 규칙은 다음과 같습니다.

```
v₁ = val_fun x t₁     {H} (subst x v₂ t₁) {Q}
---------------------------------------------
           {H} (trm_app v₁ v₂) {Q}
```

이 추론 규칙은 `v₁`이 알려진 값이어야 한다고 요구한다는 점을 눈여겨보세요. 특히 `v₁`은 프로그램 변수이거나 명시되지 않은 프로그램 값일 수 없습니다. 더 정확히 말하면 다음과 같습니다.

* 원래 소스 코드에서 `v₁`이 프로그램 변수(즉 `trm_var`)였다면, 이 함수 호출에 이를 즈음에는 이 프로그램 변수가 `val` 타입의 Rocq 값이나 변수로 치환되어 있어야 합니다. 그렇지 않다면 그 변수는 어디에도 묶이지 않은 자유 변수에 해당할 것입니다.

* `v₁`이 `val` 타입의 Rocq 변수이지만 `v₁` `=` `val_fun` `x` `t₁` 형태의 가정이 없다면, 아마도 추론 과정 앞부분에서 함수 `v₁`에 대한 명세 보조정리를 이미 확립해 두었을 것입니다. 이 경우에는 일반적으로 위의 규칙을 적용할 수 없습니다. 대신 `v₁`에 대한 명세 보조정리를 적용해야 하는데, 이 보조정리의 결론은 지금 다루는 증명 의무와 맞아떨어지는 `{..}` `(trm_app` `v₁` `..)` `{..}` 형태일 것입니다.

코드가 알려진 구체적인 함수에 대한 삼중쌍을 확립하려는 경우로 돌아가 봅시다. 위에서 진술한 추론 규칙은 Rocq로 아래와 같이 옮겨집니다.

```coq (links := 11)
Lemma triple_app_fun : ∀ x v₁ v₂ t₁ H Q,
  v₁ = val_fun x t₁ →
  triple (subst x v₂ t₁) H Q →
  triple (trm_app v₁ v₂) H Q.
Proof using. introv E M Hs. applys* eval_app_fun. Qed.
```

재귀 함수에 대한 베타 축약에 대응하는 추론 규칙에는 치환이 _두 번_ 들어갑니다. 먼저 함수가 재귀적으로 나타나는 곳을 치환하고, 이어서 호출에 주어진 인자를 치환합니다.

```coq (links := 12)
Lemma triple_app_fix : ∀ v₁ v₂ f x t₁ H Q,
  v₁ = val_fix f x t₁ →
  triple (subst x v₂ (subst f v₁ t₁)) H Q →
  triple (trm_app v₁ v₂) H Q.
Proof using. introv E M Hs. applys* eval_app_fix. Qed.
```

이것으로 항 구성 요소에 대한 추론 규칙의 소개를 마칩니다. 실제 프로그램의 검증에 착수하기 전에 기본 연산에 대한 명세를 소개하는 일이 남아 있습니다. 먼저 산술 연산을 살펴본 다음, 힙을 조작하는 연산을 다룹니다.

## 기본 산술 연산
%%%
tag := "Rules-lab209"
number := false
%%%

### 덧셈
%%%
tag := "Rules-lab210"
number := false
%%%

`val_add` `n₁` `n₂` 형태의 항을 생각해 봅시다. 강제 변환 `val_int`를 펼치면 이 항은 `trm_app` `(trm_app` `(trm_val` `val_add)` `(val_int` `n₁))` `(val_int` `n₂)`를 줄여 쓴 것입니다.

덧셈 연산은 빈 상태에서 실행될 수 있습니다. 이 연산은 상태를 수정하지 않으며 값 `val_int` `(n₁+n₂)`를 반환합니다. 옴니 큰 걸음 스타일로 쓴 평가 규칙의 진술을 떠올려 봅시다.

```coq (links := 13)
Parameter eval_add : ∀ s n₁ n₂ Q,
  Q (val_int (n₁ + n₂)) s →
  eval s (val_add (val_int n₁) (val_int n₂)) Q.
```

아래에 보인 명세에서 사전 조건은 `\[]`로 쓰고, 사후 조건은 `val` 타입의 반환값 `r`을 묶으면서 그 값이 `val_int` `(n₁+n₂)`와 같다고 명세합니다.

```coq (links := 14)
Lemma triple_add : ∀ n₁ n₂,
  triple (val_add n₁ n₂)
    \[]
    (fun r ⇒ \[r = val_int (n₁ + n₂)]).
Proof using.
  introv Hs. applys* eval_add. lets ->: hempty_inv Hs.
  applys hpure_intro. auto.
Qed.
```

엄밀히 말하면, 덧셈처럼 단순한 함수라면 아래와 같이 `H` `==>` `Q` `v` 형태의 함축을 사용해 `triple_val`과 비슷한 형태로 명세를 진술할 수도 있습니다.

```coq (links := 15)
Lemma triple_add' : ∀ H Q n₁ n₂,
  H ==> Q (val_int (n₁ + n₂)) →
  triple (val_add n₁ n₂) H Q.
Proof using.
  introv M. applys triple_conseq_frame.
  { applys triple_add. }
  { xsimpl. }
  { xpull. intros ? →. auto. }
Qed.
```

하지만 이 패턴은 사전 조건이 비어 있지 않은 더 복잡한 함수로는 잘 일반화되지 않습니다. 그래서 함수를 명세할 때는 관례상 "최소 풋프린트 명세" 패턴을 따릅니다. 이 패턴에서 함수의 사전 조건은 함수가 접근해야 하는 것 이상을 다루지 않습니다. 예를 들면 다음과 같습니다.

* `add` 연산은 메모리 상태에 접근하지 않으므로 사전 조건을 `\[]`로 하여 명세해야 합니다.

* 참조에 대한 `get` 연산은 정확히 하나의 셀에 접근하므로 `p` `~~>` `v` 형태의 사전 조건을 사용해 명세해야 합니다.

* `mlist_length` 연산은 가변 연결 리스트 하나를 순회하므로 `MList` `p` `L` 형태의 사전 조건을 사용해 명세해야 합니다.

복잡해지는 것을 피하려고 함수의 사전 조건을 과대 근사로 두는 경우도 몇 가지 있습니다. 예를 들어 주소 `p`에 있는 가변 리스트에서 값 `v`가 처음 나타나는 인덱스를 알려 주는 함수는, 값 `v`를 담은 셀에 이르는 리스트의 가장 짧은 앞부분을 기술하는 사전 조건보다는 연결 리스트 전체를 기술하는 `MList` `p` `L` 형태의 사전 조건으로 명세하는 것이 보통입니다.

### 나눗셈
%%%
tag := "Rules-lab211"
number := false
%%%

나눗셈 연산 `val_div` `n₁` `n₂`의 명세도 비슷하지만, 인자 `n₂`가 0이 아니어야 한다는 요구 사항이 추가됩니다. 이 요구 사항 `n₂` `≠` `0`은 평가 규칙과 추론 규칙에 모두 나타납니다.

```coq (links := 16)
Parameter eval_div : ∀ s n₁ n₂ Q,
  n₂ ≠ 0 →
  Q (val_int (Z.quot n₁ n₂)) s →
  eval s (val_div (val_int n₁) (val_int n₂)) Q.

Lemma triple_div : ∀ n₁ n₂,
  n₂ ≠ 0 →
  triple (val_div n₁ n₂)
    \[]
    (fun r ⇒ \[r = val_int (Z.quot n₁ n₂)]).
Proof using.
  introv Hn₂ Hs. applys* eval_div. lets ->: hempty_inv Hs.
  applys hpure_intro. auto.
Qed.
```

### 난수 생성
%%%
tag := "Rules-lab212"
number := false
%%%

`val_rand` `n`의 평가는 비결정성을 포함하기 때문에 특히 흥미롭습니다. `n` `>` `0`이라고 가정합시다. 출력 값은 범위 `0` `≤` `n₁` `<` `n` 안의 어떤 `n₁`이든 될 수 있습니다. 진술 `eval` `s` `(val_rand` `n)` `Q`는 가능한 모든 출력 정수 `n₁`에 대해 `Q` `s` `n₁`이 성립한다는 사실을 담아야 합니다. 이 조건은 `∀` `n₁,` `0` `≤` `n₁` `<` `n` `→` `Q` `n₁` `s`로 표현됩니다.

```coq (links := 17)
Parameter eval_rand : ∀ s n Q,
  n > 0 →
  (∀ n₁, 0 ≤ n₁ < n → Q n₁ s) →
  eval s (val_rand (val_int n)) Q.
```

`val_rand` `n`에 대한 삼중쌍의 사후 조건은 출력 값 `r`이 범위 `0` `≤` `n₁` `<` `n` 안의 정수 `n₁`에 해당한다고 단언합니다.

#### 연습문제: 별 2개, 표준, 특히 유용 (triple\_rand)
%%%
tag := "Rules-lab213"
number := false
%%%

난수 생성기 호출에 대한 추론 규칙을 증명하세요.

```coq (links := 18)
Lemma triple_rand : ∀ n,
  n > 0 →
  triple (val_rand n)
    \[]
    (fun r ⇒ \[∃ n₁, r = val_int n₁ ∧ 0 ≤ n₁ < n]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

## 힙을 조작하는 기본 연산
%%%
tag := "Rules-lab214"
number := false
%%%

연산 `ref`, `get`, `set`, `free`에 대한 삼중쌍을 확립하려면 몇몇 기본 힙 술어의 정의에 대해 추론해야 합니다. 이 추론은 {ref "Hprop"}[Hprop] 장에서 소개한 도입 보조정리와 제거 보조정리를 사용해 수행합니다. 예를 들어 `hsingle_intro`는 `(p` `~~>` `v)` `(Fmap.single` `p` `v)`를 증명합니다. 또한 `(\[P]` `\*` `H)` `h` `=` `(P` `∧` `H` `h)`를 확립하는 보조정리 `hstar_hpure_l`도 곳곳에서 사용됩니다.

### 할당
%%%
tag := "Rules-lab215"
number := false
%%%

`val_ref` `v`는 내용이 `v`인 셀을 할당한다는 것을 떠올려 봅시다. `val_ref` `v` 호출은 상태의 현재 내용에 의존하지 않습니다. 이 연산은 어떤 위치 `p`에 새로운 단일 셀을 만들어 상태를 확장하고, 그 셀의 내용으로 `v`를 지정합니다. 이 새 셀은 힙 술어 `p` `~~>` `v`로 기술됩니다. `val_ref` `v`를 평가하면 값 `val_loc` `p`가 만들어집니다. 따라서 `r`이 결과 값을 나타낸다면, 어떤 `p`에 대해 `r` `=` `val_loc` `p`가 성립합니다. 아래에 보인 대응하는 명세에서 위치 `p`가 사후 조건 안에서 존재 양화되어 있는 방식을 눈여겨보세요.

```coq (links := 19)
Lemma triple_ref : ∀ v,
  triple (val_ref v)
    \[]
    (fun r ⇒ \∃ p, \[r = val_loc p] \* p ~~> v).
Proof using.
  intros. intros s₁ K. applys eval_ref. intros p D.
  lets ->: hempty_inv K. rewrite Fmap.update_empty.
  applys hexists_intro p. rewrite hstar_hpure_l. split*.
  applys hsingle_intro.
Qed.
```

`fun` `(r:val)` `⇒` `\∃` `(p:loc),` `\[r` `=` `val_loc` `p]` `\*` `H`를 줄여 쓴 표기법 `funloc` `p` `⇒` `H`를 사용하면 `val_ref`의 명세가 더 간결해집니다.

```coq (links := 20)
Lemma triple_ref' : ∀ v,
  triple (val_ref v)
    \[]
    (funloc p ⇒ p ~~> v).
Proof using. apply triple_ref. Qed.
```

### 해제
%%%
tag := "Rules-lab216"
number := false
%%%

`val_free`는 주어진 주소의 셀을 해제하는 연산을 나타낸다는 것을 떠올려 봅시다. `val_free` `p` 형태의 호출은 `p` `~~>` `v`로 기술되는 상태에서 안전하게 실행됩니다. 이 연산은 빈 상태를 남기며, `r`이라는 이름의 반환값이 unit과 같다고 단언합니다.

#### 연습문제: 별 2개, 표준, 특히 유용 (triple\_free')
%%%
tag := "Rules-lab217"
number := false
%%%

셀 하나의 해제에 대한 추론 규칙을 증명하세요. 힌트: `Fmap.indom_single`과 `Fmap.remove_single`을 사용하세요.

```coq (links := 21)
Lemma triple_free' : ∀ p v,
  triple (val_free (val_loc p))
    (p ~~> v)
    (fun r ⇒ \[r = val_unit]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

실제로는 `r` `=` `val_unit`이라는 정보는 대개 쓸모가 없습니다. 그래서 `triple_free`는 빈 사후 조건으로 진술합니다.

```coq (links := 22)
Lemma triple_free : ∀ p v,
  triple (val_free (val_loc p))
    (p ~~> v)
    (fun _ ⇒ \[]).
Proof using. intros. applys triple_conseq triple_free'; xsimpl*. Qed.
```

### 읽기
%%%
tag := "Rules-lab218"
number := false
%%%

`val_get`은 메모리 셀을 읽는 연산을 나타낸다는 것을 떠올려 봅시다. `val_get` `v'` 형태의 호출은, 인자 `v'`가 어떤 위치 `p`에 대해 `val_loc` `p` 형태의 값이고, 위치 `p`에 어떤 내용 `v`를 저장한 메모리 셀이 있는 상태에서 실행될 때 안전하게 실행됩니다. 그러한 상태는 `p` `~~>` `v`로 기술됩니다. 읽기 연산은 `r` `=` `v`를 만족하는 값 `r`을 반환하며, 연산의 메모리 상태는 바뀌지 않습니다. 따라서 `val_get`의 명세는 다음과 같이 표현됩니다.

```coq (links := 23)
Lemma triple_get : ∀ v p,
  triple (val_get p)
    (p ~~> v)
    (fun r ⇒ \[r = v] \* (p ~~> v)).
Proof using.
  intros. intros s K. lets ->: hsingle_inv K. applys eval_get.
  { applys* Fmap.indom_single. }
  { rewrite hstar_hpure_l. split*. rewrite* Fmap.read_single. }
Qed.
```

### 쓰기
%%%
tag := "Rules-lab219"
number := false
%%%

`val_set`은 메모리 셀에 쓰는 연산을 나타낸다는 것을 떠올려 봅시다. `val_set` `v'` `w` 형태의 호출은, `v'`가 어떤 위치 `p`에 대해 `val_loc` `p` 형태이고 상태가 `p` `~~>` `v`일 때 안전하게 실행됩니다. 쓰기 연산은 이 상태를 `p` `~~>` `w`로 갱신하고 unit 값을 반환하는데, 이 값은 무시해도 됩니다. 따라서 `val_set`은 다음과 같이 명세됩니다.

#### 연습문제: 별 2개, 표준, 특히 유용 (triple\_set)
%%%
tag := "Rules-lab220"
number := false
%%%

쓰기 연산에 대한 추론 규칙을 증명하세요. 힌트: `Fmap.update_single`을 사용하세요.

```coq (links := 24)
Lemma triple_set : ∀ w p v,
  triple (val_set (val_loc p) v)
    (p ~~> w)
    (fun r ⇒ \[r = val_unit] \* (p ~~> v)).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

## 추론 규칙을 사용한 프로그램 검증
%%%
tag := "Rules-lab221"
number := false
%%%

이제 분리 논리로 실제 검증 증명을 수행하는 데 필요한 규칙이 모두 갖추어졌습니다.

```coq (links := 25)
Module ExamplePrograms.
Export ProgramSyntax.
```

### `incr`의 증명
%%%
tag := "Rules-lab222"
number := false
%%%

먼저 증가 함수의 검증을 살펴봅시다. 이 함수를 OCaml 구문으로 쓰면 다음과 같고,

```ocaml
let incr p =
   p := !p + 1
```

"A-정규형"으로 쓰면 다음과 같습니다.

```ocaml
let incr p =
   let n = !p in
   let m = n+1 in
   p := m
```

우리의 내장 프로그래밍 언어의 구성 요소를 사용하면 `incr`의 정의는 아래와 같이 형식화됩니다.

```coq (links := 26)
Definition incr : val :=
  val_fun "p" (
    trm_let "n" (trm_app val_get (trm_var "p")) (
    trm_let "m" (trm_app (trm_app val_add
                             (trm_var "n")) (val_int 1)) (
    trm_app (trm_app val_set (trm_var "p")) (trm_var "m")))).
```

또는 표기법과 강제 변환을 사용하여 같은 프로그램을 더 간결하게 쓸 수도 있습니다.

```coq (links := 27)
Definition incr' : val :=
  <{ fun 'p ⇒
       let 'n = ! 'p in
       let 'm = 'n + 1 in
       'p := 'm }>.
```

두 정의가 정말로 같은지 확인해 봅시다.

```coq (links := 28)
Lemma incr_eq_incr' :
  incr = incr'.
Proof using. reflexivity. Qed.
```

첫 장에서 본 증가 함수의 명세를 떠올려 봅시다. 사전 조건은 `p` `~~>` `n` 형태의 단일 셀 상태를 요구합니다. 사후 조건은 `p` `~~>` `(n+1)` 형태의 상태를 기술합니다.

```coq (links := 29)
Lemma triple_incr : ∀ (p:loc) (n:int),
  triple (trm_app incr p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+1)).
```

{ref "Basic"}[Basic] 장에서 이 보조정리의 증명은 `xwp.` `xapp.` `xapp.` `xapp.` `xsimpl.`이라는 짧은 스크립트로 완성할 수 있음을 보았습니다. 이어지는 자세한 증명의 목적은 x-택틱이 어떻게 동작하는지 설명하는 것입니다. 이 증명은 내부적으로 다음을 어떻게 활용하는지 보여 줍니다.

* 구조 규칙,

* 항에 대한 추론 규칙,

* 기본 함수의 명세,

* 함축을 단순화하는 `xsimpl` 택틱.

증명 스크립트를 한 단계씩 실행하면 Rocq 존재 변수, 이른바 "evar"가 들어 있는 중간 증명 의무들이 표시됩니다. 존재 변수의 이름에는 "?x"처럼 물음표가 앞에 붙습니다. 이런 자리표시자는 보통 `applys`(내부적으로 `eapply`를 호출합니다)가 도입하며, 대개 하위 목표를 풀 때 인스턴스화됩니다.

```coq
Proof using.
```

증명을 초기화합니다.

```coq (links := 30)
  intros. applys triple_app_fun.
```

`incr`의 인자 이름과 본문을 제공합니다.

```coq
  { reflexivity. }
```

프로그램 변수 `"p"`를 Rocq 변수 `p`로 바꾸는 치환을 계산합니다.

```coq
  simpl.
```

`let` `n` `=` `..`에 대해 추론합니다. 이때 `!p`의 사후 조건을 나타내는 존재 변수 `?Q₁`이 도입된다는 점을 눈여겨보세요.

```coq (links := 31)
  applys triple_let.
```

let 바인딩의 본문에서 `!p`에 대해 추론합니다. 여기서는 귀결 규칙이나 프레임 규칙을 적용할 필요가 없는 유리한 상황입니다.

```coq (links := 32)
  { apply triple_get. }
```

`?Q₁`이 `fun` `r` `⇒` `\[r` `=` `n]` `\*` `p` `~~>` `n`으로 인스턴스화된 것을 눈여겨보세요. 다음으로 `!p`의 결과에 `n'`이라는 이름을 붙입니다.

```coq
  intros n'.
```

다시 한 번 프로그램 변수의 치환을 계산합니다.

```coq
  simpl.
```

등식 `n'` `=` `n`을 치환하여 없앱니다.

```coq (links := 33)
  apply triple_hpure. intros →.
```

`let` `m` `=` `..`에 대해 추론합니다. 또 다른 존재 변수 `?Q₁`이 도입되는 것을 눈여겨보세요.

```coq (links := 34)
  applys triple_let.
```

프레임 규칙을 적용하여 `p` `~~>` `n`을 옆으로 치워 둡니다.

```coq (links := 35)
  { applys triple_conseq_frame.
```

빈 상태에서 `n+1`에 대해 추론합니다. 그러면 `?Q₁`이 인스턴스화됩니다.

```coq (links := 36)
    { applys triple_add. }
    { xsimpl. }
    { xsimpl. } }
```

`n+1`의 결과에 `m'`이라는 이름을 붙입니다.

```coq
  intros m'. simpl.
```

등식 `m'` `=` `n` `+` `1`을 추출하여 치환으로 없앨 수 있습니다.

```coq (links := 37)
  apply triple_hpure. intros →.
```

마지막으로 `p` `:=` `m`에 대해 추론합니다.

```coq (links := 38)
  applys triple_conseq_frame.
    { applys triple_set. }
    { xsimpl. }
    { xsimpl. }
Qed.
```

### `succ_using_incr`의 증명
%%%
tag := "Rules-lab223"
number := false
%%%

{ref "Basic"}[Basic] 장에서 본 함수 `succ_using_incr`를 떠올려 봅시다.

```coq (links := 39)
Definition succ_using_incr : val :=
  <{ fun 'n ⇒
       let 'r = val_ref 'n in
       incr 'r;
       let 'x = ! 'r in
       val_free 'r;
       'x }>.
```

`succ_using_incr`의 명세를 떠올려 봅시다.

```coq (links := 40)
Lemma triple_succ_using_incr : ∀ (n:int),
  triple (trm_app succ_using_incr n)
    \[]
    (fun v ⇒ \[v = val_int (n+1)]).
```

#### 연습문제: 별 4개, 표준, 특히 유용 (triple\_succ\_using\_incr)
%%%
tag := "Rules-lab224"
number := false
%%%

함수 `triple_succ_using_incr`를 검증하세요. 힌트: `triple_incr`의 패턴을 따르세요. 순차에 대해 추론할 때는 `applys` `triple_seq`를 사용하세요. 마지막 반환값, 즉 `x`에 대해 추론할 때는 `applys` `triple_val`을 사용하세요.

```coq
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 41)
End ExamplePrograms.
```

이어지는 장들에서는 증명 과정을 간소화하는 추가 기법을 소개합니다. 특히 다음과 같은 일을 합니다.

* 프레임 규칙의 적용을 자동화하고,

* 검증하는 동안 프로그램 변수와 치환을 직접 다룰 필요를 없앱니다.

# 더 자세히
%%%
tag := "Rules-lab225"
file := "More-Details"
number := false
%%%

이 "더 자세히" 절에서는 몇 가지 추론 규칙을 추가로 소개합니다.

## 의미가 같은 항에 대한 삼중쌍
%%%
tag := "Rules-lab226"
number := false
%%%

```coq (links := 42)
Module ProofsSameSemantics.
```

일반적인 원리로, 의미론에 따라 항 `t₁`과 `t₂`가 같은 동작을 허용한다면 `t₁`과 `t₂`는 같은 삼중쌍들을 만족합니다. 이 진술은 비대칭적인 방식으로 다시 쓸 수도 있습니다. `t₂`가 허용하는 동작이 `t₁`보다 많지 않다면, `t₂`는 `t₁`이 만족하는 모든 삼중쌍을 만족합니다. 이 절에서는 더 일반적이고 실제로도 더 유용한 이 비대칭적 진술을 어떻게 형식화하는지 설명합니다.

판단 `eval_like` `t₁` `t₂`는 `t₁`이 종료하여 `Q`에 속하는 결과를 만들어 낸다면 `t₂`도 그렇다고 단언합니다.

```coq (links := 43)
Definition eval_like (t₁ t₂:trm) : Prop :=
  ∀ s Q, eval s t₁ Q → eval s t₂ Q.
```

### 연습문제: 별 1개, 표준, 특히 유용 (eval\_like\_eta\_expansion)
%%%
tag := "Rules-lab227"
number := false
%%%

관계 `eval_like` `t₁` `t₂`가 성립할 때, `t₂`는 `t₁`이 만족하는 모든 삼중쌍을 만족함을 증명하세요.

```coq (links := 44)
Lemma triple_eval_like : ∀ t₁ t₂ H Q,
  eval_like t₁ t₂ →
  triple t₁ H Q →
  triple t₂ H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

이 절의 나머지 부분에서는 이 추론 원리를 응용하는 예 네 가지를 보여 줍니다. 먼저 `let` `x` `=` `t` `in` `x`라는 항을 생각해 봅시다. 이 항은 `x`라는 이름의 변수에 대해 `trm_let` `x` `t` `x`로 표현됩니다. 이 항은 `t`로 축약되므로 관계 `eval_like` `t` `(trm_let` `x` `t` `x)`가 성립합니다.

```coq (links := 45)
Lemma eval_like_eta_reduction : ∀ (t:trm) (x:var),
  eval_like t (trm_let x t x).
Proof using.
  introv R. applys eval_let R.
  simpl. rewrite var_eq_spec. case_if.
  introv Hv. applys eval_val Hv.
Qed.
```

### 연습문제: 별 4개, 표준, 선택 (eval\_like\_eta\_expansion)
%%%
tag := "Rules-lab228"
number := false
%%%

반대 방향의 관계 `eval_like` `(trm_let` `x` `t` `x)` `t`도 성립함을 증명하세요.

```coq (links := 46)
Lemma eval_like_eta_expansion : ∀ (t:trm) (x:var),
  eval_like (trm_let x t x) t.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 특히 유용 (eta\_same\_triples)
%%%
tag := "Rules-lab229"
number := false
%%%

이로부터 `t`와 `trm_let` `x` `t` `x`가 정확히 같은 삼중쌍 집합을 만족한다는 결론을 내리세요. (이 결과는 {ref "Affine"}[Affine] 장에서 가비지 컬렉션 규칙의 두 가지 버전이 동치임을 증명할 때 활용됩니다.)

```coq (links := 47)
Lemma eta_same_triples : ∀ (t:trm) (x:var) H Q,
   triple t H Q ↔ triple (trm_let x t x) H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

추론 규칙 `triple_eval_like`의 또 다른 응용은, `trm_app` `(val_fun` `x` `t₁)` `v₂`가 `subst` `x` `v₂` `t₁`으로 축약되므로 둘이 같은 동작을 허용한다는 논증으로 `triple_app_fun`의 증명을 다시 살펴보는 것입니다.

```coq (links := 48)
Lemma triple_app_fun : ∀ x v₁ v₂ t₁ H Q,
  v₁ = val_fun x t₁ →
  triple (subst x v₂ t₁) H Q →
  triple (trm_app v₁ v₂) H Q.
Proof using.
  introv E M₁. applys triple_eval_like M₁.
  introv R. applys eval_app_fun E R.
Qed.
```

이보다 더 흥미로운 응용은 순차의 괄호 구조를 `t₁;` `(t₂;` `t₃)`에서 `(t₁;t₂);` `t₃`로 바꿀 수 있게 해 주는 규칙입니다. 순차의 괄호 구조를 이렇게 바꾸면, 예를 들어 `t₁;t₂`를 둘러싸고 프레임 규칙을 적용할 때 도움이 될 수 있습니다.

### 연습문제: 별 3개, 표준, 선택 (triple\_trm\_seq\_assoc)
%%%
tag := "Rules-lab230"
number := false
%%%

`t₁;` `t₂;` `t₃`를 자연스럽게 파싱한 결과에 해당하는 항 `t₁;` `(t₂;` `t₃)`가, 항 `(t₁;t₂);` `t₃`가 만족하는 모든 삼중쌍을 만족함을 증명하세요.

```coq (links := 49)
Lemma triple_trm_seq_assoc : ∀ t₁ t₂ t₃ H Q,
  triple (trm_seq (trm_seq t₁ t₂) t₃) H Q →
  triple (trm_seq t₁ (trm_seq t₂ t₃)) H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 50)
End ProofsSameSemantics.
```

## let-프레임 결합 규칙
%%%
tag := "Rules-lab231"
number := false
%%%

```coq (links := 51)
Module LetFrame.
```

분리 논리의 let 규칙을 떠올려 봅시다.

```coq (links := 52)
Parameter triple_let : ∀ x t₁ t₂ Q₁ H Q,
  triple t₁ H Q₁ →
  (∀ v₁, triple (subst x v₁ t₂) (Q₁ v₁) Q) →
  triple (trm_let x t₁ t₂) H Q.
```

언뜻 보면, 사전 조건 `H`로 기술되는 상태에서 `let` `x` `=` `t₁` `in` `t₂`에 대해 추론하려면 먼저 그와 같은 상태에서 `t₁`에 대해 추론해야 할 것처럼 보입니다. 하지만 `t₁`을 평가하는 데는 상태 `H`의 일부만 필요할 수도 있습니다.

"let-프레임" 규칙은 let 바인딩에 대한 규칙과 프레임 규칙을 결합한 것으로, 사전 조건 `H`를 `H₁` `\*` `H₂` 형태로 분해할 수 있다는 점을 더 명시적으로 드러냅니다. 여기서 `H₁`은 `t₁`에 필요한 부분이고, `H₂`는 상태의 나머지 부분을 나타냅니다. `H₂`가 다루는 상태 부분은 `t₁`을 평가하는 동안 수정되지 않은 채 남아 있다가 `t₂`의 사전 조건의 일부로 나타납니다. 이에 대응하는 진술은 다음과 같습니다.

```coq (links := 53)
Lemma triple_let_frame : ∀ x t₁ t₂ Q₁ H H₁ H₂ Q,
  triple t₁ H₁ Q₁ →
  H ==> H₁ \* H₂ →
  (∀ v₁, triple (subst x v₁ t₂) (Q₁ v₁ \* H₂) Q) →
  triple (trm_let x t₁ t₂) H Q.
```

### 연습문제: 별 3개, 표준, 특히 유용 (triple\_let\_frame)
%%%
tag := "Rules-lab232"
number := false
%%%

let-프레임 규칙을 증명하세요.

```coq
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 54)
End LetFrame.
```

# 선택 사항
%%%
tag := "Rules-lab233"
file := "Optional-Material"
number := false
%%%

## 순수 사전 조건을 위한 또 다른 명세 스타일
%%%
tag := "Rules-lab234"
number := false
%%%

```coq (links := 55)
Module DivSpec.
```

나눗셈에 대한 명세를 떠올려 봅시다.

```coq (links := 56)
Parameter triple_div : ∀ n₁ n₂,
  n₂ ≠ 0 →
  triple (val_div n₁ n₂)
    \[]
    (fun r ⇒ \[r = val_int (Z.quot n₁ n₂)]).
```

이와 동치인 방식으로, 요구 사항 `n₂` `≠` `0`을 사전 조건 안에 둘 수도 있습니다.

```coq (links := 57)
Parameter triple_div' : ∀ n₁ n₂,
  triple (val_div n₁ n₂)
    \[n₂ ≠ 0]
    (fun r ⇒ \[r = val_int (Z.quot n₁ n₂)]).
```

두 표현 방식은 동치입니다. 먼저 `triple_div`를 사용해 `triple_div'`을 증명해 봅시다.

```coq (links := 58)
Lemma triple_div'_from_triple_div : ∀ n₁ n₂,
  triple (val_div n₁ n₂)
    \[n₂ ≠ 0]
    (fun r ⇒ \[r = val_int (Z.quot n₁ n₂)]).
Proof using.
  intros. applys triple_hpure'. applys triple_div.
Qed.
```

### 연습문제: 별 2개, 표준, 특히 유용 (triple\_div\_from\_triple\_div')
%%%
tag := "Rules-lab235"
number := false
%%%

`triple_div'`을 사용해 `triple_div`를 증명하세요.

```coq (links := 59)
Lemma triple_div_from_triple_div' : ∀ n₁ n₂,
  n₂ ≠ 0 →
  triple (val_div n₁ n₂)
    \[]
    (fun r ⇒ \[r = val_int (Z.quot n₁ n₂)]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

순수 사전 조건을 삼중쌍 밖에 두면 명세를 활용하기가 조금 더 편리해집니다. 이런 이유로 우리는 사전 조건에 힙에 할당된 자료 구조에 대한 기술만 담는 스타일을 채택합니다.

```coq (links := 60)
End DivSpec.
```

## 결과 값을 위한 또 다른 명세 스타일
%%%
tag := "Rules-lab236"
number := false
%%%

```coq (links := 61)
Module MatchStyle.
```

함수 `ref`에 대한 명세를 떠올려 봅시다.

```coq (links := 62)
Parameter triple_ref : ∀ v,
  triple (val_ref v)
    \[]
    (fun r ⇒ \∃ p, \[r = val_loc p] \* p ~~> v).
```

이 명세의 사후 조건은 존재 양화사 대신 패턴 매칭 구문을 사용해 동치인 형태로 진술할 수도 있습니다.

```coq (links := 63)
Parameter triple_ref' : ∀ v,
  triple (val_ref v)
    \[]
    (fun r ⇒ match r with
              | val_loc p ⇒ (p ~~> v)
              | _ ⇒ \[False]
              end).
```

하지만 패턴 매칭을 쓴 표현은 읽기 어렵고, 실제로 다루기에도 꽤 번거로울 것입니다.

```coq (links := 64)
End MatchStyle.
```

### `factorec`의 증명
%%%
tag := "Rules-lab237"
number := false
%%%

이 절에서는 재귀 함수를 손으로 증명하는 과정을 보여 줍니다.

```coq (links := 65)
Module ExamplePrograms2.
Export ProgramSyntax.
Import Basic.Facto.
```

이 절에서는 앞 장에서 확립한 따름정리 `triple_hpure'`이 유용할 수 있습니다.

```coq (links := 66)
Parameter triple_hpure' : ∀ t (P:Prop) Q,
  (P → triple t \[] Q) →
  triple t \[P] Q.
```

{ref "Basic"}[Basic] 장에서 본 함수 `repeat_incr`를 떠올려 봅시다.

```ocaml
let rec factorec n =
  if n ≤ 1 then 1 else n * factorec (n-1)
```

```coq (links := 67)
Definition factorec : val :=
  <{ fix 'f 'n ⇒
       let 'b = ('n ≤ 1) in
       if 'b
         then 1
         else let 'x = 'n - 1 in
              let 'y = 'f 'x in
              'n * 'y }>.
```

#### 연습문제: 별 4개, 표준, 특히 유용 (triple\_factorec)
%%%
tag := "Rules-lab238"
number := false
%%%

함수 `factorec`을 검증하세요. 힌트: 재귀 함수에 대해 추론하려면 `triple_app_fix`를 활용하세요. `triple_hpure`의 따름정리인 `triple_hpure'`을 사용하세요. 관련된 기본 연산의 동작에 대해 추론하려면 `triple_le`, `triple_sub`, `triple_mul`을 활용하세요. 조건문에 대해 추론하려면 `applys` `triple_if.` `case_if` `as` `C.`를 활용하세요. 또는 `triple_if_case`를 사용한다면, 예를 들어 식 `isTrue` `(m` `≤` `1))` `=` `true`를 단순화하기 위해 택틱 `rew_bool_eq` `in` `*`를 사용해야 합니다.

```coq (links := 68)
Lemma triple_factorec : ∀ n,
  n ≥ 0 →
  triple (factorec n)
    \[]
    (fun r ⇒ \[r = facto n]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 69)
End ExamplePrograms2.
```

## 역사적 배경
%%%
tag := "Rules-lab239"
number := false
%%%

{anchorRef "Bib-Gordon-1989"}[\[Gordon 1989\]]는 HOL 도구를 사용해 증명 보조기에서 호어 논리를 처음으로 기계화했습니다. Gordon의 선구적인 작업 뒤로 다양한 프로그래밍 언어를 대상으로 하는 호어 논리의 형식화가 수없이 이어졌습니다.

분리 논리의 최초 표현(1999-2001)은 종이 위에 적은 규칙들의 집합으로 이루어져 있습니다. 이 규칙들은 증명 보조기에서 형식적으로 기술되지 않았습니다. 그럼에도 몇 년 뒤에는 분리 논리를 기계화한 표현이 등장했습니다.

{anchorRef "Bib-Yu_2c_-Hamid_2c__and_Shao_2003"}[\[Yu, Hamid, and Shao 2003\]]은 어셈블리 수준 코드를 Rocq에서 검증하기 위한 CAP 프레임워크를 제시합니다. 이 프레임워크는 분리 논리 스타일의 명세를 활용하며, 분리 논리곱 연산자를 사용하는 리스트와 리스트 세그먼트 술어를 포함합니다.

이와 나란히 Nipkow의 지도를 받은 {anchorRef "Bib-Weber-2004"}[\[Weber 2004\]]는 Isabelle/HOL 도구를 사용해 while 언어에 대한 분리 논리 규칙을 처음으로 기계화했습니다. 그의 표현은 종이 위에 적은 원래의 표현과 꽤 가깝습니다.

다양한 언어(어셈블리, C, core-Java, ML 등)를 대상으로 다양한 도구(Isabelle/HOL, Coq/Rocq, PVS, HOL4, HOL)를 사용하는 분리 논리의 기계화된 표현이 수없이 많습니다. 자세한 목록은 {ref "Preface"}[Preface]에서 링크된 동반 노트의 마지막 장을 참고하세요.

```coq
(* 2026-08-24 10:09 *)
```
