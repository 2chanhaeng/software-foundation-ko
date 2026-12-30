// Arrays: 배열에 대한 추론: 이 판의 몫. 본문은 /common/slf/arrays.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/slf/arrays.typ": arrays
#show: chapter

#let ids = (
  "Arrays": <slf-Arrays>,
  "첫 번째 훑어보기": <slf-Arrays--1>,
  "배열 연산의 큰 풋프린트 명세": <slf-Arrays--1-1>,
  "배열 연산의 작은 풋프린트 명세": <slf-Arrays--1-2>,
  "배열 세그먼트에 대한 힙 술어": <slf-Arrays--1-3>,
  "세그먼트 기반으로 유도한 배열 연산 명세": <slf-Arrays--1-4>,
  "QuickSort의 안전성 검증": <slf-Arrays--1-5>,
  "더 자세히": <slf-Arrays--2>,
  "정렬된 리스트의 형식화": <slf-Arrays--2-1>,
  "정수 값 배열의 형식화": <slf-Arrays--2-2>,
  "Quicksort의 함수적 정확성": <slf-Arrays--2-3>,
  "hheader와 hcell의 실현": <slf-Arrays--2-4>,
  "hseg와 harray의 실현": <slf-Arrays--2-5>,
  "배열 세그먼트에 대한 초점 보조정리": <slf-Arrays--2-6>,
  "선택 사항": <slf-Arrays--3>,
  "포인터 연산의 의미론": <slf-Arrays--3-1>,
  "저수준 블록 할당의 의미론": <slf-Arrays--3-2>,
  "배열의 저수준 구현": <slf-Arrays--3-3>,
  "배열에 대한 저수준 연산의 검증": <slf-Arrays--3-4>,
  "부록": <slf-Arrays--4>,
  "pivot 함수의 검증": <slf-Arrays--4-1>,
)

#let tokens = (
  "val_array_make": (body: [`valArrayMake`], batchim: false),
  "val_array_length": (body: [`valArrayLength`], batchim: false),
  "val_array_get": (body: [`valArrayGet`], batchim: true),
  "val_array_set": (body: [`valArraySet`], batchim: true),
  "val_ptr_add": (body: [`valPtrAdd`], batchim: false),
  "val_alloc": (body: [`valAlloc`], batchim: true),
  "val_quicksort_full": (body: [`valQuicksortFull`], batchim: true, rieul: true),
  "val_uninit": (body: [`Val.uninit`], batchim: true),
  "val_get": (body: [`Prim.get`], batchim: true),
  "val_set": (body: [`Prim.set`], batchim: true),
  "vals_int": (body: [`valsInt`], batchim: false),
  "hprop": (body: [`HProp`], batchim: true),
  "heap": (body: [`Heap`], batchim: true),
  "list int": (body: [`List Int`], batchim: false),
  "list val": (body: [`List Val`], batchim: true, rieul: true),
  "permut": (body: [`Permut`], batchim: false),
  "sorted": (body: [`Sorted`], batchim: false),
  "list_of_gt": (body: [`ListOfGt`], batchim: false),
  "list_of_le": (body: [`ListOfLe`], batchim: false),
  "harray_seg": (body: [`hseg`], batchim: false),
  "triple_array_length_header": (body: [`triple_array_length_hheader`], batchim: false),
  "LibList.make": (body: [`List.replicate`], batchim: false),
  "LibList.make (abs n) v": (body: [`List.replicate n.natAbs v`], batchim: false),
  "abs": (body: [`Int.natAbs`], batchim: false),
  "nth (abs i) L": (body: [`L[i.natAbs]!`], batchim: false),
  "update (abs i) v L": (body: [`L.set i.natAbs v`], batchim: false),
  "0 ≤ i < length L": (body: [`0 ≤ i ∧ i < L.length`], batchim: false),
  "v = LibList.nth (abs i) L": (body: [`v = L[i.natAbs]!`], batchim: false),
  "x = LibList.nth 0%nat L": (body: [`x = L[0]!`], batchim: false),
  "hseg nil p j": (body: [`hseg [] p j`], batchim: false),
  "hseg (v::nil) p j": (body: [`hseg [v] p j`], batchim: false),
  "hseg (x₀::x₁::x₂::nil) p j": (body: [`hseg [x₀, x₁, x₂] p j`], batchim: false),
  "j + length L₁": (body: [`j + L₁.length`], batchim: false),
  "hseg (vals_int L) p i": (body: [`hseg (valsInt L) p i`], batchim: false),
  "hheader (length L) p": (body: [`hheader L.length p`], batchim: false),
  "(p + 1 + abs i) ~~> v": (body: [`(p + 1 + i.natAbs) ~~> v`], batchim: false),
  "p + 1 + abs i": (body: [`p + 1 + i.natAbs`], batchim: false),
  "\\−∗": (body: [`\-*`], batchim: false),
  "rew_list": (body: [`simp`], batchim: false),
  "LibList.update_nth_same": (body: [`update_nth_same`], batchim: true),
)

