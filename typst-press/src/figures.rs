//! Figures that take the page's colour: SVG images drawn in `currentColor`,
//! written into the EPUB's pages.
//!
//! An `<img>` shows an SVG file as a document of its own, whose
//! `currentColor` is black on any page, so a figure drawn in it is black on
//! the dark page of a reading system's dark scheme. In the page itself,
//! `currentColor` is the colour that the stylesheet gives the figure (the
//! reader's text, and black or white in the light and dark schemes,
//! `book.css`). So an SVG image that uses `currentColor` goes into the page
//! as `<svg>`, in place of its `<img>`. `currentColor` is the whole of the
//! opt-in: an image without it stays an `<img>`.
//!
//! Only a safe part of SVG goes into the page: the elements of
//! [`ELEMENTS`], the attributes of [`ATTRIBUTES`], references only to the
//! figure's own ids (`url(#…)`, `href="#…"`), and a `viewBox`, by which it
//! scales with the page. So no script, event, style, link, image of its own,
//! or foreign content. A figure with anything else stays an `<img>`, and
//! [`inline`] tells why. The file is read as XML (without a DTD) and written
//! as XML in the SVG namespace, as XHTML holds it.
//!
//! In the page:
//!
//! ```text
//! svg.inline-image[role=img][aria-label=<alt>][width][height]
//!   …   the figure, its ids starting with `figure-<n>-`
//! ```
//!
//! - The ids, and the references to them, start with the figure's place
//!   among the page's SVG images, so that two figures of a page do not share
//!   them.
//! - The image's alternative text names the figure; a figure without one is
//!   hidden from screen readers, as an image with `alt=""` is.
//! - It is as wide as its `<img>` would be: the `<img>`'s `width` and
//!   `height`, else the file's, else the page's width; its height follows
//!   its `viewBox` when the page is narrower.
//! - Comments and the whitespace between elements are left out.

use crate::xml;

/// The class of a figure in the page, which the stylesheet colours.
pub const FIGURE_CLASS: &str = "inline-image";
/// The start of the ids of the figures in a page.
pub const ID_PREFIX: &str = "figure";
/// The namespace of SVG.
pub const SVG_NAMESPACE: &str = "http://www.w3.org/2000/svg";
/// The namespace of XLink, whose `href` SVG 1.1 uses.
const XLINK_NAMESPACE: &str = "http://www.w3.org/1999/xlink";
/// The namespace of `xml:space` and `xml:lang`.
const XML_NAMESPACE: &str = "http://www.w3.org/XML/1998/namespace";
/// The media type of SVG files.
pub const SVG_MEDIA_TYPE: &str = "image/svg+xml";
/// The opt-in, which CSS reads in any case.
const CURRENT_COLOR: &str = "currentcolor";
/// The elements a figure may have: drawing, text, and what they refer to.
pub const ELEMENTS: [&str; 23] = [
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
];
/// The elements whose text is drawn or read, where whitespace counts.
const TEXT_ELEMENTS: [&str; 4] = ["text", "tspan", "title", "desc"];
/// The attributes a figure may have: geometry and presentation, with no
/// style, class, event, or link to anything but its own ids.
pub const ATTRIBUTES: [&str; 99] = [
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
];
/// The attributes of the root that the page leaves out: those that name the
/// figure, which its alternative text does in the page. Its size goes too
/// when its `<img>` gives one.
const ROOT_LEFT_OUT: [&str; 5] = [
    "version",
    "role",
    "aria-label",
    "aria-labelledby",
    "aria-hidden",
];
/// The size of the root.
const SIZE_ATTRIBUTES: [&str; 2] = ["width", "height"];
/// The attributes that refer to ids, separated by spaces.
const ID_LIST_ATTRIBUTES: [&str; 2] = ["aria-labelledby", "aria-describedby"];
/// The attributes that link, which may only refer to an id of the figure.
const LINK_ATTRIBUTES: [&str; 2] = ["href", "xlink:href"];

/// Where a figure goes: the start of its ids, its alternative text, and the
/// size of its `<img>`.
#[derive(Clone, Copy, Debug, Default)]
pub struct Place<'a> {
    pub prefix: &'a str,
    pub alt: &'a str,
    pub width: Option<&'a str>,
    pub height: Option<&'a str>,
}

