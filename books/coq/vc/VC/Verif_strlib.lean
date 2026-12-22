import VersoManual
import SFVerso
import VC.Verif_strlib.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Verif\\_strlib: 문자열 함수" =>
%%%
tag := "Verif_strlib"
file := "Verif_strlib"
number := false
%%%

이 장에서는 널로 끝나는 문자열을 사용하는 C 프로그램의 정확성을 증명하는 방법을 보여 줍니다.

다음은 C 표준 라이브러리에 있는 함수 몇 개입니다. `strlib.c`

```
    #include <stddef.h>

    size_t strlen(const char *str) {
      size_t i;
      for (i=0; ; i++)
        if (str[i]==0) return i;
    }

    char *strcpy(char *dest, const char *src) {
      size_t i;
      for(i = 0;; i++){
        char d = src[i];
        dest[i] = d;
        if(d == 0) return dest;
      }
    }

    int strcmp(const char *str1, const char *str2) {
      size_t i;
      for(i = 0;; i++){
        char d1 = str1[i];
        char d2 = str2[i];
        if(d1 == 0 && d2 == 0) return 0;
        else if(d1 < d2) return -1;
        else if(d1 > d2) return 1;
      }
    }
```

# 표준 상용구
%%%
tag := "Verif_strlib-lab103"
file := "Standard-boilerplate"
number := false
%%%

```coq (links := 1)
Require VC.Preface. (* 올바른 버전의 VST인지 확인 *)
Require Import VST.floyd.proofauto.
Require Import VC.strlib.
#[export] Instance CompSpecs : compspecs. make_compspecs prog. Defined.
Definition Vprog : varspecs. mk_varspecs prog. Defined.
Require Import VC.hints. (* 이 튜토리얼을 위한 특별한 힌트를 가져옴 *)
Require Import Stdlib.Strings.Ascii.
```

# 널로 끝나는 문자열의 표현
%%%
tag := "Verif_strlib-lab104"
file := "Representation-of-null-terminated-strings"
number := false
%%%

Rocq는 문자열을 Ascii 문자로 이루어진 리스트 비슷한 Inductive 타입으로 표현합니다.

```coq
Locate string. (* Coq.Strings.String.string *)
Print string.
(* Inductive string : Set :=
    EmptyString : string | String : Ascii.ascii -> string -> string *)
```

C 프로그래밍 언어는 _문자_를 바이트, 즉 부호 있는 또는 부호 없는 8비트 정수로 표현합니다. Rocq에서는 8비트 정수를 `byte` 타입으로 나타냅니다.

```coq
Print byte. (* Notation byte := Byte.int *)
```

CompCert의 `Byte` 모듈은 n비트 정수를 8비트로 인스턴스화한 것입니다. `Int` 모듈이 32비트로 인스턴스화한 것과 마찬가지입니다.

여기서 `Byte`가 8비트 모듈러 정수 이론에 대해 무엇을 알고 있는지 물어볼 수 있습니다.

```coq
Search byte. (* 정리 목록이 너무 길어서 여기에 옮겨 적을 수 없습니다! *)
```

Rocq 문자열을 바이트 리스트로 변환할 수 있습니다.

```coq (links := 2)
Fixpoint string_to_list_byte (s: string) : list byte :=
  match s with
  | EmptyString ⇒ nil
  | String a s' ⇒ Byte.repr (Z.of_N (Ascii.N_of_ascii a))
                                      :: string_to_list_byte s'
  end.

Definition Hello := "Hello"%string.
Definition Hello' := string_to_list_byte Hello.

Eval simpl in string_to_list_byte Hello.
 (* = Byte.repr 72; Byte.repr 101; Byte.repr 108;
      Byte.repr 108; Byte.repr 111   :   list byte *)

Section StringDemo.

  Variable p : val. (* 메모리에 어떤 주소가 있다고 가정합시다 *)
```

메모리에 있는 바이트 하나를 기술하려면 부호 있는 문자 타입과 함께 `data_at`을 쓰면 됩니다.

```coq (links := 3)
Print tschar. (* = Tint I8 Signed noattr : type *)
Check (data_at Tsh tschar (Vint (Int.repr 72)) p). (* : mpred *)
```

