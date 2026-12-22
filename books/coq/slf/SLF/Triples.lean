import VersoManual
import SFVerso
import SLF.Triples.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Triples: 구조 추론 규칙" =>
%%%
tag := "Triples"
file := "Triples"
number := false
%%%

```coq
Set Implicit Arguments.
```

`LibSepReference.v` 파일에 담긴 정의는 `Hprop.v`와 `Himpl.v`의 정의와 본질적으로 같지만, 중요한 차이가 하나 있습니다. `LibSepReference`는 분리 논리 연산자의 정의를 불투명하게 만듭니다. 이 장과 이후의 장들은 `Hprop.v`와 `Himpl.v` 대신 `LibSepReference.v`를 임포트합니다.

그 결과 이제는 `hstar`, `hpure` 등의 정의를 펼칠 수 없습니다. 추론하려면 그 대신 `hstar_intro`와 `hstar_elim` 같은 도입 보조정리와 제거 보조정리를 사용해야 합니다. 이 보조정리들은 추상화를 강제하여, 증명이 분리 논리를 구성하는 데 쓰인 정의를 구체적으로 어떻게 골랐는지에 의존하지 않도록 보장합니다. 예를 들어 `\[P]`가 내부적으로 `fun` `h` `⇒` `h` `=` `empty` `∧` `P`로 구현되었는지, 아니면 `\∃` `(p:P),` `\[]`로 구현되었는지에 의존해서는 안 됩니다.

```coq (links := 1)
From SLF Require Export LibSepReference.
From SLF Require Basic.
```

# 첫 번째 훑어보기
%%%
tag := "Triples-lab155"
file := "First-Pass"
number := false
%%%

{ref "Hprop"}[Hprop] 장에서는 타입이 `hprop`인 힙 술어와, 그 위의 여러 연산자 `\[]`, `\[P]`, `p` `~~>` `v`, `H₁` `\*` `H₂`, `Q₁` `\*+` `H₂`, `\∃` `x,` `H`를 형식화했습니다. {ref "Himpl"}[Himpl] 장에서는 힙 함축 관계 `H₁` `==>` `H₂`와 `Q₁` `===>` `Q₂`를 형식화했습니다. 이 장과 다음 장의 목표는 `triple` `t` `H` `Q`로 적는 삼중쌍의 정의와 분리 논리의 추론 규칙을 형식화하는 것입니다.

더 정확히 말하면, 이 장은 삼중쌍의 정의와 "구조 규칙"의 증명에 초점을 맞춥니다. 구조 규칙은 특히 `xpull`과 `xapp` 택틱을 구현하는 데 꼭 필요합니다. 구조 규칙에는 분리 논리의 핵심인 "프레임 규칙"과 함께, 호어 논리에서와 비슷한 진술을 갖는 "귀결 규칙" 및 두 가지 "추출 규칙"이 포함됩니다. 항의 구성 요소별 추론 규칙은 다음 장({ref "Rules"}[Rules])에서 다룹니다.

이 장은 예제에 사용하는 프로그래밍 언어의 구문과 의미론을 형식화하는 것으로 시작합니다. 의미론은 "옴니 큰 걸음 의미론(omni-big-step semantics)"이라 부르는 큰 걸음 의미론의 변형을 써서 공리화합니다. 이런 방식의 표현은 비결정적 프로그래밍 언어에서 안전성과 종료를 포착하는 데 잘 맞습니다. 장의 끝부분에서는 옴니 큰 걸음 의미론을 표준적인 작은 걸음 의미론과 형식적으로 어떻게 연관 지을 수 있는지 설명합니다.

이 장에서는 증명을 간결하게 쓰기 위해 TLC 택틱 몇 가지를 추가로 활용합니다. `applys`는 `eapply`의 강화판으로, 보조정리나 가설 하나와 그 뒤에 오는 임의 개수의 인자를 받아 그 인자들을 처음 맞는 자리부터 보조정리에 넘겨준다는 것을 {ref "Himpl"}[Himpl] 장에서 보았음을 떠올려 봅시다. 예를 들어 `applys` `L` `x` `y`는 밑줄 기호를 적절한 개수만큼 넣은 `eapply` `(L` `_` `_` `..` `_` `x` `_` `_` `..` `_` `_` `y` `_` `_` `..)`와 동치입니다.

마찬가지로 `lets`, `forwards`, `specializes` 택틱을 써서 보조정리나 기존 가설을 인스턴스화할 수 있습니다.

* `lets` `H:` `L` `x` `y`는 `H`라는 이름의 가설을 도입하는데, 그 진술은 보조정리 `L`을 인자 `x`와 `y`로 특수화한 것입니다. 이는 밑줄 기호를 적절한 개수만큼 넣은 `generalize` `(L` `_` `_` `..` `_` `x` `_` `_` `..` `_` `_` `y);` `intros` `H`와 동치입니다.

* `forwards` `H:` `L` `x` `y`는 `lets`와 아주 비슷하지만, `L`의 모든 인자를 인스턴스화하려 한다는 점이 다릅니다. 이는 `generalize` `(L` `_` `_` `..` `_` `x` `_` `_` `..` `_` `_` `y` `_` `_` `..` `_` `_);` `intros` `H`와 동치입니다.

* `specializes` `H` `x` `y`는 기존 가설 `H`를 그 자리에서 특수화합니다. 이는 `lets` `H₂:` `H` `x` `y;` `clear` `H;` `rename` `H₂` `into` `H`와 동치입니다.

증명과 해답 곳곳에서 이 택틱들을 자주 보게 될 것입니다. 하지만 연습문제를 푸는 데 이 택틱들을 꼭 써야 하는 것은 아닙니다.

## 프로그래밍 언어 구문의 형식화
%%%
tag := "Triples-lab156"
number := false
%%%

이제부터 프로그래밍 언어 구문의 형식화를 소개합니다. 이 내용은 `LibSepReference` 파일 내용의 상당 부분에 해당합니다. 이 파일의 뒷부분에서는 `LibSepReference`의 정의를 참조하려 하는데, 그래야 분리 논리 연산자의 구성 전체를 복사해 붙여 넣지 않아도 되기 때문입니다. 이 연산자들은 `heap` 타입에 의존하고, 따라서 프로그램 값에 대응하는 `val` 타입에도 의존합니다. 그래서 아래에 제시하는 구문 정의는 모듈 안에 감싸 둡니다.

```coq (links := 2)
Module Syntax.
```

### 값과 항
%%%
tag := "Triples-lab157"
number := false
%%%

예제 프로그래밍 언어의 구문은 _추상 구문 트리_로 기술합니다. 이 표현은 닫힌 값(즉, 안에 자유 변수가 없는 값)과 항을 구분합니다. 이렇게 하면 치환 함수의 정의와 평가가 단순해집니다. 실제로 값은 언제나 닫혀 있으므로 치환 함수는 값 안으로 들어갈 필요가 전혀 없습니다.

값의 문법에는 유닛 값, 불리언, 정수, 위치, 함수, 재귀 함수, 기본 연산이 포함됩니다. 예를 들어 `val_int` `3`은 정수 값 `3`을 나타내고, `val_fun` `x` `t`는 함수 `fun` `x` `⇒` `t`를 나타내며, `val_fix` `f` `x` `t`는 함수 `fix` `f` `x` `⇒` `t`를 나타냅니다. 이 마지막 함수는 OCaml 구문으로 `let` `rec` `f` `x` `=` `t` `in` `f`라고 씁니다.

간결함을 위해 기본 연산은 몇 개만 포함합니다. 가변 상태를 다루는 `val_ref`, `val_get`, `val_set`, `val_free`, 간단한 산술 연산을 보여 주는 `val_add`, 부분 연산을 보여 주는 `val_div`, 그리고 비결정성을 보여 주는 `val_rand`입니다.

```coq (links := 3)
Inductive val : Type :=
  | val_unit : val
  | val_bool : bool → val
  | val_int : int → val
  | val_loc : loc → val
  | val_fun : var → trm → val
  | val_fix : var → var → trm → val
  | val_ref : val
  | val_get : val
  | val_set : val
  | val_free : val
  | val_add : val
  | val_div : val
  | val_rand : val
```

항의 문법에는 값, 변수, 함수 정의, 재귀 함수 정의, 함수 적용, 순차, let 바인딩, 조건문이 포함됩니다.

```coq (links := 4)
with trm : Type :=
  | trm_val : val → trm
  | trm_var : var → trm
  | trm_fun : var → trm → trm
  | trm_fix : var → var → trm → trm
  | trm_app : trm → trm → trm
  | trm_seq : trm → trm → trm
  | trm_let : var → trm → trm → trm
  | trm_if : trm → trm → trm → trm.
```

`trm_fun`과 `trm_fix`는 자유 변수를 가질 수 있는 함수를 나타내며, 닫힌 값을 나타내는 `val_fun`, `val_fix`와는 다르다는 점에 유의하세요. 좀 더 구체적으로, 항 `trm_fun` `x` `t`에서 항 `t`는 변수 `x`를 참조할 수도 있고 다른 자유 변수를 참조할 수도 있습니다. 반면 항 `val_fun` `x` `t`에서 `t`가 가질 수 있는 자유 변수는 `x`뿐입니다.

아래에서 `trm_fun` `x` `t`가 빈 문맥에서 `val_fun` `x` `t`로 축약된다고 말하는 평가 규칙을 보게 될 것입니다. 마찬가지로 `trm_fix` `f` `x` `t`는 빈 문맥에서 `val_fix` `f` `x` `t`로 축약됩니다.

높은 수준에서 보면, 항 `val_fun` `x` `t`는 항 `trm_fun` `x` `t`에 이 항 `trm_fun` `x` `t`가 닫힌 항이라는 증명을 덧붙인 것으로 생각할 수 있습니다. 따라서 우리가 다루는 구문에는 "값이 닫혀 있다는 증명"이 내장되어 있는 셈입니다. 이런 표현 덕분에 곧이어 소개할 치환 함수 `subst`는 값 안으로 재귀해 들어갈 필요가 없습니다. 게다가 특정 항이 닫혀 있다는 증명을 직접 다룰 일도 전혀 없습니다.

인자가 여러 개인 함수는 중첩된 함수(커링된 함수)로 인코딩합니다. 예를 들어 `Basic` 장과 `Repr` 장에서 최상위 함수를 정의할 때 쓴 구문 `fun` `x₁` `x₂` `x₃` `⇒` `t`는 `val_fun` `x₁` `(trm_fun` `x₂` `(trm_fun` `x₃` `t))`로 인코딩됩니다. 바깥쪽 생성자는 함수 전체가 닫힌 값이라고 단언하는 반면, 안쪽 함수들은 항이라는 점을 눈여겨보세요. 특히 `t`는 `x₁`과 `x₂`를 참조할 수 있는데, 이들은 항 `trm_fun` `x₃` `t`의 입장에서는 자유 변수입니다.

