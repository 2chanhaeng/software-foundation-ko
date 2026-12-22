import VersoManual
import SFVerso
import VC.Spec_stdlib.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Spec\\_stdlib: 외부 함수 malloc, free, exit의 명세" =>
%%%
tag := "Spec_stdlib"
file := "Spec_stdlib"
number := false
%%%

# 추상 술어 정의
%%%
tag := "Spec_stdlib-lab178"
file := "Abstract-Predicate-Definition"
number := false
%%%

```coq (links := 1)
Require VC.Preface. (* VST 버전이 맞는지 확인 *)
Require Import VST.floyd.proofauto.
Require Import VC.stdlib.
```

이 권의 처음 몇 장({ref "Verif_stack"}[Verif\_stack], {ref "Verif_triang"}[Verif\_triang] 등)에서는 파일 하나에 모든 것이 들어 있는 C 프로그램을 다루었고, 다음과 같은 타입의 `malloc_token`을 사용했습니다.

```coq
Require VST.floyd.library. (* 다음 줄을 위해서만 필요함 *)
About VST.floyd.library.malloc_token.
(*  library.malloc_token : compspecs -> share -> type -> val -> mpred
    Arguments library.malloc_token {cs}     *)
```

즉 `malloc_token`은 compspecs를 암묵적 인자로 받으며, `type` 인자를 어떻게 해석할지는 이 compspecs에 달려 있습니다. 기본적으로 `malloc_token`은 malloc으로 할당한 레코드가 몇 바이트인지 알아야 하므로, 타입을 해석하려면 compspecs가 필요합니다. 그런데 이제 우리는 _모듈화된_ C 프로그래밍을 하고 있고, 여기서는 .c 파일마다 자기만의 구조체 타입과 공용체 타입, 즉 자기만의 compspecs를 가질 수 있습니다. compspecs를 매개변수로 받는 지금의 `malloc_token`으로는 모든 모듈이 같은 compspecs를 가진다고 가정할 수 없습니다. 모듈화된 프로그래밍을 위해, 객체의 _크기_(`Z` 타입)에만 의존하는 더 원시적인 형태인 `malloc_token_sz`에서 출발하겠습니다. compspecs는 필요 없습니다. 이 파일의 뒷부분에서는 타입 기반의 `malloc_token`을 각 모듈 _안에서_ 되살리는 방법을 보여 줍니다.

메모리 관리자 APD에는 추상 술어 `mem_mgr`, `malloc_token` 두 개가 있습니다. `mem_mgr` 술어는 메모리 관리자의 가용 리스트(free list) 상태를 나타냅니다. 즉 `free(p)`를 호출하면 주소 p에 있는 메모리 블록이 가용 리스트(또는 다른 어떤 자료 구조)에 다시 추가되고, `malloc(n)`을 호출하면 가용 리스트에서 블록 하나를 가져온다고 상상해 볼 수 있습니다. 가용 리스트의 내부 표현은 이 모듈(`stdlib`)만 아는 비공개 정보이므로, 이 술어는 추상 술어입니다.

```coq (links := 2)
Record MallocFreeAPD := {
   mem_mgr: globals → mpred;
   malloc_token_sz: share → Z → val → mpred;
   malloc_token_sz_valid_pointer: ∀ sh sz p, 
      sz ≤ 0 → malloc_token_sz sh sz p |-- valid_pointer p;
   malloc_token_sz_local_facts:  ∀ sh sz p, 
      malloc_token_sz sh sz p |-- !! malloc_compatible sz p
}.

#[export] Hint Resolve malloc_token_sz_valid_pointer : valid_pointer.
#[export] Hint Resolve malloc_token_sz_local_facts : saturate_local.
```

# 추상 명세 인터페이스
%%%
tag := "Spec_stdlib-lab179"
file := "Abstract-Specification-Interface"
number := false
%%%

늘 하던 대로, 인터페이스를 APD로 매개변수화하기 위해 Section을 만듭니다.

```coq (links := 3)
Section MallocFreeASI.
Variable M:MallocFreeAPD.
```

`malloc`의 명세에도 앞에서 `malloc_token`에 대해 이야기한 것과 같은 `compspecs` 문제가 있습니다. 즉 ASI는 특정 모듈의 구조체/공용체 선언과 무관해야 합니다. 그래서 타입 기반이 아니라 크기 기반 명세인 `malloc_spec_sz`를 정의하겠습니다.

