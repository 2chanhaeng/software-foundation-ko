import VersoManual
import SFVerso
import VC.Verif_sumarray.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Verif\\_sumarray: Verifiable C 소개" =>
%%%
tag := "Verif_sumarray"
file := "Verif_sumarray"
number := false
%%%

# Verified Software Toolchain
%%%
tag := "Verif_sumarray-lab11"
file := "Verified-Software-Toolchain"
number := false
%%%

Verified Software Toolchain은 C 프로그램의 기능적 정확성을 증명하기 위한 도구 모음으로, 다음으로 이루어져 있습니다.

* 분리 논리에 기반한 Verifiable C라는 _프로그램 논리_.

* 여러분이 자신의 프로그램에 프로그램 논리를 적용하도록 돕는 VST-Floyd라는 _증명 자동화 시스템_.

* Rocq로 작성된 건전성 증명. 이 증명은 여러분이 프로그램에 대해 증명한 성질이 무엇이든 C 소스 언어의 연산 의미론에 따른 어떤 실행에서도 실제로 성립함을 보장합니다. 게다가 이 증명은 검증된 최적화 C 컴파일러인 CompCert의 정확성 증명과 _합성_되므로, 어셈블리 언어 프로그램의 동작에 대한 보장도 얻을 수 있습니다.

_Software Foundations_의 이 권에서는 Verifiable C와 VST-Floyd를 사용해 C 프로그램이 올바름을 증명하는 방법을 가르칩니다. 그 과정에서 호어 논리와 분리 논리의 핵심 개념 몇 가지도 배우게 됩니다. 이 책은 VST의 건전성 증명은 다루지 _않습니다_(건전성 증명은 _Program Logics for Certified Compilers_ {anchorRef "Bib-Appel-2014"}[\[Appel 2014\]]라는 책에 설명되어 있습니다).

# 이 교재를 사용하는 방법
%%%
tag := "Verif_sumarray-lab12"
file := "How-to-use-this-textbook"
number := false
%%%

처음 두 장(이 장과 {ref "Verif_reverse"}[Verif\_reverse])은 Verifiable C의 기능을 하나씩 소개하며, 배열의 원소를 모두 더하는 프로그램과 연결 리스트를 뒤집는 프로그램이라는 두 가지 예제 C 프로그램으로 보여 줍니다. 이 장들은 각 단계의 증명 목표를 볼 수 있도록 Rocq에서 한 단계씩 실행해 가며 읽을 때 가장 잘 이해되며, HTML로 읽는 것은 그다지 유용하지 않습니다. 이 두 장은 VST와 함께 배포되는 _Verifiable C Reference Manual_, 즉 `VC.pdf`의 처음 48개 미니 장을 충실히 따라갑니다. 그 사본은 _Software Foundations_의 이 권과 함께 배포되는 것에서도 찾을 수 있습니다. 처음 두 장에는 연습문제가 없습니다.

_Software Foundations_의 이 _Verifiable C_ 권은 그 자체로 완결되어 있으므로 참조 매뉴얼 `VC.pdf`에서 무언가를 찾아볼 필요는 없을 것입니다. 하지만 이 교재에 필요한 범위를 넘어 Verifiable C의 기능을 사용하려면 `VC.pdf`가 매우 유용할 수 있습니다. SEE ALSO라는 말은 본문에서 다루는 기능을 참조 매뉴얼의 어느 장에서 다루는지 알려 줍니다.

나머지 7개 장은 _주로_ 연습문제입니다. 가장 좋은 학습 방법은 직접 해 보는 것이므로, 각 장에서는 작은 C 프로그램을 하나 제시하고 여러분이 직접 그것을 검증하도록 안내합니다. "종합 연습문제(capstone exercise)"는 외부 체이닝을 사용하는 해시 테이블을 검증하는 것입니다.

# 배열의 원소를 모두 더하는 C 프로그램
%%%
tag := "Verif_sumarray-lab13"
file := "A-C-program-to-add-up-an-array"
number := false
%%%

다음은 작은 C 프로그램 `sumarray.c`입니다.

```
    #include <stddef.h>

    unsigned sumarray(unsigned a[], int n) {
      int i; unsigned s;
      i=0;
      s=0;
      while (i<n) {
        s+=a[i];
        i++;
      }
      return s;
    }

    unsigned four[4] = {1,2,3,4};

    int main(void) {
      unsigned int s;
      s = sumarray(four,4);
      return (int)s;
    }
```

# 작업 흐름
%%%
tag := "Verif_sumarray-lab14"
file := "Workflow"
number := false
%%%

SEE ALSO: VC.pdf 3장(_Workflow_), 4장(_Verifiable C_), 5장(_clightgen_), 6장(_ASTs_)

`sumarray.c` 같은 C 프로그램을 검증하려면 먼저 CompCert 프런트엔드를 사용해 프로그램을 파싱하여 추상 구문 트리(AST)로 만듭니다. _Software Foundations_의 이 권에 있는 모든 장에 대해서는 우리가 이 작업을 미리 해 두었으므로 clightgen을 설치할 필요가 없습니다. 하지만 일반적으로는 다음과 같이 합니다.

```
   clightgen -normalize sumarray.c
```

`clightgen`은 CompCert 도구의 일부로, CompCert를 빌드할 때 ./configure를 실행하면서 -clightgen 옵션을 지정하면 설치됩니다.

