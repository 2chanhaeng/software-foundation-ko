"""Figures that follow the page's colour scheme, in the HTML site.

Typst's HTML export shows an image as ``<img src="data:image/svg+xml;…">``,
a document of its own, whose ``currentColor`` is black on any page: a
figure drawn in ``currentColor`` (typst/lean/*/figures/) is black on the
dark page of the dark scheme.  In the page itself, ``currentColor`` is the
colour that the stylesheet gives ``svg.sf-figure`` (typst/lib/html/sf.css),
black in the light scheme and white in the dark one.  So the site that
``tools/sf_typst_build.py`` makes of a bundle has such a figure in the page,
as ``<svg>``, in place of its ``<img>``.  ``currentColor`` is the whole of
the opt-in: a figure without it stays an ``<img>``.

Only a safe part of SVG goes into the page: the elements of ``ELEMENTS``,
the attributes of ``ATTRIBUTES``, references only to the figure's own ids
(``url(#…)``, ``href="#…"``), and a ``viewBox``, by which it scales with the
page.  So no script, event, style, link, image of its own, or foreign
content.  A figure with anything else stays an ``<img>``, and
``inline_figure`` tells why.  The file is read as XML, as Typst reads it,
and written as HTML that a browser reads back into the same tree.

In the page:

    svg.sf-figure[role=img][aria-label=<alt>][width][height][style]
      …   the figure, its ids starting with ``sf-figure-<n>-``

- The ids, and the references to them, start with the figure's place among
  the page's images, so that two figures of a page do not share them.
- The image's alternative text names the figure; a figure without one is
  hidden from screen readers, as an image with ``alt=""`` is.
- It takes the place of its ``<img>``: Typst's ``width``, ``height`` and
  ``style`` (else the file's size, else the page's width); its height
  follows its ``viewBox`` when the page is narrower.
- Comments and the whitespace between elements are left out.
"""

import base64
import re
import shutil
import xml.etree.ElementTree as ElementTree
from collections.abc import Callable
from html import escape
from html.parser import HTMLParser
from pathlib import Path
from typing import NamedTuple
from urllib.parse import unquote_to_bytes

