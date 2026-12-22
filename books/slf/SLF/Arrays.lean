import VersoManual
import SFVerso
import SLF.Arrays.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Arrays: 배열에 대한 추론" =>
%%%
tag := "Arrays"
file := "Arrays"
number := false
%%%

```coq (links := 1)
Set Implicit Arguments.
From SLF Require Import LibSepReference LibSepTLCbuffer.
#[global] Hint Rewrite conseq_cons' : rew_listx.
Open Scope wp_scope.

Implicit Types P : Prop.
Implicit Types H : hprop.
Implicit Types Q : val→hprop.
Implicit Type p q : loc.
Implicit Type k : nat.
Implicit Type i n : int.
Implicit Type v : val.
Implicit Types z : nat.
```

# 첫 번째 훑어보기
%%%
tag := "Arrays-lab430"
file := "First-Pass"
number := false
%%%

이 장에서는 ML 방식 배열에 대한 연산을 분리 논리에서 명세하는 방법을 설명합니다. ML 계열 언어에서 크기가 `n`인 배열은 크기가 `n+1`인 할당된 블록으로, 배열의 길이를 저장하는 헤더 필드를 하나 가집니다. 배열에 `get` 연산이나 `set` 연산을 수행하려면 프로그래머는 배열 객체를 가리키는 포인터, 즉 헤더 셀의 주소와 함께 연산할 인덱스를 넘겨줍니다.

이 장은 먼저 `harray` `L` `p` 형태의 표현 술어로 표현한 배열의 _큰 풋프린트(large-footprint)_ 연산을 소개합니다. 이어서 같은 연산들에 대한 _작은 풋프린트(small-footprint)_ 명세를 소개하는데, 여기에는 각 셀을 나타내는 `hcell` `v` `p` `i` 형태의 표현 술어와 헤더 필드를 나타내는 `hheader` `p` `n`이라는 술어가 쓰입니다. 흥미롭게도 배열의 길이를 읽는 데에는 헤더 셀 술어 하나만으로 충분합니다.

작은 풋프린트 명세의 장점은 배열 세그먼트 위에서 동작하는 재귀 함수 `quicksort`에 대한 추론을 통해 보여 줄 것입니다. 세그먼트는 힙 술어 `harray_seg` `L` `p` `i`로 기술합니다. 배열 세그먼트를 쓰면 배열에서 재귀 호출과 관계없는 부분을 "프레임으로 떼어 놓을" 수 있습니다.

이 장의 "더 자세히" 부분에서는 위치에서 값으로 가는 유한 맵이라는 힙의 표현을 바탕으로 술어 `hheader`, `hcell`, `hseg`, `harray`를 정의하는 방법을 설명합니다. 이 장의 "선택 사항" 부분에서는 블록 할당과 포인터 연산을 이용해 `make`, `length`, `get`, `set`을 구현하고 검증하는 방법을 보여 줍니다.

## 배열 연산의 큰 풋프린트 명세
%%%
tag := "Arrays-lab431"
number := false
%%%

힙 술어 `harray` `L` `p`는 주소 `p`에 배열이 할당되어 있고 그 원소들이 리스트 `L`로 기술된다는 것을 단언합니다. 지금 단계에서는 이 술어를 공리로 둡시다.

```coq (links := 2)
Parameter harray : ∀ (L:list val) (p:loc), hprop.
```

기본 연산 `val_array_make` `n` `v`는 길이가 `n`이고 모든 셀에 값 `v`가 담긴 새 배열을 할당합니다.

```coq (links := 3)
Parameter val_array_make : val.
```

`val_array_make`의 명세는 길이 `n`이 음수가 아닐 것을 요구합니다. 결과 배열은 값 `v`를 `n`개 복사해 만든 리스트로 기술됩니다. 이 리스트는 보조 함수 `LibList.make` `(abs` `n)` `v`로 만드는데, 여기서 `abs`는 정수 `n`을 자연수로 변환합니다.

```coq (links := 4)
Parameter triple_array_make : ∀ n v,
  n ≥ 0 →
  triple (val_array_make n v)
    \[]
    (funloc p ⇒ harray (LibList.make (abs n) v) p).
```

또는 `make` `n` `v`가 만든 배열을 외연적으로, 즉 길이가 `n`이고 모든 원소가 `v`와 같은 리스트 `L`로 기술할 수도 있습니다.

```coq (links := 5)
Parameter triple_array_make' : ∀ n v,
  n ≥ 0 →
  triple (val_array_make n v)
    \[]
    (funloc p ⇒ \∃ L, harray L p
                 \* \[n = length L]
                 \* \[∀ i, 0 ≤ i < n → LibList.nth (abs i) L = v]).
```

`LibList.make`로 표현한 첫 번째 방식을 쓰는 것의 장점은 곧이어 다시 다루겠습니다.

연산 `val_array_length` `p`는 위치 `p`에 할당된 배열의 길이를 반환합니다.

```coq (links := 6)
Parameter val_array_length : val.
```

`val_array_length`의 명세는 `harray` `L` `p` 형태의 힙 술어를 요구하고, 반환값이 논리적 리스트 `L`의 길이라고 단언합니다. 사후 조건에 `harray` `L` `p`를 다시 적은 것은 연산 도중 배열이 수정되지 않는다는 사실을 나타내기 위해서입니다.

```coq (links := 7)
Parameter triple_array_length : ∀ L p,
  triple (val_array_length p)
    (harray L p)
    (fun r ⇒ \[r = length L] \* harray L p).
```

연산 `val_array_get` `p` `i`는 위치 `p`에 있는 배열의 `i`번째 셀의 내용을 반환합니다.

```coq (links := 8)
Parameter val_array_get : val.
```

`val_array_get`의 명세는 다음과 같습니다. 사전 조건은 배열을 `harray` `L` `p` 형태로 기술하며, 인덱스 `i`가 유효한 범위, 즉 0 이상 `L`의 길이 미만이어야 한다는 전제가 붙습니다. 사후 조건은 결과 값이 리스트 `L`의 `i`번째 원소, 즉 `nth` `(abs` `i)` `L`이라고 단언합니다. 배열이 바뀌지 않으므로 사후 조건에는 이번에도 `harray` `L` `p`를 다시 적습니다.

```coq (links := 9)
Parameter triple_array_get : ∀ L p i,
  0 ≤ i < length L →
  triple (val_array_get p i)
    (harray L p)
    (fun r ⇒ \[r = LibList.nth (abs i) L] \* harray L p).
```

연산 `val_array_set` `p` `i` `v`는 위치 `p`에 있는 배열의 `i`번째 셀의 내용을 갱신합니다.

```coq (links := 10)
Parameter val_array_set : val.
```

`val_array_set`의 명세는 `val_array_get`과 같은 사전 조건, 즉 `harray` `L` `p`와 제약 `0` `≤` `i` `<` `length` `L`을 가집니다. 사후 조건은 갱신된 배열을 `harray` `L'` `p` 형태의 술어로 기술하는데, 여기서 `L'`은 리스트 `L`의 `i`번째 항목을 값 `v`로 갱신한 것, 즉 `update` `(abs` `i)` `v` `L`에 해당합니다.

```coq (links := 11)
Parameter triple_array_set : ∀ L p i v,
  0 ≤ i < length L →
  triple (val_array_set p i v)
    (harray L p)
    (fun _ ⇒ harray (LibList.update (abs i) v L) p).

#[global] Hint Resolve triple_array_get triple_array_set
                       triple_array_make triple_array_length : triple.
```

앞에서 `array_make` 연산의 사후 조건을 진술하는 두 가지 방법을 보았습니다. 하나는 `triple_array_make`처럼 결과를 대응하는 논리적 연산으로 기술하는 방법이고, 다른 하나는 `triple_array_make'`처럼 각 셀의 값을 명시해 결과를 외연적으로 기술하는 방법입니다. 이런 종류의 물음은 여기 `array_make`뿐 아니라 배열을 다루는 수많은 다른 연산에서도 생깁니다. 정해진 규칙은 없지만, 다음과 같은 고려 사항 때문에 우리는 첫 번째 방식을 선호합니다.

첫째로 고려할 점은, `triple_array_make`처럼 사후 조건을 논리적 연산으로 표현하면 명세가 더 간결해진다는 것입니다.

둘째로 고려할 점은 배열을 다루는 일련의 연산에 대해 어떻게 추론하느냐입니다. 예를 들어 다음 프로그램 조각을 생각해 봅시다.

```ocaml
let t = Array.make n v in
t.(i) <- w;
t.(j)
```

논리적 연산을 쓰면 결과 배열을 `nth` `(abs` `j)` `(update` `(abs` `i)` `w` `(make` `n` `v))`로 기술할 수 있습니다. `i` `≠` `j`이면 이 식은 재작성을 통해 `v`로 단순화됩니다. 다시 말해, 모든 추론이 가설을 전혀 쓰지 않고 제자리 재작성만으로 이루어집니다.

외연적 특성화를 쓰면 연산 `Array.make` `n` `v`는 모든 유효한 인덱스 `k`에 대해 `nth` `(abs` `k)` `L` `=` `v`가 성립하는 배열 `L`로 기술됩니다. 같은 방식으로 연산 `Array.set` `t` `i` `w`는 `nth` `(abs` `i)` `L'` `=` `w`이고, `k` `≠` `i`인 모든 유효한 인덱스 `k`에 대해 `nth` `(abs` `k)` `L'` `=` `nth` `(abs` `k)` `L`인 배열 `L'`을 반환한다고 기술될 것입니다. 그러면 최종 값은 `nth` `(abs` `j)` `L'`로 기술됩니다. `i` `≠` `j`라는 가정 아래 이 값이 `v`와 같음을 증명하려면 두 가설을 하나씩 써서 재작성을 두 번 해야 합니다. `nth` `(abs` `j)` `L'`은 `nth` `(abs` `j)` `L`과 같고, 따라서 `v`와 같습니다.