`clightgen`의 출력은 소스 프로그램의 구문 트리를 기술하는 Rocq 귀납적 자료 구조를 담은 `sumarray.v` 파일입니다. 현재 디렉터리에 있는 `sumarray.v`를 열어서 살펴볼 수 있습니다.

# 검증해 봅시다!
%%%
tag := "Verif_sumarray-lab15"
file := "Let-s-verify"
number := false
%%%

SEE ALSO: VC.pdf 8장(_Functional model, API spec_)

이 파일 `Verif_sumarray.v`에는 프로그램 `sumarray.c`의 기능적 정확성에 대한 _명세_가 있고, 그 뒤에 프로그램이 명세를 만족한다는 증명이 이어집니다.

더 큰 프로그램이라면 보통 이것을 세 개 이상의 파일로 나눕니다.

* 함수형 모델(흔히 Rocq 함수의 형태)

* API 명세

* 함수 본문의 정확성 증명(파일 하나에 하나씩)

## 올바른 버전의 VST가 설치되어 있는지 확인하기
%%%
tag := "Verif_sumarray-lab16"
number := false
%%%

```coq (links := 1)
Require VC.Preface. (* 올바른 버전의 VST인지 확인합니다 *)
```

## 표준 상용구
%%%
tag := "Verif_sumarray-lab17"
number := false
%%%

모든 API 명세는 똑같은 표준 상용구로 시작합니다. 달라지는 것은 프로그램 이름뿐인데, 이 경우에는 `sumarray`입니다.

```coq (links := 2)
Require Import VST.floyd.proofauto.
Require Import VC.sumarray.
#[export] Instance CompSpecs : compspecs. make_compspecs prog. Defined.
Definition Vprog : varspecs. mk_varspecs prog. Defined.
```

첫 번째 줄은 Verifiable C와 그 증명 자동화 라이브러리인 _Floyd_를 불러옵니다. 두 번째 줄은 검증할 프로그램의 AST를 불러옵니다. 세 번째 줄은 AST에 있는 모든 struct와 union 정의를 처리하고, 네 번째 줄은 전역 변수 선언을 처리합니다.

## 함수형 모델
%%%
tag := "Verif_sumarray-lab18"
number := false
%%%

`sumarray.c`의 정확성을 증명하기 위해, 먼저 수열을 더하는 것의 _함수형 모델_을 작성합니다. 정수 리스트에 있는 모든 원소의 합은 리스트 폴드를 사용해 나타낼 수 있습니다.

```coq (links := 3)
Definition sum_Z : list Z → Z := fold_right Z.add 0.
```

그런 다음 함수형 모델의 성질을 증명합니다. 이 경우에는 `sum_Z`가 리스트 이어 붙이기와 어떻게 상호작용하는지를 증명합니다.

```coq (links := 4)
Lemma sum_Z_app:
  ∀ a b, sum_Z (a++b) =  sum_Z a + sum_Z b.
Proof.
  intros. induction a; simpl; lia.
Qed.
```

함수형 모델에 쓰이는 데이터 타입은 C 프로그램에서 쓰이는 정수, 튜플, 시퀀스와 연관 지을 방법만 있다면 어떤 종류의 수학이든 상관없습니다. 하지만 수학적 정수 `Z`와 32비트 모듈러 정수 `Int.int`가 관련되는 경우가 많습니다. 이 함수형 명세가 `sumarray.v`에도, Verifiable C 라이브러리의 어떤 것에도 의존하지 않는다는 점에 유의하세요. 이는 전형적이며 바람직한 일입니다. 함수형 모델은 C 프로그래밍이 아니라 수학에 관한 것이기 때문입니다.

# sumarray.c 프로그램의 API 명세
%%%
tag := "Verif_sumarray-lab19"
file := "API-spec-for-the-sumarray-c-program"
number := false
%%%

C 프로그램의 응용 프로그래머 인터페이스(API)는 헤더 파일에 표현됩니다. 헤더 파일에는 모듈의 기능을 어떻게 호출하는지 설명하는 함수 프로토타입과 자료 구조 정의가 들어 있습니다. Verifiable C에서 _API 명세_는 함수 프로토타입에 대응하는 일련의 _함수 명세_(`funspec`)로 작성합니다.

```coq (links := 5)
Definition sumarray_spec : ident × funspec :=
DECLARE _sumarray
 WITH a: val, sh : share, contents : list Z, size: Z
 PRE [ tptr tuint, tint ]
  PROP  (readable_share sh; 0 ≤ size ≤ Int.max_signed;
         Forall (fun x ⇒ 0 ≤ x ≤ Int.max_unsigned) contents)
  PARAMS (a; Vint (Int.repr size))
  SEP   (data_at sh (tarray tuint size) (map Vint (map Int.repr contents)) a)
 POST [ tuint ]
  PROP () RETURN (Vint (Int.repr (sum_Z contents)))
  SEP (data_at sh (tarray tuint size) (map Vint (map Int.repr contents)) a).
```

이 `DECLARE` 문은 `ident×funspec` 타입을 가집니다. 즉, 함수 이름(식별자 `_sumarray`)과 함수 명세를 연관 짓습니다. 식별자 `_sumarray`는 `clightgen`이 파싱한 C 프로그램에서 바로 가져온 것입니다. 궁금하다면 `sumarray.v`(`clightgen`의 출력)에서 `Definition` `_sumarray` `:=` `...`를 찾아보세요. `sumarray.v`의 뒷부분에서는 (구문 트리로 표현된) C 언어 함수 본문인 `Definition` `f_sumarray`도 볼 수 있습니다.

