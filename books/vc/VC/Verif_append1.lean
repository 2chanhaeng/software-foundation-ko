import VersoManual
import SFVerso
import VC.Verif_append1.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Verif\\_append1: 리스트 세그먼트" =>
%%%
tag := "Verif_append1"
file := "Verif_append1"
number := false
%%%

여기 작은 C 프로그램 `append.c`가 있습니다.

```
    #include <stddef.h>

    struct list {int head; struct list *tail;};

    struct list *append (struct list *x, struct list *y) {
      struct list *t, *u;
      if (x==NULL)
        return y;
      else {
        t = x;
        u = t->tail;
        while (u!=NULL) {
          t = u;
          u = t->tail;
        }
        t->tail = y;
        return x;
      }
    }
```

이 장에서는 연결 리스트를 제자리에서(in-place) 이어 붙이는 이 연산을 검증하는 법을 배웁니다. 즉, 이 프로그램에서는 원래의 두 리스트가 해체되고, 둘을 이어 붙인 새 리스트가 만들어집니다. 앞 장들에서 했던 것처럼 VST 와 C 프로그램의 AST 를 가져옵니다.

```coq (links := 1)
Require VC.Preface. (* VST 버전이 올바른지 확인 *)

Require Import VST.floyd.proofauto.
Require Import VC.append.
#[export] Instance CompSpecs : compspecs. make_compspecs prog. Defined.
Definition Vprog : varspecs. mk_varspecs prog. Defined.
```

# `append` 함수의 명세
%%%
tag := "Verif_append1-lab68"
file := "Specification-of-the-append-function"
number := false
%%%

여기서는 {ref "Verif_reverse"}[Verif\_reverse]에서 정의했던 것을 그대로 복사해 옵니다.

```coq (links := 2)
Definition t_list := Tstruct _list noattr.

Fixpoint listrep (sigma: list val) (p: val) : mpred :=
 match sigma with
 | h::hs ⇒ 
    EX y:val, 
      data_at Tsh t_list (h,y) p  ×  listrep hs y
 | nil ⇒ 
    !! (p = nullval) && emp
 end.

Arguments listrep sigma p : simpl never.
```

그러면 이 `append`의 기능을 쉽게 기술할 수 있습니다.

```coq (links := 3)
Definition append_spec :=
 DECLARE _append
  WITH x: val, y: val, s₁: list val, s₂: list val
  PRE [ tptr t_list , tptr t_list]
     PROP()
     PARAMS (x; y)
     SEP (listrep s₁ x; listrep s₂ y)
  POST [ tptr t_list ]
    EX r: val,
     PROP()
     RETURN(r)
     SEP (listrep (s₁++s₂) r).

Definition Gprog : funspecs := [ append_spec ].
```

# 리스트 세그먼트
%%%
tag := "Verif_append1-lab69"
file := "List-segments"
number := false
%%%

이 프로그램을 검증할 때 결정적인 단계는 올바른 루프 불변식을 알아내는 것입니다. 이 프로그램, 특히 그 안의 루프를 직접 따라가 보면 다음 그림으로 나타낼 수 있는 루프 불변식을 떠올리게 될 것입니다.

```
        +---+---+            +---+---+   +---+---+   +---+---+   
  x ==> |   |  ===> ... ===> |   | t ==> | b | u ==> |   |  ===> ... 
        +---+---+            +---+---+   +---+---+   +---+---+

      | <========= s1a =========> |       (b)       | <==== s1c ====> |
      | <============================= s₁ ==========================> |


        +---+---+   +---+---+   +---+---+   
  y ==> |   |  ===> |   |   ==> |   |  ===> ... 
        +---+---+   +---+---+   +---+---+

      | <================ s₂ =================> |
```

이 루프 불변식을 기술하려면, 주소 `x`에서 주소 `t`까지 이어지고 내용이 `s1a`인 부분 연결 리스트를 기술하는 분리 논리 술어가 필요합니다. `listrep`은 `NULL`로 끝나는 연결 리스트를 기술하는데 여기서는 그렇지 않으므로, 이것은 `listrep`과는 다른 새 술어여야 합니다. 이 새 술어를 `lseg`이라 부르고, "리스트 세그먼트(list-segment)"라고 읽습니다.