/// What becomes of an SVG file in a page.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Inlining {
    /// The figure in the page, as XHTML.
    Inline(String),
    /// An `<img>`, with why when the file uses `currentColor`.
    Image(Option<String>),
}

/// The start of the ids of a page's SVG image number `index` (from 1).
pub fn id_prefix(index: usize) -> String {
    format!("{ID_PREFIX}-{index}-")
}

/// Whether text says `currentColor`, as a word, in any case.
fn says_current_color(value: &str) -> bool {
    let lower = value.to_ascii_lowercase();
    let is_word = |c: char| c.is_alphanumeric() || c == '_';
    lower.match_indices(CURRENT_COLOR).any(|(start, found)| {
        let before = lower[..start].chars().next_back();
        let after = lower[start + found.len()..].chars().next();
        !before.is_some_and(is_word) && !after.is_some_and(is_word)
    })
}

/// A value of CSS with each `url(#id)` written `url(#<prefix>id)`, or
/// `None` when it refers to anything else (another `url()`, or an escape,
/// which could hide one).
fn prefix_urls(value: &str, prefix: &str) -> Option<String> {
    if value.contains('\\') {
        return None;
    }
    let lower = value.to_ascii_lowercase();
    match lower.find("url(") {
        None => Some(value.to_owned()),
        Some(start) => {
            let inside = value[start + 4..].trim_start();
            let (quote, inside) = match inside.chars().next() {
                Some(c @ ('"' | '\'')) => (Some(c), &inside[1..]),
                _ => (None, inside),
            };
            let id_and_rest = inside.strip_prefix('#')?;
            let end = id_and_rest
                .find(|c: char| c == '"' || c == '\'' || c == ')' || c.is_whitespace())
                .unwrap_or(id_and_rest.len());
            let (id, rest) = id_and_rest.split_at(end);
            let rest = match quote {
                Some(q) => rest.strip_prefix(q)?,
                None => rest,
            };
            let rest = rest.trim_start().strip_prefix(')')?;
            (!id.is_empty()).then_some(())?;
            let tail = prefix_urls(rest, prefix)?;
            Some(format!("{}url(#{prefix}{id}){tail}", &value[..start]))
        }
    }
}

/// The id a link refers to, if it is `#id`.
fn linked_id(value: &str) -> Option<&str> {
    value
        .strip_prefix('#')
        .filter(|id| !id.is_empty() && !id.contains(char::is_whitespace))
}

/// The name the page writes an attribute with (`xlink:href`), or `None`
/// for a namespace it does not write.
fn attribute_name(attribute: &roxmltree::Attribute<'_, '_>) -> Option<String> {
    match attribute.namespace() {
        None => Some(attribute.name().to_owned()),
        Some(XLINK_NAMESPACE) => Some(format!("xlink:{}", attribute.name())),
        Some(XML_NAMESPACE) => Some(format!("xml:{}", attribute.name())),
        Some(_) => None,
    }
}

/// The value of an attribute with the ids it names starting with `prefix`
/// (its references are known to be the figure's own).
fn prefixed(name: &str, value: &str, prefix: &str) -> String {
    if name == "id" {
        format!("{prefix}{value}")
    } else if LINK_ATTRIBUTES.contains(&name) {
        linked_id(value).map_or_else(|| value.to_owned(), |id| format!("#{prefix}{id}"))
    } else if ID_LIST_ATTRIBUTES.contains(&name) {
        value
            .split_whitespace()
            .map(|id| format!("{prefix}{id}"))
            .collect::<Vec<_>>()
            .join(" ")
    } else {
        prefix_urls(value, prefix).unwrap_or_else(|| value.to_owned())
    }
}