요약하면 두 방식 모두 통합니다. 하지만 프로그램 함수에 대응하는 논리 함수를 쓸 수 있을 때에는 가설이 더 간결해지고, 재작성을 통한 자동 단순화에 더 잘 맞는 경향이 있습니다. 물론 그런 논리 함수를 정의하는 데 부담이 따를 수 있지만, 그 함수가 이미 우리가 쓰는 정리 증명기의 라이브러리에 있다면 부담은 전혀 없습니다.

## 배열 연산의 작은 풋프린트 명세
%%%
tag := "Arrays-lab432"
number := false
%%%

앞에서 소개한 큰 풋프린트 명세는 배열을 조작하는 순차 프로그램을 검증하기에는 충분한 표현력을 갖추고 있지만, 배열의 독립된 두 세그먼트를 동시에 갱신하는 병렬 프로그램을 검증하기에는 너무 제한적입니다. 사실 어떤 순차 프로그램은 검증할 때에도 더 작은 풋프린트를 가진 명세, 즉 배열 전체가 아니라 배열 셀 중 특정 부분집합에 대한 소유권만 요구하는 명세를 쓰는 편이 유리합니다.

예를 들어 분할 정복 방식의 `quicksort` 함수는 주어진 범위의 셀에 있는 원소들을 정렬합니다. `quicksort`는 동시성 함수가 아니지만, 작은 풋프린트 명세를 쓰면 재귀 호출이 대상으로 삼는 세그먼트 바깥의 배열 셀이 수정되지 않고 그대로 남는다는 사실을 명시적으로 진술할 필요가 없어집니다.

아래에서는 개별 셀에 대한 연산과 배열 세그먼트에 대한 연산의 작은 풋프린트 명세를 소개한 다음, quicksort의 증명을 보여 줍니다.

작은 풋프린트 명세는 개별 배열 셀과 헤더 셀에 대한 힙 술어로 표현합니다.

힙 술어 `hcell` `v` `p` `i`는 배열 `p`의 인덱스 `i`에 있는 셀이 값 `v`를 저장하고 있다고 단언합니다.

아래에서 설명하듯이 내부적으로 `hcell` `v` `p` `i`는 `(p+1+i)` `~~>` `v`로 정의할 수 있으며, 여기서 `+1`은 헤더 셀에 해당합니다.

```coq (links := 12)
Parameter hcell : ∀ (v:val) (p:loc) (i:int), hprop.
```

힙 술어 `hheader` `n` `p`는 주소 `p`에 있는 배열의 헤더 셀이 길이 `n`을 저장하고 있다고 단언합니다. 내부적으로 `hheader` `n` `p`는 `p` `~~>` `n`으로 정의할 수 있습니다.

```coq (links := 13)
Parameter hheader : ∀ (n:int) (p:loc), hprop.
```

배열의 길이를 읽으려면 그 배열의 헤더 필드에 연관된 힙 술어만 제공하면 충분합니다. 다시 말해, 배열의 길이를 읽는 데에는 그 배열의 어떤 셀에 대한 소유권도 필요하지 않습니다.

```coq (links := 14)
Parameter triple_array_length_hheader : ∀ n p,
  triple (val_array_length p)
    (hheader n p)
    (fun r ⇒ \[r = (n:int)] \* hheader n p).
```

배열의 어떤 셀을 읽거나 쓰려면 그 셀에 연관된 `hcell` 술어만 제공하면 충분합니다. 헤더 셀이나 배열의 다른 셀을 소유할 필요는 없습니다.

```coq (links := 15)
Parameter triple_array_get_hcell : ∀ p i v,
  triple (val_array_get p i)
    (hcell v p i)
    (fun r ⇒ \[r = v] \* hcell v p i).

Parameter triple_array_set_hcell : ∀ p i v w,
  triple (val_array_set p i v)
    (hcell w p i)
    (fun _ ⇒ hcell v p i).
```

참고: 엄밀히 말하면 ML 런타임은 `get`과 `set` 연산에서 주어진 인덱스가 배열 범위 안에 있는지 확인하는 경계 검사를 수행합니다. 이 경계 검사 연산에는 헤더 필드를 읽는 일이 실제로 포함됩니다. 그러니 `get`과 `set`의 명세에 헤더 셀이 관여해야 할 것처럼 보일 수도 있습니다. 하지만 프로그램의 정확성을 검증하는 데에는 `hheader` 술어를 제공하는 것이 사실 필요하지 않습니다. 반면 _런타임 시스템_을 형식적으로 검증하고자 한다면, 헤더는 읽기 전용 셀이며 이런 셀에 대한 접근 권한은 클라이언트 코드와 런타임 시스템 사이에 "나눌" 수 있다고 주장해야 할 것입니다. 이 "나눔" 메커니즘은 "분수 권한(fractional permissions)"을 써서 실현하는데, 이는 이번 과정의 범위를 살짝 벗어나는 분리 논리 개념입니다.

## 배열 세그먼트에 대한 힙 술어
%%%
tag := "Arrays-lab433"
number := false
%%%

지금까지 `hheader`와 `hcell`로 표현한 작은 풋프린트 명세를 소개했습니다. 하지만 `val_array_make` `n` `v`로 배열을 생성하면 `harray` `L` `p` 형태의 힙 술어가 만들어집니다. 따라서 `harray` 술어를 `hheader` 술어 하나와 `hcell` 술어 여러 개의 분리 논리곱으로 변환하는 방법을 설명하는 일이 남아 있습니다.

보조 술어 `hseg` `L` `p` `j`는 "배열 세그먼트"를 기술합니다. 즉 인덱스 `j`에서 시작하는 연속된 셀들에 대해 술어 `hcell`을 반복한 분리 논리곱을 기술하며, 그 원소들은 리스트 `L`로 기술됩니다. 예를 들어 `hseg` `(x₀::x₁::x₂::nil)` `p` `j`는 `hcell` `x₀` `p` `(j+0)` `\*` `hcell` `x₁` `p` `(j+1)` `\*` `hcell` `x₂` `p` `(j+2)`에 해당합니다. 내부적으로 이는 주소 `p+j`에 있는 헤더 셀을 건너뛴, 주소 `p+1+j`, `p+2+j`, `p+3+j`에 있는 셀들에 해당합니다.

```coq (links := 16)
Fixpoint hseg (L:list val) (p:loc) (j:int) : hprop :=
  match L with
  | nil ⇒ \[]
  | x::L' ⇒ (hcell x p j) \* (hseg L' p (j+1))
  end.
```

리스트 `L`이 비어 있으면 `hseg` `nil` `p` `j`는 빈 힙 술어와 동치입니다. 특히 이것은 `j`가 배열의 유효한 인덱스라고 단언하지 않습니다. (이 보조정리와 다음 보조정리의 증명은 파일 뒷부분에 나옵니다.)

```coq (links := 17)
Parameter hseg_nil : ∀ p j,
  hseg nil p j = \[].
```

리스트 `L`이 원소가 하나뿐인 리스트이면 `hseg` `(v::nil)` `p` `j`는 `hcell` `v` `p` `j`와 동치입니다.

```coq (links := 18)
Parameter hseg_one : ∀ v p j,
  hseg (v::nil) p j = hcell v p j.
```

핵심 결과 하나는 연속된 셀의 범위를 두 부분으로 나누는 방법을 담고 있습니다. 구체적으로, 원소가 `(L₁++L₂)`인 세그먼트를 기술하는 힙 술어는 원소가 `L₁`인 첫 번째 세그먼트를 기술하는 술어와 원소가 `L₂`인 두 번째 세그먼트를 기술하는 또 다른 술어로 나눌 수 있습니다. 아래 진술의 등호가 나타내듯이, 두 부분은 언제든지 다시 원래 형태로 합칠 수 있습니다.

```coq (links := 19)
Parameter hseg_app : ∀ p j L₁ L₂,
    hseg (L₁ ++ L₂) p j
  = hseg L₁ p j \* hseg L₂ p (j + length L₁).
```

프로그램을 검증할 때에는 따름정리 두 개가 편리합니다. 보조정리 `hseg_cons`는 세그먼트의 첫 번째 셀을 떼어 내고, 보조정리 `hseg_last`는 세그먼트의 마지막 셀을 떼어 냅니다.

```coq (links := 20)
Lemma hseg_cons : ∀ v p j L,
  hseg (v::L) p j = hcell v p j \* hseg L p (j+1).
Proof using. auto. Qed.

Lemma hseg_last : ∀ v p j L,
  hseg (L&v) p j = hseg L p j \* hcell v p (j+length L).
Proof using. intros. rewrite hseg_app. rewrite hseg_cons, hseg_nil. xsimpl. Qed.
```

이 두 따름정리는 다시 다른 형태로 바꿔 적을 수 있는데, 이렇게 바꾼 형태는 떼어 낸 머리 셀과 꼬리 셀을 다시 합치는 데 도움이 됩니다.

이 진술들은 오프셋이 구문적으로 `j` `+` `1`이나 `j` `+` `length` `L₁` 형태일 것을 강제하지 않고, 대신 택틱 `math`가 대개 처리할 수 있는 산술 등식을 도입합니다.

```coq (links := 21)
Lemma hseg_cons_r : ∀ L v p j₁ j₂,
  j₂ = j₁ + 1 →
  hcell v p j₁ \* hseg L p j₂ ==> hseg (v::L) p j₁.
Proof using. intros. subst. rewrite* hseg_cons. Qed.

Lemma hseg_app_r : ∀ p L₁ L₂ j₁ j₂,
  j₂ = j₁ + length L₁ →
  hseg L₁ p j₁ \* hseg L₂ p j₂ ==> hseg (L₁ ++ L₂) p j₁.
Proof using. intros. subst. rewrite* hseg_app. Qed.

Lemma hseg_last_r : ∀ v p j L j',
  j' = (j+length L) →
  hseg L p j \* hcell v p j' ==> hseg (L&v) p j.
Proof using. intros. subst. rewrite* hseg_last. Qed.
```