마찬가지로 닫힌 재귀 함수 `fix` `f` `x₁` `x₂` `x₃` `⇒` `t`는 `val_fix` `f` `x₁` `(trm_fun` `x₂` `(trm_fun` `x₃` `t))`로 인코딩됩니다. 여기서는 가장 바깥쪽 함수만 재귀적입니다(그리고 닫혀 있습니다).

이 과정의 나머지 부분에서는 인자가 하나인 함수에 집중합니다. n항 함수를 다루는 방법은 아직 공개되지 않은 장의 주제입니다.

### 상태
%%%
tag := "Triples-lab158"
number := false
%%%

우리가 다루는 언어는 명령형이며, 상태를 다루는 기본 함수들을 갖추고 있습니다. 따라서 평가 규칙의 진술에는 메모리 상태가 등장합니다.

{ref "Hprop"}[Hprop] 장에서 상태를 위치에서 값으로 가는 유한 맵으로 표현했음을 떠올려 봅시다. 유한 맵은 `fmap` 타입으로 나타냅니다. 유한 맵을 구성하는 세부 사항은 `LibSepFmap.v` 파일에서 찾아볼 수 있습니다. (이 구성은 의존 쌍을 활용해 유한 맵 타입을 실현하므로 이 과정의 범위를 벗어납니다.)

```coq (links := 5)
Definition heap : Type := fmap loc val.
```

유한 맵의 내부 표현과 관련된 기술적인 이유로, 상태에서 값을 읽을 수 있으려면 값의 문법에 원소가 존재함(inhabited)을 보여야 합니다. 이 성질은 다음 명령으로 표현하는데, 그 세부 사항은 이 장의 나머지를 이해하는 데 중요하지 않습니다.

```coq (links := 6)
Global Instance Inhab_val : Inhab val.
Proof using. apply (Inhab_of_val val_unit). Qed.
```

### 치환
%%%
tag := "Triples-lab159"
number := false
%%%

프로그램 함수의 평가 의미론은 치환 함수 `subst` `y` `w` `t`를 써서 기술합니다. 이 함수는 항 `t` 안에 나타나는 변수 `y`를 모두 값 `w`로 바꿉니다.

우리 언어는 닫힌 값만 다루므로, 치환 함수는 값에 대해서는 언제나 항등 함수입니다. 다시 말해 `subst` `y` `w` `(trm_val` `v)` `=` `(trm_val` `v)`로 정의합니다.

치환은 변수에 도달하면 두 변수를 비교합니다. 이를 위해 비교 함수 `var_eq` `x` `y`를 활용하는데, 이 함수는 `x`와 `y`가 같은 변수를 나타내는지를 알려 주는 불리언 값을 돌려줍니다.

이 소절의 나머지 부분에서는 치환 함수 `subst`의 구현을 설명합니다. 이 연산은 그 밖의 모든 언어 구성 요소를 구조적으로 순회합니다. 바인더를 지날 때는 "변수 포획"을 피하도록 주의를 기울입니다. 즉 `subst` `y` `w` `t`는 속박된 이름이 `y`와 같은 바인더의 스코프 아래로는 재귀해 들어가지 않습니다. 예를 들어 `subst` `y` `w` `(trm_let` `x` `t₁` `t₂)`의 결과는 `trm_let` `x` `(subst` `y` `w` `t₁)` `(if` `var_eq` `x` `y` `then` `t₂` `else` `(subst` `y` `w` `t₂))`입니다.

`subst`의 정의에 등장하는 보조 함수 `if_y_eq`는 변수 포획을 막는 데 필요한 비교를 한데 모으는 데 도움이 됩니다.

```coq (links := 7)
Fixpoint subst (y:var) (w:val) (t:trm) : trm :=
  let aux t := subst y w t in
  let if_y_eq x t₁ t₂ := if var_eq x y then t₁ else t₂ in
  match t with
  | trm_val v ⇒ trm_val v
  | trm_var x ⇒ if_y_eq x (trm_val w) t
  | trm_fun x t₁ ⇒ trm_fun x (if_y_eq x t₁ (aux t₁))
  | trm_fix f x t₁ ⇒ trm_fix f x (if_y_eq f t₁ (if_y_eq x t₁ (aux t₁)))
  | trm_app t₁ t₂ ⇒ trm_app (aux t₁) (aux t₂)
  | trm_seq t₁ t₂ ⇒ trm_seq  (aux t₁) (aux t₂)
  | trm_let x t₁ t₂ ⇒ trm_let x (aux t₁) (if_y_eq x t₂ (aux t₂))
  | trm_if t₀ t₁ t₂ ⇒ trm_if (aux t₀) (aux t₁) (aux t₂)
  end.
```

### 암묵적 타입과 강제 변환
%%%
tag := "Triples-lab160"
number := false
%%%

아래 평가 규칙을 읽기 쉽게 하려고 Rocq의 _암묵적 타입(implicit types)_과 _강제 변환(coercion)_을 활용합니다.

먼저 Implicit Types 선언을 몇 개 둡니다. 예를 들어 첫 번째 명령은 이름이 문자 'b'로 시작하는 변수가 기본적으로 `bool` 타입임을 나타냅니다.

```coq (links := 8)
Implicit Types b : bool.
Implicit Types v r : val.
Implicit Types t : trm.
```

다음으로 강제 변환들을 둡니다. 강제 변환은 암묵적인 함수 호출에 해당하며, 진술을 더 간결하게 만드는 것이 목적입니다. 예를 들어 `val_loc`을 강제 변환으로 선언해 두면, `val` 타입의 식이 와야 할 자리에서 `loc` 타입의 위치 `p`를 값 `val_loc` `p`로 볼 수 있습니다. 마찬가지로 불리언 `b`는 값 `val_bool` `b`로, 정수 `n`은 값 `val_int` `n`으로 볼 수 있습니다.

```coq (links := 9)
Coercion val_loc : loc >-> val.
Coercion val_bool : bool >-> val.
Coercion val_int : Z >-> val.
```

생성자 `trm_val`도 강제 변환으로 선언합니다. 그래서 항이 와야 할 자리에 `trm_val` `v`라고 쓰는 대신 그냥 `v`라고 쓸 수 있습니다.

```coq (links := 10)
Coercion trm_val : val >-> trm.
```

생성자 `trm_app`은 "Funclass" 강제 변환으로 선언합니다. 이 작은 마법 덕분에 `trm_app` `t₁` `t₂`를 줄여서 `t₁` `t₂`라고 쓸 수 있습니다. `trm_app`을 `trm` 타입의 "Funclass" 강제 변환으로 지정한다는 것은, `trm` 타입의 항 `t₁`이 함수처럼 인자에 적용되면 `t₁`을 `trm_app` `t₁`로 해석해야 한다는 뜻입니다.

```coq (links := 11)
Coercion trm_app : trm >-> Funclass.
```

`trm_app`에 대한 "Funclass" 강제 변환은 반복해서 적용될 수 있습니다. Rocq는 식 `t₁` `t₂` `t₃`를 `(t₁` `t₂)` `t₃`로 파싱합니다. 첫 번째 적용 `t₁` `t₂`는 `trm_app` `t₁` `t₂`로 해석됩니다. 그 자체로 `trm` 타입을 갖는 이 식이 `t₃`에 적용됩니다. 따라서 `t₁` `t₂` `t₃`는 `trm_app` `(trm_app` `t₁` `t₂)` `t₃`로 해석됩니다.

### LibSepReference에서 정의 불러오기
%%%
tag := "Triples-lab161"
number := false
%%%

앞서 밝힌 대로, 증명은 위의 정의가 아니라 `LibSepReference.v`의 정의를 기준으로 수행합니다.

구체적으로는 `Syntax` 모듈의 스코프를 닫고, `LibSepReference`의 정의들의 스코프로 다시 들어갑니다.

```coq (links := 12)
End Syntax.

Implicit Types f : var.
Implicit Types b : bool.
Implicit Types p : loc.
Implicit Types n : int.
Implicit Types v w r : val.
Implicit Types t : trm.
Implicit Types h s : heap.
Implicit Types H : hprop.
```

## 프로그래밍 언어 의미론의 형식화
%%%
tag := "Triples-lab162"
number := false
%%%

### 표준 큰 걸음 의미론
%%%
tag := "Triples-lab163"
number := false
%%%

이제 언어의 형식 의미론을 제시할 준비가 되었습니다. 먼저 `big` `s` `t` `s'` `v`로 적는 큰 걸음 평가 판단을 제시합니다. 이 판단은 상태 `s`에서 시작한 항 `t`의 평가가 상태 `s'`에서 종료하고 출력 값 `v`를 낸다고 단언합니다.

단순하게 하기 위해 항이 "A-정규형"이라고 가정합니다. 즉 적용과 조건문의 인자는 변수와 값으로 제한됩니다. 이런 조건이 표현력을 제한하지는 않지만, 평가 규칙의 진술은 단순해집니다.

예를 들어 소스 프로그램에 조건문 `trm_if` `t₀` `t₁` `t₂`가 있다면, `t₀`는 변수이거나 값이어야 합니다. `trm_if` `t₀` `t₁` `t₂`는 언제나 `let` `x` `=` `t₀` `in` `if` `x` `then` `t₁` `else` `t₂`로 인코딩할 수 있으므로 이는 실질적인 제약이 아닙니다.

큰 걸음 판단은 다음과 같이 귀납적으로 정의됩니다. 관례상 `s`는 메모리 상태 전체를 나타내고, `h`는 전체 상태의 일부분에 해당할 수 있는 상태 조각을 나타냅니다.

```coq (links := 13)
Inductive big : heap → trm → heap → val → Prop :=
```

1\. 값과 함수 정의에 대한 `big`

값은 자기 자신으로 평가됩니다. 항 함수는 값 함수로 평가됩니다. 재귀 함수도 마찬가지입니다.

```coq (links := 14)
  | big_val : ∀ s v,
      big s (trm_val v) s v
  | big_fun : ∀ s x t₁,
      big s (trm_fun x t₁) s (val_fun x t₁)
  | big_fix : ∀ s f x t₁,
      big s (trm_fix f x t₁) s (val_fix f x t₁)
```

2\. 함수 적용에 대한 `big`

베타 축약 규칙은 `(val_fun` `x` `t₁)` `v₂`가 `subst` `x` `v₂` `t₁`와 같은 결과로 평가된다고 단언합니다. 마찬가지로 `(val_fix` `f` `x` `t₁)` `v₂`는 `subst` `x` `v₂` `(subst` `f` `v₁` `t₁)`로 평가되는데, 여기서 `v₁`은 재귀 함수 자신, 즉 `val_fix` `f` `x` `t₁`을 나타냅니다.