/// Why an element is not of the safe part of SVG, if it is not, given the
/// start of the ids it would have.
fn element_problem(node: roxmltree::Node<'_, '_>, prefix: &str) -> Option<String> {
    let name = node.tag_name().name();
    if node.tag_name().namespace() != Some(SVG_NAMESPACE) || !ELEMENTS.contains(&name) {
        return Some(format!("it has <{name}>"));
    }
    node.attributes().find_map(|attribute| {
        let Some(own) = attribute_name(&attribute).filter(|own| ATTRIBUTES.contains(&own.as_str()))
        else {
            return Some(format!("its <{name}> has {}", attribute.name()));
        };
        let value = attribute.value();
        let refers_out = if LINK_ATTRIBUTES.contains(&own.as_str()) {
            linked_id(value).is_none()
        } else {
            prefix_urls(value, "").is_none()
        };
        if refers_out {
            return Some(format!(
                "its <{name}> refers to what is not of the figure: {own}=\"{value}\""
            ));
        }
        let id = format!("{prefix}{value}");
        (own == "id" && xml::ncname(&id) != id)
            .then(|| format!("its <{name}> has an id that XHTML does not accept: {value}"))
    })
}

/// The attributes the page gives a figure's root: its class, its name, and
/// the size of its `<img>`, or the page's width if neither the `<img>` nor
/// the file gives one.
fn page_attributes(root: roxmltree::Node<'_, '_>, place: &Place<'_>) -> Vec<(String, String)> {
    let named = if place.alt.is_empty() {
        vec![("aria-hidden", "true")]
    } else {
        vec![("role", "img"), ("aria-label", place.alt)]
    };
    let given = [("width", place.width), ("height", place.height)]
        .into_iter()
        .filter_map(|(name, value)| value.map(|value| (name, value)))
        .collect::<Vec<_>>();
    let size = if given.is_empty() && !root.has_attribute("width") {
        vec![("width", "100%")]
    } else {
        given
    };
    std::iter::once(("class", FIGURE_CLASS))
        .chain(named)
        .chain(size)
        .map(|(name, value)| (name.to_owned(), value.to_owned()))
        .collect()
}

/// An element and what it holds, as XML: the ids of its attributes starting
/// with `prefix`, `added` before them, and the attributes `left` names left
/// out.
fn element_xml(
    node: roxmltree::Node<'_, '_>,
    prefix: &str,
    added: &[(String, String)],
    left: &[&str],
) -> String {
    let name = node.tag_name().name();
    let own = node.attributes().filter_map(|attribute| {
        let own = attribute_name(&attribute)?;
        (!left.contains(&own.as_str())).then(|| {
            let value = prefixed(&own, attribute.value(), prefix);
            (own, value)
        })
    });
    let attributes: String = added
        .iter()
        .cloned()
        .chain(own)
        .map(|(name, value)| format!(" {name}=\"{}\"", xml::attr(&value)))
        .collect();
    let keeps_whitespace = TEXT_ELEMENTS.contains(&name);
    let inner: String = node
        .children()
        .map(|child| {
            if child.is_element() {
                element_xml(child, prefix, &[], &[])
            } else if child.is_text() {
                let text = child.text().unwrap_or_default();
                if keeps_whitespace || !text.trim().is_empty() {
                    xml::text(text)
                } else {
                    String::new()
                }
            } else {
                String::new()
            }
        })
        .collect();
    if inner.is_empty() {
        format!("<{name}{attributes}/>")
    } else {
        format!("<{name}{attributes}>{inner}</{name}>")
    }
}