함수는 _사전 조건_과 _사후 조건_으로 명세합니다. `WITH` 절은 사전 조건과 사후 조건 양쪽에 나타날 수 있는 Rocq 값들에 대해 양화합니다. 사전 조건은 함수 매개변수(이 경우 `a`와 `size`)에 접근할 수 있고, 사후 조건은 반환값 `(sum_Z` `contents)`에 접근할 수 있습니다.

함수의 사전 조건, 사후 조건, 루프 불변식은 특정 프로그램 지점에서 변수와 메모리의 상태에 대한 _단언_입니다. 단언 `PROP(P)` `LOCAL(Q)` `SEP(R)`에서 나열 `P`에 있는 명제는 모두 Rocq 타입 `Prop`을 가집니다. 이 명제들은 프로그램 상태와 무관하게 참인 것들을 기술합니다. 위의 사전 조건에서 진술 `0` `≤` `size` `≤` `Int.max_signed`는 _변수_ `size`_를 양화하는 스코프 안에서만_ 참입니다. 이 변수는 `WITH`로 속박되며, `PRE` 단언과 `POST` 단언에 걸쳐 있습니다.

C 지역 변수에 무엇이 들어 있는지 기술하는 `LOCAL` 절은 문맥에 따라 다른 형태를 띱니다.

* 함수 사전 조건에서는 PROP/PARAMS/SEP를 씁니다. 즉, `PARAMS`는 C 함수 매개변수의 값을 (순서대로) 나열합니다.

* 함수 사후 조건에서는 함수의 반환값을 나타내기 위해 `RETURN(v)`를 씁니다.

* 함수 본문 안에서는 (단언과 불변식에서) 지역 변수(매개변수 포함)의 값을 기술하기 위해 `LOCAL`을 씁니다.

PARAMS든 RETURN이든 LOCAL이든, 우리가 이야기하는 것은 매개변수나 지역 변수에 담긴 _값_입니다. 일반적으로 C 스칼라 변수는 `val` 타입의 무언가를 담습니다. 이 타입은 CompCert에서 다음과 같이 정의됩니다.

```coq
Print val.
(*
 Inductive val: Type :=
 | Vundef: val
 | Vint: int -> val
 | Vlong: int64 -> val
 | Vfloat: float -> val
 | Vsingle: float32 -> val
 | Vptr: block -> ptrofs -> val. *)
```

단언 `PROP(P)` `LOCAL(Q)` `SEP(R)`에서 `SEP`의 논리곱 항들 `R`은 분리 논리의 _공간 단언_입니다. 예제의 사전 조건에는 SEP 논리곱 항이 하나뿐입니다. 바로 메모리의 주소 `a`에 다음 타입의 자료 구조가 있다고 말하는 `data_at` 단언입니다.

```
  array[size] of unsigned int;
```

이 자료 구조의 접근 권한은 `sh`이고, 배열의 내용은 시퀀스 `map` `Vint` `(map` `Int.repr` `contents)`입니다.

사후 조건은 `POST` `[` `tuint` `]`로 시작하며, 이는 이 함수가 `unsigned` `int` 타입의 값을 반환함을 나타냅니다. 이 사후 조건에는 `PROP` 진술이 없습니다. 즉, 함수에 진입할 때는 참이 아니었다가 지금 새로 성립하게 된 영원히 참인 사실은 없습니다.

`RETURN(v)`는 반환값 `v`를 지정하며, void 함수에는 `RETURN()`을 씁니다.

사후 조건의 `SEP` 절은 사전 조건에 있던 모든 공간 자원에서 해제된(free된) 것을 빼고 malloc된(할당된) 것을 더한 것을 언급합니다.

따라서 전체적으로 `sumarray`의 명세는 다음과 같습니다. "sumarray를 호출할 때마다, 다음을 만족하는 값 `a,` `sh,` `contents,` `size`가 존재한다. `sh`는 적어도 읽기 권한을 주고, `size`는 음이 아닌 32비트 부호 있는 정수로 표현 가능하며, 함수 매개변수 `_a`에는 값 `a`가, `_n`에는 `size`의 32비트 표현이 들어 있고, 메모리의 주소 `a`에 권한 `sh`로 `contents`를 담은 배열이 있다. 함수는 `sum_int(contents)`와 같은 값을 반환하며, 메모리의 배열은 변경하지 않은 채로 둔다."

## main()의 함수 명세
%%%
tag := "Verif_sumarray-lab20"
number := false
%%%

`main`의 함수 명세는 특별한 형태를 가지는데, 이는 아래의 _전역 변수와 main_ 절에서 다룹니다. 특히 그 사전 조건은 `main_pre`를 사용해 정의합니다.

```coq (links := 6)
Definition main_spec :=
 DECLARE _main
  WITH gv : globals
  PRE  [] main_pre prog tt gv
  POST [ tint ]
     PROP()
     RETURN (Vint (Int.repr (1+2+3+4)))
     SEP(TT).
```

이 사후 조건은 우리가 실제로 전역 배열 `four`의 원소를 모두 더했다는 것을 말합니다.

## 정수 오버플로
%%%
tag := "Verif_sumarray-lab21"
number := false
%%%

