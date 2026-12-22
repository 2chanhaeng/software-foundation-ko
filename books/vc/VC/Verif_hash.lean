import VersoManual
import SFVerso
import VC.Verif_hash.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Verif\\_hash: hash.c의 정확성 증명" =>
%%%
tag := "Verif_hash"
file := "Verif_hash"
number := false
%%%

이 장에서는 C 프로그램 hash.c가 hashfun.v의 함수형 모델을 올바르게 구현한다는 것을 증명합니다. 이 증명을 hashfun.v에서 보인 증명, 즉 함수형 모델이 문자열 키를 가진 키-값 맵으로서 올바르게 동작한다는 증명과 합성하면 hash.c가 올바르게 동작한다는 것이 입증됩니다.

# 늘 쓰는 준비 코드
%%%
tag := "Verif_hash-lab128"
file := "The-usual-boilerplate"
number := false
%%%

```coq (links := 1)
Require VC.Preface. (* VST 버전이 맞는지 확인합니다 *)
Require Import VST.floyd.proofauto.
Require Import VST.floyd.library.
Require Import  VC.hash.
#[export] Instance CompSpecs : compspecs. make_compspecs prog. Defined.
Definition Vprog : varspecs. mk_varspecs prog. Defined.
Require Import VC.hints. (* 이 튜토리얼을 위한 특별한 힌트를 가져옵니다. *)
```

이제 VST.floyd.proofauto에 기본으로 포함되지 않은 VST 라이브러리 몇 개를 가져옵니다.

```coq
Require Import VST.msl.wand_frame.
Require Import VST.msl.iter_sepcon.
Require Import VST.floyd.reassoc_seq.
Require Import VST.floyd.field_at_wand.
```

이제 함수형 모델을 가져옵니다.

```coq (links := 2)
Require Import VC.Hashfun.
```

# 함수 명세
%%%
tag := "Verif_hash-lab129"
file := "Function-specifications"
number := false
%%%

## C 문자열 라이브러리에서 가져오는 것들({ref "Verif_strlib"}[Verif\_strlib] 참고)
%%%
tag := "Verif_hash-lab130"
number := false
%%%

```coq (links := 3)
Definition strcmp_spec :=
 DECLARE _strcmp
  WITH str1 : val, s₁ : list byte, str2 : val, s₂ : list byte
  PRE [ tptr tschar, tptr tschar ]
    PROP ()
    PARAMS (str1; str2)
    SEP (cstring Ews s₁ str1; cstring Ews s₂ str2)
  POST [ tint ]
   EX i : int,
    PROP (if Int.eq_dec i Int.zero then s₁ = s₂ else s₁ ≠ s₂)
    RETURN (Vint i)
    SEP (cstring Ews s₁ str1; cstring Ews s₂ str2).

Definition strcpy_spec :=
 DECLARE _strcpy
  WITH dest : val, n : Z, src : val, s : list byte
  PRE [ tptr tschar, tptr tschar ]
    PROP (Zlength s < n)
    PARAMS (dest; src)
    SEP (data_at_ Ews (tarray tschar n) dest; cstring Ews s src)
  POST [ tptr tschar ]
    PROP ()
    RETURN (dest)
    SEP (cstringn Ews s n dest; cstring Ews s src).

Definition strlen_spec :=
 DECLARE _strlen
  WITH s : list byte, str: val
  PRE [ tptr tschar ]
    PROP ( )
    PARAMS (str)
    SEP (cstring Ews s str)
  POST [ size_t ]
    PROP ()
    RETURN (Vptrofs (Ptrofs.repr (Zlength s)))
    SEP (cstring Ews s str).
```

## 문자열 함수: 복사, 해시
%%%
tag := "Verif_hash-lab131"
number := false
%%%

```coq (links := 4)
Definition copy_string_spec : ident × funspec :=
 DECLARE _copy_string
 WITH s: val, sigma : list byte, gv: globals
 PRE [ tptr tschar ] 
    PROP ()
    PARAMS (s) GLOBALS(gv)
    SEP (cstring Ews sigma s; mem_mgr gv)
 POST [ tptr tschar ] 
    EX p: val,
      PROP ( ) RETURN (p) 
      SEP (cstring Ews sigma s;
           cstring Ews sigma p;
           malloc_token Ews (tarray tschar (Zlength sigma + 1)) p;
           mem_mgr gv).

Definition hash_spec : ident × funspec :=
  DECLARE _hash
  WITH s: val, contents : list byte
  PRE [ tptr tschar ]
          PROP  ()
          PARAMS (s)
          SEP   (cstring Ews contents s)
  POST [ tuint ]
        PROP ()
        RETURN (Vint (Int.repr (hashfun contents)))
        SEP (cstring Ews contents s).
```

## 해시 테이블을 위한 자료 구조
%%%
tag := "Verif_hash-lab132"
number := false
%%%

자주 쓰는 C 구조체 타입의 약칭 몇 가지

```coq (links := 5)
Definition tcell := Tstruct _cell noattr.
Definition thashtable := Tstruct _hashtable noattr.
```

`list_cell`은 네 부분으로 이루어집니다.

* 키 포인터 `kp`, 정수 `count`, 그리고 연결 리스트의 다음(`next`) 원소를 가리키는 포인터를 담은 연결 리스트의 _cons_ 셀

* 키 포인터는 키를 담은 문자열(널 문자로 끝나는 char 배열)을 가리킵니다.

* cons 셀은 `malloc`으로 얻은 것이고 `free`로 해제할 수 있어야 하므로, 그 능력을 부여하는 `malloc_token`이 있습니다.

* 키 문자열에도 해제할 수 있도록 `malloc-token`이 있습니다.

```coq (links := 6)
Definition list_cell (key: list byte) (count: Z) (next: val) (p: val): mpred :=
 EX kp: val, cstring Ews key kp 
             × malloc_token Ews (tarray tschar (Zlength key + 1)) kp
             × data_at Ews tcell (kp,(Vint (Int.repr count), next)) p 
             × malloc_token Ews tcell p.

Definition list_cell_local_facts: 
  ∀ key count next p, list_cell key count next p |-- !! isptr p.
Proof. intros. unfold list_cell. Intros kp. entailer!. Qed.
#[export] Hint Resolve list_cell_local_facts: saturate_local.

Definition list_cell_valid_pointer:
  ∀ key count next p, list_cell key count next p |-- valid_pointer p.
Proof. intros. unfold list_cell. Intros kp. entailer!. Qed.
#[export] Hint Resolve list_cell_valid_pointer: valid_pointer.
```

### 연습문제: 별 1개, 표준 (listcell\_fold)
%%%
tag := "Verif_hash-lab133"
number := false
%%%

```coq (links := 7)
Lemma listcell_fold: ∀ key kp count p' p,
    cstring Ews key kp
    × malloc_token Ews (tarray tschar (Zlength key + 1)) kp
    × data_at Ews tcell (kp, (Vint (Int.repr count), p')) p
    × malloc_token Ews tcell p 
         |-- list_cell key count p' p.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 8)
Fixpoint listrep (sigma: list (list byte × Z)) (x: val) : mpred :=
 match sigma with
 | (s,c)::hs ⇒ EX y: val, list_cell s c y x × listrep hs y
 | nil ⇒ 
    !! (x = nullval) && emp
 end.
```