/// What becomes of the SVG file `bytes` shown at `place`: the figure in the
/// page if it uses `currentColor` and keeps to the safe part of SVG; else an
/// `<img>`, with why when it uses `currentColor`.
pub fn inline(bytes: &[u8], place: &Place<'_>) -> Inlining {
    let Ok(text) = std::str::from_utf8(bytes) else {
        return Inlining::Image(None);
    };
    let document = match roxmltree::Document::parse(text) {
        Ok(document) => document,
        Err(error) => {
            return Inlining::Image(
                says_current_color(text)
                    .then(|| format!("it cannot be read as XML without a DTD: {error}")),
            );
        }
    };
    let root = document.root_element();
    let elements: Vec<roxmltree::Node<'_, '_>> = root
        .descendants()
        .filter(|node| node.is_element())
        .collect();
    let opted_in = elements.iter().any(|node| {
        node.attributes()
            .any(|attribute| says_current_color(attribute.value()))
    });
    if !opted_in {
        return Inlining::Image(None);
    }
    let problem =
        if root.tag_name().name() != "svg" || root.tag_name().namespace() != Some(SVG_NAMESPACE) {
            Some("it is not one <svg>".to_owned())
        } else if !root.has_attribute("viewBox") {
            Some("its <svg> has no viewBox".to_owned())
        } else {
            elements
                .iter()
                .find_map(|node| element_problem(*node, place.prefix))
        };
    if let Some(problem) = problem {
        return Inlining::Image(Some(problem));
    }
    let gives_size = place.width.is_some() || place.height.is_some();
    let left: Vec<&str> = ROOT_LEFT_OUT
        .iter()
        .chain(SIZE_ATTRIBUTES.iter().filter(|_| gives_size))
        .copied()
        .collect();
    let uses_xlink = elements.iter().any(|node| {
        node.attributes()
            .any(|attribute| attribute.namespace() == Some(XLINK_NAMESPACE))
    });
    let namespaces = [
        Some(("xmlns", SVG_NAMESPACE)),
        uses_xlink.then_some(("xmlns:xlink", XLINK_NAMESPACE)),
    ]
    .into_iter()
    .flatten()
    .map(|(name, value)| (name.to_owned(), value.to_owned()));
    let added: Vec<(String, String)> = namespaces.chain(page_attributes(root, place)).collect();
    Inlining::Inline(element_xml(root, place.prefix, &added, &left))
}

#[cfg(test)]
mod tests {
    use super::*;

    const FIGURE: &str = r##"<?xml version="1.0" encoding="UTF-8"?>
<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" version="1.1" viewBox="0 0 100 50" role="img" aria-label="file's own name">
  <!-- a comment -->
  <title>제목 &amp; 뜻</title>
  <defs><marker id="arrow" refX="1"><path d="M0 0 L1 1"/></marker></defs>
  <g id="edges" stroke="currentColor">
    <path d="M0 0 L9 9" marker-end="url(#arrow)"/>
    <use xlink:href="#edges"/>
  </g>
  <text x="1" y="2" fill="currentColor" xml:space="preserve"> a  &lt; b </text>
</svg>
"##;