```coq (links := 4)
Fixpoint lseg (contents: list val) (x z: val) : mpred :=
  match contents with
  | nil ⇒ !! (x = z) && emp
  | h::hs ⇒ EX y:val, data_at Tsh t_list (h, y) x × lseg hs y z
  end.

Arguments lseg contents x z : simpl never.
```

이제 `lseg`에 관한 유용한 성질 몇 가지를 증명할 수 있습니다.

## 연습문제: 별 1개, 표준 (singleton\_lseg)
%%%
tag := "Verif_append1-lab70"
number := false
%%%

```coq (links := 5)
Lemma singleton_lseg: ∀ (a: val) (x y: val),
  data_at Tsh t_list (a, y) x |-- lseg [a] x y.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

`lseg` `s` `x` `y`로 정의된 부분 연결 리스트에는 순환이 있을 수도 있다는 점을 반드시 짚고 넘어가야 합니다. 예를 들어, 다음 그림은 실제로 `lseg` `[a;` `b]` `x` `y`를 만족합니다.

```
        +---+---+   +---+---+   
  x ==> | a | y ==> | b | y ====+ 
        +---+---+   +- -+---+   |
                      ^         |
                      |         |
                      +=========+
```

이것을 형식적으로 증명할 수 있습니다.

```coq (links := 6)
Lemma lseg_maybe_loop: ∀ (a b x y: val),
  data_at Tsh t_list (a, y) x × data_at Tsh t_list (b, y) y 
  |-- lseg [a; b] x y.
Proof.
  intros.
  unfold lseg.
  Exists y.
  Exists y.
  entailer!.
Qed.
```

그렇다면 우리의 `lseg` 정의가 잘못된 것일까요? 답은 "아니요"입니다. 순환이 있는 `lseg`은 비어 있지 않은 연결 리스트와 이어질 수 없기 때문입니다. 예를 들어

```coq
data_at Tsh t_list (a, y) x × data_at Tsh t_list (b, y) y × listrep [c] y
```

가 모순에 이른다는 것을 증명할 수 있습니다. 여기서 앞의 두 분리 논리곱 항은 순환이 있는 `lseg`을 이루고, 세 번째 분리 논리곱 항은 비어 있지 않은 `listrep`입니다.

```coq (links := 7)
Lemma loopy_lseg_not_bad: ∀ (a b c x y: val),
  data_at Tsh t_list (a, y) x × data_at Tsh t_list (b, y) y × listrep [c] y 
    |-- FF.
Proof.
  intros.
  unfold listrep.
  Intros u.
  subst.
Check (data_at_conflict Tsh t_list (c, nullval)).
  sep_apply (data_at_conflict Tsh t_list (c, nullval)).
  + auto.
  + entailer!.
Qed.
```

중요한 참고 사항! 위의 증명은 `sep_apply` 택틱의 사용법을 보여 줍니다. 증명의 그 부분을 한 단계씩 실행하면서 `sep_apply`가 무엇을 하는지 살펴보세요.

이제 부분 연결 리스트와 완전한 연결 리스트에 관한 다음 정리들을 증명할 수 있습니다.

## 연습문제: 별 1개, 표준 (lseg\_lseg)
%%%
tag := "Verif_append1-lab71"
number := false
%%%

```coq (links := 8)
Lemma lseg_lseg: ∀ (s₁ s₂: list val) (x y z: val),
  lseg s₁ x y × lseg s₂ y z |-- lseg (s₁ ++ s₂) x z.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준 (lseg\_list)
%%%
tag := "Verif_append1-lab72"
number := false
%%%