### 연습문제: 별 2개, 표준 (listrep\_hints)
%%%
tag := "Verif_hash-lab134"
number := false
%%%

```coq (links := 9)
Lemma listrep_local_prop: ∀ sigma p, listrep sigma p |--
        !! (is_pointer_or_null p  ∧ (p=nullval ↔ sigma=nil)).
Proof.
(* 여기를 채우세요 *) Admitted.
#[export] Hint Resolve listrep_local_prop : saturate_local.

Lemma listrep_valid_pointer:
  ∀ sigma p,
   listrep sigma p |-- valid_pointer p.
Proof.
(* 여기를 채우세요 *) Admitted.
#[export] Hint Resolve listrep_valid_pointer : valid_pointer.
☐
```

```coq (links := 10)
Lemma listrep_fold: ∀ key count p' p al, 
  list_cell key count p' p × listrep al p' |-- listrep ((key,count)::al) p.
Proof. intros. simpl. Exists p'. cancel. Qed.
```

`listbox`는 cons 셀을 가리키는 포인터를 가리키는 포인터입니다.

```coq (links := 11)
Definition listboxrep al r :=
 EX p:val, data_at Ews (tptr tcell) p r × listrep al p.

Definition uncurry {A B C} (f: A → B → C) (xy: A×B) : C :=
  f (fst xy) (snd xy).

Definition hashtable_rep (contents: hashtable_contents) (p: val) : mpred :=
  EX bl: list (list (list byte × Z) × val),
    !! (contents = map fst bl) &&
    malloc_token Ews thashtable p × 
    data_at Ews thashtable (map snd bl) p 
    × iter_sepcon (uncurry listrep) bl.
```

### 연습문제: 별 2개, 표준 (hashtable\_rep\_hints)
%%%
tag := "Verif_hash-lab135"
number := false
%%%

```coq (links := 12)
Lemma hashtable_rep_local_facts: ∀ contents p,
 hashtable_rep contents p |-- !! (isptr p ∧ Zlength contents = N).
(* 여기를 채우세요 *) Admitted.
#[export] Hint Resolve hashtable_rep_local_facts : saturate_local.

Lemma hashtable_rep_valid_pointer: ∀ contents p,
 hashtable_rep contents p |-- valid_pointer p.
(* 여기를 채우세요 *) Admitted.
#[export] Hint Resolve hashtable_rep_valid_pointer : valid_pointer.
☐
```

## 해시 테이블의 함수 명세
%%%
tag := "Verif_hash-lab136"
number := false
%%%

```coq (links := 13)
Definition new_table_spec : ident × funspec :=
 DECLARE _new_table
 WITH gv: globals
 PRE [ ] 
   PROP()
   PARAMS() GLOBALS(gv)
   SEP(mem_mgr gv)
 POST [ tptr thashtable ] 
   EX p:val, PROP() 
      RETURN (p) 
      SEP(hashtable_rep empty_table p; mem_mgr gv).

Definition new_cell_spec : ident × funspec :=
 DECLARE _new_cell
 WITH s: val, key: list byte, count: Z, next: val, gv: globals
 PRE [ tptr tschar, tint, tptr tcell ] 
   PROP()
   PARAMS(s; Vint (Int.repr count); next) GLOBALS(gv)
   SEP(cstring Ews key s; mem_mgr gv)
 POST [ tptr tcell ] 
   EX p:val, PROP() 
      RETURN(p) 
      SEP(list_cell key count next p; cstring Ews key s;
          mem_mgr gv).

Definition get_spec : ident × funspec :=
 DECLARE _get
 WITH p: val, contents: hashtable_contents, s: val, sigma : list byte
 PRE [ tptr (Tstruct _hashtable noattr), tptr tschar ] 
    PROP () 
    PARAMS (p; s)
    SEP (hashtable_rep contents p; cstring Ews sigma s)
 POST [ tuint ]
    PROP ( )
    RETURN (Vint (Int.repr (hashtable_get sigma contents)))
    SEP (hashtable_rep contents p; cstring Ews sigma s).

Definition incr_list_spec : ident × funspec :=
 DECLARE _incr_list
 WITH r₀: val, al: list (list byte × Z), s: val,
      sigma : list byte, gv: globals
 PRE [ tptr (tptr tcell), tptr tschar ] 
    PROP (list_get sigma al < Int.max_unsigned) 
    PARAMS (r₀; s) GLOBALS(gv)
    SEP (listboxrep al r₀; cstring Ews sigma s; mem_mgr gv)
 POST [ tvoid ]
      PROP ( ) RETURN ()
      SEP (listboxrep (list_incr sigma al) r₀; 
           cstring Ews sigma s; mem_mgr gv).

Definition incr_spec : ident × funspec :=
 DECLARE _incr
 WITH p: val, contents: hashtable_contents, s: val,
      sigma : list byte, gv: globals
 PRE [ tptr (Tstruct _hashtable noattr), tptr tschar ] 
    PROP (hashtable_get sigma contents < Int.max_unsigned) 
    PARAMS (p; s) GLOBALS(gv)
    SEP (hashtable_rep contents p; cstring Ews sigma s; mem_mgr gv)
 POST [ tvoid ]
      PROP ( ) RETURN ()
      SEP (hashtable_rep (hashtable_incr sigma  contents) p;
           cstring Ews sigma s; mem_mgr gv).
```

모든 함수 명세를 한데 모으기

```coq (links := 14)
Definition Gprog : funspecs :=
        ltac:(with_library prog [
                   strcmp_spec; strcpy_spec; strlen_spec; hash_spec;
                   new_cell_spec; copy_string_spec; get_spec; incr_spec; 
                   incr_list_spec
 ]).
```

# `hash`, `copy_string`, `new_cell` 함수의 증명
%%%
tag := "Verif_hash-lab137"
file := "Proofs-of-the-functions-hash-copy-string-new-cell"
number := false
%%%

`body_hash`를 증명하려 하기 전에 {ref "Verif_strlib"}[Verif\_strlib]를 적어도 `body_strlen`까지는 풀어 두세요.

## 연습문제: 별 3개, 표준 (body\_hash)
%%%
tag := "Verif_hash-lab138"
number := false
%%%

```coq (links := 15)
Lemma body_hash: semax_body Vprog Gprog f_hash hash_spec.
Proof.
start_function.
unfold cstring in ×.
```

루프 불변식의 PROP 부분에서는 `0` `≤` `i` `≤` `Zlength` `contents`를 유지하는 것이 좋습니다. 루프 불변식의 LOCAL 부분에서는

```coq
temp _c (Znth i (map Vbyte (...)))
```

대신

```coq
temp _c (Vbyte (Znth i (contents ++ [Byte.zero]))
```

같은 형태를 써 보세요. 그 이유는 X가 `val` 타입의 일반적인 식인 `temp` `_c` `X`보다 `temp` `_c` `(Vint` `x)`나 `temp` `_c` `(Vbyte` `y)`를 Floyd가 훨씬 쉽게 다루기 때문입니다.

루프 본문 증명의 후반부에서는 `hashfun_snoc` 보조정리가 유용할 것입니다.