## 세그먼트 기반으로 유도한 배열 연산 명세
%%%
tag := "Arrays-lab434"
number := false
%%%

`quicksort`처럼 배열 세그먼트 위에서 동작하는 프로그램에 대해 추론할 때에는 함수 `make`, `length`, `get`, `set`을 오로지 `hheader`와 `hseg`만으로 명세하는 것이 편리합니다. 앞에서 이미 진술한 보조정리 `triple_array_length_header`는 `length`를 `hheader`로 명세합니다. 나머지 연산에 대해서는 다음과 같이 유도한 명세를 사용합니다.

```coq (links := 22)
 Parameter triple_array_make_hseg : ∀ n v,
  n ≥ 0 →
  triple (val_array_make n v)
    \[]
    (funloc p ⇒ hheader (abs n) p \* hseg (LibList.make (abs n) v) p 0).

Parameter triple_array_get_hseg : ∀ L p i j,
  0 ≤ i - j < length L →
  triple (val_array_get p i)
    (hseg L p j)
    (fun r ⇒ \[r = LibList.nth (abs (i-j)) L] \* hseg L p j).

Parameter triple_array_set_hseg : ∀ L p i j v,
  0 ≤ i - j < length L →
  triple (val_array_set p i v)
    (hseg L p j)
    (fun _ ⇒ hseg (LibList.update (abs (i-j)) v L) p j).
```

## QuickSort의 안전성 검증
%%%
tag := "Arrays-lab435"
number := false
%%%

```coq (links := 23)
Module QuickSort.
Export NotationForVariables.
```

분할 정복 방식의 `quicksort` 함수에 대해 추론하면서 이 세그먼트 기반 명세의 장점을 살펴봅시다. 단순하게 하기 위해 정수 값을 저장하는 배열을 생각합니다. quicksort의 구현은 표준적인 것으로, 보조 함수 `pivot`을 사용합니다. 연산 `pivot` `p` `i` `n`은 배열 `p`에서 인덱스 `i`로 시작하고 원소 `n`개로 이루어진 세그먼트를 처리합니다. 먼저 그 세그먼트에서 임의의 원소 하나를 피벗으로 고릅니다. 그런 다음 세그먼트의 원소들을 재배열하여, 피벗 값보다 작거나 같은 값들과 피벗 값보다 큰 값들을 갈라놓습니다. 그리고 피벗 값이 세그먼트 안에서 최종적으로 저장된 인덱스를 반환합니다.

```ocaml
let pivot p i n = ...
  (* pivot modifies an array p, and returns the index j of a pivot
     value x, with j in the range i ≤ j < i+n, such that elements
     in the range i .. j-1 are smaller than or equal to x, and elements
     in the range j+1 .. i+n-1 are greater than x. *)

(* quicksort sorts an array p on the range of indices i .. i+n-1. *)
let rec quicksort p i n =
  if n > 1 then begin
    let j = pivot p i n in
    let n₁ = j - i in
    quicksort p i n₁;
    quicksort p (j+1) (n-n₁-1)
  end
```

`quicksort`의 완전한 함수적 정확성을 확립하기 전에 준비 운동으로 먼저 안전성과 종료를 확립해 봅시다. 이 논증의 핵심은 배열 세그먼트 명세를 이용해 모든 배열 접근이 유효함을 증명하는 것입니다. 안전성 증명에는 재귀 호출에 걸친 프레임 처리 과정을 포함해, 여기서 작동하는 소유권 추론의 본질이 담겨 있습니다. "더 자세히" 절에서는 이 증명을 일반화하여 `quicksort`가 입력 배열을 올바르게 정렬한다는 것도 보입니다.

먼저 `pivot`입니다.

이 함수의 안전성 명세는 `pivot` `p` `i` `n`이 배열 `p`의 인덱스 `i`에서 시작하는 크기 `n`의 범위 위에서 동작한다고 단언합니다. 이 범위는 사전 조건에서는 리스트 `L`로, 사후 조건에서는 리스트 `L'`로 기술됩니다. 이 리스트 `L'`은 `L₁` `++` `x` `::` `L₂`로 분해되며, 여기서 `x`는 피벗 값을 나타냅니다.

완전한 정확성 증명에서는 더 나아가 `L₁`에는 `x`보다 작은 값만 있고 `L₂`에는 `x` 이상인 값만 있다고 단언할 것이지만, 안전성을 확립하는 데에는 이런 단언이 필요하지 않습니다.

```coq (links := 24)
Parameter val_pivot : val.

Parameter triple_pivot_safety : ∀ p i n L,
  n = length L →
  n ≥ 1 →
  triple (val_pivot p i n)
    (hseg L p i)
    (fun r ⇒ \∃ (j:int), \[r = val_int j] \*
              \∃ (x:int) (L' L₁ L₂:list val), hseg L' p i \* \[
                  length L' = length L
               ∧ L' = L₁ ++ val_int x :: L₂
               ∧ j - i = length L₁ ]).
```

이제 재귀 함수 `quicksort` `p` `i` `n`은 배열 `p`에서 인덱스 `i`로 시작하는 길이 `n`의 세그먼트를 정렬합니다.

```coq (links := 25)
Definition val_quicksort : val :=
  <{ fix 'f 'p 'i 'n ⇒
       let 'b = 'n > 1 in
       if 'b then
         let 'j = val_pivot 'p 'i 'n in
         let 'n₁ = 'j - 'i in
         'f 'p 'i 'n₁;
         let 'i₂ = 'j + 1 in
         let 'n₃ = 'n - 'n₁ in
         let 'n₂ = 'n₃ - 1 in
         'f 'p 'i₂ 'n₂
       end }>.
```

### 연습문제: 별 4개, 표준, 특히 유용 (triple\_quicksort\_safety)
%%%
tag := "Arrays-lab436"
number := false
%%%

`quicksort`가 배열의 다른 셀에 간섭하지 않고 대상 배열 세그먼트 위에서만 동작함을 증명하세요. 이 성질은 아래에 보인 명세로 표현됩니다. 힌트: `pivot` 호출에 대해 추론할 때에는 `xapp` `triple_pivot_safety`를 사용하세요.

```coq (links := 26)
Lemma triple_quicksort_safety : ∀ p i n L,
  n = length L →
  i ≥ 0 →
  triple (val_quicksort p i n)
    (hseg L p i)
    (fun _ ⇒ \∃ L', \[length L' = length L] \* hseg L' p i).
Proof using.
  introv Hn Hi. gen i L. induction_wf IH: (downto 0) n. intros.
 (* 여기를 채우세요 *) Admitted.
☐
```

# 더 자세히
%%%
tag := "Arrays-lab437"
file := "More-Details"
number := false
%%%

## 정렬된 리스트의 형식화
%%%
tag := "Arrays-lab438"
number := false
%%%

```coq (links := 27)
Section SortedLists.
```

위의 안전성 증명을 함수적 정확성 증명으로 다듬으려면 먼저 순열과 정렬됨이라는 개념을 형식화해야 합니다.

술어 `permut` `L` `L'`은 `L'`이 `L`의 순열이라고 단언합니다.

```coq (links := 28)
Inductive permut (A:Type) : list A → list A → Prop :=
  | permut_mid : ∀ L₁ L₂ L₃ L₄,
      permut (L₁ ++ L₂ ++ L₃ ++ L₄) (L₁ ++ L₃ ++ L₂ ++ L₄)
  | permut_trans : ∀ L₃ L₁ L₂,
      permut L₁ L₂ →
      permut L₂ L₃ →
      permut L₁ L₃.
```

술어 `permut`은 반사적이고 대칭적입니다.

```coq (links := 29)
Lemma permut_refl : ∀ A (L:list A),
  permut L L.
Proof using. intros. applys permut_mid (@nil A) (@nil A) (@nil A) L. Qed.

Lemma permut_sym : ∀ A (L₁ L₂: list A),
  permut L₁ L₂ →
  permut L₂ L₁.
Proof using.
  introv M. induction M.
  { applys* permut_mid. }
  { applys* permut_trans IHM2. }
Qed.

#[local] Hint Resolve permut_refl.
```

`L'`이 `L`의 순열이면 `L'`은 `L`과 길이가 같습니다.

```coq (links := 30)
Lemma permut_length : ∀ A (L L':list A),
  permut L L' →
  length L = length L'.
Proof using. introv M. induction M; rew_list in *; try math. Qed.
```

`L₁'`이 `L₁`의 순열이고 `L₂'`이 `L₂`의 순열이면, `L₁'` `++` `L₂'`은 `L₁` `++` `L₂`의 순열입니다.

```coq (links := 31)
Lemma permut_app : ∀ A (L₁ L₂ L₁' L₂':list A),
  permut L₁ L₁' →
  permut L₂ L₂' →
  permut (L₁ ++ L₂) (L₁' ++ L₂').
Proof using.
  introv M₁ M₂. applys permut_trans (L₁' ++ L₂).
  { clear M₂. induction M₁.
    { rew_list. applys permut_mid. }
    { applys* permut_trans IHM1_2. } }
  { clear M₁. induction M₂.
    { repeat rewrite <- (app_assoc L₁'). applys permut_mid. }
    { applys* permut_trans IHM2_2. } }
Qed.
```

`cons`와 `last`에 대한 유용한 따름정리입니다.

```coq (links := 32)
Lemma permut_cons : ∀ A (x:A) L₁ L₁',
  permut L₁ L₁' →
  permut (x :: L₁) (x :: L₁').
Proof using. intros. applys* permut_app (x::nil) L₁ (x::nil) L₁'. Qed.

Lemma permut_last : ∀ A (x:A) L₁ L₁',
  permut L₁ L₁' →
  permut (L₁ & x) (L₁' & x).
Proof using. intros. applys* permut_app L₁ (x::nil) L₁' (x::nil). Qed.
```