```coq (links := 15)
  | big_app_fun : ∀ s₁ s₂ v₁ v₂ x t₁ v,
      v₁ = val_fun x t₁ →
      big s₁ (subst x v₂ t₁) s₂ v →
      big s₁ (trm_app v₁ v₂) s₂ v
  | big_app_fix : ∀ s₁ s₂ v₁ v₂ f x t₁ v,
      v₁ = val_fix f x t₁ →
      big s₁ (subst x v₂ (subst f v₁ t₁)) s₂ v →
      big s₁ (trm_app v₁ v₂) s₂ v
```

3\. 구조적 구성 요소에 대한 `big`

순차 `trm_seq` `t₁` `t₂`는 먼저 `t₁`을 평가하여 상태를 `s₁`에서 `s₂`로 바꾸고, 그다음 `t₁`의 결과를 버린 뒤 `t₂`를 평가하여 상태를 `s₂`에서 `s₃`로 바꿉니다.

let 바인딩 `trm_let` `x` `t₁` `t₂`도 비슷하지만, `t₂` 안의 변수 `x`가 `t₁`의 결과로 치환된다는 점이 다릅니다.

```coq (links := 16)
  | big_seq : ∀ s₁ s₂ s₃ t₁ t₂ v₁ v,
      big s₁ t₁ s₂ v₁ →
      big s₂ t₂ s₃ v →
      big s₁ (trm_seq t₁ t₂) s₃ v
  | big_let : ∀ s₁ s₂ s₃ x t₁ t₂ v₁ r,
      big s₁ t₁ s₂ v₁ →
      big s₂ (subst x v₁ t₂) s₃ r →
      big s₁ (trm_let x t₁ t₂) s₃ r
```

4\. 조건문에 대한 `big`

소스 프로그램의 조건문은 `if` `t₀` `then` `t₁` `else` `t₂` 꼴이고, `t₀`는 변수이거나 값이라고 가정합니다. `t₀`가 변수라면, 그것이 평가 위치에 도달할 무렵에는 이미 값으로 치환되어 있어야 합니다. 따라서 평가 규칙은 `if` `v₀` `then` `t₁` `else` `t₂` 꼴만 고려합니다. 값 `v₀`은 불리언 값이어야 하며, 그렇지 않으면 평가가 막힙니다.

항 `trm_if` `(val_bool` `true)` `t₁` `t₂`는 `t₁`처럼 동작하고, 항 `trm_if` `(val_bool` `false)` `t₁` `t₂`는 `t₂`처럼 동작합니다. 이 동작은 Rocq의 "if" 구성자를 활용해 두 경우를 하나로 묶은 단일 규칙으로 기술합니다.

```coq (links := 17)
  | big_if : ∀ s₁ s₂ b v t₁ t₂,
      big s₁ (if b then t₁ else t₂) s₂ v →
      big s₁ (trm_if (val_bool b) t₁ t₂) s₂ v
```

5\. 상태가 없는 기본 연산에 대한 `big`

비슷한 이유로, 기본 함수를 적용했을 때의 동작도 인자가 값인 경우에 대해서만 기술하면 됩니다.

산술 연산은 정수 인자를 기대합니다. `val_int` `n₁`과 `val_int` `n₂`를 더하면 `val_int` `(n₁` `+` `n₂)`가 나옵니다.

나눗셈 연산은 같은 인자에 대해, 제수 `n₂`가 0이 아니라는 가정 아래 몫 `n₁` `/` `n₂`을 냅니다. 다시 말해 프로그램이 0으로 나누기를 수행하면 그 프로그램은 `big` 판단을 만족할 수 없습니다.

난수 생성기 `val_rand` `n`은 `0` 이상 `n` 미만 범위의 정수 `n₁`을 냅니다.

```coq (links := 18)
  | big_add : ∀ s n₁ n₂,
      big s (val_add (val_int n₁) (val_int n₂)) s (val_int (n₁ + n₂))
  | big_div : ∀ s n₁ n₂,
      n₂ ≠ 0 →
      big s (val_div (val_int n₁) (val_int n₂)) s (val_int (Z.quot n₁ n₂))
  | big_rand : ∀ s n n₁,
      0 ≤ n₁ < n →
      big s (val_rand (val_int n)) s (val_int n₁)
```

6\. 메모리에 대한 기본 연산에 대한 `big`

항 `val_ref` `v`는 내용이 `v`인 새 셀을 할당하고 새 셀의 위치 `p`를 반환합니다. 이 위치는 이전에 저장소 `s`의 정의역에 있지 않았어야 합니다.

항 `val_get` `(val_loc` `p)`는 저장소 `s`에서 위치 `p`에 있는 값을 읽습니다. 이 위치는 저장소에서 어떤 값에 바인딩되어 있어야 하며, 그렇지 않으면 평가가 막힙니다.

항 `val_set` `(val_loc` `p)` `v`는 저장소 `s`에 바인딩되어 있다고 가정한 위치 `p`에서 저장소를 갱신합니다. 이 연산은 저장소를 수정하고 유닛 값을 반환합니다.

항 `val_free` `(val_loc` `p)`는 위치 `p`의 셀을 해제합니다.

```coq (links := 19)
  | big_ref : ∀ s v p,
      ¬ Fmap.indom s p →
      big s (val_ref v) (Fmap.update s p v) (val_loc p)
  | big_get : ∀ s p,
      Fmap.indom s p →
      big s (val_get (val_loc p)) s (Fmap.read s p)
  | big_set : ∀ s p v,
      Fmap.indom s p →
      big s (val_set (val_loc p) v) (Fmap.update s p v) val_unit
  | big_free : ∀ s p,
      Fmap.indom s p →
      big s (val_free (val_loc p)) (Fmap.remove s p) val_unit.
```

### 옴니 큰 걸음 의미론
%%%
tag := "Triples-lab164"
number := false
%%%

`triple` `t` `H` `Q` 꼴의 삼중쌍은 다음 성질을 포착하려는 것입니다. 사전 조건 `H`를 만족하는 임의의 입력 상태 `s`에 대해, 초기 구성 `(s,t)`에서 시작하는 프로그램의 가능한 모든 실행은 종료하며 사후 조건 `Q`를 만족하는 최종 구성에 도달합니다.

그런데 표준 큰 걸음 판단 `big` `s` `t` `s'` `v`는 가능한 실행 중 _하나_만을 기술합니다. 이 판단으로는 "어떤 특정한 실행이 종료한다면 그 실행은 `Q`를 만족하는 최종 구성에 도달한다"는 성질은 포착할 수 있습니다. 하지만 "가능한 모든 실행이 종료한다"는 성질은 포착하지 못합니다.

옴니 큰 걸음 판단은 표준 큰 걸음 판단을 일반화하여 가능한 모든 실행의 성질을 포착할 수 있게 한 것입니다. 이 판단은 `eval` `s` `t` `Q` 꼴이며, 여기서 `Q`는 최종 구성의 집합을 나타냅니다. 이 판단은 구성 `(s,t)`에서 시작하는 가능한 모든 실행이 안전하게 종료하고 집합 `Q`에 속하는 최종 구성에 도달한다는 사실을 포착합니다. `Q`는 값과 상태로 이루어진 쌍의 집합이라고 생각할 수 있습니다. 같은 말이지만 `Q`를 `val→heap→Prop` 타입의 사후 조건으로 생각할 수도 있습니다.

```coq (links := 20)
Implicit Types Q : val→heap→Prop.
```

아래의 귀납적 정의는 옴니 큰 걸음 판단을 정의합니다. 이 판단은 `eval` `s` `t` `Q` 꼴이며, 여기서 `Q`는 사후 조건입니다. 표준 큰 걸음에서 옴니 큰 걸음으로의 일반화는 규칙적인 패턴을 따르는데, 규칙들을 하나씩 살펴보다 보면 그 패턴이 드러날 것입니다.

```coq (links := 21)
Inductive eval : heap → trm → (val→heap→Prop) → Prop :=
```

1\. 값과 함수 정의에 대한 `eval`

판단 `eval` `s` `v` `Q`는 상태 `s`에서 값 `v`가 사후 조건 `Q`를 만족한다고 단언합니다. 따라서 이 판단을 유도하기 위한 전제는 `Q` `v` `s`가 성립해야 한다는 것입니다.

```coq (links := 22)
  | eval_val : ∀ s v Q,
      Q v s →
      eval s (trm_val v) Q
  | eval_fun : ∀ s x t₁ Q,
      Q (val_fun x t₁) s →
      eval s (trm_fun x t₁) Q
  | eval_fix : ∀ s f x t₁ Q,
      Q (val_fix f x t₁) s →
      eval s (trm_fix f x t₁) Q
```

2\. 함수 적용에 대한 `eval`

`val_fun` `x` `t₁` 꼴의 함수 `v₁`을 생각해 봅시다. 치환된 항 `subst` `x` `v₂` `t₁`가 사후 조건 `Q`로 종료한다면 항 `trm_app` `v₁` `v₂`도 사후 조건 `Q`로 종료합니다. 따라서 `eval` `s₁` `(trm_app` `v₁` `v₂)` `Q`를 증명하려면 `eval` `s₁` `(subst` `x` `v₂` `t₁)` `Q`를 보여야 합니다.

```coq (links := 23)
  | eval_app_fun : ∀ s₁ v₁ v₂ x t₁ Q,
      v₁ = val_fun x t₁ →
      eval s₁ (subst x v₂ t₁) Q →
      eval s₁ (trm_app v₁ v₂) Q
  | eval_app_fix : ∀ s v₁ v₂ f x t₁ Q,
      v₁ = val_fix f x t₁ →
      eval s (subst x v₂ (subst f v₁ t₁)) Q →
      eval s (trm_app v₁ v₂) Q
```

3\. 순차 실행에 대한 `eval`

상태 `s`에서의 순차 `trm_seq` `t₁` `t₂`를 생각해 봅시다. 이 구성이 사후 조건 `Q`로 종료하려면 무엇이 필요할까요? 먼저 `s`에서 `t₁`의 평가가 종료해야 합니다. `Q₁`을 `(s,t₁)`의 실행에서 나올 수 있는 결과들의 집합(의 과대 근사)이라고 합시다. 그러면 순차 `trm_seq` `t₁` `t₂`가 `Q`로 종료함을 증명하려면, `Q₁`을 만족하는 임의의 중간 상태 `s₂`에 대해 `t₂`의 평가가 사후 조건 `Q`로 종료함을 보여야 합니다.

let 바인딩의 경우도 비슷하며, 치환이 하나 더 있을 뿐입니다.

```coq (links := 24)
  | eval_seq : ∀ Q₁ s t₁ t₂ Q,
      eval s t₁ Q₁ →
      (∀ v₁ s₂, Q₁ v₁ s₂ → eval s₂ t₂ Q) →
      eval s (trm_seq t₁ t₂) Q
  | eval_let : ∀ Q₁ s x t₁ t₂ Q,
      eval s t₁ Q₁ →
      (∀ v₁ s₂, Q₁ v₁ s₂ → eval s₂ (subst x v₁ t₂) Q) →
      eval s (trm_let x t₁ t₂) Q
```

