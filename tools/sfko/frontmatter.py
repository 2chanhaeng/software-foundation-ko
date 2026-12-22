"""Mechanically generated front and back matter of the merged books."""

import posixpath
from html import escape

from .common import (
    CSS_HREF,
    MEDIA_DIR,
    SERIES_TITLE_EN,
    SERIES_TITLE_KO,
    SITE_URL,
    TEXT_DIR,
)
from .epub import Item, xhtml_page
from .images import (
    COVER_RASTER,
    COVER_SVG,
    ROADMAP_SVG,
    SERIES_KEY,
    cover_path,
    image_path,
    inline_svg,
)
from .volume import VolumeInfo

SVG_PROPERTY = "svg"
COVER_HREF = f"{TEXT_DIR}/cover.xhtml"
SERIES_TITLE_HREF = f"{TEXT_DIR}/title.xhtml"
COLOPHON_HREF = f"{TEXT_DIR}/colophon.xhtml"
TRANSLATION_NOTE = (
    "이 책은 원문을 AI(Claude)가 기계 번역한 비공식 한국어판입니다. "
    "코드와 식별자는 원문 그대로이며, 번역 오류가 있을 수 있으니 "
    "의심스러운 곳은 원문과 대조해 주세요."
)
TITLE_LABEL = "표제지"
ROADMAP_LABEL = "장 의존 관계 (로드맵)"
COLOPHON_LABEL = "판권 및 라이선스"
COVER_LABEL = "표지"
# The original's English lead-in of the contributor list, translated.
CONTRIBUTOR_LEADS = (
    ("with contributions from ", "도움을 준 이들: "),
    ("with ", "함께한 이들: "),
)
LICENSE_NOTE = (
    "이 번역본은 원본 라이선스를 존중해 원문과 동일한 MIT 라이선스로 "
    "배포됩니다."
)


def css_from(href: str) -> str:
    return posixpath.relpath(CSS_HREF, posixpath.dirname(href))


def volume_label(info: VolumeInfo) -> str:
    return f"{info.volume.number}권 {info.volume.title_ko}"


def volume_title_href(info: VolumeInfo) -> str:
    return f"{TEXT_DIR}/{info.volume.key}/_title.xhtml"


def roadmap_href(info: VolumeInfo) -> str:
    return f"{TEXT_DIR}/{info.volume.key}/_roadmap.xhtml"


def cover_raster(key: str) -> Item:
    """Bitmap rendering of a cover, for e-reader library thumbnails."""
    data = cover_path(key, COVER_RASTER).read_bytes()
    return Item(f"{MEDIA_DIR}/{key}/{COVER_RASTER}", data)


def volume_cover_raster(info: VolumeInfo) -> Item:
    return cover_raster(info.volume.key)


def series_cover_raster() -> Item:
    return cover_raster(SERIES_KEY)


def cover_page(key: str, label: str) -> tuple[Item, ...]:
    """The cover drawing fitted to a page of its own."""
    art = inline_svg(
        cover_path(key, COVER_SVG),
        COVER_HREF,
        key,
        "cover-art",
        fill_page=True,
    )
    page = Item(
        COVER_HREF,
        xhtml_page(label, art.markup, css_from(COVER_HREF), "cover"),
        in_spine=True,
        properties=SVG_PROPERTY,
    )
    return (page, *art.resources)


def translated_contributors(text: str) -> str:
    lead = next(
        (pair for pair in CONTRIBUTOR_LEADS if text.startswith(pair[0])),
        None,
    )
    return lead[1] + text.removeprefix(lead[0]) if lead else text