```coq
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (body\_copy\_string)
%%%
tag := "Verif_hash-lab139"
number := false
%%%

```coq (links := 16)
Lemma body_copy_string: semax_body Vprog Gprog f_copy_string copy_string_spec.
Proof.
start_function.
assert_PROP (Zlength sigma + 1 ≤ Ptrofs.max_unsigned) by entailer!.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (body\_new\_cell)
%%%
tag := "Verif_hash-lab140"
number := false
%%%

```coq (links := 17)
Lemma body_new_cell: semax_body Vprog Gprog f_new_cell new_cell_spec.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

# `new_table` 함수의 증명
%%%
tag := "Verif_hash-lab141"
file := "Proof-of-the-new-table-function"
number := false
%%%

## 자료 구조 술어에 관한 보조 보조정리
%%%
tag := "Verif_hash-lab142"
number := false
%%%

### 연습문제: 별 2개, 표준 (iter\_sepcon\_hints)
%%%
tag := "Verif_hash-lab143"
number := false
%%%

```coq (links := 18)
Lemma iter_sepcon_listrep_local_facts:
 ∀ bl, iter_sepcon (uncurry listrep) bl
                    |-- !! Forall is_pointer_or_null (map snd bl).
Proof.
(* 힌트: induction과 sep_apply를 사용하세요. *)
(* 여기를 채우세요 *) Admitted.

#[export] Hint Resolve iter_sepcon_listrep_local_facts : saturate_local.
☐
```

### 연습문제: 별 2개, 표준 (iter\_sepcon\_split3)
%%%
tag := "Verif_hash-lab144"
number := false
%%%

```coq (links := 19)
Lemma iter_sepcon_split3: 
  ∀ {A}{d: Inhabitant A} (i: Z) (al: list A) (f: A → mpred),
   0 ≤ i < Zlength al   → 
  (iter_sepcon f al = 
   iter_sepcon f (sublist 0 i al) × f (Znth i al)
    × iter_sepcon f (sublist (i+1) (Zlength al) al))%logic.
Proof.
intros.
rewrite <- (sublist_same 0 (Zlength al) al) at 1 by auto.
(* 힌트: rewrite (sublist_split LO MID HI) by lia를 쓰되, LO MID HI에
    들어갈 값은 여러분이 고릅니다.
  다음도 유용합니다:  rewrite sublist_len_1    그리고    iter_sepcon_app.
  마지막으로 "*" 연산자의 결합·교환 법칙을 써야 할 것입니다:
  보조정리 sepcon_emp, sepcon_assoc, sepcon_comm 등. *)
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (body\_new\_table)
%%%
tag := "Verif_hash-lab145"
number := false
%%%

```coq (links := 20)
Lemma body_new_table_helper: 
 (* 이 보조정리는 body_new_table에서 맨 마지막에 할 일로 유용합니다 *)
 ∀ n, 
  emp
  |-- iter_sepcon (uncurry listrep) (repeat ([], nullval) n).
(* 여기를 채우세요 *) Admitted.

Lemma body_new_table: semax_body Vprog Gprog f_new_table new_table_spec.
Proof.
```

이 함수의 루프 불변식은 부분적으로 초기화된 배열을 기술합니다. 이를 표현하는 가장 좋은 방법은

```coq
data_at Ews thashtable
    (Zrepeat nullval i ++ Zrepeat Vundef (N-i))   p.
```

같은 형태를 쓰는 것입니다. 그러면 어느 시점에서

```coq
data_at Ews thashtable
   (Zrepeat nullval (i + 1) ++ repeat Vundef (N - (i + 1)))   p
```

에 관한 무언가를 증명해야 할 것입니다. 특히

```coq
Zrepeat nullval (i + 1)
```

을

```coq
Zrepeat nullval i ++ Zrepeat nullval 1.
```

로 쪼개야 합니다. 그렇게 하는 가장 좋은 방법은 `rewrite` `<-` `Zrepeat_app`입니다.

```coq
(* 여기를 채우세요 *) Admitted.
☐
```

# `get` 함수의 증명
%%%
tag := "Verif_hash-lab146"
file := "Proof-of-the-get-function"
number := false
%%%

## 연습문제: 별 2개, 표준 (listrep\_traverse)
%%%
tag := "Verif_hash-lab147"
number := false
%%%

`get` 함수의 다음 루프를 생각해 봅시다.

```
  while (p) {
    if (strcmp(p->key, s)==0)
      return p->count;
    p=p->next;
  }
```