```coq (links := 4)
Definition malloc_spec_sz :=
 DECLARE _malloc
   WITH n:Z, gv: globals
   PRE [ size_t ]
       PROP (0 ≤ n ≤ Ptrofs.max_unsigned)
       PARAMS (Vptrofs (Ptrofs.repr n)) GLOBALS (gv)
       SEP (mem_mgr M gv)
    POST [ tptr tvoid ] EX p:_,
       PROP ()
       LOCAL (temp ret_temp p)
       SEP (mem_mgr M gv;
             if eq_dec p nullval then emp
            else (malloc_token_sz M Ews n p × memory_block Ews n p)).

Definition free_spec_sz :=
 DECLARE _free
   WITH n:Z, p:val, gv: globals
   PRE [ tptr tvoid ]
       PROP ()
       PARAMS (p) GLOBALS (gv)
       SEP (mem_mgr M gv;
              if eq_dec p nullval then emp
              else (malloc_token_sz M Ews n p × memory_block Ews n p))
    POST [ Tvoid ]
       PROP ()
       LOCAL ()
       SEP (mem_mgr M gv).
```

물론 `exit` 시스템 호출은 사실 malloc/free 라이브러리에 속하지 않지만, 그 명세를 넣어 두기에 이곳이 편리합니다.

```coq (links := 5)
Definition exit_spec :=
 DECLARE _exit
 WITH i: Z
 PRE [tint]
   PROP () PARAMS (Vint (Int.repr i)) GLOBALS () SEP()
 POST [ tvoid ]
   PROP(False) LOCAL() SEP().
```

이제 ASI를 구성할 수 있습니다. (늘 그렇듯이) ASI는 (APD로 매개변수화된) funspec들의 리스트일 뿐입니다.

```coq (links := 6)
Definition MallocFreeASI:funspecs := [ malloc_spec_sz; free_spec_sz; exit_spec].

End MallocFreeASI.
```

# malloc과 free의 타입 기반 명세
%%%
tag := "Spec_stdlib-lab180"
file := "Type-based-specification-of-malloc-and-free"
number := false
%%%

물론 사용자 입장에서는 사후 조건에 올바른 타입의 `data_at_`이 들어 있는 malloc funspec을 쓰는 편이 훨씬 쉽습니다. 그래서 여기서는 compspecs와 타입을 사용하는 `malloc_token`과 `malloc_spec`을 대안으로 정의하겠습니다.

```coq (links := 7)
Definition malloc_token {cs: compspecs} (M:MallocFreeAPD) sh t v := 
   !! field_compatible t [] v && 
   malloc_token_sz M sh (sizeof t) v.

Lemma malloc_token_valid_pointer: ∀ {cs: compspecs} M sh t p, 
      sizeof t ≤ 0 → malloc_token M sh t p |-- valid_pointer p.
Proof. intros. unfold malloc_token.
 apply andp_left2. apply malloc_token_sz_valid_pointer; auto.
Qed.

Ltac malloc_token_data_at_valid_pointer :=
  (* t의 크기를 모르더라도
      (malloc_token sh t p * ... * data_at_ sh t p)로부터 valid pointer를 증명할 수 있음  *)
  match goal with ⊢ ?A |-- valid_pointer ?p ⇒
   match A with
   | context [malloc_token _ _ ?t p] ⇒
         try (assert (sizeof t ≤ 0)
          by (simpl sizeof in *; rep_lia); fail 1);
         try (assert (sizeof t > 0)
          by (simpl sizeof in *; rep_lia); fail 1);
         destruct (zlt 0 (sizeof t));
         auto with valid_pointer
   | context [malloc_token_sz _ _ ?n p] ⇒
         try (assert (n ≤ 0) by rep_lia; fail 1);
         try (assert (n > 0) by rep_lia; fail 1);
         destruct (zlt 0 n);
         auto with valid_pointer
   end
 end.

#[export] Hint Extern 1 (malloc_token _ _ _ _ |-- valid_pointer _) ⇒
  (simple apply malloc_token_valid_pointer; data_at_valid_aux) : valid_pointer.
#[export] Hint Extern 4 (_ |-- valid_pointer _) ⇒ malloc_token_data_at_valid_pointer : valid_pointer.

Lemma malloc_token_local_facts:  ∀ {cs: compspecs} M sh t p,
      malloc_token M sh t p |-- !! (field_compatible t [] p ∧ malloc_compatible (sizeof t) p).
Proof. intros.
 unfold malloc_token.
 normalize. rewrite prop_and.
 apply andp_right. apply prop_right; auto.
 apply malloc_token_sz_local_facts.
Qed.
#[export] Hint Resolve malloc_token_local_facts : saturate_local.

Definition malloc_spec (M:MallocFreeAPD) {cs: compspecs} (t: type) :=
 DECLARE _malloc
   WITH gv: globals
   PRE [ size_t ]
       PROP (0 ≤ sizeof t ≤ Ptrofs.max_unsigned;
                complete_legal_cosu_type t = true;
                natural_aligned natural_alignment t = true)
       PARAMS (Vptrofs (Ptrofs.repr (sizeof t))) GLOBALS (gv)
       SEP (mem_mgr M gv)
    POST [ tptr tvoid ] EX p:_,
       PROP ()
       LOCAL (temp ret_temp p)
       SEP (mem_mgr M gv;
             if eq_dec p nullval then emp
            else (malloc_token M Ews t p × data_at_ Ews t p)).

Definition free_spec (M:MallocFreeAPD)  {cs: compspecs} (t: type) :=
 DECLARE _free
   WITH p: val, gv: globals
   PRE [ tptr tvoid ]
       PROP ()
       PARAMS (p) GLOBALS (gv)
       SEP (mem_mgr M gv;
              if eq_dec p nullval then emp
              else (malloc_token M Ews t p × data_at_ Ews t p))
    POST [ Tvoid ]
       PROP ()
       LOCAL ()
       SEP (mem_mgr M gv).
```