이웃한 두 원소를 맞바꾸거나 첫 번째 원소를 마지막 위치로 옮겨도 올바른 순열이 됩니다.

```coq (links := 33)
Lemma permut_swap_first_two : ∀ A (x y : A) (L:list A),
  permut (x :: y :: L) (y :: x :: L).
Proof using.
  intros. applys permut_mid (@nil A) (x::nil) (y::nil) L.
Qed.

Lemma permut_swap_first_last : ∀ A (x : A) (L:list A),
  permut (x::L) (L&x).
Proof using.
  intros. applys_eq (>> permut_mid (@nil A) (x::nil) L (@nil A)). rew_list*.
Qed.
```

어떤 성질 `P`가 리스트 `L`의 모든 원소에 대해 성립하면, `L`의 어떤 순열의 모든 원소에 대해서도 성립합니다.

```coq (links := 34)
Lemma permut_Forall : ∀ A (P:A→Prop) L L',
  Forall P L →
  permut L L' →
  Forall P L'.
Proof using.
  introv N M. gen N. induction M; intros; auto.
  { repeat rewrite Forall_app_eq in *. autos*. }
Qed.
```

술어 `sorted` `L`은 `L`이 정렬된 정수 리스트라고 단언합니다.

```coq (links := 35)
Inductive sorted : list int → Prop :=
  | sorted_nil :
     sorted nil
  | sorted_one : ∀ x,
     sorted (x :: nil)
  | sorted_cons : ∀ x y L,
     x ≤ y →
     sorted (y :: L) →
     sorted (x :: y :: L).
```

명제 `list_of_gt` `x` `L`은 `L`의 모든 원소가 `x`보다 크다고 단언합니다. 대칭적으로, 명제 `list_of_le` `x` `L`은 `L`의 모든 원소가 `x`보다 크지 않다고 단언합니다.

```coq (links := 36)
Definition list_of_gt (x:int) (L:list int) : Prop :=
  Forall (fun y ⇒ y > x) L.

Definition list_of_le (x:int) (L:list int) : Prop :=
  Forall (fun y ⇒ y ≤ x) L.
```

정렬 알고리즘을 검증하는 데 핵심이 되는 보조정리 두 개를 아래에 진술합니다.

첫째, `L`이 정렬되어 있을 때 `L`의 원소들보다 크지 않은 원소 `x`를 `L`의 맨 앞에 붙이면 정렬된 리스트가 됩니다.

```coq (links := 37)
Lemma sorted_cons_gt : ∀ x L,
  list_of_gt x L →
  sorted L →
  sorted (x :: L).
Proof using.
  introv N M. destruct L as [|].
  { applys sorted_one. }
  { lets (Hv&_): Forall_cons_inv N. applys* sorted_cons. math. }
Qed.
```

둘째, `L₁`이 정렬된 리스트이고, `x`가 `L₁`의 원소들보다 작지 않으며, `x::L₂`가 정렬된 리스트이면, `L₁` `++` `x` `::` `L₂`는 정렬되어 있습니다.

```coq (links := 38)
Lemma sorted_app_le : ∀ x L₁ L₂,
  list_of_le x L₁ →
  sorted L₁ →
  sorted (x :: L₂) →
  sorted (L₁ ++ x :: L₂).
Proof using.
  introv N M₁ M₂. induction M₁; rew_list in *. { auto. }
  { lets (Hv&_): Forall_cons_inv N. applys* sorted_cons. }
  { lets (_&N'): Forall_cons_inv N. applys* sorted_cons. }
Qed.

End SortedLists.
```

## 정수 값 배열의 형식화
%%%
tag := "Arrays-lab439"
number := false
%%%

`quicksort`를 비롯해 정수 리스트를 조작하는 함수들을 명세하려면, 정수 리스트(타입 `list` `int`)를 값 리스트(타입 `list` `val`)로 변환하는 변환 함수 `vals_int`를 도입하는 것이 유용합니다.

특히 `hseg` `(vals_int` `L)` `p` `i`는 정수 값을 담고 있는 배열 세그먼트를 기술합니다.

```coq (links := 39)
Definition vals_int (L:list int) : list val :=
  LibList.map val_int L.
```

`vals_int`에 대한 추론을 쉽게 하기 위해, 아래에 진술한 재작성 규칙들을 택틱 `rew_list`와 `rew_listx`에 추가합니다. 이 택틱들은 Rocq의 `autorewrite` 택틱을 이용해 정규화를 수행합니다. 이상적으로는 리스트에 관한 모든 재작성 규칙을 `rew_list`라는 택틱 하나로 처리하면 좋을 것입니다. 안타깝게도 `autorewrite`는 큰 재작성 규칙 데이터베이스를 다룰 때 곤란할 만큼 느립니다. 그래서 TLC 라이브러리는 2단 구성을 택합니다. 택틱 `rew_list`는 가장 자주 쓰이는 재작성 규칙만 다루고, 택틱 `rew_listx`는 더 느리지만 모든 재작성 규칙을 다룹니다.

```coq (links := 40)
Lemma vals_int_nil :
  vals_int nil = nil.
Proof using. intros. unfold vals_int. rew_listx*. Qed.

Lemma vals_int_cons : ∀ x L,
  vals_int (x :: L) = val_int x :: vals_int L.
Proof using. intros. unfold vals_int. rew_listx*. Qed.

Lemma vals_int_app : ∀ L₁ L₂,
  vals_int (L₁ ++ L₂) = vals_int L₁ ++ vals_int L₂.
Proof using. intros. unfold vals_int. rew_listx*. Qed.

Lemma vals_int_last : ∀ x L,
  vals_int (L & x) = vals_int L & val_int x.
Proof using. intros. unfold vals_int. rew_listx*. Qed.

Lemma length_vals_int : ∀ L,
  length (vals_int L) = length L.
Proof using. intros. unfold vals_int. rew_listx*. Qed.

#[export] Hint Rewrite vals_int_nil vals_int_cons vals_int_app
    vals_int_last length_vals_int : rew_list.
#[export] Hint Rewrite vals_int_nil vals_int_cons vals_int_app
    vals_int_last length_vals_int : rew_listx.
```

## Quicksort의 함수적 정확성
%%%
tag := "Arrays-lab440"
number := false
%%%

`quicksort`를 검증하려면 `pivot` 함수의 명세를 다듬어 함수적 정확성 성질까지 포함하도록 해야 합니다.

pivot 연산의 사후 조건은 세그먼트의 원소들을 리스트 `L'`로 기술합니다. 이 리스트는 `L₁` `++` `x` `::` `L₂`로 분해되며, 여기서 `x`는 피벗에 해당합니다. 이번에는 단언 `list_of_le` `x` `L₁`과 `list_of_gt` `x` `L₂`도 포함됩니다.

```coq (links := 41)
Parameter triple_pivot : ∀ n p i L,
  n = length L →
  n ≥ 1 →
  triple (val_pivot p i n)
    (hseg (vals_int L) p i)
    (fun r ⇒ \∃ j, \[r = val_int j] \*
              \∃ x L' L₁ L₂, hseg (vals_int L') p i \* \[
                  permut L L'
               ∧ L' = L₁ ++ x :: L₂
               ∧ j - i = length L₁
               ∧ list_of_le x L₁
               ∧ list_of_gt x L₂ ]).
```

### 연습문제: 별 5개, 표준, 선택 (triple\_quicksort)
%%%
tag := "Arrays-lab441"
number := false
%%%

`quicksort`가 인자로 지정된 배열 세그먼트를 정렬함을 증명하세요. 힌트: `xapp` `triple_pivot`을 사용하세요.

```coq (links := 42)
Lemma triple_quicksort : ∀ p i n L,
  n = length L →
  i ≥ 0 →
  triple (val_quicksort p i n)
    (hseg (vals_int L) p i)
    (fun _ ⇒ \∃ L', \[permut L L' ∧ sorted L']
                          \* hseg (vals_int L') p i).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

함수 `quicksort_full` `p`는 주소 `p`에 있는 배열에 저장된 모든 원소를 정렬합니다.

```coq (links := 43)
Definition val_quicksort_full : val :=
  <{ fun 'p ⇒
       let 'n = val_array_length 'p in
       val_quicksort 'p 0 'n }>.
```

술어 `harray` `L` `p`는 헤더가 리스트 `L`의 길이를 저장한다는 사실을 나타내는 `hheader` `(length` `L)` `p`와, 배열의 첫 번째 셀부터 마지막 셀까지 이어지는 "전체" 배열 세그먼트를 기술하는 `hseg` `L` `p` `0`의 논리곱으로 정의됩니다.

```coq (links := 44)
Parameter harray_eq : ∀ p L,
  harray L p = \∃ n, \[n = length L] \* hheader n p \* hseg L p 0.
