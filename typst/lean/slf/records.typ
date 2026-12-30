// Records: 레코드에 대한 추론: 이 판의 몫. 본문은 /common/slf/records.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/slf/records.typ": records
#show: chapter

#let ids = (
  "Records": <slf-Records>,
  "첫 번째 훑어보기": <slf-Records--1>,
  "개별 레코드 필드의 표현": <slf-Records--1-1>,
  "필드 집합의 표현": <slf-Records--1-2>,
  "레코드의 표현": <slf-Records--1-3>,
  "레코드 필드 읽기에 대한 추론": <slf-Records--1-4>,
  "레코드 필드 쓰기에 대한 추론": <slf-Records--1-5>,
  "초기값을 주는 레코드 할당에 대한 추론": <slf-Records--1-6>,
  "선택 학습 자료": <slf-Records--2>,
  "포인터 산술을 이용한 레코드 접근 구현": <slf-Records--2-1>,
  "hfields를 이용한 레코드 접근 명세": <slf-Records--2-2>,
  "hrecord를 이용한 레코드 접근 명세": <slf-Records--2-3>,
  "초기화 없는 레코드 할당의 구현": <slf-Records--2-4>,
  "초기화를 포함한 레코드 할당의 구현": <slf-Records--2-5>,
  "레코드 접근 연산을 지원하도록 xapp 확장하기": <slf-Records--2-6>,
  "Arrays": <slf-Arrays>,
  "Basic": <slf-Basic>,
)

#let tokens = (
  "field": (body: [`Field`], batchim: false),
  "nat": (body: [`Nat`], batchim: true),
  "val": (body: [`Val`], batchim: true, rieul: true),
  "option val": (body: [`Option Val`], batchim: true, rieul: true),
  "Some": (body: [`some`], batchim: true),
  "maps_all_fields": (body: [`MapsAllFields`], batchim: false),
  "hfields_lookup": (body: [`hfieldsLookup`], batchim: true),
  "hfields_update": (body: [`hfieldsUpdate`], batchim: false),
  "hrecord_update": (body: [`hfieldsUpdate`], batchim: false),
  "hrecords": (body: [`hrecord`], batchim: false),
  "val_get_field": (body: [`valGetField`], batchim: false),
  "val_set_field": (body: [`valSetField`], batchim: false),
  "val_new_hrecord_2": (body: [`valNewHrecord2`], batchim: false),
  "val_new_hrecord": (body: [`valNewHrecord`], batchim: false),
  "val_alloc_hrecord": (body: [`valAllocHrecord`], batchim: false),
  "val_uninit": (body: [`Val.uninit`], batchim: true),
  "ks = nat_seq 0 (length ks)": (body: [`ks = List.range' 0 ks.length`], batchim: false),
  "hrange (List.map snd kvs) (p+1)": (body: [`hrange (kvs.map Prod.snd) (p + 1)`], batchim: false),
  "hrecord ((k₁,v₁)::(k₂,v₂)::nil) p": (body: [`hrecord [(k₁, v₁), (k₂, v₂)] p`], batchim: false),
)

#let parts = (
  // Records
  "Records 1": ```lean
-- 이 장의 이름은 모두 네임스페이스 `SLF.Records`에 둡니다. Coq의
-- `Import Realization`처럼 `Arrays`의 `Realization`을 엽니다.
namespace SLF.Records

open SLF.TLC SLF.LibSepFmap SLF.LibSepVar SLF.LibSepReference
open scoped SLF.LibSepSimpl
open SLF.Arrays.Realization
```,
  // 첫 번째 훑어보기
  // 개별 레코드 필드의 표현
  "field": ```lean
abbrev Field : Type := Nat
```,
  "hfield": ```lean
def hfield (p : Loc) (k : Field) (v : Val) : HProp :=
  (p + 1 + k) ~~> v

attribute [irreducible] hfield

scoped notation:60 p:61 " `." k:max " ~~> " v:61 => hfield p k v
```,
  // 필드 집합의 표현
  "hrecord_field": ```lean
abbrev HrecordField : Type := Field × Val
```,
  "hrecord_fields": ```lean
abbrev HrecordFields : Type := List HrecordField
```,
  "필드 집합의 표현 1": none,
  "hfields": ```lean
