import VersoManual
import SFVerso
import VC.Hashfun.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Hashfun: 해시 테이블의 함수형 모델" =>
%%%
tag := "Hashfun"
file := "Hashfun"
number := false
%%%

이 C 프로그램 `hash.c`는 외부 체이닝(external chaining) 방식의 해시 테이블을 구현합니다. 해시 테이블에 대한 소개는 [https://www.cs.princeton.edu/~appel/HashTables.pdf](https://www.cs.princeton.edu/~appel/HashTables.pdf)를 참고하세요.

```
    /* 먼저, 표준 라이브러리 함수 몇 개를 가져옵니다 */
    #include <stddef.h>
    extern void * malloc (size_t n);
    extern void exit(int n);
    extern size_t strlen(const char *str);
    extern char *strcpy(char *dest, const char *src);
    extern int strcmp(const char *str1, const char *str2);

    /* 문자열을 정수로 바꾸는 함수 */
    unsigned int hash (char *s) {
      unsigned int n=0;
      unsigned int i=0;
      int c=s[i];
      while (c) {
        n = n*65599u+(unsigned)c;
        i++;
        c=s[i];
      }
      return n;
    }

    /* 각 "버킷"은 다음 셀들로 이루어진 연결 리스트입니다: */
    struct cell {
      char *key;
      unsigned int count;
      struct cell *next;
    };

    /* 해시 테이블의 버킷 개수 */
    enum {N = 109};

    /* 해시 테이블은 버킷의 배열입니다 */
    struct hashtable {
      struct cell *buckets[N];
    };

    /* 먼저 문자열의 새 사본을 담을 공간을 malloc으로 확보한 뒤, 문자열을 복사합니다. */
    char *copy_string (char *s) {
      int i,n = strlen(s)+1;
      char *p = malloc(n);
      if (!p) exit(1);
      strcpy(p,s);
      return p;
    }

    /* 빈 테이블을 만듭니다 */
    struct hashtable *new_table (void) {
      int i;
      struct hashtable *p =
           (struct hashtable * )malloc(sizeof(struct hashtable));
      if (!p) exit(1);
      for (i=0; i<N; i++) p->buckets[i]=NULL;
      return p;
    }

    /* 새 연결 리스트 셀을 할당하고 초기화합니다 */
    struct cell *new_cell (char *key, int count, struct cell *next) {
      struct cell *p = (struct cell * )malloc(sizeof(struct cell));
      if (!p) exit(1);
      p->key = copy_string(key);
      p->count = count;
      p->next = next;
      return p;
    }

    /* 해시 테이블에서 문자열을 조회해 그 출현 횟수를 얻습니다 */
    unsigned int get (struct hashtable *table, char *s) {
      unsigned int h = hash(s);
      unsigned int b = h % N;
      struct cell *p = table->buckets[b];
      while (p) {
        if (strcmp(p->key, s)==0)
          return p->count;
        p=p->next;
      }
      return 0;
    }

    /* 버킷 *r0 안에서 문자열 s의 출현 횟수를 1 증가시킵니다 */
    void incr_list (struct cell **r0, char *s) {
      struct cell *p, **r;
      for(r=r0; ; r=&p->next) {
        p = *r;
        if (!p) {
          *r = new_cell(s,1,NULL);
          return;
        }
        if (strcmp(p->key, s)==0) {
          p->count++;
          return;
        }
      }
    }

    /* 해시 테이블 전체에서 문자열 s의 출현 횟수를 1 증가시킵니다 */
    void incr (struct hashtable *table, char *s) {
      unsigned int h = hash(s);
      unsigned int b = h % N;
      incr_list (& table->buckets[b], s);
    }
```

# 함수형 모델
%%%
tag := "Hashfun-lab118"
file := "A-functional-model"
number := false
%%%

C 프로그램이 올바름을 증명하기 전에, 먼저 그 동작을 최대한 가깝게 모델링하는 함수형 프로그램을 작성합니다. 이 함수형 프로그램은 C 프로그램처럼 접근 한 번에 (평균) 상수 시간이 걸리지는 않습니다. C 프로그램은 배열 첨자 접근을 상수 시간에 할 수 있지만, 리스트의 n번째 원소를 얻는 데에는 선형 시간이 걸리기 때문입니다. 하지만 함수형 프로그램의 실행 시간은 걱정하지 않습니다. 이 프로그램은 C 프로그램의 명세를 기술하기 위한 모델 역할만 하면 됩니다.

```coq (links := 1)
Require Import VST.floyd.functional_base.

#[export] Instance EqDec_string: EqDec (list byte) := list_eq_dec Byte.eq_dec.

Fixpoint hashfun_aux (h: Z) (s: list byte) : Z :=
 match s with
 | nil ⇒ h
 | c :: s' ⇒
      hashfun_aux ((h × 65599 + Byte.signed c) mod Int.modulus) s'
end.

Definition hashfun (s: list byte) := hashfun_aux 0 s.

Definition hashtable_contents := list (list (list byte × Z)).

Definition N := 109.
Lemma N_eq : N = 109.
Proof. reflexivity. Qed.
#[export] Hint Rewrite N_eq : rep_lia.
Global Opaque N.

Definition empty_table : hashtable_contents :=
  Zrepeat nil N.

Fixpoint list_get (s: list byte) (al: list (list byte × Z)) : Z :=
  match al with
 | (k,i) :: al' ⇒ if eq_dec s k then i else list_get s al'
 | nil ⇒ 0
 end.

Fixpoint list_incr (s: list byte) (al: list (list byte × Z))
              :  list (list byte × Z) :=
  match al with
 | (k,i) :: al' ⇒ if eq_dec s k 
                      then (k, i +1)::al'
                      else (k,i)::list_incr s al'
 | nil ⇒ (s, 1)::nil
 end.

Definition hashtable_get  (s: list byte) (contents: hashtable_contents) : Z :=
  list_get s (Znth (hashfun s mod (Zlength contents)) contents).

Definition hashtable_incr (s: list byte) (contents: hashtable_contents)
                      : hashtable_contents :=
  let h := hashfun s mod (Zlength contents)
  in let al := Znth h contents
  in upd_Znth h contents (list_incr s al).
```

## 연습문제: 별 2개, 표준 (hashfun\_inrange)
%%%
tag := "Hashfun-lab119"
number := false
%%%

```coq (links := 2)
Lemma hashfun_inrange: ∀ s, 0 ≤ hashfun s ≤ Int.max_unsigned.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준 (hashfun\_get\_unfold)
%%%
tag := "Hashfun-lab120"
number := false
%%%

```coq (links := 3)
Lemma hashtable_get_unfold:
 ∀ sigma (cts: list (list (list byte × Z) × val)),
 hashtable_get sigma (map fst cts) =
  list_get sigma (Znth (hashfun sigma mod (Zlength cts)) (map fst cts)).
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (Zlength\_hashtable\_incr)
%%%
tag := "Hashfun-lab121"
number := false
%%%

```coq (links := 4)
Lemma Zlength_hashtable_incr:
 ∀ sigma cts, 
      0 < Zlength cts → 
      Zlength (hashtable_incr sigma cts) = Zlength cts.
Proof.
(* 여기를 채우세요 *) Admitted.
#[export] Hint Rewrite Zlength_hashtable_incr using list_solve : sublist.
☐
```

## 연습문제: 별 3개, 표준 (hashfun\_snoc)
%%%
tag := "Hashfun-lab122"
number := false
%%%

```coq (links := 5)
Lemma Int_repr_eq_mod:
   ∀ a,  Int.repr (a mod Int.modulus) = Int.repr a.
Proof.
Print Int.eqm. (* 이 보조정리를 증명하는 방법에 대한 힌트입니다 *)
Search Int.eqm. (* 이 보조정리를 증명하는 방법에 대한 힌트입니다 *)
(* 여기를 채우세요 *) Admitted.
```

`hashfun_aux_snoc`의 증명에서 `Int_repr_eq_mod`를 사용하세요.

```coq (links := 6)
Lemma hashfun_aux_snoc:
  ∀ sigma h lo i,
    0 ≤ lo →
    lo ≤ i < Zlength sigma →
  Int.repr (hashfun_aux h (sublist lo (i + 1) sigma)) =
  Int.repr (hashfun_aux h (sublist lo i sigma) × 65599
                                  + Byte.signed (Znth i sigma)).
Proof.
(* 여기를 채우세요 *) Admitted.

Lemma hashfun_snoc:
  ∀ sigma i,
    0 ≤ i < Zlength sigma →
  Int.repr (hashfun (sublist 0 (i + 1) sigma)) =
  Int.repr (hashfun (sublist 0 i sigma) × 65599 + Byte.signed (Znth i sigma)).
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

# 함수형 모델의 고수준 명세 만족
%%%
tag := "Hashfun-lab123"
file := "Functional-model-satisfies-the-high-level-specification"
number := false
%%%

해시 테이블의 목적은 키에서 값으로 가는 유한 매핑(유한 함수)을 구현하는 것입니다. 우리는 함수형 모델(`empty_table,` `hashtable_get,` `hashtable_incr`)이 유한 함수라는 추상 데이터 타입의 적절한 연산들을 올바르게 구현한다고 주장합니다.

이 진술은 모듈 타입을 정의하여 형식화합니다.

```coq (links := 7)
Module Type COUNT_TABLE.
 Parameter table: Type.
 Parameter key : Type.
 Parameter empty: table.
 Parameter get: key → table → Z.
 Parameter incr: key → table → table.
 Axiom gempty: ∀ k,   (* get-empty *)
       get k empty = 0.
 Axiom gss: ∀ k t,      (* get-set-same *)
      get k (incr k t) = 1+(get k t).
 Axiom gso: ∀ j k t,    (* get-set-other *)
      j ≠ k → get j (incr k t) = get j t.
End COUNT_TABLE.
```

이 정의의 뜻은 다음과 같습니다. 이 `Module` `Type`을 만족하는 어떤 `Module`에든 개수 테이블의 타입 `table`, 그리고 공리 `gempty`, `gss`, `gso`를 만족하는 연산자 `empty`, `get`, `set`이 있습니다.

## COUNT\_TABLE의 "참조" 구현
%%%
tag := "Hashfun-lab124"
number := false
%%%

### 연습문제: 별 2개, 표준 (FunTable)
%%%
tag := "Hashfun-lab125"
number := false
%%%

함수를 사용하면 `COUNT_TABLE`의 느린 구현을 쉽게 만들 수 있습니다.

```coq (links := 8)
Module FunTable <: COUNT_TABLE.
 Definition table: Type := nat → Z.
 Definition key : Type := nat.
 Definition empty: table := fun k ⇒ 0.
 Definition get (k: key) (t: table) : Z := t k.
 Definition incr (k: key) (t: table) : table :=
    fun k' ⇒ if Nat.eqb k' k then 1 + t k' else t k'.
 Lemma gempty: ∀ k,  get k empty = 0.
(* 여기를 채우세요 *) Admitted.
 Lemma gss: ∀ k t,  get k (incr k t) = 1+(get k t).
(* 여기를 채우세요 *) Admitted.
 Lemma gso: ∀ j k t,  j ≠ k → get j (incr k t) = get j t.
(* 여기를 채우세요 *) Admitted.
End FunTable.
☐
```

## 해시 테이블이 COUNT\_TABLE을 구현함을 보이기
%%%
tag := "Hashfun-lab126"
number := false
%%%

### 연습문제: 별 3개, 표준 (IntHashTable)
%%%
tag := "Hashfun-lab127"
number := false
%%%

이제 해시 테이블을 사용해 "빠른" 구현을 만들어 봅시다. "빠른"에 따옴표를 붙인 이유는, 명령형 구현과 달리 순수 함수형 구현에서는 i번째 버킷을 고르는 데 상수 시간이 아니라 선형 시간이 걸리기 때문입니다. 즉, `Znth` `i` `al`은 `i`에 비례하는 시간이 걸립니다. 하지만 이것은 전혀 문제가 되지 않습니다. 우리는 `hashtable_get`과 `hashtable_incr` 함수를 실제 구현으로 쓰는 것이 아니라, C로 작성된 빠른 구현의 _함수형 모델_로 쓰고 있기 때문입니다.

```coq (links := 9)
Module IntHashTable <: COUNT_TABLE.
 Definition hashtable_invariant (cts: hashtable_contents) : Prop :=
  Zlength cts = N ∧
  ∀ i, 0 ≤ i < N →
             list_norepet (map fst (Znth i cts))
             ∧ Forall (fun s ⇒ hashfun s mod N = i) (map fst (Znth i cts)).
 Definition table := sig hashtable_invariant.
 Definition key := list byte.

 Lemma empty_invariant: hashtable_invariant empty_table.
 Proof.
(* 여기를 채우세요 *) Admitted.

Lemma incr_invariant: ∀ k cts,
      hashtable_invariant cts → hashtable_invariant (hashtable_incr k cts).
Proof.
(* 여기를 채우세요 *) Admitted.

 Definition empty : table := exist _ _ empty_invariant.
 Definition get : key → table → Z := 
                  fun k tbl ⇒ hashtable_get k (proj1_sig tbl).
 Definition incr : key → table → table := 
       fun k tbl ⇒ exist _ _ (incr_invariant k _ (proj2_sig tbl)).

 Theorem gempty: ∀ k, get k empty = 0.
 Proof.
(* 여기를 채우세요 *) Admitted.

 Theorem gss: ∀ k t,  get k (incr k t) =  1 + (get k t).
 Proof.
(* 여기를 채우세요 *) Admitted.

 Theorem gso: ∀ j k t,    (* get-set-other *)
      j ≠ k → get j (incr k t) = get j t.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 10)
End IntHashTable.

(* 2026-08-24 10:27 *)
```
