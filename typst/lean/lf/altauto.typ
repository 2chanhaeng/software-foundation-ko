// AltAuto: 자동화를 간결하게 다루기: 이 판의 몫. 본문은 /common/lf/altauto.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/lf/altauto.typ": altauto
#show: chapter

#let ids = (
  "AltAuto": <lf-AltAuto>,
  "택티컬": <lf-AltAuto--1>,
  "try 택티컬": <lf-AltAuto--1-1>,
  "순차 택티컬 ; (단순한 형태)": <lf-AltAuto--1-2>,
  "순차 택티컬 ; (국소적 형태)": <lf-AltAuto--1-3>,
  "repeat 택티컬": <lf-AltAuto--1-4>,
  "최적화 연습문제": <lf-AltAuto--1-5>,
  "이름을 언급할 필요가 없게 해 주는 택틱": <lf-AltAuto--2>,
  "assumption 택틱": <lf-AltAuto--2-1>,
  "contradiction 택틱": <lf-AltAuto--2-2>,
  "subst 택틱": <lf-AltAuto--2-3>,
  "constructor 택틱": <lf-AltAuto--2-4>,
  "자동 해결기": <lf-AltAuto--3>,
  "선형 정수 산술: lia 택틱": <lf-AltAuto--3-1>,
  "등식: congruence 택틱": <lf-AltAuto--3-2>,
  "명제: intuition 택틱": <lf-AltAuto--3-3>,
  "자동 해결기 연습문제": <lf-AltAuto--3-4>,
  "탐색 택틱": <lf-AltAuto--4>,
  "auto 택틱": <lf-AltAuto--4-1>,
  "eauto 변형": <lf-AltAuto--4-2>,
  "Ltac: 택틱 언어": <lf-AltAuto--5>,
  "Ltac 함수": <lf-AltAuto--5-1>,
  "Ltac 패턴 매칭": <lf-AltAuto--5-2>,
  "match goal로 항진식 증명하기": <lf-AltAuto--5-3>,
  "복습": <lf-AltAuto--6>,
  "Basics": <lf-Basics>,
)

#let tokens = (
  "auto": (body: [`solve_by_elim`], batchim: true),
  ";": (body: [`<;>`], batchim: false),
  "HP": (body: [`hp`], batchim: false),
  "intros": (body: [`intro`], batchim: false),
  "congruence": (body: [`grind`], batchim: false),
  "Inductive": (body: [`inductive`], batchim: false),
  "nor": (body: [`Nor`], batchim: false),
  "Proof. nor_intuition. Qed.": (body: [`by nor_intuition`], batchim: false),
  "c₁ × x₁ + ... + cn × xn": (body: [`c₁ * x₁ + ... + cn * xn`], batchim: false),
)

