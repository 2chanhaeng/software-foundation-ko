import VersoManual
import SFVerso

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Postscript: 후기와 참고 문헌" =>
%%%
tag := "Postscript"
file := "Postscript"
number := false
%%%

C 프로그램을 직접 검증해 보고 싶다면, 다음 Verifiable C 증명들에서 아이디어를 얻을 수 있습니다.

* SHA-2 암호 해싱 {anchorRef "Bib-Appel-2015"}[\[Appel 2015\]]

* HMAC 암호 인증 {anchorRef "Bib-Beringer-2015"}[\[Beringer 2015\]]

* HMAC-DRBG 암호학적 난수 생성 {anchorRef "Bib-Ye-2017"}[\[Ye 2017\]]

* 동시성 메시징 시스템 {anchorRef "Bib-Mansky-2017"}[\[Mansky 2017\]]

* 세대별 복사 가비지 컬렉터 {anchorRef "Bib-Wang-2019"}[\[Wang 2019\]]

* 빈(bin) 기반 malloc/free 시스템 {anchorRef "Bib-Appel-and_Naumann_2020"}[\[Appel and Naumann 2020\]]

* AES 암호화, B+ 트리, B+ 트리로 이루어진 트라이(출판되지 않은 석사 학위 논문 또는 학부 졸업 논문).

# 작은 예제
%%%
tag := "Postscript-lab229"
file := "Small-examples"
number := false
%%%

VST 배포판에는 Verifiable C 의 여러 기능과 기법을 보여 주는 작은 C 프로그램이 많이 담긴 `progs` 디렉터리가 들어 있습니다. VST 가 표준 위치에 설치되어 있다면, 이 디렉터리는

```
`coqc -where`/user-contrib/VST
```

의 하위 디렉터리로 찾을 수 있습니다.

# 모듈
%%%
tag := "Postscript-lab230"
file := "Modules"
number := false
%%%

.c 파일과 .h 파일로 이루어진 여러 모듈짜리 C 프로그램을 검증하기 위한 VST 모듈 시스템의 초기 버전은 {anchorRef "Bib-Beringer-2019"}[\[Beringer 2019\]]에 설명되어 있습니다. 검증된 소프트웨어 단위(VSU)를 사용하는 새 버전은 VST 와 함께 배포되는 progs/VSUpile 에서 시연합니다. {anchorRef "Bib-Beringer-2019"}[\[Beringer 2019\]]의 설명은 progs/VSUpile 의 증명과 대체로 들어맞지만, 데이터 추상화는 이 권의 VSU 장들에서 설명한 방법으로 다룹니다.

# 입력/출력
%%%
tag := "Postscript-lab231"
file := "Input-output"
number := false
%%%

Verifiable C 논리로 입출력을 증명할 때에는, 바깥 세계의 상태를 SEP 절 안의 자원으로 취급하여 메모리 속 논리곱 항들과 나란히(하지만 분리하여) 둡니다. 증명된 예제는 `progs/io.c,` `progs/io_mem.c`와 그 증명 파일인 `progs/verif_io.v,` `progs/verif_io_mem.v`에 있습니다. 이 개념들을 설명하는 연구 논문으로는 {anchorRef "Bib-Koh-2020"}[\[Koh 2020\]]과 {anchorRef "Bib-Mansky-2020"}[\[Mansky 2020\]]이 있습니다.

# 둘러보기
%%%
tag := "Postscript-lab232"
file := "Looking-around"
number := false
%%%

프로그램 검증 시스템이 VST 하나만 있는 것은 아닙니다. 어떤 시스템을 쓸지 어떻게 정해야 할까요?

## 정적 분석기
%%%
tag := "Postscript-lab233"
number := false
%%%

프로그램의 _안전성_을 검사하려는 _정적 분석기_는 여기에 다 나열할 수 없을 만큼 많습니다. 프로그램이 비정상 종료하는가? 배열의 범위를 벗어나 접근하거나, 초기화되지 않은 포인터를 역참조하는가? 같은 것을 검사하지요. 정적 분석기는 소프트웨어 공학에서 쓸모가 있지만, 두 가지 큰 한계가 있습니다.