이 `data_at` `Tsh` `tschar` `(Vint` `(Int.repr` `72))` `p`는 `mpred`, 즉 분리 논리의 메모리 술어입니다. 이 술어는 메모리의 주소 `p`에 타입 `tschar`에 알맞은 길이, 즉 한 바이트 길이의 바이트열이 있다고 말합니다. 이 바이트열(한 바이트)의 내용은 정수 72의 표현입니다. 주소 `p`에 있는 메모리의 소유 지분(ownership share, 접근 권한)은 "최상위 지분" `Tsh`입니다.

```coq
Check (data_at Tsh tschar (Vbyte (Byte.repr 72))).
```

같은 내용을 `Vbyte` `(Byte.repr` `72)`를 써서 표현할 수도 있습니다. 사실 `Vbyte`는 CompCert의 원시 값이 아니라 정의입니다.

```coq (links := 4)
Print Vbyte. (* = fun c : byte => Vint (Int.repr (Byte.signed c))
     : byte -> val *)

Goal Vbyte (Byte.repr 72) = Vint (Int.repr 72).
Proof. reflexivity. Qed.

Goal Vbyte (Byte.repr 72) = Vint (Int.repr 72).
Proof.
  unfold Vbyte.
  rewrite Byte.signed_repr.
  auto.
  rep_lia.
Qed.
```

C 프로그래밍 언어는 길이가 `k`인 문자열을 널이 아닌 문자(바이트)의 배열 끝에 널 문자를 붙인 것으로 표현합니다. 분리 논리에서는 이를 `cstring` 메모리 술어로 나타냅니다.

```coq
Locate cstring. (* VST.floyd.entailer.cstring *)
Print cstring. (* =
  fun {CS : compspecs} (sh : Share.t) (s : list byte) (p : val) =>
  !! (~ In Byte.zero s) &&
  data_at sh (tarray tschar (Zlength s + 1)) (map Vbyte (s++Byte.zero)) p *)
```

다음은 주소 `p`에 "Hello"를 나타내는 널로 끝나는 문자열이 있다고 말하는 `cstring` 술어의 예입니다.

```coq (links := 5)
Check (cstring Tsh Hello' p). (* : mpred *)
```

`cstring`의 정의를 펼치면 이는 다음과 동치입니다.

```coq (links := 6)
Check (
  !! (¬ In Byte.zero Hello') &&
  data_at Tsh (tarray tschar (5 + 1)) (map Vbyte (Hello'++[Byte.zero])) p ).
```

이 술어는 리스트 `Hello'`의 어떤 원소도 `Byte.zero`와 같지 않다고 말합니다. 그리고 메모리의 주소 `p`에 6바이트 배열이 있고, 그 내용은 `Hello'`의 내용 끝에 `Byte.zero`를 이어 붙인 것이라고 말합니다.

길이가 `n`인 배열 안에 널로 끝나는 문자열이 들어 있다는 것만 알 때도 있습니다. 즉 널이 아닌 문자 `k`개(여기서 `k<n`) 뒤에 널 문자 하나가 오고, 그 뒤에 초기화되지 않은(또는 신경 쓰지 않는) 문자 `n-(k+1)`개가 이어지는 경우입니다. 이런 상황은 `cstringn` 술어로 나타냅니다.

```coq (links := 7)
Print cstringn. (* =
 fun {CS : compspecs} (sh : Share.t) (s : list byte) (n : Z) (p : val) =>
 !! (~ In Byte.zero s) &&
 data_at sh (tarray tschar n)
  (map Vbyte (s ++ Byte.zero) ++
   Zrepeat Vundef (n - (Zlength s + 1))) p *)

Check (cstringn Tsh Hello' 10 p). (* : mpred *)

End StringDemo.
```

# C 문자열의 내용에 대한 추론
%%%
tag := "Verif_strlib-lab105"
file := "Reasoning-about-the-contents-of-C-strings"
number := false
%%%

C 문자열에 대한 분리 논리 증명에서는 다음 보조정리에 나타난 것과 비슷한 증명 목표를 자주 만나게 됩니다.