```coq (links := 9)
Lemma lseg_list: ∀ (s₁ s₂: list val) (x y: val),
  lseg s₁ x y × listrep s₂ y |-- listrep (s₁ ++ s₂) x.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

순환이 있는 상황을 배제하도록 `lseg`을 다른 방식으로 정의할 수 있을까요? 그렇습니다. 이 장의 끝부분에서 이 문제를 다룹니다.

# `append` 함수의 증명
%%%
tag := "Verif_append1-lab73"
file := "Proof-of-the-append-function"
number := false
%%%

`append`의 함수적 정확성을 검증하기 전에, 분리 논리 술어에 관한 보조정리들을 힌트 데이터베이스에 추가해야 합니다. 독자는 {ref "Verif_reverse"}[Verif\_reverse]에서 증명을 복사해 와도 되고, 그냥 "자료의 끝"까지 건너뛰어도 됩니다.

```coq (links := 10)
Lemma listrep_local_facts:
  ∀ sigma p,
   listrep sigma p |--
   !! (is_pointer_or_null p ∧ (p=nullval ↔ sigma=nil)).
Proof.
(* 여기를 채우세요 *) Admitted.
#[export] Hint Resolve listrep_local_facts : saturate_local.

Lemma listrep_valid_pointer:
  ∀ sigma p,
   listrep sigma p |-- valid_pointer p.
Proof.
(* 여기를 채우세요 *) Admitted.
#[export] Hint Resolve listrep_valid_pointer : valid_pointer.
```

(Verif\_reverse.v 에서 반복한 자료의 끝)

C 프로그램에서는 연결 리스트의 머리 포인터가 널인지 검사해서 그 리스트가 비어 있는지 판단합니다. 따라서 분리 논리곱 항 `listrep` `contents` `x`로부터, `x` `=` `nullval`(또는 `x` `≠` `nullval`)임을 알 때 `contents` `=` `nil`(또는 `contents` `≠` `nil`)을 증명할 수 있으면 유용합니다. 다음 두 보조정리가 바로 이런 상관관계를 진술합니다. 이 보조정리들은 C 함수 `append`의 정확성 증명에서 여러 번 쓰입니다.

## 연습문제: 별 1개, 표준 (listrep\_null)
%%%
tag := "Verif_append1-lab74"
number := false
%%%

```coq (links := 11)
Lemma listrep_null: ∀ contents x,
  x = nullval →
  listrep contents x = !! (contents=nil) && emp.
Proof.
```

힌트: P 와 Q 가 `mpred`일 때 `P=Q`를 증명하는 한 가지 방법은 `pred_ext`를 적용한 다음 `P|--Q`와 `Q|--P`를 증명하는 것입니다.

```coq
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준 (listrep\_nonnull)
%%%
tag := "Verif_append1-lab75"
number := false
%%%

```coq (links := 12)
Lemma listrep_nonnull: ∀ contents x,
  x ≠ nullval →
  listrep contents x =
    EX h: val, EX hs: list val, EX y:val,
      !! (contents = h :: hs) && data_at Tsh t_list (h, y) x × listrep hs y.
Proof.
```

여기서도 `pred_ext`가 유용할 것입니다.

```coq
(* 여기를 채우세요 *) Admitted.
☐
```

이제 이 `append` 함수가 올바르다는 것을 증명해 봅시다.

## 연습문제: 별 3개, 표준 (body\_append)
%%%
tag := "Verif_append1-lab76"
number := false
%%%

```coq (links := 13)
Lemma body_append: semax_body Vprog Gprog f_append append_spec.
Proof.
start_function.
forward_if. (* if (x == NULL) *)
- (* if 의 then 분기 *)
  
```

이 if-then 분기는 `x`가 널인 경우를 다룹니다. 다시 말해 `s₁`은 `nil`이어야 합니다. 이 사실은 `listrep_null`로 쉽게 유도할 수 있습니다. 이 분기의 나머지 증명은 연습문제로 남겨 둡니다.

```coq (links := 14)
  rewrite (listrep_null _ x) by auto.
  (* 여기를 채우세요 *) admit.
- (* if 의 else 분기 *)
  
```

이번에는 `x`가 널이 아님을 알고 있으므로 `s₁`은 비어 있지 않아야 합니다.

```coq (links := 15)
  rewrite (listrep_nonnull _ x) by auto.
  Intros h r u.
  forward. (* t = x; *)
  forward. (* u = t -> tail; *)
```