FIGURE_CLASS = "sf-figure"
ID_PREFIX = "sf-figure"
HTML_SUFFIX = ".html"
SVG_NAMESPACE = "http://www.w3.org/2000/svg"
XLINK_NAMESPACE = "http://www.w3.org/1999/xlink"
XML_NAMESPACE = "http://www.w3.org/XML/1998/namespace"
SVG_MEDIA_TYPE = "image/svg+xml"
# The prefixes the page writes the attributes of other namespaces with.
PREFIXES = {XLINK_NAMESPACE: "xlink", XML_NAMESPACE: "xml"}
# The elements a figure may have: drawing, text, and what they refer to.
ELEMENTS = frozenset(
    (
        "svg",
        "g",
        "defs",
        "title",
        "desc",
        "path",
        "rect",
        "circle",
        "ellipse",
        "line",
        "polyline",
        "polygon",
        "text",
        "tspan",
        "marker",
        "symbol",
        "use",
        "linearGradient",
        "radialGradient",
        "stop",
        "pattern",
        "clipPath",
        "mask",
    )
)
# The elements whose text is drawn or read, where whitespace counts.
TEXT_ELEMENTS = frozenset(("text", "tspan", "title", "desc"))
# The attributes a figure may have: geometry and presentation, with no
# style, class, event, or link to anything but its own ids.
ATTRIBUTES = frozenset(
    (
        "version",
        "id",
        "viewBox",
        "preserveAspectRatio",
        "width",
        "height",
        "transform",
        "role",
        "aria-label",
        "aria-labelledby",
        "aria-describedby",
        "aria-hidden",
        "lang",
        "xml:lang",
        "xml:space",
        "href",
        "xlink:href",
        "x",
        "y",
        "x1",
        "y1",
        "x2",
        "y2",
        "cx",
        "cy",
        "r",
        "rx",
        "ry",
        "fx",
        "fy",
        "fr",
        "d",
        "points",
        "pathLength",
        "dx",
        "dy",
        "rotate",
        "textLength",
        "lengthAdjust",
        "offset",
        "markerWidth",
        "markerHeight",
        "markerUnits",
        "refX",
        "refY",
        "orient",
        "gradientUnits",
        "gradientTransform",
        "spreadMethod",
        "patternUnits",
        "patternContentUnits",
        "patternTransform",
        "clipPathUnits",
        "maskUnits",
        "maskContentUnits",
        "fill",
        "fill-opacity",
        "fill-rule",
        "stroke",
        "stroke-width",
        "stroke-opacity",
        "stroke-dasharray",
        "stroke-dashoffset",
        "stroke-linecap",
        "stroke-linejoin",
        "stroke-miterlimit",
        "opacity",
        "color",
        "stop-color",
        "stop-opacity",
        "clip-path",
        "clip-rule",
        "mask",
        "marker-start",
        "marker-mid",
        "marker-end",
        "paint-order",
        "vector-effect",
        "shape-rendering",
        "text-rendering",
        "visibility",
        "display",
        "overflow",
        "font-family",
        "font-size",
        "font-weight",
        "font-style",
        "font-variant",
        "font-stretch",
        "text-anchor",
        "dominant-baseline",
        "alignment-baseline",
        "baseline-shift",
        "letter-spacing",
        "word-spacing",
        "text-decoration",
        "writing-mode",
        "direction",
        "unicode-bidi",
    )
)
# The attributes of the root that the page leaves out: those that name the
# figure, which its alternative text does in the page.  Its size goes too
# when its <img> gives one.
ROOT_LEFT_OUT = frozenset(
    ("version", "role", "aria-label", "aria-labelledby", "aria-hidden")
)
SIZE_ATTRIBUTES = frozenset(("width", "height"))
# The attributes of an <img> that the figure takes, where it has them.
PLACE_ATTRIBUTES = ("width", "height", "style")
# The attributes that refer to ids, separated by spaces.
ID_LIST_ATTRIBUTES = frozenset(("aria-labelledby", "aria-describedby"))
# The attributes that link, which may only refer to an id of the figure.
LINK_ATTRIBUTES = frozenset(("href", "xlink:href"))
CURRENT_COLOR_RE = re.compile(r"\bcurrentcolor\b", re.IGNORECASE)
# A reference to an id of the figure in a value of CSS, `url(#arrow)`.
ID_REFERENCE_RE = re.compile(
    r"""url\(\s*(["']?)#([^"')\s]+)\1\s*\)""", re.IGNORECASE
)
ID_LINK_RE = re.compile(r"^#(\S+)$")
# Whatever refers to something, which may be left once the figure's own
# references are taken out, or hides in an escape of CSS.
ANY_REFERENCE_RE = re.compile(r"url\(|\\", re.IGNORECASE)
# Declarations, which could define entities: no figure needs them.
DECLARATION_RE = re.compile(rb"<!(DOCTYPE|ENTITY)", re.IGNORECASE)
# An <img> start tag of Typst's HTML, whose quoted values may hold `>`.
IMG_RE = re.compile(r"""<img\b(?:[^>"']|"[^"]*"|'[^']*')*>""", re.IGNORECASE)
DATA_URI_RE = re.compile(r"^data:([^,;]*)((?:;[^,;]*)*),(.*)$", re.DOTALL)


class Inlining(NamedTuple):
    """What becomes of an SVG file in a page: the figure in the page
    (``html``), or an ``<img>`` (``html`` is None), with why when it uses
    ``currentColor`` (``problem``)."""

    html: str | None
    problem: str | None = None


class Place(NamedTuple):
    """Where a figure goes: the start of its ids, its alternative text,
    and the attributes of its ``<img>`` that it takes."""

    prefix: str
    alt: str
    attributes: tuple[tuple[str, str], ...] = ()


class Page(NamedTuple):
    """A page with its figures in it, and the figures that stay images
    though they use ``currentColor``, each with why."""

    html: str
    inlined: int
    problems: tuple[str, ...]


Attributes = tuple[tuple[str, str], ...]


def figure_id_prefix(index: int) -> str:
    """The start of the ids of the page's image number ``index``."""
    return f"{ID_PREFIX}-{index}-"


def local_name(name: str) -> tuple[str | None, str]:
    """The namespace and local name of an ElementTree name."""
    if name.startswith("{"):
        namespace, _, local = name[1:].partition("}")
        return namespace, local
    return None, name


def attribute_name(name: str) -> str | None:
    """The name the page writes an attribute with (``xlink:href``), or
    None for a namespace the page does not write."""
    namespace, local = local_name(name)
    if namespace is None:
        return local
    prefix = PREFIXES.get(namespace)
    return None if prefix is None else f"{prefix}:{local}"