```coq (links := 8)
Lemma demonstrate_cstring1:
 ∀ i contents
   (H:  ¬ In Byte.zero contents)
   (H₀: Znth i (contents ++ [Byte.zero]) ≠ Byte.zero)
   (H₁: 0 ≤ i ≤ Zlength contents),
   0 ≤ i + 1 < Zlength (contents ++ [Byte.zero]).
Proof.
intros.
```

널로 끝나는 문자열은 세 부분으로 이루어진 문자 배열입니다.

* 문자열의 내용. 이 중 어느 것도 '\\0' 문자가 아닙니다.

* 널 종료 문자. Byte.zero와 같습니다.

* 배열에서 널 뒤에 남아 있는 쓰레기.

문자열을 처리할 때는 선 위에 다음 세 종류의 가정을 유지해야 합니다.

* 선 위의 가설 `H`는 문자열 내용 중 어느 것도

널 문자가 아니라고 말합니다.

* 가설 `H₀`은 대개 루프 조건 검사 `s[i]!=0`에서 나옵니다.

* `H₁`은 대개 루프 불변식에서 나옵니다. 예를 들어 어떤

루프 반복 변수 `_i`(값은 `i`)가 배열을 훑고 있다고 합시다. 우리는 그 루프가 널 문자까지만, 즉 내용의 끝을 하나 지난 곳까지만 가고 그보다 더 가지는 않으리라고 기대합니다.

`cstring` 택틱은 이 세 가설을 모두 처리해 `i` `<` `Zlength` `contents`라는 결론을 냅니다.

```coq (links := 9)
assert (H₇: i < Zlength contents) by cstring.
```

그런데 사실 `cstring` 택틱은 그 사실에서 rep\_lia로 얻을 수 있는 귀결이라면 무엇이든 증명합니다. 예를 들면 다음과 같습니다.

```coq
clear H₇.
autorewrite with sublist.
cstring.
Qed.
```

또 다른 예를 봅시다. 문자열 내용을 도는 루프가 끝에 다다르면 루프 조건 검사 `s[i]!=0`이 거짓이 되므로 `s[i]=0`입니다.

```coq (links := 10)
Lemma demonstrate_cstring2:
 ∀ i contents
   (H: ¬ In Byte.zero contents)
   (H₀: Znth i (contents ++ [Byte.zero]) = Byte.zero)
   (H₁: 0 ≤ i ≤ Zlength contents),
   i = Zlength contents.
Proof.
intros.
```

가설 `H₀`은 루프 조건 검사에서 `s[i]=0`임이 판정되었다는 것을 나타냅니다. 그러면 `cstring`이 `i` `=` `Zlength` `contents`임을 증명할 수 있습니다.

```coq
cstring.
Qed.
```

# 함수 명세
%%%
tag := "Verif_strlib-lab106"
file := "Function-specs"
number := false
%%%

`strlen(s)`는 문자열 `s`의 길이를 반환합니다.

```coq (links := 11)
Definition strlen_spec :=
 DECLARE _strlen
  WITH sh: share, s : list byte, str: val
  PRE [ tptr tschar ]
    PROP (readable_share sh)
    PARAMS (str)
    SEP (cstring sh s str)
  POST [ size_t ]
    PROP ()
    RETURN (Vptrofs (Ptrofs.repr (Zlength s)))
    SEP (cstring sh s str).
```

## size\_t에 관한 여담
%%%
tag := "Verif_strlib-lab107"
number := false
%%%

Vptrofs? Ptrofs.repr? 그게 뭘까요?

프로그래머는 64비트와 32비트 환경 모두에 이식할 수 있는 C 프로그램을 작성할 때 `size_t`를 씁니다. 이 typedef는 포인터와 크기가 같은 부호 없는 (long) 정수 타입이 무엇이든 그것을 가리킵니다. Verifiable C에서 size\_t는 그에 대응하는 C의 부호 없는 타입입니다.

```coq
Print size_t.
(*   = if Archi.ptr64
         then Tlong Unsigned noattr
         else Tint I32 Unsigned noattr *)
```

