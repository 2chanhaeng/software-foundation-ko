// ADT: 추상 데이터 타입: 이 판의 몫. 본문은 /common/vfa/adt.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/vfa/adt.typ": adt
#show: chapter
#let linked = link-table(read("adt.links.tsv"))

#let ids = (
  "ADT": <vfa-ADT>,
  "테이블 ADT": <vfa-ADT-lab163>,
  "함수로 Table 구현하기": <vfa-ADT-lab164>,
  "리스트로 Table 구현하기": <vfa-ADT-lab166>,
  "BST로 Table 구현하기": <vfa-ADT-lab168>,
  "elements 연산을 갖춘 테이블": <vfa-ADT-lab169>,
  "ETable의 첫 번째 시도": <vfa-ADT-lab170>,
  "개정한 ETable": <vfa-ADT-lab171>,
  "Coq 모듈 시스템을 이용한 캡슐화 (고급)": <vfa-ADT-lab172>,
  "모델 기반 명세": <vfa-ADT-lab174>,
  "ADT 검증 요약": <vfa-ADT-lab178>,
  "또 다른 ADT: 큐": <vfa-ADT-lab179>,
  "표현 불변식과 부분집합 타입": <vfa-ADT-lab182>,
  "예제: 짝수 자연수": <vfa-ADT-lab183>,
  "부분집합 타입 정의하기": <vfa-ADT-lab184>,
  "예제: 벡터": <vfa-ADT-lab185>,
  "부분집합 타입으로 BST 불변식 강제하기": <vfa-ADT-lab189>,
  "SearchTree": <vfa-SearchTree>,
)