4\. 조건문에 대한 `eval`

항 `(trm_if` `(val_bool` `b)` `t₁` `t₂)`는 `b`가 `true`일 때는 항 `t₁`과, `b`가 false일 때는 항 `t₂`와 같은 동작을 보입니다.

```coq (links := 25)
  | eval_if : ∀ s (b:bool) t₁ t₂ Q,
      eval s (if b then t₁ else t₂) Q →
      eval s (trm_if (val_bool b) t₁ t₂) Q
```

5\. 상태가 없는 기본 연산에 대한 `eval`

판단 `eval` `s` `(val_add` `n₁` `n₂)` `Q`는 상태 `s`와 덧셈 연산이 낸 값 `n₁+n₂`의 쌍이 사후 조건 `Q`를 만족한다고 단언합니다. 따라서 전제는 `Q` `(val_int` `(n₁` `+` `n₂))` `s`입니다.

비결정적 구성 요소는 더 흥미롭습니다. 규칙 `eval_rand`는 상태 `s`에서 평가한 항 `val_rand` `n`이 `Q`를 만족하는 출력을 내기 위한 조건을 제시합니다. 규칙의 첫 번째 전제는 `n` `>` `0`을 요구합니다. 두 번째 전제는 `val_rand` `n`이 평가될 수 있는 임의의 값 `n₁`, 즉 `0` `≤` `n₁` `<` `n`인 임의의 `n₁`에 대해, `n₁`과 `s`로 이루어진 구성이 사후 조건 `Q`를 만족할 것을 요구합니다. 형식적으로는 `∀` `n₁,` `(0` `≤` `n₁` `<` `n)` `→` `(Q` `n₁` `s)`입니다.

```coq (links := 26)
  | eval_add : ∀ s n₁ n₂ Q,
      Q (val_int (n₁ + n₂)) s →
      eval s (val_add (val_int n₁) (val_int n₂)) Q
  | eval_div : ∀ s n₁ n₂ Q,
      n₂ ≠ 0 →
      Q (val_int (Z.quot n₁ n₂)) s →
      eval s (val_div (val_int n₁) (val_int n₂)) Q
  | eval_rand : ∀ s n Q,
      n > 0 →
      (∀ n₁, 0 ≤ n₁ < n → Q n₁ s) →
      eval s (val_rand (val_int n)) Q
```

6\. 메모리에 대한 기본 연산에 대한 `eval`

여기서 가장 흥미로운 경우는 비결정적인 할당입니다. 상태 `s`에서 평가한 `val_ref` `v`가 `Q`에 속하는 구성을 내려면, 상태 `s`에 대해 "새로운" 임의의 위치 `p`에 대해, `p`와 "`p`에서 `v`로 가는 바인딩을 추가해 확장한 `s`"로 이루어진 쌍이 `Q`를 만족할 것을 요구합니다.

```coq (links := 27)
  | eval_ref : ∀ s v Q,
      (∀ p, ¬ Fmap.indom s p →
          Q (val_loc p) (Fmap.update s p v)) →
      eval s (val_ref v) Q
  | eval_get : ∀ s p Q,
      Fmap.indom s p →
      Q (Fmap.read s p) s →
      eval s (val_get (val_loc p)) Q
  | eval_set : ∀ s p v Q,
      Fmap.indom s p →
      Q val_unit (Fmap.update s p v) →
      eval s (val_set (val_loc p) v) Q
  | eval_free : ∀ s p Q,
      Fmap.indom s p →
      Q val_unit (Fmap.remove s p) →
      eval s (val_free (val_loc p)) Q.
```

`eval` `s` `t` `Q`가 주어졌다고 해서 `Q`가 `(s,t)`에서 도달할 수 있는 구성들의 정확한 집합이라는 뜻은 \*아니라는\* 점에 유의하세요. 오히려 `Q`는 그 집합의 _과대 근사(overapproximation)_일 수 있습니다. `(s,t)`를 도달 가능한 구성들의 집합과 _정확히_ 연관 짓는 귀납적 정의를 세우려 하면 불필요한 복잡함이 생깁니다.

또한 `(s,t)`의 실행 중 오류에 빠지는, 즉 막힌 구성에 도달하는 실행이 하나라도 있으면 `eval` `s` `t` `Q`는 성립하지 않는다는 점에도 유의하세요. 그 이유를 알아보기 위해 `let` `n` `=` `rand` `10` `in` `(f` `n)` 꼴의 프로그램을 생각해 봅시다. 이 프로그램에 규칙 `eval_let`을 적용할 때, `rand` `10`에 대응하는 사후 조건 `Q₁`은 범위 `0..9`에 속하는 모든 정수를 포함해야 합니다. 규칙 `eval_let`의 두 번째 전제는 `∀` `v₁` `s₂,` `Q₁` `v₁` `s₂` `→` `eval` `s₂` `(subst` `x` `v₁` `t₂)` `Q` 꼴입니다. 우리 예제에서 이 전제는 범위 `0..9`에 속하는 모든 정수 `n`을 포함하는 `Q₁`의 임의의 결과에 대해, 항 `f` `n`이 종료한다고 단언합니다.

## 삼중쌍의 정의
%%%
tag := "Triples-lab165"
number := false
%%%

이제 이 과정 전체에서 가장 중요한 정의에 이르렀습니다!

삼중쌍 `triple` `t` `H` `Q`는 사전 조건 `H`를 만족하는 임의의 입력 상태 `s`에 대해, `(s,t)`의 가능한 모든 실행이 종료하며 사후 조건 `Q`를 만족하는 최종 구성에 도달한다고 단언합니다. 이 진술은 옴니 큰 걸음 의미론을 써서 다음과 같이 표현됩니다.

```coq (links := 28)
Definition triple (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ s, H s → eval s t Q.
```

술어 `eval` `s` `t` `Q`가 종료를 포착하므로, 그 위에 세운 술어 `triple` `t` `H` `Q`도 종료를 포착합니다. 따라서 이것은 "완전 정확성" 삼중쌍이 됩니다. 만약 술어 `eval`을 `Inductive` 대신 `CoInductive`로 정의했다면 무한한 실행도 허용했을 것입니다.

`eval`을 그렇게 공귀납적으로 정의했다면 그 대신 "부분 정확성" 삼중쌍을 얻었을 것입니다. 그런 부분 정확성 삼중쌍도 가능한 실행 중 어느 것도 막히지 않는다는 성질은 여전히 포착합니다. 즉 가능한 각 실행은 사후 조건을 만족하는 결과와 함께 안전하게 종료하거나, 아니면 발산합니다.

프로그램 논리가 발전해 오는 동안 대부분의 연구는 "부분 정확성" 논리에 집중되었습니다. 설정에 따라서는 "완전 정확성"을 포착하는 것이 훨씬 더 어려운 경우가 많습니다. 특히 비결정적 작은 걸음 의미론을 다룰 때, 그중에서도 동시성 프로그램을 대상으로 할 때는 종료를 어떻게 다뤄야 할지가 분명하지 않을 수 있습니다. 하지만 순차 프로그램(즉, 동시성이 없는 프로그램)만 다루는 한, 옴니 큰 걸음 의미론은 비결정적 종료에 대한 추론을 단순하게 만들어 줍니다.

## 구조 규칙
%%%
tag := "Triples-lab166"
number := false
%%%

이제 삼중쌍을 정의했으니 분리 논리의 추론 규칙을 진술하고 증명할 수 있습니다. 이 장은 구조 규칙에 초점을 맞추며, 나머지 규칙은 다음 장에서 소개합니다. 먼저 규칙들의 진술을 보이고, 그 증명은 나중에 제시합니다.

```coq (links := 29)
Module StructuralRules.
```

프레임 규칙은 임의의 삼중쌍의 사전 조건과 사후 조건 양쪽에 임의의 힙 술어를 덧붙일 수 있다고 단언합니다.

```coq (links := 30)
Parameter triple_frame : ∀ t H Q H',
  triple t H Q →
  triple t (H \* H') (Q \*+ H').
```

귀결 규칙은 호어 논리에서와 마찬가지로, 삼중쌍의 사전 조건을 강화하거나 사후 조건을 약화해도 그 삼중쌍의 타당성이 유지된다고 단언합니다.

```coq (links := 31)
Parameter triple_conseq : ∀ t H' Q' H Q,
  triple t H' Q' →
  H ==> H' →
  Q' ===> Q →
  triple t H Q.
```

"순수 사실에 대한 추출 규칙"은 `triple` `t` `(\[P]` `\*` `H)` `Q` 꼴의 판단을 `P` `→` `triple` `t` `H` `Q`로부터 유도할 수 있다고 단언합니다. 이 구조 규칙은 함축에 대한 `himpl_hstar_hpure_l`처럼, 삼중쌍의 사전 조건에서 순수 사실을 추출하는 것을 포착합니다.

```coq (links := 32)
Parameter triple_hpure : ∀ t (P:Prop) H Q,
  (P → triple t H Q) →
  triple t (\[P] \* H) Q.
```

"존재 양화에 대한 추출 규칙"은 `triple` `t` `(\∃` `x,` `J` `x)` `Q` 꼴의 판단을 `∀` `x,` `triple` `t` `(J` `x)` `Q`로부터 유도할 수 있다고 단언합니다. 이 규칙 역시 함축에 대한 대응 규칙인 `himpl_hexists_l`에 상응합니다.

```coq (links := 33)
Parameter triple_hexists : ∀ t (A:Type) (J:A→hprop) Q,
  (∀ x, triple t (J x) Q) →
  triple t (\∃ x, J x) Q.
```

## 유도된 구조 규칙
%%%
tag := "Triples-lab167"
number := false
%%%

증명해야 할 삼중쌍이 주어졌을 때 프레임 규칙을 곧바로 적용할 수 있는 경우는 매우 드뭅니다. 사전 조건이 정확히 `H` `\*` `H'` 꼴이고 사후 조건이 정확히 `Q` `\*+` `H'` 꼴이 되는 어떤 `H'`가 있어야 하기 때문입니다. 예를 들어 `triple` `t` `(H'` `\*` `H)` `(Q` `\*+` `H')` 꼴의 증명 의무에는 프레임 규칙을 적용할 수 없는데, `H'` `\*` `H`가 `H` `\*` `H'`와 맞아떨어지지 않기 때문입니다.

이 제약은 프레임 규칙과 귀결 규칙을 "귀결-프레임 규칙"이라는 하나의 규칙으로 합쳐서 해결할 수 있습니다. 아래에 보인 이 규칙을 쓰면, 관련된 두 삼중쌍의 사전 조건과 사후 조건의 모양에 대한 구문적 제약 없이 한 삼중쌍에서 다른 삼중쌍을 유도할 수 있습니다.

```coq (links := 34)
Lemma triple_conseq_frame : ∀ H₂ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* H₂ →
  Q₁ \*+ H₂ ===> Q →
  triple t H Q.
```