그래서 RETURN 절에서는 이식성이 없는 `Vlong` `(Int64.repr` `(Zlength` `s))`나 `Vint` `(Int.repr` `(Zlength` `s))` 값을 반환하는 대신, 상황에 따라 Vlong 또는 Vint를 뜻하는 Vptrofs를 씁니다.

```coq
Print Vptrofs.
(*  =  fun n : ptrofs =>
          if Archi.ptr64
          then Vlong (Ptrofs.to_int64 n)
          else Vint (Ptrofs.to_int n) *)
```

발음하기도 힘든 "ptrofs"는 "pointer offset(포인터 오프셋)"을 뜻합니다. CompCert에서 쓰는 것이니 더 묻지는 마세요. Vptrofs의 인자는 `ptrofs`, 즉 `Ptrofs.int`입니다. Ptrofs 모듈은 64비트 구성에서는 Int64와 동형이고, 32비트 구성에서는 Int와 동형입니다. 동형일 뿐 같지는 않으며, 둘을 연결해 주는 보조정리들이 있습니다.

```coq
Search Ptrofs.int Int64.int.
Search Ptrofs.int Int.int.
```

VST-Floyd에는 이런 보조정리를 적절한 곳에 적용해 여러분을 도우려는 증명 자동화 택틱이 있습니다. 예를 들어 이 장의 증명에서는 Vptrofs를 다루기 위해 특별히 해야 할 일이 별로 없습니다.

### size\_t에 관한 여담 끝
%%%
tag := "Verif_strlib-lab108"
number := false
%%%

`strcpy(dest,src)`는 문자열 `src`를 배열 `dest`로 복사합니다.

```coq (links := 12)
Definition strcpy_spec :=
 DECLARE _strcpy
  WITH wsh: share, rsh: share, dest : val, n : Z, src : val, s : list byte
  PRE [ tptr tschar, tptr tschar ]
    PROP (writable_share wsh; readable_share rsh; Zlength s < n)
    PARAMS (dest; src)
    SEP (data_at_ wsh (tarray tschar n) dest; cstring rsh s src)
  POST [ tptr tschar ]
    PROP ()
    RETURN (dest)
    SEP (cstringn wsh s n dest; cstring rsh s src).
```

`strcmp(s₁,s₂)`는 문자열 s₁과 s₂를 사전식 순서로 비교합니다. 이 함수 명세는 동등성 검사만 명시한다는 점에서 실제 동작을 덜 명시한(underspecification) 것입니다.

```coq (links := 13)
Definition strcmp_spec :=
 DECLARE _strcmp
  WITH sh₁: share, sh₂: share, str1 : val, s₁ : list byte, str2 : val,
       s₂ : list byte
  PRE [ tptr tschar, tptr tschar ]
    PROP (readable_share sh₁; readable_share sh₂)
    PARAMS (str1; str2)
    SEP (cstring sh₁ s₁ str1; cstring sh₂ s₂ str2)
  POST [ tint ]
   EX i : int,
    PROP (if Int.eq_dec i Int.zero then s₁ = s₂ else s₁ ≠ s₂)
    RETURN (Vint i)
    SEP (cstring sh₁ s₁ str1; cstring sh₂ s₂ str2).

Definition Gprog : funspecs := [ strlen_spec; strcpy_spec; strcmp_spec ].
```

# `strlen` 함수의 증명
%%%
tag := "Verif_strlib-lab109"
file := "Proof-of-the-strlen-function"
number := false
%%%

## 연습문제: 별 2개, 표준 (body\_strlen)
%%%
tag := "Verif_strlib-lab110"
number := false
%%%

```coq (links := 14)
Lemma body_strlen: semax_body Vprog Gprog f_strlen strlen_spec.
Proof.
start_function.
```

선 아래의 증명 목표를 보세요. 단언은

```coq
PROP ( )  LOCAL (temp _str str)  SEP (cstring sh s str))
```

입니다. 문자열을 다루는 함수에 대해 무언가를 증명할 때 가장 먼저 정해야 할 것은 이것입니다. 이 함수가 문자열을 _추상적으로_ 다루는가, 아니면 배열에 첨자를 붙여 개별 문자를 들여다보는가?

* 추상적으로 다룬다면 `cstring`의 정의를 펼치지 _말아야_ 합니다.