#let parts = (
  // ADT
  "ADT 1": [
이 장에서는 Coq의 _모듈 시스템_을 조금 공부합니다. 모듈 시스템을 쓰면 ADT 구현의 세부 사항 일부를 감추면서도 ADT의 형식적 명세는 드러낼 수 있습니다.
],
  "ADT 2": [
ML 계열의 모듈 시스템, 특히 OCaml의 모듈 시스템을 미리 알고 있으면 도움이 됩니다. 이를 다루는 자료로는 다음과 같은 것이 있습니다.
],
  // 테이블 ADT
  "테이블 ADT 1": [
아래는 테이블 ADT의 _인터페이스_를 선언하는 Coq `Module` `Type`입니다. _매개변수_(parameter)는 정의와 비슷하지만, 식별자가 묶이는 값은 빼고 그 타입만 선언합니다. _공리_도 마찬가지로 정리와 비슷하지만 증명이 주어지지 않습니다.
],
  "테이블 ADT 2": linked(1)[```coq
Module Type Table.
```],
  "table": linked(2)[```coq
  Parameter table : Type.
```],
  "테이블 ADT 3": [
키는 자연수입니다.
],
  "key": linked(3)[```coq
  Definition key := nat.
```],
  "V": linked(4)[```coq
  Parameter V : Type.
```],
  "default": linked(5)[```coq
  Parameter default : V.
```],
  "empty": linked(6)[```coq
  Parameter empty : table.
```],
  "get": linked(7)[```coq
  Parameter get : key → table → V.
```],
  "set": linked(8)[```coq
  Parameter set : key → V → table → table.
```],
  "테이블 ADT 4": [
다음 세 공리는 테이블 ADT의 등식 명세입니다.
],
  "get_empty_default": linked(9)[```coq
  Axiom get_empty_default : ∀ (k : key),
      get k empty = default.

  Axiom get_set_same : ∀ (k : key) (v : V) (t : table),
      get k (set k v t) = v.

  Axiom get_set_other : ∀ (k k' : key) (v : V) (t : table),
      k ≠ k' → get k' (set k v t) = get k' t.

End Table.
```],
  // 함수로 Table 구현하기
  "함수로 Table 구현하기 1": [
`Table`은 값의 타입을 매개변수로 받는 `Module`로 _구현_할 수 있습니다. 더 정확히 말하면, 그런 타입을 담고 있는 모듈을 매개변수로 받는 모듈입니다. 매개변수를 받는 모듈을 _펑터_(functor)라고도 부릅니다.
],
  "함수로 Table 구현하기 2": [
모듈 타입 `ValType`은 `V`라는 이름의 타입이 기본값과 함께 있어야 한다고 말합니다.
],
  "함수로 Table 구현하기 3": linked(10)[```coq
Module Type ValType.
  Parameter V : Type.
  Parameter default : V.
End ValType.
```],
  "함수로 Table 구현하기 4": [
펑터 `FunTable`은 `ValType` 타입의 모듈을 입력으로 받으므로, 그 모듈에는 반드시 타입 `V`가 들어 있습니다. `FunTable`은 출력으로 `Table` 타입의 모듈을 만들어 냅니다. 아래에서 `<:` `Table`이라고 쓰면, 출력 모듈이 `Table`이 요구하는 구성 요소를 모두 담고 있는지 검사해 달라고 Coq에 요청하는 것입니다.
],
  "함수로 Table 구현하기 5": linked(11)[```coq
Module FunTable (VT : ValType) <: Table.

  Definition V := VT.V.
  Definition default := VT.default.
  Definition key := nat.
```],
  "함수로 Table 구현하기 6": linked(12)[```coq
  Definition table := key → V.

  Definition empty : table :=
    fun _ ⇒ default.

  Definition get (k : key) (t : table) : V :=
    t k.

  Definition set (k : key) (v : V) (t : table) : table :=
    fun k' ⇒ if k =? k' then v else t k'.
```],
  "함수로 Table 구현하기 7": [
구현은 인터페이스가 공리로 명시한 것들을 정리로 증명해야 합니다.
],
  "get_set_same": linked(13)[```coq
  Theorem get_empty_default: ∀ (k : key),
      get k empty = default.
  Proof. intros. unfold get, empty. reflexivity. Qed.

  Theorem get_set_same: ∀ (k : key) (v : V) (t : table),
      get k (set k v t) = v.
  Proof. intros. unfold get, set. bdall. Qed.

  Theorem get_set_other: ∀ (k k' : key) (v : V) (t : table),
      k ≠ k' → get k' (set k v t) = get k' t.
  Proof. intros. unfold get, set. bdall. Qed.
End FunTable.
```],
  "함수로 Table 구현하기 8": [
예로, 값이 문자열인 `FunTable`을 인스턴스화해 봅시다.
],
  "ex₁": linked(14)[```coq
Module StringVal.
  Definition V := string.
  Definition default := ""%string.
End StringVal.

Module FunTableExamples.

  Module StringFunTable := FunTable StringVal.
  Import StringFunTable.
  Open Scope string_scope.

  Example ex₁ : get 0 empty = "".
  Proof. reflexivity. Qed.

  Example ex₂ : get 0 (set 0 "A" empty) = "A".
  Proof. reflexivity. Qed.

  Example ex₃ : get 1 (set 0 "A" empty) = "".
  Proof. reflexivity. Qed.

End FunTableExamples.
```],
  "연습문제 NatFunTableExamples": body => [
=== 연습문제: 별 2개, 표준, 선택 (NatFunTableExamples) <vfa-ADT-lab165>

#body
],
  "함수로 Table 구현하기 9": [
`FunTable`을 사용해 키를 값에 대응시키는 테이블을 구현하는 모듈을 정의하세요. 이때 값의 타입은 `nat`이고 기본값은 `0`입니다. `get`과 `set`의 동작을 검사하는 단위 테스트도 작성하세요.
],
  "함수로 Table 구현하기 10": linked(15)[```coq
Module NatFunTableExamples.
  (* 여기를 채우세요 *)
End NatFunTableExamples.
☐
```],
  // 리스트로 Table 구현하기
  "연습문제 lists_table": body => [
=== 연습문제: 별 3개, 표준 (lists\_table) <vfa-ADT-lab167>

#body
],
  "get_set_other": linked(16)[```coq
Module ListsTable (VT : ValType) <: Table.

  Definition V := VT.V.
  Definition default := VT.default.
  Definition key := nat.
  Definition table := list (key × V).

  Definition empty : table := [].

  Fixpoint get (k : key) (t : table) : V
    (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

  Definition set (k : key) (v : V) (t : table) : table
    (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

  Theorem get_empty_default: ∀ (k : key),
      get k empty = default.
  Proof.
    (* 여기를 채우세요 *) Admitted.

  Theorem get_set_same: ∀ (k : key) (v : V) (t : table),
      get k (set k v t) = v.
  Proof.
    (* 여기를 채우세요 *) Admitted.

  Theorem get_set_other: ∀ (k k' : key) (v : V) (t : table),
      k ≠ k' → get k' (set k v t) = get k' t.
  Proof.
    (* 여기를 채우세요 *) Admitted.

End ListsTable.
```],
  "ex₂": linked(17)[```coq
Module StringListsTableExamples.

  Module StringListsTable := ListsTable StringVal.
  Import StringListsTable.
  Open Scope string_scope.

  Example ex₁ : get 0 empty = "".
  Proof.
    (* 여기를 채우세요 *) Admitted.

  Example ex₂ : get 0 (set 0 "A" empty) = "A".
  Proof.
    (* 여기를 채우세요 *) Admitted.

  Example ex₃ : get 1 (set 0 "A" empty) = "".
  Proof.
    (* 여기를 채우세요 *) Admitted.

End StringListsTableExamples.
☐
```],
  // BST로 Table 구현하기
  "BST로 Table 구현하기 1": linked(18)[```coq
Module TreeTable (VT : ValType) <: Table.

  Definition V := VT.V.
  Definition default := VT.default.
  Definition key := nat.
  Definition table := tree V.

  Definition empty : table :=
    @empty_tree V.

  Definition get (k : key) (t: table) : V :=
    lookup default k t.

  Definition set (k : key) (v : V) (t : table) : table :=
    insert k v t.
```],
  "BST로 Table 구현하기 2": linked(19)[```coq
  Theorem get_empty_default: ∀ (k : key),
      get k empty = default.
  Proof.
    apply lookup_empty.
  Qed.

  Theorem get_set_same: ∀ (k : key) (v : V) (t : table),
      get k (set k v t) = v.
  Proof.
    intros. unfold get, set. apply lookup_insert_eq.
  Qed.

  Theorem get_set_other: ∀ (k k' : key) (v : V) (t : table),
      k ≠ k' → get k' (set k v t) = get k' t.
  Proof.
    intros. unfold get, set. apply lookup_insert_neq. assumption.
  Qed.

End TreeTable.
```],
  // elements 연산을 갖춘 테이블
  // ETable의 첫 번째 시도
  "ETable의 첫 번째 시도 1": linked(20)[```coq
Module Type ETable_first_attempt.
```],
  "ETable의 첫 번째 시도 2": [
`Include`는 이름 그대로 `Table`의 모든 선언을 포함시킵니다. 이렇게 하면 타이핑을 줄일 수 있을 뿐 아니라, 나중에 `Table`에 새로운 연산이나 타입을 추가하더라도 그것들이 여기에도 자동으로 포함됩니다.
],
  "bound": linked(21)[```coq
  Include Table.

  Parameter bound : key → table → bool.
  Parameter elements : table → list (key × V).

  Axiom elements_complete : ∀ (k : key) (v : V) (t : table),
      bound k t = true →
      get k t = v →
      In (k, v) (elements t).

  Axiom elements_correct : ∀ (k : key) (v : V) (t : table),
      In (k, v) (elements t) →
      bound k t = true ∧ get k t = v.

End ETable_first_attempt.
```],
  "ETable의 첫 번째 시도 3": linked(22)[```coq
Module TreeETable_first_attempt (VT : ValType) <: ETable_first_attempt.
```],
  "ETable의 첫 번째 시도 4": [
`VT`로 인스턴스화한 `TreeTable`의 모든 정의를 포함시킵니다.
],
  "ETable의 첫 번째 시도 5": linked(23)[```coq
  Include TreeTable VT.
```],
  "ETable의 첫 번째 시도 6": [
`Include` 덕분에 이제 이 모듈에서는 트리 연산이 모두 "공짜로" 정의되어 있습니다. 예를 들면 다음과 같습니다.
],
  "elements": linked(24)[```coq
  Check get : key → table → V.

  Definition bound (k : key) (t : table) : bool :=
    SearchTree.bound k t.

  Definition elements (t : table) : list (key × V) :=
    SearchTree.elements t.

  Theorem elements_complete : ∀ (k : key) (v : V) (t : table),
      bound k t = true →
      get k t = v →
      In (k, v) (elements t).
  Proof.
    intros k v t Hbound Hlookup.
    eapply SearchTree.elements_complete; eauto.
  Qed.

  Theorem elements_correct : ∀ (k : key) (v : V) (t : table),
      In (k, v) (elements t) →
      bound k t = true ∧ get k t = v.
  Proof.
    intros k v t Hin.
    pose proof (SearchTree.elements_correct) as Hcorrect.
    unfold elements_correct_spec in Hcorrect.
    apply Hcorrect.
    - 
```],
  "ETable의 첫 번째 시도 7": linked(25)[```coq
  Admitted.

End TreeETable_first_attempt.
```],
  // 개정한 ETable
  "개정한 ETable 1": [
`elements`가 정확하다는 것을 증명하려면 트리가 BST 불변식을 만족한다는 사실을 알아야 합니다. 그래서 인터페이스에 함수 `rep_ok`를 선언하고, 이를 `table` 타입 값에 대한 사전 조건으로 사용합니다. 또한 ADT 연산이 만들어 내는 값이 표현 불변식을 만족한다는 것, 즉 표현 불변식이 사후 조건이라는 것을 진술하는 공리도 추가합니다. 그리고 `bound`의 명세도 추가합니다.
],
  "rep_ok": linked(26)[```coq
Module Type ETable.

  Include Table.

  Parameter rep_ok : table → Prop.
  Parameter bound : key → table → bool.
  Parameter elements : table → list (key × V).
```],
  "empty_ok": linked(27)[```coq
  Axiom empty_ok : rep_ok empty.

  Axiom set_ok : ∀ (k : key) (v : V) (t : table),
      rep_ok t → rep_ok (set k v t).
```],
  "bound_empty": linked(28)[```coq
  Axiom bound_empty : ∀ (k : key),
      bound k empty = false.

  Axiom bound_set_same : ∀ (k : key) (v : V) (t : table),
      bound k (set k v t) = true.

  Axiom bound_set_other : ∀ (k k' : key) (v : V) (t : table),
      k ≠ k' → bound k' (set k v t) = bound k' t.
```],
  "elements_complete": linked(29)[```coq
  Axiom elements_complete : ∀ (k : key) (v : V) (t : table),
      rep_ok t →
      bound k t = true →
      get k t = v →
      In (k, v) (elements t).

  Axiom elements_correct : ∀ (k : key) (v : V) (t : table),
      rep_ok t →
      In (k, v) (elements t) →
      bound k t = true ∧ get k t = v.

End ETable.

Module TreeETable (VT : ValType) <: ETable.

  Include TreeTable VT.

  Definition rep_ok (t : table) : Prop :=
    BST t.

  Definition bound (k : key) (t : table) : bool :=
    SearchTree.bound k t.

  Definition elements (t : table) : list (key × V) :=
    SearchTree.elements t.

  Theorem empty_ok : rep_ok empty.
  Proof.
    apply empty_tree_BST.
  Qed.

  Theorem set_ok : ∀ (k : key) (v : V) (t : table),
      rep_ok t → rep_ok (set k v t).
  Proof.
    apply insert_BST.
  Qed.

  Theorem bound_empty : ∀ (k : key),
      bound k empty = false.
  Proof.
    reflexivity.
  Qed.

  Theorem bound_set_same : ∀ (k : key) (v : V) (t : table),
      bound k (set k v t) = true.
  Proof.
    intros k v t. unfold bound, set. induction t; bdall.
  Qed.

  Theorem bound_set_other : ∀ (k k' : key) (v : V) (t : table),
      k ≠ k' → bound k' (set k v t) = bound k' t.
  Proof.
    intros k k' v t Hneq. unfold bound, set. induction t; bdall.
  Qed.

  Theorem elements_complete : ∀ (k : key) (v : V) (t : table),
      rep_ok t →
      bound k t = true →
      get k t = v →
      In (k, v) (elements t).
  Proof.
    intros k v t Hbound Hlookup.
    pose proof SearchTree.elements_complete as Hcomplete.
    unfold elements_complete_spec in Hcomplete.
    apply Hcomplete; assumption.
  Qed.

  Theorem elements_correct : ∀ (k : key) (v : V) (t : table),
      rep_ok t →
      In (k, v) (elements t) →
      bound k t = true ∧ get k t = v.
  Proof.
    intros k v t. simpl. intros Hin.
    pose proof SearchTree.elements_correct as Hcorrect.
    unfold elements_correct_spec in Hcorrect.
    apply Hcorrect; assumption.
  Qed.

End TreeETable.
```],
  "개정한 ETable 2": linked(30)[```coq
Module StringTreeETableExample.

  Module StringTreeETable := TreeETable StringVal.
  Import StringTreeETable.
  Open Scope string_scope.

  Example ex₁ :
    In (0, "A") (elements (set 0 "A" (set 1 "B" empty))).
  Proof.
    apply elements_complete;
      auto using empty_ok, set_ok, bound_set_same, get_set_same.
  Qed.

End StringTreeETableExample.
```],
  "개정한 ETable 3": [
== Coq 모듈 시스템을 이용한 캡슐화 (고급) <vfa-ADT-lab172>
],
  "개정한 ETable 4": [
위의 펑터 `TreeETable`은 내부 구현의 세부 사항을 드러내는데, 아마 자료 구조 수업에서는 이런 것을 비공개로 두는 편이 낫다고 배웠을 것입니다. 예를 들어 트리의 생성자 `E`와 `T`, 그리고 `get`의 구현이 바깥에 그대로 노출되어 있습니다.
],
  "exposed_trees_ex": linked(31)[```coq
Example exposed_trees_ex :
  (StringTreeETableExample.StringTreeETable.get 0 (T E 0 "A" E) = "A")%string.
Proof.
  unfold StringTreeETableExample.StringTreeETable.get. (* lookup이 보입니다 *)
  reflexivity.
Qed.
```],
  "개정한 ETable 5": [
여러 언어와 마찬가지로 Coq에서도 이런 세부 사항을 _캡슐화_할 수 있습니다. 즉, 모듈 바깥에서는 보이지 않게 만들 수 있습니다. 방법은 간단해서, 펑터의 타입에 쓴 `<:` 구문을 `:`로 바꾸기만 하면 됩니다. 아래 구현에서 바뀐 것은 그 한 글자뿐입니다.
],
  "개정한 ETable 6": [
`:` 구문은 모듈 타입을 _불투명하게_ 만듭니다. 즉, 모듈 바깥의 코드는 타입에 드러난 것만 사용할 수 있습니다. 반면 `<:` 구문은 모듈 타입을 _투명하게_ 만듭니다. 즉, 모듈은 타입을 따라야 하지만 모듈의 모든 것이 여전히 드러납니다.
],
  "set_ok": linked(32)[```coq
Module TreeETableFullyEncapsulated (VT : ValType) : ETable.
  Include TreeTable VT.

  Definition rep_ok (t : table) : Prop :=
    BST t.

  Definition bound (k : key) (t : table) : bool :=
    SearchTree.bound k t.

  Definition elements (t : table) : list (key × V) :=
    SearchTree.elements t.

  Theorem empty_ok : rep_ok empty.
  Proof.
    apply empty_tree_BST.
  Qed.

  Theorem set_ok : ∀ (k : key) (v : V) (t : table),
      rep_ok t → rep_ok (set k v t).
  Proof.
    apply insert_BST.
  Qed.

  Theorem bound_empty : ∀ (k : key),
      bound k empty = false.
  Proof.
    reflexivity.
  Qed.

  Theorem bound_set_same : ∀ (k : key) (v : V) (t : table),
      bound k (set k v t) = true.
  Proof.
    intros k v t. unfold bound, set. induction t; bdall.
  Qed.

  Theorem bound_set_other : ∀ (k k' : key) (v : V) (t : table),
      k ≠ k' → bound k' (set k v t) = bound k' t.
  Proof.
    intros k k' v t Hneq. unfold bound, set. induction t; bdall.
  Qed.

  Theorem elements_complete : ∀ (k : key) (v : V) (t : table),
      rep_ok t →
      bound k t = true →
      get k t = v →
      In (k, v) (elements t).
  Proof.
    intros k v t Hbound Hlookup.
    pose proof SearchTree.elements_complete as Hcomplete.
    unfold elements_complete_spec in Hcomplete.
    apply Hcomplete; assumption.
  Qed.

  Theorem elements_correct : ∀ (k : key) (v : V) (t : table),
      rep_ok t →
      In (k, v) (elements t) →
      bound k t = true ∧ get k t = v.
  Proof.
    intros k v t. simpl. intros Hin.
    pose proof SearchTree.elements_correct as Hcorrect.
    unfold elements_correct_spec in Hcorrect.
    apply Hcorrect; assumption.
  Qed.

End TreeETableFullyEncapsulated.
```],
  "개정한 ETable 7": [
안타깝게도 이제는 모듈이 지나치게 캡슐화되어 쓸모가 없어졌습니다.
],
  "개정한 ETable 8": linked(33)[```coq
Module OverlyEncapsulatedExample.

  Module StringTreeETableFullyEncapsulated := TreeETableFullyEncapsulated StringVal.
  Import StringTreeETableFullyEncapsulated.
  Open Scope string_scope.

  Fail Example ex₁ : get 0 empty = "".
  (* ""가 V 타입을 가지지 않는다는 오류와 함께 실패합니다 *)

End OverlyEncapsulatedExample.
```],
  "개정한 ETable 9": [
문제는 이제 모듈이 내부 구현뿐 아니라 값의 타입 `V`까지 감춘다는 것입니다. 이 펑터는 `StringVal`로 인스턴스화되었고, `StringVal`은 그 타입을 `string`으로 정의합니다. 그런데 펑터의 출력은 `ETable` 타입을 가지며, `ETable`은 `V`가 `Type`이라는 것 외에는 아무것도 드러내지 않습니다. 다음 명령의 출력에서 `V`가 마치 공리처럼 출력된다는 점에 유의하세요. 이는 (바깥에서는) `V`의 구현에 대해 아무것도 알 수 없다는 뜻입니다.
],
  "개정한 ETable 10": ```coq
Print OverlyEncapsulatedExample.StringTreeETableFullyEncapsulated.V.
```,
  "개정한 ETable 11": [
구현의 세부 사항 가운데 일부만 골라서 노출해야 합니다. 방금 `V`는 노출되어야 한다는 것을 보았습니다. 그와 함께 `default`도 노출하고 싶을 것입니다. 이는 Coq 모듈 시스템의 고급 기능으로 해낼 수 있습니다. Coq 매뉴얼은 이 기능에 이름을 붙이지 않지만, (Coq가 구현된 언어인) OCaml에서는 이를 _공유 제약_(sharing constraint)이라고 부르므로 여기서도 그 용어를 쓰겠습니다. 공유 제약을 쓰면 여러 모듈이 공유하는 정의가 서로 같도록 제약할 수 있습니다.
],
  "개정한 ETable 12": linked(34)[```coq
Module Type SimpleTable.
  Parameter key : Type.
  Parameter V : Type.
  Parameter default : V.
  Parameter table : Type.
  (* 간단한 예를 위해 나머지는 모두 생략합니다. *)
End SimpleTable.

Module SimpleStringTable1 : SimpleTable.
  Definition key := nat.
  Definition V := string.
  Definition default : string := "".
  Definition table := tree V.
End SimpleStringTable1.

(* V는 추상적입니다. *)
Print SimpleStringTable1.V.

Module Type SimpleTable2 := SimpleTable with Definition V := string.

Module SimpleStringTable2 : SimpleTable2.
  Definition key := nat.
  Definition V := string.
  Definition default : string := "".
  Definition table := tree V.
End SimpleStringTable2.

(* V는 노출되지만 default는 추상적입니다. *)
Print SimpleStringTable2.V.
Print SimpleStringTable2.default.

Module Type SimpleTable3 := SimpleTable
  with Definition V := string
  with Definition default := ""%string.

Module SimpleStringTable3 : SimpleTable3.
  Definition key := nat.
  Definition V := string.
  Definition default : string := "".
  Definition table := tree V.
End SimpleStringTable3.

(* V와 default가 모두 노출됩니다. *)
Print SimpleStringTable3.V.
Print SimpleStringTable3.default.
```],
  "개정한 ETable 13": [
공유 제약을 활용해서, 트리 기반 테이블 구현에서 `V`와 `default`를 노출해 봅시다.
],
  "bound_set_same": linked(35)[```coq
Module TreeETableEncapsulated (VT : ValType) : (ETable with Definition V := VT.V with Definition default := VT.default).

  Include TreeTable VT.

  Definition rep_ok (t : table) : Prop :=
    BST t.

  Definition bound (k : key) (t : table) : bool :=
    SearchTree.bound k t.

  Definition elements (t : table) : list (key × V) :=
    SearchTree.elements t.

  Theorem empty_ok : rep_ok empty.
  Proof.
    apply empty_tree_BST.
  Qed.

  Theorem set_ok : ∀ (k : key) (v : V) (t : table),
      rep_ok t → rep_ok (set k v t).
  Proof.
    apply insert_BST.
  Qed.

  Theorem bound_empty : ∀ (k : key),
      bound k empty = false.
  Proof.
    reflexivity.
  Qed.

  Theorem bound_set_same : ∀ (k : key) (v : V) (t : table),
      bound k (set k v t) = true.
  Proof.
    intros k v t. unfold bound, set. induction t; bdall.
  Qed.

  Theorem bound_set_other : ∀ (k k' : key) (v : V) (t : table),
      k ≠ k' → bound k' (set k v t) = bound k' t.
  Proof.
    intros k k' v t Hneq. unfold bound, set. induction t; bdall.
  Qed.

  Theorem elements_complete : ∀ (k : key) (v : V) (t : table),
      rep_ok t →
      bound k t = true →
      get k t = v →
      In (k, v) (elements t).
  Proof.
    intros k v t Hbound Hlookup.
    pose proof SearchTree.elements_complete as Hcomplete.
    unfold elements_complete_spec in Hcomplete.
    apply Hcomplete; assumption.
  Qed.

  Theorem elements_correct : ∀ (k : key) (v : V) (t : table),
      rep_ok t →
      In (k, v) (elements t) →
      bound k t = true ∧ get k t = v.
  Proof.
    intros k v t. simpl. intros Hin.
    pose proof SearchTree.elements_correct as Hcorrect.
    unfold elements_correct_spec in Hcorrect.
    apply Hcorrect; assumption.
  Qed.

End TreeETableEncapsulated.

Module NicelyEncapsulatedExample.

  Module StringTreeETableEncapsulated := TreeETableEncapsulated StringVal.
  Import StringTreeETableEncapsulated.
  Open Scope string_scope.

  Example ex₁ : get 0 empty = "".
  Proof.
    (* get이 캡슐화되어 있으므로 바로 단순화할 수는 없습니다. *)
    Fail reflexivity.
    (* 하지만 인터페이스에 노출된 명세는 사용할 수 있습니다. *)
    apply get_empty_default.
  Qed.

  (* tree가 캡슐화되어 있으므로 이제 T와 E로 트리를
     지어낼 수 없습니다. *)
  Fail Example ex₂ : get 0 (T E 0 "A" E) = "A".
End NicelyEncapsulatedExample.
```],
  "연습문제 elements_spec": body => [
=== 연습문제: 별 4개, 고급, 선택 (elements\_spec) <vfa-ADT-lab173>

#body

☐
],
  // 모델 기반 명세
  "모델 기반 명세 1": [
먼저 새로운 맵 연산 `bound`를 정의하고, 곧 작성할 테이블 명세에서 더 명확하게 보이도록 기존 연산들을 다시 정의합니다.
],
  "map_update": linked(36)[```coq
Definition map_update {V : Type}
           (k : key) (v : V) (m : partial_map V) : partial_map V :=
  update m k v.

Definition map_find {V : Type} := @find V.

Definition empty_map {V : Type} := @Maps.empty V.
```],
  "Abs": linked(37)[```coq
Module Type ETableAbs.

  Parameter table : Type.
  Definition key := nat.
  Parameter V : Type.
  Parameter default : V.

  Parameter empty : table.
  Parameter get : key → table → V.
  Parameter set : key → V → table → table.
  Parameter bound : key → table → bool.
  Parameter elements : table → list (key × V).

  Parameter Abs : table → partial_map V.
  Parameter rep_ok : table → Prop.

  Axiom empty_ok :
      rep_ok empty.

  Axiom set_ok : ∀ (k : key) (v : V) (t : table),
      rep_ok t → rep_ok (set k v t).

  Axiom empty_relate :
      Abs empty = empty_map.

  Axiom bound_relate : ∀ (t : table) (k : key),
      rep_ok t →
      map_bound k (Abs t) = bound k t.

  Axiom lookup_relate : ∀ (t : table) (k : key),
      rep_ok t →
      map_find default k (Abs t) = get k t.

  Axiom insert_relate : ∀ (t : table) (k : key) (v : V),
      rep_ok t →
      map_update k v (Abs t) = Abs (set k v t).

  Axiom elements_relate : ∀ (t : table),
      rep_ok t →
      Abs t = map_of_list (elements t).

End ETableAbs.
```],
  "연습문제 list_etable_abs": body => [
=== 연습문제: 별 4개, 표준 (list\_etable\_abs) <vfa-ADT-lab175>

#body
],
  "empty_relate": linked(38)[```coq
Module ListETableAbs (VT : ValType) <: ETableAbs.

  Definition V := VT.V.
  Definition default := VT.default.
  Definition key := nat.
  Definition table := list (key × V).

  Definition empty : table
    (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

  Fixpoint get (k : key) (t : table) : V
    (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

  Definition set (k : key) (v : V) (t : table) : table
    (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

  Fixpoint bound (k : key) (t : table) : bool
    (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

  Definition elements (t : table) : list (key × V)
    (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

  Definition Abs (t : table) : partial_map V
    (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

  Definition rep_ok (t : table) : Prop
    (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

  Theorem empty_ok : rep_ok empty.
  Proof.
    (* 여기를 채우세요 *) Admitted.

  Theorem set_ok : ∀ (k : key) (v : V) (t : table),
      rep_ok t → rep_ok (set k v t).
  Proof.
    (* 여기를 채우세요 *) Admitted.

  Theorem empty_relate :
    Abs empty = empty_map.
  Proof.
    (* 여기를 채우세요 *) Admitted.

  Theorem bound_relate : ∀ (t : table) (k : key),
      rep_ok t →
      map_bound k (Abs t) = bound k t.
  Proof.
    (* 여기를 채우세요 *) Admitted.

  Theorem lookup_relate : ∀ (t : table) (k : key),
      rep_ok t →
      map_find default k (Abs t) = get k t.
  Proof.
    (* 여기를 채우세요 *) Admitted.

  Theorem insert_relate : ∀ (t : table) (k : key) (v : V),
      rep_ok t →
      map_update k v (Abs t) = Abs (set k v t).
  Proof.
    (* 여기를 채우세요 *) Admitted.

  Theorem elements_relate : ∀ (t : table),
      rep_ok t →
      Abs t = map_of_list (elements t).
  Proof.
    (* 여기를 채우세요 *) Admitted.

End ListETableAbs.

(* 자동 채점을 위해 펑터를 인스턴스화합니다. *)
Module StringListETableAbs := ListETableAbs StringVal.
☐
```],
  "연습문제 TreeTableModel": body => [
=== 연습문제: 별 3개, 표준, 선택 (TreeTableModel) <vfa-ADT-lab176>

#body
],
  "모델 기반 명세 2": [
#link(<vfa-SearchTree>)[SearchTree]의 추상화 함수 `Abs`를 사용해 `ETableAbs`의 구현을 작성하세요. `relate` 공리들의 증명은 모두 그 장에서 연습문제로 이미 증명한 보조정리를 간단히 적용하는 것으로 끝나야 합니다.
],
  "manual_grade_for_TreeTableModel": linked(39)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_TreeTableModel : option (nat×string) := None.
