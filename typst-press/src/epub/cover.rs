//! The cover of an EPUB: a PNG, JPEG, or SVG file.
//!
//! As in verso-press, the image goes in byte for byte, and its kind is told
//! by its content, not its name. An SVG cover must stand alone: it is shown
//! by `img`, which loads nothing the drawing refers to, so a cover that
//! refers to other files (or has scripts) is refused rather than shown
//! broken. Images inside the drawing as `data:` URIs are fine, as are
//! references to its own ids (`url(#gradient)`).

use std::path::Path;

use crate::error::{Error, Result};
use crate::images;

/// The media types a cover can have.
const COVER_TYPES: [(&str, &str); 3] = [
    ("image/png", "png"),
    ("image/jpeg", "jpg"),
    ("image/svg+xml", "svg"),
];
/// The XLink namespace, whose `href` SVG 1.1 uses.
const XLINK_NAMESPACE: &str = "http://www.w3.org/1999/xlink";
/// Where a PNG file gives its width and height.
const PNG_SIZE: std::ops::Range<usize> = 16..24;

/// A cover image.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Cover {
    pub media_type: &'static str,
    pub extension: &'static str,
    pub bytes: Vec<u8>,
    /// Its width and height in pixels (in its own units for SVG), when
    /// known.
    pub size: Option<(u32, u32)>,
}

/// The width and height of a PNG image.
fn png_size(bytes: &[u8]) -> Option<(u32, u32)> {
    let size = bytes.get(PNG_SIZE)?;
    let number = |part: &[u8]| part.try_into().ok().map(u32::from_be_bytes);
    Some((number(&size[..4])?, number(&size[4..])?))
}

/// Whether a reference in an SVG stays inside the drawing.
fn stays_inside(reference: &str) -> bool {
    let reference = reference.trim().trim_matches(|c| c == '"' || c == '\'');
    reference.starts_with('#') || reference.starts_with("data:")
}

/// The references of `url(...)` in CSS text.
fn css_urls(css: &str) -> Vec<&str> {
    css.split("url(")
        .skip(1)
        .filter_map(|rest| rest.split_once(')').map(|(inside, _)| inside))
        .collect()
}

/// What makes an SVG drawing unfit for a cover, if anything, and its size.
fn check_svg(text: &str) -> std::result::Result<Option<(u32, u32)>, String> {
    let options = roxmltree::ParsingOptions {
        allow_dtd: true,
        ..roxmltree::ParsingOptions::default()
    };
    let document = roxmltree::Document::parse_with_options(text, options)
        .map_err(|error| format!("the SVG is not well-formed XML: {error}"))?;
    let root = document.root_element();
    if root.tag_name().name() != "svg" {
        return Err("the file's root element is not svg".into());
    }
    let problems: Vec<String> = root
        .descendants()
        .filter(|node| node.is_element())
        .flat_map(|node| {
            let name = node.tag_name().name();
            let element = matches!(name, "script" | "foreignObject")
                .then(|| format!("it has a {name} element"));
            let style = (name == "style")
                .then(|| node.text().unwrap_or_default())
                .into_iter()
                .flat_map(|css| {
                    let imports = css
                        .contains("@import")
                        .then(|| "its style imports a file".to_owned());
                    css_urls(css)
                        .into_iter()
                        .filter(|url| !stays_inside(url))
                        .map(|url| format!("its style refers to {url}"))
                        .chain(imports)
                        .collect::<Vec<_>>()
                });
            let attributes = node.attributes().flat_map(|attribute| {
                let value = attribute.value();
                let href = attribute.name() == "href"
                    && matches!(attribute.namespace(), None | Some(XLINK_NAMESPACE));
                let reference =
                    (href && !stays_inside(value)).then(|| format!("it refers to {value}"));
                let event = attribute
                    .name()
                    .starts_with("on")
                    .then(|| format!("it has a script in {}", attribute.name()));
                let urls = css_urls(value)
                    .into_iter()
                    .filter(|url| !stays_inside(url))
                    .map(|url| format!("it refers to {url}"));
                reference
                    .into_iter()
                    .chain(event)
                    .chain(urls)
                    .collect::<Vec<_>>()
            });
            element
                .into_iter()
                .chain(style)
                .chain(attributes)
                .collect::<Vec<_>>()
        })
        .collect();
    if let Some(problem) = problems.first() {
        return Err(format!(
            "an SVG cover must stand alone, but {problem}{}",
            if problems.len() > 1 {
                format!(" (and {} more)", problems.len() - 1)
            } else {
                String::new()
            }
        ));
    }
    let number = |value: &str| {
        value
            .trim()
            .trim_end_matches("px")
            .parse::<f64>()
            .ok()
            .filter(|n| n.is_finite() && *n > 0.0)
    };
    let view_box = root.attribute("viewBox").and_then(|view_box| {
        let parts: Vec<f64> = view_box
            .split(|c: char| c.is_whitespace() || c == ',')
            .filter(|part| !part.is_empty())
            .filter_map(|part| part.parse().ok())
            .collect();
        match parts.as_slice() {
            [_, _, width, height] if *width > 0.0 && *height > 0.0 => Some((*width, *height)),
            _ => None,
        }
    });
    let attributes = root
        .attribute("width")
        .and_then(number)
        .zip(root.attribute("height").and_then(number));
    Ok(view_box
        .or(attributes)
        .map(|(width, height)| (width.round() as u32, height.round() as u32)))
}