Verifiable C의 부호 있는 정수 산술에서는 오버플로가 일어나지 않음을 (시스템이 자동으로 증명하지 못한다면) 여러분이 증명해야 합니다. 부호 없는 정수의 경우 산술은 2^n을 법으로 하는 연산(n은 보통 32나 64)으로 취급되므로 오버플로가 문제 되지 않습니다. 함수 `Int.repr:` `Z` `→` `int`는 수학적 정수에서 (부호 확장된) 하위 32비트를 취해 32비트 정수로 잘라 냅니다. `Int.signed:` `int` `→` `Z`는 이를 다시 부호 있는 정수로 주입합니다.

`sumarray` 프로그램은 `s`와 배열 내용에는 부호 없는 산술을, `i`에는 부호 있는 산술을 사용합니다.

사후 조건은 반환되는 값이 `Int.repr` `(sum_Z` `contents)`임을 보장합니다. 그런데 모든 `s`의 합이 2^32보다 커서 그 합이 32비트 부호 있는 정수에 들어가지 않으면 어떻게 될까요? 그러면 `Int.unsigned(Int.repr` `(sum_Z` `contents))` `≠` `sum_Z` `contents`가 됩니다. 일반적으로 `Int.repr(x)`에 대한 주장이 _쓸모_ 있으려면 `0` `≤` `x` `≤` `Int.max_unsigned`나 `Int.min_signed` `≤` `x` `≤` `Int.max_signed`도 알아야 합니다. `sumarray`를 호출하는 쪽에서 사후 조건을 제대로 활용하려면 아마 `0` `≤` `sum_Z` `contents` `≤` `Int.max_unsigned`을 증명해야 할 것입니다.

# Gprog와 Vprog 묶기
%%%
tag := "Verif_sumarray-lab22"
file := "Packaging-the-Gprog-and-Vprog"
number := false
%%%

SEE ALSO: VC.pdf 9장(_Proof of the sumarray program_)

프로그램 전체의 정확성을 증명하려면 다음과 같이 합니다.

* 1\. 함수 API 명세들을 `Gprog`에 모읍니다.

* 2\. 각 함수가 자신의 API 명세를 만족함을 (`semax_body` 증명으로) 증명합니다.

* 3\. `semax_func` 증명으로 모든 것을 하나로 묶습니다.

첫 번째 단계는 쉽습니다.

```coq (links := 7)
(* API 명세를 모두 한데 묶습니다. *)
Definition Gprog := [sumarray_spec; main_spec].
```

`Gprog`에 들어 있는 것은 우리가 `DECLARE`로 만든 funspec들입니다. (여러 모듈로 이루어진 프로그램이라면 다른 곳에서 가져온 funspec도 포함할 것입니다.)

API 명세에는 `Gprog` 외에도 전역 변수의 타입 명세 리스트인 `Vprog`가 들어 있습니다. 이것은 위의 "상용구" 코드에서 `mk_varspecs` 택틱이 자동으로 계산해 둔 것입니다.

```coq
Print Vprog.
(*   = (_four, tarray tuint 4)  : varspecs *)
Print varspecs.
(*   = list (ident * type) *)
```

즉, `Vprog`는 C 언어의 각 전역 변수에 대해 그 이름과 C 언어 타입을 알려 줍니다.

# sumarray 프로그램의 증명
%%%
tag := "Verif_sumarray-lab23"
file := "Proof-of-the-sumarray-program"
number := false
%%%

이제 `sumarray()` 함수의 본문인 `f_sumarray`가 전역 문맥 `(Vprog,Gprog)`에서 `sumarray_spec`을 만족한다는 증명을 할 차례입니다.

```coq (links := 8)
Lemma body_sumarray: semax_body Vprog Gprog f_sumarray sumarray_spec.
```

여기서 `f_sumarray`는 `clightgen`이 파싱한 실제 함수 본문(C 코드의 AST)이며, `sumarray.v`에서 읽어 볼 수 있습니다. `body_sumarray`는 다음을 주장하는 것으로 읽을 수 있습니다. `Vprog`와 `Gprog`라는 문맥에서 함수 본문 `f_sumarray`는 자신의 명세 `sumarray_spec`을 만족한다. 문맥이 필요한 이유는 sumarray 함수가 전역 변수를 참조하거나(`Vprog`가 그 변수의 타입을 제공합니다) 전역 함수를 호출하는(`Gprog`가 그 함수의 API 명세를 제공합니다) 경우에 대비하기 위해서입니다.

이제 `body_sumarray`의 증명입니다.

```coq
Proof.
```

이 내용을 정적인 문서로 읽고 있다면, 좋아하는 Rocq 개발 환경으로 옮겨 가는 것을 고려해 보세요. 그러면 이 장의 나머지 부분을 택틱 하나하나 단계별로 실행하면서 각 지점의 증명 상태를 살펴볼 수 있습니다.

## start\_function
%%%
tag := "Verif_sumarray-lab24"
number := false
%%%

SEE ALSO: VC.pdf 10장(_start\_function_)

술어 `semax_body`는 함수 본문의 호어 삼중쌍 `Delta` `⊢` `{Pre}` `c` `{Post}`를 진술합니다. 여기서 `Pre`와 `Post`는 `funspec`에서 가져오고, `c`는 함수의 본문이며, 타입 문맥 `Delta`는 전역 타입 문맥 위에 함수의 매개변수 타입과 지역 변수 타입을 덧씌워 계산합니다.