def attributes_of(element: ElementTree.Element) -> Attributes:
    """The attributes of an element by the names the page writes, with
    ``?namespace`` for those of namespaces it does not write."""
    return tuple(
        (attribute_name(name) or f"?{name}", value)
        for name, value in element.attrib.items()
    )


def refers_out(name: str, value: str) -> bool:
    """Whether a value refers to something other than an id of the
    figure."""
    if name in LINK_ATTRIBUTES:
        return ID_LINK_RE.match(value) is None
    return ANY_REFERENCE_RE.search(ID_REFERENCE_RE.sub("", value)) is not None


def element_problem(element: ElementTree.Element) -> str | None:
    """Why an element is not of the safe part of SVG, if it is not."""
    namespace, name = local_name(element.tag)
    if namespace != SVG_NAMESPACE or name not in ELEMENTS:
        return f"it has <{name}>"
    attributes = attributes_of(element)
    unknown = next((n for n, _ in attributes if n not in ATTRIBUTES), None)
    if unknown is not None:
        return f"its <{name}> has {unknown}"
    out = next(((n, v) for n, v in attributes if refers_out(n, v)), None)
    if out is not None:
        return (
            f"its <{name}> refers to what is not of the figure: "
            f'{out[0]}="{out[1]}"'
        )
    return None


def uses_current_color(elements: tuple[ElementTree.Element, ...]) -> bool:
    return any(
        CURRENT_COLOR_RE.search(value)
        for element in elements
        for value in element.attrib.values()
    )


def prefixed(name: str, value: str, prefix: str) -> str:
    """The value of an attribute with the ids it names starting with
    ``prefix``."""
    if name == "id":
        return f"{prefix}{value}"
    if name in LINK_ATTRIBUTES:
        return ID_LINK_RE.sub(lambda m: f"#{prefix}{m.group(1)}", value)
    if name in ID_LIST_ATTRIBUTES:
        return " ".join(f"{prefix}{i}" for i in value.split())
    return ID_REFERENCE_RE.sub(lambda m: f"url(#{prefix}{m.group(2)})", value)


def attribute_text(value: str) -> str:
    """An attribute value in double quotes: ``&``, ``<``, ``>`` and ``"``
    escaped."""
    return escape(value, quote=False).replace('"', "&quot;")


def attributes_html(attributes: Attributes) -> str:
    return "".join(f' {n}="{attribute_text(v)}"' for n, v in attributes)


def element_html(
    element: ElementTree.Element,
    prefix: str,
    added: Attributes = (),
    left: frozenset[str] = frozenset(),
) -> str:
    """An element and what it holds, as HTML: the ids of its attributes
    starting with ``prefix``, ``added`` before them, and the attributes
    ``left`` names left out."""
    _, name = local_name(element.tag)
    own = tuple(
        (n, prefixed(n, v, prefix))
        for n, v in attributes_of(element)
        if n not in left
    )
    start = f"<{name}{attributes_html(added + own)}"
    keeps_whitespace = name in TEXT_ELEMENTS

    def text(value: str | None) -> str:
        kept = value is not None and (keeps_whitespace or value.strip())
        return escape(value, quote=False) if kept else ""

    inner = text(element.text) + "".join(
        element_html(child, prefix) + text(child.tail) for child in element
    )
    return f"{start}/>" if inner == "" else f"{start}>{inner}</{name}>"


def gives_size(place: Place) -> bool:
    """Whether the <img> of a place has a width or a height."""
    return any(name in SIZE_ATTRIBUTES for name, _ in place.attributes)


def page_attributes(root: ElementTree.Element, place: Place) -> Attributes:
    """The attributes the page gives a figure's root: its class, its name,
    and the place of its <img>, with the page's width if neither the
    <img> nor the file gives one."""
    named: Attributes = (
        (("aria-hidden", "true"),)
        if place.alt == ""
        else (("role", "img"), ("aria-label", place.alt))
    )
    size: Attributes = (
        place.attributes
        if gives_size(place) or "width" in root.attrib
        else (("width", "100%"), *place.attributes)
    )
    return (("class", FIGURE_CLASS), *named, *size)


def figure_problem(
    root: ElementTree.Element, elements: tuple[ElementTree.Element, ...]
) -> str | None:
    """Why the root and its elements are not a figure of the safe part of
    SVG, if they are not."""
    if root.tag != f"{{{SVG_NAMESPACE}}}svg":
        return "it is not one <svg>"
    if "viewBox" not in root.attrib:
        return "its <svg> has no viewBox"
    return next(
        (p for p in map(element_problem, elements) if p is not None), None
    )