### 연습문제: 별 1개, 표준, 특히 유용 (triple\_conseq\_frame)
%%%
tag := "Triples-lab168"
number := false
%%%

결합된 귀결-프레임 규칙을 증명하세요.

```coq
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

추출 규칙 `triple_hpure`는 `\[P]` `\*` `H` 꼴의 사전 조건을 가정합니다. 아래에 진술한 변형 규칙 `triple_hpure'`는 그 대신 순수한 부분만 있는 사전 조건, 즉 `\[P]` 꼴의 사전 조건을 가정합니다.

### 연습문제: 별 1개, 표준, 선택 (triple\_hpure')
%%%
tag := "Triples-lab169"
number := false
%%%

`triple_hpure'`가 실제로 `triple_hpure`의 따름정리임을 증명하세요.

```coq (links := 35)
Lemma triple_hpure' : ∀ t (P:Prop) Q,
  (P → triple t \[] Q) →
  triple t \[P] Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 36)
End StructuralRules.
```

# 더 자세히
%%%
tag := "Triples-lab170"
file := "More-Details"
number := false
%%%

## 귀결 규칙의 증명
%%%
tag := "Triples-lab171"
number := false
%%%

귀결 규칙의 증명은 옴니 큰 걸음 판단이 사후 조건을 약화해도 보존된다는 사실을 보이는 데 기댑니다. `eval` `s` `t` `Q₁`에서 사후 조건 `Q₁`은 `(s,t)`에서 도달할 수 있는 구성들의 집합의 과대 근사임을 떠올려 봅시다. 따라서 `Q₁`이 더 큰 집합 `Q₂`에 포함된다면, `Q₂` 역시 `(s,t)`에서 도달할 수 있는 구성들의 과대 근사입니다. 형식화는 간단한 귀납법으로 이루어집니다.

```coq (links := 37)
Lemma eval_conseq : ∀ s t Q₁ Q₂,
  eval s t Q₁ →
  Q₁ ===> Q₂ →
  eval s t Q₂.
Proof using.
  introv M W.
  asserts W': (∀ v h, Q₁ v h → Q₂ v h). { auto. } clear W.
  induction M; try solve [ constructors* ].
Qed.
```

여기서부터 귀결 규칙을 유도하는 것은 간단합니다.

```coq (links := 38)
Lemma triple_conseq : ∀ t H' Q' H Q,
  triple t H' Q' →
  H ==> H' →
  Q' ===> Q →
  triple t H Q.
Proof using. unfolds triple. introv M MH MQ HF. applys* eval_conseq. Qed.
```

## 프레임 규칙의 증명
%%%
tag := "Triples-lab172"
number := false
%%%

우리가 확립하려는 두 번째 핵심 성질은 "프레임 규칙"입니다. 프레임 규칙은 명세 `triple` `H` `t` `Q`가 성립하면 임의의 `H'`에 대해 `triple` `(H` `\*` `H')` `t` `(Q` `\*+` `H')`를 유도할 수 있다고 단언합니다. {ref "Hprop"}[Hprop] 장에서 연산자 `Q` `\*+` `H'`가 `fun` `x` `⇒` `(Q` `x` `\*` `H')`에 대한 표기법임을 보았음을 떠올려 봅시다.

직관적으로, 항 `t`가 힙 `H`에서 안전하게 실행된다면, 이 항은 `H`를 서로소인 부분 `H'`로 확장한 어떤 힙에서도 비슷하게 동작해야 합니다. 게다가 그 평가는 `t`가 실행되는 동안 상태 조각 `H'`를 수정하지 않은 채로 두어야 합니다.

프레임 규칙 증명의 핵심은 서로소인 힙 조각으로 확장해도 `eval`이 그대로 유지된다는 것을 논증하는 것입니다.

```coq (links := 39)
Lemma eval_frame : ∀ h₁ h₂ t Q,
  eval h₁ t Q →
  Fmap.disjoint h₁ h₂ →
  eval (h₁ \u h₂) t (Q \*+ (= h₂)).
```

이 증명은 귀납법으로 진행합니다. 가장 흥미로운 단계는 할당입니다. `eval_ref`를 써서 만든 유도에서는, `h₁`에 대해 새로운 임의의 위치 `p`에 대해 성립하는 성질이 가정으로 주어지고, `h₁` `\u` `h₂`에 대해 새로운 임의의 위치 `p`에 대해 성립하는 성질을 증명해야 합니다. 즉 할당에 고려할 수 있는 `p`의 집합을 좁히는 것이므로 결과가 성립합니다.

```coq (links := 40)
Proof using.
  introv M HD. gen h₂. induction M; intros;
    try solve [ hint hstar_intro; constructors* ].
    { rename M into M₁, H into M₂, IHM into IH₁, H₀ into IH₂.
    specializes IH₁ HD. applys eval_seq IH₁. introv HK.
    lets (h₁'&h₂'&K₁'&K₂'&KD&KU): hstar_inv HK. subst. applys* IH₂. }
  { rename M into M₁, H into M₂, IHM into IH₁, H₀ into IH₂.
    specializes IH₁ HD. applys eval_let IH₁. introv HK.
    lets (h₁'&h₂'&K₁'&K₂'&KD&KU): hstar_inv HK. subst. applys* IH₂. }
  { (* 할당에 관한 흥미로운 경우가 바로 여기입니다. *)
    rename H into M. applys eval_ref. intros p Hp.
    rewrite Fmap.indom_union_eq in Hp. rew_logic in Hp.
    destruct Hp as [Hp₁ Hp₂].
    rewrite* Fmap.update_union_not_r. applys hstar_intro.
    { applys* M. } { auto. } { applys* Fmap.disjoint_update_not_r. } }
  { applys eval_get. { rewrite* Fmap.indom_union_eq. }
    { rewrite* Fmap.read_union_l. applys* hstar_intro. } }
  { applys eval_set. { rewrite* Fmap.indom_union_eq. }
    { rewrite* Fmap.update_union_l. applys hstar_intro.
      { auto. } { auto. } { applys* Fmap.disjoint_update_l. } } }
  { applys eval_free. { rewrite* Fmap.indom_union_eq. }
    { rewrite* Fmap.remove_disjoint_union_l. applys hstar_intro.
      { auto. } { auto. } { applys* Fmap.disjoint_remove_l. } } }
Qed.
```

프레임 규칙은 `eval_frame`과 `eval_conseq`로부터 유도됩니다.

```coq (links := 41)
Lemma triple_frame : ∀ t H Q H',
  triple t H Q →
  triple t (H \* H') (Q \*+ H').
Proof.
  introv M. intros h HF. lets (h₁&h₂&M₁&M₂&MD&MU): hstar_inv (rm HF).
  subst. specializes M M₁. applys eval_conseq.
  { applys eval_frame M MD. } { xsimpl. intros h' →. applys M₂. }
Qed.
```

## 추출 규칙의 증명
%%%
tag := "Triples-lab173"
number := false
%%%

추출 규칙은 `triple`의 정의를 펼친 뒤, 입력 상태가 사전 조건을 만족한다는 사실을 나타내는 가설을 역전(inversion)하여 증명합니다.

```coq (links := 42)
Lemma triple_hpure : ∀ t (P:Prop) H Q,
  (P → triple t H Q) →
  triple t (\[P] \* H) Q.
Proof using.
  introv M. intros h (h₁&h₂&M₁&M₂&D&U). destruct M₁ as (M₁&HP).
  lets E: hempty_inv HP. subst. rewrite Fmap.union_empty_l. applys¬M.
Qed.
```

### 연습문제: 별 1개, 표준, 특히 유용 (triple\_hexists)
%%%
tag := "Triples-lab174"
number := false
%%%

`triple_hexists`를 증명하세요.

```coq (links := 43)
Lemma triple_hexists : ∀ t (A:Type) (J:A→hprop) Q,
  (∀ (x:A), triple t (J x) Q) →
  triple t (hexists J) Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

## 힙에 이름을 붙이는 규칙
%%%
tag := "Triples-lab175"
number := false
%%%

`triple` `t` `H` `Q`를 증명하려면 `H`를 만족하는 임의의 힙 `h`에 대해 삼중쌍 `triple` `t` `(=` `h)` `Q`가 성립함을 보이는 것으로 충분합니다. 다시 말해 술어 `triple`는 입력 힙을 추상화하지만, 그래도 `t`를 평가하는 동안 지금 다루는 특정한 힙을 가리키는 개체, 즉 `h`를 도입하는 것이 기술적으로는 여전히 가능합니다. (사용 예는 뒤의 장({ref "WPsem"}[WPsem], 보조정리 `wp_equiv_2`)에 나옵니다.

### 연습문제: 별 1개, 표준, 선택 (triple\_named\_heap)
%%%
tag := "Triples-lab176"
number := false
%%%

추론 규칙 `hoare_named_heap`을 증명하세요.

```coq (links := 44)
Lemma triple_named_heap : ∀ t H Q,
  (∀ h, H h → triple t (= h) Q) →
  triple t H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

# 선택 학습 자료
%%%
tag := "Triples-lab177"
file := "Optional-Material"
number := false
%%%

## 존재 양화에 대한 또 다른 구조 규칙
%%%
tag := "Triples-lab178"
number := false
%%%

```coq (links := 45)
Module AlternativeExistentialRule.
```

분리 논리에 관한 전통적인 논문들은 `triple_hexists`를 포함하지 않고, 그 대신 여기서 `triple_hexists2`라고 부르는 규칙을 포함합니다. 이 규칙은 사전 조건과 사후 조건 양쪽에 존재 양화사가 들어 있습니다. 이어서 보이겠지만, 귀결 규칙이 있으면 두 규칙은 동치입니다.

### 연습문제: 별 2개, 표준, 특히 유용 (triple\_hexists2)
%%%
tag := "Triples-lab179"
number := false
%%%

`triple_hexists`와 `triple_conseq`, 그리고 `xsimpl` 택틱을 써서 `triple_hexists2`를 유도할 수 있음을 증명하세요.

```coq (links := 46)
Lemma triple_hexists2 : ∀ A (Hof:A→hprop) (Qof:A→val→hprop) t,
  (∀ x, triple t (Hof x) (Qof x)) →
  triple t (\∃ x, Hof x) (fun v ⇒ \∃ x, Qof x v).
Proof using. (* 여기를 채우세요 *) Admitted.

(*  *)
```

### 연습문제: 별 2개, 표준, 특히 유용 (triple\_hexists\_of\_triple\_hexists2)
%%%
tag := "Triples-lab180"
number := false
%%%

반대로, `triple_hexists2`와 `triple_conseq`, 그리고 `xsimpl` 택틱을 써서 `triple_hexists`를 유도할 수 있음을 증명하세요. 물론 이 증명에서 `triple_hexists`를 써서는 안 됩니다.)