* 배열에 직접 첨자를 붙인다면 `cstring`을 _반드시_ 펼쳐야 합니다.

이 `strlen` 함수는 실제로 배열 내용에 접근하므로, `cstring`을 펼치는 것부터 시작합니다.

```coq
unfold cstring in ×.
```

이제 단언의 `SEP` 절에 `Prop` 명제 `¬` `In` `Byte.zero` `s`가 있습니다. `Intros`로 이것을 선 위로 옮길 수 있습니다.

```coq
Intros.
forward. (* i=0; *)
```

이제 for 루프에 도달했습니다. 단순한 while 루프와 달리 for 루프는 다음을 할 수 있습니다.

* `break;` (루프를 도중에 끝냄)

* `continue;` (본문을 도중에 끝내고 증가 부분으로 건너뜀)

그러므로 호어 논리의 단순한 _while_ 규칙을 항상 적용할 수 있는 것은 아닙니다. Verifiable C 루프 택틱의 일반적인 형태는 다음과 같습니다.

```coq
forward_loop Inv1  continue: Inv2 break: Inv3
```

여기서 `Inv1`은 루프 조건 검사 직전에 성립하는 불변식이고, `Inv2`는 증가 부분 직전에 성립하는 불변식이며, `Inv3`은 루프의 사후 조건입니다.

`continue:` `Inv2`는 생략할 수 있고, `break:` `Inv3`도 마찬가지입니다. 많은 경우 `forward_loop` 택틱은 `continue:` 불변식이 필요 없다는 것(루프에 `continue` 문이 없을 때)이나 `break:` 사후 조건이 필요 없다는 것(`break` 문이 없거나 루프 뒤에 명령이 없을 때)을 스스로 알아낼 수 있습니다.

그러니 이 루프를 루프 불변식 하나만으로 시도해 봅시다.

```coq (links := 15)
forward_loop  (EX i : Z,
  PROP (0 ≤ i < Zlength s + 1)
  LOCAL (temp _str str; temp _i (Vptrofs (Ptrofs.repr i)))
  SEP (data_at sh (tarray tschar (Zlength s + 1))
          (map Vbyte (s ++ [Byte.zero])) str)).
```

`temp` `_i`를 값 `Vptrofs` `(Ptrofs.repr` `i)`에 바인딩하는 `LOCAL` 절을 보세요. 이게 무엇일까요? 답은 이렇습니다. C 프로그램에 대해 추론할 때는 다음이 필요합니다.

* 8비트 정수: `Byte.int` 또는 간단히 `byte`

* 32비트 정수: `Int.int` 또는 간단히 `int`

* 64비트 정수: `Int64.int`

그런데 C에서 `size_t`로 표현하는 개념, 즉 _포인터와 비트 수가 같은 정수 타입_도 있습니다. 이것은 32비트 int와 같을 수도 있고 64비트 int와 같을 수도 있습니다.

그래서 CompCert에는 32비트 정수에 대해 추론하는 `Int` 모듈과 64비트 정수를 위한 Int64 모듈이 있는 것처럼, _포인터 오프셋_에 대해 추론하는 `Ptrofs` 모듈도 있습니다. `Ptrofs`는 불리언 값 `Archi.ptr64`에 따라 `Int64` 또는 `Int`와 동형입니다(같지는 않습니다).

```coq
Compute Archi.ptr64. (* = false : bool *)
```

이것이 `false`로 계산되면 설치된 Verifiable C는 32비트 포인터용으로 구성된 것이고, `true`로 계산되면 64비트용으로 구성된 것입니다. 하지만 어느 쪽이든 `Ptrofs.int` 값을 CompCert의 `val`로 바꾸는 데에는 `Vptrofs`가 있습니다. 그리고 `size_t`를 써서 32비트 포인터와 64비트 포인터 모두에 이식할 수 있는 C 프로그램을 작성할 수 있듯이, `Ptrofs`를 써서 이식 가능한 증명 스크립트를 작성할 수 있습니다.

```coq
Print Vptrofs. (* =
 fun n : ptrofs =>
   if Archi.ptr64 then Vlong (Ptrofs.to_int64 n)
                  else Vint (Ptrofs.to_int n)
     : ptrofs -> val  *)
```