분리 논리에서 연결 리스트 순회에 대한 추론은 "Magic Wand as Frame" [https://www.cs.princeton.edu/~appel/papers/wand-frame.pdf](https://www.cs.princeton.edu/~appel/papers/wand-frame.pdf)의 방법을 사용합니다.

루프가 연결 리스트를 따라 어느 정도 내려갔을 때, 원래 리스트 중 현재 위치까지를 "구멍이 있는 연결 리스트 자료 구조"로 볼 수 있고, 현재 위치는 그 구멍을 채우는 연결 리스트 자료 구조를 가리킵니다. 이 "구멍이 있는 자료 구조"는 분리 함의, 이른바 "마법 지팡이(magic wand)"로 추론합니다. (hole −∗ data-structure)는 이 구멍 난 자료 구조에 구멍을 채울 무언가를 결합하면 원래 자료 구조를 얻는다는 뜻입니다.

```coq
hole × (hole −∗ data-structure) |-- data-structure
```

루프 전에는 다음과 같은 사전 조건이 있습니다.

```coq
(listrep b₀ p₀; other_stuff)
```

루프를 몇 번 반복하고 나면 다음과 같은 상황이 됩니다.

```coq
(listrep b p; (listrep b p −∗ listrep b₀ p₀); other_stuff)
```

루프가 `p==NULL`에 도달하면 다음을 얻습니다.

```coq
(listrep nil nullval; (listrep nil nullval −∗ listrep b₀ p₀); other_stuff)
```

이 연습문제의 `listrep_traverse_×` 보조정리들은 순회를 시작하는 법, 순회를 한 번 반복하는 법, 순회를 마치는 법을 보여 줍니다.

```coq (links := 21)
Lemma listrep_traverse_start:
  ∀ p al, 
    emp |-- listrep al p −∗ listrep al p.
(* 여기를 채우세요 *) Admitted.

Lemma listrep_traverse_step:
  ∀ al key count p' p, 
  list_cell key count p' p |-- 
     listrep al p' −∗ listrep ((key, count) :: al) p.
(* 여기를 채우세요 *) Admitted.

Lemma listrep_traverse_step_example:
 ∀ kp key count al q p b₀ p₀,
    cstring Ews key kp ×
    (listrep ((key, count) :: al) p −∗ listrep b₀ p₀) ×
    malloc_token Ews (tarray tschar (Zlength key + 1)) kp ×
    data_at Ews tcell (kp, (Vint (Int.repr count), q)) p ×
    malloc_token Ews tcell p × 
    listrep al q 
  |-- listrep b₀ p₀.
Proof.
intros.
```

힌트: `listcell_fold`, `listrep_traverse_step`, `wand_frame_ver`, `modus_ponens_wand` 보조정리와 함께 `sep_apply`를 사용하세요.

```coq (links := 22)
(* 여기를 채우세요 *) Admitted.

Lemma listrep_traverse_finish:
 ∀ al p,
   listrep nil nullval  ×  (listrep nil nullval −∗ listrep al p)
  |-- listrep al p.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (body\_get)
%%%
tag := "Verif_hash-lab148"
number := false
%%%

`listrep_traverse_×` 보조정리들을 적절히 사용하세요.

```coq (links := 23)
Lemma body_get: semax_body Vprog Gprog f_get get_spec.
Proof.
start_function.
rename p into table.
pose proof (hashfun_inrange sigma).

unfold abbreviate in MORE_COMMANDS; subst MORE_COMMANDS.
```

다음 명령은 보통의 Verifiable C 증명에는 들어가지 않는 것으로, 더 큰 증명을 진행하도록 여러분을 안내하려고 여기에 넣었을 뿐입니다.

```coq (links := 24)
apply seq_assoc1; assert_after 1
 (EX cts:list (list (list byte × Z) × val), 
  PROP (contents = map fst cts ) 
  LOCAL (temp _h (Vint (Int.repr (hashfun sigma)));
         temp _table table;  temp _s s) 
  SEP (cstring Ews sigma s; malloc_token Ews thashtable table; 
       data_at Ews thashtable (map snd cts) table; 
       iter_sepcon (uncurry listrep) cts))%assert.
{
 (* 여기를 채우세요 *) admit.
}
Intros cts; subst contents.
forward.
deadvars!.

autorewrite with norm.
```

앞 줄의 `autorewrite`는 가설 H가 있기 때문에만 동작합니다. `clear` `H;` `autorewrite` `with` `norm`을 해 보면 `Int.modu`가 제거되지 않는 것을 볼 수 있습니다.

```coq (links := 25)
rewrite <- N_eq.
```

이 재작성의 목적은 증명에서 약간의 추상화를 유지하려는 것입니다. N\_eq가 rep\_lia 힌트 데이터베이스에 들어 있으므로 `rep_lia` 택틱은 N=109라는 것을 "알고" 있습니다.

```coq (links := 26)
assert (0 ≤ hashfun sigma mod N < N).
```

이런 사실을 줄 위(가설 쪽)에 올려 두면 `rep_lia`가 Z와 Int 사이의 변환을 추론하는 데 도움이 됩니다.

```coq (links := 27)
  (* 여기를 채우세요 *) admit.
assert_PROP (Zlength cts = N) as H₁.
```

이런 등식을 줄 위에 올려 두면 `list_solve`, `rep_lia`, 그리고 이들을 호출하는 `entailer!` 같은 다른 택틱에 도움이 됩니다.

```coq
{
 (* 여기를 채우세요 *) admit.
}
forward.
```

이 증명 목표는 어디서 왔을까요? `denote_tc_assert`는 "타입 검사 단언", 즉 "C 식이 충돌 없이 평가됨을 증명하라"는 것입니다. 이 경우 식은 `table→buckets[b]`였고, 여기서는 `b`가 배열의 범위 안에 있다는 것과 배열의 b번째 원소가 실제로 초기화되어 있다는 것을 증명해야 합니다.

위에서 증명한 가설 H₁은 대체로 유용하며, 특히 바로 이 증명에서 유용합니다.

```coq (links := 28)
 {  (* 여기를 채우세요 *) admit.
 }
set (h := hashfun sigma mod N) in ×.
```

다음 줄은 보통의 Verifiable C 증명에는 들어가지 않는 것으로, 더 큰 증명을 진행하도록 여러분을 안내하려고 여기에 넣었을 뿐입니다.

```coq (links := 29)
eapply semax_pre; [ instantiate (1:=
  PROP ( )   LOCAL (temp _p (snd (Znth h cts)); temp _s s)  
  SEP (cstring Ews sigma s; malloc_token Ews thashtable table; 
       data_at Ews thashtable (map snd cts) table; 
       iter_sepcon (uncurry listrep) (sublist 0 h cts);
        listrep (fst (Znth h cts)) (snd (Znth h cts)); 
       iter_sepcon (uncurry listrep) (sublist (h + 1) (Zlength cts) cts))) | ].
{ (* 여기를 채우세요 *) admit.
}

destruct (Znth h cts) as [b₀ p₀] eqn:Hbp0.
simpl.
```

이제 연결 리스트를 따라 내려가는 while 루프에 도달했습니다. 포인터 `p₀`은 시퀀스 `b₀`을 표현하는 리스트의 시작을 가리키는 포인터입니다. 루프가 진행되면서 루프 변수 `p`는 링크를 따라 내려가며 더 짧은 시퀀스 `b`를 가리키게 됩니다.

`p₀`부터 `p`까지의 리스트 세그먼트는 마법 지팡이 식 `listrep` `b` `p` `−∗` `listrep` `b₀` `p₀`으로 표현합니다. 이것은 `listrep` `b` `p`를 표현하는 부분 힙과 합치면 `listrep` `b₀` `p₀` 전체를 표현하게 되는 부분 힙(heaplet, 메모리의 일부분)을 뜻합니다.

SEP 논리곱 항 가운데 몇 개는 루프가 끝난 뒤에야 필요합니다. 다음 명령을 실행하면 이것들을 하나의 SEP 논리곱 항 `FRZL` `FR₁`에 숨겨 둘 수 있습니다.

```coq
freeze FR₁ := (malloc_token _ _ table) (data_at _ _ _ table)
       (iter_sepcon _ _) (iter_sepcon _ _).
```

`freeze` 택틱은 나중에 `thaw` `FR₁`을 할 때까지 잠시 동안 여러 논리곱 항을 "프레임 밖으로 빼 둡니다".

```coq (links := 30)
forward_while 
 (EX b: list (list byte × Z), EX p: val,
    PROP( (* 여기를 채우세요: b가 b0과 어떤 관계인지에 대한 설명.
          특히, sigma와 일치하지 않는 키들을 지나쳐 리스트를
          따라 내려가는 동안에는 list_get sigma로 얻을 결과가
          바뀌지 않습니다. *)
          
        ) 
    LOCAL (temp _p p; temp _s s)
    SEP (FRZL FR₁; cstring Ews sigma s
           (* 루프 불변식의 나머지를 여기에 채우세요!
             논리곱 항 중 하나는 구멍이 있는 자료 구조를 기술하는
             마법 지팡이 식이어야 하고, 다른 논리곱 항은
             그 구멍에 들어가는 것을 기술합니다. *)
           
        )).
× (* 사전 조건이 루프 불변식을 함의합니다 *)
(* 여기를 채우세요 *) admit.
× (* 루프 조건식이 충돌하지 않습니다 *)
(* 여기를 채우세요 *) admit.
× (* 루프 본문이 루프 불변식을 보존합니다 *)
 
```

연결 리스트 순회에서 흔히 그렇듯이 `p→key`를 역참조하고 싶지만, `p`에 대한 `data_at` 논리곱 항은 없고 `listrep` `b` `p`만 있습니다. 그러니 listrep을 펼쳐야 하는데, 이것은 `p≠nil`임을 알 때에만 쓸모가 있습니다. 따라서 경우 분석을 합니다.

```coq
destruct b as [ | [key count] al].
```

b=nil인 이 경우는 불가능합니다. (올바른 루프 불변식을 세웠다면) 사전 조건의 SEP 절에 있는 어떤 정보가 줄 위의 `HRE:` `isptr` `p`와 모순되기 때문입니다. SEP 절에 있는 명제적 정보를 활용하려면 assert\_PROP을 사용하세요.

```coq (links := 31)
 {
   assert_PROP False. {
   (* 여기를 채우세요 *) admit.
   }
   contradiction.
 }
idtac.
```

이 \* 불릿의 나머지 부분은 다음과 같은 구조로 진행됩니다.

* 사전 조건을 다듬어서 `strcmp` 함수에 대한 forward\_call을 통과합니다.

* `forward_if` `(vret≠Int.zero)`를 실행합니다. forward\_if에 넘기는 인자는 완전한 PROP/LOCAL/SEP일 필요 없이 Prop이어도 됩니다. 그 이유는 다음과 같습니다.

  * if의 한쪽 분기는 합류 지점에 도달하지 않고 반환합니다. 그리고

  * if의 다른 쪽 분기는 지역 변수나 메모리를 전혀 수정하지 않으므로 단언의 LOCAL 부분과 SEP 부분이 바뀌지 않습니다.

*

  * 하위 불릿: then 절. 이 증명의 어느 시점에서 `thaw` `FR₁`을 해야 합니다. `iter_sepcon_split3`을 사용해야 할 것입니다. then 절이 끝나 갈 무렵에는 `listrep_traverse_step_example`과 비슷한(똑같지는 않을 수도 있는) 목표가 나옵니다.

  * 하위 불릿: else 절. 꽤 짧고 간단한 증명입니다.

  * 하위 불릿: if 다음. 역시 `listrep_traverse_step_example`과 비슷한 증명 목표입니다.

```coq
(* 여기를 채우세요 *) admit.
× (* 루프 다음 *)
  
```

여기서도 여전히 (A −∗ B)로 표현되는 구멍이 있는 자료 구조와 A로 표현되는 구멍 속의 것이 있습니다. 이는 `listrep_traverse_finish`와 비슷합니다.

```coq
  (* 여기를 채우세요 *) admit.
(* 여기를 채우세요 *) Admitted.
☐
```

# `incr_list` 함수의 증명
%%%
tag := "Verif_hash-lab149"
file := "Proof-of-the-incr-list-function"
number := false
%%%

앞에서 `get` 함수를 증명할 때는 연결 리스트를 수정하지 않고 순회했습니다. 그때 루프 불변식은 `listrep` `b` `p` `×` `(listrep` `b` `p` `−∗` `listrep` `b₀` `p₀)` 같은 모양이었습니다.

하지만 `incr_list` 함수는 연결 리스트를 수정하며, 끝에 새 원소를 삽입할 수도 있습니다. 게다가 C 프로그램의 루프 변수 `struct` `cell` `**r`은 리스트 셀을 가리키는 포인터를 가리키는 포인터입니다. 이를 분리 논리로 기술한 것이 `listboxrep`입니다.

```coq
Print listboxrep. (* = fun (al : list (list byte * Z)) (r : val) =>
     EX p : val, data_at Ews (tptr tcell) p r * listrep al p   *)
```

즉 `r`은 포인터 `p`를 담은 한 워드짜리 상자이고, `p`는 listrep입니다. 검증하려는 루프를 살펴봅시다.

```
void incr_list (struct cell **r0, char *s) {
  struct cell *p, **r;
  for(r=r0; ; r=&p->next) {
    p = *r;
    if (!p) { *r = new_cell(s,1,NULL); return; }
    if (strcmp(p->key, s)==0) {p->count++; return;}
} }
```

변수 `r`은 대략 다음과 같이 기술할 것입니다.

```coq
PROP() LOCAL(temp _r r) SEP(data_at Ews (tptr tcell) q r).
```

즉 `q`를 담은 한 워드를 가리키는 포인터입니다. 그런데 `r` `=` `&(p→next)`를 실행하면 `r`은 `struct` `cell` 레코드의 한가운데, 즉 `next` 필드를 가리키게 됩니다. 그 필드 하나만 따로 기술하기 위해 `unfold_data_at`을 사용해

```coq
data_at Ews tcell (x,y,q) p
```

를 다음 네 개의 별도 논리곱 항으로 쪼갭니다.

```coq
field_at Ews tcell [StructField _key] x p ×
field_at Ews tcell [StructField _count] y p ×
spacer Ews (nested_field_offset tcell [StructField _count] + sizeof tuint)
                     (nested_field_offset tcell [StructField _next]) p ×
field_at Ews tcell [StructField _next] q p
```

그런 다음 마지막 논리곱 항을

```coq
data_at Ews (tptr tcell) q (field_address tcell [StructField _next] p)
```

로 재작성해야 합니다. 여기서 `(field_address` `_` `_` `_)`는 `p`에서 `&(p→next)`까지의 오프셋을 바이트 단위로 기술하는 "주소 산술" 식입니다.

"spacer"는 필드 사이의 패딩을 나타냅니다. 지금 이 spacer는 32비트 정수, 32비트 포인터 구성에서는 `emp`로 단순화됩니다. 하지만 32비트 정수, 64비트 포인터 구성에서는 spacer가 4바이트의 Vundef 패딩에 해당합니다.

`listboxrep_traverse` 보조정리는 루프 본문 끝에서의 상황을 보여 줍니다. `|--` 함축의 왼쪽을 보세요. 변수 `r`은 `p`를 담은 한 워드를 가리킵니다(아마 이전 리스트 셀의 `_next` 필드일 것입니다). 변수 `p`는 `_key` 필드와 `_count` 필드로 쪼개진 리스트 셀을 가리킵니다. 그러면 `p`의 `_next` 필드는 어디에 있을까요? 이 부분 힙에서는 일부러 기술하지 않기로 했습니다!

이 부분 힙의 오른쪽은, 주소 `&p→next`에서 시퀀스 `dl`을 표현하는 `listboxrep`을 만족하는 부분 힙을 제공하면, 합쳐진 부분 힙이 주소 `r`에서 시퀀스 `(key,count)::dl`을 표현하는 `listboxrep`을 만족한다는 뜻입니다. 게다가 이는 _어떤_ 시퀀스 `dl`에 대해서도 참입니다. 덕분에 프로그램은 `p→next`의 내용이나 시퀀스에서 그 뒤에 오는 어떤 `_next` 필드의 내용이든 자유롭게 수정할 수 있습니다.

## 연습문제: 별 3개, 표준 (listboxrep\_traverse)
%%%
tag := "Verif_hash-lab150"
number := false
%%%

```coq (links := 32)
Lemma listboxrep_traverse:
  ∀ p kp key count r, 
     cstring Ews key kp × 
     malloc_token Ews (tarray tschar (Zlength key + 1)) kp ×
     field_at Ews tcell [StructField _key] kp p ×
     field_at Ews tcell [StructField _count] (Vint (Int.repr count)) p ×
     spacer Ews (nested_field_offset tcell [StructField _count] + sizeof tuint)
                       (nested_field_offset tcell [StructField _next]) p ×
     malloc_token Ews tcell p ×
     data_at Ews (tptr tcell) p r 
   |-- 
     ALL dl: list (list byte × Z), 
       listboxrep dl (field_address tcell [StructField _next] p)
       −∗ listboxrep ((key, count) :: dl) r.
Proof.
  intros.
  simpl spacer.
 apply allp_right; intro dl.
 apply → wand_sepcon_adjoint.
```

아래 증명 도중 어느 시점에서 `data_at` `Ews` `tcell` `...` `p`를

```coq
  field_at Ews tcell [StructField _key] ... p
× field_at Ews tcell [StructField _count] ... p
× field_at Ews tcell [StructField _next] ... p].
```

로 펼치고 싶어질 것입니다. 이는 `unfold_data_at` `(pattern)`으로 할 수 있는데, 여기서 `pattern`은 펼치려는 SEP 논리곱 항을 가리키는 `(data_at` `_` `_` `_` `p)` 같은 것입니다.

그다음에는 `field_at_data_at`으로 재작성하고 싶을 것입니다...

```coq (links := 33)
Check (field_at_data_at Ews tcell [StructField _next]). (* =
  forall v p,
       field_at Ews tcell StructField _next v p =
       data_at Ews (nested_field_type tcell StructField _next) v
         (field_address tcell StructField _next p). *)