def hfields (kvs : HrecordFields) (p : Loc) : HProp :=
  match kvs with
  | [] => \[]
  | (k, v) :: kvs' => (p `.k ~~> v) \* (hfields kvs' p)
```,
  "필드 집합의 표현 2": [
head 필드가 `x`이고 tail 필드가 `q`인 리스트 셀은 리스트 `[(head, x), (tail, q)]`로 표현됩니다. #raw("`{ head := x; tail := q }")라는 구문은 `SLF.LibSepReference`에 이미 있으므로, 이 장은 그 구문이 이 장의 `Field`로 된 목록을 만들도록 이 네임스페이스 안에서만 쓰이는 규칙(`scoped macro_rules`)을 덧붙입니다. 규칙은 값을 `Val` 타입으로 강제 변환합니다(`val%`). Coq 판은 강제 변환 때문에 파싱용 표기법과 출력용 표기법을 따로 정의하지만, Lean 판은 이 목록을 리스트 표기 그대로 출력합니다.
],
  "필드 집합의 표현 3": ```lean
-- 필드 목록 `` `{ k₁ := v₁ ; … } ``(세 개까지)의 구문은 `SLF.LibSepReference`에
-- 있습니다. 이 네임스페이스 안에서는 그 구문이 이 장의 `Field`로 된 목록을
-- 만들도록 규칙을 덧붙입니다. 값은 `Val`로 강제 변환합니다.
scoped macro_rules
  | `(`{ $k₁ := $v₁ }) => `([(($k₁ : Field), val% $v₁)])
  | `(`{ $k₁ := $v₁ ; $k₂ := $v₂ }) => `([(($k₁ : Field), val% $v₁), (($k₂ : Field), val% $v₂)])
  | `(`{ $k₁ := $v₁ ; $k₂ := $v₂ ; $k₃ := $v₃ }) =>
    `([(($k₁ : Field), val% $v₁), (($k₂ : Field), val% $v₂), (($k₃ : Field), val% $v₃)])
```,
  // 레코드의 표현
  "maps_all_fields": ```lean
def MapsAllFields (n : Nat) (kvs : HrecordFields) : Prop :=
  kvs.map Prod.fst = List.range' 0 n
```,
  "hrecord": ```lean
def hrecord (kvs : HrecordFields) (p : Loc) : HProp :=
  \exists (n : Nat), hheader n p \* hfields kvs p \* \[MapsAllFields n kvs]
```,
  "레코드의 표현 1": ```lean
-- `p ~~~> kvs`의 구문도 `SLF.LibSepReference`에 있습니다. 이 네임스페이스
-- 안에서는 이 장의 `hrecord`를 가리키게 합니다.
scoped macro_rules
  | `($p ~~~> $kvs) => `(hrecord $kvs $p)
```,
  "레코드의 표현 2": [
다음 보조정리는 구체적인 `hrecord` 술어를 `hheader` 하나와 `hfield` 술어들의 논리곱으로 변환하는 데 쓸 수 있습니다. 아래 진술의 `kvs.length`는 Lean의 `List.length`로, 구체적인 리스트에서는 `simp`나 `rfl`로 계산됩니다. (Coq 판은 계산되는 변형인 `LibListExec.length`를 따로 씁니다.)
],
  "hrecord_elim": ```lean
theorem hrecord_elim (p : Loc) (kvs : HrecordFields) :
    hrecord kvs p ==> hheader kvs.length p \* hfields kvs p := by
  unfold hrecord; xpull; intro z Hz; xsimpl
  apply himpl_of_eq; congr 1; revert Hz
  unfold MapsAllFields; generalize 0 = o; revert z o
  induction kvs with
  | nil => intro z o Hz; cases z <;> simp_all [List.range'_succ]
  | cons kv kvs IH =>
    intro z o Hz; cases z with
    | zero => simp at Hz
    | succ z' =>
      simp only [List.map_cons, List.range'_succ, List.cons.injEq] at Hz
      have := IH z' (o + 1) Hz.2; simp only [List.length_cons]; math
```,
  "head": [
```lean
def head : Field := 0
def tail : Field := 1
```

#code-role("error")[```lean
theorem demo_hrecord_intro_elim (p : Loc) (x q : Val) :
      p ~~~> `{ head := x ; tail := q } ==> \[] := by
  xchange hrecord_elim; simp only [hfields, List.length_cons, List.length_nil, Nat.reduceAdd]
```]

