# qctool: Plausible로 테스트하는 Lean 프로젝트의 일괄 테스트와 변이 테스팅

`qctool`은 QC 권(QuickChick: Property-Based Testing)의 QuickChickTool 장이
소개하는 QuickChick 명령줄 도구 `quickChick`을 Lean과
[Plausible](https://github.com/leanprover-community/plausible)용으로 다시 만든
명령줄 도구입니다. Plausible에는 이런 도구가 없어서
이 한국어판(<https://github.com/2chanhaeng/software-foundation-ko>)이 만들었습니다.
Lean으로 쓴 Lake 실행 파일이고, 이 디렉터리 밖의 어떤 것에도 의존하지 않습니다.
테스트할 프로젝트가 Plausible을 의존성으로 받으면 됩니다.

도구는 다음 일을 합니다.

- 프로젝트의 `.lean` 파일에서 주석으로 쓴 _테스트 표기_를 모아, 한 번의 빌드로
  한꺼번에 실행합니다.
- 주석으로 쓴 _변이체_마다 코드를 바꾸어 같은 테스트를 다시 실행하고, 변이체가
  잡혔는지(테스트가 하나라도 실패했는지) 보고합니다.
- 테스트와 변이체를 _섹션_으로 나누어, 고른 섹션(과 그 섹션이 확장하는 섹션)만
  테스트합니다.

## 실행

```sh
cd examples/stack-compiler
lake exe qctool -color -seed 42
```

`qctool`은 Lake 프로젝트의 루트 디렉터리(`lakefile.toml`이나 `lakefile.lean`이
있는 곳)에서 실행합니다. 예제 `examples/stack-compiler`처럼 프로젝트가
`qctool`을 의존성으로 받으면 `lake exe qctool`로 실행할 수 있습니다.

```toml
[[require]]
name = "qctool"
path = "../.."
```

이 저장소 밖의 프로젝트는 이 디렉터리를 git 의존성으로 받습니다.

```toml
[[require]]
name = "qctool"
git = "https://github.com/2chanhaeng/software-foundation-ko"
rev = "main"
subDir = "lean/qctool"
```

아니면 이 디렉터리에서 `lake build`로 만든 `.lake/build/bin/qctool`을 프로젝트
디렉터리에서 실행해도 됩니다.

도구는 프로젝트를 형제 디렉터리 `../_qc_<DIRNAME>.tmp`에 복사하고(`.lake/packages`의
의존성은 처음 한 번만), 기준 개발(변이 없는 코드)과 변이체마다 그 복사본에서
다음을 합니다.

1. 그 코드대로 파일을 씁니다(내용이 바뀐 파일만).
2. `lake build`로 프로젝트를 빌드합니다. 출력의 `Built X`는 Lake가 실제로 다시
   컴파일한 프로젝트 모듈입니다.
3. `lake env lean --run QCTop.lean`으로 테스트를 실행합니다. `QCTop.lean`은
   도구가 만드는 파일로, 프로젝트의 모듈을 가져와 테스트를 차례로 실행하는 `main`을
   담고 있습니다.

Lake의 아티팩트 캐시를 복사본 안(`.lake/qctool-cache`)에 두므로, 전에 빌드한 적이
있는 내용의 모듈은 다시 컴파일하지 않습니다. 변이체를 테스트한 뒤 원래 코드로
돌아갈 때나 도구를 다시 실행할 때 빌드가 재사용됩니다. 사용자의 전역 Lake
캐시는 건드리지 않습니다.

기준 개발은 모든 테스트를 통과해야 하고, 변이체는 테스트에 하나라도 실패해야
합니다(변이체가 _잡힘_). 그 밖의 결과는 예상하지 못한 결과로 보고하고,
종료 코드 1로 끝납니다. 모두 예상대로이면 마지막 줄이
`All tests produced the expected results`이고 종료 코드는 0입니다. 플래그가
잘못되면 종료 코드는 2입니다.

## 표기

표기는 모두 `/-?`로 시작하는 블록 주석입니다. Lean에게는 평범한 주석이므로 표기가
들어 있는 파일도 그대로 컴파일됩니다. QuickChick의 표기는 느낌표로 시작하는 Rocq
주석 `(*! … *)`이지만, Lean에서 `/-!`는 모듈 문서 주석이고 `/--`는 선언 문서
주석이라 쓸 수 없어서 물음표를 골랐습니다.

| 표기 | 뜻 | QuickChick |
|---|---|---|
| `/-? section 이름 -/` | 여기서 섹션이 시작합니다(다음 섹션 표기나 파일 끝까지). | `(*! Section 이름 *)` |
| `/-? section 이름 extends 섹션1 섹션2 -/` | 섹션이 다른 섹션의 테스트와 변이체도 함께 포함합니다. | `(*! Section 이름 *)(*! extends 섹션1 섹션2 *)` |
| `/-? test 속성 -/` | 이름이 붙은 속성 하나를 테스트합니다. | `(*! QuickChick 속성. *)` |
| `/-? -/` | 변이체의 시작: 다음 변이 표기까지가 원래 코드입니다. | `(*! *)` |
| `/-?? 이름 -/` | 다음 변이에 붙일 이름(선택). | `(*!! 이름 *)` |
| `/-? 코드 -/` | 원래 코드를 대신할 변이. 하나가 변이체 하나입니다. | `(*! 코드 *)` |

변이체는 이렇게 씁니다.

```lean
def eval : Exp → Nat
  | num n => n
/-? -/
  | plus e₁ e₂ => eval e₁ + eval e₂
/-?? Plus-copy-paste-error -/
/-? | plus e₁ e₂ => eval e₁ + eval e₁ -/
  | minus e₁ e₂ => eval e₁ - eval e₂
```

- `/-? -/` 다음부터 첫 변이 표기 앞까지가 원래 코드이고, 변이 표기가 이어지는 동안
  각 변이가 변이체 하나가 됩니다. 변이 표기 사이에는 공백과 `/-?? 이름 -/`만 올 수
  있습니다. 출력에 나오는 변이체의 줄 번호는 그 변이 표기가 시작하는 줄입니다.
- 표기가 줄에 홀로 놓이면 줄 단위로 바꿉니다. 한 줄짜리 변이는 원래 코드의 첫 줄
  들여쓰기를 따르고, 여러 줄짜리 변이(`/-?`와 `-/`를 각각 한 줄에 둔 것)는 적힌
  그대로 들어갑니다. 바꾼 뒤에도 빈 줄을 채워 다른 줄의 번호는 그대로입니다.
- 변이체 번호는 프로젝트 전체에서 파일 이름 순서대로 0부터 매깁니다. `-s`로
  섹션을 골라도 번호는 바뀌지 않습니다.

테스트할 속성은 이름이 붙은 상수입니다.

- 인자를 받아 `Bool`을 돌려주는 함수(`def p (e : Exp) : Bool := …`): 도구가
  `∀ e, p e = true`를 테스트합니다.
- 인자를 받아 `Prop`을 돌려주는 함수: 정의를 한 번 펼친 `∀ e, …`를 테스트하므로
  펼친 명제가 `Decidable`이어야 합니다.
- 명제 상수(`def p : Prop := ∀ e, …`): 정의를 펼친 명제를 테스트합니다.

이름은 표기가 놓인 네임스페이스에서 찾습니다(`namespace Exp` 안의 `/-? test p -/`는
`Exp.p`를 찾고, 출력에는 `Checking Exp.p...`로 나옵니다). 생성기와 축소기는
Plausible의 `Testable`이 찾는 인스턴스(`Arbitrary`, `Shrinkable`)를 씁니다.

## 플래그

| 플래그 | 뜻 |
|---|---|
| `-s 섹션` | 그 섹션과 (전이적으로) 그 섹션이 확장하는 섹션의 테스트와 변이체만 |
| `-color` | ANSI 터미널 색: 머리글은 노란 바탕의 빨간 글자, 실패는 빨간 바탕, 성공은 초록 바탕 |
| `-seed N` | 난수 시드를 고정합니다(기본: 실행할 때마다 새 시드). 같은 시드는 같은 테스트 입력을 만듭니다. |
| `-N N` | 속성마다 실행할 테스트 수(기본 100, Plausible의 기본값) |
| `-size N` | 생성기에 주는 최대 크기(기본 7, 이 한국어판의 QC 장이 쓰는 값) |
| `-m N` | `N`번 변이체만(기준 개발은 건너뜀) |
| `-tag 이름` | 이름이 이것으로 시작하는 변이체만(기준 개발은 건너뜀) |
| `-nobase` | 기준 개발을 테스트하지 않습니다. |
| `-failfast` | 예상하지 못한 결과가 처음 나오면 멈춥니다. |
| `-v` | Lake와 테스트가 출력하는 것을 모두 보여 줍니다. |
| `-h` | 도움말 |

## QuickChick 도구와 다른 점

- 대상: Rocq + QuickChick + OCaml 추출 대신 Lean + Plausible + Lake.
  빌드는 `make`/`ocamlbuild` 대신 `lake build`, 실행은 추출한 OCaml 대신
  `lean --run`(인터프리터)입니다.
- 표기: `(*! … *)` 대신 `/-? … -/`이고, 섹션과 `extends`는 표기 하나에 씁니다.
- `-top`(`_CoqProject`의 `-R`/`-Q`에 적은 논리 경로)이 없습니다. 모듈 이름은
  파일 경로에서 알아냅니다.
- QuickChick의 `-cmd`, `-ocamlbuild`, `-include`, `-exclude`, `-analysis`가 없습니다.
- 테스트 수 기본값이 10000이 아니라 100이고, 크기를 `-size`로 정합니다.
  `-seed`는 QuickChick에 없는 플래그입니다(Lean은 실행할 때마다 시드를 새로 정하므로
  출력을 재현하려면 필요합니다).
- 변이체 번호는 프로젝트 전체에서 고정입니다(QuickChick은 고른 변이체에 번호를
  다시 매깁니다). 변이체를 다 테스트한 뒤 `Mutants killed: K of N`과 잡히지 않은
  변이체를 한 줄씩 보여 줍니다.
- 실패한 테스트의 반례는 Plausible의 형식(`e := …`, `issue: …`)으로 보여 줍니다.

## 테스트

```sh
lake test
```

파서와 명령줄을 검사하고, `tests/fixture`(테스트가 잡는 변이체 하나와 잡지 못하는
동치 변이체 하나가 있는 작은 프로젝트)의 복사본(`.lake/qctool-test/`)에서 도구를
실행해 결과와 종료 코드, `-s`, `-seed`, `-m`, `-tag`, 빌드 재사용, 컴파일되지 않는
변이체, 실패하는 기준 개발을 확인합니다. 마지막 줄이 `qctool: all tests passed`이면
통과입니다. 픽스처는 Plausible이 필요한데, `$QCTOOL_PLAUSIBLE`이 가리키는 checkout이나
`../.lake/packages/plausible`(이 한국어판의 검사 하네스)이 있으면 복사해 쓰고, 없으면
Lake가 내려받습니다. 저장소 루트의 `tools/tests/test_qctool.py`가 같은 테스트를
pytest에서 실행합니다(Lake가 없으면 건너뜀).

## 저작권

MIT License. [LICENSE](LICENSE)를 보세요.