☐
```],
  "연습문제 TreeTableModel'": body => [
=== 연습문제: 별 2개, 고급, 선택 (TreeTableModel') <vfa-ADT-lab177>

#body

☐
],
  // ADT 검증 요약
  // 또 다른 ADT: 큐
  "queue": linked(40)[```coq
Module Type Queue.
  Parameter V : Type.
  Parameter queue : Type.
  Parameter empty: queue.
  Parameter is_empty : queue → bool.
  Parameter enq : queue → V → queue.
  Parameter deq : queue → queue.
  Parameter peek : V → queue → V.
  Axiom is_empty_empty : is_empty empty = true.
  Axiom is_empty_nonempty : ∀ q v, is_empty (enq q v) = false.
  Axiom peek_empty : ∀ d, peek d empty = d.
  Axiom peek_nonempty : ∀ d q v, peek d (enq q v) = peek v q.
  Axiom deq_empty : deq empty = empty.
  Axiom deq_nonempty : ∀ q v, deq (enq q v) = if is_empty q then q else enq (deq q) v.
End Queue.
```],
  "연습문제 list_queue": body => [
=== 연습문제: 별 3개, 표준 (list\_queue) <vfa-ADT-lab180>

#body
],
  "is_empty": linked(41)[```coq
Module ListQueue <: Queue.
  Definition V := nat. (* 간단하게 하기 위해 *)
  Definition queue := list V.

  Definition empty : queue
    (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

  Definition is_empty (q : queue) : bool
    (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

  Definition enq (q : queue) (v : V) : queue
    (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

  Definition deq (q : queue) : queue
    (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

  Definition peek (default : V) (q : queue) : V
    (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

  Theorem is_empty_empty : is_empty empty = true.
  Proof.
    (* 여기를 채우세요 *) Admitted.

  Theorem is_empty_nonempty : ∀ q v,
      is_empty (enq q v) = false.
  Proof.
    (* 여기를 채우세요 *) Admitted.

  Theorem peek_empty : ∀ d,
      peek d empty = d.
  Proof.
    (* 여기를 채우세요 *) Admitted.

  Theorem peek_nonempty : ∀ d q v,
      peek d (enq q v) = peek v q.
  Proof.
    (* 여기를 채우세요 *) Admitted.

  Theorem deq_empty :
    deq empty = empty.
  Proof.
    (* 여기를 채우세요 *) Admitted.

  Theorem deq_nonempty : ∀ q v,
      deq (enq q v) = if is_empty q then q else enq (deq q) v.
  Proof.
    (* 여기를 채우세요 *) Admitted.

End ListQueue.
☐
```],
  "enq": linked(42)[```coq
Module Type QueueAbs.
  Parameter V : Type.
  Parameter queue : Type.
  Parameter empty : queue.
  Parameter is_empty : queue → bool.
  Parameter enq : queue → V → queue.
  Parameter deq : queue → queue.
  Parameter peek : V → queue → V.
  Parameter Abs : queue → list V.
  Axiom empty_relate : Abs empty = [].
  Axiom enq_relate : ∀ q v,  Abs (enq q v) = (Abs q) ++ [v].
  Axiom peek_relate : ∀ d q, peek d q = hd d (Abs q).
  Axiom deq_relate : ∀ q, Abs (deq q) = tl (Abs q).
End QueueAbs.
```],
  "연습문제 two_list_queue": body => [
=== 연습문제: 별 3개, 표준 (two\_list\_queue) <vfa-ADT-lab181>

#body
],
  "deq": linked(43)[```coq
Module TwoListQueueAbs <: QueueAbs.
  Definition V := nat. (* 간단하게 하기 위해 *)

  Definition queue : Type := list V × list V.

  (* (f, b)는 앞쪽 리스트가 f이고 뒤쪽 리스트가
     b인 큐를 나타냅니다. 뒤쪽 리스트는 역순으로 저장됩니다. *)
  Definition Abs '((f, b) : queue) : list V :=
    f ++ (rev b).

  Definition empty : queue :=
    ([], []).

  Definition is_empty (q: queue) :=
    match q with
    | ([], []) ⇒ true
    | _ ⇒ false
    end.

  Definition enq '((f, b) : queue) (v : V) :=
    (f, v :: b).

  Definition deq (q : queue) :=
    match q with
    | ([], []) ⇒ ([], [])
    | ([], b) ⇒
      match rev b with
      | [] ⇒ ([], [])
      | _ :: f ⇒ (f, [])
      end
    | (_ :: f, b) ⇒ (f, b)
    end.

  Definition peek (d : V) (q : queue) :=
    match q with
    | ([], []) ⇒ d
    | ([], b) ⇒
      match rev b with
      | [] ⇒ d
      | v :: _ ⇒ v
      end
    | (v :: _, _) ⇒ v
    end.

  Theorem empty_relate : Abs empty = [].
  Proof.
    (* 여기를 채우세요 *) Admitted.

  Theorem enq_relate : ∀ q v,
      Abs (enq q v) = (Abs q) ++ [v].
  Proof.
    (* 여기를 채우세요 *) Admitted.

  Theorem peek_relate : ∀ d q,
      peek d q = hd d (Abs q).
  Proof.
    (* 여기를 채우세요 *) Admitted.

  Theorem deq_relate : ∀ q,
      Abs (deq q) = tl (Abs q).
  Proof.
    (* 여기를 채우세요 *) Admitted.

End TwoListQueueAbs.
☐
```],
  // 표현 불변식과 부분집합 타입
  "표현 불변식과 부분집합 타입 1": [
Coq에서는 어떤 타입의 값이 명제를 만족해야 한다는 요구 사항을 직접 표현할 수 있습니다. 타입
],
  "표현 불변식과 부분집합 타입 2": ```coq
{x : A | P}
```,
  "표현 불변식과 부분집합 타입 3": [
는 성질 `P`를 만족하는, 타입 `A`의 모든 값 `x`의 타입이며, `P` 자체는 `A` `→` `Prop` 타입을 가집니다. 이 표기법은 일부러 수학에서 쓰는 조건 제시법(set-builder notation)을 떠올리게 만든 것입니다. 이런 타입을 _부분집합 타입_이라고 합니다.
],
  // 예제: 짝수 자연수
  "예제: 짝수 자연수 1": [
표준 라이브러리의 성질 `Nat.Even`을 사용해 짝수 자연수의 부분집합 타입을 정의할 수 있습니다.
],
  "even_nat": linked(44)[```coq
Definition even_nat := {x : nat | Nat.Even x}.
```],
  "예제: 짝수 자연수 2": [
하지만 `2`가 `even_nat`이라고 말하려고 하면 Coq는 그 정의를 거부합니다.
],
  "예제: 짝수 자연수 3": linked(45)[```coq
Fail Definition two : even_nat := 2.
```],
  "예제: 짝수 자연수 4": [
문제는 `2`가 `nat`이기는 하지만 아직 `Nat.Even` `2`를 증명하지 않았다는 점입니다. 증명은 쉽습니다.
],
  "Even2": linked(46)[```coq
Lemma Even2 : Nat.Even 2.
Proof. ∃ 1. reflexivity. Qed.
```],
  "예제: 짝수 자연수 5": [
이제 그 증명을 제공해서 `two`가 `even_nat`이라는 것을 Coq에게 납득시킬 수 있습니다. 그러려면 함수 `exist`를 사용하면 되는데, 이 이름은 "`P` `x`를 만족하는 `x` `:` `A`가 존재한다(there exists)"를 떠올리게 합니다.
],
  "two": linked(47)[```coq
Check exist : ∀ {A : Type} (P : A → Prop) (x : A), P x → {x : A | P x}.

Definition two : even_nat := exist Nat.Even 2 Even2.
```],
  "예제: 짝수 자연수 6": [
`two`를 만드는 또 다른 방법은 Coq의 증명 스크립트 모드에 들어가서 택틱을 사용하는 것입니다. 이 방법은 #xlink(<lf-ProofObjects>)[ProofObjects]에서 잠깐 보았습니다.
],
  "two'": linked(48)[```coq
Definition two' : even_nat.
Proof.
  apply exist with (x := 2).
  ∃ 1. reflexivity.
Defined.
```],
  "예제: 짝수 자연수 7": [
`even_nat` 타입의 값은 `nat`와, 그 `nat`이 짝수라는 증명을 함께 담은 "꾸러미"와 같습니다. 꾸러미에서 이 구성 요소들을 꺼내려면 함수를 사용해야 합니다.
],
  "plus_two": linked(49)[```coq
Fail Example plus_two : 1 + two = 3.

Check proj1_sig : ∀ {A : Type} {P : A → Prop} (e : {x : A | P x}), A.

Example plus_two : 1 + proj1_sig two = 3.
Proof. reflexivity. Qed.

Check proj2_sig : ∀ {A : Type} {P : A → Prop} (e : {x : A | P x}), P (proj1_sig e).

Example Even2' : Nat.Even 2 := proj2_sig two.
```],
  // 부분집합 타입 정의하기
  "부분집합 타입 정의하기 1": [
Coq 논리에서 지금까지 본 거의 모든 것과 마찬가지로, 부분집합 타입도 언어에 내장된 것이 아니라 실제로는 표준 라이브러리에서 정의됩니다.
],
  "부분집합 타입 정의하기 2": linked(50)[```coq
Module SigSandbox.
```],
  "sig": linked(51)[```coq
  Inductive sig {A : Type} (P : A → Prop) : Type :=
  | exist (x : A) : P x → sig P.

  Notation "{ x : A | P }" := (sig A (fun x ⇒ P)).
```],
  "부분집합 타입 정의하기 3": [
`sig`라는 이름은 그리스 대문자 시그마를 줄인 것입니다. 부분집합 타입이 타입 이론에서 _시그마 타입_, 다른 이름으로 _의존 합_(dependent sum)이라고 알려진 것과 비슷하기 때문입니다.
],
  "ex": linked(52)[```coq
  Inductive ex {A : Type} (P : A → Prop) : Prop :=
  | ex_intro (x : A) : P x → ex P.
```],
  "proj1_sig": linked(53)[```coq
  Definition proj1_sig {A : Type} {P : A → Prop} (e : sig P) : A :=
    match e with
    | exist _ x _ ⇒ x
    end.

  Definition proj2_sig {A : Type} {P : A → Prop} (e : sig P) : P (proj1_sig e) :=
    match e with
    | exist _ _ p ⇒ p
    end.

  Fail Definition proj1_ex {A : Type} {P : A → Prop} (e : ex P) : A :=
    match e with
    | ex_intro _ x _ ⇒ x
    end.

End SigSandbox.
```],
  // 예제: 벡터
  "vector": linked(54)[```coq
Definition vector (X : Type) :=
  { '(xs, n) : list X × nat | length xs = n }.
```],
  "연습문제 a_vector": body => [
==== 연습문제: 별 1개, 표준 (a\_vector) <vfa-ADT-lab186>

#body
],
  "a_vector": linked(55)[```coq
Example a_vector : vector nat.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 vector_cons_correct": body => [
==== 연습문제: 별 2개, 표준 (vector\_cons\_correct) <vfa-ADT-lab187>

#body
],
  "예제: 벡터 1": [
벡터에 대한 cons 연산을 정의하세요. `Qed`가 아니라 `Defined`로 끝내야 한다는 점을 잊지 마세요.
],
  "vector_cons": linked(56)[```coq
Definition vector_cons {X : Type} (x : X) (v : vector X) : vector X.
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  "list_of_vector": linked(57)[```coq
Definition list_of_vector {X : Type} (v : vector X) : list X :=
  fst (proj1_sig v).

Theorem vector_cons_correct : ∀ (X : Type) (x : X) (v : vector X),
    list_of_vector (vector_cons x v) = x :: (list_of_vector v).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 vector_app_correct": body => [
==== 연습문제: 별 2개, 표준 (vector\_app\_correct) <vfa-ADT-lab188>

#body
],
  "vector_app": linked(58)[```coq
Definition vector_app {X : Type} (v₁ v₂ : vector X) : vector X.
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  "vector_app_correct": linked(59)[```coq
Theorem vector_app_correct : ∀ (X : Type) (v₁ v₂ : vector X),
    list_of_vector (vector_app v₁ v₂) =
    list_of_vector v₁ ++ list_of_vector v₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 부분집합 타입으로 BST 불변식 강제하기
  "부분집합 타입으로 BST 불변식 강제하기 1": linked(60)[```coq
Module Type ETableSubset.

  Include Table.
```],
  "bound_set_other": linked(61)[```coq
  Parameter bound : key → table → bool.
  Parameter elements : table → list (key × V).

  Axiom bound_empty : ∀ (k : key),
      bound k empty = false.

  Axiom bound_set_same : ∀ (k : key) (v : V) (t : table),
      bound k (set k v t) = true.

  Axiom bound_set_other : ∀ (k k' : key) (v : V) (t : table),
      k ≠ k' → bound k' (set k v t) = bound k' t.

  Axiom elements_complete : ∀ (k : key) (v : V) (t : table),
      bound k t = true →
      get k t = v →
      In (k, v) (elements t).

  Axiom elements_correct : ∀ (k : key) (v : V) (t : table),
      In (k, v) (elements t) →
      bound k t = true ∧ get k t = v.

End ETableSubset.

Module TreeETableSubset (VT : ValType) <: ETableSubset.

  Definition V := VT.V.
  Definition default := VT.default.
  Definition key := nat.
```],
  "부분집합 타입으로 BST 불변식 강제하기 2": linked(62)[```coq
  Definition table := { t : tree V | BST t }.
```],
  "부분집합 타입으로 BST 불변식 강제하기 3": linked(63)[```coq
  Definition empty : table.
  Proof.
    apply (exist _ empty_tree).
    apply empty_tree_BST.
  Defined.
```],
  "부분집합 타입으로 BST 불변식 강제하기 4": linked(64)[```coq
  Definition get (k : key) (t : table) : V :=
    lookup default k (proj1_sig t).

  Definition set (k : key) (v : V) (t : table) : table.
  Proof.
    destruct t as [t Ht].
    apply (exist _ (insert k v t)).
    apply insert_BST. assumption.
  Defined.

  Definition bound (k : key) (t : table) : bool :=
    SearchTree.bound k (proj1_sig t).

  Definition elements (t : table) : list (key × V) :=
    elements (proj1_sig t).

  Theorem get_empty_default: ∀ (k : key),
      get k empty = default.
  Proof.
    apply lookup_empty.
  Qed.
```],
  "elements_correct": linked(65)[```coq
  Theorem get_set_same: ∀ (k : key) (v : V) (t : table),
      get k (set k v t) = v.
  Proof.
    intros. unfold get, set.
    destruct t as [t Hbst]. simpl.
    apply lookup_insert_eq.
  Qed.

  Theorem get_set_other: ∀ (k k' : key) (v : V) (t : table),
      k ≠ k' → get k' (set k v t) = get k' t.
  Proof.
    intros. unfold get, set.
    destruct t as [t Hbst]. simpl.
    apply lookup_insert_neq. assumption.
  Qed.

  Theorem bound_empty : ∀ (k : key),
      bound k empty = false.
  Proof.
    reflexivity.
  Qed.

  Theorem bound_set_same : ∀ (k : key) (v : V) (t : table),
      bound k (set k v t) = true.
  Proof.
    intros k v t. unfold bound, set.
    destruct t as [t Hbst]. simpl in ×.
    induction t; inv Hbst; bdall.
  Qed.

  Theorem bound_set_other : ∀ (k k' : key) (v : V) (t : table),
      k ≠ k' → bound k' (set k v t) = bound k' t.
  Proof.
    intros k k' v t Hneq. unfold bound, set.
    destruct t as [t Hbst]. simpl in ×.
    induction t; inv Hbst; bdall.
  Qed.

  Theorem elements_complete : ∀ (k : key) (v : V) (t : table),
      bound k t = true →
      get k t = v →
      In (k, v) (elements t).
  Proof.
    intros k v t Hbound Hlookup.
    pose proof SearchTree.elements_complete as Hcomplete.
    unfold elements_complete_spec in Hcomplete.
    apply Hcomplete with default; try assumption.
  Qed.

  Theorem elements_correct : ∀ (k : key) (v : V) (t : table),
      In (k, v) (elements t) →
      bound k t = true ∧ get k t = v.
  Proof.
    intros k v t. simpl. intros Hin.
    pose proof SearchTree.elements_correct as Hcorrect.
    unfold elements_correct_spec in Hcorrect.
    apply Hcorrect; try assumption.
    destruct t as [t Hbst]. assumption.
  Qed.

End TreeETableSubset.
```],
  "연습문제 ListsETable": body => [
==== 연습문제: 별 4개, 고급 (ListsETable) <vfa-ADT-lab190>

#body
],
  "manual_grade_for_ListsETable": linked(66)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_ListsETable : option (nat×string) := None.
☐
```],
  "부분집합 타입으로 BST 불변식 강제하기 5": ```coq
(* 2026-08-24 09:43 *)
```,
)

#adt(..side(ids, parts))