따라서 `_i`는 타입이 `size_t`인 C 변수이고, `i`는 타입이 `Z`인 Rocq 변수이며, `Vptrofs` `(Ptrofs.repr` `i)`는 `i`를 `val`로 _표현하는_ CompCert `val`입니다.

```coq (links := 16)
assert (Example: Archi.ptr64=false →
          ∀ n, Vptrofs (Ptrofs.repr n) = Vint (Int.repr n)). {
 intro Hx; try discriminate Hx. (* Archi.ptr64 = true인 경우를 위해 *)
  (* 32비트 C 시스템에서: *)
all:  intros.
all:  hint.
all:  autorewrite with norm.
all:  auto.
} clear Example.
```

이제 `forward_loop`의 하위 목표를 모두 증명할 차례입니다.

```coq
× (* 사전 조건이 루프 불변식을 함축함을 증명 *)
(* 여기를 채우세요 *) admit.
× (* 루프 본문이 불변식을 보존함을 증명 *)
(* 여기를 채우세요 *) admit.
(* 여기를 채우세요 *) Admitted.
☐
```

# `strcpy` 함수의 증명
%%%
tag := "Verif_strlib-lab111"
file := "Proof-of-the-strcpy-function"
number := false
%%%

## 연습문제: 별 2개, 표준 (strcpy\_then\_clause)
%%%
tag := "Verif_strlib-lab112"
number := false
%%%

다음 보조정리, 또는 이를 조금 바꾼 것이 `strcpy` 함수의 증명(_if_ 문의 _then_ 절)에서 쓸모가 있을 것입니다.

```coq (links := 17)
Lemma strcpy_then_clause:
  ∀ (wsh: share) (dest: val) (n: Z) (s: list byte),
  Zlength s < n →
  ¬ In Byte.zero s →
    data_at wsh (tarray tschar n)
      (map Vbyte (sublist 0 (Zlength s) s) ++
       upd_Znth 0 (Zrepeat Vundef (n - Zlength s))
         (Vint (Int.repr (Byte.signed (Znth (Zlength s) (s ++ [Byte.zero]))))))
      dest
  |-- data_at wsh (tarray tschar n)
        (map Vbyte (s ++ [Byte.zero]) ++
             Zrepeat Vundef (n - (Zlength s + 1)))
        dest.
Proof.
intros.
apply derives_refl'.
f_equal.
Check Zrepeat_app. (* 힌트: 이 보조정리가 쓸모 있을 것입니다. *)
Check upd_Znth_app1. (* 힌트: 이 보조정리가 쓸모 있을 것입니다. *)
Check app_Znth2. (* 힌트: 이 보조정리가 쓸모 있을 것입니다. *)
Check Znth_0_cons. (* 힌트: 이 보조정리가 쓸모 있을 것입니다. *)
(* 그 밖에 쓸모 있는 보조정리로는 map_app, app_assoc이 있습니다 *)
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (strcpy\_else\_clause)
%%%
tag := "Verif_strlib-lab113"
number := false
%%%

```coq (links := 18)
Lemma strcpy_else_clause: ∀ wsh dest n s i,
  Zlength s < n →
  ¬ In Byte.zero s →
  0 ≤ i < Zlength s + 1 →
  Znth i (s ++ [Byte.zero]) ≠ Byte.zero →
     data_at wsh (tarray tschar n)
      (upd_Znth i (map Vbyte (sublist 0 i s)
                       ++ Zrepeat Vundef (n - i))
             (Vint (Int.repr (Byte.signed (Znth i (s ++ [Byte.zero])))))) dest
  |-- data_at wsh (tarray tschar n)
      (map Vbyte (sublist 0 (i + 1) s)
           ++ Zrepeat Vundef (n - (i + 1))) dest.