이를 증명하기 위해 `start_function` 택틱으로 시작합니다. 이 택틱은 간단한 사전 정리 작업을 처리하고 증명해야 할 호어 삼중쌍을 드러내 줍니다.

```coq
start_function. (* semax_body 증명을 시작할 때는 항상 이렇게 합니다 *)
```

이제 줄 위에 보이는 가정 가운데 일부는 다음과 같습니다.

* `a,` `sh,` `contents,` `size`: `sumarray_spec`의 WITH 절에서 바로 가져온 것입니다.

* `Delta_specs`: Floyd의 증명 택틱이 전역 함수의 명세를 조회하는 문맥입니다.

* `Delta`: Floyd가 지역 변수와 전역 변수의 타입을 조회하는 문맥입니다.

* `SH,H,H₀`: `sumarray_spec` 사전 조건의 `PROP` 절에서 그대로 가져온 것입니다.

줄 위에는 _약어_도 두 개 있는데, 바로 `POSTCONDITION`과 `MORE_COMMANDS`입니다. 이에 대해서는 아래에서 다룹니다.

## 순방향 기호 실행
%%%
tag := "Verif_sumarray-lab25"
number := false
%%%

SEE ALSO: VC.pdf 11장(_forward_).

우리는 순방향 기호 실행으로 호어 논리 증명을 합니다. 이 함수 본문의 시작 지점에서 증명 목표는 문 `(i=0;` `...more` `commands...)`에 대한 호어 삼중쌍입니다. `{P}(i=0;...more...){R}`의 순방향 호어 논리 증명에서는 먼저 다음 순차 규칙을 적용할 수 있을 것입니다.

```
    {P}(i=0;){Q}  {Q}(...more...){R}
    ---------------------------------
    {P}(i=0;...more...){R}
```

단, 이는 적절한 단언 `Q`를 유도할 수 있다고 가정할 때의 이야기입니다. 여러 종류의 문(대입, return, break, continue)에 대해서는 `forward` 택틱이 `Q`를 자동으로 유도해 주는데, 이 택틱은 최강 사후 조건 방식의 증명 규칙을 적용합니다. 이제 `forward` 택틱을 적용해 봅시다.

```coq
forward. (* i = 0; *)
```

현재 증명 목표의 사전 조건, 즉 `semax`의 두 번째 인자를 보세요. 이것은 `PROP(...)` `LOCAL(...)` `SEP(...)` 형태입니다. 이 사전 조건은 `i=0;`의 _사후 조건_이기도 합니다. 이것은 `i=0;`의 _사전 조건_과 거의 같지만 한 가지가 다릅니다. 이제 우리는 `i`가 `0`과 같다는 것을 알고 있으며, 이 사실은 `LOCAL` 부분에 `temp` `_i` `(Vint` `(Int.repr` `0))`로 표현되어 있습니다.

```coq
Check 0. (* : Z,   수학적 정수 0. *)
Check (Int.repr 0). (* : int,   0을 나타내는 32비트 정수. *)
Check (Vint (Int.repr 0)). (* : val,   CompCert 값의 타입 *)
Check (temp _i (Vint (Int.repr 0))). (* : localdef,  LOCAL 단언의 타입 *)
```

## abbreviate, MORE\_COMMANDS, POSTCONDITION
%%%
tag := "Verif_sumarray-lab26"
number := false
%%%

큰 함수를 따라 순방향 기호 실행(순방향 Floyd/호어 증명)을 할 때는 보통 증명의 하위 목표에 함수 본문 전체가 보이기를 원하지 않습니다. 그래서 시스템은 Rocq의 암묵적 인자라는 마법을 이용해 몇 가지를 약어로 줄여 줍니다.

```coq
Check @abbreviate.
(*   : forall A : Type, A -> A *)
About abbreviate.
(*   Arguments A, x are implicit and maximally inserted  . . . *)
```

여기서 `abbreviate`는 그저 항등 함수인데, 인자 _두 개 모두_ 암묵적임을 알 수 있습니다!

MORE\_COMMANDS의 실제 내용을 살펴보려면 이렇게 하면 됩니다.

```coq
unfold abbreviate in MORE_COMMANDS.
```

또는 다음과 같이 해도 됩니다.

```coq
subst MORE_COMMANDS; unfold abbreviate.
```

마찬가지로 POSTCONDITION을 보려면 이렇게 하면 됩니다.

```coq
unfold abbreviate in POSTCONDITION.
```

## 힌트
%%%
tag := "Verif_sumarray-lab27"
number := false
%%%

VST 증명 상태 어디에서든 `hint` 택틱은 증명을 진척시키는 데 도움이 될 제안을 (가능하다면) 출력합니다. 이 장의 사례 연구를 단계별로 실행하면서 아무 지점에나 `hint`를 넣어 무엇이라고 하는지 보세요.

```coq
hint.
```

그런 다음 힌트는 지우세요! (증명을 다시 실행하는 속도를 느리게 하니까요.)

여기서 힌트는 `abbreviate_semax`를 사용하라고 제안하는데, 이 택틱은 위에서 한 `unfold` `abbreviate`를 되돌립니다. 사실 이것은 선택 사항입니다. `abbreviate_semax`를 하지 않으면 다음 `forward` 택틱이 대신 해 줍니다.

```coq
abbreviate_semax.
hint.
```