Eval simpl in (nested_field_type tcell [StructField _next]).
  (* = tptr (Tstruct _cell noattr) *)

(* 여기를 채우세요 *) Admitted.
☐
```

spacer가 emp와 동치인 32비트 구성에서는 listboxrep\_traverse를 특수화한 다음 버전이 유용합니다.

```coq (links := 34)
Lemma listboxrep_traverse32:
  ∀ p kp key count r, 
     Archi.ptr64 = false →
     cstring Ews key kp × 
     malloc_token Ews (tarray tschar (Zlength key + 1)) kp ×
     field_at Ews tcell [StructField _key] kp p ×
     field_at Ews tcell [StructField _count] (Vint (Int.repr count)) p ×
     malloc_token Ews tcell p ×
     data_at Ews (tptr tcell) p r 
   |-- 
     ALL dl: list (list byte × Z), 
       listboxrep dl (field_address tcell [StructField _next] p)
       −∗ listboxrep ((key, count) :: dl) r.
Proof.
intros.
inv H;  (* 64비트 모드라면 목표를 해결합니다 *)
(* 그렇지 않으면 32비트 모드입니다 *)
(eapply derives_trans; [ | apply (listboxrep_traverse p kp key count r)];
 unfold spacer; simpl; cancel).
Qed.
```

## 연습문제: 별 4개, 표준 (body\_incr\_list)
%%%
tag := "Verif_hash-lab151"
number := false
%%%

```coq (links := 35)
Lemma body_incr_list: semax_body Vprog Gprog f_incr_list incr_list_spec.
Proof.
```

이 증명은 "magic wand as frame"을 사용해 (연결 리스트) 자료 구조를 순회_하면서 갱신_합니다. 이 패턴은 자료 구조를 갱신하지 않았던 body\_get의 wand-as-frame 패턴보다 조금 더 복잡합니다. 여전히 "구멍이 있는 자료 구조"와 "구멍 속에 있는 것"을 사용하지만, 이제 "구멍이 있는 자료 구조"는 지금 구멍에 들어 있는 것이 아니라 _앞으로_ 구멍을 채울 것을 받아들일 수 있어야 합니다.

사용할 핵심 보조정리는 `wand_refl_cancel_right`, `wand_frame_elim'`, `wand_frame_ver`입니다. `wand_frame_ver`를 사용할 때는 `listboxrep_traverse`나 `listboxrep_traverse32`가 유용할 것입니다.