def volume_title_page(info: VolumeInfo, with_cover: bool) -> tuple[Item, ...]:
    """Title page of one volume (and its cover drawing, if asked)."""
    href = volume_title_href(info)
    volume = info.volume
    art = (
        inline_svg(
            cover_path(volume.key, COVER_SVG), href, volume.key, "figure"
        )
        if with_cover
        else None
    )
    image = f'<div class="cover">{art.markup}</div>\n' if art else ""
    authors = "<br/>".join(escape(name) for name in info.authors)
    contributors = (
        '<p class="contributors">'
        f"{escape(translated_contributors(info.contributors))}</p>\n"
        if info.contributors
        else ""
    )
    body = (
        f'{image}<div class="titlepage">\n'
        f'<p class="series">{SERIES_TITLE_KO} · {volume.number}권</p>\n'
        f"<h1>{escape(volume.title_ko)}</h1>\n"
        f'<p class="original">{SERIES_TITLE_EN}, Volume {volume.number}: '
        f"{escape(volume.title_en)}</p>\n"
        f'<p class="authors">{authors}</p>\n{contributors}'
        f'<p class="version">원문 판: Version {escape(info.version)}</p>\n'
        f'<p class="note">{TRANSLATION_NOTE}</p>\n</div>'
    )
    page = Item(
        href,
        xhtml_page(volume_label(info), body, css_from(href), "front"),
        in_spine=True,
        properties=SVG_PROPERTY if art else "",
    )
    return (page, *(art.resources if art else ()))


def series_title_page(infos: tuple[VolumeInfo, ...]) -> Item:
    volumes = "".join(
        f"<li>{escape(volume_label(info))}<br/>"
        f"<small>{escape(info.volume.title_en)}</small></li>\n"
        for info in infos
    )
    body = (
        '<div class="titlepage">\n'
        f"<h1>{SERIES_TITLE_KO}</h1>\n"
        f'<p class="original">{SERIES_TITLE_EN}</p>\n'
        f'<p class="series">전 {len(infos)}권 합본</p>\n'
        f'<ul class="volumes">\n{volumes}</ul>\n'
        f'<p class="note">{TRANSLATION_NOTE}</p>\n</div>'
    )
    return Item(
        SERIES_TITLE_HREF,
        xhtml_page(
            SERIES_TITLE_KO, body, css_from(SERIES_TITLE_HREF), "front"
        ),
        in_spine=True,
    )


def roadmap_items(info: VolumeInfo) -> tuple[Item, ...]:
    """The chapter dependency diagram as a page, if the volume has one."""
    key = info.volume.key
    source = image_path(key, ROADMAP_SVG)
    if not source.exists():
        return ()
    href = roadmap_href(info)
    art = inline_svg(source, href, key, "figure")
    body = (
        f'<div class="roadmap">\n<h1 class="section">{ROADMAP_LABEL}</h1>\n'
        f"{art.markup}\n</div>"
    )
    title = f"{volume_label(info)} — {ROADMAP_LABEL}"
    page = Item(
        href,
        xhtml_page(title, body, css_from(href), "front"),
        in_spine=True,
        properties=SVG_PROPERTY,
    )
    return (page, *art.resources)


def colophon_page(infos: tuple[VolumeInfo, ...]) -> Item:
    """Sources, versions and the original licence text (required by MIT)."""
    rows = "".join(
        f"<li>{escape(volume_label(info))} — {escape(info.volume.title_en)}, "
        f"Version {escape(info.version)}<br/>"
        f'<a href="{SITE_URL}/{info.volume.key}-current/index.html">'
        f"{SITE_URL}/{info.volume.key}-current/</a></li>\n"
        for info in infos
    )
    licenses = tuple(
        dict.fromkeys(
            (info.source_dir / "LICENSE").read_text(encoding="utf-8").strip()
            for info in infos
        )
    )
    license_blocks = "".join(
        f"<pre>{escape(text)}</pre>\n" for text in licenses
    )
    body = (
        '<div class="colophon doc">\n'
        f'<h1 class="section">{COLOPHON_LABEL}</h1>\n'
        f"<p>{TRANSLATION_NOTE}</p>\n"
        f'<h2 class="section">원문</h2>\n<ul>\n{rows}</ul>\n'
        '<h2 class="section">원문 라이선스</h2>\n'
        f"<p>{LICENSE_NOTE}</p>\n"
        f"{license_blocks}</div>"
    )
    return Item(
        COLOPHON_HREF,
        xhtml_page(COLOPHON_LABEL, body, css_from(COLOPHON_HREF), "front"),
        in_spine=True,
    )