def inline_figure(svg: bytes, place: Place) -> Inlining:
    """What becomes of the SVG file ``svg`` shown at ``place``: the figure
    in the page if it uses ``currentColor`` and keeps to the safe part of
    SVG; else an ``<img>``, with why when it uses ``currentColor``."""
    if DECLARATION_RE.search(svg):
        return Inlining(
            None,
            "it declares a DOCTYPE or entities"
            if CURRENT_COLOR_RE.search(svg.decode("utf-8", "replace"))
            else None,
        )
    try:
        root = ElementTree.fromstring(svg)
    except ElementTree.ParseError as error:
        return Inlining(
            None,
            f"it is not well-formed XML: {error}"
            if CURRENT_COLOR_RE.search(svg.decode("utf-8", "replace"))
            else None,
        )
    elements = tuple(root.iter())
    if not uses_current_color(elements):
        return Inlining(None)
    problem = figure_problem(root, elements)
    if problem is not None:
        return Inlining(None, problem)
    left = ROOT_LEFT_OUT | (
        SIZE_ATTRIBUTES if gives_size(place) else frozenset()
    )
    return Inlining(
        element_html(root, place.prefix, page_attributes(root, place), left)
    )


def data_uri_bytes(src: str) -> tuple[str, bytes] | None:
    """The media type and bytes of a ``data:`` URI, or None."""
    found = DATA_URI_RE.match(src)
    if found is None:
        return None
    media_type, parameters, data = found.groups()
    if "base64" in (p.strip().lower() for p in parameters.split(";")):
        try:
            payload = base64.b64decode(unquote_to_bytes(data), validate=False)
        except ValueError:
            return None
    else:
        payload = unquote_to_bytes(data)
    return media_type.strip().lower(), payload


class _StartTag(HTMLParser):
    """The attributes of one start tag, with HTML's character references
    read."""

    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self.attributes: tuple[tuple[str, str], ...] = ()

    def handle_starttag(
        self, tag: str, attrs: list[tuple[str, str | None]]
    ) -> None:
        self.attributes = tuple((n, v or "") for n, v in attrs)


def tag_attributes(tag: str) -> dict[str, str]:
    """The attributes of an HTML start tag."""
    parser = _StartTag()
    parser.feed(tag)
    parser.close()
    return dict(parser.attributes)


def figure_for_tag(
    tag: str, index: int, inline: Callable[[bytes, Place], Inlining]
) -> Inlining:
    """What becomes of an ``<img>`` start tag, the page's image number
    ``index``."""
    attributes = tag_attributes(tag)
    image = data_uri_bytes(attributes.get("src", ""))
    if image is None or image[0] != SVG_MEDIA_TYPE:
        return Inlining(None)
    place = Place(
        prefix=figure_id_prefix(index),
        alt=attributes.get("alt", ""),
        attributes=tuple(
            (name, attributes[name])
            for name in PLACE_ATTRIBUTES
            if name in attributes
        ),
    )
    return inline(image[1], place)


def inline_page(
    html: str, inline: Callable[[bytes, Place], Inlining] = inline_figure
) -> Page:
    """A page of Typst's HTML with its figures in ``currentColor`` in it,
    in place of their ``<img>``."""
    figures = tuple(
        figure_for_tag(m.group(0), index, inline)
        for index, m in enumerate(IMG_RE.finditer(html), start=1)
    )
    written = iter(figures)
    problems = tuple(
        f"image {index} stays an <img>, as {f.problem}"
        for index, f in enumerate(figures, start=1)
        if f.problem is not None
    )
    return Page(
        IMG_RE.sub(lambda m: next(written).html or m.group(0), html),
        sum(f.html is not None for f in figures),
        problems,
    )


def write_site(bundle: Path, site: Path) -> tuple[str, ...]:
    """Copies a bundle to ``site`` with the figures in ``currentColor`` in
    its pages; the figures that stay images though they use it, each as
    ``PAGE: why``."""
    shutil.copytree(bundle, site)
    pages = tuple(
        (path, inline_page(path.read_bytes().decode("utf-8")))
        for path in sorted(site.rglob(f"*{HTML_SUFFIX}"))
    )
    for path, page in pages:
        if page.inlined:
            path.write_bytes(page.html.encode("utf-8"))
    return tuple(
        f"{path.relative_to(site).as_posix()}: {problem}"
        for path, page in pages
        for problem in page.problems
    )