```coq (links := 47)
Lemma triple_hexists_of_triple_hexists2 : ∀ t (A:Type) (Hof:A→hprop) Q,
  (∀ x, triple t (Hof x) Q) →
  triple t (\∃ x, Hof x) Q.
Proof using. (* 여기를 채우세요 *) Admitted.

(*  *)
```

`triple_hexists2`와 비교하면 `triple_hexists`의 형식이 더 간결하고 실제로 활용하기도 더 쉽습니다.

```coq (links := 48)
End AlternativeExistentialRule.
```

## 작은 걸음 의미론
%%%
tag := "Triples-lab181"
number := false
%%%

형식 의미론이 큰 걸음 방식이 아니라 작은 걸음 방식으로 쓰인 언어가 있다고 해 봅시다. 완전 정확성 삼중쌍을 형식화하는 데에는 어떤 선택지가 있을까요? 여기서는 두 가지 접근법을 논의합니다. 첫 번째는 작은 걸음 판단을 옴니 큰 걸음 판단과 형식적으로 연관 짓는 것입니다. 두 번째는 작은 걸음 판단을 써서 삼중쌍을 직접 정의하는 것입니다. 두 접근법을 설명하기 전에 작은 걸음 의미론의 형식화를 소개하겠습니다.

판단 `step` `s` `t` `s'` `t'`는 작은 걸음 축약 관계를 기술합니다. 즉 프로그램 구성 `(s,t)`가 축약 단계 하나를 진행하여 프로그램 구성 `(s',t')`에 도달할 수 있다고 단언합니다. 이 정의는 표준적인 것입니다.

```coq (links := 49)
Inductive step : heap → trm → heap → trm → Prop :=

(* 문맥 규칙 *)
| step_seq_ctx : ∀ s₁ s₂ t₁ t₁' t₂,
    step s₁ t₁ s₂ t₁' →
    step s₁ (trm_seq t₁ t₂) s₂ (trm_seq t₁' t₂)
| step_let_ctx : ∀ s₁ s₂ x t₁ t₁' t₂,
    step s₁ t₁ s₂ t₁' →
    step s₁ (trm_let x t₁ t₂) s₂ (trm_let x t₁' t₂)

(* 축약 *)
| step_fun : ∀ s x t₁,
    step s (trm_fun x t₁) s (val_fun x t₁)
| step_fix : ∀ s f x t₁,
    step s (trm_fix f x t₁) s (val_fix f x t₁)
| step_app_fun : ∀ s v₁ v₂ x t₁,
    v₁ = val_fun x t₁ →
    step s (trm_app v₁ v₂) s (subst x v₂ t₁)
| step_app_fix : ∀ s v₁ v₂ f x t₁,
    v₁ = val_fix f x t₁ →
    step s (trm_app v₁ v₂) s (subst x v₂ (subst f v₁ t₁))
| step_if : ∀ s b t₁ t₂,
    step s (trm_if (val_bool b) t₁ t₂) s (if b then t₁ else t₂)
| step_seq : ∀ s t₂ v₁,
    step s (trm_seq v₁ t₂) s t₂
| step_let : ∀ s x t₂ v₁,
    step s (trm_let x v₁ t₂) s (subst x v₁ t₂)

(* 기본 연산 *)
| step_add : ∀ s n₁ n₂,
    step s (val_add (val_int n₁) (val_int n₂)) s (val_int (n₁ + n₂))
| step_div : ∀ s n₁ n₂,
    n₂ ≠ 0 →
    step s (val_div (val_int n₁) (val_int n₂)) s (Z.quot n₁ n₂)
| step_rand : ∀ s n n₁,
    0 ≤ n₁ < n →
    step s (val_rand (val_int n)) s (val_int n₁)
| step_ref : ∀ s v p,
    ¬ Fmap.indom s p →
    step s (val_ref v) (Fmap.update s p v) (val_loc p)
| step_get : ∀ s p,
    Fmap.indom s p →
    step s (val_get (val_loc p)) s (Fmap.read s p)
| step_set : ∀ s p v,
    Fmap.indom s p →
    step s (val_set (val_loc p) v) (Fmap.update s p v) val_unit
| step_free : ∀ s p,
    Fmap.indom s p →
    step s (val_free (val_loc p)) (Fmap.remove s p) val_unit.
```

판단 `steps` `s` `t` `s'` `t'`는 `step`의 반사 추이 폐포에 해당합니다. 구체적으로 말해, 구성 `(s,t)`가 0단계, 1단계 또는 여러 단계를 거쳐 `(s',t')`로 축약될 수 있다고 단언합니다.

```coq (links := 50)
Inductive steps : heap → trm → heap → trm → Prop :=
  | steps_refl : ∀ s t,
      steps s t s t
  | steps_step : ∀ s₁ s₂ s₃ t₁ t₂ t₃,
      step s₁ t₁ s₂ t₂ →
      steps s₂ t₂ s₃ t₃ →
      steps s₁ t₁ s₃ t₃.

Lemma steps_of_step : ∀ s₁ s₂ t₁ t₂,
  step s₁ t₁ s₂ t₂ →
  steps s₁ t₁ s₂ t₂.
Proof using. introv M. applys steps_step M. applys steps_refl. Qed.

Lemma steps_trans : ∀ s₁ s₂ s₃ t₁ t₂ t₃,
  steps s₁ t₁ s₂ t₂ →
  steps s₂ t₂ s₃ t₃ →
  steps s₁ t₁ s₃ t₃.
Proof using.
  introv M₁. induction M₁; introv M₂. { auto. } { constructors*. }
Qed.
```

술어 `trm_is_val` `t`는 `t`가 값이라고 단언합니다.

```coq (links := 51)
Definition trm_is_val (t:trm) : Prop :=
  match t with trm_val v ⇒ True | _ ⇒ False end.
```

`t`가 값이 아닌 구성 `(s,t)`를 생각해 봅시다. 이 구성이 어떤 축약 단계도 진행할 수 없으면 _막혔다(stuck)_고 말합니다. 반대로 한 단계 진행할 수 있는 구성 `(s,t)`는 _축약 가능하다(reducible)_고 말합니다.

```coq (links := 52)
Definition reducible (s:heap) (t:trm) : Prop :=
  ∃ s' t', step s t s' t'.
```

값은 축약 가능하지 않습니다.

```coq (links := 53)
Lemma reducible_val_inv : ∀ s v,
  ¬ reducible s v.
Proof using. introv (s'&t'&M). inverts M. Qed.
```

술어 `notstuck` `s` `t`는 `t`가 값이거나 `t`가 축약 가능하다고 단언합니다.

```coq (links := 54)
Definition notstuck (s:heap) (t:trm) : Prop :=
  trm_is_val t ∨ reducible s t.
```

## 작은 걸음과 옴니 큰 걸음의 동치
%%%
tag := "Triples-lab182"
number := false
%%%

옴니 큰 걸음 의미론을 전개의 출발점으로 삼는다면, `triple`의 정의는 `eval` `s` `t` `Q`를 결론으로 내리므로 그 의미론에 대해 당연히 건전합니다. 반면 작은 걸음 의미론을 출발점으로 삼는다면, 건전성을 확립하기 위해 `triple` `t` `H` `Q`가 다음을 보장함을 증명해야 합니다. `H`를 만족하는 힙에서 `t`의 가능한 모든 평가는 (1) 종료하고, (2) 반드시 값에 도달하며, 게다가 (3) 그 값과 그때 얻은 최종 상태가 사후 조건 `Q`를 만족해야 합니다. 먼저 이 성질들을 각각 형식화해 봅시다.

판단 `terminates` `s` `t`는 귀납적으로 정의됩니다. `(s,t)`에서 시작하는 실행은 가능한 모든 단계가 종료하는 구성으로 이어지면 종료합니다. 값에 도달한 구성은 한 단계도 진행할 수 없으므로 종료하는 것으로 간주된다는 점에 유의하세요.

```coq (links := 55)
Inductive terminates : heap→trm→Prop :=
  | terminates_step : ∀ s t,
      (∀ s' t', step s t s' t' → terminates s' t') →
      terminates s t.
```

판단 `safe` `s` `t`는 어떤 실행도 막힌 항에 도달할 수 없다고 단언합니다. 다시 말해 `(s,t)`에서 도달할 수 있는 임의의 구성 `(s',t')`에 대해, 구성 `(s',t')`는 값이거나 축약 가능합니다.

```coq (links := 56)
Definition safe (s:heap) (t:trm) : Prop :=
  ∀ s' t', steps s t s' t' → notstuck s' t'.
```

판단 `correct` `s` `t` `Q`는 `(s,t)`의 실행이 최종 구성에 도달하면 그 최종 구성이 `Q`를 만족한다고 단언합니다.

```coq (links := 57)
Definition correct (s:heap) (t:trm) (Q:val→hprop) : Prop :=
  ∀ s' v, steps s t s' v → Q v s'.
```

`safe`와 `correct`의 논리곱은 "부분 정확성"에 해당합니다. `safe`, `correct`, `terminates`의 논리곱은 "완전 정확성"에 해당합니다. 우리가 목표로 하는 건전성 정리는 `triple` `t` `H` `Q`가 완전 정확성을 함축함을 확립합니다.

```coq
triple t H Q →
∀ s, H s → terminates s t ∧ safe s t ∧ correct s t Q.
```

건전성을 증명하기 위해, 작은 걸음 방식으로 완전 정확성을 포착하는 `seval`이라는 귀납적 술어를 도입합니다. 한편으로는 `seval`이 `safe`, `correct`, `terminates`를 함축함을 증명합니다. 다른 한편으로는 `seval`이 옴니 큰 걸음 판단 `eval`과 연관되어 있음을 증명합니다.

판단 `seval` `s` `t` `Q`는 `(s,t)`의 모든 실행이 종료하며 `Q`를 만족하는 구성에 도달한다고 단언합니다. "기저" 경우에는 마지막 구성 `(s,v)`가 `Q`를 만족하면 `seval` `s` `v` `Q`가 성립합니다. "단계" 경우에는 (1) 구성 `(s,t)`가 축약 가능하고, (2) `(s,t)`가 `(s',t')`로 진행할 수 있는 임의의 단계에 대해 술어 `seval` `s'` `t'` `Q`가 성립하면 `seval` `s` `t` `Q`가 성립합니다.

```coq (links := 58)
Inductive seval : heap→trm->(val→hprop)->Prop :=
  | seval_val : ∀ s v Q,
      Q v s →
      seval s v Q
  | seval_step : ∀ s t Q,
      reducible s t → (* (exists s' t', step s t s' t') *)
      (∀ s' t', step s t s' t' → seval s' t' Q) →
      seval s t Q.
```

### 연습문제: 별 2개, 표준, 선택 (seval\_val\_inv)
%%%
tag := "Triples-lab183"
number := false
%%%

`seval`에 익숙해지기 위한 준비 운동으로, 다음 역전 보조정리를 증명하세요. 이 보조정리는 값 `v`가 주어졌을 때 성질 `seval` `s` `v` `Q`가 `Q` `s` `v`를 함의한다고 단언합니다.