이번에는 힌트가 'forward'를 시도해 보라고 제안합니다.

## 또 하나의 대입문을 forward로 지나가기
%%%
tag := "Verif_sumarray-lab28"
number := false
%%%

```coq
forward. (* s = 0; *)
```

`forward` 택틱은 대입문, break, continue, return에 대해 동작합니다.

## while 루프와 forward\_while
%%%
tag := "Verif_sumarray-lab29"
number := false
%%%

SEE ALSO: VC.pdf 13장(_if, while, for_)과 14장(_while loops_).

`while` 루프를 따라 기호 실행을 하려면 `forward_while` 택틱을 사용합니다. 이때 루프 불변식을 제공해야 합니다.

```coq (links := 9)
forward_while
 (EX i: Z,
   PROP  (0 ≤ i ≤ size)
   LOCAL (temp _a a;
          temp _i (Vint (Int.repr i));
          temp _n (Vint (Int.repr size));
          temp _s (Vint (Int.repr (sum_Z (sublist 0 i contents)))))
   SEP   (data_at sh (tarray tuint size) (map Vint (map Int.repr contents)) a)).
```

루프 불변식은 단언이며, 거의 항상 `EX...PROP(...)LOCAL(...)SEP(...)`처럼 존재 양화사의 형태를 띱니다. 루프의 각 반복은 어떤 반복 변수(들)의 서로 다른 값으로 특징지어지는 상태를 가지며, `EX`가 그 값을 속박합니다.

`forward_while`은 하위 목표 네 개를 남깁니다. 여기서는 각각에 - 불릿을 붙여 구분합니다.

```coq
- hint.
```

첫 번째 하위 목표는 현재 단언(사전 조건)이 루프 불변식을 함축함을 증명하는 것입니다.

## 분리 논리 함축 증명하기
%%%
tag := "Verif_sumarray-lab30"
number := false
%%%

SEE ALSO: VC.pdf 15장(_PROP LOCAL SEP_)과 16장(_Entailments_)

이 증명 목표는 _함축_(entailment) `ENTAIL` `Delta,` `P` `|--` `Q`이며, "문맥 `Delta`에서 `P`를 만족하는 모든 상태는 `Q`도 만족한다"는 뜻입니다.

이 경우 함축의 오른쪽은 존재 양화되어 있습니다. 즉, (다른 것들과 더불어) `temp` `_i` `(Vint` `(Int.repr` `i))`를 만족하는, 다시 말해 C 변수 `_i`가 값 `i`를 담고 있게 하는 값 `i`가 존재한다고 말합니다. 그런데 함축의 왼쪽은 `temp` `_i` `(Vint` `(Int.repr` `0))`, 즉 C 변수 `_i`가 0을 담고 있다고 말합니다.

이는 다음 상황과 비슷합니다.

```coq (links := 10)
Set Nested Proofs Allowed.
Goal ∀ (f: Z→Z) (x: Z), f(x)=0 → ∃ i:Z, f(x)=i.
  intros.
```

이런 목표를 증명하려면 Rocq의 "exists" 택틱을 사용해 `i`에 해당하는 값을 제시합니다.

```coq
  ∃ 0.
  auto.
Qed.
```

분리 논리 함축에서는 `Exists` 택틱으로 양화된 변수에 해당하는 값을 제시해 오른쪽의 `EX`를 증명할 수 있습니다.

```coq
  Exists 0. (* |-- 오른쪽의 존재 양화를 인스턴스화합니다   *)
```

이제 오른쪽에서 `i`가 `0`으로 바뀌었음에 유의하세요.

함축을 증명할 때는 보통 `entailer!` 택틱을 사용해 함축을 최대한 단순화합니다. 많은 경우에는 이것만으로 함축이 완전히 증명되기도 합니다.

```coq
  entailer!.
```

이 경우에는 완전히 해결되지만, 다른 경우에는 entailer!가 여러분이 증명해야 할 하위 목표를 남깁니다.

## 루프 조건식의 타입 검사
%%%
tag := "Verif_sumarray-lab31"
number := false
%%%

```coq
- hint.
```

`forward_while`의 두 번째 하위 목표는 언제나 루프 조건식이 비정상 종료 없이 평가될 수 있음을 증명하는 것입니다. 즉, 조건식이 참조하는 모든 변수가 존재하고 초기화되어 있으며, 0으로 나누지 않는다는 것 등입니다.

우리는 이것을 "타입 검사 조건"이라고 부르며, 술어 `tc_expr`로 나타냅니다. 이 경우 실행되어야 하는 것은 while 루프 조건식 `i<n`이므로, 함축의 오른쪽에 `tc_expr` `Delta` `(!` `(_i` `<` `_n))`이 보입니다.

이런 `tc_expr` 목표는 `entailer!`로 자동으로 해결되는 경우가 아주 많습니다.

```coq
  entailer!.
```

실제로 이 하위 목표는 해결됩니다.

## 루프 본문이 루프 불변식을 보존함을 증명하기
%%%
tag := "Verif_sumarray-lab32"
number := false
%%%

```coq
- hint.
```

`forward_while`의 세 번째 하위 목표는 루프 본문이 루프 불변식을 보존함을 증명하는 것입니다. 루프 본문을 따라 순방향 기호 실행을 해야 합니다.

SEE ALSO: VC.pdf 17장(_Array subscripts_)