```coq
(* 여기를 채우세요 *) Admitted.
☐
```

# field\_compatible
%%%
tag := "Verif_hash-lab152"
file := "field-compatible"
number := false
%%%

구조체의 개별 필드나 배열의 개별 칸을 어떻게 가리키는지 이야기해 봅시다.

첫째, `data_at` `sh` `(Tstruct` `_` `_)`는 각 필드에 대한 개별 `field_at` 술어들의 논리곱과 동치입니다. (배열에 대해서도 비슷한 것이 성립합니다.)

```coq (links := 36)
Lemma example_split_struct:
 ∀ p (x y z: val), 
      data_at Ews tcell (x,(y,z)) p
   =   (field_at Ews tcell [StructField _key] x p
     × field_at Ews tcell [StructField _count] y p
     × spacer Ews (nested_field_offset tcell [StructField _count] + sizeof tuint)
                       (nested_field_offset tcell [StructField _next]) p
      × field_at Ews tcell [StructField _next] z p)%logic.
Proof.
intros.
unfold_data_at (data_at _ _ _ p).
unfold spacer; simpl; rewrite ?sepcon_emp. (* 이 줄은 32비트 모드에서 필요하고, 64비트 모드에서는 해가 없습니다 *)
rewrite !sepcon_assoc.
reflexivity.
Qed.
```

둘째, `field_at` `sh` `t` `gfs` `z` `p`는 `data_at` `sh` `(tptr` `t)` `z` `(field_address` `t` `gfs` `p)`와 동치입니다. 즉 `field_address`는 구조체의 시작 주소에서 그 구조체의 한 필드의 주소까지(배열의 원소에 대해서도 마찬가지로)의 오프셋을 바이트 단위로 기술하는 방법입니다.

```coq (links := 37)
Lemma example_field_at_data_at:
 ∀ p (z: val),
   field_at Ews tcell [StructField _next] z p =
   data_at Ews (tptr tcell) z 
    (field_address tcell [StructField _next] p).
Proof.
intros.
 rewrite field_at_data_at.
 reflexivity.
Qed.
```

`struct` `cell`의 `_next` 필드는 정수 필드 두 개 다음에 오는 세 번째 필드입니다. 이 필드들 사이에 패딩이 없다면(여기서는 그렇습니다) 구조체의 시작 주소에서 `_next` 필드의 시작 주소까지의 거리는 `2*sizeof(tint)`여야 합니다.

```coq (links := 38)
Lemma example_field_at_data_at':
 ∀ p (z: val),
   field_at Ews tcell [StructField _next] z p |--
   data_at Ews (tptr tcell) z 
    (offset_val (2 × sizeof size_t) p).
Proof.
intros.
 rewrite field_at_data_at.
 unfold field_address.
 if_tac; simpl; auto.
 cancel.
 entailer!.
 destruct H₀ as [H₀ _].
 contradiction H₀.
Qed.
```

하지만 그 역은 성립하지 않습니다.

```coq (links := 39)
Lemma example_field_at_data_at'':
 ∀ p (z: val),
   data_at Ews (tptr tcell) z 
    (offset_val (2 × sizeof size_t) p)
 |-- field_at Ews tcell [StructField _next] z p.
Proof.
 intros.
 rewrite field_at_data_at.
 simpl.
 unfold field_address.
 rewrite if_true.
 simpl.
 cancel.
 (* 증명할 수 없습니다! *)
Abort.
```

하지만 전제를 하나 더 가정하면 이것을 증명할 수 있습니다.

