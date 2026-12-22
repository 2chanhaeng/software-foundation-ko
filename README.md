# Software Foundations 한국어판 (AI 번역)

**한국어** | [English](README.en.md)

[Software Foundations](https://softwarefoundations.cis.upenn.edu/) 시리즈 전
7권을 한국어로 옮긴 **비공식 번역본**입니다. DRM 없는 EPUB 3 전자책으로
배포합니다.

> [!WARNING]
> 이 번역본의 초안은 **AI(Anthropic의 Claude)가 한 기계 번역**입니다.
> 저장소 관리자가 직접 읽어 가며 문제가 되는 부분을 고쳐 나가고 있지만,
> 아직 오역이나 어색한 문장이 남아 있을 수 있습니다. 의심스러운 곳은 원문과
> 대조해 주세요. 원저자들이 검토하거나 승인한 번역이 아닙니다.

## 내려받기

EPUB 파일은 저장소에 넣지 않고 [Releases](../../releases/latest)에
올립니다.

| 파일 | 내용 |
|---|---|
| `software-foundations-ko-vol1-lf.epub` | 1권 논리적 기초 |
| `software-foundations-ko-vol2-plf.epub` | 2권 프로그래밍 언어 기초 |
| `software-foundations-ko-vol3-vfa.epub` | 3권 검증된 함수형 알고리즘 |
| `software-foundations-ko-vol4-qc.epub` | 4권 QuickChick: Rocq에서의 속성 기반 테스팅 |
| `software-foundations-ko-vol5-vc.epub` | 5권 검증 가능한 C |
| `software-foundations-ko-vol6-slf.epub` | 6권 분리 논리 기초 |
| `software-foundations-ko-vol7-secf.epub` | 7권 보안 기초 |
| `software-foundations-ko-all.epub` | 전 7권 합본 |

## 오역·어색한 문장 제보

번역에서 이상한 곳을 발견하면 [이슈](../../issues/new/choose)로 편하게 남겨주세요. "번역 문제 제보" 양식을 쓰면 편합니다. 

- 뜻이 틀린 번역(오역)
- 뜻은 맞지만 한국어로 부자연스럽거나 읽기 힘든 문장
- 같은 용어가 장마다 다르게 옮겨진 곳([용어 사전](glossary.md) 기준)
- 빠진 문장, 깨진 서식, 잘못된 링크

찾아갈 수 있도록 **위치**(권, 장, 절 제목)와 **문제가 된 문장**을 그대로
적어 주세요. 제안하는 번역이 있으면 함께 적어 주시면 더 좋습니다. 제보된
내용은 관리자가 확인해 번역에 반영합니다.

## 원문

- 출처: <https://softwarefoundations.cis.upenn.edu/>
- 번역한 판: 아래 표의 판(2026-08-24 빌드)
- 라이선스: MIT. 원문 라이선스 전문은 각 EPUB의 "판권 및 라이선스" 쪽에
  있습니다.

| 권 | 원제 | 저자 | 판 |
|---|---|---|---|
| 1 | Logical Foundations | Benjamin C. Pierce 외 | 7.1 |
| 2 | Programming Language Foundations | Benjamin C. Pierce 외 | 7.1 |
| 3 | Verified Functional Algorithms | Andrew W. Appel | 2.1 |
| 4 | QuickChick: Property-Based Testing in Rocq | Leonidas Lampropoulos, Benjamin C. Pierce | 2.1 |
| 5 | Verifiable C | Andrew W. Appel, Lennart Beringer, Qinxiang Cao | 2.1 |
| 6 | Separation Logic Foundations | Arthur Charguéraud | 3.1 |
| 7 | Security Foundations | Cătălin Hriţcu, Yonghyun Kim | 1.2 |

번역에 관해 알아 둘 점:

- 코드, 식별자, 택틱 이름은 번역하지 않았습니다.
- 연습문제 해답은 들어 있지 않습니다. 원문처럼 `(* 여기를 채우세요 *)`로
  비어 있습니다. 원저자들은 해답을 공개된 곳에 올리지 말아 달라고
  요청하고 있으니, 이슈나 PR에도 해답을 적지 말아 주세요.
- 전자책에 맞게 원문 웹 페이지와 다르게 만든 부분이 있습니다. 코드 속
  식별자 하이퍼링크는 뺐고, 접혀 있던 증명은 펼쳤으며, 색인 페이지는
  넣지 않았습니다.
- 표지와 장 의존 관계 그림(로드맵)은 글자까지 한국어로 옮겨 SVG로 새로
  그렸습니다. 비트맵은 표지의 배경 사진만 남겼습니다.

## 라이선스

현 저장소에 작성된 모든 번역본 및 소스 코드는 원본 라이선스를 존중해
동일한 MIT 라이선스로 배포됩니다. 전문은 [LICENSE](LICENSE)에 있습니다.

## 저장소 구성

| 경로 | 내용 |
|---|---|
| `glossary.md` | 용어 사전. 장마다 번역자가 달라도 번역어가 일치하도록 정한 기준 |
| `glossary-collected.md` | 번역하면서 새로 정한 용어들. 장마다 갈린 번역어도 여기 모아 두었습니다 |
| `translation-guide.md` | 번역 지침: 파일 형식, 자리표시자 규칙, 문체 |
| `work/<권>/<장>/ko/*.xml` | **번역문.** 번역을 고칠 때는 이 파일을 수정합니다 |
| `work/<권>/<장>/src/*.xml` | 같은 번호의 원문 세그먼트 (`ko/`와 짝을 이룸) |
| `work/<권>/<장>/{skeleton.xml,segments.json}` | 원문에서 뽑아낸 장의 뼈대와 세그먼트 정보 |
| `images/<권>/{cover,roadmap}.svg` | 한국어로 다시 그린 표지와 로드맵. 그림 속 글자도 이 파일에서 고칩니다 |
| `images/<권>/cover.jpg` | 전자책 서재의 썸네일용으로 `cover.svg`를 렌더링한 것 |
| `tools/` | EPUB 빌드 도구 (Python) |
| `.github/workflows/release.yml` | 태그를 올리면 EPUB을 빌드해 Release에 올리는 워크플로 |

## 빌드

[uv](https://docs.astral.sh/uv/)가 필요합니다. 의존성(lxml)은 각 스크립트
머리의 인라인 메타데이터로 자동 설치됩니다. 모든 명령은 저장소 루트에서
실행합니다. 원문은 저장소에 넣지 않고 원문 사이트에서 내려받으며, 번역한
판과 같은 파일인지 해시로 확인합니다.

```sh
uv run tools/sf_fetch.py            # 원문 사이트에서 권별 원본을 받아 original/에 풀기
uv run tools/sf_build_chapter.py    # 번역 검증 + 장별 EPUB 118개 → build/chapters/
uv run tools/sf_merge.py            # 권별 7개 + 합본 1개 → dist/
uv run tools/sf_check.py            # EPUB 구조 검사
```

번역 한 곳을 고쳤다면 `work/<권>/<장>/ko/NNN.xml`의 해당 `<seg>`를 수정한
뒤 그 장만 다시 빌드하고 병합하면 됩니다.

```sh
uv run tools/sf_build_chapter.py lf Basics
uv run tools/sf_merge.py lf all     # 1권과 합본만 다시 만들기
```

그 밖의 명령:

```sh
uv run tools/sf_status.py --pending        # 아직 EPUB이 없는 장
uv run tools/sf_extract.py lf Basics       # 원문에서 세그먼트 다시 추출 (ko/는 그대로 둠)
uv run tools/sf_cover.py                   # 표지 SVG를 썸네일 JPEG로 렌더링 (Inkscape 필요)
uv run --with lxml --with pytest pytest tools/tests
```

### 동작 방식

1. **추출** (`sf_extract.py`): coqdoc이 만든 HTML에서 번역할 글(산문,
   제목, 코드 주석)만 세그먼트로 뽑고, 나머지는 표시가 박힌
   뼈대(`skeleton.xml`)로 남깁니다. 인라인 코드는 `<c1>…</c1>` 같은
   자리표시자로 바꿔 번역 중에 망가지지 않게 합니다.
2. **번역**: 장마다 번역자(AI 서브에이전트) 하나가 `glossary.md`와
   `translation-guide.md`에 따라 `src/NNN.xml`을 `ko/NNN.xml`로 옮겼습니다.
   "연습문제: 별 2개, 표준" 같은 머리말과 `(* FILL IN HERE *)` 같은 고정
   주석은 도구가 기계적으로 번역합니다.
3. **장 빌드** (`sf_build_chapter.py`): 누락, 자리표시자 불일치, 태그 짝을
   검사한 뒤 번역을 뼈대에 끼워 장 하나짜리 EPUB을 만듭니다.
4. **통합** (`sf_merge.py`): 장별 EPUB을 원문 목차 순서대로 기계적으로 이어
   붙입니다. 번역문은 건드리지 않고, 원문 사이트를 가리키던 장 사이
   링크만 책 안 링크로 바꿉니다. 표지, 표제지, 목차, 장 의존 관계 그림,
   판권 쪽을 붙입니다.

### 릴리스

`v1.0.0`처럼 `v`로 시작하는 태그를 푸시하면 GitHub Actions가 EPUB 8개를
빌드해 그 태그의 Release에 올립니다. Actions 탭에서 워크플로를 직접
실행하면 릴리스 없이 빌드만 하고 결과를 아티팩트로 남깁니다.