루프 본문이 시작하는 지점의 증명 목표를 살펴보세요. 줄 위에 변수 `i`가 있는데, 이는 `forward_while`이 루프 불변식의 존재 양화 `EX` `i:Z`로부터 자동으로 도입한 것입니다.

루프 본문의 첫 번째 C 명령은 배열 첨자 접근 `_x` `=` `a[_i];` 입니다. 이 문을 증명하려면 `forward` 택틱이 `i`가 배열의 범위 안에 있음을 증명할 수 있어야 합니다. `forward`를 시도하면 실패합니다.

```coq
Fail forward. (* x = ai *)
```

`forward`는 실패하면서, 먼저 `0` `≤` `i` `<` `Zlength` `contents`를 증명 가능하게 만들라고 알려 줍니다. 이 보조 사실은 배열 첨자 `i`가 배열 `a`의 범위 안에 있음을 증명하는 데 도움이 됩니다. 즉, 이를 함의할 만큼 강한 사실을 단언하고 증명하라고 요구하는 것입니다.

줄 위에는 `0<=i`와 `i<size`가 있으므로 `Zlength` `contents` `=` `size`를 증명할 수 있다면 충분할 것입니다. 안타깝게도 `assert` `(Zlength` `contents` `=` `size)`를 하는 것으로는 잘 되지 않는데, 줄 위에 이를 증명할 만큼의 정보가 없기 때문입니다.

SEE ALSO: VST.pdf, "assert\_PROP" 장

`Zlength` `contents` `=` `size`를 증명하는 데 필요한 정보는 현재 `semax` 목표의 _사전 조건_에서 얻을 수 있습니다. 사전 조건에는 다음이 있습니다.

```
   data_at sh (tarray tuint size) (map Vint (map Int.repr contents)) a
```

`data_at` 술어는 배열의 "contents" 리스트 길이가 배열의 크기와 정확히 같음을 항상 강제합니다.

사전 조건의 사실을 단언에 활용하려면 `assert_PROP`을 사용합니다.

```coq (links := 11)
assert_PROP (Zlength contents = size). {
```

증명 목표는 함축으로, 왼쪽에는 현재 사전 조건이, 오른쪽에는 증명해야 할 명제가 있습니다. 늘 그렇듯이 함축을 증명할 때는 `entailer!` 택틱으로 증명 목표를 단순화합니다.

```coq
  entailer!.
```

실제로 `entailer!`가 거의 모든 일을 해냈습니다. `entailer!`가 어떻게 했는지 보고 싶다면 마지막 단계를 되돌리고 다음 두 택틱을 사용해 보세요: `go_lower.` `saturate_local.` `go_lower`가 하는 일은 함축의 PROP 부분과 LOCAL 부분을 처리하는 것이고, `saturate_local`은 왼쪽의 `mpred`들로부터 유도할 수 있는 명제적 사실을 모두 유도해 줄 위에 올려 둡니다. 이 경우 줄 위에는 `Zlength` `(unfold_reptype` `(map` `Vint` `(map` `Int.repr` `contents)))` `=` `size`가 생기는데, 이것이 바로 우리에게 필요한 사실입니다.

```coq
  hint.
```

`hint`는 이 목표 `Zlength` `contents` `=` `Zlength` `(map` `Vint` `(map` `Int.repr` `contents))`를 `list_solve`로 풀 수 있다고 제안합니다. 실제로 `list_solve`는 `Zlength,` `map,` `sublist,` 등 리스트 연산자 사이의 상호작용에 대해 많은 것을 알고 있습니다.

아니면 목표를 "손으로" 풀 수도 있습니다.

```coq
  do 2 rewrite Zlength_map. reflexivity.
}
hint.
```

이제 줄 위에 `Zlength` `contents` `=` `size`가 있으므로 배열 첨자 접근 문을 `forward`로 지나갈 수 있습니다.

```coq
forward. (* x = a[i]; *)
```

이제 루프 본문의 나머지 부분을 `forward`로 지나갑니다.

```coq
forward. (* s += x; *)
forward. (* i++; *)
```

SEE ALSO: VC.pdf 18장(_At the end of the loop body_)

루프 본문의 끝에 도달했으니, 이제 _현재 사전 조건_(루프 본문의 사후 조건이기도 합니다)이 루프 불변식을 함축함을 증명할 차례입니다.

```coq (links := 12)
 Exists (i+1).
 entailer!.
 f_equal. f_equal.
```

여기서 증명 목표는 다음과 같습니다.

```
   sum_Z (sublist 0 (i + 1) contents) =
   sum_Z (sublist 0 i contents) + Znth i contents
```

이를 단계별로 증명하겠습니다.

```
   sum_Z (sublist 0 (i + 1) contents) =
   sum_Z (sublist 0 i contents ++ sublist i (i+1) contents) =
   sum_Z (sublist 0 i contents) + sum_Z (sublist i (i+1) contents) =
   sum_Z (sublist 0 i contents) + sum_Z (Znth i contents :: nil) =
   sum_Z (sublist 0 i contents) + Znth i contents
```

```coq (links := 13)
 rewrite (sublist_split 0 i (i+1)) by lia.
 rewrite sum_Z_app. rewrite (sublist_one i) by lia.
 simpl. lia.
```

루프가 끝난 뒤의 사전 조건은 루프 불변식과 루프 조건식의 부정의 논리곱입니다.