```coq (links := 40)
Lemma example_field_at_data_at''':
 ∀ p (z: val),
  field_compatible tcell [StructField _next] p →
   data_at Ews (tptr tcell) z 
    (offset_val (2 × sizeof size_t) p)
 |-- field_at Ews tcell [StructField _next] z p.
Proof.
 intros.
 rewrite field_at_data_at.
 simpl.
 unfold field_address.
 rewrite if_true by assumption.
 simpl.
 cancel.
Qed.
```

왜 그럴까요? 답은 `field_address`의 정의에 있습니다.

```coq
Print field_address. (* =
   fun {cs : compspecs} (t : type) (gfs : list gfield) (p : val) =>
    if field_compatible_dec t gfs p
    then offset_val (nested_field_offset t gfs) p
    else Vundef *)
```

이 정의는 `field_compatible` `t` `gfs` `p`이면 필드의 주소가 (예를 들어) `offset_val` `(2` `×` `sizeof` `tint)` `p`이지만, `¬` `field_compatible` `t` `gfs` `p`이면 주소가 `Vundef`라는 뜻입니다. 즉 `field_address` `t` `gfs` `p`는 주소 `p`가 `t` 및 `gfs`와 호환될 때에만 정의됩니다. 그러면 `field_compatible`은 무엇일까요?

`p`를 주소, `t`를 C 언어의 타입이라고 합시다. `t` 타입의 객체를 주소 `p`에 두는 것이 적법한지 물을 수 있습니다. 항상 그렇지는 않습니다! 다음 조건이 모두 필요합니다.

* `isptr` `p`: `p`는 정수나 미정의 값이 아니라 포인터 값(Vptr)이어야 합니다.

* `complete_legal_cosu_type` `t` `=` `true`: `t`는 완전한 타입이어야 합니다. 예를 들어 `typedef` `struct` `foo` `×t`라면 `struct` `foo`의 정의가 있어야 합니다.

* `size_compatible` `t` `p`: 가능한 최대 주소 전에 적어도 `sizeof` `t` 바이트가 있어야 합니다.

* `align_compatible` `t` `p`: `t` 타입의 각 하위 필드가 그 하위 필드의 데이터 타입이 요구하는 대로 적절히 정렬되도록, p는 필요에 따라 2, 4, 또는 8의 적절한 배수여야 합니다.

* `legal_nested_field` `t` `gfs`: "필드 경로 `gfs`를 가진 `t` 타입의 객체를 주소 `p`에 두는 것이 적법한가?"라고 묻는다면, `gfs`가 `t` 타입에서 가능한 필드 경로라는 것도 알아야 합니다. 예를 들어 `StructField` `_count`는 `tcell` 타입에서 가능한 필드 경로이지만 `StructField` `_s`는 그렇지 않습니다. 그런 필드가 없기 때문입니다.

  `t,` `p,` `gfs`의 이 모든 성질을 술어 `field_compatible` 하나에 담습니다.

```coq
Print field_compatible. (* =
  fun {cs : compspecs} (t : type) (gfs : list gfield) (p : val) =>
  isptr p /\
  complete_legal_cosu_type t = true /\
  size_compatible t p /\
  align_compatible t p /\
  legal_nested_field t gfs  *)
```

`_count`는 `struct` `cell`의 필드입니다.

```coq (links := 41)
Goal (legal_nested_field tcell [StructField _count]).
compute; auto 10.
Qed.
```

`_s`는 `struct` `cell`의 필드가 아닙니다.

```coq (links := 42)
Goal (~ legal_nested_field tcell [StructField _s]).
compute. intuition congruence.
Qed.
```

0은 `struct` `cell` `×a[109]`의 적법한 첨자입니다.

```coq (links := 43)
Goal (legal_nested_field (tarray (tptr tcell) 109) [ArraySubsc 0]).
compute. intuition congruence.
Qed.
```

108은 `struct` `cell` `×a[109]`의 적법한 첨자입니다.

```coq (links := 44)
Goal (legal_nested_field (tarray (tptr tcell) 109) [ArraySubsc 108]).
compute. intuition congruence.
Qed.
```

109는 `struct` `cell` `×a[109]`의 적법한 첨자가 아닙니다.

```coq (links := 45)
Goal (~ legal_nested_field (tarray (tptr tcell) 109) [ArraySubsc 109]).
compute. intuition congruence.
Qed.
```

C 언어에서는 때때로 배열의 _바로 끝_을 가리키는 포인터가 필요합니다. 즉 `struct` `cell` `×a[109]`가 주어졌을 때 포인터 값 `&a[109]` 를 원하는 경우입니다. 배열의 이 칸은 존재하지 않지만 이것은 적법합니다.

이를 위해 "바로 끝"을 허용하는 `legal_nested_field`의 변형이 필요합니다.

```coq
Check legal_nested_field0. (* : type -> list gfield -> Prop *)
```

108은 `struct` `cell` `×a[109]`의 주소를 취할 수 있는 첨자입니다.

```coq (links := 46)
Goal (legal_nested_field0 (tarray (tptr tcell) 109) [ArraySubsc 108]).
compute. intuition congruence.
Qed.
```

109는 `struct` `cell` `×a[109]`의 주소를 취할 수 있는 첨자입니다.

```coq (links := 47)
Goal (legal_nested_field0 (tarray (tptr tcell) 109) [ArraySubsc 109]).
compute. intuition congruence.
Qed.
```

110은 `struct` `cell` `×a[109]`의 주소를 취할 수 있는 첨자가 아닙니다.

```coq (links := 48)
Goal (~ legal_nested_field (tarray (tptr tcell) 109) [ArraySubsc 110]).
compute. intuition congruence.
Qed.
```

다음 두 개념,

* `legal_nested_field`(읽고 쓸 수 있는 필드)와

* `legal_nested_field0`(주소를 취할 수 있는 필드)에

바탕을 두고, 각각 `field_compatible`과 `field_compatible0`이 있습니다.

```coq
Print field_compatible0. (* =
  fun {cs : compspecs} (t : type) (gfs : list gfield) (p : val) =>
  isptr p /\
  complete_legal_cosu_type t = true /\
  size_compatible t p /\
  align_compatible t p /\
  legal_nested_field0 t gfs  *)
```

## field\_compatible은 어디서 오는가
%%%
tag := "Verif_hash-lab153"
number := false
%%%

이 보조정리를 다시 봅시다.

```coq (links := 49)
Check example_field_at_data_at'''. (* : forall p (z: val),
  field_compatible tcell StructField _next p ->
   data_at Ews (tptr tcell) z
    (offset_val (2 * sizeof tint) p)
 |-- field_at Ews tcell StructField _next z p. *)
```

이 보조정리는 `field_compatible...`이 줄 위에 있으면 적용할 수 있습니다. 그 가설을 어떻게 줄 위로 가져올 수 있을까요? `entailer`나 `entailer!`가 왼쪽 SEP 절의 `data_at`나 `field_at` 사실에서 이를 유도해 자동으로 넣어 주는 경우가 많습니다.

# `incr` 함수의 증명
%%%
tag := "Verif_hash-lab154"
file := "Proof-of-the-incr-function"
number := false
%%%

```
  void incr_list (struct cell **r0, char *s);

  void incr (struct hashtable *table, char *s) {
    unsigned int h = hash(s);
    unsigned int b = h % N;
    incr_list (& table->buckets[b], s);
  }
```