두 대입 명령을 기호 실행하고 나면 while 루프에 이릅니다. 위에서 말했듯이, 다음 루프 불변식을 사용해 이 루프를 검증할 수 있습니다.

```coq (links := 16)
  forward_while
      ( EX s1a: list val, EX b: val, EX s1c: list val, EX t: val, EX u: val,
        PROP (s₁ = s1a ++ b :: s1c)
        LOCAL (temp _x x; temp _t t; temp _u u; temp _y y)
        SEP (lseg s1a x t;
             data_at Tsh t_list (b, u) t;
             listrep s1c u;
             listrep s₂ y))%assert.
 + (* 현재 단언이 루프 불변식을 함축함 *)
      Exists (@nil val) h r x u.
      subst s₁. entailer!. unfold lseg; entailer!.
 + (* 루프 조건 검사를 안전하게 실행할 수 있음 *)
      entailer!.
 +  (* 루프 본문이 불변식을 보존함 *)
    
```

루프 조건이 참이라는 사실로부터 `u`가 널이 아님을 압니다. 따라서 `s1c`를 `(c` `::` `s1d)` 꼴로 나타낼 수 있습니다.

```coq (links := 17)
    clear h r u H₀; rename u₀ into u.
    rewrite (listrep_nonnull _ u) by auto.
    Intros c s1d z.
    forward. (* t = u; *)
    forward. (* u = t -> tail; *)
```

루프 본문의 끝에서는 루프 불변식을 다시 세워야 합니다. 이 시점의 메모리 배치는 다음 그림으로 나타낼 수 있습니다.

```
                                 new t       new u
                                   |           |
                                   |           |
                 +---+---+   +---+---+   +---+---+   +---+---+
  x ==> ... ===> |   | t ==> | b | u ==> | c | z ==> |   |  ===> ...
                 +---+---+   +---+---+   +---+---+   +---+---+

      | <===== s1a =====> |   (b)         (c)      | <==== s1d ====> |
      | <========== new s1a ========> |  (new b)   | <== new s1c ==> |


        +---+---+   +---+---+   +---+---+
  y ==> |   |  ===> |   |   ==> |   |  ===> ...
        +---+---+   +---+---+   +---+---+
      | <================ s2 =================> |
```

분명히 `s1a` `++` `b` `::` `nil`이 `s1a`의 새 값이어야 하고, `c`가 `b`의 새 값, `s1d`가 `s1c`의 새 값, `u`가 `t`의 새 값, 그리고 `z`가 `u`의 새 값이어야 합니다. 다음 명령은 루프 불변식에서 존재 양화된 변수들을 이에 맞게 인스턴스화합니다.

```coq (links := 18)
   Exists ((s1a ++ b :: nil),c,s1d,u,z). unfold fst, snd.
```

늘 그렇듯 이 증명 목표를 풀기 위해 `entailer!`를 시도해 봅니다. 이번에는 `entailer!`가 목표를 바로 풀지 못합니다. 대신 단순화된 증명 목표 두 개가 남습니다. 이 둘의 증명은 `app_assoc`, `singleton_lseg`, `lseg_lseg`을 사용해 독자가 직접 해 보도록 남겨 둡니다.

```coq
    entailer!.
    × (* 여기를 채우세요 *) admit.
    × (* 여기를 채우세요 *) admit.
 + (* 루프가 끝난 뒤 *)
   
```

루프를 빠져나온 뒤에는 루프 조건이 거짓이어야 합니다. 즉 `u`는 널 포인터입니다. 따라서 `s1c` `=` `nil`이고 `s₁` `=` `s1a` `++` `[b]`입니다.

```coq (links := 19)
  clear h r u H₀; rename u₀ into u.
  rewrite (listrep_null s1c) by auto.
  Intros.
  subst s1c.
```

나머지 증명은 평범합니다. 힌트: `singleton_lseg`, `lseg_lseg`, `lseg_list` 중 일부 또는 전부가 유용할 수 있습니다.