```

### 연습문제: 별 2개, 표준, 선택 (triple\_quicksort\_full)
%%%
tag := "Arrays-lab442"
number := false
%%%

`val_quicksort_full`이 배열을 정렬함을 증명하세요. 힌트: `harray`와 `hseg` 사이를 변환하려면 `harray_eq`에 대해 `xchange`와 `xchange` `<-`를 사용하세요.

```coq (links := 45)
Lemma triple_quicksort_full : ∀ p L,
  triple (val_quicksort_full p)
    (harray (vals_int L) p)
    (fun _ ⇒ \∃ L', \[permut L L' ∧ sorted L']
              \* harray (vals_int L') p).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 46)
End QuickSort.
```

## `hheader`와 `hcell`의 실현
%%%
tag := "Arrays-lab443"
number := false
%%%

```coq (links := 47)
Module Realization.
```

지금까지 술어 `hheader`와 `hcell`은 공리로 두었습니다. 이제 이 술어들을 `heap` 타입인 메모리 상태의 구체적인 표현을 바탕으로 어떻게 실현할 수 있는지 보여 드리겠습니다. 그러면 술어 `hseg`와 `harray`는 `hheader`와 `hcell` 위에 정의할 수 있습니다.

ML 프로그램에서 할당된 블록의 표준 메모리 배치를 따라, 크기가 `n`인 ML 방식 배열을 크기가 `n+1`인 메모리 블록으로 표현합니다. "헤더 셀"이라고 부르는 첫 번째 셀에는 배열의 길이를 저장합니다. 나머지 셀에는 배열의 원소들을 저장합니다.

힙 술어 `hheader` `n` `p`는 위치 `p`에 있고 내용이 `n`인 셀을 기술합니다. 배열을 사용하는 프로그램에 대해 추론할 때 `hheader`의 정의는 불투명하다는 점을 떠올려 봅시다. 따라서 프로그래머가 헤더 필드를 수정하는 코드에 대해 추론하려 들 위험은 없습니다.

```coq (links := 48)
Definition hheader (n:int) (p:loc) : hprop :=
  p ~~> (val_int n).
```

Rocq의 `fold` 연산은 사용자가 기대하는 대로 적용되는 일이 드물기 때문에, `hheader`의 정의를 등식으로 다시 쓴 보조정리를 진술합니다. 이 보조정리를 써서 `rewrite`를 수행하면 방향에 따라 `unfold` 연산이나 `fold` 연산에 해당하는 효과를 얻습니다. 더 일반적으로, 모든 표현 술어에 대해 그 정의를 등식으로 다시 써 두기를 강력히 권장합니다.

```coq (links := 49)
Lemma hheader_eq : ∀ p n,
  (hheader n p) = (p ~~> (val_int n)).
Proof using. auto. Qed.
```

술어 `hcell` `v` `p` `i`는 주소 `p`에 있는 배열의 인덱스 `i`에 있는 셀이 값 `p`를 저장하고 있다고 단언합니다. 앞에서는 이 술어를 메모리에서 주소 `p+1+i`에 있는 셀이 값 `v`를 저장하고 있다고 단언하는 것으로 비형식적으로 정의했습니다. 따라서 일차 근사로는 술어 `hcell` `v` `p` `i`를 `(p` `+` `1` `+` `abs` `i)` `~~>` `v`로 정의할 수 있습니다. 실제 정의에는 단언 `i` `≥` `0`도 들어 있는데, 이는 `i`가 유효한 인덱스를 가리키고 `p` `+` `1` `+` `abs` `i`가 기대한 오프셋을 계산한다는 것을 보장하기 위해서입니다.

```coq (links := 50)
Definition hcell (v:val) (p:loc) (i:int) : hprop :=
  ((p + 1 + abs i)%nat ~~> v) \* \[i ≥ 0].
```

다음 보조정리는 정의를 접거나 펼치는 데 유용합니다.

```coq (links := 51)
Lemma hcell_eq : ∀ v p i,
  (hcell v p i) = ((p + 1 + abs i)%nat ~~> v) \* \[i ≥ 0].
Proof using. auto. Qed.
```

이 보조정리는 `hcell` `v` `p` `i`로부터 성질 `i` `≥` `0`을 추출합니다.

```coq (links := 52)
Lemma hcell_nonneg : ∀ v p i,
  hcell v p i ==> hcell v p i \* \[i ≥ 0].
Proof using. unfold hcell. xsimpl*. Qed.
```

## `hseg`와 `harray`의 실현
%%%
tag := "Arrays-lab444"
number := false
%%%

배열 세그먼트에 대한 힙 술어 `hseg`는 앞서 제시한 대로 `hcell`을 이용해 정의할 수 있습니다.

```coq (links := 53)
Fixpoint hseg (L:list val) (p:loc) (j:int) : hprop :=
  match L with
  | nil ⇒ \[]
  | x::L' ⇒ (hcell x p j) \* (hseg L' p (j+1))
  end.
```

배열 전체에 대한 술어 `harray`는 헤더 셀을 기술하는 `hheader` 술어와 배열의 내용 전체를 덮는 `hseg`의 쌍으로 정의할 수 있습니다.

```coq (links := 54)
Definition harray (L:list val) (p:loc) : hprop :=
  hheader (length L) p \* hseg L p 0.
```

보조정리 `harray_eq`는 `harray`를 접거나 펼치는 데 쓸 수 있습니다.

```coq (links := 55)
Lemma harray_eq : ∀ p L,
  harray L p = \∃ n, \[n = length L] \* hheader n p \* hseg L p 0.
Proof using. unfold harray. xsimpl*. { intros; subst*. } Qed.
```

`hseg` `L` `p` `j`에 관한 성질을 증명하다 보면 `hseg` `L` `p` `j₁`과 `hseg` `L` `p` `j₂`가 서로 맞지 않는 상황을 자주 만나는데, 이때 `j₁`과 `j₂`는 같다고 증명할 수는 있지만 단일화되지는 않습니다. 증명을 어지럽히지 않으려면 다음 보조정리와 그에 연관된 힌트가 아주 유용합니다.

```coq (links := 56)
Lemma hseg_start_eq : ∀ L p j₁ j₂,
  j₁ = j₂ →
  hseg L p j₁ ==> hseg L p j₂.
Proof using. intros. subst*. Qed.

#[local] Hint Extern 1 (hseg ?L ?p ?j₁ ==> hseg ?L ?p ?j₂) ⇒
  apply hseg_start_eq; math.
```

이제 이 장의 앞부분에서 소개하고 사용했던 보조정리 `hseg_nil`, `hseg_one`, `hseg_cons`를 증명합니다.

```coq (links := 57)
Lemma hseg_nil : ∀ p j,
  hseg nil p j = \[].
Proof using. auto. Qed.

Lemma hseg_one : ∀ v p j,
  hseg (v::nil) p j = hcell v p j.
Proof using. intros. simpl. xsimpl*. Qed.

Lemma hseg_cons : ∀ v p j L,
  hseg (v::L) p j = hcell v p j \* hseg L p (j+1).
Proof using. intros. simpl. xsimpl*. Qed.
```

### 연습문제: 별 3개, 표준, 특히 유용 (hseg\_app)
%%%
tag := "Arrays-lab445"
number := false
%%%

배열 세그먼트에 대한 분할 보조정리를 증명하세요. 힌트: 리스트 연산을 단순화하는 데에는 `rew_list`가 도움이 됩니다. `xsimpl`이 `hprop`에 대한 등식을 증명하는 데 도움이 된다는 것을 떠올려 봅시다.

```coq (links := 58)
Lemma hseg_app : ∀ L₁ L₂ p j,
    hseg (L₁ ++ L₂) p j
  = hseg L₁ p j \* hseg L₂ p (j + length L₁).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

## 배열 세그먼트에 대한 초점 보조정리
%%%
tag := "Arrays-lab446"
number := false
%%%

술어 `harray` `L` `p`가 주어졌을 때 인덱스 `i`에 있는 셀을 떼어 내는 것, 즉 `0` `≤` `i` `<` `length` `L`이고 `v` `=` `LibList.nth` `(abs` `i)` `L`인 술어 `hcell` `v` `p` `i`를 추출하는 것이 유용할 때가 있습니다. 술어 `hcell` `v` `p` `i`를 "돌려주면" 원래 술어 `harray` `L` `p`로 되돌아갈 수 있습니다.

```coq (links := 59)
Parameter harray_focus_read' : ∀ i L p,
  0 ≤ i < length L →
      harray L p
  ==> let v := LibList.nth (abs i) L in
      (hcell v p i) \* (hcell v p i \−∗ harray L p).
```

위의 보조정리는 "초점(focus)" 보조정리, 또는 Rust의 용어로는 "빌림(borrowing)" 보조정리라고 부르는데, 인덱스 `i`에 있는 "초점이 맞춰진" 셀을 읽는 것만 지원하고 셀의 내용을 수정하는 것은 허용하지 않습니다. 실제로 `hcell` `v` `p` `i`가 `hcell` `w` `p` `i`로 갱신되고 나면 마법 지팡이(magic wand) `hcell` `v` `p` `i` `\−∗` `harray` `L` `p`를 더 이상 활용할 수 없습니다.

다행히 초점 보조정리를 갱신까지 지원하는 형태로 일반화하는 것은 간단합니다. 아래에 보인 일반적인 초점 보조정리는, 갱신 연산이 일어날 수 있는 경우 그 뒤에 셀 `i`가 담고 있을 수 있는 값 `w`에 대한 전칭 양화를 이용합니다.

```coq (links := 60)
Parameter harray_focus' : ∀ i L p,
  0 ≤ i < length L →
      harray L p
  ==> let v := LibList.nth (abs i) L in
         (hcell v p i)
      \* (\∀ w, hcell w p i \−∗ harray (LibList.update (abs i) w L) p).
```

초점 보조정리는 결정적으로 유용합니다. 이것이 없다면 지루한 분할과 병합 단계를 여러 번 되풀이해야 할 것입니다.

### 연습문제: 별 4개, 표준, 특히 유용 (hseg\_focus)
%%%
tag := "Arrays-lab447"
number := false
%%%

배열 _세그먼트_에 대한 다음 초점 보조정리를 증명하세요. 힌트: 귀납법에 의한 증명도 가능하지만, `LibList.list_middle_inv`, `LibList.nth_middle`, `LibList.update_middle`을 활용하면 더 간단하게 증명할 수 있습니다. 또한 보조정리 `Inhab_val`이 `Inhab` `val`을 증명한다는 것을 떠올려 봅시다.

```coq (links := 61)
Lemma hseg_focus_relative : ∀ (k:nat) L p j,
  0 ≤ k < length L →
      hseg L p j
  ==> let v := LibList.nth k L in
         hcell v p (j+k)
      \* (\∀ w, hcell w p (j+k) \−∗ hseg (LibList.update k w L) p j).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 62)
Arguments hseg_focus_relative : clear implicits.
```

위의 진술에서 `k`는 세그먼트의 시작점을 기준으로 한 상대 인덱스입니다. 초점 보조정리는 절대 인덱스로도 표현할 수 있습니다. 아래에서 `i`는 대상 세그먼트 안에 있는 유효한 배열 인덱스를 나타냅니다.

```coq (links := 63)
Lemma hseg_focus : ∀ i L p j,
  0 ≤ i-j < length L →
      hseg L p j
  ==> let v := LibList.nth (abs (i-j)) L in
         hcell v p i
      \* (\∀ w, hcell w p i \−∗ hseg (LibList.update (abs (i-j)) w L) p j).
Proof using.
  introv Hk. xchange (hseg_focus_relative (abs (i-j))). { math. }
  math_rewrite (j + abs (i - j) = i). xsimpl.
Qed.

Arguments hseg_focus : clear implicits.
```

`harray`에 대한 최종 초점 보조정리는 `hseg`에 대한 초점 보조정리로부터 유도할 수 있습니다.

```coq (links := 64)
Lemma harray_focus : ∀ i L p,
  0 ≤ i < length L →
      harray L p
  ==> let v := LibList.nth (abs i) L in
         hcell v p i
      \* (\∀ w, hcell w p i \−∗ harray (LibList.update (abs i) w L) p).
Proof using.
  introv Hi. unfold harray. xchange (hseg_focus i). { math. }
  math_rewrite (i - 0 = i). xsimpl. intros w.
  xchange (hforall_specialize w). xsimpl.
  rewrite* LibList.length_update.
Qed.

Arguments harray_focus : clear implicits.
```

### 연습문제: 별 3개, 표준, 선택 (harray\_focus\_read)
%%%
tag := "Arrays-lab448"
number := false
%%%

"초점-읽기" 보조정리가 초점 보조정리의 일반형인 `harray_focus`의 직접적인 결과임을 증명하세요. 힌트: `LibList.update_nth_same`을 사용하세요.

```coq (links := 65)
Lemma harray_focus_read : ∀ i L p,
  0 ≤ i < length L →
      harray L p
  ==> let v := LibList.nth (abs i) L in
      hcell v p i \* (hcell v p i \−∗ harray L p).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 66)
Arguments harray_focus_read : clear implicits.
```

# 선택 사항
%%%
tag := "Arrays-lab449"
file := "Optional-Material"
number := false
%%%

이 절에서는 블록 할당과 포인터 연산 같은 더 저수준의 기본 연산을 이용해 배열 연산을 구현하는 방법을 보여 줍니다.

## 포인터 연산의 의미론
%%%
tag := "Arrays-lab450"
number := false
%%%

연산 `val_ptr_add` `p` `n`은 포인터 `p`와 정수 `n`에 적용되어 주소 `p+n`을 반환합니다. 다시 말해, 위치 `p`에 있는 셀에서 `n`번째 뒤에 있는 셀의 주소를 계산합니다. `val_ptr_add`는 언어의 기본 연산이라고 가정합니다.

```coq (links := 67)
Parameter val_ptr_add : prim.
```

포인터 덧셈의 평가 규칙과 일반적인 명세를 아래에 보입니다. 둘 다 `p+n`이 음이 아닌 정수일 것을 요구합니다.

```coq (links := 68)
Parameter eval_ptr_add : ∀ p n s Q,
  p + n ≥ 0 →
  Q (val_loc (abs (p + n))) s →
  eval s (val_ptr_add (val_loc p) (val_int n)) Q.

Lemma triple_ptr_add : ∀ (p:loc) (n:int),
  p + n ≥ 0 →
  triple (val_ptr_add p n)
    \[]
    (fun r ⇒ \[r = val_loc (abs (p + n))]).
Proof using.
  introv R Hs. applys* eval_ptr_add. lets ->: hempty_inv Hs.
  applys hpure_intro. auto.
Qed.
```

TLC 라이브러리가 제공하는 `math` 택틱이 `val_ptr_add` 호출에 쓰이는 `p+n` 형태의 식을 포함한 목표에서 잘 동작하게 하려면 약간의 조정이 필요합니다. `math` 택틱의 훅 하나를 인스턴스화하여, 이 택틱이 `loc`을 투명한 타입으로 취급하도록 등록합니다.

```coq (links := 69)
Ltac is_additional_arith_type T ::=
  match T with
  | loc ⇒ constr:(true)
  end.
```

이번 과정에서는 포인터를 음이 아닌 개수의 셀만큼 옮기기만 하면 됩니다. 아래에 `p+n` `≥` `0` 대신 전제 `n` `≥` `0`을 쓰는 단순화된 명세를 보입니다.

```coq (links := 70)
Lemma triple_ptr_add_nonneg : ∀ (p:loc) (n:int),
  n ≥ 0 →
  triple (val_ptr_add p n)
    \[]
    (fun r ⇒ \[r = val_loc (p + abs n)%nat]).
Proof using.
  introv Hn. applys triple_conseq triple_ptr_add.
  { math. } { xsimpl. } { xsimpl. intros ? →. fequal. math. }
Qed.

#[export]Hint Resolve triple_ptr_add_nonneg : triple.
```

## 저수준 블록 할당의 의미론
%%%
tag := "Arrays-lab451"
number := false
%%%

연산 `val_alloc` `n`은 연속된 셀 `n`개로 이루어진 블록을 할당합니다. 상태 `sa`에서 시작해 `sb`와 `sa`의 합집합으로 기술되는 상태를 만들어 내는데, 여기서 `sb`는 연속된 셀 `n`개로 이루어집니다. 아래에 보인 평가 규칙에서 `Fmap.conseq` `...` `p`는 위치 `p`에서 시작하고 내용이 리스트 `L`로 기술되는 셀 범위를 가진 상태를 만듭니다. 이 셀들은 각각 특수한 값 `val_uninit`을 내용으로 가진다고 명세됩니다.

```coq (links := 71)
Parameter val_alloc : val.

Parameter eval_alloc : ∀ n sa Q,
  n ≥ 0 →
  (∀ p sb,
    sb = Fmap.conseq (LibList.make (abs n) val_uninit) p →
    p ≠ null →
    Fmap.disjoint sa sb →
    Q (val_loc p) (sb \u sa)) →
  eval sa (val_alloc (val_int n)) Q.
```

`val_alloc`의 명세는 연속된 셀의 범위, 즉 `Fmap.conseq` `L` `p`가 만들어 내는 힙을 기술하는 힙 술어 `hrange` `L` `p`를 이용해 표현합니다. `hrange`의 재귀적 정의는 `hseg`의 정의와 구조가 비슷합니다.

```coq (links := 72)
Fixpoint hrange (L:list val) (p:loc) : hprop :=
  match L with
  | nil ⇒ \[]
  | x::L' ⇒ (p ~~> x) \* (hrange L' (p+1)%nat)
  end.

Lemma hrange_intro : ∀ L p,
  (hrange L p) (Fmap.conseq L p).
Proof using.
  intros L. induction L as [|L']; intros; rew_listx.
  { applys hempty_intro. }
  { simpl. applys hstar_intro.
    { applys* hsingle_intro. }
    { applys IHL. }
    { applys Fmap.disjoint_single_conseq. left. math. } }
Qed.
```

그러면 할당 연산 `val_alloc`은 초기화되지 않은 값들의 리스트에 대해 `hrange`로 기술되는 힙을 만들어 낸다고 명세됩니다. 참고: ML에서는 초기화되지 않은 값이 프로그래머에게 결코 노출되지 않습니다. `val_alloc`은 런타임 시스템이 내부적으로만 호출하도록 만든 것입니다.

```coq (links := 73)
Lemma triple_alloc : ∀ n,
  n ≥ 0 →
  triple (val_alloc n)
    \[]
    (funloc p ⇒ hrange (LibList.make (abs n) val_uninit) p \* \[p ≠ null]).
Proof using.
  introv Hn Hsa. applys* eval_alloc. intros p sb Esb Hp D.
  lets ->: hempty_inv Hsa. applys hexists_intro p.
  rewrite hstar_hpure_l. split*. rewrite Fmap.union_empty_r.
  rewrite hstar_hpure_r. split*. subst sb. applys* hrange_intro.
Qed.

#[export]Hint Resolve triple_alloc : triple.
```

## 배열의 저수준 구현
%%%
tag := "Arrays-lab452"
number := false
%%%

이제 런타임 시스템이 배열에 대한 연산 `length`, `get`, `set`, `make`를 어떻게 구현할 수 있는지 설명할 준비가 되었습니다. 메모리 블록을 할당하고 포인터 오프셋을 계산하는 데에는 `val_alloc`과 `val_ptr_add`를, 개별 메모리 셀을 읽고 쓰는 데에는 `val_get`과 `val_set`을 사용합니다.

```coq (links := 74)
Import NotationForVariables.
```

배열의 `length`를 얻는 연산은 그 배열의 헤더 필드에 저장된 정수를 읽는 것으로 구현합니다.

```coq (links := 75)
Definition val_array_length : val :=
  <{ fun 'p ⇒ val_get 'p }>.
```

배열 셀을 읽는 연산 `val_array_get` `p` `i`는 위치 `p` `+` `1` `+` `abs` `i`에서 읽는 것으로 구현합니다.

```coq (links := 76)
Definition val_array_get : val :=
  <{ fun 'p 'i ⇒
       let 'p₁ = val_ptr_add 'p 1 in
       let 'q = val_ptr_add 'p₁ 'i in
       val_get 'q }>.
```

배열 셀을 읽는 연산 `val_array_set` `p` `i` `v`는 위치 `p` `+` `1` `+` `abs` `i`에 `v`를 쓰는 것으로 구현합니다.

```coq (links := 77)
Definition val_array_set : val :=
  <{ fun 'p 'i 'v ⇒
       let 'p₁ = val_ptr_add 'p 1 in
       let 'q = val_ptr_add 'p₁ 'i in
       val_set 'q 'v }>.
```

보조 함수 `fill`은 `make`를 구현하는 데 쓰입니다. 연산 `fill` `p` `i` `n` `v`는 배열 `p`에서 인덱스 `i`로 시작하는 범위를 값 `v`의 복사본 `n`개로 채웁니다. 아래 코드는 `fill`의 단순한 재귀 구현입니다.

```coq (links := 78)
Definition val_array_fill : val :=
  <{ fix 'f 'p 'i 'n 'v ⇒
       let 'b = 'n > 0 in
       if 'b then
         val_array_set 'p 'i 'v;
         let 'm = 'n - 1 in
         let 'j = 'i + 1 in
         'f 'p 'j 'm 'v
       end }>.
```

연산 `val_array_make` `n` `v`는 값 `v`의 복사본으로 채워진 길이 `n`의 배열을 생성합니다. 이 연산은 새 주소 `p`에 길이 `n+1`의 블록을 할당한 다음, 헤더에 값 `n`을 쓰고, `fill` `p` `0` `n` `v`를 호출해 배열 `p`의 셀 `n`개를 값 `v`의 복사본으로 채우는 것으로 구현합니다.

```coq (links := 79)
Definition val_array_make : val :=
  <{ fun 'n 'v ⇒
       let 'm = 'n + 1 in
       let 'p = val_alloc 'm in
       val_set 'p 'n;
       val_array_fill 'p 0 'n 'v;
       'p }>.
```

## 배열에 대한 저수준 연산의 검증
%%%
tag := "Arrays-lab453"
number := false
%%%

이제 앞에서 소개한 `length`, `get`, `set`, `make`의 구현이 이 장 앞부분에서 공리로 둔 명세를 실제로 만족함을 증명할 수 있습니다. 이 증명들을 위해서는 `hheader`의 정의를 투명하게 설정해야 합니다.

```coq (links := 80)
Global Transparent hheader.
```

또한 `val_ptr_add`와 `val_alloc` 호출에서 생기는 산술 사전 조건을 자동으로 처리하도록 `xapp`을 위한 힌트를 추가합니다.

```coq
#[local] Hint Extern 1 (_ ≥ _) ⇒ math : triple.
```

더 나아가 Rocq 택틱 뒤에 붙는 "\*" 접미사의 동작을 바꾸어, 이 기호가 `eauto`를 호출하는 대신 `eauto` `with` `maths`를 호출하도록 합니다.

```coq
Local Ltac auto_star ::= eauto with maths.
```

다음은 작은 풋프린트 명세의 증명입니다.

```coq (links := 81)
Lemma triple_array_length_hheader : ∀ n p,
  triple (val_array_length p)
    (hheader n p)
    (fun r ⇒ \[r = n] \* hheader n p).
Proof using. xwp. unfold hheader. xapp. xsimpl*. Qed.

Lemma triple_array_get_hcell : ∀ v p i,
  triple (val_array_get p i)
    (hcell v p i)
    (fun r ⇒ \[r = v] \* hcell v p i).
Proof using.
  xwp. unfold hcell. xpull. intros Hi. xapp. xapp. xapp. xsimpl*.
Qed.

Lemma triple_array_set_hcell : ∀ p i v w,
  triple (val_array_set p i v)
    (hcell w p i)
    (fun _ ⇒ hcell v p i).
Proof using.
  xwp. unfold hcell. xpull. intros Hi. xapp. xapp. xapp. xsimpl*.
Qed.
```

그다음은 배열 세그먼트(`hseg`) 위에서 동작하는 명세의 증명입니다.

```coq (links := 82)
Lemma triple_array_get_hseg : ∀ L p i j,
  0 ≤ i - j < length L →
  triple (val_array_get p i)
    (hseg L p j)
    (fun r ⇒ \[r = LibList.nth (abs (i-j)) L] \* hseg L p j).
Proof using.
  introv M. xtriple. xchange* (hseg_focus i).
  xapp triple_array_get_hcell.
  xchange (hforall_specialize (nth (abs (i - j)) L)).
  rewrite* update_nth_same. { xsimpl*. }
Qed.

Lemma triple_array_set_hseg : ∀ L p i j v,
  0 ≤ i - j < length L →
  triple (val_array_set p i v)
    (hseg L p j)
    (fun _ ⇒ hseg (LibList.update (abs (i-j)) v L) p j).
Proof using.
  introv M. xtriple. xchange* (hseg_focus i).
  xapp triple_array_set_hcell. xchange (hforall_specialize v).
Qed.

Lemma hseg_eq_hrange : ∀ L p,
  hseg L p 0 = hrange L (p+1)%nat.
Proof using.
  asserts M: (∀ L (k:nat) p, hseg L p k = hrange L (p+1+k)%nat).
  { intros L. induction L; intros; simpl.
    { auto. }
    { math_rewrite (p + 1 + k + 1 = p + 1 + (k + 1))%nat.
      rewrite <- IHL. unfold hcell. xsimpl.
      { intros _. applys himpl_of_eq; fequals_rec; math. }
      { math. }
      { applys himpl_of_eq; fequals_rec; math. } } }
  intros. rewrite (M L 0%nat). fequals. math.
Qed.

Lemma triple_array_fill : ∀ n L p i v,
  n = length L →
  triple (val_array_fill p i n v)
    (hseg L p i)
    (fun _ ⇒ hseg (LibList.make (abs n) v) p i).
Proof using.
  intros n. induction_wf IH: (downto 0) n.
  introv Hn. xwp. xapp. xif; intros C.
  { xapp triple_array_set_hseg. { math. }
    math_rewrite (abs (i - i) = 0%nat).
   destruct L as [|x L']; rew_list in *. { false. math. }
   rew_listx. xchange hseg_cons. xapp. xapp.
    xapp; try math. xchange <- hseg_cons.
    rewrites* (>> LibList.make_pos (abs n) v).
    math_rewrite* (abs (n-1) = abs n - 1)%nat. }
  { xval. math_rewrite (n = 0) in *.
    destruct L; rew_listx in *; tryfalse. auto. }
Qed.

Lemma triple_array_make_hseg : ∀ n v,
  n ≥ 0 →
  triple (val_array_make n v)
    \[]
    (funloc p ⇒ hheader (abs n) p \* hseg (LibList.make (abs n) v) p 0).
Proof using.
  introv Hn. xwp. xapp. xapp. intros q Hq.
  math_rewrite (abs (n+1) = S (abs n)). rew_listx. simpl.
  xapp. xchange* <- (hheader_eq q). xchange <- hseg_eq_hrange.
  xapp triple_array_fill. rew_listx*. xval. xsimpl*.
  applys himpl_of_eq; fequals_rec; math.
Qed.
```

마지막으로 `harray`로 표현한 명세의 증명입니다.

```coq (links := 83)
Lemma triple_array_get : ∀ L p i,
  0 ≤ i < length L →
  triple (val_array_get p i)
    (harray L p)
    (fun r ⇒ \[r = LibList.nth (abs i) L] \* harray L p).
Proof using.
  introv M. xtriple. unfold harray. xapp triple_array_get_hseg. { math. }
  math_rewrite (i - 0 = i). xsimpl*.
Qed.

Lemma triple_array_set : ∀ L p i v,
  0 ≤ i < length L →
  triple (val_array_set p i v)
    (harray L p)
    (fun _ ⇒ harray (LibList.update (abs i) v L) p).
Proof using.
  introv M. xtriple. unfold harray. xapp triple_array_set_hseg. { math. }
  math_rewrite (i - 0 = i). rew_listx. xsimpl*.
Qed.

Lemma triple_array_length : ∀ L p,
  triple (val_array_length p)
    (harray L p)
    (fun r ⇒ \[r = length L] \* harray L p).
Proof using.
  intros. xtriple. unfold harray. xapp triple_array_length_hheader. xsimpl*.
Qed.

Lemma triple_array_make : ∀ n v,
  n ≥ 0 →
  triple (val_array_make n v)
    \[]
    (funloc p ⇒ harray (LibList.make (abs n) v) p).
Proof using.
  intros. xtriple. unfold harray. xapp triple_array_make_hseg. { math. }
  rew_listx. xsimpl*.
Qed.

End Realization.
```

# 부록
%%%
tag := "Arrays-lab454"
file := "Appendix"
number := false
%%%

## pivot 함수의 검증
%%%
tag := "Arrays-lab455"
number := false
%%%

```coq (links := 84)
Module Pivot.
Import QuickSort.
Local Ltac auto_star ::= eauto with maths.
```

완결성을 위해 `pivot` 함수의 형식적 검증도 포함합니다. 안타깝게도 이 증명은 변환 함수 `vals_int`에 대한 추론 때문에 꽤 어수선합니다. 이런 추론이 필요한 것은 우리가 타입이 없는 코드에 대해 추론하고 있기 때문입니다. 실제 CFML 도구는 타입이 올바른 코드에 대한 추론 규칙을 제공하므로 이런 종류의 어수선함을 모두 피할 수 있습니다.

`pivot` 함수의 단순하고 최적화되지 않은 구현을 생각해 봅시다. 이 구현은 재귀적이며 일련의 `swap` 연산을 수행합니다.

```ocaml
 let swap =
  fun p j₁ j₂ →
    let x₁ = p.(j₁) in
    let x₂ = p.(j₂) in
    p.(j₁) <- x₂;
    p.(j₂) <- x₁

let pivot p i n =
  if n < 2 then i else begin
    let j = i+1 in
    let x = p.(i) in
    let y = p.(j) in
    if y ≤ x then begin
      swap p i j;
      pivot p j (n-1);
    end else begin
      swap p j k;
      pivot p i (n-1)
    end
```

```coq (links := 85)
Definition val_array_swap : val :=
  <{ fun 'p 'j₁ 'j₂ ⇒
      let 'x₁ = val_array_get 'p 'j₁ in
      let 'x₂ = val_array_get 'p 'j₂ in
      val_array_set 'p 'j₁ 'x₂;
      val_array_set 'p 'j₂ 'x₁ }>.

Definition val_pivot : val :=
  <{ fix 'f 'p 'i 'n ⇒
       let 'b = 'n < 2 in
       if 'b then
         'i
       else
         let 'x = val_array_get 'p 'i in
         let 'j = 'i + 1 in
         let 'y = val_array_get 'p 'j in
         let 'm = 'n - 1 in
         let 'c = 'y ≤ 'x in
         if 'c then
           val_array_swap 'p 'i 'j;
           'f 'p 'j 'm
         else
           let 'k = 'i + 'm in
           val_array_swap 'p 'j 'k;
           'f 'p 'i 'm }>.
```

먼저 정수 값을 저장하는 배열 세그먼트에 특화된 `array_get`의 변형을 진술합니다.

```coq (links := 86)
Lemma triple_array_get_hseg_vals_int : ∀ (L:list int) p i j,
  0 ≤ i - j < length L →
  triple (val_array_get p i)
    (hseg (vals_int L) p j)
    (fun r ⇒ \[r = LibList.nth (abs (i-j)) L] \* hseg (vals_int L) p j).
Proof using.
  introv M. xtriple. xapp triple_array_get_hseg. { rew_list. math. }
  xsimpl. unfolds vals_int. rewrite nth_map. fequals. math.
Qed.
```

다음으로, 주어진 배열 세그먼트 안의 두 인덱스에 있는 원소를 맞바꾸는 `swap` 함수를 검증합니다.

```coq (links := 87)
Lemma triple_array_swap_seg : ∀ p i j₁ j₂ (L:list val),
  0 ≤ j₁-i < length L →
  0 ≤ j₂-i < length L →
  triple (val_array_swap p j₁ j₂)
    (hseg L p i)
    (fun _ ⇒
      hseg (LibList.update (abs (j₂-i)) (LibList.nth (abs (j₁-i)) L)
           (LibList.update (abs (j₁-i)) (LibList.nth (abs (j₂-i)) L) L)) p i).
Proof using.
  introv Hj₁ Hj₂. xwp.
  xapp triple_array_get_hseg. { math. }
  xapp triple_array_get_hseg. { math. }
  xapp triple_array_set_hseg. { math. }
  xapp triple_array_set_hseg. { rew_listx. math. } xsimpl.
Qed.
```

원소들이 배열 세그먼트에 나타나는 경우에 특화된 `swap`의 명세를 유도합니다.

```coq (links := 88)
Lemma triple_array_swap_seg_lists : ∀ L₁ L₂ L₃ x y p i j₁ j₂,
  j₁ = i + length L₁ →
  j₂ = i + length L₁ + 1 + length L₂ →
  triple (val_array_swap p j₁ j₂)
    (hseg (L₁ ++ x :: L₂ ++ y :: L₃) p i)
    (fun _ ⇒ hseg (L₁ ++ y :: L₂ ++ x :: L₃) p i).
Proof using.
  hint Inhab_val. introv H₁ H₂. xapp triple_array_swap_seg; rew_list*.
  applys himpl_of_eq. fequal.
  math_rewrite (abs (j₁ - i) = length L₁).
  math_rewrite (abs (j₂ - i) = (length L₁ + 1 + length L₂)%nat).
  rewrite nth_middle; [|rew_list*].
  asserts_rewrite (L₁ ++ x :: L₂ ++ y :: L₃ = (L₁ ++ x :: L₂) ++ y :: L₃).
  { rew_list*. }
  rewrite nth_middle; [|rew_list*]. rew_list.
  rewrite* update_middle.
  asserts_rewrite (L₁ & y ++ L₂ ++ y :: L₃ = (L₁ & y ++ L₂) ++ y :: L₃).
  { rew_list*. }
  rewrite* update_middle; rew_list*.
Qed.
```

원소를 자기 자신과 맞바꾸는 경우에 특화된 `swap`의 명세도 유도합니다.

```coq (links := 89)
Lemma triple_array_swap_seg_self : ∀ L p i j₁ j₂,
  0 ≤ j₁ - i < length L →
  j₂ = j₁ →
  triple (val_array_swap p j₁ j₂)
    (hseg L p i)
    (fun _ ⇒ hseg L p i).
Proof using.
  introv H₁ →. xapp* triple_array_swap_seg.
  do 2 rewrite* LibList.update_nth_same.
Qed.
```

이제 `pivot` 함수를 증명할 준비가 되었습니다. 재귀를 다루려면 사후 조건에서 추가로, 피벗 값 `x`가 각 재귀 호출 시점에 그 재귀 호출이 수행되는 세그먼트의 맨 앞에 있다는 것을 단언해야 합니다. 이 성질은 추가 단언 `x` `=` `LibList.nth` `0%nat` `L`로 표현됩니다. 이 단언은 `quicksort`를 검증할 때에는 필요하지 않았습니다.

```coq (links := 90)
Lemma triple_pivot' : ∀ n p i L,
  n = length L →
  n ≥ 1 →
  triple (val_pivot p i n)
    (hseg (vals_int L) p i)
    (fun r ⇒ \∃ j, \[r = val_int j] \*
              \∃ x L' L₁ L₂, hseg (vals_int L') p i \* \[
                  permut L L'
               ∧ x = LibList.nth 0%nat L
               ∧ L' = L₁ ++ x :: L₂
               ∧ j - i = length L₁
               ∧ list_of_le x L₁
               ∧ list_of_gt x L₂ ]).
Proof using.
  intros n. induction_wf IH: (downto 0) n; introv HL Hn. xwp.
  xapp. xif; intros C.
  { xval. xsimpl (>> i (LibList.nth 0%nat L) L (@nil int) (@nil int)).
    { auto. }
    { destruct L as [|x [|]]; rew_list in *; try (false; math). splits.
      { applys permut_refl. }
      { rew_listx*. }
      { rew_listx*. }
      { math. }
      { applys Forall_nil. }
      { applys Forall_nil. } } }
  { xapp* triple_array_get_hseg_vals_int.
    xapp. xapp* triple_array_get_hseg_vals_int.
    xapp. xapp.
    math_rewrite (abs (i - i) = 0%nat).
    math_rewrite (abs (i + 1 - i) = 1%nat).
    lets* (x&L'&->): length_pos_inv_cons L. rew_list in *.
    lets* (y&L''&->): length_pos_inv_cons L'. rew_listx.
    xif; intros C'.
    { xapp (>> triple_array_swap_seg_lists
             (@nil val) (@nil val) (vals_int L'')); rew_list*.
      xchange hseg_cons. rew_list in *. xapp (>> IH (x::L'')); rew_list*.
      intros j' x' L' L₁' L₂' (HP&Hx&HE&Hji&Hle&Hgt). rew_listx in Hx. subst x'.
      xchange <- hseg_cons. xsimpl* (>> j' x (y::L') (y::L₁') L₂'). splits.
      { subst L'. applys permut_trans. applys permut_swap_first_two.
        applys* permut_cons. }
      { subst L'. rew_list*. }
      { subst L'. rew_list*. }
      { rew_list*. }
      { applys* Forall_cons. }
      { auto. } }
    { xapp. tests Cend: (L'' = nil).
      { rew_listx in *. xapp triple_array_swap_seg_self; rew_list*.
        change (val_int x::val_int y::nil) with ((val_int x::nil) & val_int y).
        xchange hseg_last. xapp (>> IH (x::nil)); rew_list*.
        intros j' L' x' L₁' L₂' (HP&Hx&HE&Hji&Hle&Hgt).
        lets HEQ: permut_length HP. subst L'. subst x'. rew_list in *.
        asserts ->: (L₁' = nil). applys* length_zero_inv.
        asserts ->: (L₂' = nil). applys* length_zero_inv.
        xchange hseg_last_r. { rew_listx. math. } rew_listx.
        xsimpl* (>> j' x (x::y::nil) (@nil int) (y::nil)); rew_listx. splits*.
        { applys permut_refl. }
        { applys* Forall_cons. } }
      { lets* (z&L'''&->): list_neq_nil_inv_last L''. rew_listx in *.
         xapp (>> triple_array_swap_seg_lists (val_int x :: nil)
          (vals_int L''') (@nil val) y z); rew_list*.
         replace (val_int x :: val_int z :: vals_int L''' & val_int y)
           with ((val_int x :: val_int z :: vals_int L''') & val_int y);
           [|rew_list*].
         xchange hseg_last.
         xapp (>> IH (x::z::L''')); rew_list*.
         intros j' x' L' L₁' L₂' (HP&Hx&HE&Hji&Hle&Hgt).
         lets HEQ: permut_length HP. rew_listx in *. subst x'.
         xchange hseg_last_r. { rew_list*. }
         xsimpl* (>> j' x (L₁' ++ x :: L₂' & y) L₁' (L₂'&y)). splits*.
         { subst L'. applys permut_trans. applys permut_swap_first_two.
           applys permut_trans. applys permut_swap_first_last.
           asserts_rewrite (L₁' ++ x :: L₂' & y = (L₁' ++ x :: L₂') & y).
           { rew_list*. }
           applys permut_last. applys permut_trans HP. applys permut_cons.
           applys permut_sym. applys permut_swap_first_last. }
         { subst L'. applys* Forall_last. }
         { subst L'. rew_listx*. } } } }
Qed.
```

앞에서 언급했듯이 이 증명은 우리가 바라는 것보다 깁니다. (불변식에서 변환 함수 `vals_int`를 언급할 필요가 없는 CFML 도구에서라면 훨씬 간단할 것입니다.)

```coq (links := 91)
End Pivot.

(* 2026-08-24 10:09 *)
```