#let parts = (
  // Arrays
  "Arrays 1": [
```lean
-- 이 장의 이름은 모두 네임스페이스 `SLF.Arrays`에 둡니다. Coq의
-- `Module QuickSort`, `Module Realization`, `Module Pivot`은 같은 이름의
-- 네임스페이스가 됩니다.
namespace SLF.Arrays

open SLF.TLC SLF.LibSepFmap SLF.LibSepVar SLF.LibSepReference
open scoped SLF.LibSepSimpl
```

```lean
-- Coq 판은 TLC의 `LibList`를 쓰고, Lean 판은 core의 `List`를 씁니다. TLC의
-- `LibList.nth n l`은 `l[n]!`, `LibList.update n v l`은 `l.set n v`,
-- `LibList.make n v`는 `List.replicate n v`입니다. 이 장의 증명과 힌트가 쓰는
-- TLC 보조정리 가운데 core에 없는 것을 여기서 증명해 둡니다.
theorem list_middle_inv {A : Type} (n : Nat) (l : List A) :
    n < l.length →
    ∃ l₁ x l₂, l = l₁ ++ x :: l₂ ∧ l₁.length = n := by
  intro h
  exact ⟨l.take n, l[n], l.drop (n + 1), by simp, by simp; math⟩

theorem nth_middle {A : Type} [Inhabited A] (n : Nat) (l₁ : List A) (x : A)
    (l₂ : List A) :
    n = l₁.length →
    (l₁ ++ x :: l₂)[n]! = x := by
  intro E; subst E; simp

theorem update_middle {A : Type} (n : Nat) (l₁ : List A) (x y : A) (l₂ : List A) :
    n = l₁.length →
    (l₁ ++ x :: l₂).set n y = l₁ ++ y :: l₂ := by
  intro E; subst E; simp

theorem update_nth_same {A : Type} [Inhabited A] (n : Nat) (l : List A) :
    n < l.length →
    l.set n l[n]! = l := by
  intro h; rw [getElem!_pos l n h, List.set_getElem_self]

theorem nth_map {A B : Type} [Inhabited A] [Inhabited B] (f : A → B) (n : Nat)
    (l : List A) :
    n < l.length →
    (l.map f)[n]! = f l[n]! := by
  intro h; simp [getElem!_pos, h]
```
],
  // 첫 번째 훑어보기
  // 배열 연산의 큰 풋프린트 명세
  "harray": ```lean
axiom harray (L : List Val) (p : Loc) : HProp
```,
  "val_array_make": ```lean
axiom valArrayMake : Val
```,
  "triple_array_make": ```lean
axiom triple_array_make (n : Int) (v : Val) :
  n ≥ 0 →
  Triple (valArrayMake n v)
    \[]
    (funloc p => harray (List.replicate n.natAbs v) p)
```,
  "triple_array_make'": ```lean
axiom triple_array_make' (n : Int) (v : Val) :
  n ≥ 0 →
  Triple (valArrayMake n v)
    \[]
    (funloc p => \exists L, harray L p
                 \* \[n = L.length]
                 \* \[∀ i, 0 ≤ i ∧ i < n → L[i.natAbs]! = v])
```,
  "val_array_length": ```lean
axiom valArrayLength : Val
```,
  "triple_array_length": ```lean
axiom triple_array_length (L : List Val) (p : Loc) :
  Triple (valArrayLength p)
    (harray L p)
    (fun r => \[r = (L.length : Int)] \* harray L p)
```,
  "val_array_get": ```lean
axiom valArrayGet : Val
```,
  "triple_array_get": ```lean
axiom triple_array_get (L : List Val) (p : Loc) (i : Int) :
  0 ≤ i ∧ i < L.length →
  Triple (valArrayGet p i)
    (harray L p)
    (fun r => \[r = L[i.natAbs]!] \* harray L p)
```,
  "val_array_set": ```lean
axiom valArraySet : Val
```,
  "triple_array_set": ```lean
axiom triple_array_set (L : List Val) (p : Loc) (i : Int) (v : Val) :
  0 ≤ i ∧ i < L.length →
  Triple (valArraySet p i v)
    (harray L p)
    (fun _ => harray (L.set i.natAbs v) p)

-- Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Coq의
-- `Hint Resolve … : triple`은 그대로 옮기지 않습니다. 다만 이 장에서는 속성
-- `triple`을 이용해 어느 정도 대체합니다.
attribute [triple] triple_array_get triple_array_set
  triple_array_make triple_array_length
```,
  "배열 연산의 큰 풋프린트 명세 1": [
논리적 연산을 쓰면 결과 배열을 `((List.replicate n.natAbs v).set i.natAbs w)[j.natAbs]!`로 기술할 수 있습니다. `i ≠ j`이면 이 식은 재작성을 통해 `v`로 단순화됩니다. 다시 말해, 모든 추론이 가설을 전혀 쓰지 않고 제자리 재작성만으로 이루어집니다.
],
  "배열 연산의 큰 풋프린트 명세 2": [
외연적 특성화를 쓰면 연산 `Array.make` `n` `v`는 모든 유효한 인덱스 `k`에 대해 `L[k.natAbs]! = v`가 성립하는 배열 `L`로 기술됩니다. 같은 방식으로 연산 `Array.set` `t` `i` `w`는 `L'[i.natAbs]! = w`이고, `k ≠ i`인 모든 유효한 인덱스 `k`에 대해 `L'[k.natAbs]! = L[k.natAbs]!`인 배열 `L'`을 반환한다고 기술될 것입니다. 그러면 최종 값은 `L'[j.natAbs]!`로 기술됩니다. `i ≠ j`라는 가정 아래 이 값이 `v`와 같음을 증명하려면 두 가설을 하나씩 써서 재작성을 두 번 해야 합니다. `L'[j.natAbs]!`는 `L[j.natAbs]!`와 같고, 따라서 `v`와 같습니다.
],
  // 배열 연산의 작은 풋프린트 명세
  "hcell": ```lean
axiom hcell (v : Val) (p : Loc) (i : Int) : HProp
```,
  "hheader": ```lean
axiom hheader (n : Int) (p : Loc) : HProp
```,
  "triple_array_length_hheader": ```lean
axiom triple_array_length_hheader (n : Int) (p : Loc) :
  Triple (valArrayLength p)
    (hheader n p)
    (fun r => \[r = n] \* hheader n p)
```,
  "triple_array_get_hcell": ```lean
axiom triple_array_get_hcell (p : Loc) (i : Int) (v : Val) :
  Triple (valArrayGet p i)
    (hcell v p i)
    (fun r => \[r = v] \* hcell v p i)

axiom triple_array_set_hcell (p : Loc) (i : Int) (v w : Val) :
  Triple (valArraySet p i v)
    (hcell w p i)
    (fun _ => hcell v p i)
```,
  // 배열 세그먼트에 대한 힙 술어
  "hseg": ```lean
def hseg (L : List Val) (p : Loc) (j : Int) : HProp :=
  match L with
  | [] => \[]
  | x :: L' => (hcell x p j) \* (hseg L' p (j + 1))
```,
  "hseg_nil": ```lean
axiom hseg_nil (p : Loc) (j : Int) :
  hseg [] p j = \[]
```,
  "hseg_one": ```lean
axiom hseg_one (v : Val) (p : Loc) (j : Int) :
  hseg [v] p j = hcell v p j
```,
  "hseg_app": ```lean
axiom hseg_app (p : Loc) (j : Int) (L₁ L₂ : List Val) :
    hseg (L₁ ++ L₂) p j
  = hseg L₁ p j \* hseg L₂ p (j + L₁.length)
```,
  "hseg_cons": ```lean
theorem hseg_cons (v : Val) (p : Loc) (j : Int) (L : List Val) :
    hseg (v :: L) p j = hcell v p j \* hseg L p (j + 1) := by
  rfl

theorem hseg_last (v : Val) (p : Loc) (j : Int) (L : List Val) :
    hseg (L ++ [v]) p j = hseg L p j \* hcell v p (j + L.length) := by
  rw [hseg_app]; rw [hseg_cons, hseg_nil]; xsimpl
```,
  "hseg_cons_r": ```lean
theorem hseg_cons_r (L : List Val) (v : Val) (p : Loc) (j₁ j₂ : Int) :
    j₂ = j₁ + 1 →
    hcell v p j₁ \* hseg L p j₂ ==> hseg (v :: L) p j₁ := by
  intro E; subst E; rw [hseg_cons]; exact himpl_refl _

theorem hseg_app_r (p : Loc) (L₁ L₂ : List Val) (j₁ j₂ : Int) :
    j₂ = j₁ + L₁.length →
    hseg L₁ p j₁ \* hseg L₂ p j₂ ==> hseg (L₁ ++ L₂) p j₁ := by
  intro E; subst E; rw [hseg_app]; exact himpl_refl _

theorem hseg_last_r (v : Val) (p : Loc) (j : Int) (L : List Val) (j' : Int) :
    j' = j + L.length →
    hseg L p j \* hcell v p j' ==> hseg (L ++ [v]) p j := by
  intro E; subst E; rw [hseg_last]; exact himpl_refl _
```,
  // 세그먼트 기반으로 유도한 배열 연산 명세
  "triple_array_make_hseg": ```lean
axiom triple_array_make_hseg (n : Int) (v : Val) :
  n ≥ 0 →
  Triple (valArrayMake n v)
    \[]
    (funloc p => hheader n.natAbs p \* hseg (List.replicate n.natAbs v) p 0)

axiom triple_array_get_hseg (L : List Val) (p : Loc) (i j : Int) :
  0 ≤ i - j ∧ i - j < L.length →
  Triple (valArrayGet p i)
    (hseg L p j)
    (fun r => \[r = L[(i - j).natAbs]!] \* hseg L p j)

axiom triple_array_set_hseg (L : List Val) (p : Loc) (i j : Int) (v : Val) :
  0 ≤ i - j ∧ i - j < L.length →
  Triple (valArraySet p i v)
    (hseg L p j)
    (fun _ => hseg (L.set (i - j).natAbs v) p j)
```,
  // QuickSort의 안전성 검증
  "QuickSort의 안전성 검증 1": ```lean
namespace QuickSort
```,
  "val_pivot": ```lean
axiom valPivot : Val

axiom triple_pivot_safety (p : Loc) (i n : Int) (L : List Val) :
  n = L.length →
  n ≥ 1 →
  Triple (valPivot p i n)
    (hseg L p i)
    (fun r => \exists (j : Int), \[r = Val.int j] \*
              \exists (x : Int) (L' L₁ L₂ : List Val), hseg L' p i \* \[
                  L'.length = L.length
                ∧ L' = L₁ ++ Val.int x :: L₂
                ∧ j - i = L₁.length ])
```,
  "val_quicksort": ```lean
noncomputable def valQuicksort : Val :=
  <{ fix `f `p `i `n =>
       let `b = `n > 1 in
       if `b then
         let `j = valPivot `p `i `n in
         let `n1 = `j - `i in
         `f `p `i `n1;
         let `i2 = `j + 1 in
         let `n3 = `n - `n1 in
         let `n2 = `n3 - 1 in
         `f `p `i2 `n2
       end }>