#output(severity: "error", ```
unsolved goals
p : Loc
x q : Val
⊢ hheader (↑2) p \* p `.head ~~> x \* p `.tail ~~> q \* \[] ==> \[]
```)
],
  // 레코드 필드 읽기에 대한 추론
  "레코드 필드 읽기에 대한 추론 1": none,
  "val_get_field": ```lean
axiom valGetField : Field → Val
```,
  "레코드 필드 읽기에 대한 추론 2": ```lean
-- `t₁ `.k`의 구문은 `SLF.LibSepReference`에 있습니다. 이 네임스페이스 안에서는
-- 이 장의 `valGetField`를 가리키게 합니다.
scoped macro_rules
  | `(<{ $t₁ `. $k }>) => `(Trm.app (Trm.val (valGetField $k)) <{ $t₁ }>)
```,
  "triple_get_field": ```lean
axiom triple_get_field (p : Loc) (k : Field) (v : Val) :
  Triple (valGetField k p)
    (p `.k ~~> v)
    (fun r => \[r = v] \* (p `.k ~~> v))
```,
  "hfields_lookup": ```lean
def hfieldsLookup (k : Field) (kvs : HrecordFields) : Option Val :=
  match kvs with
  | [] => none
  | (kᵢ, vᵢ) :: kvs' => if k = kᵢ
                         then some vᵢ
                         else hfieldsLookup k kvs'
```,
  "triple_get_field_hfields": ```lean
axiom triple_get_field_hfields (kvs : HrecordFields) (p : Loc) (k : Field) (v : Val) :
  hfieldsLookup k kvs = some v →
  Triple (valGetField k p)
    (hfields kvs p)
    (fun r => \[r = v] \* hfields kvs p)
```,
  "triple_get_field_hrecord": ```lean
axiom triple_get_field_hrecord (kvs : HrecordFields) (p : Loc) (k : Field) (v : Val) :
  hfieldsLookup k kvs = some v →
  Triple (valGetField k p)
    (hrecord kvs p)
    (fun r => \[r = v] \* hrecord kvs p)
```,
  // 레코드 필드 쓰기에 대한 추론
  "val_set_field": ```lean
axiom valSetField : Field → Val
```,
  "레코드 필드 쓰기에 대한 추론 1": [
연산 `valSetField` `k` `p` `v`는 프로그램 항 안에서 #raw("p `.k := v")로 줄여 적습니다.
],
  "레코드 필드 쓰기에 대한 추론 2": ```lean
scoped macro_rules
  | `(<{ $t₁ `. $k := $t₂ }>) =>
    `(Trm.app (Trm.app (Trm.val (valSetField $k)) <{ $t₁ }>) <{ $t₂ }>)
```,
  "triple_set_field": ```lean
axiom triple_set_field (v : Val) (p : Loc) (k : Field) (v' : Val) :
  Triple (valSetField k p v)
    (p `.k ~~> v')
    (fun _ => p `.k ~~> v)
```,
  "hfields_update": ```lean
def hfieldsUpdate (k : Field) (v : Val) (kvs : HrecordFields) :
    Option HrecordFields :=
  match kvs with
  | [] => none
  | (kᵢ, vᵢ) :: kvs' => if k = kᵢ
                       then some ((k, v) :: kvs')
                       else match hfieldsUpdate k v kvs' with
                            | none => none
                            | some LR => some ((kᵢ, vᵢ) :: LR)
```,
  "triple_set_field_hfields": ```lean
axiom triple_set_field_hfields (kvs kvs' : HrecordFields) (k : Field) (p : Loc) (v : Val) :
  hfieldsUpdate k v kvs = some kvs' →
  Triple (valSetField k p v)
    (hfields kvs p)
    (fun _ => hfields kvs' p)
```,
  "triple_set_field_hrecord": ```lean
axiom triple_set_field_hrecord (kvs kvs' : HrecordFields) (k : Field) (p : Loc) (v : Val) :
  hfieldsUpdate k v kvs = some kvs' →
  Triple (valSetField k p v)
    (hrecord kvs p)
    (fun _ => hrecord kvs' p)
```,
  // 초기값을 주는 레코드 할당에 대한 추론
  "초기값을 주는 레코드 할당에 대한 추론 1": [
ML에서는 모든 필드를 초기화할 값을 제공해야만 레코드를 할당할 수 있습니다. 이 할당 연산은 인자 개수(arity)에 대해 일반적인 방식으로 정의할 수 있습니다. 하지만 기술적인 세부 사항을 피하기 위해, 여기서는 인자 개수가 2인 경우로 특수화한 것만 제시합니다. 예를 들어 표기법 #raw("`{ head := x; tail := q }")는 항 `(valNewHrecord2 head tail) x q`를 나타냅니다.
],
  "초기값을 주는 레코드 할당에 대한 추론 2": [
여기서 `valNewHrecord2`는 이름 두 개를 인자로 받아 값을 만들어 내는 Lean 함수입니다. 예를 들어 식 `valNewHrecord2 head tail`은 프로그램 구문 안에서 인자 두 개에 적용할 수 있는 값입니다.
],
  "val_new_hrecord_2": ```lean
axiom valNewHrecord2 : Field → Field → Val

scoped macro_rules
  | `(<{ `{ $k₁ := $v₁; $k₂ := $v₂ } }>) =>
    `(Trm.app (Trm.app (Trm.val (valNewHrecord2 $k₁ $k₂)) <{ $v₁ }>) <{ $v₂ }>)
```,
  "triple_new_hrecord_2": ```lean
axiom triple_new_hrecord_2 (k₁ k₂ : Field) (v₁ v₂ : Val) :
  k₁ = 0 →
  k₂ = 1 →
  Triple <{ `{ k₁ := v₁; k₂ := v₂ } }>
    \[]
    (funloc p => p ~~~> `{ k₁ := v₁ ; k₂ := v₂ })
```,
  "mcons": ```lean
noncomputable def mcons : Val :=
  valNewHrecord2 head tail

theorem triple_mcons (x q : Val) :
    Triple (mcons x q)
      \[]
      (funloc p => p ~~~> `{ head := x ; tail := q }) := by
  apply triple_new_hrecord_2 <;> rfl
```,
  // 선택 학습 자료
  "선택 학습 자료 1": ```lean
namespace Realization
```,
  "is_additional_arith_type": ```lean
attribute [local semireducible] hfield

-- Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Coq의 `Hint Extern`은
-- 그대로 옮기지 않습니다. 다만 이 장에서는 `macro_rules`를 이용해 어느 정도
-- 대체합니다.
-- `xapp`이 `valPtrAdd`와 `valAlloc` 호출의 산술 전제 조건을 `math`로
-- 처리하도록, 이 네임스페이스 안에서 `xapp_side`에 규칙을 덧붙입니다.
local macro_rules
  | `(tactic| xapp_side) => `(tactic| math)
```,
  // 포인터 산술을 이용한 레코드 접근 구현
  "포인터 산술을 이용한 레코드 접근 구현 1": [
#raw("p `.k")로 적는 필드 읽기 연산은 `Prim.get (p+1+k)`로 인코딩됩니다. 아래 정의에서 중괄호는 Lean 항을 프로그램 항의 문법 안에 끼워 넣는 데 쓰입니다. `{Val.int k}`는 자연수 `k`를 정수 값으로 바꾸어 코드 안에 끼워 넣습니다.
],
  "포인터 산술을 이용한 레코드 접근 구현 2": ```lean
noncomputable def valGetField (k : Field) : Val :=
  <{ fun `p =>
       let `p1 = valPtrAdd `p 1 in
       let `q = valPtrAdd `p1 {Val.int k} in
       Prim.get `q }>

scoped macro_rules
  | `(<{ $t₁ `. $f }>) => `(Trm.app (Trm.val (valGetField $f)) <{ $t₁ }>)

theorem triple_get_field (p : Loc) (k : Field) (v : Val) :
    Triple ((valGetField k) p)
      (p `.k ~~> v)
      (fun r => \[r = v] \* (p `.k ~~> v)) := by
  unfold hfield; xwp; xapp; xapp
  rw [show p + (1 : Int).natAbs + (k : Int).natAbs = p + 1 + k by math]; xapp; rfl
```,
  "포인터 산술을 이용한 레코드 접근 구현 3": [
#raw("p `.k := v")로 적는 필드 쓰기 연산은 `Prim.set (p+1+k) v`로 인코딩됩니다.
],
  "포인터 산술을 이용한 레코드 접근 구현 4": ```lean
noncomputable def valSetField (k : Field) : Val :=
  <{ fun `p `v =>
       let `p1 = valPtrAdd `p 1 in
       let `q = valPtrAdd `p1 {Val.int k} in
       Prim.set `q `v }>

theorem triple_set_field (v₁ : Val) (p : Loc) (k : Field) (v₂ : Val) :
    Triple ((valSetField k) p v₂)
      (p `.k ~~> v₁)
      (fun _ => p `.k ~~> v₂) := by
  unfold hfield; xwp; xapp; xapp
  rw [show p + (1 : Int).natAbs + (k : Int).natAbs = p + 1 + k by math]; xapp; xsimpl

scoped macro_rules
  | `(<{ $t₁ `. $f := $t₂ }>) =>
    `(Trm.app (Trm.app (Trm.val (valSetField $f)) <{ $t₁ }>) <{ $t₂ }>)
```,
  // hfields를 이용한 레코드 접근 명세
  "hfields를 이용한 레코드 접근 명세 1": ```lean
theorem triple_get_field_hfields (kvs : HrecordFields) (p : Loc) (k : Field) (v : Val) :
    hfieldsLookup k kvs = some v →
    Triple (valGetField k p)
      (hfields kvs p)
      (fun r => \[r = v] \* hfields kvs p) := by
  induction kvs with
  | nil => simp only [hfieldsLookup]; intro E; cases E
  | cons kv L' IHL' =>
    obtain ⟨kᵢ, vᵢ⟩ := kv; simp only [hfieldsLookup, hfields]; intro E
    split at E
    · cases E; subst kᵢ; apply triple_conseq_frame
      · exact triple_get_field p k v
      · xsimpl
      · xsimpl; intro r Er; subst Er; rfl
    · apply triple_conseq_frame
      · exact IHL' E
      · xsimpl
      · xsimpl; intro r Er; subst Er; rfl

theorem triple_set_field_hfields (kvs kvs' : HrecordFields) (k : Field) (p : Loc) (v : Val) :
    hfieldsUpdate k v kvs = some kvs' →
    Triple (valSetField k p v)
      (hfields kvs p)
      (fun _ => hfields kvs' p) := by
  revert kvs'; induction kvs with
  | nil => simp only [hfieldsUpdate]; intro kvs' E; cases E
  | cons kv kvs' IHkvs' =>
    obtain ⟨kᵢ, vᵢ⟩ := kv; simp only [hfieldsUpdate, hfields]; intro kvs'' E
    split at E
    · cases E; subst kᵢ; apply triple_conseq_frame
      · exact triple_set_field vᵢ p k v
      · xsimpl
      · xsimpl
    · rcases C₂ : hfieldsUpdate k v kvs' with _ | LR <;> rw [C₂] at E <;> cases E
      apply triple_conseq_frame
      · exact IHkvs' _ C₂
      · xsimpl
      · simp only [hfields]; xsimpl
```,
  // hrecord를 이용한 레코드 접근 명세
  "hrecord를 이용한 레코드 접근 명세 1": ```lean
theorem triple_get_field_hrecord (kvs : HrecordFields) (p : Loc) (k : Field) (v : Val) :
    hfieldsLookup k kvs = some v →
    Triple (valGetField k p)
      (hrecord kvs p)
      (fun r => \[r = v] \* hrecord kvs p) := by
  intro M; unfold hrecord; xtriple; xpull; intro z Hz
  xapp (triple_get_field_hfields _ _ _ _ M); xsimpl
  · rfl
  · exact Hz
```,
  "hfields_update_preserves_fields": ```lean
theorem hfields_update_preserves_fields (kvs kvs' : HrecordFields) (k : Field) (v : Val) :
    hfieldsUpdate k v kvs = some kvs' →
    kvs'.map Prod.fst = kvs.map Prod.fst := by
  revert kvs'; induction kvs with
  | nil => simp only [hfieldsUpdate]; intro kvs' E; cases E
  | cons kv kvs₁ IH =>
    obtain ⟨kᵢ, vᵢ⟩ := kv; simp only [hfieldsUpdate]; intro kvs' E
    split at E
    · cases E; simp only [List.map_cons]; subst kᵢ; rfl
    · rcases C : hfieldsUpdate k v kvs₁ with _ | LR <;> rw [C] at E
      · cases E
      · cases E; simp only [List.map_cons]; congr 1; exact IH _ C

theorem hfields_update_preserves_maps_all_fields (kvs kvs' : HrecordFields) (z : Nat) (k : Field)
    (v : Val) :
    hfieldsUpdate k v kvs = some kvs' →
    MapsAllFields z kvs = MapsAllFields z kvs' := by
  intro M; unfold MapsAllFields
  rw [hfields_update_preserves_fields _ _ _ _ M]
```,
  "hrecord를 이용한 레코드 접근 명세 2": ```lean
theorem triple_set_field_hrecord (kvs kvs' : HrecordFields) (k : Field) (p : Loc) (v : Val) :
    hfieldsUpdate k v kvs = some kvs' →
    Triple (valSetField k p v)
      (hrecord kvs p)
      (fun _ => hrecord kvs' p) := by
  intro M; unfold hrecord; xtriple; xpull; intro z Hz
  xapp (triple_set_field_hfields _ _ _ _ _ M); xsimpl
  rw [← hfields_update_preserves_maps_all_fields _ _ z _ _ M]; exact Hz
```,
  // 초기화 없는 레코드 할당의 구현
  "초기화 없는 레코드 할당의 구현 1": [
이 절에서는 첫 번째 부분, 즉 초기화 없는 할당에 집중합니다. Lean 값 `valAllocHrecord ks`는 필드 이름의 리스트에 의존합니다. 이 값은 유닛 인자에 적용하면 필드가 `ks.length`개인 레코드를 할당하는 함수에 해당합니다. 연산 `{valAllocHrecord ks} ()`는 `ks`가 펼쳤을 때 `[0, 1, 2, …, n-1]` 꼴이 되는 이름 리스트일 때에만 명세됩니다.
],
  "초기화 없는 레코드 할당의 구현 2": [
이 연산의 구현은 새 위치 `p`에 크기가 `n+1`인 블록을 할당하고, 헤더 셀을 값 `n`으로 설정한 다음, 주소 `p`를 반환합니다. 아래 정의에서 중괄호로 감싼 식 `{Val.int ks.length}`는 Lean 안에서 `ks.length`를 계산하고, 그 결과를 상수 정수 값으로서 코드에 삽입합니다.
],
  "val_alloc_hrecord": ```lean
noncomputable def valAllocHrecord (ks : List Field) : Val :=
  <{ fun `v =>
       let `m = {Val.int ks.length} + 1 in
       let `p = valAlloc `m in
       Prim.set `p {Val.int ks.length};
       `p }>
```,
  "hfields_eq_hrange": ```lean
theorem hfields_eq_hrange (z : Nat) (L : List Val) (p : Loc) (kvs : HrecordFields) :
    MapsAllFields z kvs →
    z = L.length →
    L = kvs.map Prod.snd →
    hfields kvs p = hrange L (p + 1) := by
  have Ind : ∀ (L : List Val) (p : Loc) (kvs : HrecordFields) (o : Nat),
      kvs.map Prod.fst = List.range' o L.length →
      L = kvs.map Prod.snd →
      hfields kvs p = hrange L (p + 1 + o) := by
    intro L; induction L with
    | nil =>
      intro p kvs o M E; rcases kvs with _ | ⟨⟨k, v'⟩, kvs'⟩
      · rfl
      · simp at E
    | cons v L' IHL' =>
      intro p kvs o M E; rcases kvs with _ | ⟨⟨k, v'⟩, kvs'⟩
      · simp at E
      · simp only [List.map_cons, List.length_cons, List.range'_succ, List.cons.injEq] at M E
        obtain ⟨rfl, M'⟩ := M; obtain ⟨rfl, E'⟩ := E
        simp only [hfields, hrange]; unfold hfield; congr 1
        rw [show p + 1 + k + 1 = p + 1 + (k + 1) by math]
        exact IHL' _ _ _ M' E'
  intro M HL E; subst z; rw [Ind _ _ _ _ M E]
```,
  "초기화 없는 레코드 할당의 구현 3": [
Lean의 `List.length`와 `List.map`은 그 자체로 계산되므로, Coq 판이 쓰는 계산용 변형(`LibListExec.length`, `LibListExec.map`)이 따로 필요하지 않습니다.
],
  "triple_alloc_hrecord": ```lean
theorem triple_alloc_hrecord (ks : List Field) :
    ks = List.range' 0 ks.length →
    Triple <{ {valAllocHrecord ks} () }>
      \[]
      (funloc p => hrecord (ks.map (fun k => (k, Val.uninit))) p) := by
  intro Hks; xwp; xapp; xapp; intro p Hp
  rw [show ((ks.length : Int) + 1).natAbs = ks.length + 1 by math]
  simp only [List.replicate_succ, hrange]
  xapp; xval; xsimpl p
  · rfl
  unfold hrecord
  obtain R : MapsAllFields ks.length (ks.map (fun k => (k, Val.uninit))) := by
    unfold MapsAllFields; simpa [Function.comp_def] using Hks
  xchange <- (hheader_eq p); xsimpl ks.length
  · exact R
  xchange <- (hfields_eq_hrange ks.length (List.replicate ks.length Val.uninit) p _ R)
  · simp only [List.length_replicate]
  · clear Hks R; induction ks with
    | nil => rfl
    | cons k ks IH => simp only [List.length_cons, List.replicate_succ, List.map_cons]; rw [IH]

attribute [triple] triple_alloc_hrecord
```,
  "초기화 없는 레코드 할당의 구현 4": [
명세의 리스트를 `List.map`으로 적어 두면, `simp`나 `rfl`로 계산했을 때 필드 이름으로 인덱싱된 리스트라는, 정확히 기대한 결과가 나옵니다. 예를 들어 리스트 셀의 할당은 다음과 같이 명세됩니다.
],
  "triple_alloc_mcons": ```lean
-- Coq의 `dup`이 보여 주는 두 증명을 따로 적습니다. 자세한 증명:
theorem triple_alloc_mcons :
    Triple <{ {valAllocHrecord [head, tail]} () }>
      \[]
      (funloc p => p ~~~> `{ head := Val.uninit ; tail := Val.uninit }) := by
  apply triple_alloc_hrecord; simp only [List.length_cons, List.length_nil, Nat.reduceAdd]; rfl

-- 짧은 증명:
example :
    Triple <{ {valAllocHrecord [head, tail]} () }>
      \[]
      (funloc p => p ~~~> `{ head := Val.uninit ; tail := Val.uninit }) := by
  exact triple_alloc_hrecord _ rfl
```,
  // 초기화를 포함한 레코드 할당의 구현
  "초기화를 포함한 레코드 할당의 구현 1": [
이제 필드가 정확히 2개인 레코드라는 특수한 경우에 대해 레코드 초기화의 구현을 보여 줍니다. `valNewHrecord2 k₁ k₂`는 `Val` 타입의 Lean 값을 나타내며, 항의 문법 안에서 두 인자 `x₁`과 `x₂`에 적용할 수 있다는 것을 떠올려 봅시다. 아래 정의는 `valNewHrecord2`의 구현을 보여 줍니다. 이 정의에서 중괄호로 감싼 식 `valAllocHrecord [k₁, k₂]`는 프로그램 항의 구문 안에 끼워 넣은 Lean 항을 가리킵니다. 이 네임스페이스 안에서는 필드 쓰기 구문 #raw("p `.k := v")가 이 절의 `valSetField`를 가리킵니다.
],
  "초기화를 포함한 레코드 할당의 구현 2": ```lean
noncomputable def valNewHrecord2 (k₁ : Field) (k₂ : Field) : Val :=
  <{ fun `x1 `x2 =>
       let `p = {valAllocHrecord [k₁, k₂]} () in
       `p `.k₁ := `x1;
       `p `.k₂ := `x2;
       `p }>
```,
  "초기화를 포함한 레코드 할당의 구현 3": ```lean
scoped macro_rules
  | `(<{ `{ $k₁ := $v₁; $k₂ := $v₂ } }>) =>
    `(Trm.app (Trm.app (Trm.val (valNewHrecord2 $k₁ $k₂)) <{ $v₁ }>) <{ $v₂ }>)
```,
  "초기화를 포함한 레코드 할당의 구현 4": ```lean
theorem triple_new_hrecord_2 (k₁ k₂ : Field) (v₁ v₂ : Val) :
    k₁ = 0 →
    k₂ = 1 →
    Triple <{ `{ k₁ := v₁; k₂ := v₂ } }>
      \[]
      (funloc p => p ~~~> `{ k₁ := v₁ ; k₂ := v₂ }) := by
  intro E₁ E₂; subst E₁ E₂; xwp; xapp triple_alloc_hrecord
  · rfl
  intro p; simp only [List.map_cons, List.map_nil]
  xapp triple_set_field_hrecord
  · rfl
  xapp triple_set_field_hrecord
  · rfl
  xval; xsimpl; rfl

end Realization
```,
  // 레코드 접근 연산을 지원하도록 xapp 확장하기
  "레코드 접근 연산을 지원하도록 xapp 확장하기 1": [
이 절에서는 택틱 `xapp`을 일반화하여, `hrecord`로 명세된 레코드의 읽기와 쓰기에 대해 자동으로 추론할 수 있게 합니다. 보조정리 `xapp_get_field_lemma`는 명세 `triple_get_field_hrecord`를 최약 사전 조건 형태로 다시 표현합니다. 이 보조정리의 진술은 #raw("H ==> \exists kvs, (hrecord kvs p) \* (match … with | some v => …)") 꼴이며, 여기서 `match` 구문은 사전 조건 `hfieldsLookup k kvs = some v`를 반영합니다.
],
  "xapp_get_field_lemma": ```lean
theorem xapp_get_field_lemma (H : HProp) (k : Field) (p : Loc) (Q : Val → HProp) :
    H ==> \exists kvs, (hrecord kvs p) \*
       (match hfieldsLookup k kvs with
        | none => \[False]
        | some v => ((fun r => \[r = v] \* hrecord kvs p) \--* SLF.LibSepSimpl.protect Q)) →
    H ==> wpgenApp (valGetField k p) Q := by
  intro N; xchange N; intro kvs; rcases C : hfieldsLookup k kvs with _ | v
  · dsimp only; xpull
  · unfold wpgenApp; xsimpl; dsimp only
    apply triple_conseq_frame _ _ _ _ _ _ (triple_get_field_hrecord _ _ _ _ C)
    · xsimpl
    · xpull; intro r Er; subst Er; xchange (qwand_specialize r)
      rw [hwand_hpure_l _ _ rfl]; exact himpl_refl _
```,
  "xapp_set_field_lemma": ```lean
theorem xapp_set_field_lemma (H : HProp) (k : Field) (p : Loc) (v : Val) (Q : Val → HProp) :
    H ==> \exists kvs, (hrecord kvs p) \*
       (match hfieldsUpdate k v kvs with
        | none => \[False]
        | some kvs' => ((fun _ => hrecord kvs' p) \--* SLF.LibSepSimpl.protect Q)) →
    H ==> wpgenApp (valSetField k p v) Q := by
  intro N; xchange N; intro kvs; rcases C : hfieldsUpdate k v kvs with _ | kvs'
  · dsimp only; xpull
  · unfold wpgenApp; xsimpl; dsimp only
    apply triple_conseq_frame _ _ _ _ _ _ (triple_set_field_hrecord _ _ _ _ _ C)
    · xsimpl
    · xpull; intro r; xchange (qwand_specialize r)
```,
  "xapp_nosubst_for_records": ```lean
scoped macro_rules
  | `(tactic| xapp_nosubst_for_records) =>
    `(tactic| first
      | (refine xapp_set_field_lemma _ _ _ _ _ ?_; xsimpl;
         simp -failIfUnchanged +decide only [hfieldsLookup, hfieldsUpdate, ↓reduceIte]; xapp_simpl)
      | (refine xapp_get_field_lemma _ _ _ _ ?_; xsimpl;
         simp -failIfUnchanged +decide only [hfieldsLookup, hfieldsUpdate, ↓reduceIte]; xapp_simpl))
```,
  "레코드 접근 연산을 지원하도록 xapp 확장하기 2": ```lean
end SLF.Records
```,
  // 이 장보다 나중에 이 판에 들어온 장으로 가는 링크
  "링크 slf-Repr": body => link(<slf-Repr>, body),
)

#records(..side(ids, parts, tokens: tokens))
