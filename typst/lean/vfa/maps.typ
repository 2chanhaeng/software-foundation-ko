// Maps: 전체 맵과 부분 맵: 이 판의 몫. 본문은 /common/vfa/maps.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/vfa/maps.typ": maps
#show: chapter

#let ids = (
  "Maps": <vfa-Maps>,
  "전체 맵": <vfa-Maps--1>,
  "부분 맵": <vfa-Maps--2>,
  "Lists": <lf-Lists>,
)

#let tokens = (
  "option": (body: [`Option`], batchim: true),
  "A": (body: [`α`], batchim: false),
  "None": (body: [`none`], batchim: true),
  "t_empty": (body: [`TotalMap.empty`], batchim: false),
  "t_update": (body: [`TotalMap.update`], batchim: false),
  "update": (body: [`TotalMap.update`], batchim: false),
  "⇒": (body: [`=>`], batchim: false),
)

#let parts = (
  // Maps
  // 전체 맵
  "total_map": [
```lean
namespace VFA.Maps

open scoped List
open scoped VFA.Perm
```

```lean
-- `abbrev`는 `def`와 같지만, `rw` 같은 택틱도 이 정의를 펼쳐 볼 수 있게 해 줍니다.
abbrev TotalMap (α : Type) : Type := Nat → α
```
],
  "t_empty": ```lean
def TotalMap.empty {α : Type} (v : α) : TotalMap α :=
  fun _ => v
```,
  "t_update": ```lean
def TotalMap.update {α : Type} (m : TotalMap α)
    (x : Nat) (v : α) : TotalMap α :=
  fun x' => if x = x' then v else m x'
```,
  "전체 맵 1": [
예를 들어 자연수 키를 `Bool`로 보내는 맵 가운데 키 `3`은 `true`로, 나머지 모든 키는 `false`로 보내는 맵을 다음과 같이 만들 수 있습니다.
],
  "examplemap": ```lean
def exampleMap : TotalMap Bool :=
  TotalMap.update (TotalMap.update (TotalMap.empty false) 1 false) 3 true
```,
  "update_example1": ```lean
example : exampleMap 0 = false := by rfl

example : exampleMap 1 = false := by rfl

example : exampleMap 2 = false := by rfl

example : exampleMap 3 = true := by rfl
```,
  "전체 맵 2": [
이후 장들에서 맵을 사용하려면 맵이 어떻게 동작하는지에 관한 몇 가지 기본 사실이 필요합니다. 아래 연습문제를 풀지 않더라도 보조정리의 진술만큼은 확실히 이해해 두세요! (일부 증명에는 #xlink(<lf-Logic>)[Logic] 장에서 다룬 함수 외연성(functional extensionality) 원리 `funext`가 필요합니다.)
],
  "연습문제 t_apply_empty": body => exercise(stars: 1, name: "TotalMap.apply_empty", body),
  "t_apply_empty": ```lean
theorem TotalMap.apply_empty {α : Type} (x : Nat) (v : α) :
    TotalMap.empty v x = v := by
  sorry
```,
  "연습문제 t_update_eq": body => exercise(stars: 1, name: "TotalMap.update_eq", body),
  "t_update_eq": ```lean
theorem TotalMap.update_eq {α : Type} (m : TotalMap α) (x : Nat) (v : α) :
    (TotalMap.update m x v) x = v := by
  sorry
```,
  "연습문제 t_update_neq": body => exercise(stars: 1, name: "TotalMap.update_neq", body),
  "t_update_neq": ```lean
theorem TotalMap.update_neq {α : Type} (v : α) (x₁ x₂ : Nat)
    (m : TotalMap α) (h : x₁ ≠ x₂) :
    (TotalMap.update m x₁ v) x₂ = m x₂ := by
  sorry
```,
  "연습문제 t_update_shadow": body => exercise(stars: 1, name: "TotalMap.update_shadow", body),
  "t_update_shadow": ```lean
theorem TotalMap.update_shadow {α : Type} (m : TotalMap α) (v₁ v₂ : α) (x : Nat) :
    TotalMap.update (TotalMap.update m x v₁) x v₂
    = TotalMap.update m x v₂ := by
  sorry
```,
  "연습문제 t_update_same": body => exercise(stars: 1, name: "TotalMap.update_same", body),
  "t_update_same": ```lean
theorem TotalMap.update_same {α : Type} (x : Nat) (m : TotalMap α) :
    TotalMap.update m x (m x) = m := by
  sorry
```,
  "연습문제 t_update_permute": body => exercise(stars: 1, name: "TotalMap.update_permute", body),
  "t_update_permute": ```lean
theorem TotalMap.update_permute {α : Type} (v₁ v₂ : α) (x₁ x₂ : Nat)
    (m : TotalMap α) (h : x₂ ≠ x₁) :
    TotalMap.update (TotalMap.update m x₂ v₂) x₁ v₁
    = TotalMap.update (TotalMap.update m x₁ v₁) x₂ v₂ := by
  sorry
```,
  // 부분 맵
  "partial_map": ```lean
abbrev PartialMap (α : Type) : Type := TotalMap (Option α)

def PartialMap.empty {α : Type} : PartialMap α :=
  TotalMap.empty none

def PartialMap.update {α : Type} (m : PartialMap α)
    (x : Nat) (v : α) : PartialMap α :=
  TotalMap.update m x (some v)
```,
  "apply_empty": ```lean
theorem PartialMap.apply_empty {α : Type} (x : Nat) :
    @empty α x = none := by
  unfold empty
  rw [TotalMap.apply_empty]

theorem PartialMap.update_eq {α : Type} (m : PartialMap α) (x : Nat) (v : α) :
    (update m x v) x = some v := by
  unfold update
  rw [TotalMap.update_eq]

theorem PartialMap.update_neq {α : Type} (v : α) (x₁ x₂ : Nat)
    (m : PartialMap α) (h : x₂ ≠ x₁) :
    (update m x₂ v) x₁ = m x₁ := by
  unfold update
  rw [TotalMap.update_neq]
  exact h

theorem PartialMap.update_shadow {α : Type} (m : PartialMap α) (v₁ v₂ : α) (x : Nat) :
    update (update m x v₁) x v₂ = update m x v₂ := by
  unfold update
  rw [TotalMap.update_shadow]

theorem PartialMap.update_same {α : Type} (v : α) (x : Nat) (m : PartialMap α)
    (h : m x = some v) :
    update m x v = m := by
  unfold update
  rw [← h]
  apply TotalMap.update_same

theorem PartialMap.update_permute {α : Type} (v₁ v₂ : α) (x₁ x₂ : Nat)
    (m : PartialMap α) (h : x₂ ≠ x₁) :
    update (update m x₂ v₂) x₁ v₁
    = update (update m x₁ v₁) x₂ v₂ := by
  unfold update
  apply TotalMap.update_permute
  exact h

end VFA.Maps
```,
)

#maps(..side(ids, parts, tokens: tokens))