* 정적 분석기는 _기능적 정확성_, 즉 프로그램이 올바른 답을 내는지, 또는 올바른 동작으로 상호작용하는지를 검증하지 않습니다.

* 정적 분석기는 불완전합니다. 예를 들어 `a[i]`가 범위 안의 배열 접근임을 증명하려면 `0` `≤` `i` `<` `N`임을 증명해야 합니다. 정적 분석기가 이를 프로그램 흐름에서 추론해 낼 수 있는 경우도 있지만, 일반적으로 이것은 기능적 정확성 성질이어서 증명하려면 정교한 불변식이 필요할 수 있습니다.

## 기능적 정확성 검증기 — 함수형 언어
%%%
tag := "Postscript-lab234"
number := false
%%%

정확성이 증명된 소프트웨어를 작성하는 좋은 방법 하나는 순수 함수형 프로그램 논리로 프로그래밍하고, 고차 논리를 써서 정확성을 증명하는 것입니다. 예를 들면 다음과 같습니다.

* Rocq 로 순수 함수형 프로그램을 작성하고, Rocq 에서 정확성을 증명한 다음, Stdlib 에서 OCaml 이나 Haskell 로 추출합니다. Software Foundations 3권 Verified Functional Algorithms 를 참고하세요.

* Isabelle/HOL 같은 HOL(고차 논리, Higher-order Logic) 시스템에서도 똑같이 할 수 있습니다. 함수형 프로그램을 작성하고, 정확성을 증명하고, 추출하고, 컴파일하면 됩니다.

* Haskell 프로그램을 작성해 `ghc`로 컴파일하고, hs-to-coq {anchorRef "Bib-Spector-Zabusky-2018"}[\[Spector-Zabusky 2018\]]를 사용해 Rocq 로 가져와 검증할 수도 있습니다.

* ACL2 는 1차 논리를 사용하는 오래된 시스템입니다. 표현력이 떨어져서 다형성이나 양화를 쓸 수 없지만, 산업계에서 ACL2 를 성공적으로 적용한 사례가 많습니다.

## 기능적 정확성 검증기 — 명령형 언어
%%%
tag := "Postscript-lab235"
number := false
%%%

함수형 프로그래밍에는 한계가 있습니다. 가비지 컬렉터가 필요한데, 가비지 컬렉터는 보통 명령형 언어로 작성되니 그 정확성은 어떻게 증명했을까요? 함수형 언어에서는 지연 시간이 짧은 코드를 만들기(그리고 그에 관해 추론하기)나 저수준 기본 연산에 접근하기가 더 어려운 경우가 많습니다. 이런저런 이유로, 어떤 소프트웨어는 여전히 C 같은 저수준 명령형 언어로 작성됩니다.

(가비지 컬렉터가 필요한) 고수준 명령형 언어를 위한 검증기도 있습니다. 예를 들어 Dafny {anchorRef "Bib-Leino-2010"}[\[Leino 2010\]]은 호어 논리 방식의 검증을 위한 언어이자 도구입니다. 배우기가 비교적 쉽고 쓰기에도 우아합니다.

가변 참조와 배열을 갖춘 ML 도 고수준 명령형 언어입니다. CFML 은 Rocq 에서 분리 논리를 사용해 명령형 ML 프로그램에 관해 추론하는 시스템으로 {anchorRef "Bib-Chargueraud-2010"}[\[Chargueraud 2010\]], 곧 _Software Foundations_의 다른 권에서 다룰 예정입니다. CakeML 은 HOL 에서 ML 프로그램을 증명하는(그리고 올바르게 컴파일하는) 시스템입니다 {anchorRef "Bib-Kumar-2014"}[\[Kumar 2014\]].

## 기능적 정확성 검증기 — C
%%%
tag := "Postscript-lab236"
number := false
%%%

대표적인 _저수준 명령형 언어_인 C 에는 여러 시스템이 있습니다.

