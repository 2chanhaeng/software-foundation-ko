import VersoManual
import SFVerso
import QC.Introduction.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "소개" =>
%%%
tag := "Introduction"
file := "Introduction"
number := false
%%%

# 테스팅 맛보기
%%%
tag := "Introduction-lab5"
file := "A-First-Taste-of-Testing"
number := false
%%%

자연수 `x`와 자연수 리스트 `l`을 받아 리스트에서 `x`를 제거하는 함수 `remove`의 다음 정의를 살펴봅시다.

```coq (links := 1)
Fixpoint remove (x : nat) (l : list nat) : list nat :=
  match l with
    | []   ⇒ []
    | h::t ⇒ if h =? x then t else h :: remove x t
  end.
```

`remove`의 명세로는 이런 속성을 생각해 볼 수 있습니다...

```coq (links := 2)
Conjecture removeP : ∀ x l,  ¬ (In x (remove x l)).
```

...이 속성은 어떤 `x`와 `l`에 대해서도 `remove` `x` `l`의 결과에 `x`가 결코 나타나지 않는다는 뜻입니다. (`Conjecture` `foo...`는 `Theorem` `foo...` `Admitted.`와 같은 뜻입니다. 형식적으로 `foo`는 공리로 취급됩니다.)

안타깝게도 이 속성은 거짓입니다. 증명을 시도해 보면 (결국에는) 알게 될 것입니다.

정의와 명세 사이의 불일치를 찾아내는 또 다른 방법, 어쩌면 훨씬 더 효율적인 방법은 이를 _테스트_해 보는 것입니다.

```coq
(* QuickChick removeP. *)
```

(앞 줄의 주석을 풀고 실행해 보세요.)

`QuickChick` 명령은 "실행 가능한" 속성(정확히 무슨 뜻인지는 나중에 살펴봅니다)을 받아서, 무작위로 생성한 수많은 입력에 대해 그 속성을 실행해 봄으로써 반증을 시도합니다. 그 결과 다음과 같은 출력이 나옵니다.

```
       0
       [0, 0]
       Failed! After 17 tests and 12 shrinks
```

이 출력은 `x`가 `0`이고 `l`이 0 두 개로 이루어진 원소 두 개짜리 리스트일 때 `remove`를 실행하면 속성 `removeP`가 성립하지 않는다는 뜻입니다.

이 예를 손에 쥐고 보면 `remove`의 `then` 분기에서 재귀 호출을 하지 않는다는 것을 알 수 있습니다. 그래서 `x`가 한 번만 삭제됩니다. 출력의 마지막 줄은 오류를 일으키는 입력을 찾기까지 17번의 테스트가 걸렸고, 그 입력을 최소 반례로 줄이는 데 12번의 "축소"가 걸렸다는 기록입니다.

## 연습문제: 별 1개, 표준 (insertP)
%%%
tag := "Introduction-lab6"
number := false
%%%

다음은 정렬된 수 리스트에 새 원소를 삽입하는 함수를 조금 망가뜨린 정의입니다.

```coq (links := 3)
Fixpoint insert x l :=
  match l with
  | [] ⇒ [x]
  | y::t ⇒ if y <? x then insert x t else y::t
  end.
```

"수 `x`를 리스트 `l`에 삽입하면 언제나 `x`를 포함하는 리스트가 나온다"라는 속성을 작성하세요. QuickChick이 반례를 찾아내는지 확인하세요.

```coq
(* 여기를 채우세요 *)
☐
```

## 연습문제: 별 2개, 표준 (insertP2)
%%%
tag := "Introduction-lab7"
number := false
%%%

다음 주장을 `Conjecture`로 옮겨 보세요(리스트 원소 여부는 `In`을 써서 나타냅니다). "모든 수 `x`와 `y`, 그리고 모든 리스트 `l`에 대해, `y`가 `l`에 있으면 `x`를 `l`에 삽입한 결과 리스트에도 `y`가 있다"(즉, `insert`는 `l`에 이미 있던 원소를 모두 보존한다). QuickChick이 반례를 찾아내는지 확인하세요.

```coq
(* 여기를 채우세요 *)
☐
```

# 개요
%%%
tag := "Introduction-lab8"
file := "Overview"
number := false
%%%

속성 기반 무작위 테스팅에는 네 가지 기본 재료가 필요합니다.

* `removeP` 같은 _실행 가능한 속성_,

* 속성의 입력 타입(여기서는 수와 수 리스트)에 속하는 무작위 원소를 만들어 내는 _생성기_,

* 반례를 보고할 때 수나 리스트 같은 자료 구조를 문자열로 바꿔 주는 _출력기_, 그리고

* 반례를 최소화하는 데 쓰이는 _축소기_.

이 재료 하나하나는 나중에 자세히 파고들겠지만, 그 전에 잠시 옆길로 새서 Rocq의 _타입클래스_ 지원을 설명해야 합니다. QuickChick은 내부 구현에서도, 사용자에게 제공하는 프로그래밍 인터페이스에서도 타입클래스를 폭넓게 사용하기 때문입니다. 이 내용은 {ref "Typeclasses"}[Typeclasses] 장에서 다룹니다.

{ref "QC"}[QC] 장에서는 QuickChick 자체의 핵심 개념과 기능을 다룹니다.

{ref "TImp"}[TImp] 장에서는 타입이 있는 Imp 언어 변형을 대상으로 작은 사례 연구를 진행합니다.

{ref "QuickChickTool"}[QuickChickTool] 장에서는 더 큰 규모의 프로젝트와 변이 테스팅을 지원하는 명령줄 도구 _quickChick_을 소개합니다.

{ref "QuickChickInterface"}[QuickChickInterface] 장은 QuickChick의 완전한 참고 매뉴얼입니다.

마지막으로 {ref "Postscript"}[Postscript] 장에서는 더 읽을거리를 몇 가지 추천합니다.

```coq
(* 2026-08-24 10:31 *)
```