```coq
  (* 여기를 채우세요 *) admit.
(* 여기를 채우세요 *) Admitted.
☐
```

# 추가 연습문제: 리스트 세그먼트에 관한 증명 더 해 보기
%%%
tag := "Verif_append1-lab77"
file := "Additional-exercises-more-proofs-about-list-segments"
number := false
%%%

C 함수 `append`를 검증하는 데는 `lseg`에 관한 분리 논리 증명 규칙 세 가지, 즉 `singleton_lseg`, `lseg_lseg`, `lseg_list`만 있으면 충분합니다. 다음 연습문제들은 `lseg`의 또 다른 중요한 성질들입니다.

## 연습문제: 별 1개, 표준: (lseg2listrep)
%%%
tag := "Verif_append1-lab78"
number := false
%%%

```coq (links := 20)
Lemma lseg2listrep: ∀ s x,
  lseg s x nullval |-- listrep s x.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준: (listrep2lseg)
%%%
tag := "Verif_append1-lab79"
number := false
%%%

```coq (links := 21)
Lemma listrep2lseg: ∀ s x,
  listrep s x |-- lseg s x nullval.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 22)
Corollary lseg_listrep_equiv: ∀ s x,
  lseg s x nullval = listrep s x.
Proof.
  intros.
  apply pred_ext.
  + apply lseg2listrep.
  + apply listrep2lseg.
Qed.
```

## 연습문제: 별 2개, 표준: (lseg\_lseg\_inv)
%%%
tag := "Verif_append1-lab80"
number := false
%%%

```coq (links := 23)
Lemma lseg_lseg_inv: ∀ s₁ s₂ x z,
  lseg (s₁ ++ s₂) x z |-- EX y: val, lseg s₁ x y × lseg s₂ y z.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준: (loopy\_lseg\_no\_connection)
%%%
tag := "Verif_append1-lab81"
number := false
%%%

```coq (links := 24)
Lemma loopy_lseg_no_connection: ∀ s₁ s₂ x y z,
  s₁ ≠ nil →
  s₂ ≠ nil →
  x = y →
  lseg s₁ x y × lseg s₂ y z |-- FF.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

# 추가 연습문제: 순환 없는 리스트 세그먼트
%%%
tag := "Verif_append1-lab82"
file := "Additional-exercises-loop-free-list-segments"
number := false
%%%

다음 연습문제에서는 다른 부분 연결 리스트 술어를 사용해 위의 증명을 다시 해 보세요.

앞에서 `lseg` 술어가 순환 구조를 허용한다고 말했는데, 이는 꽤 직관에 어긋납니다. 다음은 순환을 금지하는 다른 정의입니다.

```coq (links := 25)
Fixpoint nt_lseg (contents: list val) (x z: val) : mpred :=
  match contents with
  | nil ⇒ !! (x = z) && emp
  | h::hs ⇒ EX y:val, !! (x ≠ z) 
                   && data_at Tsh t_list (h, y) x × nt_lseg hs y z
  end.

Arguments nt_lseg contents x z : simpl never.
```

여기서 "nt"는 no-touch, 즉 "닿지 않음"을 뜻합니다.

`nt_lseg`과 `lseg`의 차이는 비어 있지 않은 경우에 추가된 명제 `x` `≠` `z`입니다. `nt_lseg`에 있는 이 추가 조항이 순환 구조를 막아 줍니다.

`nt_lseg`과 `lseg`는 증명 이론도 조금 다릅니다. 다음 그림은 `lseg_lseg`에 대응하는 규칙이 타당하지 않음을 보여 줍니다!

```
        +---+---+   +---+---+   +---+---+   +---+---+   
  x ==> | a | u ==> | b | y ==> | c | v ==> | d | u ===+
        +---+---+   +- -+---+   +---+---+   +---+---+  |
                      ^                                |
                      |                                |
                      +================================+