SEE ALSO: VC.pdf 19장(_Returning from a function_)

```coq
- hint.
```

`return` 문은 언제든 `forward`로 지나갈 수 있습니다. 그 결과로 얻는 증명 목표는 현재 사전 조건이 함수의 사후 조건을 함의한다는 함축입니다.

```coq
forward. (* return s; *)
```

여기서는 함수 본문의 사후 조건이 함수 명세가 요구하는 사후 조건을 함축함을 증명합니다.

```coq
entailer!.
hint.
autorewrite with sublist in *⊢.
hint.
autorewrite with sublist.
hint.
reflexivity.
Qed.
```

# 전역 변수와 main()
%%%
tag := "Verif_sumarray-lab33"
file := "Global-variables-and-main"
number := false
%%%

SEE ALSO: VC.pdf 20장(_Global variables and main_)

```coq (links := 14)
(* 초기화된 extern 전역 배열 "_four"의 내용 *)
Definition four_contents := [1; 2; 3; 4].

Lemma body_main:  semax_body Vprog Gprog f_main main_spec.
Proof.
  start_function.
```

C 프로그램에는 extern 전역 변수가 있을 수 있는데, 명시적인 초기화식을 가질 수도 있고 암묵적으로 0으로 초기화될 수도 있습니다. 전역 변수는 메모리에 존재하므로 분리 논리 술어로 기술해야 합니다. 이 술어는 funspec의 사전 조건과 사후 조건의 SEP 부분을 통해 한 함수에서 다른 함수로 전달되는 "자원"입니다. 처음에는 모든 전역 변수 자원이 `main` 함수의 사전 조건으로 이 함수에 전달됩니다. 내장 연산자 `main_pre`는 프로그램의 모든 전역 선언을 살펴보고 `main`의 이 사전 조건을 계산합니다.

이 프로그램에는 전역 변수가 하나 있습니다.

```
    unsigned four[4] = {1,2,3,4};
```

그리고 현재 증명 목표의 사전 조건에서 이 변수의 SEP 단언을 볼 수 있습니다.

```
   data_at Ews (tarray tuint 4)
           (map Vint [Int.repr 1; Int.repr 2; Int.repr 3; Int.repr 4])
           (gv _four)
```

SEE ALSO: VC.pdf 21장(_Function calls_)

이제 함수 호출 `s` `=` `sumarray(four,4);`를 증명할 준비가 되었습니다. `forward_call` 택틱을 사용하며, 인자로는 호출되는 함수의 funspec에 있는 WITH 절을 인스턴스화하는 값들의 튜플을 제공해야 합니다. `DECLARE` `_sumarray`에서 `WITH` 절은 `WITH` `a:` `val,` `sh` `:` `share,` `contents` `:` `list` `Z,` `size:` `Z`입니다. 따라서 `forward_call`의 인자는 `(val` `×` `share` `×` `list` `Z` `×` `Z)` 타입의 4-튜플이어야 합니다.

```coq (links := 15)
forward_call (*  s = sumarray(four,4); *)
  (gv _four, Ews, four_contents, 4).
```

`forward_call`의 하위 목표는 `sumarray` 함수 사전 조건의 PROP 부분을 증명하는 것입니다.

```coq
repeat constructor; computable.
```

이제 함수 호출을 지났으므로 return 문을 forward로 지나갈 수 있습니다.

```coq
forward. (* return s; *)
Qed.
```

# 모든 함수를 하나로 묶기
%%%
tag := "Verif_sumarray-lab34"
file := "Tying-all-the-functions-together"
number := false
%%%

SEE ALSO: VC.pdf 22장(_Tying all the functions together_)

C 프로그램은 입출력을 수행해 바깥 세계의 상태에 영향을 줄 수 있습니다. 이 상태는 "외부 명세"인 `Espec`으로 (추상적으로) 기술됩니다. sumarray 프로그램은 입출력을 전혀 하지 않으므로 자명한 `Espec`을 사용할 수 있습니다. 이것을 다음과 같이 (아래의 `prog_correct` 보조정리에 있는) `semax_prog` 증명에 제공합니다.

```coq
#[export] Existing Instance NullExtension.Espec.
```

이것은 _타입클래스 인스턴스_입니다. 타입클래스에 익숙하지 않더라도 걱정하지 마세요. 그냥 무시해도 되는 "상용구"로 여기면 됩니다.

C 프로그램 전체는 모든 함수가 각자의 funspec을 만족하면 올바르다고 증명됩니다. 우리는 (그 명세에 의존하는) 모든 함수를 `Gprog` 정의에 나열해 두었습니다. 판단 `semax_prog` `prog` `Vprog` `Gprog`는 "`varspecs`가 `Vprog`이고 funspec이 `Gprog`인 프로그램 `prog`에서, `Gprog`에 언급된 모든 함수는 실제로 자신의 명세를 만족한다"는 뜻입니다.

```coq (links := 16)
Lemma prog_correct: semax_prog prog tt Vprog Gprog.
Proof.
prove_semax_prog.

semax_func_cons body_sumarray.
semax_func_cons body_main.
Qed.
```

# 추가로 권장하는 읽을거리
%%%
tag := "Verif_sumarray-lab35"
file := "Additional-recommended-reading"
number := false
%%%

권장: VC.pdf 23-49장(_Pointer comparisons_까지)을 읽어 보세요.

```coq
(* 2026-08-24 10:27 *)
```