## 타입 기반 `malloc_spec` 사용법
%%%
tag := "Spec_stdlib-lab181"
number := false
%%%

`malloc_spec_sz`와 `malloc_spec`은 둘 다 같은 malloc 함수의 명세이므로, 어떤 프로그램(.c 파일)이든 둘 중 어느 명세로도 검증할 수 있습니다. 하지만 ASI가 제공하는 것은 `malloc_spec_sz`이므로, 클라이언트를 검증할 때 `malloc_spec`을 사용하려면 (선택 사항인) `funspec_sub` 인자를 넘겨서 `forward_call`을 해야 합니다.

여기서는 (어떤 compspecs에 대해서든) `malloc_spec_sz`가 `malloc_spec`을 함의함을 증명합니다.

```coq (links := 8)
Lemma malloc_spec_sub:
 ∀  (M:MallocFreeAPD) {cs: compspecs} (t: type), 
   funspec_sub (snd (malloc_spec_sz M)) (snd (malloc_spec M t)).
Proof.
  do_funspec_sub. rename w into gv. clear H.
  Exists (sizeof t, gv) emp. simpl; entailer!.
  intros tau ? ?. Exists (eval_id ret_temp tau).
  entailer!.
  if_tac; auto.
  unfold malloc_token.
  assert_PROP (field_compatible t [] (eval_id ret_temp tau)).
  { entailer!.
    apply malloc_compatible_field_compatible; auto. }
  entailer!.
  rewrite memory_block_data_at_; auto.
Qed.

Lemma free_spec_sub:
 ∀ (M:MallocFreeAPD) {cs: compspecs} (t: type), 
   funspec_sub (snd (free_spec_sz M)) (snd (free_spec M t)).
Proof.
  do_funspec_sub. destruct w as [p gv]. clear H.
  Exists (sizeof t, p, gv) emp. simpl; entailer!.
  if_tac; trivial.
  sep_apply data_at__memory_block_cancel.
  unfold malloc_token; entailer!.
Qed.
```

이제 `malloc_spec`을 사용하는 패턴은 {ref "VSU_stack"}[VSU\_stack]에 나오는 것처럼 다음과 같습니다.

`forward_call` `(malloc_spec_sub` `M` `t)` `gv`

`forward_call` `(free_spec_sub` `M` `(Tstruct` `_cons` `noattr))` `(q,` `gv)`

동작 방식은 이렇습니다. `t`(또는 예를 들어 `Tstruct` `_cons` `noattr`)는 클라이언트가 고른 아무 타입이며, 클라이언트 자신의 compspecs로 해석됩니다. `forward_call`은 가져온 ASI들에서(즉 Gprog에서) `malloc`을 조회하여 그 명세로 `malloc_spec_sz`를 찾습니다. 그런 다음 `funspec_sub` 증명을 사용해 이 명세를 `malloc_spec` `M` `{cs}` `t`로 맞추는데, 이때 `cs` 인자는 원하는 대로 _클라이언트의_ compspecs로 인스턴스화됩니다.

`free`도 마찬가지입니다.

## 다음 장: {ref "VSU_stack"}[VSU\_stack]
%%%
tag := "Spec_stdlib-lab182"
number := false
%%%

```coq
(* 2026-08-24 10:27 *)
```