```coq (links := 59)
Lemma seval_val_inv : ∀ s v Q,
  seval s v Q →
  Q v s.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

먼저 `seval`의 세 가지 핵심 성질인 종료, 안전성, 정확성부터 다룹니다.

### 연습문제: 별 2개, 표준, 특히 유용 (seval\_terminates)
%%%
tag := "Triples-lab184"
number := false
%%%

`seval`이 종료를 포착함을 증명하세요.

```coq (links := 60)
Lemma seval_terminates : ∀ s t Q,
  seval s t Q →
  terminates s t.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준, 특히 유용 (seval\_safe)
%%%
tag := "Triples-lab185"
number := false
%%%

`seval`이 안전성을 포착함을 증명하세요.

```coq (links := 61)
Lemma seval_safe : ∀ s t Q,
  seval s t Q →
  safe s t.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준, 특히 유용 (seval\_correct)
%%%
tag := "Triples-lab186"
number := false
%%%

`seval`이 정확성을 포착함을 증명하세요.

```coq (links := 62)
Lemma seval_correct : ∀ s t Q,
  seval s t Q →
  correct s t Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

세 결과를 묶어 `seval`에 대한 건전성 정리로 만들 수 있습니다.

```coq (links := 63)
Lemma seval_sound : ∀ s t Q,
  seval s t Q →
  terminates s t ∧ safe s t ∧ correct s t Q.
Proof using.
  introv M. splits.
  { applys* seval_terminates. }
  { applys* seval_safe. }
  { applys* seval_correct. }
Qed.
```

이제 옴니 큰 걸음 평가 판단이 작은 걸음 기반의 `seval` 판단을 함축함을 확립합니다. 증명은 옴니 큰 걸음 관계에 대한 귀납법으로 진행합니다. 이 증명은 여러 보조 결과에 기대는데, 이들은 각 항 구성 요소에 대해 `seval` 판단이 옴니 큰 걸음 평가 규칙을 흉내 내는 평가 규칙을 갖추고 있음을 확립합니다. 먼저 보조 보조정리들의 진술부터 보입니다.

```coq (links := 64)
Lemma seval_fun : ∀ s x t₁ Q,
  Q (val_fun x t₁) s →
  seval s (trm_fun x t₁) Q.
Proof using.
  introv M. applys seval_step.
  { do 2 esplit. constructor. }
  { introv R. inverts R. { applys seval_val. applys M. } }
Qed.

Lemma seval_fix : ∀ s f x t₁ Q,
  Q (val_fix f x t₁) s →
  seval s (trm_fix f x t₁) Q.
Proof using.
  introv M. applys seval_step.
  { do 2 esplit. constructor. }
  { introv R. inverts R. { applys seval_val. applys M. } }
Qed.

Lemma seval_app_fun : ∀ s x v₁ v₂ t₁ Q,
  v₁ = val_fun x t₁ →
  seval s (subst x v₂ t₁) Q →
  seval s (trm_app v₁ v₂) Q.
Proof using.
  introv E M. applys seval_step.
  { do 2 esplit. applys* step_app_fun. }
  { introv R. invert R; try solve [intros; false]. introv → → → → → R. inverts E. applys M. }
Qed.

Lemma seval_app_fix : ∀ s f x v₁ v₂ t₁ Q,
  v₁ = val_fix f x t₁ →
  seval s (subst x v₂ (subst f v₁ t₁)) Q →
  seval s (trm_app v₁ v₂) Q.
Proof using.
  introv E M. applys seval_step.
  { do 2 esplit. applys* step_app_fix. }
  { introv R. invert R; try solve [intros; false]. introv → → → → → R. inverts E. applys M. }
Qed.
```

### 연습문제: 별 5개, 표준, 특히 유용 (seval\_seq)
%%%
tag := "Triples-lab187"
number := false
%%%

`seval`에 대해 순차에 대한 큰 걸음 추론 규칙을 증명하세요.

```coq (links := 65)
Lemma seval_seq : ∀ s t₁ t₂ Q₁ Q,
  seval s t₁ Q₁ →
  (∀ s₁ v₁, Q₁ v₁ s₁ → seval s₁ t₂ Q) →
  seval s (trm_seq t₁ t₂) Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 5개, 표준, 선택 (seval\_let)
%%%
tag := "Triples-lab188"
number := false
%%%

`seval_let`의 증명은 `seval_seq`의 증명과 같습니다. 해답을 미리 알려 주지 않기 위해 이것도 연습문제로 냅니다.

```coq (links := 66)
Lemma seval_let : ∀ s x t₁ t₂ Q₁ Q,
  seval s t₁ Q₁ →
  (∀ s₁ v₁, Q₁ v₁ s₁ → seval s₁ (subst x v₁ t₂) Q) →
  seval s (trm_let x t₁ t₂) Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 67)
Lemma seval_if : ∀ s b t₁ t₂ Q,
  seval s (if b then t₁ else t₂) Q →
  seval s (trm_if b t₁ t₂) Q.
Proof using.
  introv M. applys seval_step.
  { do 2 esplit. constructors*. }
  { introv R. inverts R; tryfalse. { applys M. } }
Qed.
```

이제 옴니 큰 걸음 판단이 작은 걸음 기반 판단 `seval`을 함축함을 귀납법으로 증명할 준비가 되었습니다. 그 역방향의 함축도 성립하지만 건전성을 확립하는 데는 필요하지 않다는 점에 유의하세요.

```coq (links := 68)
Lemma seval_of_eval : ∀ s t Q,
  eval s t Q →
  seval s t Q.
Proof using.
  introv M. induction M.
  { applys* seval_val. }
  { applys* seval_fun. }
  { applys* seval_fix. }
  { applys* seval_app_fun. }
  { applys* seval_app_fix. }
  { applys* seval_seq. }
  { applys* seval_let. }
  { applys* seval_if. }
  { applys seval_step.
    { do 2 esplit. applys* step_add. }
    { introv K. inverts K. applys* seval_val. } }
  { applys seval_step.
    { do 2 esplit. applys* step_div. }
    { introv K. inverts K. applys* seval_val. } }
  { applys seval_step.
    { do 2 esplit. applys* step_rand 0. math. }
    { introv K. inverts K; tryfalse. applys* seval_val. } }
  { applys seval_step.
    { forwards¬(p&D&N): (exists_fresh null s).
      do 2 esplit. applys* step_ref. }
    { introv K. inverts K; tryfalse. applys* seval_val. } }
  { applys seval_step.
    { do 2 esplit. applys* step_get. }
    { introv K. inverts K; tryfalse. applys* seval_val. } }
  { applys seval_step.
    { do 2 esplit. applys* step_set. }
    { introv K. inverts K; tryfalse. applys* seval_val. } }
  { applys seval_step.
    { do 2 esplit. applys* step_free. }
    { introv K. inverts K; tryfalse. applys* seval_val. } }
Qed.
```

이 모든 것을 종합하면, 관계 `step`으로 정의한 작은 걸음 의미론에 대해 분리 논리가 건전하다는 결론을 얻습니다.

```coq (links := 69)
Lemma soundness_small_step : ∀ t H Q,
  triple t H Q →
  ∀ s, H s → terminates s t ∧ safe s t ∧ correct s t Q.
Proof using.
  unfold triple. introv M Hs. specializes M Hs.
  lets R: seval_of_eval M. applys seval_sound R.
