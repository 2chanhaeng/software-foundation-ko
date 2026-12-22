"""Shared constants and small helpers for the SF Korean EPUB pipeline."""

import json
import re
from dataclasses import dataclass
from pathlib import Path
from typing import Any
from urllib.parse import unquote

ROOT_DIR = Path(__file__).resolve().parents[2]
ORIGINAL_DIR = ROOT_DIR / "original"
WORK_DIR = ROOT_DIR / "work"
CHAPTER_EPUB_DIR = ROOT_DIR / "build" / "chapters"
DIST_DIR = ROOT_DIR / "dist"
ASSETS_DIR = Path(__file__).resolve().parent / "assets"
IMAGES_DIR = ROOT_DIR / "images"
# The Verso books of the Coq (Rocq) edition, one directory per volume
BOOKS_DIR = ROOT_DIR / "books" / "coq"

SITE_URL = "https://softwarefoundations.cis.upenn.edu"
SERIES_TITLE_EN = "Software Foundations"
SERIES_TITLE_KO = "소프트웨어 기초"
LANGUAGE = "ko"
TRANSLATOR = "Claude (Anthropic) — AI 기계 번역"
RIGHTS = (
    "MIT License. 원문 © Software Foundations 저자진. "
    "번역문도 같은 MIT 라이선스로 배포됩니다."
)

# Pages of the original site that are navigation aids, not chapters.
NON_CHAPTER_PAGES = frozenset(
    {"index.html", "toc.html", "coqindex.html", "deps.html"}
)

CSS_HREF = "css/sf.css"
TEXT_DIR = "text"
MEDIA_DIR = "media"

XHTML_NS = "http://www.w3.org/1999/xhtml"
EPUB_NS = "http://www.idpf.org/2007/ops"

HANGUL_RE = re.compile(r"[가-힣]")
WORD_RE = re.compile(r"[A-Za-z]{2,}")
SPACE_RE = re.compile(r"[ \t\r\n]+")
NBSP = " "


@dataclass(frozen=True)
class Volume:
    """Static description of one volume of the series."""

    key: str
    number: int
    title_en: str
    title_ko: str


VOLUMES = (
    Volume("lf", 1, "Logical Foundations", "논리적 기초"),
    Volume(
        "plf", 2, "Programming Language Foundations", "프로그래밍 언어 기초"
    ),
    Volume(
        "vfa", 3, "Verified Functional Algorithms", "검증된 함수형 알고리즘"
    ),
    Volume(
        "qc",
        4,
        "QuickChick: Property-Based Testing in Rocq",
        "QuickChick: Rocq에서의 속성 기반 테스팅",
    ),
    Volume("vc", 5, "Verifiable C", "검증 가능한 C"),
    Volume("slf", 6, "Separation Logic Foundations", "분리 논리 기초"),
    Volume("secf", 7, "Security Foundations", "보안 기초"),
)
VOLUME_BY_KEY = {volume.key: volume for volume in VOLUMES}


def collapse_spaces(text: str) -> str:
    """Collapse runs of ASCII whitespace (non-breaking spaces survive)."""
    return SPACE_RE.sub(" ", text)


def anchor_id(name: str) -> str:
    """A fragment or anchor name as a valid id (no whitespace)."""
    return SPACE_RE.sub("_", unquote(name).strip())


def read_json(path: Path) -> Any:
    return json.loads(path.read_text(encoding="utf-8"))


def write_json(path: Path, data: Any) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(
        json.dumps(data, ensure_ascii=False, indent=1), encoding="utf-8"
    )


def chapter_work_dir(volume: str, chapter: str) -> Path:
    return WORK_DIR / volume / chapter


def chapter_epub_path(volume: str, chapter: str) -> Path:
    return CHAPTER_EPUB_DIR / volume / f"{chapter}.epub"


def site_chapter_url(volume: str, page: str, fragment: str = "") -> str:
    """URL of an original page, used for links leaving the current EPUB."""
    suffix = f"#{fragment}" if fragment else ""
    return f"{SITE_URL}/{volume}-current/{page}{suffix}"