```,
  "연습문제 triple_quicksort_safety": body => exercise(stars: 4, name: "triple_quicksort_safety", body),
  "triple_quicksort_safety": ```lean
theorem triple_quicksort_safety (p : Loc) (i n : Int) (L : List Val) :
    n = L.length →
    i ≥ 0 →
    Triple (valQuicksort p i n)
      (hseg L p i)
      (fun _ => \exists L', \[L'.length = L.length] \* hseg L' p i) := by
  intro Hn Hi; revert i L; induction_wf IH : (downto 0) n; intro i L Hn Hi
  sorry
```,
  // 더 자세히
  // 정렬된 리스트의 형식화
  "정렬된 리스트의 형식화 1": ```lean
section SortedLists
```,
  "permut": ```lean
inductive Permut {A : Type} : List A → List A → Prop where
  | mid (L₁ L₂ L₃ L₄ : List A) :
      Permut (L₁ ++ (L₂ ++ (L₃ ++ L₄))) (L₁ ++ (L₃ ++ (L₂ ++ L₄)))
  | trans (L₃ L₁ L₂ : List A) :
      Permut L₁ L₂ →
      Permut L₂ L₃ →
      Permut L₁ L₃
```,
  "permut_refl": ```lean
theorem permut_refl {A : Type} (L : List A) :
    Permut L L := by
  exact Permut.mid [] [] [] L

theorem permut_sym {A : Type} (L₁ L₂ : List A) :
    Permut L₁ L₂ →
    Permut L₂ L₁ := by
  intro M
  induction M with
  | mid L₁ L₂ L₃ L₄ => exact Permut.mid L₁ L₃ L₂ L₄
  | trans L₃ L₁ L₂ _ _ IH₁ IH₂ => exact Permut.trans _ _ _ IH₂ IH₁
```,
  "permut_length": ```lean