```

이 예에서 `[a;` `b]` 와 `[c;` `d]` 는 각각 순환 없는 부분 연결 리스트에 저장되어 있지만, 둘을 이어 붙인 것은 그렇지 않습니다. 일반적으로 `(nt_lseg` `s₁` `x` `y)`와 `(nt_lseg` `s₂` `y` `z)`가 순환 없는 두 부분 연결 리스트를 기술하더라도, 단언

```coq
(nt_lseg s₁ x y × nt_lseg s₂ y z)
```

만으로는 전체 구조에 순환이 없음을 보장할 수 없습니다. 구체적으로 말하면, 주소 `z`가 `(nt_lseg` `s₁` `x` `y)` 안에서 쓰이고 있을 수 있습니다. 다시 말해

```coq
nt_lseg s₁ x y × nt_lseg s₂ y z ⊢/- nt_lseg (s₁ ++ s₂) x z
```

입니다.

`nt_lseg`에 대해서는 다음 증명 규칙들이 유용합니다.

## 연습문제: 별 2개, 표준, 선택 (nt\_lseg)
%%%
tag := "Verif_append1-lab83"
number := false
%%%

```coq (links := 26)
Lemma singleton_nt_lseg: ∀ (contents: list val) (a x y: val),
  data_at Tsh t_list (a, y) x × listrep contents y |--
  nt_lseg [a] x y × listrep contents y.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준, 선택 (singleton\_nt\_lseg')
%%%
tag := "Verif_append1-lab84"
number := false
%%%

```coq (links := 27)
Lemma singleton_nt_lseg': ∀ (a b x y z: val),
  data_at Tsh t_list (a, y) x × data_at Tsh t_list (b, z) y |--
  nt_lseg [a] x y × data_at Tsh t_list (b, z) y.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준, 선택 (nt\_lseg\_nt\_lseg)
%%%
tag := "Verif_append1-lab85"
number := false
%%%

```coq (links := 28)
Lemma nt_lseg_nt_lseg: ∀ (s₁ s₂: list val) (a x y z u: val),
  nt_lseg s₁ x y × nt_lseg s₂ y z × data_at Tsh t_list (a, u) z |--
  nt_lseg (s₁ ++ s₂) x z × data_at Tsh t_list (a, u) z.
Proof.
```

힌트: 이 보조정리는 공격적인 `cancel`이 증명 가능한 목표를 증명할 수 없는 목표로 바꿔 버리는 가장 전형적인 경우를 보여 줍니다. 그래서 어느 한 지점에서는 `entailer!` 대신 `entailer`를 써야 할 수도 있습니다.

```coq
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준, 선택 (nt\_lseg\_list)
%%%
tag := "Verif_append1-lab86"
number := false
%%%

```coq (links := 29)
Lemma nt_lseg_list: ∀ (s₁ s₂: list val) (x y: val),
  nt_lseg s₁ x y × listrep s₂ y |-- listrep (s₁ ++ s₂) x.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

이제 `body_append`를 증명할 때 루프 불변식에 `lseg` 대신 `nt_lseg`을 사용하겠습니다.

## 연습문제: 별 3개, 표준, 선택 (body\_append\_alter1)
%%%
tag := "Verif_append1-lab87"
number := false
%%%

```coq (links := 30)
Lemma body_append_alter1: semax_body Vprog Gprog f_append append_spec.
Proof.
start_function.
forward_if. (* if (x == NULL) *)
- (* if 의 then 분기 *)
 rewrite (listrep_null _ x) by auto.
 (* 여기를 채우세요 *) admit.
- (* if 의 else 분기 *)
 rewrite (listrep_nonnull _ x) by auto.
 Intros h r u.
 forward. (* t = x; *)
 forward. (* u = t -> tail; *)
```

이제 `forward_while`을 사용해 이 while 루프를 검증하세요. `forward_while`은 증명 목표 네 개를 만들어 낸다는 것을 기억하세요. 현재 사전 조건이 루프 불변식을 함축한다는 것, 루프 조건 검사를 안전하게 실행할 수 있다는 것, 루프 본문이 불변식을 보존한다는 것, 그리고 루프 뒤 명령들의 정확성입니다.

```coq
(* 여기를 채우세요 *) Admitted.
☐
```

```coq
(* 2026-08-24 10:27 *)
```