여기서 어려운 부분은 함수 인자 `&` `table→buckets[b]` 입니다. `incr_list` 함수의 사전 조건은 셀을 가리키는 포인터를 가리키는 포인터 하나만 요구하는데, 우리에게는 셀을 가리키는 포인터 109개로 이루어진 배열 전체가 있습니다.

우리는 원소 109개짜리 배열인 필드 하나를 담은 구조체를 가리키는 포인터 `table`에서 시작합니다. `incr_list`를 호출하려면 이것을 두 개의 별도 자료 구조로 쪼개야 합니다.

* `table→buckets+b`에 있는 원소 하나짜리 배열

* 나머지 자료 구조 전부. 여기에는 (있다면) `struct` `hashtable`의 다른 필드들과 배열의 원소 `0..b-1` 및 `b+1..108`이 포함됩니다.

`wand_slice_array` 보조정리로 이렇게 할 수 있습니다.

```coq
Check wand_slice_array.
(*  : forall (lo hi n : Z) (t : type) (sh : Share.t)
             (al : list (reptype t)) (p : val),
       0 <= lo <= hi ->
       hi <= n ->
       Zlength al = n ->
       data_at sh (tarray t n) al p =
       !! field_compatible (tarray t n)  p &&
       data_at sh (tarray t (hi - lo)) (sublist lo hi al)
         (field_address0 (tarray t n) ArraySubsc lo p) *
       array_with_hole sh t lo hi n al p.
*)
```

여기서 (array\_with\_hole sh t lo hi n al p)의 뜻은 다음과 같습니다.

```coq
Print array_with_hole.
(*  : !! field_compatible (tarray t n)  p &&
      (ALL cl : list (reptype t) ,
         data_at sh (tarray t (hi - lo)) cl
           (field_address0 (tarray t n) ArraySubsc lo p) −∗
         data_at sh (tarray t n)
           (sublist 0 lo al' ++ cl ++ sublist hi n al') p)
*)
```

이것은 `data_at` `sh` `(tarray` `t` `n)` `al` `p`를 다음 두 조각으로 쪼갤 수 있다는 뜻입니다.

* 1\. 인덱스 `lo`부터 인덱스 `hi-1`까지의 조각

* 2\. 그 밖의 모든 것

`body_incr` 증명의 뒷부분에서는 함수 인자 `&` `(table→buckets[b])` 를 다뤄야 하는데, 이때 변수 `_b`의 값은 `h`입니다. CompCert는 이것을 `table` `+` `(sizeof` `int)*h`로 계산합니다. 즉

```coq
offset_val (sizeof (tptr tcell) × h) table
```

입니다. 하지만 우리는 이것을 `[` `field_address0` `(tarray` `(tptr` `tcell)` `N)` `[ArraySubsc` `h]` `(field_address` `thashtable` `[StructField` `_buckets]` `table).` `]`로 표현하고 싶습니다. 앞의 `field_compatible` 절에서 논의했듯이, field\_address를 증명하려면 주소 `table`이 `thashtable`과 필드 호환된다는 것과 주소 `table→buckets`가 `ArraySubsc` `h` 필드와 필드 호환된다는 것을 알아야 합니다. 이 모든 것은 다음 보조정리에서 증명됩니다.

```coq (links := 50)
Lemma body_incr_field_address_lemma:
  ∀ (table: val) (h : Z),
  0 ≤ h < N →
  field_compatible (tarray (tptr tcell) N) []
    (field_address thashtable [StructField _buckets] table) →
  field_compatible (tptr tcell) []
    (field_address0 (tarray (tptr tcell) N) 
       [ArraySubsc h]
       (field_address thashtable [StructField _buckets] table)) →
  offset_val (sizeof (tptr tcell) × h) table =
  field_address0 (tarray (tptr tcell) N) [ArraySubsc h]
    (field_address thashtable [StructField _buckets] table).
Proof.
  intros.
```

이 힌트 데이터베이스 덕분에 `auto` `with` `field_compatible`이 줄 위의 `field_compatible` 사실들을 활용할 수 있습니다.

```coq
  rewrite field_address0_offset by auto with field_compatible.
  rewrite field_address_offset by auto with field_compatible.
  autorewrite with norm. auto.
Qed.
```

힌트: 이 보조정리와 그 증명 방식을 살펴보고, 그것이 무엇을 뜻하는지 생각해 보세요.

```coq (links := 51)
Lemma data_at_thashtable_tarray:
 ∀ al table,
    data_at Ews thashtable al table
    |-- data_at Ews (tarray (tptr tcell) N) al
           (field_address thashtable [StructField _buckets] table).
Proof.
intros.
unfold_data_at (data_at _ _ _ table).
rewrite field_at_data_at.
simpl.
apply derives_refl.
Qed.
```

## 연습문제: 별 4개, 표준 (body\_incr)
%%%
tag := "Verif_hash-lab155"
number := false
%%%

```coq (links := 52)
Lemma body_incr: semax_body Vprog Gprog f_incr incr_spec.
Proof.
start_function.
rename p into table.
rename H into Hmax.
assert_PROP (isptr table) as Htable by entailer!.
```

다음 두 줄은 보통의 Verifiable C 증명에는 들어가지 않는 것으로, 더 큰 증명을 진행하도록 여러분을 안내하려고 여기에 넣었을 뿐입니다.

```coq (links := 53)
subst MORE_COMMANDS; unfold abbreviate; match goal with ⊢ semax _ _ (Ssequence ?c₁ (Ssequence ?c₂ ?c₃)) _ ⇒ apply (semax_unfold_seq (Ssequence (Ssequence c₁ c₂) c₃)); [ reflexivity | ] end.
pose (j := EX cts: list (list (list byte × Z) × val), PROP (contents = map fst cts; 0 ≤ hashfun sigma mod N < N; Zlength cts = N) LOCAL (temp _b (Vint (Int.repr (hashfun sigma mod N))); temp _h (Vint (Int.repr (hashfun sigma))); temp _table table; temp _s s; gvars gv) SEP (cstring Ews sigma s; malloc_token Ews thashtable table; data_at Ews (tarray (tptr tcell) N) (map snd cts) (field_address thashtable [StructField _buckets] table); iter_sepcon (uncurry listrep) cts; mem_mgr gv)); apply semax_seq' with j; subst j; abbreviate_semax.
{
 (* 여기를 채우세요 *) admit.
 }

Intros cts.
subst contents.
unfold hashtable_get in Hmax.
rewrite Zlength_map, H₁ in Hmax.
set (h := hashfun sigma mod N) in ×.
erewrite (wand_slice_array h (h+1) N _ (tptr tcell))
  by first [rep_lia | list_solve ].
```

증명의 나머지 부분에 유용한 보조정리는 다음과 같습니다: `sublist_len_1`, `sublist_same`, `sublist_map`, `data_at_singleton_array_eq`, `iter_sepcon_split3`, `iter_sepcon_app`, `sublist_split`, `field_at_data_at`, `wand_slice_array_tptr_tcell`

```coq
(* 여기를 채우세요 *) Admitted.
☐
```

```coq
(* 2026-08-24 10:27 *)
```