theorem permut_length {A : Type} (L L' : List A) :
    Permut L L' →
    L.length = L'.length := by
  intro M
  induction M with
  | mid => simp only [List.length_append]; math
  | trans _ _ _ _ _ IH₁ IH₂ => math
```,
  "permut_app": ```lean
theorem permut_app {A : Type} (L₁ L₂ L₁' L₂' : List A) :
    Permut L₁ L₁' →
    Permut L₂ L₂' →
    Permut (L₁ ++ L₂) (L₁' ++ L₂') := by
  intro M₁ M₂; apply Permut.trans _ _ (L₁' ++ L₂)
  · clear M₂
    induction M₁ with
    | mid L₁ L₂' L₃ L₄ => simp only [List.append_assoc]; exact Permut.mid _ _ _ _
    | trans L₃ L₁ L₂' _ _ _ IH₂ => exact Permut.trans _ _ _ ‹_› IH₂
  · clear M₁
    induction M₂ with
    | mid L₁ L₂ L₃ L₄ =>
      repeat rw [← List.append_assoc L₁']
      exact Permut.mid _ _ _ _
    | trans L₃ L₁ L₂ _ _ _ IH₂ => exact Permut.trans _ _ _ ‹_› IH₂
```,
  "permut_cons": ```lean
theorem permut_cons {A : Type} (x : A) (L₁ L₁' : List A) :
    Permut L₁ L₁' →
    Permut (x :: L₁) (x :: L₁') := by
  intro M; exact permut_app [x] L₁ [x] L₁' (permut_refl _) M

theorem permut_last {A : Type} (x : A) (L₁ L₁' : List A) :
    Permut L₁ L₁' →
    Permut (L₁ ++ [x]) (L₁' ++ [x]) := by
  intro M; exact permut_app L₁ [x] L₁' [x] M (permut_refl _)
```,
  "permut_swap_first_two": ```lean
theorem permut_swap_first_two {A : Type} (x y : A) (L : List A) :
    Permut (x :: y :: L) (y :: x :: L) := by
  exact Permut.mid [] [x] [y] L

theorem permut_swap_first_last {A : Type} (x : A) (L : List A) :
    Permut (x :: L) (L ++ [x]) := by
  have M := Permut.mid [] [x] L []
  simp only [List.nil_append, List.append_nil] at M; exact M
```,
  "permut_Forall": ```lean
theorem permut_Forall {A : Type} (P : A → Prop) (L L' : List A) :
    (∀ x ∈ L, P x) →
    Permut L L' →
    (∀ x ∈ L', P x) := by
  intro N M; revert N
  induction M with
  | mid => simp only [List.mem_append]; intro N x Hx; apply N; grind
  | trans _ _ _ _ _ IH₁ IH₂ => intro N; exact IH₂ (IH₁ N)
```,
  "sorted": ```lean
inductive Sorted : List Int → Prop where
  | nil :
     Sorted []
  | one (x : Int) :
     Sorted [x]
  | cons (x y : Int) (L : List Int) :
     x ≤ y →
     Sorted (y :: L) →
     Sorted (x :: y :: L)
```,
  "list_of_gt": ```lean
def ListOfGt (x : Int) (L : List Int) : Prop :=
  ∀ y ∈ L, y > x

def ListOfLe (x : Int) (L : List Int) : Prop :=
  ∀ y ∈ L, y ≤ x
```,
  "sorted_cons_gt": ```lean
theorem sorted_cons_gt (x : Int) (L : List Int) :
    ListOfGt x L →
    Sorted L →
    Sorted (x :: L) := by
  intro N M; cases L with
  | nil => exact Sorted.one x
  | cons y L' =>
    have Hv := N y List.mem_cons_self
    exact Sorted.cons _ _ _ (by math) M
```,
  "sorted_app_le": ```lean
theorem sorted_app_le (x : Int) (L₁ L₂ : List Int) :
    ListOfLe x L₁ →
    Sorted L₁ →
    Sorted (x :: L₂) →
    Sorted (L₁ ++ x :: L₂) := by
  intro N M₁ M₂; induction M₁ with
  | nil => exact M₂
  | one y =>
    have Hv := N y List.mem_cons_self
    exact Sorted.cons _ _ _ Hv M₂
  | cons y z L Hyz _ IH =>
    have N' : ListOfLe x (z :: L) := fun w Hw => N w (List.mem_cons_of_mem _ Hw)
    exact Sorted.cons _ _ _ Hyz (IH N')

end SortedLists
```,
  // 정수 값 배열의 형식화
  "vals_int": ```lean
def valsInt (L : List Int) : List Val :=
  L.map Val.int
```,
  "정수 값 배열의 형식화 1": [
`valsInt`에 대한 추론을 쉽게 하기 위해, Coq 판은 아래에 진술한 재작성 규칙들을 TLC의 재작성 택틱 `rew_list`와 `rew_listx`에 등록합니다. Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Lean 판의 증명은 그 자리에서 `simp`나, 쓸 규칙을 적은 `simp only [...]`를 씁니다. 다만 이 장에서는 `simp` 속성을 이용해 어느 정도 대체합니다. 이 규칙들을 `attribute [scoped simp]`로 `simp`의 규칙 집합에 넣으며, `scoped`이므로 이 규칙들은 이 네임스페이스(`QuickSort`)를 연 곳에서만 쓰입니다.
],
  "vals_int_nil": ```lean
theorem vals_int_nil :
    valsInt [] = [] := by
  rfl

theorem vals_int_cons (x : Int) (L : List Int) :
    valsInt (x :: L) = Val.int x :: valsInt L := by
  rfl

theorem vals_int_app (L₁ L₂ : List Int) :
    valsInt (L₁ ++ L₂) = valsInt L₁ ++ valsInt L₂ := by
  unfold valsInt; simp

theorem vals_int_last (x : Int) (L : List Int) :
    valsInt (L ++ [x]) = valsInt L ++ [Val.int x] := by
  unfold valsInt; simp

theorem length_vals_int (L : List Int) :
    (valsInt L).length = L.length := by
  unfold valsInt; simp

attribute [scoped simp] vals_int_nil vals_int_cons vals_int_app
  vals_int_last length_vals_int
```,
  // Quicksort의 함수적 정확성
  "triple_pivot": ```lean
axiom triple_pivot (n : Int) (p : Loc) (i : Int) (L : List Int) :
  n = L.length →
  n ≥ 1 →
  Triple (valPivot p i n)
    (hseg (valsInt L) p i)
    (fun r => \exists j, \[r = Val.int j] \*
              \exists x L' L₁ L₂, hseg (valsInt L') p i \* \[
                  Permut L L'
                ∧ L' = L₁ ++ x :: L₂
                ∧ j - i = L₁.length
                ∧ ListOfLe x L₁
                ∧ ListOfGt x L₂ ])
```,
  "연습문제 triple_quicksort": body => exercise(stars: 5, name: "triple_quicksort", optional: true, body),
  "triple_quicksort": ```lean
theorem triple_quicksort (p : Loc) (i n : Int) (L : List Int) :
    n = L.length →
    i ≥ 0 →
    Triple (valQuicksort p i n)
      (hseg (valsInt L) p i)
      (fun _ => \exists L', \[Permut L L' ∧ Sorted L']
                            \* hseg (valsInt L') p i) := by
  sorry
```,
  "val_quicksort_full": ```lean
noncomputable def valQuicksortFull : Val :=
  <{ fun `p =>
       let `n = valArrayLength `p in
       valQuicksort `p 0 `n }>
```,
  "harray_eq": ```lean
axiom harray_eq (p : Loc) (L : List Val) :
  harray L p = \exists (n : Int), \[n = L.length] \* hheader n p \* hseg L p 0
```,
  "연습문제 triple_quicksort_full": body => exercise(stars: 2, name: "triple_quicksort_full", optional: true, body),
  "triple_quicksort_full": ```lean
theorem triple_quicksort_full (p : Loc) (L : List Int) :
    Triple (valQuicksortFull p)
      (harray (valsInt L) p)
      (fun _ => \exists L', \[Permut L L' ∧ Sorted L']
                \* harray (valsInt L') p) := by
  sorry
```,
  "Quicksort의 함수적 정확성 1": ```lean
end QuickSort
```,
  // hheader와 hcell의 실현
  "hheader와 hcell의 실현 1": ```lean
namespace Realization
```,
  "hheader와 hcell의 실현 2": ```lean
def hheader (n : Int) (p : Loc) : HProp :=
  p ~~> (Val.int n)
```,
  "hheader와 hcell의 실현 3": [
Lean에는 정의를 다시 접는 `fold` 택틱이 따로 없으므로, `hheader`의 정의를 등식으로 다시 쓴 보조정리를 진술합니다. 이 보조정리로 `rw`를 수행하면 방향에 따라 정의를 펼치는 효과(`rw [hheader_eq]`)나 접는 효과(`rw [← hheader_eq]`)를 얻습니다. `xchange`에도 같은 방식으로 쓸 수 있습니다(`xchange <- (hheader_eq q)`). 더 일반적으로, 모든 표현 술어에 대해 그 정의를 등식으로 다시 써 두기를 강력히 권장합니다.
],
  "hheader_eq": ```lean
theorem hheader_eq (p : Loc) (n : Int) :
    (hheader n p) = (p ~~> (Val.int n)) := by
  rfl
```,
  "hheader와 hcell의 실현 4": ```lean
def hcell (v : Val) (p : Loc) (i : Int) : HProp :=
  ((p + 1 + i.natAbs) ~~> v) \* \[i ≥ 0]
```,
  "hcell_eq": ```lean
theorem hcell_eq (v : Val) (p : Loc) (i : Int) :
    (hcell v p i) = ((p + 1 + i.natAbs) ~~> v) \* \[i ≥ 0] := by
  rfl
```,
  "hcell_nonneg": ```lean
theorem hcell_nonneg (v : Val) (p : Loc) (i : Int) :
    hcell v p i ==> hcell v p i \* \[i ≥ 0] := by
  unfold hcell; xsimpl <;> intro Hi <;> exact Hi
```,
  // hseg와 harray의 실현
  "hseg와 harray의 실현 1": ```lean
def hseg (L : List Val) (p : Loc) (j : Int) : HProp :=
  match L with
  | [] => \[]
  | x :: L' => (hcell x p j) \* (hseg L' p (j + 1))
```,
  "hseg와 harray의 실현 2": ```lean
def harray (L : List Val) (p : Loc) : HProp :=
  hheader L.length p \* hseg L p 0
```,
  "hseg와 harray의 실현 3": ```lean
theorem harray_eq (p : Loc) (L : List Val) :
    harray L p = \exists (n : Int), \[n = L.length] \* hheader n p \* hseg L p 0 := by
  unfold harray; xsimpl; rfl
  · intro n E; subst E; exact himpl_refl _
```,
  "hseg와 harray의 실현 4": [
`hseg L p j`에 관한 성질을 증명하다 보면 `hseg L p j₁`과 `hseg L p j₂`가 서로 맞지 않는 상황을 자주 만나는데, 이때 `j₁`과 `j₂`는 같다고 증명할 수는 있지만 단일화되지는 않습니다. 증명을 어지럽히지 않으려면 다음 보조정리가 아주 유용합니다. Coq 판은 이 보조정리를 `math`와 함께 쓰는 자동화 힌트로도 등록합니다. Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Lean 판은 필요한 곳에서 오프셋을 `rw [show … by math]`로 맞춥니다.
],
  "hseg_start_eq": ```lean
theorem hseg_start_eq (L : List Val) (p : Loc) (j₁ j₂ : Int) :
    j₁ = j₂ →
    hseg L p j₁ ==> hseg L p j₂ := by
  intro E; subst E; exact himpl_refl _
```,
  "hseg와 harray의 실현 5": ```lean
theorem hseg_nil (p : Loc) (j : Int) :
    hseg [] p j = \[] := by
  rfl

theorem hseg_one (v : Val) (p : Loc) (j : Int) :
    hseg [v] p j = hcell v p j := by
  simp only [hseg]; xsimpl

theorem hseg_cons (v : Val) (p : Loc) (j : Int) (L : List Val) :
    hseg (v :: L) p j = hcell v p j \* hseg L p (j + 1) := by
  simp only [hseg]
```,
  "연습문제 hseg_app": body => exercise(stars: 3, name: "hseg_app", body),
  "hseg와 harray의 실현 6": ```lean
theorem hseg_app (L₁ L₂ : List Val) (p : Loc) (j : Int) :
    hseg (L₁ ++ L₂) p j
  = hseg L₁ p j \* hseg L₂ p (j + L₁.length) := by
  sorry
```,
  // 배열 세그먼트에 대한 초점 보조정리
  "harray_focus_read'": ```lean
axiom harray_focus_read' (i : Int) (L : List Val) (p : Loc) :
  0 ≤ i ∧ i < L.length →
      harray L p
  ==> let v := L[i.natAbs]!;
      (hcell v p i) \* (hcell v p i \-* harray L p)
```,
  "harray_focus'": ```lean
axiom harray_focus' (i : Int) (L : List Val) (p : Loc) :
  0 ≤ i ∧ i < L.length →
      harray L p
  ==> let v := L[i.natAbs]!;
         (hcell v p i)
      \* (\forall w, hcell w p i \-* harray (L.set i.natAbs w) p)
```,
  "연습문제 hseg_focus": body => exercise(stars: 4, name: "hseg_focus_relative", body),
  "배열 세그먼트에 대한 초점 보조정리 1": [
배열 _세그먼트_에 대한 다음 초점 보조정리를 증명하세요. 힌트: 귀납법에 의한 증명도 가능하지만, 이 장의 첫머리에서 증명해 둔 `list_middle_inv`, `nth_middle`, `update_middle`을 활용하면 더 간단하게 증명할 수 있습니다. `l[n]!`를 쓰려면 원소 타입에 `Inhabited` 인스턴스가 있어야 하는데, `Val`에는 이미 있습니다.
],
  "hseg_focus_relative": ```lean
theorem hseg_focus_relative (k : Nat) (L : List Val) (p : Loc) (j : Int) :
    0 ≤ k ∧ k < L.length →
        hseg L p j
    ==> let v := L[k]!;
           hcell v p (j + k)
        \* (\forall w, hcell w p (j + k) \-* hseg (L.set k w) p j) := by
  sorry
```,
  "배열 세그먼트에 대한 초점 보조정리 2": none,
  "hseg_focus": ```lean
theorem hseg_focus (i : Int) (L : List Val) (p : Loc) (j : Int) :
    0 ≤ i - j ∧ i - j < L.length →
        hseg L p j
    ==> let v := L[(i - j).natAbs]!;
           hcell v p i
        \* (\forall w, hcell w p i \-* hseg (L.set (i - j).natAbs w) p j) := by
  intro Hk; xchange (hseg_focus_relative (i - j).natAbs)
  · math
  rw [show j + ((i - j).natAbs : Int) = i by math]; xsimpl
```,
  "harray_focus": ```lean
theorem harray_focus (i : Int) (L : List Val) (p : Loc) :
    0 ≤ i ∧ i < L.length →
        harray L p
    ==> let v := L[i.natAbs]!;
           hcell v p i
        \* (\forall w, hcell w p i \-* harray (L.set i.natAbs w) p) := by
  intro Hi; unfold harray; xchange (hseg_focus i)
  · math
  dsimp only; rw [show i - 0 = i by math]; xsimpl; intro w
  xchange (hforall_specialize w); xsimpl
  rw [List.length_set]; exact himpl_refl _
```,
  "연습문제 harray_focus_read": body => exercise(stars: 3, name: "harray_focus_read", optional: true, body),
  "harray_focus_read": ```lean
theorem harray_focus_read (i : Int) (L : List Val) (p : Loc) :
    0 ≤ i ∧ i < L.length →
        harray L p
    ==> let v := L[i.natAbs]!;
        hcell v p i \* (hcell v p i \-* harray L p) := by
  sorry
```,
  "배열 세그먼트에 대한 초점 보조정리 3": none,
  // 선택 사항
  // 포인터 연산의 의미론
  "val_ptr_add": ```lean
axiom valPtrAdd : Prim
```,
  "eval_ptr_add": ```lean
axiom eval_ptr_add (p : Loc) (n : Int) (s : Heap) (Q : Val → HProp) :
  p + n ≥ 0 →
  Q (Val.loc (p + n).natAbs) s →
  Eval s (valPtrAdd (Val.loc p) (Val.int n)) Q

theorem triple_ptr_add (p : Loc) (n : Int) :
    p + n ≥ 0 →
    Triple (valPtrAdd p n)
      \[]
      (fun r => \[r = Val.loc (p + n).natAbs]) := by
  intro R s Hs; apply eval_ptr_add _ _ _ _ R; rw [hempty_inv _ Hs]
  exact hpure_intro _ rfl
```,
  "포인터 연산의 의미론 1": [
TLC 라이브러리의 `math` 택틱은 `loc`을 산술 타입으로 알아보도록 훅 하나를 인스턴스화해야 `p+n` 형태의 식을 다룰 수 있습니다. Lean 판의 `Loc`은 `Nat`의 약어이고, `SLF.LibSepReference`의 `math`가 이미 `Loc`을 펼친 뒤 `lia`를 부르므로 따로 등록할 것이 없습니다.
],
  "is_additional_arith_type": none,
  "triple_ptr_add_nonneg": ```lean
theorem triple_ptr_add_nonneg (p : Loc) (n : Int) :
    n ≥ 0 →
    Triple (valPtrAdd p n)
      \[]
      (fun r => \[r = Val.loc (p + n.natAbs)]) := by
  intro Hn; refine triple_conseq _ _ _ _ _ (triple_ptr_add _ _ ?_) ?_ ?_
  · math
  · xsimpl
  · xsimpl; rintro _ rfl; congr 1; math

attribute [triple] triple_ptr_add_nonneg
```,
  // 저수준 블록 할당의 의미론
  "val_alloc": ```lean
axiom valAlloc : Val

axiom eval_alloc (n : Int) (sa : Heap) (Q : Val → HProp) :
  n ≥ 0 →
  (∀ p sb,
    sb = Fmap.conseq (List.replicate n.natAbs Val.uninit) p →
    p ≠ null →
    Fmap.Disjoint sa sb →
    Q (Val.loc p) (sb \u sa)) →
  Eval sa (valAlloc (Val.int n)) Q
```,
  "hrange": ```lean
def hrange (L : List Val) (p : Loc) : HProp :=
  match L with
  | [] => \[]
  | x :: L' => (p ~~> x) \* (hrange L' (p + 1))

theorem hrange_intro (L : List Val) (p : Loc) :
    (hrange L p) (Fmap.conseq L p) := by
  induction L generalizing p with
  | nil => rw [Fmap.conseq_nil]; exact hempty_intro
  | cons x L' IH =>
    rw [Fmap.conseq_cons']; apply hstar_intro
    · exact hsingle_intro _ _
    · exact IH _
    · apply Fmap.disjoint_single_conseq; left; math
```,
  "triple_alloc": ```lean
theorem triple_alloc (n : Int) :
    n ≥ 0 →
    Triple (valAlloc n)
      \[]
      (funloc p => hrange (List.replicate n.natAbs Val.uninit) p \* \[p ≠ null]) := by
  intro Hn sa Hsa; apply eval_alloc _ _ _ Hn; intro p sb Esb Hp D
  rw [hempty_inv _ Hsa]; apply hexists_intro p
  rw [hstar_hpure_l]; refine ⟨rfl, ?_⟩; rw [Fmap.union_empty_r]
  rw [hstar_hpure_r]; refine ⟨?_, Hp⟩; subst Esb; exact hrange_intro _ _

attribute [triple] triple_alloc
```,
  // 배열의 저수준 구현
  "배열의 저수준 구현 1": none,
  "배열의 저수준 구현 2": ```lean
noncomputable def valArrayLength : Val :=
  <{ fun `p => Prim.get `p }>
```,
  "배열의 저수준 구현 3": ```lean
noncomputable def valArrayGet : Val :=
  <{ fun `p `i =>
       let `p1 = valPtrAdd `p 1 in
       let `q = valPtrAdd `p1 `i in
       Prim.get `q }>
```,
  "배열의 저수준 구현 4": ```lean
noncomputable def valArraySet : Val :=
  <{ fun `p `i `v =>
       let `p1 = valPtrAdd `p 1 in
       let `q = valPtrAdd `p1 `i in
       Prim.set `q `v }>
```,
  "val_array_fill": ```lean
noncomputable def valArrayFill : Val :=
  <{ fix `f `p `i `n `v =>
       let `b = `n > 0 in
       if `b then
         valArraySet `p `i `v;
         let `m = `n - 1 in
         let `j = `i + 1 in
         `f `p `j `m `v
       end }>
```,
  "배열의 저수준 구현 5": ```lean
noncomputable def valArrayMake : Val :=
  <{ fun `n `v =>
       let `m = `n + 1 in
       let `p = valAlloc `m in
       Prim.set `p `n;
       valArrayFill `p 0 `n `v;
       `p }>
```,
  // 배열에 대한 저수준 연산의 검증
  "배열에 대한 저수준 연산의 검증 1": [
이제 앞에서 소개한 `length`, `get`, `set`, `make`의 구현이 이 장 앞부분에서 공리로 둔 명세를 실제로 만족함을 증명할 수 있습니다. Coq 판은 이 증명들을 위해 `hheader`의 정의를 투명하게 설정합니다. Lean 판의 `hheader`는 보통의 정의이므로 증명이 `unfold hheader`로 직접 펼칩니다.
],
  "배열에 대한 저수준 연산의 검증 2": none,
  "배열에 대한 저수준 연산의 검증 3": [
Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Coq 판처럼 `Hint Extern`으로 `math`를 `xapp`의 힌트에 더할 수는 없습니다. 다만 이 장에서는 `macro_rules`를 이용해 어느 정도 대체합니다. `valPtrAdd`와 `valAlloc` 호출에서 생기는 산술 사전 조건을 `xapp`이 자동으로 처리하도록, `xapp`이 명세의 전제 조건을 풀 때 써 보는 택틱 `xapp_side`에 이 네임스페이스 안에서만 쓰이는 규칙을 덧붙입니다. 이제 `xapp`은 가설로 풀리지 않는 전제 조건을 `math`로 풀어 봅니다.
],
  "배열에 대한 저수준 연산의 검증 4": ```lean
-- `xapp`이 `valPtrAdd`와 `valAlloc` 호출의 산술 전제 조건을 `math`로
-- 처리하도록, 이 네임스페이스 안에서 `xapp_side`에 규칙을 덧붙입니다.
local macro_rules
  | `(tactic| xapp_side) => `(tactic| math)
```,
  "배열에 대한 저수준 연산의 검증 5": [
Coq 판은 여기서 택틱 뒤에 붙는 "\*" 접미사가 `eauto with maths`를 호출하도록 바꿉니다. Lean 판의 택틱에는 그런 접미사가 없으므로, 아래 증명은 남은 목표를 `rfl`이나 `math`로 직접 닫습니다.
],
  "auto_star": none,
  "triple_array_set_hcell": ```lean
theorem triple_array_length_hheader (n : Int) (p : Loc) :
    Triple (valArrayLength p)
      (hheader n p)
      (fun r => \[r = n] \* hheader n p) := by
  xwp; unfold hheader; xapp; rfl

theorem triple_array_get_hcell (v : Val) (p : Loc) (i : Int) :
    Triple (valArrayGet p i)
      (hcell v p i)
      (fun r => \[r = v] \* hcell v p i) := by
  xwp; unfold hcell; xpull; intro Hi; xapp; xapp; xapp; xsimpl
  · rfl
  · exact Hi

theorem triple_array_set_hcell (p : Loc) (i : Int) (v w : Val) :
    Triple (valArraySet p i v)
      (hcell w p i)
      (fun _ => hcell v p i) := by
  xwp; unfold hcell; xpull; intro Hi; xapp; xapp; xapp; xsimpl
  exact Hi
```,
  "triple_array_get_hseg": ```lean
theorem triple_array_get_hseg (L : List Val) (p : Loc) (i j : Int) :
    0 ≤ i - j ∧ i - j < L.length →
    Triple (valArrayGet p i)
      (hseg L p j)
      (fun r => \[r = L[(i - j).natAbs]!] \* hseg L p j) := by
  intro M; xtriple; xchange (hseg_focus i)
  · exact M
  dsimp only
  xapp triple_array_get_hcell
  xchange (hforall_specialize L[(i - j).natAbs]!)
  rw [update_nth_same _ _ (by math)]; xsimpl; rfl

theorem triple_array_set_hseg (L : List Val) (p : Loc) (i j : Int) (v : Val) :
    0 ≤ i - j ∧ i - j < L.length →
    Triple (valArraySet p i v)
      (hseg L p j)
      (fun _ => hseg (L.set (i - j).natAbs v) p j) := by
  intro M; xtriple; xchange (hseg_focus i)
  · exact M
  dsimp only
  xapp triple_array_set_hcell; xchange (hforall_specialize v)

theorem hseg_eq_hrange (L : List Val) (p : Loc) :
    hseg L p 0 = hrange L (p + 1) := by
  have M : ∀ (L : List Val) (k : Nat) (p : Loc), hseg L p k = hrange L (p + 1 + k) := by
    intro L; induction L with
    | nil => intro k p; rfl
    | cons x L IHL =>
      intro k p; simp only [hseg, hrange]
      rw [show p + 1 + k + 1 = p + 1 + (k + 1) by math]
      rw [← IHL]; unfold hcell; xsimpl
      math
  rw [show (0 : Int) = ((0 : Nat) : Int) by rfl, M L 0]

theorem triple_array_fill (n : Int) (L : List Val) (p : Loc) (i : Int) (v : Val) :
    n = L.length →
    Triple (valArrayFill p i n v)
      (hseg L p i)
      (fun _ => hseg (List.replicate n.natAbs v) p i) := by
  revert L p i v; induction_wf IH : (downto 0) n
  intro L p i v Hn; xwp; xapp; xif <;> intro C
  · xapp triple_array_set_hseg
    · math
    rw [show (i - i).natAbs = 0 by math]
    rcases L with _ | ⟨x, L'⟩ <;> simp only [List.length_nil, List.length_cons] at Hn
    · exfalso; math
    simp only [List.set_cons_zero]; xchange hseg_cons; xapp; xapp
    xapp <;> try math
    xchange <- hseg_cons
    rw [show n.natAbs = (n - 1).natAbs + 1 by math, List.replicate_succ]; exact himpl_refl _
  · xval; obtain rfl : n = 0 := by math
    rcases L with _ | ⟨x, L'⟩ <;> simp only [List.length_nil, List.length_cons] at Hn
    · exact himpl_refl _
    · exfalso; math

theorem triple_array_make_hseg (n : Int) (v : Val) :
    n ≥ 0 →
    Triple (valArrayMake n v)
      \[]
      (funloc p => hheader n.natAbs p \* hseg (List.replicate n.natAbs v) p 0) := by
  intro Hn; xwp; xapp; xapp; intro q Hq
  rw [show (n + 1).natAbs = n.natAbs + 1 by math]; simp only [List.replicate_succ, hrange]
  xapp; xchange <- (hheader_eq q); xchange <- hseg_eq_hrange
  xapp triple_array_fill
  · simp only [List.length_replicate]; math
  xval; xsimpl
  · rfl
  · apply himpl_of_eq; congr 1; math
```,
  "배열에 대한 저수준 연산의 검증 6": ```lean
theorem triple_array_get (L : List Val) (p : Loc) (i : Int) :
    0 ≤ i ∧ i < L.length →
    Triple (valArrayGet p i)
      (harray L p)
      (fun r => \[r = L[i.natAbs]!] \* harray L p) := by
  intro M; xtriple; unfold harray; xapp triple_array_get_hseg
  · math
  rw [show i - 0 = i by math]; xsimpl; rfl

theorem triple_array_set (L : List Val) (p : Loc) (i : Int) (v : Val) :
    0 ≤ i ∧ i < L.length →
    Triple (valArraySet p i v)
      (harray L p)
      (fun _ => harray (L.set i.natAbs v) p) := by
  intro M; xtriple; unfold harray; xapp triple_array_set_hseg
  · math
  rw [show i - 0 = i by math]; simp only [List.length_set]; xsimpl

theorem triple_array_length (L : List Val) (p : Loc) :
    Triple (valArrayLength p)
      (harray L p)
      (fun r => \[r = (L.length : Int)] \* harray L p) := by
  xtriple; unfold harray; xapp triple_array_length_hheader; xsimpl; rfl

theorem triple_array_make (n : Int) (v : Val) :
    n ≥ 0 →
    Triple (valArrayMake n v)
      \[]
      (funloc p => harray (List.replicate n.natAbs v) p) := by
  intro Hn; xtriple; unfold harray; xapp triple_array_make_hseg
  · math
  simp only [List.length_replicate]; xsimpl; intro q; rfl

end Realization
```,
  // 부록
  // pivot 함수의 검증
  "pivot 함수의 검증 1": ```lean
namespace Pivot

open QuickSort
```,
  "val_array_swap": ```lean
noncomputable def valArraySwap : Val :=
  <{ fun `p `j1 `j2 =>
      let `x1 = valArrayGet `p `j1 in
      let `x2 = valArrayGet `p `j2 in
      valArraySet `p `j1 `x2;
      valArraySet `p `j2 `x1 }>

noncomputable def valPivot : Val :=
  <{ fix `f `p `i `n =>
       let `b = `n < 2 in
       if `b then
         `i
       else
         let `x = valArrayGet `p `i in
         let `j = `i + 1 in
         let `y = valArrayGet `p `j in
         let `m = `n - 1 in
         let `c = `y <= `x in
         if `c then
           valArraySwap `p `i `j;
           `f `p `j `m
         else
           let `k = `i + `m in
           valArraySwap `p `j `k;
           `f `p `i `m }>
```,
  "triple_array_get_hseg_vals_int": ```lean
theorem triple_array_get_hseg_vals_int (L : List Int) (p : Loc) (i j : Int) :
    0 ≤ i - j ∧ i - j < L.length →
    Triple (valArrayGet p i)
      (hseg (valsInt L) p j)
      (fun r => \[r = L[(i - j).natAbs]!] \* hseg (valsInt L) p j) := by
  intro M; xtriple; xapp triple_array_get_hseg
  · simp only [length_vals_int]; math
  xsimpl; unfold valsInt; rw [nth_map _ _ _ (by math)]
```,
  "triple_array_swap_seg": ```lean
theorem triple_array_swap_seg (p : Loc) (i j₁ j₂ : Int) (L : List Val) :
    0 ≤ j₁ - i ∧ j₁ - i < L.length →
    0 ≤ j₂ - i ∧ j₂ - i < L.length →
    Triple (valArraySwap p j₁ j₂)
      (hseg L p i)
      (fun _ =>
        hseg ((L.set (j₁ - i).natAbs L[(j₂ - i).natAbs]!).set
               (j₂ - i).natAbs L[(j₁ - i).natAbs]!) p i) := by
  intro Hj₁ Hj₂; xwp
  xapp triple_array_get_hseg
  · math
  xapp triple_array_get_hseg
  · math
  xapp triple_array_set_hseg
  · math
  xapp triple_array_set_hseg
  · simp only [List.length_set]; math
  xsimpl
```,
  "triple_array_swap_seg_lists": ```lean
theorem triple_array_swap_seg_lists (L₁ L₂ L₃ : List Val) (x y : Val) (p : Loc)
    (i j₁ j₂ : Int) :
    j₁ = i + L₁.length →
    j₂ = i + L₁.length + 1 + L₂.length →
    Triple (valArraySwap p j₁ j₂)
      (hseg (L₁ ++ x :: (L₂ ++ y :: L₃)) p i)
      (fun _ => hseg (L₁ ++ y :: (L₂ ++ x :: L₃)) p i) := by
  intro H₁ H₂; xapp triple_array_swap_seg <;> try (simp; math)
  apply himpl_of_eq; congr 1
  rw [show (j₁ - i).natAbs = L₁.length by math]
  rw [show (j₂ - i).natAbs = L₁.length + 1 + L₂.length by math]
  rw [nth_middle _ _ _ _ rfl]
  rw [show L₁ ++ x :: (L₂ ++ y :: L₃) = (L₁ ++ x :: L₂) ++ y :: L₃ by simp]
  rw [nth_middle _ _ _ _ (by simp; math)]; simp only [List.append_assoc, List.cons_append]
  rw [update_middle _ _ _ _ _ rfl]
  rw [show L₁ ++ y :: (L₂ ++ y :: L₃) = (L₁ ++ y :: L₂) ++ y :: L₃ by simp]
  rw [update_middle _ _ _ _ _ (by simp; math)]; simp
```,
  "triple_array_swap_seg_self": ```lean
theorem triple_array_swap_seg_self (L : List Val) (p : Loc) (i j₁ j₂ : Int) :
    0 ≤ j₁ - i ∧ j₁ - i < L.length →
    j₂ = j₁ →
    Triple (valArraySwap p j₁ j₂)
      (hseg L p i)
      (fun _ => hseg L p i) := by
  intro H₁ E; subst E; xapp triple_array_swap_seg <;> try math
  rw [update_nth_same _ _ (by math), update_nth_same _ _ (by math)]; exact himpl_refl _
```,
  "triple_pivot'": ```lean
theorem triple_pivot' (n : Int) (p : Loc) (i : Int) (L : List Int) :
    n = L.length →
    n ≥ 1 →
    Triple (valPivot p i n)
      (hseg (valsInt L) p i)
      (fun r => \exists j, \[r = Val.int j] \*
                \exists x L' L₁ L₂, hseg (valsInt L') p i \* \[
                    Permut L L'
                  ∧ x = L[0]!
                  ∧ L' = L₁ ++ x :: L₂
                  ∧ j - i = L₁.length
                  ∧ ListOfLe x L₁
                  ∧ ListOfGt x L₂ ]) := by
  revert p i L; induction_wf IH : (downto 0) n; intro p i L HL Hn; xwp
  xapp; xif <;> intro C
  · xval; xsimpl i L[0]! L [] []
    · rfl
    · rcases L with _ | ⟨x, _ | ⟨y, L⟩⟩ <;> simp only [List.length_nil, List.length_cons] at HL
        <;> try (exfalso; math)
      refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
      · exact permut_refl _
      · rfl
      · simp
      · simp
      · intro y Hy; cases Hy
      · intro y Hy; cases Hy
  · xapp triple_array_get_hseg_vals_int <;> try math
    xapp; xapp triple_array_get_hseg_vals_int <;> try math
    xapp; xapp
    rw [show (i - i).natAbs = 0 by math, show (i + 1 - i).natAbs = 1 by math]
    obtain ⟨x, L', rfl⟩ := List.exists_cons_of_length_pos (l := L) (by math)
    simp only [List.length_cons] at *
    obtain ⟨y, L'', rfl⟩ := List.exists_cons_of_length_pos (l := L') (by math)
    simp only [vals_int_cons, List.getElem!_cons_zero, List.getElem!_cons_succ]
    xif <;> intro C'
    · xapp (triple_array_swap_seg_lists [] [] (valsInt L''))
      · simp
      · simp
      xchange hseg_cons; simp only [List.length_cons] at *
      xapp (IH (L := x :: L''))
      · math
      · simp; math
      · math
      rintro j' x' L' L₁' L₂' ⟨HP, Hx, HE, Hji, Hle, Hgt⟩; simp only [List.getElem!_cons_zero] at Hx
      subst x'
      xchange <- hseg_cons
      xsimpl j' x (y :: L') (y :: L₁') L₂'
      · rfl
      refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
      · subst HE; apply Permut.trans; apply permut_swap_first_two
        apply permut_cons; exact HP
      · rfl
      · subst HE; simp
      · simp; math
      · exact List.forall_mem_cons.2 ⟨C', Hle⟩
      · exact Hgt
    · xapp; by_cases Cend : L'' = []
      · subst Cend; simp only [vals_int_nil, List.length_cons, List.length_nil] at *
        xapp triple_array_swap_seg_self
        · simp; math
        · math
        rw [show [Val.int x, Val.int y] = [Val.int x] ++ [Val.int y] by rfl]
        xchange hseg_last; xapp (IH (L := [x]))
        · math
        · simp; math
        · math
        rintro j' x' L' L₁' L₂' ⟨HP, Hx, HE, Hji, Hle, Hgt⟩
        obtain HEQ := permut_length _ _ HP; subst x'; subst L'; simp at HEQ Hji
        obtain rfl : L₁' = [] := List.eq_nil_of_length_eq_zero (by math)
        obtain rfl : L₂' = [] := List.eq_nil_of_length_eq_zero (by math)
        simp only [List.getElem!_cons_zero, List.nil_append, List.length_cons, List.length_nil] at *
        xchange hseg_last_r
        · simp
        xsimpl j' x [x, y] [] [y]
        · rfl
        refine ⟨?_, rfl, rfl, by simp; math, ?_, ?_⟩
        · exact permut_refl _
        · intro y Hy; cases Hy
        · exact List.forall_mem_cons.2 ⟨by math, fun _ Hy => by cases Hy⟩
      · obtain ⟨L''', z, rfl⟩ := (List.eq_nil_or_concat L'').resolve_left Cend
        simp only [List.concat_eq_append, vals_int_app, vals_int_cons, vals_int_nil, List.length_cons,
          List.length_append, List.length_nil] at *
        xapp (triple_array_swap_seg_lists [Val.int x] (valsInt L''') [] y z)
        · simp
        · simp; math
        rw [show [Val.int x] ++ Val.int z :: (valsInt L''' ++ [Val.int y])
            = (Val.int x :: Val.int z :: valsInt L''') ++ [Val.int y] by simp]
        xchange hseg_last
        xapp (IH (L := x :: z :: L'''))
        · math
        · simp; math
        · math
        rintro j' x' L' L₁' L₂' ⟨HP, Hx, HE, Hji, Hle, Hgt⟩
        obtain HEQ := permut_length _ _ HP; simp only [List.getElem!_cons_zero] at *; subst x'
        xchange hseg_last_r
        · simp [← HEQ]
        xsimpl j' x (L₁' ++ x :: L₂' ++ [y]) L₁' (L₂' ++ [y])
        · rfl
        · refine ⟨?_, rfl, by simp, Hji, Hle, ?_⟩
          · subst HE; apply Permut.trans; apply permut_swap_first_two
            apply Permut.trans; apply permut_swap_first_last
            apply permut_last; refine Permut.trans _ _ _ ?_ HP; apply permut_cons
            apply permut_sym; apply permut_swap_first_last
          · subst HE; exact List.forall_mem_append.2 ⟨Hgt, List.forall_mem_singleton.2 (by math)⟩
        · subst HE; simp only [vals_int_app, vals_int_cons, vals_int_nil, List.append_assoc,
            List.cons_append]
          exact himpl_refl _
```,
  "pivot 함수의 검증 2": ```lean
end Pivot

end SLF.Arrays
```,
)

#arrays(..side(ids, parts, tokens: tokens))