Qed.
```

## 작은 걸음 기반 삼중쌍
%%%
tag := "Triples-lab189"
number := false
%%%

작은 걸음 의미론에서 출발해 분리 논리를 세우는 두 번째 접근법은 옴니 큰 걸음 판단 `eval`을 도입하지 않고 `seval`을 써서 `triple`를 직접 정의하는 것입니다.

`seval`로 만든 삼중쌍을 `striple`로 나타내겠습니다.

```coq (links := 70)
Definition striple (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ (s:heap), H s → seval s t Q.
```

첫 단계는 이 새로운 삼중쌍 정의가 건전한지 확인하는 것입니다. 이 성질은 앞 절에서 보조정리 `seval_sound`를 통해 사실상 이미 확립했습니다.

```coq (links := 71)
Lemma striple_sound : ∀ t H Q,
  striple t H Q →
  ∀ s, H s → terminates s t ∧ safe s t ∧ correct s t Q.
Proof using. introv M Hs. specializes M Hs. applys seval_sound M. Qed.
```

두 번째 단계는 `striple`에 대한 추론 규칙을 확립하는 것입니다. 귀결 규칙과 프레임 규칙부터 시작해 봅시다. 이를 위해서는 귀결 성질과 프레임 성질을 `seval`에 대해 직접 확립해야 합니다. 이 증명들은 `eval`에 대한 대응 증명과는 다릅니다.

`seval`에 대한 귀결 규칙은 귀납법으로 확립합니다.

```coq (links := 72)
Lemma seval_conseq : ∀ s t Q Q',
  seval s t Q' →
  Q' ===> Q →
  seval s t Q.
Proof using.
  introv M WQ. induction M.
  { applys seval_val. applys* WQ. }
  { rename H₁ into IH.
    applys seval_step.
    { auto. }
    { introv HR. applys* IH. } }
Qed.
```

귀결 규칙은 여기서 바로 따라 나옵니다.

```coq (links := 73)
Lemma striple_conseq : ∀ t H' Q' H Q,
  striple t H' Q' →
  H ==> H' →
  Q' ===> Q →
  striple t H Q.
Proof using.
  introv M MH MQ HF. applys seval_conseq M MQ. applys* MH.
Qed.
```

`seval`에 대한 프레임 성질도 귀납법으로 확립하지만, 증명이 더 복잡합니다.

```coq (links := 74)
Section stepsFrame.
Hint Constructors step.

Lemma seval_frame : ∀ h₁ h₂ t Q,
  seval h₁ t Q →
  Fmap.disjoint h₁ h₂ →
  seval (h₁ \u h₂) t (Q \*+ (= h₂)).
Proof using.
  introv M HD. gen h₂. induction M; intros.
  { applys seval_val. applys* hstar_intro. }
  { rename H into M₁, H₀ into M₂, H₁ into IH₂.
    applys seval_step.
    { unfolds reducible. clear M₂ IH₂. destruct M₁ as (s'&t'&R).
      induction R; tryfalse; try solve [ do 2 esplit; constructors* ].
      { forwards* (s'&t'&R'): IHR. }
      { forwards* (s'&t'&R'): IHR. }
      { lets (p'&F&_): exists_fresh null (Fmap.union s h₂). do 2 esplit.
        applys step_ref v p'. eauto. }
      { do 2 esplit. applys step_get. applys* Fmap.indom_union_l. }
      { do 2 esplit. applys step_set. applys* Fmap.indom_union_l. }
      { do 2 esplit. applys step_free. applys* Fmap.indom_union_l. } }
    { introv R. cuts (s₁'&E'&D'&R'):
        (∃ s₁', s' = s₁' \u h₂ ∧ Fmap.disjoint s₁' h₂ ∧ step s t s₁' t').
      { subst. applys* IH₂. }
      clear M₂ IH₂.
      gen_eq su: (s \u h₂). gen s.
      unfolds reducible. induction R; intros; subst; eauto.
      { destruct M₁ as (s₀&t₀&R₀).
        rename R into R₁. forwards* (s₁'&E&D&R₁'): IHR s.
        { inverts R₀. { eauto. } { inverts R₁. } } }
      { destruct M₁ as (s₀&t₀&R₀).
        rename R into R₁. forwards* (s₁'&E&D&R₁'): IHR s.
        { inverts R₀. { eauto. } { inverts R₁. } } }
      { rename H into D. rewrite Fmap.indom_union_eq in D. rew_logic in D.
        destruct D as (D₁&D₂). esplit. splits.
        { rewrite* Fmap.update_union_not_r. }
        { applys* Fmap.disjoint_update_not_r. }
        { eauto. } }
      { destruct M₁ as (se&te&Re). inverts Re; tryfalse.
        rewrite* Fmap.read_union_l. }
      { destruct M₁ as (se&te&Re). inverts Re; tryfalse. esplit. splits.
        { rewrite* Fmap.update_union_l. }
        { applys* Fmap.disjoint_update_l. }
        { eauto. } }
      { destruct M₁ as (se&te&Re). inverts Re; tryfalse. esplit. splits.
        { rewrite* remove_disjoint_union_l. }
        { applys* Fmap.disjoint_remove_l. }
        { eauto. } } } }
Qed.

End stepsFrame.
```

그러면 `striple`에 대한 프레임 규칙은 `seval`에 대한 프레임 성질과 귀결 성질로부터 따라 나옵니다.

```coq (links := 75)
Lemma striple_frame : ∀ t H Q H',
  striple t H Q →
  striple t (H \* H') (Q \*+ H').
Proof.
  introv M. intros h HF. lets (h₁&h₂&M₁&M₂&MD&MU): hstar_inv (rm HF).
  subst. specializes M M₁. applys seval_conseq.
  { applys seval_frame M MD. } { xsimpl. intros h' →. applys M₂. }
Qed.
```

`striple`에 대한 다른 추론 규칙을 확립하려면, 앞서 진술한 보조정리 `seval_let`처럼 `seval`에 대한 큰 걸음 방식의 평가 규칙을 증명해야 합니다.

요약하면, 옴니 큰 걸음 판단 `eval`의 정의를 거치지 않고 작은 걸음 기반 판단 `seval`에 직접 기초하여 분리 논리를 세우는 것도 가능합니다. 하지만 프레임 성질을 확립하고 `seval_let` 같은 큰 걸음 방식의 평가 규칙을 유도해야 하므로, 증명에 드는 노력은 대부분 그대로 남습니다.

## 준결정적 의미론을 위한 분리 논리 삼중쌍
%%%
tag := "Triples-lab190"
number := false
%%%

```coq (links := 76)
Module BakedInFrame.
```

임의의 새로운 위치를 고를 수 있는 할당 연산을 제외하면 결정적인 프로그래밍 언어를 생각해 봅시다. 이런 언어에서는 "내장된 프레임 규칙(baked-in frame rule)"이라고 알려진 기법을 써서 표준 큰 걸음 의미론으로 분리 논리 삼중쌍을 정의할 수 있습니다. 표준 큰 걸음 판단을 `beval`이라고 합시다. `beval` `s` `t` `s'` `v`는 상태 `s`에서 `t`를 평가하면 상태 `s'`에서 값 `v`가 나온다고 단언합니다.

```coq (links := 77)
Parameter beval : heap → trm → heap → val → Prop.
```

먼저 `hoare` `t` `H` `Q`로 적는 (완전 정확성) 호어 삼중쌍을 정의합니다. 이 판단은 사전 조건 `H`를 만족하는 상태 `s`에서 시작하면, 항 `t`가 값 `v`와 상태 `s'`로 평가되고 이 둘이 함께 사후 조건 `Q`를 만족한다고 단언합니다. 형식적으로는 다음과 같습니다.

```coq (links := 78)
Definition hoare (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ (s:heap), H s →
  ∃ (s':heap) (v:val), beval s t s' v ∧ Q v s'.
```

### 연습문제: 별 2개, 표준, 특히 유용 (hoare\_conseq)
%%%
tag := "Triples-lab191"
number := false
%%%

`hoare` 판단에 익숙해지기 위해 호어 삼중쌍에 대한 귀결 규칙을 증명하세요.

```coq (links := 79)
Lemma hoare_conseq : ∀ t H Q H' Q',
  hoare t H' Q' →
  H ==> H' →
  Q' ===> Q →
  hoare t H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

판단 `hoare` `t` `H` `Q`는 귀결 규칙은 만족하지만 프레임 성질은 만족하지 않습니다. 반례를 찾아낼 수 있겠습니까?

그렇지만 프레임 규칙을 "내장"하면 `hoare` 위에 `triple`를 정의할 수 있습니다. 해당 정의는 다음과 같습니다.

```coq (links := 80)
Definition btriple (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ (H':hprop), hoare t (H \* H') (Q \*+ H').
```

아래에서 보이듯이, 이 정의는 본래부터 프레임 규칙을 만족합니다. 이 증명은 본질적으로 스타 연산자의 결합법칙을 활용합니다.

### 연습문제: 별 3개, 표준, 특히 유용 (btriple\_frame)
%%%
tag := "Triples-lab192"
number := false
%%%

`btriple` `t` `H` `Q`가 프레임 규칙을 만족하는 판단임을 증명하세요.

```coq (links := 81)
Lemma btriple_frame : ∀ t H Q H',
  btriple t H Q →
  btriple t (H \* H') (Q \*+ H').
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

앞에서 `btriple`를 분리 논리곱 연산자의 도움을 받아 `hoare` 위에 `∀` `(H':hprop),` `hoare` `(H` `\*` `H')` `t` `(Q` `\*+` `H')` 꼴로 정의했습니다. 이어서 힙과 힙의 합집합으로 직접 표현한, 이와 동치인 특성화를 제시합니다.

`triple` `t` `H` `Q`의 대안 정의는 다음과 같이 단언합니다. `h₁`이 사전 조건 `H`를 만족하고 `h₂`가 상태의 나머지를 기술한다면, `t`의 평가는 최종 상태에서 값 `v`를 냅니다. 이때 최종 상태는 한 부분 `h₁'`과 변하지 않은 `h₂`로 나눌 수 있으며, `v`와 `h₁'`은 함께 사후 조건 `Q`를 만족합니다. 형식적으로는 다음과 같습니다.

```coq (links := 82)
Definition btriple_lowlevel (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ h₁ h₂,
  Fmap.disjoint h₁ h₂ →
  H h₁ →
  ∃ h₁' v,
       Fmap.disjoint h₁' h₂
    ∧ beval (h₁ \u h₂) t (h₁' \u h₂) v
    ∧ Q v h₁'.
```

`triple`의 이 대안 정의와 원래 정의가 동치임을 확립해 봅시다.

```coq (links := 83)
Lemma btriple_iff_btriple_lowlevel : ∀ t H Q,
  btriple t H Q ↔ btriple_lowlevel t H Q.
Proof using.
  unfold triple, btriple_lowlevel, hoare. iff M.
  { introv D P₁.
    forwards (h'&v&HR&HQ): M (=h₂) (h₁ \u h₂). { applys* hstar_intro. }
    destruct HQ as (h₁'&h₂'&N₀&N₁&N₂&N₃). subst.
    ∃ h₁' v. auto. }
  { intros H' h. introv (h₁&h₂&N₁&N₂&D&U).
    forwards (h₁'&v&D'&HR&HQ): M h₁ h₂; auto. subst.
    ∃ (h₁' \u h₂) v. split. { eauto. } { applys* hstar_intro. } }
Qed.
```

내장된 프레임 규칙을 활용하는 이 저수준 삼중쌍 정의는 분리 논리의 몇몇 확장을 형식화할 때 편리할 수 있습니다.

마지막으로, 내장된 프레임 규칙을 써서 정의한 삼중쌍에 대한 추론 규칙을 표준 큰 걸음 의미론에 대해 어떻게 유도하는지 살펴봅시다. let 바인딩에 대한 큰 걸음 평가 규칙 `beval_let`을 생각해 봅시다.

```coq (links := 84)
Parameter beval_let : ∀ s₁ s₂ s₃ v₁ v₂ x t₁ t₂,
  beval s₁ t₁ s₂ v₁ →
  beval s₂ (subst x v₁ t₂) s₃ v₂ →
  beval s₁ (trm_let x t₁ t₂) s₃ v₂.
```

### 연습문제: 별 3개, 표준, 특히 유용 (hoare\_let)
%%%
tag := "Triples-lab193"
number := false
%%%

호어 삼중쌍에 대한 let 바인딩 추론 규칙을 증명하세요.

```coq (links := 85)
Lemma hoare_let : ∀ x t₁ t₂ H Q Q₁,
  hoare t₁ H Q₁ →
  (∀ v, hoare (subst x v t₂) (Q₁ v) Q) →
  hoare (trm_let x t₁ t₂) H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준, 특히 유용 (btriple\_let)
%%%
tag := "Triples-lab194"
number := false
%%%

내장된 프레임 규칙을 써서 정의한 분리 논리 삼중쌍에 대한 let 바인딩 추론 규칙을 증명하세요.

```coq (links := 86)
Lemma btriple_let : ∀ x t₁ t₂ Q₁ H Q,
  btriple t₁ H Q₁ →
  (∀ v₁, btriple (subst x v₁ t₂) (Q₁ v₁) Q) →
  btriple (trm_let x t₁ t₂) H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 87)
End BakedInFrame.
```

## 역사적 배경
%%%
tag := "Triples-lab195"
number := false
%%%

옴니 큰 걸음 의미론을 사용하는 분리 논리 삼중쌍의 정의는 {anchorRef "Bib-Chargu_e9_raud-et_al_2023"}[\[Charguéraud et al 2023\]]의 기여입니다. 옴니 큰 걸음 의미론은 {anchorRef "Bib-Sch_e4_fer-et_al_2016"}[\[Schäfer et al 2016\]]이 처음 도입했으며, 호어 논리에 응용되었습니다. 이 장 끝부분에서 소개한 "내장된 프레임 규칙" 기법은 {anchorRef "Bib-Birkedal_2c_-Torp-Smith_and_Yang_2006"}[\[Birkedal, Torp-Smith and Yang 2006\]]이 도입했는데, 이들은 고차 프로그래밍 언어를 위한 최초의 분리 논리를 개발했습니다. 그 뒤로 이 기법은 분리 논리의 수많은 형식화에서 성공적으로 쓰여 왔습니다.

```coq
(* 2026-08-24 10:09 *)
```