Proof.
intros.
apply derives_refl'.
f_equal.
```

여기서 쓸모 있는 보조정리는 upd\_Znth\_app2, sublist\_split, repeat\_app', app\_Znth1, map\_app, app\_assoc, sublist\_len\_1입니다.

```coq
(* 여기를 채우세요 *) Admitted.
☐
```

## data\_at은 단사가 아닙니다!
%%%
tag := "Verif_strlib-lab114"
number := false
%%%

`Vundef` 값은 _초기화되지 않음_, _정의되지 않음_, 또는 _정의되어 있지만 신경 쓰지 않음_을 뜻합니다. 다음 보조정리를 생각해 봅시다.

```coq (links := 19)
Lemma data_at_Vundef_example:
  ∀ i n sh p,
    0 ≤ i < n →
  data_at sh (tarray tschar n)
          (Zrepeat (Vbyte Byte.zero) (i+1)
             ++ Zrepeat Vundef (n-(i+1))) p
 |--
  data_at sh (tarray tschar n)
          (Zrepeat (Vbyte Byte.zero) i
             ++ Zrepeat Vundef (n-i)) p.
Proof.
intros.
```

이 증명 목표의 뜻은 이렇습니다. 셀 `0` `≤` `j` `<` `i+1`이 0이고 셀 `i+1` `≤` `j` `<` `n`은 신경 쓰지 않는다면, 셀 `0` `≤` `j` `<` `i`가 0이고 셀 `i` `≤` `j` `<` `n`은 신경 쓰지 않는다는 더 약한 진술이 따라 나옵니다.

이제 `strcpy_then_clause`에서와 같은 기법으로 이것을 증명해 봅시다.

```coq (links := 20)
apply derives_refl'.
f_equal.
rewrite <- Zrepeat_app by lia.
replace (n-i) with (1 + (n-(i+1))) by lia.
rewrite <- Zrepeat_app by lia.
rewrite !app_assoc.
f_equal.
f_equal.
```

이런! 현재 증명 목표는 False입니다! 문제는 `derives_refl'`을 적용하지 말았어야 했다는 것입니다.

```coq (links := 21)
Abort.

Lemma data_at_Vundef_example:
  ∀ i n sh p,
    0 ≤ i < n →
  data_at sh (tarray tschar n)
          (Zrepeat (Vbyte Byte.zero) (i+1)
             ++ Zrepeat Vundef (n-(i+1))) p
 |--
  data_at sh (tarray tschar n)
          (Zrepeat (Vbyte Byte.zero) i
             ++ Zrepeat Vundef (n-i) ) p.
Proof.
intros.
rewrite <- Zrepeat_app by lia.
replace (n-i) with (1 + (n-(i+1))) by lia.
rewrite <- Zrepeat_app by lia.
rewrite <- !app_assoc.
Check split2_data_at_Tarray_app.
(*  forall (cs : compspecs) (mid n : Z) (sh : Share.t)
    (t : type) (v1 v2 : list (reptype t)) (p : val),
  Zlength v1 = mid ->
  Zlength v2 = n - mid ->
  data_at sh (tarray t n) (v1 ++ v2) p =
  data_at sh (tarray t mid) v1 p *
  data_at sh (tarray t (n - mid)) v2
    (field_address0 (tarray t n) ArraySubsc mid p)
*)
rewrite (split2_data_at_Tarray_app i) by list_solve.
rewrite (split2_data_at_Tarray_app 1) by list_solve.
rewrite (split2_data_at_Tarray_app i) by list_solve.
rewrite (split2_data_at_Tarray_app 1) by list_solve.
cancel.
Qed.
```

이건 왜 통했을까요? 더 간단한 예를 살펴봅시다.

```coq (links := 22)
Lemma cancel_example:
 ∀ sh i j p q,
   data_at sh tint (Vint i) p × data_at sh tint (Vint j) q
 |-- data_at sh tint (Vint i) p × data_at sh tint (Vundef) q.
Proof.
intros.
```

다음 줄의 주석을 풀고, 그 줄이 목표를 해결한다는 것을 확인해 보세요.

```coq
(* cancel. *)
```

`cancel`은 이것을 두 하위 목표로 나눕니다.

```coq
apply sepcon_derives.
-
```

첫 번째 하위 목표에서는 |--가 반사적이라는 사실을 이용합니다.

```coq
apply derives_refl.
-
```

두 번째 하위 목표에서는 _어떤_ 값이든 Vundef를 함의한다는 사실, 더 일반적으로는 임의의 CompCert 타입 t에 대해 _어떤_ 값이든 `default_val` `t`를 함의한다는 사실을 이용합니다.