/// Reads a cover file.
pub fn read(path: &Path) -> Result<Cover> {
    let bytes = std::fs::read(path).map_err(|error| Error::io(path, error))?;
    from_bytes(bytes).map_err(|problem| Error::Cover(format!("{}: {problem}", path.display())))
}

/// A cover from the bytes of its file.
pub fn from_bytes(bytes: Vec<u8>) -> std::result::Result<Cover, String> {
    let media_type = images::sniff(&bytes).ok_or("the cover is not a PNG, JPEG, or SVG image")?;
    let (media_type, extension) = COVER_TYPES
        .iter()
        .find(|(known, _)| *known == media_type)
        .copied()
        .ok_or_else(|| format!("a cover must be PNG, JPEG, or SVG, not {media_type}"))?;
    let size = match extension {
        "png" => png_size(&bytes),
        "svg" => {
            let text = std::str::from_utf8(&bytes).map_err(|_| "the SVG is not UTF-8")?;
            check_svg(text)?
        }
        _ => None,
    };
    Ok(Cover {
        media_type,
        extension,
        bytes,
        size,
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn standalone_svgs_are_covers() {
        let svg = r##"<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" viewBox="0 0 1200 1600">
            <defs><linearGradient id="g"/></defs><rect fill="url(#g)"/>
            <image xlink:href="data:image/png;base64,AAAA"/></svg>"##;
        let cover = from_bytes(svg.as_bytes().to_vec()).unwrap();
        assert_eq!(cover.extension, "svg");
        assert_eq!(cover.size, Some((1200, 1600)));
    }

    #[test]
    fn svgs_that_refer_elsewhere_are_refused() {
        let outside = r#"<svg xmlns="http://www.w3.org/2000/svg"><image href="photo.jpg"/></svg>"#;
        assert!(
            from_bytes(outside.as_bytes().to_vec())
                .unwrap_err()
                .contains("photo.jpg")
        );
        let script = r#"<svg xmlns="http://www.w3.org/2000/svg"><script>x</script></svg>"#;
        assert!(from_bytes(script.as_bytes().to_vec()).is_err());
        let style = r#"<svg xmlns="http://www.w3.org/2000/svg"><style>@font-face{src:url(f.woff)}</style></svg>"#;
        assert!(from_bytes(style.as_bytes().to_vec()).is_err());
    }

    #[test]
    fn png_sizes_are_read() {
        let png = [
            b"\x89PNG\r\n\x1a\n".as_slice(),
            &[0, 0, 0, 13],
            b"IHDR",
            &[0, 0, 4, 176, 0, 0, 6, 64],
        ]
        .concat();
        assert_eq!(from_bytes(png).unwrap().size, Some((1200, 1600)));
        assert!(from_bytes(b"GIF89a".to_vec()).is_err());
    }
}