    const PLACE: Place<'static> = Place {
        prefix: "figure-1-",
        alt: "관계도 \"A\" & B",
        width: Some("700"),
        height: Some("350"),
    };

    fn inlined(svg: &str, place: &Place<'_>) -> String {
        match inline(svg.as_bytes(), place) {
            Inlining::Inline(xml) => xml,
            other => panic!("not inlined: {other:?}"),
        }
    }

    #[test]
    fn a_figure_in_current_color_goes_into_the_page() {
        let xml = inlined(FIGURE, &PLACE);
        assert!(xml.starts_with(
            "<svg xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" \
             class=\"inline-image\" role=\"img\" aria-label=\"관계도 &quot;A&quot; &amp; B\" \
             width=\"700\" height=\"350\" viewBox=\"0 0 100 50\">"
        ));
        assert!(!xml.contains("version"));
        assert!(!xml.contains("own name"));
        assert!(!xml.contains("comment"));
        assert!(xml.contains("<marker id=\"figure-1-arrow\" refX=\"1\">"));
        assert!(xml.contains("marker-end=\"url(#figure-1-arrow)\""));
        assert!(xml.contains("<use xlink:href=\"#figure-1-edges\"/>"));
        assert!(xml.contains("<title>제목 &amp; 뜻</title>"));
        assert!(xml.contains(" xml:space=\"preserve\"> a  &lt; b </text>"));
        assert!(!xml.contains('\n'));
    }

    #[test]
    fn the_page_reads_back_the_files_drawing() {
        let xml = inlined(FIGURE, &PLACE);
        let read = roxmltree::Document::parse(&xml).unwrap();
        let source = roxmltree::Document::parse(FIGURE).unwrap();
        let tags = |document: &roxmltree::Document<'_>| -> Vec<(Option<String>, String)> {
            document
                .descendants()
                .filter(|node| node.is_element())
                .map(|node| {
                    (
                        node.tag_name().namespace().map(str::to_owned),
                        node.tag_name().name().to_owned(),
                    )
                })
                .collect()
        };
        assert_eq!(tags(&read), tags(&source));
        let link = read
            .descendants()
            .find(|node| node.has_tag_name("use"))
            .unwrap();
        assert_eq!(
            link.attribute((XLINK_NAMESPACE, "href")),
            Some("#figure-1-edges")
        );
    }

    #[test]
    fn the_alternative_text_names_the_figure() {
        let hidden = inlined(FIGURE, &Place { alt: "", ..PLACE });
        assert!(hidden.contains(" class=\"inline-image\" aria-hidden=\"true\" width="));
        assert!(!hidden.contains("role="));
    }

    #[test]
    fn without_a_size_the_figure_is_as_wide_as_the_page() {
        let place = Place {
            prefix: "p-",
            alt: "",
            width: None,
            height: None,
        };
        assert!(inlined(FIGURE, &place).contains(" width=\"100%\" viewBox="));
        let sized = FIGURE.replacen("<svg ", "<svg width=\"10\" height=\"5\" ", 1);
        let xml = inlined(&sized, &place);
        assert!(!xml.contains("100%"));
        assert!(xml.contains(" width=\"10\" height=\"5\""));
    }

    #[test]
    fn a_figure_without_current_color_stays_an_image() {
        let plain = FIGURE.replace("currentColor", "black");
        assert_eq!(inline(plain.as_bytes(), &PLACE), Inlining::Image(None));
        assert_eq!(inline(b"<svg", &PLACE), Inlining::Image(None));
        let word = FIGURE.replace("currentColor", "notcurrentColors");
        assert_eq!(inline(word.as_bytes(), &PLACE), Inlining::Image(None));
    }

    #[test]
    fn a_figure_outside_the_safe_part_stays_an_image() {
        let cases = [
            ("<title>", "<script>alert(1)</script><title>", "<script>"),
            (
                "<title>",
                "<foreignObject width=\"1\"/><title>",
                "<foreignObject>",
            ),
            (
                "<g id=\"edges\"",
                "<g onclick=\"x()\" id=\"edges\"",
                "onclick",
            ),
            (
                "<g id=\"edges\"",
                "<g style=\"fill:red\" id=\"edges\"",
                "style",
            ),
            ("<g id=\"edges\"", "<g class=\"c\" id=\"edges\"", "class"),
            (
                "xlink:href=\"#edges\"",
                "xlink:href=\"other.svg#a\"",
                "refers",
            ),
            ("url(#arrow)", "url(other.svg#arrow)", "refers"),
            ("url(#arrow)", "url(#a) url(x)", "refers"),
            (
                "stroke=\"currentColor\"",
                "stroke=\"\\63 urrentColor\"",
                "refers",
            ),
            ("id=\"arrow\"", "id=\"a b\"", "id that XHTML"),
            (" viewBox=\"0 0 100 50\"", "", "no viewBox"),
            ("<svg ", "<!DOCTYPE svg><svg ", "DTD"),
            ("</svg>", "", "read as XML"),
        ];
        for (from, to, problem) in cases {
            let svg = FIGURE.replacen(from, to, 1);
            assert_ne!(svg, FIGURE, "{from}");
            match inline(svg.as_bytes(), &PLACE) {
                Inlining::Image(Some(found)) => {
                    assert!(found.contains(problem), "{to}: {found}");
                }
                other => panic!("{to}: {other:?}"),
            }
        }
    }

    #[test]
    fn urls_take_the_prefix() {
        assert_eq!(
            prefix_urls("url(#a) url( '#b' )", "p-").as_deref(),
            Some("url(#p-a) url(#p-b)")
        );
        assert_eq!(prefix_urls("none", "p-").as_deref(), Some("none"));
        assert_eq!(
            prefix_urls("URL(\"#a\")", "p-").as_deref(),
            Some("url(#p-a)")
        );
        assert_eq!(prefix_urls("url(#)", "p-"), None);
        assert_eq!(prefix_urls("url(\"#a')", "p-"), None);
    }
}