```coq
apply stronger_default_val.
Qed.
```

이 이야기의 교훈은 이렇습니다.

```coq
data_at sh t a p |-- data_at sh t b p
```

를 증명할 때 (a=b)라면

```coq
apply derives_refl'; f_equal.
```

로 목표를 단순화할 수 있지만, a가 b보다 엄밀히 더 많이 정의되어 있다면 derives\_refl'은 적절하지 않습니다.

### 연습문제: 별 3개, 표준 (body\_strcpy)
%%%
tag := "Verif_strlib-lab115"
number := false
%%%

```coq (links := 23)
Lemma body_strcpy: semax_body Vprog Gprog f_strcpy strcpy_spec.
Proof.
start_function.
```

이 함수는 문자열에 첨자를 붙이므로 문자열을 추상적으로 다루지 _않습니다_. 따라서 `cstring`과 `cstringn`을 펼쳐야 합니다.

```coq (links := 24)
unfold cstring,cstringn in ×.
forward.
Intros.
forward_loop (EX i : Z,
  PROP (0 ≤ i < Zlength s + 1)
  LOCAL (temp _i (Vptrofs (Ptrofs.repr i)); temp _dest dest; temp _src src)
  SEP (data_at wsh (tarray tschar n)
        (map Vbyte (sublist 0 i s) ++ Zrepeat Vundef (n - i)) dest;
       data_at rsh (tarray tschar (Zlength s + 1)) (map Vbyte (s ++ [Byte.zero])) src)).
+ (* 사전 조건이 루프 불변식을 함의함을 증명 *)
(* 여기를 채우세요 *) admit.
+ (* 루프 본문을 증명 *)
```

이 증명의 `then` 절에서 Lemma strcpy\_then\_clause와 비슷하지만 똑같지는 않은 증명 목표에 다다를 수 있습니다. 그럴 때는 그 연습문제에서 썼던 증명 기법을 그대로 써 보면 좋을 것입니다. else 절과 strcpy\_else\_clause도 마찬가지입니다.

```coq
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준 (example\_call\_strcpy)
%%%
tag := "Verif_strlib-lab116"
number := false
%%%

`strcpy`를 호출하는 함수의 정확성을 증명하세요.

```
  int example_call_strcpy(void) {
    char buf[10];
    strcpy(buf,"Hello");
    return buf[0];
  }
```

```coq (links := 25)
Definition stringlit_1_contents := Hello' ++ [Byte.zero].

Definition example_call_strcpy_spec :=
 DECLARE _example_call_strcpy
  WITH gv: globals
  PRE [  ]
    PROP ()
    PARAMS() GLOBALS (gv)
    SEP (cstring Ews Hello' (gv ___stringlit_1))
  POST [ tint ]
    PROP ()
    RETURN (Vint (Int.repr (Z.of_N (Ascii.N_of_ascii "H"%char))))
    SEP (cstring Ews Hello' (gv ___stringlit_1)).

Lemma body_example_call_strcpy: semax_body Vprog Gprog
         f_example_call_strcpy example_call_strcpy_spec.
Proof.
start_function.
```

이 증명은 꽤 간단합니다. 먼저 forward\_call에 어떤 WITH 증인을 줄지 알아내세요. 힌트: strcpy\_spec 사전 조건의 SEP 절을 보고, 그 안의 `data_at`과 `cstring` 논리곱 항이 현재 단언과 어떻게 맞아떨어져야 하는지 살펴보세요.

둘째로, forward\_call 뒤에 `cstringn`을 펼치는 것을 잊지 마세요. 호출 뒤에는 `_buf` 배열에 직접 첨자를 붙이기 때문에 이 과정이 필요합니다.

```coq
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 4개, 표준, 선택 (body\_strcmp)
%%%
tag := "Verif_strlib-lab117"
number := false
%%%

```coq (links := 26)
Lemma body_strcmp: semax_body Vprog Gprog f_strcmp strcmp_spec.
(* 여기를 채우세요 *) Admitted.
☐
```

```coq
(* 2026-08-24 10:27 *)
```