* Frama-C ([https://frama-c.com/](https://frama-c.com/))

* VeriFast {anchorRef "Bib-Jacobs-2011"}[\[Jacobs 2011\]]

* VST(이 권의 주제).

(여러분이 보았듯이) 증명 스크립트가 프로그램과 분리되어 있는 VST 와 달리, Frama-C 와 VeriFast 에서는 프로그램 안에 단언과 불변식을 끼워 넣어 프로그램을 증명합니다. 그러면 도구가 검증을 자동으로 완료하거나, 그러지 못하면 어떤 단언이 실패했는지 알려 주므로 단언과 불변식을 고쳐 다시 시도할 수 있습니다.

이 세 시스템에는 각각 함수 명세, 단언, 불변식을 표현하는 단언 언어가 있습니다.

* 여러분이 보았듯이 VST 에서는 그 언어가 Rocq 에 내장된 분리 논리 언어(PROP/LOCAL/SEP)이므로, PROP, LOCAL, SEP 절 모두에서 귀납적 구성의 계산법(Calculus of Inductive Constructions, CiC)의 표현력을 온전히 활용할 수 있습니다. 이 접근법이 지닌 표현력의 간단한 예를 이미 보았습니다. {ref "Hashfun"}[Hashfun]에서는 평범한 Rocq 증명을 사용하고, 그 증명을 {ref "Verif_hash"}[Verif\_hash]의 분리 논리 증명에 직접 연결할 수 있었지요.

* Frama-C 는 C 구문으로 표현되는 더 약한 단언 언어를 사용합니다. 추론에 쓰기에는 훨씬 약한 논리이고, Rocq 같은 범용 논리(와 증명 보조기)에 직접 연결되지도 않습니다. 또한 Frama-C 는 분리 논리가 아니어서 자료 구조에 관해 추론하기가 어려울 수 있습니다.

* VeriFast 는 Dafny 와 비슷한 유능한 논리를 사용합니다. 단순한 호어 논리가 아니라 분리 논리이므로 오히려 더 유능하지요. 덕분에 자료 구조에 관해 추론할 수 있습니다. 단언 언어가 C 와 비슷한 구문으로 인위적으로 제한되지도 않습니다. 아쉽게도 VeriFast 의 단언 언어는 범용 논리(와 증명 보조기)에 연결되어 있지 않습니다. 그래서 정제 증명(이 C 프로그램이 저 함수형 모델을 구현한다)은 할 수 있지만, 함수형 모델의 성질에 관해 추론하기는 그리 쉽지 않습니다.

## 기초적 건전성
%%%
tag := "Postscript-lab237"
number := false
%%%

소스 프로그램에 관해 형식적으로 추론하는 것은 좋은 일입니다. 하지만 소스 프로그램이 올바르다는 것을 증명하고 나면, 그 프로그램이 올바르게 컴파일된다는 것은 어떻게 알 수 있을까요? 다시 말해,

* 컴파일러에 버그가 없어야 하고,

* 컴파일러가 소스 언어의 의미론의 세부 사항 하나하나에서 검증기와 일치해야 합니다.

위에서 설명한 모든 시스템 가운데 이 연결을 기계로 검사한 증명으로 처음부터 끝까지 이어 줄 수 있는 것은 VST 와 CakeML 뿐입니다.

# 맺음말
%%%
tag := "Postscript-lab238"
file := "Conclusion"
number := false
%%%

이 권에서는 저수준 명령형 언어의 형식 검증을 맛보았습니다. C 는 검증을 염두에 두고 설계된 언어가 아니어서 까다로운 구석과 별난 특성이 많고, 검증 도구가 이를 늘 감춰 줄 수는 없습니다. 하지만 C 는 다양한 프로그래밍 패러다임을 표현할 수 있는 일종의 _공용어_이고, Verifiable C 는 그런 프로그램들을 검증할 수 있을 만큼 표현력이 풍부합니다. 앞으로 여러분이 소프트웨어 검증에 기울일 노력에 성공이 함께하기를 바랍니다.

```coq
(* 2026-08-24 10:27 *)
```