#let parts = (
  // AltAuto
  "AltAuto 1": [
지금까지 우리는 Lean 택틱 가운데 일부만으로 증명을 해 왔고, 증명의 일부를 자동으로 구성해 주는 Lean의 강력한 기능은 #link(<lf-Automation>)[Automation] 장에서 잠깐 맛보았을 뿐입니다. 이 기능에 익숙해지려면 품이 좀 듭니다. Lean의 자동화는 일종의 전동 공구이기 때문입니다. 하지만 일단 익숙해지면 지루하고 반복적인 저수준 세부 사항에 파묻히지 않고도 더 복잡한 정의와 더 흥미로운 성질로 작업 규모를 키울 수 있습니다.
],
  "AltAuto 2": [
- 택틱을 조합할 수 있게 해 주는 _택틱 조합자_
- 가설 이름을 다루는 일을 덜 번거롭고 더 유지보수하기 쉽게 해 주는 새 택틱
- 제한된 부류의 정리를 사람의 도움 없이 증명할 수 있는 _자동 해결기_
- `solve_by_elim` 택틱을 이용한 _증명 탐색_
- 새 택틱을 정의하는 _매크로_와 _메타프로그래밍_
],
  "AltAuto 3": [
이 장은 #link(<lf-Imp>)[Imp] 장과 #link(<lf-Auto>)[Auto] 장을 함께 공부하는 것의 대안입니다. 그 두 장도 자동화에 관해 대략 같은 내용을 다루지만, 프로그래밍 언어 메타이론의 맥락에서 다룹니다. 증명 탐색을 더 깊이 다룬 장으로는 원래 시리즈 _Programming Language Foundations_의 UseAuto 장이 있지만, Rocq의 자동화 택틱과 그 택틱 라이브러리를 다루는 장이어서 이 판에는 옮기지 않았습니다. 이 판의 2권에서 그 장의 자리에 있는 #xlink(<plf-UseAuto>)[UseAuto] 장은 그 장을 소개하고, Lean에서 무엇이 같은 일을 하는지 알려 줍니다.
],
  "AltAuto 4": ```lean
namespace AltAuto

open RegExp ExpMatch
```,
  "AltAuto 5": [
자동화의 이점을 간단히 보여 주기 위해, #link(<lf-Automation>)[Automation]에서 형식화했던 정규 표현식에 관한 문제를 하나 더 살펴봅시다. 주어진 문자열 집합은 여러 가지 서로 다른 정규 표현식으로 나타낼 수 있습니다. 예를 들어 `App EmptyStr re`는 `re`와 정확히 같은 문자열들에 매치됩니다. 이 사실을 정규 표현식 전체에 걸쳐 적용하여, 임의의 정규 표현식을 더 단순할 수도 있는 정규 표현식으로 "최적화"하는 함수를 작성할 수 있습니다. (단순하게 하기 위해, 이 함수는 다른 최적화의 결과로 생겨나는 식은 최적화하지 않는다는 점에 유의하세요.)
],
  "re_opt_e": ```lean
def reOptE {α : Type} (re : RegExp α) : RegExp α :=
  match re with
  | .App .EmptyStr re₂ => reOptE re₂
  | .App re₁ re₂ => .App (reOptE re₁) (reOptE re₂)
  | .Union re₁ re₂ => .Union (reOptE re₁) (reOptE re₂)
  | .Star re => .Star (reOptE re)
  | _ => re
```,
  "re_opt_e_match": ```lean
theorem re_opt_e_match {α : Type} {re : RegExp α} {s : List α}
    (h : s =~ re) : s =~ reOptE re := by
  induction h with
  | mEmpty => apply mEmpty
  | mChar x => apply mChar
  | @mApp s₁ s₂ re₁ re₂ h₁ h₂ ih₁ ih₂ =>
    cases re₁ with
    | EmptySet =>
      apply mApp
      · apply ih₁
      · apply ih₂
    | EmptyStr => cases h₁; apply ih₂
    | Char _ =>
      apply mApp
      · apply ih₁
      · apply ih₂
    | App _ _ =>
      apply mApp
      · apply ih₁
      · apply ih₂
    | Union _ _ =>
      apply mApp
      · apply ih₁
      · apply ih₂
    | Star _ =>
      apply mApp
      · apply ih₁
      · apply ih₂
  | mUnionL s₁ h ih => apply mUnionL; apply ih
  | mUnionR s₂ h ih => apply mUnionR; apply ih
  | mStar0 re => apply mStar0
  | mStarApp s₁ s₂ h₁ h₂ ih₁ ih₂ =>
    apply mStarApp
    · apply ih₁
    · apply ih₂
```,
  "AltAuto 6": [
이 증명에는 짜증스러울 만큼 반복이 많습니다. 게다가 최적화 함수를 확장해 다른 비슷한 재작성 기회까지 처리하려 한다면 이는 정말로 골칫거리가 되기 시작할 것입니다. 이 증명은 _택틱 조합자_로 간결하게 다듬을 수 있는데, 바로 다음에 이것을 살펴보겠습니다.
],
  "AltAuto 7": [
== 택틱 조합자 <lf-AltAuto--1>
],
  "AltAuto 8": [
_택틱 조합자_는 다른 택틱을 인자로 받는 택틱입니다. 굳이 말하자면 "고차 택틱"인 셈입니다.
],
  "AltAuto 9": [
=== `try` 조합자 <lf-AltAuto--1-1>
],
  "silly1": ```lean
theorem silly1 (n : Nat) : n + 1 = Nat.succ n := by
  try rfl  -- 그냥 rfl을 수행합니다

theorem silly2 (P : Prop) : P → P := by
  intro hp
  fail_if_success rfl
  try rfl  -- 증명 상태는 바뀌지 않습니다
  apply hp
```,
  "AltAuto 10": [
이렇게 완전히 수동으로 하는 증명에서는 굳이 `try`를 쓸 이유가 없지만, 다음에 소개할 `<;>` 조합자와 함께 쓰면 자동화된 증명을 할 때 매우 유용합니다.
],
  "AltAuto 11": [
=== 순차 조합자 `<;>` <lf-AltAuto--1-2>
],
  "AltAuto 12": [
순차 조합자는 `<;>`로 쓰며, 택틱 두 개를 인자로 받습니다. 복합 택틱 `T <;> T'`는 먼저 `T`를 수행한 다음, `T`가 만들어 낸 _각 하위 목표_에 `T'`를 수행합니다. (세미콜론 `;`이나 줄 바꿈으로 택틱을 이어 쓰는 것은 단순히 차례로 수행하라는 뜻이어서, 다음 택틱은 첫 번째 하위 목표에만 적용됩니다.)
],
  "simple_semi": ```lean
theorem simple_semi : ∀ n : Nat, (n + 1 == 0) = false := by
  intro n
  cases n
    -- 하위 목표가 두 개 남는데, 둘 다 똑같은 방법으로 해결됩니다...
  · -- n = 0
    simp
  · -- n = n' + 1
    simp
```,
  "AltAuto 13": [
`<;>` 조합자를 사용하면 이 증명을 단순하게 만들 수 있습니다.
],
  "simple_semi'": ```lean
theorem simple_semi' : ∀ n : Nat, (n + 1 == 0) = false := by
  intro n
  -- 현재 목표를 cases로 나누고
  cases n <;>
  -- 그렇게 생긴 각 하위 목표에 simp를 수행합니다
  simp
```,
  "AltAuto 14": [
더 간결하게 쓸 수도 있습니다. `intro`와 `cases`는 `rintro` 패턴 하나로 합칠 수 있고, `simp` 대신 `rfl`로도 충분합니다.
],
  "simple_semi''": ```lean
theorem simple_semi'' : ∀ n : Nat, (n + 1 == 0) = false := by
  rintro (_ | n) <;> rfl
```,
  "연습문제 try_sequence": body => exercise(stars: 3, name: "try_sequence", body),
  "AltAuto 15": [
`try`와 `<;>`를 사용해 다음 정리들을 증명하세요. 위의 `simple_semi''`처럼 각 증명 스크립트는 `t₁ <;> ... <;> tn`처럼 택틱들을 조합자로 이어 붙인 식 하나여야 합니다(맨 앞의 `intro`는 `;`로 이어도 좋습니다). 이런 증명을 "한 방(one shot)" 증명이라고 부릅시다.
],
  "andb_eq_orb": ```lean
theorem andb_eq_orb :
    ∀ (b c : Bool),
    (b && c) = (b || c) →
    b = c := by
  sorry

theorem add_assoc : ∀ n m p : Nat,
    n + (m + p) = (n + m) + p := by
  sorry

def nonzeros (lst : List Nat) : List Nat :=
  match lst with
  | [] => []
  | 0 :: t => nonzeros t
  | h :: t => h :: nonzeros t

theorem nonzeros_app : ∀ lst₁ lst₂ : List Nat,
    nonzeros (lst₁ ++ lst₂) = (nonzeros lst₁) ++ (nonzeros lst₂) := by
  sorry
```,
  "re_opt_e_match'": ```lean
theorem re_opt_e_match' {α : Type} {re : RegExp α} {s : List α}
    (h : s =~ re) : s =~ reOptE re := by
  induction h with
  | mEmpty => apply mEmpty
  | mChar x => apply mChar
  | @mApp s₁ s₂ re₁ re₂ h₁ h₂ ih₁ ih₂ =>
    cases re₁ <;>
    -- 대부분의 경우는 같은 공식으로 해결됩니다. apply mApp이 하위 목표를
    -- 두 개 만든다는 점에 주목하세요. try apply ih₁은 그 _두_ 하위 목표
    -- 모두에서 실행되어 첫 번째에서는 성공하고 두 번째에서는 실패합니다.
    -- 그다음 남은 목표에서 apply ih₂가 실행됩니다.
    try ((apply mApp <;> try apply ih₁) <;> apply ih₂)
    -- try ...가 아무 일도 하지 않는 흥미로운 경우는 re₁ = EmptyStr일
    -- 때입니다. 이 경우에는 re₁이 빈 문자열에만 매치된다는 사실에
    -- 기대야 합니다:
    cases h₁; apply ih₂
  | mUnionL s₁ h ih => apply mUnionL; apply ih
  | mUnionR s₂ h ih => apply mUnionR; apply ih
  | mStar0 re => apply mStar0
  | mStarApp s₁ s₂ h₁ h₂ ih₁ ih₂ => apply mStarApp; apply ih₁; apply ih₂
```,
  "AltAuto 16": [
=== 경우마다 다른 택틱 <lf-AltAuto--1-3>
],
  "AltAuto 17": [
`T <;> T'`는 `T`가 만든 모든 하위 목표에 같은 택틱 `T'`를 수행합니다. 하위 목표마다 다른 택틱을 수행하고 싶다면 어떻게 할까요? `induction`과 `cases`라면 이미 아는 방법이 있습니다. `with` 뒤에 생성자마다 대안 `| c ... => T`를 써서, 생성자별로 수행할 택틱을 지정하는 것입니다.
],
  "AltAuto 18": none,
  "AltAuto 19": [
각 대안은 해당하는 하위 목표에서만 국소적으로 수행됩니다. 하위 목표 하나를 골라 다루고 싶을 때는 그 목표의 태그(보통 생성자 이름)를 써서 `case tag => T`라고 할 수도 있습니다. (Batteries 라이브러리에는 `T <;> [T₁; T₂; ...; Tn]`처럼 목록으로 쓰는 조합자도 있지만, 이 책에서는 Lean 코어만 사용합니다.)
],
  "AltAuto 20": none,
  "app_length": ```lean
theorem app_length (α : Type) (lst₁ lst₂ : List α) :
    (lst₁ ++ lst₂).length = lst₁.length + lst₂.length := by
  induction lst₁ with
  | nil => simp
  | cons h t ih => simp only [List.cons_append, List.length_cons]; rw [ih]; lia
```,
  "AltAuto 21": [
`skip` 택틱은 증명 상태를 바꾸지 않고 언제나 성공합니다. 하지만 `induction … with`의 대안은 저마다 자기 목표를 끝내야 하므로, 대안 안에 `skip`을 쓰고 마무리하는 택틱을 밖으로 빼낼 수는 없습니다. 대신 `case'`를 쓰면 됩니다. `case' tag => T`는 `case`와 같지만 목표를 끝내지 않아도 되므로, 남은 목표들을 마지막에 `all_goals`로 한꺼번에 마무리할 수 있습니다.
],
  "app_length'": ```lean
theorem app_length' (α : Type) (lst₁ lst₂ : List α) :
    (lst₁ ++ lst₂).length = lst₁.length + lst₂.length := by
  induction lst₁
  case' nil => skip
  case' cons h t ih => simp only [List.cons_append, List.length_cons]; rw [ih]
  all_goals simp +arith
```,
  "연습문제 notry_sequence": body => exercise(stars: 1, name: "add_assoc'", body),
  "add_assoc'": ```lean
theorem add_assoc' : ∀ n m p : Nat,
    n + (m + p) = (n + m) + p := by
  sorry
```,
  "AltAuto 22": [
`case`를 사용하면 최적화 증명을 조금 더 깔끔하게 쓸 수 있습니다. `apply mApp`이 만드는 두 하위 목표에는 `mApp`의 인자 이름을 딴 태그 `h₁`과 `h₂`가 붙어 있습니다. 아래에 `<===`로 표시한 두 줄이 바뀝니다.
],
  "re_opt_e_match''": ```lean
theorem re_opt_e_match'' {α : Type} {re : RegExp α} {s : List α}
    (h : s =~ re) : s =~ reOptE re := by
  induction h with
  | mEmpty => apply mEmpty
  | mChar x => apply mChar
  | @mApp s₁ s₂ re₁ re₂ h₁ h₂ ih₁ ih₂ =>
    cases re₁ <;>
    try (apply mApp; (case h₁ => apply ih₁); (case h₂ => apply ih₂))  -- <===
    cases h₁; apply ih₂
  | mUnionL s₁ h ih => apply mUnionL; apply ih
  | mUnionR s₂ h ih => apply mUnionR; apply ih
  | mStar0 re => apply mStar0
  | mStarApp s₁ s₂ h₁ h₂ ih₁ ih₂ =>
    apply mStarApp; (case h₁ => apply ih₁); (case h₂ => apply ih₂)  -- <===
```,
  "AltAuto 23": [
`induction … with`에서는 마지막 대안으로 `| _ => T`를 쓸 수도 있습니다. 그러면 앞에서 따로 다루지 않은 나머지 경우 모두에 `T`가 수행됩니다.
],
  "AltAuto 24": none,
  "AltAuto 25": none,
  "AltAuto 26": none,
  "AltAuto 27": none,
  "AltAuto 28": none,
  "AltAuto 29": none,
  "AltAuto 30": none,
  "AltAuto 31": [
와일드카드 대안은 가장 마지막에 와야 합니다. 그 뒤에 오는 대안은 결코 쓰이지 않기 때문입니다.
],
  "AltAuto 32": [
예로, #link(<lf-Automation>)[Automation]에서 증명했던 보조정리를 하나 봅시다. `Star re`에 대한 귀납은 `generalize`로 `Star re`에 이름을 붙인 다음에 합니다.
],
  "star_app'": ```lean
theorem star_app' {α : Type} (s₁ s₂ : List α) (re : RegExp α) :
    s₁ =~ Star re →
    s₂ =~ Star re →
    s₁ ++ s₂ =~ Star re := by
  intro h₁
  generalize heq : Star re = re' at h₁
  induction h₁ with
  | mEmpty => contradiction
  | mChar => contradiction
  | mApp => contradiction
  | mUnionL => contradiction
  | mUnionR => contradiction
  | mStar0 => intro h; apply h
  | mStarApp s₁ s₂' hmatch₁ hmatch₂ ih₁ ih₂ =>
    intro h₂
    rw [List.append_assoc]
    apply mStarApp
    · apply hmatch₁
    · apply ih₂
      · apply heq
      · apply h₂
```,
  "AltAuto 33": [
와일드카드 대안을 사용하면 이를 다음과 같이 줄일 수 있습니다.
],
  "star_app''": ```lean
theorem star_app'' {α : Type} (s₁ s₂ : List α) (re : RegExp α) :
    s₁ =~ Star re →
    s₂ =~ Star re →
    s₁ ++ s₂ =~ Star re := by
  intro h₁
  generalize heq : Star re = re' at h₁
  induction h₁ with
  | mStar0 => intro h; apply h
  | mStarApp s₁ s₂' hmatch₁ hmatch₂ ih₁ ih₂ =>
    intro h₂
    rw [List.append_assoc]
    apply mStarApp
    · apply hmatch₁
    · apply ih₂
      · apply heq
      · apply h₂
  | _ => contradiction  -- <===
```,
  "AltAuto 34": [
=== `repeat` 조합자 <lf-AltAuto--1-4>
],
  "AltAuto 35": [
`repeat` 조합자는 다른 택틱을 하나 받아서, 그 택틱이 실패할 때까지 계속 적용합니다. 다음은 `10`이 긴 리스트 안에 있음을 보이는 예입니다. (`List.In`은 정의를 펼치면 `∨`로 이어진 식이 되므로 `left`와 `right`를 바로 쓸 수 있습니다.)
],
  "In₁₀": ```lean
theorem In₁₀ : List.In 10 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10] := by
  repeat ((try (left; rfl)) <;> right)
```,
  "In₁₀'": ```lean
theorem In₁₀' : List.In 10 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10] := by
  repeat (left; rfl)
  repeat (right; try (left; rfl))
```,
  "AltAuto 36": [
`repeat T` 택틱은 `T`를 적용하는 횟수에 상한도 없습니다. `T`가 항상 성공하는 택틱이라면 `repeat T`는 영원히 루프를 돕니다(예를 들어 `skip`은 항상 성공하므로 `repeat skip`은 무한 루프에 빠집니다. 실제로는 Lean이 정해 둔 계산 한도에 걸려 오류와 함께 멈춥니다). Lean에서 함수 정의의 평가는 종료가 보장되지만, 택틱의 평가는 그렇지 않습니다. 그렇다고 해서 Lean의 논리적 일관성이 깨지지는 않습니다. `repeat`를 비롯한 택틱이 하는 일은 Lean이 증명을 구성하도록 안내하는 것이기 때문입니다. 구성 과정이 발산한다는 것은 단지 증명을 구성하는 데 실패했다는 뜻일 뿐, 잘못된 증명을 구성했다는 뜻이 아닙니다.
],
  "연습문제 ev100": body => exercise(stars: 1, name: "ev100", body),
  "ev100": ```lean
theorem ev100 : Even 100 := by
  sorry
```,
  // 최적화 연습문제
  "연습문제 re_opt": body => exercise(stars: 4, name: "re_opt", manual: true, body),
  "re_opt": ```lean
def reOpt {α : Type} (re : RegExp α) : RegExp α :=
  match re with
  | .App _ .EmptySet => .EmptySet
  | .App .EmptyStr re₂ => reOpt re₂
  | .App re₁ .EmptyStr => reOpt re₁
  | .App re₁ re₂ => .App (reOpt re₁) (reOpt re₂)
  | .Union .EmptySet re₂ => reOpt re₂
  | .Union re₁ .EmptySet => reOpt re₁
  | .Union re₁ re₂ => .Union (reOpt re₁) (reOpt re₂)
  | .Star .EmptySet => .EmptyStr
  | .Star .EmptyStr => .EmptyStr
  | .Star re => .Star (reOpt re)
  | .EmptySet => .EmptySet
  | .EmptyStr => .EmptyStr
  | .Char x => .Char x

-- 다음은 이 최적화기의 정확성(의 한 방향)에 대한 믿기 힘들 만큼
-- 지루한 수동 증명입니다:

theorem re_opt_match {α : Type} {re : RegExp α} {s : List α}
    (h : s =~ re) : s =~ reOpt re := by
  induction h with
  | mEmpty => apply mEmpty
  | mChar x => apply mChar
  | @mApp s₁ s₂ re₁ re₂ h₁ h₂ ih₁ ih₂ =>
    cases re₁ with
    | EmptySet => cases ih₁
    | EmptyStr =>
      cases ih₁
      cases re₂ with
      | EmptySet => apply ih₂
      | EmptyStr => apply ih₂
      | Char _ => apply ih₂
      | App _ _ => apply ih₂
      | Union _ _ => apply ih₂
      | Star _ => apply ih₂
    | Char _ =>
      cases re₂ with
      | EmptySet => cases ih₂
      | EmptyStr => cases ih₂; rw [List.append_nil]; apply ih₁
      | Char _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | App _ _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | Union _ _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | Star _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
    | App _ _ =>
      cases re₂ with
      | EmptySet => cases ih₂
      | EmptyStr => cases ih₂; rw [List.append_nil]; apply ih₁
      | Char _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | App _ _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | Union _ _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | Star _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
    | Union _ _ =>
      cases re₂ with
      | EmptySet => cases ih₂
      | EmptyStr => cases ih₂; rw [List.append_nil]; apply ih₁
      | Char _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | App _ _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | Union _ _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | Star _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
    | Star _ =>
      cases re₂ with
      | EmptySet => cases ih₂
      | EmptyStr => cases ih₂; rw [List.append_nil]; apply ih₁
      | Char _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | App _ _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | Union _ _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | Star _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
  | @mUnionL s₁ re₁ re₂ h ih =>
    cases re₁ with
    | EmptySet => cases ih
    | EmptyStr =>
      cases re₂ with
      | EmptySet => apply ih
      | EmptyStr => apply mUnionL; apply ih
      | Char _ => apply mUnionL; apply ih
      | App _ _ => apply mUnionL; apply ih
      | Union _ _ => apply mUnionL; apply ih
      | Star _ => apply mUnionL; apply ih
    | Char _ =>
      cases re₂ with
      | EmptySet => apply ih
      | EmptyStr => apply mUnionL; apply ih
      | Char _ => apply mUnionL; apply ih
      | App _ _ => apply mUnionL; apply ih
      | Union _ _ => apply mUnionL; apply ih
      | Star _ => apply mUnionL; apply ih
    | App _ _ =>
      cases re₂ with
      | EmptySet => apply ih
      | EmptyStr => apply mUnionL; apply ih
      | Char _ => apply mUnionL; apply ih
      | App _ _ => apply mUnionL; apply ih
      | Union _ _ => apply mUnionL; apply ih
      | Star _ => apply mUnionL; apply ih
    | Union _ _ =>
      cases re₂ with
      | EmptySet => apply ih
      | EmptyStr => apply mUnionL; apply ih
      | Char _ => apply mUnionL; apply ih
      | App _ _ => apply mUnionL; apply ih
      | Union _ _ => apply mUnionL; apply ih
      | Star _ => apply mUnionL; apply ih
    | Star _ =>
      cases re₂ with
      | EmptySet => apply ih
      | EmptyStr => apply mUnionL; apply ih
      | Char _ => apply mUnionL; apply ih
      | App _ _ => apply mUnionL; apply ih
      | Union _ _ => apply mUnionL; apply ih
      | Star _ => apply mUnionL; apply ih
  | @mUnionR s₂ re₁ re₂ h ih =>
    cases re₁ with
    | EmptySet => apply ih
    | EmptyStr =>
      cases re₂ with
      | EmptySet => cases ih
      | EmptyStr => apply mUnionR; apply ih
      | Char _ => apply mUnionR; apply ih
      | App _ _ => apply mUnionR; apply ih
      | Union _ _ => apply mUnionR; apply ih
      | Star _ => apply mUnionR; apply ih
    | Char _ =>
      cases re₂ with
      | EmptySet => cases ih
      | EmptyStr => apply mUnionR; apply ih
      | Char _ => apply mUnionR; apply ih
      | App _ _ => apply mUnionR; apply ih
      | Union _ _ => apply mUnionR; apply ih
      | Star _ => apply mUnionR; apply ih
    | App _ _ =>
      cases re₂ with
      | EmptySet => cases ih
      | EmptyStr => apply mUnionR; apply ih
      | Char _ => apply mUnionR; apply ih
      | App _ _ => apply mUnionR; apply ih
      | Union _ _ => apply mUnionR; apply ih
      | Star _ => apply mUnionR; apply ih
    | Union _ _ =>
      cases re₂ with
      | EmptySet => cases ih
      | EmptyStr => apply mUnionR; apply ih
      | Char _ => apply mUnionR; apply ih
      | App _ _ => apply mUnionR; apply ih
      | Union _ _ => apply mUnionR; apply ih
      | Star _ => apply mUnionR; apply ih
    | Star _ =>
      cases re₂ with
      | EmptySet => cases ih
      | EmptyStr => apply mUnionR; apply ih
      | Char _ => apply mUnionR; apply ih
      | App _ _ => apply mUnionR; apply ih
      | Union _ _ => apply mUnionR; apply ih
      | Star _ => apply mUnionR; apply ih
  | mStar0 re =>
    cases re with
    | EmptySet => apply mEmpty
    | EmptyStr => apply mEmpty
    | Char _ => apply mStar0
    | App _ _ => apply mStar0
    | Union _ _ => apply mStar0
    | Star _ => apply mStar0
  | @mStarApp s₁ s₂ re h₁ h₂ ih₁ ih₂ =>
    cases re with
    | EmptySet => cases ih₁
    | EmptyStr => cases ih₁; cases ih₂; apply mEmpty
    | Char _ =>
      apply star_app
      · apply MStar1; apply ih₁
      · apply ih₂
    | App _ _ =>
      apply star_app
      · apply MStar1; apply ih₁
      · apply ih₂
    | Union _ _ =>
      apply star_app
      · apply MStar1; apply ih₁
      · apply ih₂
    | Star _ =>
      apply star_app
      · apply MStar1; apply ih₁
      · apply ih₂

/- 지금까지 설명한 택틱 조합자를 사용해 증명을 줄여 보세요. 위의
   증명은 약 200줄입니다. 이것을 비슷한 밀도로 50줄 이하로
   줄이세요. 최상위 대안 일곱 개를 각각 한 방 증명으로
   해결하세요.

   힌트: 상향식으로 접근하세요. 먼저 증명 전체를 아래에
   복사해 붙여 넣습니다. 그다음 가장 안쪽 대안부터 자동화하면서
   바깥쪽으로 나아갑니다. 증명 전체가 여전히 컴파일되는지 자주
   다시 확인하세요. 컴파일되지 않으면, 컴파일되는 증명으로 돌아갈 때까지
   가장 최근에 한 변경을 되돌리세요. -/

theorem re_opt_match' {α : Type} {re : RegExp α} {s : List α}
    (h : s =~ re) : s =~ reOpt re := by
  sorry
```,
  // 이름을 언급할 필요가 없게 해 주는 택틱
  "hyp_name": ```lean
theorem hyp_name : ∀ (P : Prop), P → P := by
  intro P hp; apply hp
```,
  "이름을 언급할 필요가 없게 해 주는 택틱 1": [
우리는 수고스럽게 `hp`라는 이름을 지어낸 다음, 그 이름을 기억해 두어야 했습니다. 나중에 한 곳에서 이름을 바꾸면 모든 곳에서 바꿔야 합니다. 마찬가지로 정리에 새 인자를 추가한다면 `intro` 목록도 고쳐야 합니다. 이 때문에 큰 증명을 유지보수하기가 어려워집니다. 그래서 Lean은 이름을 하드코딩하지 않는 증명 스크립트를 쓸 수 있게 해 주는 택틱을 여럿 제공합니다. (인자 없이 `intros`라고 쓰면 모든 가설을 이름을 붙이지 않은 채 한꺼번에 도입합니다.)
],
  // assumption 택틱
  "no_hyp_name": ```lean
theorem no_hyp_name : ∀ (P : Prop), P → P := by
  intros; assumption
```,
  // contradiction 택틱
  "false_assumed": ```lean
theorem false_assumed : False → 0 = 1 := by
  intro h; cases h

theorem false_assumed' : False → 0 = 1 := by
  intros; contradiction

theorem contras : ∀ (P : Prop), P → ¬P → 0 = 1 := by
  intro P hp hnp; exfalso; apply hnp; apply hp

theorem contras' : ∀ (P : Prop), P → ¬P → 0 = 1 := by
  intros; contradiction
```,
  "contradiction 택틱 1": [
=== `subst`와 `subst_vars` 택틱 <lf-AltAuto--2-3>
],
  "contradiction 택틱 2": [
`subst_vars` 택틱은 변수를 치환해 없앱니다. 즉 그 변수를 모든 곳에서 대체하고 문맥에서 제거합니다. 이렇게 하면 `rw`에서 가설 이름을 쓰지 않아도 됩니다.
],
  "many_eq": ```lean
theorem many_eq : ∀ (n m o p : Nat),
    n = m →
    o = p →
    [n, o] = [m, p] := by
  intro n m o p hnm hop; rw [hnm]; rw [hop]

theorem many_eq' : ∀ (n m o p : Nat),
    n = m →
    o = p →
    [n, o] = [m, p] := by
  intros; subst_vars; rfl
```,
  "contradiction 택틱 3": [
Lean에는 이런 일을 하는 택틱이 두 가지 있습니다.
],
  "contradiction 택틱 4": [
- `subst x`는 문맥에서 가정 `x = e`나 `e = x`를 찾아, 문맥과 현재 목표 전체에서 `x`를 `e`로 대체하고 그 가정을 문맥에서 제거합니다. (`x` 대신 그 가정의 이름을 주어도 됩니다.)
- `subst_vars`는 `x = e`나 `e = x` 꼴의 가정을 _모두_ 치환해 없앱니다.
],
  // constructor 택틱
  "constructor_example": [
```lean
#check Even.zero
#check Even.succ_succ

example : ∀ (n : Nat), Even (n + n) := by
  intro n
  induction n with
  | zero => constructor  -- Even.zero를 적용합니다
  | succ n ih =>
    rw [Nat.add_add_add_comm]; constructor  -- Even.succ_succ를 적용합니다
    assumption
```

#output(severity: "information", ```
Even.zero : Even 0
```)

#output(severity: "information", ```
Even.succ_succ {n : Nat} (h : Even n) : Even (n + 2)
```)
],
  // 자동 해결기
  // 선형 정수 산술: lia 택틱
  "선형 정수 산술: lia 택틱 1": [
- `Nat`, `Int` 타입의 변수와 상수
- 산술 연산자 `+`, `-`, `*`, 그리고 상수로 나누는 `/`와 `%`
- 동등성 `=`과 순서 `<`, `>`, `≤`, `≥`
- 논리 연결사 `∧`, `∨`, `¬`, `→`, `↔`와 상수 `True`, `False`
],
  "lia_succeed1": [
```lean
theorem lia_succeed1 : ∀ (n : Nat),
    n > 0 → n * 2 > n := by
  lia

theorem lia_succeed2 : ∀ (n m : Nat),
    n * m = m * n := by
  lia  -- 비선형이지만 해결 가능
```

#code-role("error")[```lean
theorem lia_fail1 : 0 = 1 := by
  lia  -- 목표가 타당하지 않음
```]

#output(severity: "error", ```
`lia` has failed, use `+verbose` to obtain diagnostic information
```)

#code-role("error")[```lean
theorem lia_fail2 : ∀ (n : Nat),
    n ≥ 1 → 2 ^ n = 2 * 2 ^ (n - 1) := by
  lia  -- 목표가 비선형이고 타당하지만 lia로는 해결할 수 없음
```]

#output(severity: "error", ```
`lia` has failed, use `+verbose` to obtain diagnostic information
```)
],
  "선형 정수 산술: lia 택틱 2": [
산술 목표를 해결할 수 있는 택틱은 이 밖에도 있습니다. 이름의 유래가 된 대수 구조인 _환_과 _체_ 위의 등식을 해결하는 `ring` 택틱과 `field` 택틱은 Mathlib 라이브러리에 있어서 이 책에서는 쓰지 않습니다. 그 대신 Lean 코어의 `grind` 택틱이 (가환) 환 위의 등식을 다룰 줄 압니다. `grind`는 #link(<lf-Automation>)[Automation] 장에서 이름만 언급했던 강력한 택틱으로, 아래에서 몇 번 더 만나게 됩니다.
],
  "mult_comm": ```lean
theorem mult_comm : ∀ (n m : Nat),
    n * m = m * n := by
  intro n m; grind
```,
  "선형 정수 산술: lia 택틱 3": [
=== 등식: `grind` 택틱 <lf-AltAuto--3-2>
],
  "eq_example1": ```lean
theorem eq_example1 :
    ∀ (A B C : Type) (f : A → B) (g : B → C) (x : A) (y : B),
    y = f x → g y = g (f x) := by
  intro A B C f g x y h; rw [h]
```,
  "선형 정수 산술: lia 택틱 4": [
위의 증명에서 `rw`를 할 때 우리가 사용하는 것이 바로 이 합동 성질입니다. 즉 `a = b`이면 `f a = f b`입니다. (#link(<lf-ProofObjects>)[ProofObjects] 장에서는 이 개념을 "라이프니츠 동등성"이라는 이름으로 더 깊이 살펴봅니다.)
],
  "선형 정수 산술: lia 택틱 5": [
`grind` 택틱의 핵심에는 해석되지 않은 함수와 기타 기호가 포함된 동등성에 대한 결정 절차(_합동 폐포_, congruence closure)가 있습니다. `grind`는 여기에 산술 같은 다른 결정 절차를 결합한 것입니다.
],
  "eq_example1'": ```lean
theorem eq_example1' :
    ∀ (A B C : Type) (f : A → B) (g : B → C) (x : A) (y : B),
    y = f x → g y = g (f x) := by
  grind
```,
  "eq_example2": ```lean
theorem eq_example2 : ∀ (n m o p : Nat),
    n = m →
    o = p →
    (n, o) = (m, p) := by
  grind

theorem eq_example3 : ∀ (α : Type) (h : α) (t : List α),
    [] ≠ h :: t := by
  grind
```,
  "선형 정수 산술: lia 택틱 6": [
=== 명제: 다시 `grind` 택틱 <lf-AltAuto--3-3>
],
  "선형 정수 산술: lia 택틱 7": [
_항진식_(tautology)이란 언제나 증명 가능한 논리식입니다. 어떤 식이 양화사를 쓰지 않으면, 또는 적어도 증명을 수행하는 데 양화사를 인스턴스화할 필요가 없으면, 그 식은 _명제적_입니다. Lean 코어에는 명제적 항진식만을 위한 택틱이 따로 없지만, `grind`가 명제 논리도 다룹니다. 다만 `grind`는 _고전_ 논리에서 추론하므로, 구성적(즉 직관주의) 논리에서는 증명할 수 없는 항진식도 증명해 냅니다.
],
  "intuition_succeed1": ```lean
theorem intuition_succeed1 : ∀ (P : Prop),
    P → P := by
  grind

theorem intuition_succeed2 : ∀ (P Q : Prop),
    ¬ (P ∨ Q) → ¬P ∧ ¬Q := by
  grind

theorem intuition_simplify1 : ∀ (P : Prop),
    ¬¬P → P := by
  grind  -- 구성적으로 타당한 식은 아니지만 grind는 고전 논리를 씀

theorem intuition_simplify2 : ∀ (x y : Nat) (P Q : Nat → Prop),
    x = y ∧ (P x → Q x) ∧ P x → Q y := by
  grind  -- 명제의 단순화와 등식 추론을 한꺼번에 함
```,
  "선형 정수 산술: lia 택틱 8": [
마지막 예는 명제의 단순화와 등식 추론이 함께 필요합니다. 명제만 다루는 택틱이나 등식만 다루는 택틱은 혼자서 이 목표를 해결하지 못하지만, `grind`는 이 둘을 한꺼번에 해내므로 혼자서 목표를 해결합니다.
],
  "intuition_simplify2'": none,
  // 자동 해결기 연습문제
  "연습문제 automatic_solvers": body => exercise(stars: 2, name: "automatic_solvers", body),
  "plus_id_exercise_from_basics": ```lean
theorem plus_id_exercise_from_basics : ∀ n m o : Nat,
    n = m → m = o → n + m = m + o := by
  sorry

theorem add_assoc_from_induction : ∀ n m p : Nat,
    n + (m + p) = (n + m) + p := by
  sorry

theorem S_injective_from_tactics : ∀ (n m : Nat),
    n + 1 = m + 1 →
    n = m := by
  sorry

theorem or_distributes_over_and_from_logic : ∀ P Q R : Prop,
    P ∨ (Q ∧ R) ↔ (P ∨ Q) ∧ (P ∨ R) := by
  sorry
```,
  // 탐색 택틱
  "탐색 택틱 1": [
방금 살펴본 자동 해결기는 특정 영역에서 증명을 찾아낼 수 있습니다. 그중 일부는 국소 가설을 고려하기도 하지만, 우리가 직접 증명한 보조정리는 따로 알려 주지 않는 한 활용하지 않습니다.
],
  // auto 택틱
  "auto_example_1": ```lean
example : ∀ (P Q R : Prop),
    (P → Q) → (Q → R) → P → R := by
  intro P Q R h₁ h₂ h₃
  apply h₂; apply h₁; apply h₃
```,
  "auto_example_1'": ```lean
example : ∀ (P Q R : Prop),
    (P → Q) → (Q → R) → P → R := by
  intros; solve_by_elim
```,
  "auto 택틱 1": [
- `intro`
- (기본적으로는 국소 문맥에 있는 가설과 `rfl` 같은 몇몇 기본 보조정리의) `apply`

다만 `intro`도 탐색의 한 단계로 세므로, 위처럼 `intros`로 가설을 먼저 도입한 뒤에 부르는 편이 좋습니다.
],
  "auto 택틱 2": [
`solve_by_elim`은 현재 목표를 완전히 해결하거나, 아니면 실패합니다. 목표를 어중간하게 바꾸어 놓는 일은 없습니다.
],
  "auto_example_2": ```lean
example : ∀ P Q R S T U : Prop,
    (P → Q) →
    (P → R) →
    (T → R) →
    (S → T → U) →
    ((P → Q) → (P → S)) →
    T →
    P →
    U := by
  intros; solve_by_elim
```,
  "auto_example_3": ```lean
example : ∀ (P Q R S T U : Prop),
    (P → Q) →
    (Q → R) →
    (R → S) →
    (S → T) →
    (T → U) →
    P →
    U := by
  intros
  -- 목표를 해결할 수 없으면 solve_by_elim은 실패하므로 try로 감쌉니다
  try solve_by_elim
  -- 설정으로 탐색 깊이를 지정합니다(기본값은 6)
  solve_by_elim (maxDepth := 7)
```,
  "auto 택틱 3": [
`solve_by_elim` 택틱은 현재 문맥의 가설들과 함께 `rfl`, `trivial`, `congrArg`, `congrFun` 같은 몇 가지 기본 보조정리를 후보로 씁니다. 그 밖의 보조정리나 생성자는 `solve_by_elim [l₁, l₂]`처럼 직접 알려 주어야 합니다. 그래서 다음 예에서는 `Or.inr`을 알려 줍니다.
],
  "auto_example_4": ```lean
example : ∀ P Q R : Prop,
    Q →
    (Q → R) →
    P ∨ (Q ∧ R) := by
  intros; solve_by_elim [Or.inr]
```,
  "auto 택틱 4": [
`solve_by_elim`이 어떤 사실을 사용하는지 보고 싶다면 앞에 `show_term`을 붙이면 됩니다. 그러면 찾아낸 증명 항을 보여 줍니다.
],
  "auto_example_5": [
```lean
example : 2 = 2 := by
  -- rfl이 기본 후보에 들어 있으므로 solve_by_elim은
  -- rfl이 하는 일을 포괄합니다.
  show_term solve_by_elim
```

#output(severity: "information", ```
Try this:
  [apply] exact rfl
```)
],
  "auto 택틱 5": [
`solve_by_elim [t]`라고 쓰면 이번 한 번만 정리 `t`를 후보에 추가할 수 있습니다.
],
  "le_antisym": ```lean
theorem le_antisym : ∀ n m : Nat, (n ≤ m ∧ m ≤ n) → n = m := by
  intros; lia

example : ∀ n m p : Nat,
    (n ≤ p → (n ≤ m ∧ m ≤ n)) →
    n ≤ p →
    n = m := by
  intros; solve_by_elim [le_antisym]
```,
  "auto 택틱 6": [
물론 어떤 개발에서든 증명에 아주 자주 쓰이는 특정 생성자와 보조정리가 있기 마련입니다. Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 코어의 `solve_by_elim`에는 이런 것들을 모아 둘 곳이 없습니다. 다만 이 장에서는 `grind`의 _속성_(attribute)을 이용해 어느 정도 대체합니다. `grind`는 속성으로 등록해 둔 보조정리를 사용하므로, 이름공간을 데이터베이스처럼 쓰면 됩니다. 예를 들어 이름공간 `Db` 안에서
],
  "auto 택틱 7": none,
  "auto 택틱 8": none,
  "auto 택틱 9": code-role("display")[```lean
attribute [scoped grind →] T
```],
  "auto 택틱 10": [
라고 쓰면 `T`가 그 이름공간에 한정된(scoped) `grind` 속성으로 등록됩니다. 여기서 `T`는 최상위 정리입니다. `→`는 `T`의 가정에 해당하는 사실이 나타나면 `T`의 결론을 사실로 추가하라는(즉 순방향으로 쓰라는) 표시입니다. 이름공간 밖에서 `grind`에게 그 데이터베이스를 사용하라고 하려면 `open Db in grind`라고 씁니다. 이름공간은 처음 쓸 때 만들어지므로 따로 만드는 단계가 필요 없습니다.
],
  "auto_example_6'": ```lean
namespace LeDb
attribute [scoped grind →] le_antisym
end LeDb

example : ∀ n m p : Nat,
    (n ≤ p → (n ≤ m ∧ m ≤ n)) →
    n ≤ p →
    n = m := by
  open LeDb in grind
```,
  "auto 택틱 11": [
귀납적으로 정의된 명제 `c`에 대해서는
],
  "auto 택틱 12": code-role("display")[```lean
attribute [scoped grind intro] c
```],
  "auto 택틱 13": [
라고 쓰면 `c`의 생성자 _모두_를 `grind`가 쓸 수 있도록 등록할 수 있습니다.
],
  "auto 택틱 14": code-role("display")[```lean
attribute [scoped grind] d
```],
  "auto 택틱 15": [
도 추가해야 합니다. 여기서 `d`는 정의된 기호입니다. 정의에 `grind` 속성을 붙이면 `grind`가 `d`가 쓰인 곳을 펼칠 수 있게 되어, 자신이 아는 보조정리를 적용할 가능성이 더 넓어집니다.
],
  "is_fortytwo": [
```lean
def isFortytwo (x : Nat) : Prop := x = 42
```

#code-role("error")[```lean
example : ∀ x : Nat,
    (x ≤ 42 ∧ 42 ≤ x) → isFortytwo x := by
  grind  -- isFortytwo를 펼칠 줄 모름
```]

#output(severity: "error", ```
`grind` has failed, use `+verbose` to obtain diagnostic information
```)

```lean
namespace LeDb
attribute [scoped grind] isFortytwo
end LeDb

example : ∀ x : Nat,
    (x ≤ 42 ∧ 42 ≤ x) → isFortytwo x := by
  open LeDb in grind
```
],
  "auto 택틱 16": [
`scoped` 없이 `attribute [grind] …`라고 쓰면 그 보조정리는 이 파일을 불러오는 모든 곳에서 `grind`의 후보가 됩니다. 이렇게 전역으로 등록할 수도 있지만, 대개는 이름공간 안에서 `scoped`로 등록해 두고 필요할 때만 여는 편이 좋습니다. Lean의 표준 라이브러리에는 이미 `grind` 속성이 붙은 보조정리가 많이 있습니다. 한편 `solve_by_elim`이 진척을 내지 못할 때에는 `exact?` 택틱으로 라이브러리 전체에서 목표를 바로 끝내는 보조정리를 찾아볼 수 있습니다.
],
  "auto_example_8": [
```lean
example : ∀ (n m : Nat),
    n + m = m + n := by
  intro n m
  fail_if_success solve_by_elim  -- 진척 없음
  exact?  -- Nat.add_comm을 찾아냄
```

#output(severity: "information", ```
Try this:
  [apply] exact Nat.add_comm n m
```)
],
  "연습문제 re_opt_match_auto": body => exercise(stars: 3, name: "re_opt_match''", manual: true, body),
  "auto 택틱 17": [
`solve_by_elim`을 사용해 `re_opt_match`의 증명을 더욱 줄여 보세요. `apply`를 모두 없애서, 정규 표현식에 관한 특정 생성자와 보조정리의 이름을 언급할 필요가 없게 하세요(생성자와 보조정리를 `solve_by_elim`에게 알려 주는 것은 괜찮습니다). 증명 스크립트의 줄 수는 그렇게 많이 줄지 않을 것입니다. `solve_by_elim`은 `induction`이나 `cases`를 써야 할 기회를 스스로 찾지 못하기 때문입니다.
],
  "re_opt_match''": ```lean
theorem re_opt_match'' {α : Type} {re : RegExp α} {s : List α}
    (h : s =~ re) : s =~ reOpt re := by
  sorry
```,
  "연습문제 pumping_redux": body => exercise(stars: 3, name: "weak_pumping", level: "advanced", optional: true, manual: true, body),
  "auto 택틱 18": [
`solve_by_elim`, `lia`, 그리고 이 장에서 배운 다른 유용한 택틱을 사용해 #link(<lf-Automation>)[Automation]의 약한 펌핑 보조정리 연습문제에 대한 여러분의 증명(또는 "공식" 해답 증명)을 줄여 보세요.
],
  "weak_pumping": ```lean
theorem weak_pumping {α : Type} {re : RegExp α} {s : List α}
    (hmatch : s =~ re) (hlen : re.pumpingConstant ≤ s.length) :
    ∃ s₁ s₂ s₃ : List α,
      s = s₁ ++ s₂ ++ s₃ ∧ s₂ ≠ [] ∧
      ∀ m, s₁ ++ napp m s₂ ++ s₃ =~ re := by
  sorry
```,
  "연습문제 pumping_redux_strong": body => exercise(stars: 3, name: "pumping", level: "advanced", optional: true, manual: true, body),
  "auto 택틱 19": [
`solve_by_elim`, `lia`, 그리고 이 장에서 배운 다른 유용한 택틱을 사용해 #link(<lf-Automation>)[Automation]의 더 강한 펌핑 보조정리 연습문제에 대한 여러분의 증명(또는 "공식" 해답 증명)을 줄여 보세요.
],
  "pumping": ```lean
theorem pumping {α : Type} {re : RegExp α} {s : List α}
    (hmatch : s =~ re) (hlen : re.pumpingConstant ≤ s.length) :
    ∃ s₁ s₂ s₃ : List α,
      s = s₁ ++ s₂ ++ s₃ ∧ s₂ ≠ [] ∧
      s₁.length + s₂.length ≤ re.pumpingConstant ∧
      ∀ m, s₁ ++ napp m s₂ ++ s₃ =~ re := by
  sorry
```,
  "auto 택틱 20": [
=== 메타변수와 인스턴스화 미루기 <lf-AltAuto--4-2>
],
  "auto 택틱 21": [
Lean의 `apply`와 `solve_by_elim`은 양화사의 인스턴스화를 뒤로 미룰 수 있습니다. 이 기능이 왜 필요한지 알아보기 위해 다음의 간단한 예를 다시 살펴봅시다.
],
  "trans_example1": ```lean
example : ∀ a b c d : Nat,
    a ≤ b + b * c →
    (1 + c) * b ≤ d →
    a ≤ d := by
  intro a b c d h₁ h₂
  apply Nat.le_trans (m := b + b * c)
    -- ^ 중간 값을 직접 제공해야 합니다
  · apply h₁
  · rw [Nat.add_mul, Nat.one_mul] at h₂; rw [Nat.mul_comm]; apply h₂
```,
  "auto 택틱 22": [
증명의 첫 단계에서는 `Nat.le_trans`의 "숨은" 인자 `m`에 꽤 긴 식을 명시적으로 제공했습니다. 그 까닭을 알려면 `Nat.le_trans`의 타입을 보면 됩니다.
],
  "auto 택틱 23": [
```lean
#check @Nat.le_trans
```

#output(severity: "information", ```
@Nat.le_trans : ∀ {n m k : Nat}, n ≤ m → m ≤ k → n ≤ k
```)
],
  "auto 택틱 24": [
이 보조정리는 결론에 나타나지 않는 변수 `m`에 대해 양화되어 있어서, 결론을 목표 상태와 단일화해도 `m`에 알맞은 값을 찾는 데 도움이 되지 않습니다. 하지만 Lean의 `apply`는 이런 경우에도 실패하지 않습니다. 값을 정하지 못한 변수는 _메타변수_ `?m`으로 남겨 두었다가 나중에 채웁니다.
],
  "auto 택틱 25": [
명시적인 `(m := …)` 인자를 피하는 방법 하나는 이미 알고 있습니다. 바로 `h₁`을 `Nat.le_trans`의 (첫 번째) 명시적 인자로 넘기는 것입니다. 하지만 그냥 `apply`만 써도 됩니다.
],
  "trans_example1'": ```lean
example : ∀ a b c d : Nat,
    a ≤ b + b * c →
    (1 + c) * b ≤ d →
    a ≤ d := by
  intro a b c d h₁ h₂
  apply Nat.le_trans  -- (1)
  · apply h₁  -- (2)
  · rw [Nat.add_mul, Nat.one_mul] at h₂; rw [Nat.mul_comm]; apply h₂
```,
  "auto 택틱 26": [
`apply h` 택틱은 목표 상태를 `h`의 결론과 단일화한 뒤에, 그 과정에서 도입된 변수 가운데 단일화 도중에 구체적인 값을 받지 못한 것이 있으면 메타변수로 남겨 둡니다.
],
  "auto 택틱 27": [
위의 증명을 한 단계씩 따라가 보면, 위치 `(1)`의 목표 상태에서 만들어진 두 하위 목표 모두에 _메타변수_ `?m`이 등장하는 것을 볼 수 있습니다. 다음 단계(위치 `(2)`)는 `?m`을 구체적인 값으로 대체합니다. 두 번째 하위 목표를 다루기 시작하면, 이 하위 목표에 나타난 `?m`이 첫 번째 하위 목표에서 받은 값으로 바뀌어 있음을 확인할 수 있습니다.
],
  "auto 택틱 28": [
지금까지 본 택틱 중 `constructor`와 `solve_by_elim`도 마찬가지로 메타변수를 남겨 둘 수 있습니다. 예를 들어 다음 증명에서 `solve_by_elim`은 `Nat.le_trans`의 중간 값을 스스로 찾아냅니다.
],
  "trans_example2": [
```lean
example : ∀ a b c d : Nat,
    a ≤ b + b * c →
    b + b * c ≤ d →
    a ≤ d := by
  intro a b c d h₁ h₂
  show_term solve_by_elim [Nat.le_trans]
```

#output(severity: "information", ```
Try this:
  [apply] exact Nat.le_trans h₁ h₂
```)
],
  "auto 택틱 29": [
`solve_by_elim`은 내부에서 `apply`를 쓰므로 처음부터 이렇게 동작합니다.
],
  "auto 택틱 30": [
전문가의 팁: 메타변수가 남는 보조정리를 많이 후보로 주면 탐색할 경우의 수가 늘어나 `solve_by_elim`이 훨씬 느려질 수 있습니다. 후보 목록은 꼭 필요한 보조정리만으로 작게 유지하는 편이 좋습니다.
],
  "auto 택틱 31": [
== 택틱 만들기: 매크로와 메타프로그래밍 <lf-AltAuto--5>
],
  "auto 택틱 32": [
지금까지 사용해 온 택틱은 Lean 자신으로 구현되어 있으며, 그 구현은 Lean의 내부 구조에 접근하는 메타프로그래밍 API를 사용합니다. 일반적인 Lean 사용자가 처음부터 이런 택틱을 작성할 일은 드뭅니다.
],
  "auto 택틱 33": [
하지만 Lean에서는 `macro`로 기존 택틱을 조합해 새 택틱을 간단히 정의할 수 있고, 더 복잡한 택틱은 `elab`으로 짧은 메타프로그램을 작성해 정의할 수 있습니다. 사실 우리는 줄곧 택틱 언어를 써 왔습니다. `by` 다음에 쓰는 것이 모두 택틱 프로그램입니다. 가장 기본적인 수준에서 이런 프로그램은 내장 택틱을 호출하는 것일 뿐입니다. 이 장의 앞부분에서 배운 택틱 조합자도 이 언어의 일부입니다.
],
  "auto 택틱 34": [
이제부터는 매크로와 `elab`을 이용해 우리가 직접 작성해야 하는 증명 스크립트의 양을 줄이는 방법을 살펴봅니다.
],
  "auto 택틱 35": [
=== 택틱 매크로 <lf-AltAuto--5-1>
],
  "auto 택틱 36": [
다음은 간단한 택틱 매크로의 예입니다. (`scoped`를 붙이면 이 택틱은 이 장의 이름공간 안에서만 쓸 수 있습니다.)
],
  "simpl_and_try": ```lean
scoped macro "simpl_and_try " tac:tactic : tactic =>
  `(tactic| (simp <;> try $tac:tactic))
```,
  "auto 택틱 37": [
이 코드는 택틱 `tac` 하나를 인자로 받는 `simpl_and_try`라는 새 택틱을 정의하며, 이 택틱은 `simp <;> try tac`과 동치가 되도록 정의됩니다. 이제 증명에서 "`simpl_and_try rfl`"이라고 쓰는 것은 "`simp <;> try rfl`"이라고 쓰는 것과 같습니다.
],
  "sat_ex₁": ```lean
example : 1 + 1 = 2 := by
  simpl_and_try rfl

example : ∀ (n : Nat), 1 - 1 + n + 1 = 1 + n := by
  intro n; simpl_and_try rfl; lia
```,
  "auto 택틱 38": [
물론 이 작은 택틱은 그다지 유용하지 않습니다. 하지만 이 예는 매크로로 정의한 택틱을 매개변수화할 수 있고, 그 본문 자체가 증명의 문맥 안에서 실행될 택틱이라는 것을 보여 줍니다. 즉 매크로를 이용하면 택틱에 대한 함수를 만들 수 있습니다.
],
  "auto 택틱 39": [
좀 더 유용한 택틱을 위해, #link(<lf-Basics>)[Basics]에 나온 것과 같은 다음 세 증명이 구조적으로 얼마나 비슷한지 살펴봅시다.
],
  "plus_1_neq_0": ```lean
theorem plus_1_neq_0 : ∀ n : Nat,
    (n + 1 == 0) = false := by
  intro n; cases n
  · rfl
  · rfl

theorem not_involutive : ∀ b : Bool,
    (!!b) = b := by
  intro b; cases b
  · rfl
  · rfl

theorem and_commutative : ∀ b c : Bool, (b && c) = (c && b) := by
  intro b c; cases b
  · cases c
    · rfl
    · rfl
  · cases c
    · rfl
    · rfl
```,
  "auto 택틱 40": [
- `cases`를 수행한다.
- 각 갈래를 가능하다면 `rfl`로 마무리한다.
],
  "destructpf": ```lean
scoped macro "destructpf " x:ident : tactic =>
  `(tactic| (cases $x:ident <;> try rfl))

theorem plus_1_neq_0' : ∀ n : Nat,
    (n + 1 == 0) = false := by
  intro n; destructpf n

theorem not_involutive' : ∀ b : Bool,
    (!!b) = b := by
  intro b; destructpf b

theorem and_commutative' : ∀ b c : Bool, (b && c) = (c && b) := by
  intro b c; destructpf b <;> destructpf c
```,
  "연습문제 andb3_exchange": body => exercise(stars: 1, name: "and3_exchange", body),
  "andb3_exchange": ```lean
theorem and3_exchange :
    ∀ b c d : Bool, ((b && c) && d) = ((b && d) && c) := by
  sorry
```,
  "연습문제 andb_true_elim2": body => exercise(stars: 2, name: "and_true_elim2", body),
  "auto 택틱 41": [
다음 정리는 `destructpf`로 증명할 수 없습니다.
],
  "andb_true_elim2": ```lean
theorem and_true_elim2 : ∀ b c : Bool,
    (b && c) = true → c = true := by
  intro b c; cases b with
  | true => simp only [Bool.true_and]; intro h; rw [h]
  | false =>
    simp only [Bool.false_and]; intro h; cases c with
    | true => rfl
    | false => rw [h]
```,
  "auto 택틱 42": [
아래에 있는 `destructpf'` 정의의 주석을 풀고, `destructpf`를 개선한 여러분만의 버전을 매크로로 정의하세요. 그리고 그것을 사용해 이 정리를 증명하세요.
],
  "destructpf'": ```lean
/-
scoped macro "destructpf' " x:ident : tactic => ...
-/
```,
  "andb_true_elim2'": ```lean
theorem and_true_elim2' : ∀ b c : Bool,
    (b && c) = true → c = true := by
  sorry
```,
  "andb3_exchange'": ```lean
theorem and3_exchange' :
    ∀ b c d : Bool, ((b && c) && d) = ((b && d) && c) := by
  sorry
```,
  "auto 택틱 43": [
=== 증명 상태에 대한 매칭 <lf-AltAuto--5-2>
],
  "app_nil_r": ```lean
theorem app_nil_r : ∀ (α : Type) (lst : List α),
    lst ++ [] = lst := by
  intro α lst; induction lst with
  | nil => rfl
  | cons h t ih => simp only [List.cons_append]; rw [ih]
```,
  "auto 택틱 44": [
`rw`를 하는 시점에서는 `subst`로 `t`를 치환해 없앨 수 없습니다. 귀납 가설 `ih : t ++ [] = t`에서 등식의 양변 모두에 `t`가 있기 때문입니다. 우리가 만드는 택틱에서 어떤 가설로 재작성할지를 어떻게 골라낼 수 있을까요?
],
  "auto 택틱 45": [
이런 일을 하려면 택틱이 프로그램 항이 아니라 _증명 상태_를 들여다보고, 그 모양에 따라 할 일을 고를 수 있어야 합니다. Lean 코어에는 증명 상태에 대해 패턴 매칭하는 전용 구문이 없지만, 그 대부분을 택틱으로 흉내 낼 수 있습니다. 먼저 목표의 모양을 보고 갈래를 고르는 것부터 해 봅시다. `show t` 택틱은 목표가 `t`와 (정의상) 같은지 확인해서, 같으면 목표를 `t`의 모양으로 바꾸고 같지 않으면 실패합니다. 이것을 `first`와 함께 쓰면 됩니다.
],
  "match_ex₁": ```lean
theorem match_ex₁ : True := by
  first
  | (show True; exact True.intro)
```,
  "auto 택틱 46": [
`first | T₁ | T₂ | ... | Tn`은 `T₁`부터 차례로 시도해서 처음으로 성공하는 택틱의 결과를 받아들이는 조합자입니다. 어떤 택틱이 실패하면 그 택틱이 바꾼 증명 상태를 모두 되돌린 뒤 다음 택틱으로 넘어갑니다.
],
  "auto 택틱 47": none,
  "auto 택틱 48": [
따라서 위의 유일한 갈래는 목표가 `True`이면 `exact True.intro`를 실행하라는 뜻입니다. `show True`가 패턴, 그 뒤의 택틱들이 갈래의 오른쪽인 셈입니다.
],
  "match_ex₂": ```lean
theorem match_ex₂ : True ∧ True := by
  first
  | (show True; exact True.intro)
  | (show True ∧ True; constructor <;> exact True.intro)
```,
  "auto 택틱 49": [
어떤 갈래가 시도되는지 보려면 `trace` 택틱의 호출을 끼워 넣는 것이 도움이 될 수 있습니다. 이 택틱은 주어진 문자열을 디버깅 정보로 출력할 뿐, 증명 상태는 바꾸지 않습니다.
],
  "match_ex₂'": [
```lean
theorem match_ex₂' : True ∧ True := by
  first
  | (show True; trace "branch 1"; exact True.intro)
  | (show True ∧ True; trace "branch 2"; constructor <;> exact True.intro)
```

#output(severity: "information", ```
branch 2
```)
],
  "auto 택틱 50": [
택틱 조합자 `first`가 갈래를 고르는 방식은 항의 `match`와 크게 다릅니다. 항의 `match`에서는 처음으로 매치되는 패턴이 선택되고, 그 뒤의 갈래는 전혀 고려되지 않습니다. 사실 뒤의 갈래가 불필요하다는 것이 알려져 있으면 오류가 발생합니다.
],
  "auto 택틱 51": [
#code-role("error")[```lean
def redundant_match (n : Nat) : Nat :=
  match n with
  | x => x
  | 0 => 1
```]

#output(severity: "error", ```
Redundant alternative: Any expression matching
  0
will match one of the preceding alternatives
```)
],
  "auto 택틱 52": [
하지만 `first`에서는 어떤 갈래의 택틱이 실패하면, 어떤 갈래가 성공하거나 모든 갈래가 실패할 때까지 다음 갈래로 넘어갑니다. `show _`는 어떤 목표와도 맞으므로 와일드카드 패턴 노릇을 합니다.
],
  "match_ex₂''": [
```lean
theorem match_ex₂'' : True ∧ True := by
  first
  | (show _; trace "branch 1"; exact True.intro)
  | (show True ∧ True; trace "branch 2"; constructor <;> exact True.intro)
```

#output(severity: "information", ```
branch 1
```)

#output(severity: "information", ```
branch 2
```)
],
  "auto 택틱 53": [
첫 번째 갈래가 시도되었다가 실패했고, 그다음 두 번째 갈래가 시도되어 성공했습니다. (증명 상태와 달리 `trace`가 출력한 메시지는 갈래가 실패해도 지워지지 않습니다.) 모든 갈래가 실패하면 `first`도 실패합니다.
],
  "match_ex₂'''": [
#code-role("error")[```lean
theorem match_ex₂''' : True ∧ True := by
  first
  | (show _; trace "branch 1"; exact True.intro)
  | (show _; trace "branch 2"; exact True.intro)
```]

#output(severity: "information", ```
branch 1
```)

#output(severity: "information", ```
branch 2
```)

#output(severity: "error", ```
Type mismatch
  True.intro
has type
  True
but is expected to have type
  True ∧ True
```)
],
  "auto 택틱 54": [
이번에는 가설에 대해 매칭해 봅시다. 가설을 하나씩 훑어보는 일은 `first`와 `show`만으로는 할 수 없으므로, Lean의 메타프로그래밍 기능을 써서 작은 택틱 `match_hyp`를 직접 만들겠습니다. `elab`은 택틱의 구문과 함께, 그 택틱이 할 일을 Lean 프로그램으로 정의합니다. `match_hyp h => tac`는 가장 최근에 도입된 가설부터 차례로, `tac` 안의 이름 `h`를 그 가설의 실제 이름으로 바꾸어 실행해 봅니다. 실패하면 증명 상태를 되돌리고 다음 가설로 넘어갑니다. 함께 만드는 `trace_hyp h`는 이름 `h`를 출력합니다. 프로그램의 세부 사항은 이해하지 못해도 괜찮습니다.
],
  "match_ex₃": ```lean
open Lean Elab Tactic in
/-- `match_hyp h => tac`: 가장 최근에 도입된 가설부터 차례로, `tac` 안의
    `h`를 그 가설의 이름으로 바꾸어 실행해 봅니다. 실패하면 상태를 되돌리고
    다음 가설로 넘어가며, 처음으로 성공한 결과를 받아들입니다. -/
scoped elab "match_hyp " h:ident " => " tac:tactic : tactic =>
  withMainContext do
    for x in (← getLocalHyps).reverse do
      let x' := mkIdent (← x.fvarId!.getUserName)
      let tac' ← tac.raw.replaceM fun stx =>
        pure (if stx.isIdent && stx.getId == h.getId then some x' else none)
      let s ← saveState
      try
        evalTactic tac'
        return
      catch _ =>
        s.restore (restoreInfo := true)
    throwError "match_hyp: 성공하는 가설이 없습니다"

open Lean Elab Tactic in
/-- `trace_hyp h`: 이름 `h`를 출력합니다. -/
scoped elab "trace_hyp " h:ident : tactic =>
  addRawTrace m!"{h.getId}"

theorem match_ex₃ : ∀ (P : Prop), P → P := by
  intro P hp
  match_hyp h => apply h
```,
  "auto 택틱 55": [
가설의 실제 이름은 물론 `hp`이지만, `match_hyp`는 이를 `h`라는 이름으로 가리킵니다. `trace_hyp`를 사용하면 실제 이름을 확인할 수도 있습니다. 다음 증명은 "hp"를 출력합니다.
],
  "match_ex₃'": [
```lean
theorem match_ex₃' : ∀ (P : Prop), P → P := by
  intro P hp
  match_hyp h => (trace_hyp h; apply h)
```

#output(severity: "information", ```
hp
```)
],
  "auto 택틱 56": [
`match_hyp`의 동작을 관찰하기 위해 당분간 `trace_hyp`을 계속 사용하겠지만, 이어지는 예제들을 증명하는 데 이것이 꼭 필요하지는 않다는 점에 유의하세요.
],
  "auto 택틱 57": [
가설이 여러 개라면 `match_hyp`는 그중 어느 것을 고를까요? 여기서 항에 대한 일반 `match`와 크게 다른 점이 드러납니다. `match_hyp`는 하나가 성공할 때까지(또는 모두 실패할 때까지) 모든 가설을 시도합니다.
],
  "match_ex₄": [
```lean
theorem match_ex₄ : ∀ (P Q : Prop), P → Q → P := by
  intro P Q hp hq
  match_hyp h => (trace_hyp h; apply h)
```

#output(severity: "information", ```
hq
hp
```)
],
  "auto 택틱 58": [
이 예는 "hq"를 출력한 다음 "hp"를 출력합니다. `match_hyp`는 먼저 가장 최근에 도입된 가설 `hq`를 골라 그것을 적용해 보았습니다. 하지만 그것으로는 목표가 해결되지 않았습니다. 그래서 `match_hyp`는 _백트래킹_하여 그다음으로 최근에 도입된 가설인 `hp`를 시도합니다. 이것을 적용하면 성공합니다.
],
  "auto 택틱 59": [
하지만 성공하는 가설이 하나도 없다면 `match_hyp` 전체가 실패합니다. 명제 `P`, `Q`, `R` 자신도 문맥에 있는 가설이므로 함께 시도된다는 점에도 주목하세요.
],
  "match_ex₅": [
#code-role("error")[```lean
theorem match_ex₅ : ∀ (P Q R : Prop), P → Q → R := by
  intro P Q R hp hq
  match_hyp h => (trace_hyp h; apply h)
```]

#output(severity: "information", ```
hq
hp
R
Q
P
```)

#output(severity: "error", ```
match_hyp: 성공하는 가설이 없습니다
```)
],
  "auto 택틱 60": [
지금까지는 가설을 고르는 데 아무 조건도 두지 않았습니다. 갈래 안에 조건을 검사하는 택틱을 넣으면 더 구체적으로 지정할 수 있습니다. 예를 들어 `type_of% h`는 `h`의 타입을 나타내는 항이므로, `show type_of% h`는 목표가 가설 `h`의 타입과 같을 때에만 성공합니다.
],
  "auto 택틱 61": [
```lean
theorem match_ex₅' : ∀ (P Q : Prop), P → Q → P := by
  intro P Q hp hq
  match_hyp h => (show type_of% h; trace_hyp h; apply h)
```

#output(severity: "information", ```
hp
```)
],
  "auto 택틱 62": [
이번에는 `trace_hyp`가 출력하는 가설이 `hp`뿐이라는 점에 주목하세요. `hq`의 타입은 목표와 같지 않으므로 `show`에서 걸러져, 이름을 출력하기 전에 실패합니다.
],
  "auto 택틱 63": [
이 갈래는 가설의 타입과 목표의 결론이라는 두 곳에 _같은_ 항이 나타나기를 요구합니다.
],
  "auto 택틱 64": none,
  "auto 택틱 65": [
항에 대한 일반 `match`에서는 이런 조건을 패턴으로 나타낼 수 없습니다. 한 패턴 안에서 같은 변수를 두 번 쓰면 오류가 납니다.
],
  "auto 택틱 66": [
#code-role("error")[```lean
def dup_first_two_elts (lst : List Nat) :=
  match lst with
  | x :: x :: _ => true
  | _ => false
```]

#output(severity: "error", ```
Invalid pattern variable: Variable name `x` was already used
```)
],
  "auto 택틱 67": [
이를 가리키는 전문 용어는 _선형성_(linearity)입니다. 일반 `match`는 패턴 변수가 _선형_이어야 합니다. 즉 한 번만 사용되어야 합니다. 같은 항이 두 번 나타나야 한다는 _비선형_ 조건은 위에서처럼 갈래 안에서 따로 검사해야 합니다.
],
  "auto 택틱 68": [
`first`와 `match_hyp`에 대해 조금 배웠으니, 몇몇 간단한 귀납 증명에 나타나는 증명 패턴으로 돌아가 봅시다.
],
  "app_nil_r'": ```lean
theorem app_nil_r' : ∀ (α : Type) (lst : List α),
    lst ++ [] = lst := by
  intro α lst; induction lst with
  | nil => rfl
  | cons h t ih => simp only [List.cons_append]; rw [ih]
```,
  "auto 택틱 69": [
`match_hyp`를 사용하면 그 증명 패턴을 자동화할 수 있습니다. `guard_hyp h : _ = _`는 가설 `h`가 등식일 때에만 성공합니다. 단순화에 쓰는 보조정리 목록에는 리스트와 자연수의 경우에 필요한 것을 함께 넣었습니다.
],
  "simple_induction": ```lean
scoped macro "simple_induction " t:ident : tactic =>
  `(tactic| (induction $t:ident <;> (try simp only [List.cons_append, Nat.add_succ]) <;>
      (try match_hyp h => (guard_hyp h : _ = _; rw [h])) <;>
      rfl))

theorem app_nil_r'' : ∀ (α : Type) (lst : List α),
    lst ++ [] = lst := by
  intro α lst; simple_induction lst
```,
  "add_assoc''": ```lean
theorem add_assoc'' : ∀ n m p : Nat,
    n + (m + p) = (n + m) + p := by
  intro n m p; induction p with
  | zero => rfl
  | succ p ih => rw [Nat.add_succ, Nat.add_succ, Nat.add_succ, ih]

theorem add_assoc''' : ∀ n m p : Nat,
    n + (m + p) = (n + m) + p := by
  intro n m p; simple_induction p

theorem succ_add : ∀ n m : Nat,
    (n + 1) + m = (n + m) + 1 := by
  intro n m; induction m with
  | zero => rfl
  | succ m ih => rw [← Nat.add_assoc, ih]; rfl

theorem succ_add' : ∀ n m : Nat,
    (n + 1) + m = (n + m) + 1 := by
  intro n m; simple_induction m
```,
  "auto 택틱 70": [
=== `match_hyp`로 항진식 증명하기 <lf-AltAuto--5-3>
],
  "auto 택틱 71": [
명제적 항진식을 증명하는 자동 해결기는 그 핵심이 대개 증명 상태를 들여다보며 `apply`나 `cases`를 할 수 있는 명제를 찾는 커다란 루프입니다.
],
  "auto 택틱 72": [
그런 자동 해결기를 단순화한 우리만의 "모조품"을 만들어 봅시다. 먼저 함의부터 시작합니다.
],
  "imp_intuition": ```lean
scoped macro "imp_intuition" : tactic =>
  `(tactic| repeat (first
      | match_hyp h => (show type_of% h; apply h)
      | (show ∀ _, _; intro)
      | match_hyp h₁ => match_hyp h₂ => replace h₂ := h₁ h₂))
```,
  "auto 택틱 73": [
이 택틱은 세 갈래가 모두 실패할 때까지 반복합니다. 각 단계에서 `first`는 다음 세 가지 중 하나를 합니다.
],
  "auto 택틱 74": [
- 결론과 타입이 같은 가설을 발견합니다. 이 경우 목표는 끝납니다.
- 결론이 양화된 식임을 발견합니다(`show ∀ _, _`). 이 경우 그것을 도입합니다. 함의 `P → Q`는 그 자체로 양화된 식 `∀ (_ : P), Q`이므로, 이 경우는 함의의 도입도 처리합니다.
- 가설 `h₁`과 `h₂`가 있어 `h₁ h₂`가 타입 검사를 통과함을 발견합니다. 즉 어떤 `P`와 `Q`에 대해 `h₁ : P → Q`이고 `h₂ : P`입니다. `match_hyp`를 겹쳐 써서 두 가설에 대해 동시에 매칭하는 예는 이번이 처음입니다. 이 경우 택틱은 순방향 추론을 사용해 가설 `h₂`를 `h₁ h₂ : Q`로 바꿉니다(`replace`).
],
  "imp1": ```lean
example : ∀ (P : Prop), P → P := by
  imp_intuition

example : ∀ (P Q : Prop), P → (P → Q) → Q := by
  imp_intuition

example : ∀ (P Q R : Prop), (P → Q → R) → (Q → P → R) := by
  imp_intuition
```,
  "nor": ```lean
inductive Nor (P Q : Prop) : Prop where
  | stroke : ¬P → ¬Q → Nor P Q

theorem nor_not_or : ∀ (P Q : Prop),
    Nor P Q → ¬ (P ∨ Q) := by
  intro P Q h; cases h with
  | stroke hnp hnq =>
    intro hpq; cases hpq with
    | inl hp => solve_by_elim
    | inr hq => solve_by_elim

theorem nor_comm : ∀ (P Q : Prop),
    Nor P Q ↔ Nor Q P := by
  intro P Q; constructor
  · intro h; cases h; apply Nor.stroke <;> assumption
  · intro h; cases h; apply Nor.stroke <;> assumption

theorem nor_not : ∀ (P : Prop),
    Nor P P ↔ ¬P := by
  intro P; constructor
  · intro h; cases h; assumption
  · intro h; apply Nor.stroke <;> assumption
```,
  "연습문제 nor_intuition": body => exercise(stars: 4, name: "nor_intuition", level: "advanced", manual: true, body),
  "auto 택틱 75": [
여러분만의 택틱 `nor_intuition`을 만드세요. 이 택틱은 위의 세 정리, 즉 `nor_not_or`, `nor_comm`, `nor_not`를 완전히 자동으로 증명할 수 있어야 합니다. 해답에서 `grind`나 `solve_by_elim` 같은 자동 해결기를 사용해서는 안 됩니다.
],
  "auto 택틱 76": ```lean
-- scoped macro "nor_intuition" : tactic => ...
```,
  "nor_comm'": ```lean
theorem nor_comm' : ∀ (P Q : Prop),
    Nor P Q ↔ Nor Q P := by
  sorry

theorem nor_not' : ∀ (P : Prop),
    Nor P P ↔ ¬P := by
  sorry

theorem nor_not_and' : ∀ (P Q : Prop),
    Nor P Q → ¬ (P ∧ Q) := by
  sorry
```,
  // 복습
  "복습 1": [
- `try`, `<;>`, `repeat`, `first`, `case'`, `all_goals`
- `assumption`, `contradiction`, `subst`, `subst_vars`, `constructor`
- `lia`, `grind`
- `solve_by_elim`, `show_term`, `exact?`, 메타변수를 남기는 `apply`
- 택틱 매크로(`macro`)와 메타프로그래밍(`elab`)
],
  "복습 2": ```lean
end AltAuto
```,
)

#altauto(..side(ids, parts, tokens: tokens))
