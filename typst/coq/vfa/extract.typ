// Extract: Coq 프로그램을 OCaml에서 실행하기: 이 판의 몫. 본문은 /common/vfa/extract.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/vfa/extract.typ": extract
#show: chapter
#let linked = link-table(read("extract.links.tsv"))

#let ids = (
  "Extract": <vfa-Extract>,
  "추출": <vfa-Extract-lab191>,
  "int로의 가벼운 추출": <vfa-Extract-lab192>,
  "추출된 삽입 정렬": <vfa-Extract-lab193>,
  "추출된 이진 탐색 트리": <vfa-Extract-lab195>,
  "성능 테스트": <vfa-Extract-lab199>,
  "Perm": <vfa-Perm>,
)

#let parts = (
  // Extract
  "Extract 1": [
Coq의 `Extraction` 기능을 쓰면 Coq 안에서 함수형 프로그램을 작성하고, Coq의 논리를 이용해 그 프로그램의 정확성에 관한 성질을 몇 가지 증명한 다음, 최적화 OCaml 컴파일러로 컴파일할 수 있는 OCaml 프로그램으로 번역할 수 있습니다. Haskell도 지원합니다.
],
  "Extract 2": [
_Logical Foundations_의 #xlink(<lf-Extraction>)[Extraction] 장에 Coq의 프로그램 추출 기능을 보여 주는 간단한 예제가 있지만, 꼭 읽어야 하는 것은 아닙니다. 이 장은 처음부터 시작해 더 깊이 들어갑니다.
],
  "Extract 3": [
== 추출 <vfa-Extract-lab191>
],
  "Extract 4": [
예로서 #link(<vfa-Sort>)[Sort]에서 구현했던 삽입 정렬을 추출해 봅시다.
],
  "ins": linked(1)[```coq
Fixpoint ins (i : nat) (l : list nat) :=
  match l with
  | [] ⇒ [i]
  | h :: t ⇒ if i <=? h then i :: h :: t else h :: ins i t
  end.

Fixpoint sort (l : list nat) : list nat :=
  match l with
  | [] ⇒ []
  | h :: t ⇒ ins h (sort t)
  end.
```],
  "Extract 5": [
`Extraction` 명령은 함수를 OCaml 코드로 출력합니다.
],
  "Extract 6": ```coq
Extraction sort.
```,
  "Extract 7": [
IDE에서 `sort`를 Rocq에서 OCaml로 번역한 결과를 볼 수 있습니다. 그곳에서 살펴보며 비슷한 점과 다른 점을 눈여겨보세요. 프로그램 전체를 얻으려면 `Recursive` `Extraction`이 필요합니다.
],
  "Extract 8": ```coq
Recursive Extraction sort.
```,
  "Extract 9": [
거기서 가장 먼저 보이는 것은 `bool` 타입을 다시 정의하는 부분입니다. 하지만 OCaml에는 귀납적 구조가 동형인 `bool` 타입이 이미 있습니다. 우리는 추출한 함수가 일반 OCaml 코드와 호환되기를, 즉 일반 OCaml 코드에서 호출할 수 있기를 원합니다. 그러니 Coq의 귀납적 정의인 `bool` 대신 OCaml의 표준 정의인 `bool`을 쓰고 싶습니다. 리스트에서도 같은 문제를 보게 될 것입니다. 다음 지시문은 추출된 코드에서 `bool`과 `list`에 대해 OCaml의 정의를 쓰도록 Coq에게 지시합니다.
],
  "Extract 10": linked(2)[```coq
Extract Inductive bool ⇒ "bool" [ "true" "false" ].
Extract Inductive list ⇒ "list" [ "[]" "(::)" ].
Recursive Extraction sort.
```],
  "Extract 11": [
하지만 이 프로그램은 여전히 자연수를 단항(unary) 표현으로 나타냅니다. 숫자 7은 실제로는 `(S` `(S` `(S` `(S` `(S` `(S` `(S` `O)))))))`이고, OCaml에서는 포인터 일곱 개 깊이의 자료 구조가 됩니다. `leb` 함수는 `n`과 `m`의 값 차이에 비례하는 선형 시간이 걸립니다.
],
  "Extract 12": [
대신 정수를 이진 표현으로 나타내는 Coq의 `Z`를 쓸 수도 있습니다. 하지만 그것은 상수 시간이 아니라 로그 시간입니다.
],
  "insZ": linked(3)[```coq
From Stdlib Require Import ZArith.
Open Scope Z_scope.

Fixpoint insZ (i : Z) (l : list Z) :=
  match l with
  | [] ⇒ [i]
  | h :: t ⇒ if i <=? h then i :: h :: t else h :: insZ i t
  end.

Fixpoint sortZ (l : list Z) : list Z :=
  match l with
  | [] ⇒ []
  | h :: t ⇒ insZ h (sortZ t)
  end.

Recursive Extraction sortZ.
```],
  "Extract 13": [
물론 이 추출이 의미가 있으려면 `sortZ`가 정렬 알고리즘이라는 것을 증명해야 합니다.
],
  "Extract 14": [
다른 대안으로는 다음과 같은 것들이 있습니다.
],
  "Extract 15": [
- `nat`을 OCaml `int`로 바로 추출합니다. 하지만 `int`는 유한하므로(요즘 구현에서는 2^63), Coq에서는 증명할 수 있지만 OCaml에서는 성립하지 않는 정리가 생깁니다.
- 63비트 순환 산술을 충실하게 모델링하는 Coq의 `Int63`을 쓰고, 이를 OCaml `int`로 바로 추출합니다. 하지만 이 방법은 고생스럽습니다.
- 자연수를 나타내는 가벼운 추상 타입을 직접 정의하고 공리화한 다음, 이를 OCaml `int`로 추출합니다. 하지만 이 방법은 위험합니다! 공리가 일관되지 않으면 무엇이든 증명할 수 있게 됩니다. 공리가 OCaml에 충실하지 않으면 우리의 증명은 무의미해집니다.
],
  "Extract 16": [
== `int`로의 가벼운 추출 <vfa-Extract-lab192>
],
  "Extract 17": [
먼저 OCaml의 `int`로 추출될 Coq 타입 `int`를 상정합니다.
],
  "int": linked(4)[```coq
Parameter int : Type.
Extract Inlined Constant int ⇒ "int".
```],
  "Extract 18": [
OCaml `int`를 Coq `Z`로 추상화하겠습니다. 모든 `int`는 `Z`로 표현할 수 있지만, 그 반대 방향은 성립할 수 없습니다.
],
  "Abs": linked(5)[```coq
Parameter Abs : int → Z.
Axiom Abs_inj: ∀ (n m : int), Abs n = Abs m → n = m.
```],
  "Extract 19": [
지금까지 `int`에 대해 알려진 것은 이것뿐입니다. 보다 작음 연산자를 추가하고, 이를 OCaml의 연산자로 추출되게 해 봅시다.
],
  "ltb": linked(6)[```coq
Parameter ltb: int → int → bool.
Extract Inlined Constant ltb ⇒ "( < )".
Axiom ltb_lt : ∀ (n m : int), ltb n m = true ↔ Abs n < Abs m.

Parameter leb: int → int → bool.
Extract Inlined Constant leb ⇒ "( <= )".
Axiom leb_le : ∀ (n m : int), leb n m = true ↔ Abs n ≤ Abs m.
```],
  "Extract 20": [
이 공리들은 건전합니다. 어떤 `int`에 대해서든 OCaml의 `<`와 `≤`는 Coq의 것과 일치합니다. `Abs`, `ltb_lt`, `leb_le`에 대해서는 추출 지시문을 주지 않는다는 점에 유의하세요. 이것들은 프로그램에는 나타나지 않고 증명에만 나타나는데, 증명은 추출할 대상이 아닙니다.
],
  "Extract 21": [
방금 한 것과 같은 일을 `(` `+` `)`에도 할 수 있다고 생각할지 모르지만, 그것은 잘못입니다.
],
  "ocaml_plus": ```coq
Parameter ocaml_plus : int → int → int.
Extract Inlined Constant ocaml_plus ⇒ "( + )".
Axiom ocaml_plus_plus: ∀ a b c: int,
  ocaml_plus a b = c ↔ Abs a + Abs b = Abs c.
```,
  "Extract 22": [
처음 두 줄은 괜찮습니다. OCaml에는 실제로 `+` 함수가 있고, 그 타입은 실제로 `int` `→` `int` `→` `int`입니다.
],
  "Extract 23": [
하지만 `ocaml_plus_plus`는 건전하지 않습니다. 이 공리로부터 다음을 증명할 수 있는데,
],
  "Extract 24": ```coq
Abs max_int + Abs max_int = Abs (ocaml_plus max_int max_int)
```,
  "Extract 25": [
이것은 오버플로 때문에 OCaml에서는 참이 아닙니다.
],
  "int_ltb_reflect": linked(7)[```coq
Lemma int_ltb_reflect : ∀ x y, reflect (Abs x < Abs y) (ltb x y).
Proof.
  intros x y.
  apply iff_reflect. symmetry. apply ltb_lt.
Qed.

Lemma int_leb_reflect : ∀ x y, reflect (Abs x ≤ Abs y) (leb x y).
Proof.
  intros x y.
  apply iff_reflect. symmetry. apply leb_le.
Qed.

Lemma Z_eqb_reflect : ∀ x y, reflect (x = y) (Z.eqb x y).
Proof.
  intros x y.
  apply iff_reflect. symmetry. apply Z.eqb_eq.
Qed.

Lemma Z_ltb_reflect : ∀ x y, reflect (x < y) (Z.ltb x y).
Proof.
  intros x y.
  apply iff_reflect. symmetry. apply Z.ltb_lt.
Qed.

Lemma Z_leb_reflect : ∀ x y, reflect (x ≤ y) (Z.leb x y).
Proof.
  intros x y.
  apply iff_reflect. symmetry. apply Z.leb_le.
Qed.

Lemma Z_gtb_reflect : ∀ x y, reflect (x > y) (Z.gtb x y).
Proof.
  intros x y.
  apply iff_reflect. symmetry. rewrite Z.gtb_ltb. rewrite Z.gt_lt_iff. apply Z.ltb_lt.
Qed.

Lemma Z_geb_reflect : ∀ x y, reflect (x ≥ y) (Z.geb x y).
Proof.
  intros x y.
  apply iff_reflect. symmetry. rewrite Z.geb_leb. rewrite Z.ge_le_iff. apply Z.leb_le.
Qed.
```],
  "Extract 26": [
이제 `bdall`이 `Z`와 `int`에서도 동작하도록 개선합니다.
],
  "bdestruct_guard": linked(8)[```coq
Hint Resolve
     int_ltb_reflect int_leb_reflect
     Z_eqb_reflect Z_ltb_reflect Z_leb_reflect Z_gtb_reflect Z_geb_reflect
  : bdestruct.

Ltac bdestruct_guard:=
  match goal with
  | ⊢ context [ if Nat.eqb ?X ?Y then _ else _] ⇒ bdestruct (Nat.eqb X Y)
  | ⊢ context [ if Nat.ltb ?X ?Y then _ else _] ⇒ bdestruct (Nat.ltb X Y)
  | ⊢ context [ if Nat.leb ?X ?Y then _ else _] ⇒ bdestruct (Nat.leb X Y)
  | ⊢ context [ if Z.eqb ?X ?Y then _ else _] ⇒ bdestruct (Z.eqb X Y)
  | ⊢ context [ if Z.ltb ?X ?Y then _ else _] ⇒ bdestruct (Z.ltb X Y)
  | ⊢ context [ if Z.leb ?X ?Y then _ else _] ⇒ bdestruct (Z.leb X Y)
  | ⊢ context [ if Z.gtb ?X ?Y then _ else _] ⇒ bdestruct (Z.gtb X Y)
  | ⊢ context [ if Z.geb ?X ?Y then _ else _] ⇒ bdestruct (Z.geb X Y)
  | ⊢ context [ if ltb ?X ?Y then _ else _] ⇒ bdestruct (ltb X Y)
  | ⊢ context [ if leb ?X ?Y then _ else _] ⇒ bdestruct (leb X Y)
  end.

Ltac bdall :=
  repeat (simpl; bdestruct_guard; try lia; auto).
```],
  "Extract 27": [
== 추출된 삽입 정렬 <vfa-Extract-lab193>
],
  "Extract 28": [
이제 `int`로 삽입 정렬을 작성하고 추출할 준비가 되었습니다.
],
  "ins_int": linked(9)[```coq
Fixpoint ins_int (i : int) (l : list int) :=
  match l with
  | [] ⇒ [i]
  | h :: t ⇒ if leb i h then i :: h :: t else h :: ins_int i t
  end.

Fixpoint sort_int (l : list int) : list int :=
  match l with
  | [] ⇒ []
  | h :: t ⇒ ins_int h (sort_int t)
  end.

Recursive Extraction sort_int.
```],
  "Extract 29": [
이번에도 이 추출이 의미가 있으려면 `sort_int`가 정렬 알고리즘이라는 것을 증명해야 합니다. #link(<vfa-Sort>)[Sort]에서 썼던 것과 같은 기법으로 증명할 수 있습니다. 특히 `lia`는 `Z`에서 동작하므로, `int`를 공리화하고 그에 관한 보조정리를 증명하는 불필요한 수고 없이 자동화의 혜택을 누릴 수 있습니다.
],
  "sorted": linked(10)[```coq
Inductive sorted : list int → Prop :=
| sorted_nil:
    sorted []
| sorted_1: ∀ x,
    sorted [x]
| sorted_cons: ∀ x y l,
    Abs x ≤ Abs y → sorted (y :: l) → sorted (x :: y :: l).

Hint Constructors sorted : core.
```],
  "연습문제 sort_int_correct": body => [
=== 연습문제: 별 3개, 표준 (sort\_int\_correct) <vfa-Extract-lab194>

#body
],
  "Extract 30": [
#link(<vfa-Sort>)[Sort]의 `insertion_sort_correct`에 대한 여러분의 해답을 고쳐서 `sort_int`의 정확성을 증명하세요. `<=?` 같은 표기법은 `nat` 비교를 가리키므로, 증명에서 이런 부분을 조정해야 할 수도 있다는 점에 유의하세요.
],
  "sort_int_correct": linked(11)[```coq
Theorem sort_int_correct : ∀ (al : list int),
    Permutation al (sort_int al) ∧ sorted (sort_int al).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "Extract 31": [
== 추출된 이진 탐색 트리 <vfa-Extract-lab195>
],
  "key": linked(12)[```coq
Definition key := int.

Inductive tree (V : Type) : Type :=
  | E : tree V
  | T : tree V → key → V → tree V → tree V.

Arguments E {V}.
Arguments T {V}.

Definition empty_tree {V : Type} : tree V := E.

Fixpoint lookup {V : Type} (default : V) (x : key) (t : tree V) : V :=
  match t with
  | E ⇒ default
  | T l k v r ⇒ if ltb x k then lookup default x l
                else if ltb k x then lookup default x r
                     else v
  end.

Fixpoint insert {V : Type} (x : key) (v : V) (t : tree V) : tree V :=
  match t with
  | E ⇒ T E x v E
  | T l y v' r ⇒ if ltb x y then T (insert x v l) y v' r
                 else if ltb y x then T l y v' (insert x v r)
                      else T l x v r
  end.

Fixpoint elements_aux {V : Type}
         (t : tree V) (acc : list (key × V)) : list (key × V) :=
  match t with
  | E ⇒ acc
  | T l k v r ⇒ elements_aux l ((k, v) :: elements_aux r acc)
  end.

Definition elements {V : Type} (t : tree V) : list (key × V) :=
  elements_aux t [].

Theorem lookup_empty : ∀ (V : Type) (default : V) (k : key),
    lookup default k empty_tree = default.
Proof. auto. Qed.
```],
  "연습문제 lookup_insert_eq": body => [
=== 연습문제: 별 1개, 표준 (lookup\_insert\_eq) <vfa-Extract-lab196>

#body
],
  "lookup_insert_eq": linked(13)[```coq
Theorem lookup_insert_eq :
  ∀ (V : Type) (default : V) (t : tree V) (k : key) (v : V),
    lookup default k (insert k v t) = v.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 lookup_insert_neq": body => [
=== 연습문제: 별 2개, 표준 (lookup\_insert\_neq) <vfa-Extract-lab197>

#body
],
  "lookup_insert_neq": linked(14)[```coq
Theorem lookup_insert_neq :
  ∀ (V : Type) (default : V) (t : tree V) (k k' : key) (v : V),
    k ≠ k' → lookup default k' (insert k v t) = lookup default k' t.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 int_elements": body => [
=== 연습문제: 별 4개, 표준, 선택 (int\_elements) <vfa-Extract-lab198>

#body

☐
],
  "Extract 32": [
`BST`의 정의를 옮겨 오고, `int` 키를 쓰는 트리에 대해 `elements`의 성질을 다시 증명하세요. 저희가 책에 넣을 수 있도록 여러분의 해답을 보내 주세요!
],
  "Extract 33": [
이제 IDE에서 추출 결과를 확인해 보세요.
],
  "Extract 34": linked(15)[```coq
Extract Inductive prod ⇒ "( * )"  [ "( , )" ]. (* 쌍을 OCaml 고유의 쌍으로 추출 *)
Recursive Extraction empty_tree insert lookup elements.
```],
  // 성능 테스트
  "성능 테스트 1": [
BST의 성능을 측정해 봅시다. 먼저 OCaml 파일로 추출합니다.
],
  "성능 테스트 2": ```coq
Extraction "searchtree.ml" empty_tree insert lookup elements.
```,
  "성능 테스트 3": [
다음으로, 이 파일(`Extract.v`)과 같은 디렉터리에 `test_searchtree.ml` 파일이 있습니다. 다음 명령으로 OCaml 톱레벨에서 이 파일을 실행할 수 있습니다.
],
  "성능 테스트 4": ```
# #use "searchtree.ml";;
# #use "test_searchtree.ml";;
```,
  "성능 테스트 5": [
2.9 GHz Intel Core i9를 탑재한 최신 컴퓨터에서는 다음과 같이 출력됩니다.
],
  "성능 테스트 6": ```
Insert and lookup 1000000 random integers in .889566 seconds.
Insert and lookup 20000 random integers in 0.009918 seconds.
Insert and lookup 20000 consecutive integers in 2.777335 seconds.
```,
  "성능 테스트 7": [
이 실행에는 바이트코드 인터프리터가 쓰였습니다. 네이티브 컴파일러를 쓰면 성능이 더 좋아집니다.
],
  "성능 테스트 8": ```
$ ocamlopt -c searchtree.mli searchtree.ml
$ ocamlopt searchtree.cmx -open Searchtree test_searchtree.ml -o test_searchtree
$ ./test_searchtree
```,
  "성능 테스트 9": ```
Insert and lookup 1000000 random integers in 0.488973 seconds.
Insert and lookup 20000 random integers in 0.003237 seconds.
Insert and lookup 20000 consecutive integers in 0.387535 seconds.
```,
  "성능 테스트 10": ```coq
(* 2026-08-24 09:43 *)
```,
  // Lean 판에 처음에 없던 장으로 가는 링크 (Lean 판은 그 장이 들어오기 전까지 글자만 씁니다)
  "링크 vfa-Redblack": body => link(<vfa-Redblack>, body),
)

#extract(..side(ids, parts))
