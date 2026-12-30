//! The images of a book, as files.
//!
//! Typst embeds every image as a base64 `data:` URI, in every document that
//! shows it. The outputs keep each image once, as a file named in the order
//! the images first appear (`img-001.svg`), so the same input always gives
//! the same names. Images that are files of the input (an `<img>` written by
//! hand to a bundle asset) are read from it. Images of other sites cannot go
//! into an EPUB and are left as their text, with a warning.

use std::collections::HashMap;

use base64::Engine as _;

use crate::links;
use crate::model::{Href, Page, Visit, images, walk_page};

/// The stem of the names of image files.
pub const IMAGE_STEM: &str = "img";
/// The image types that EPUB 3 readers must support (its core media types).
pub const MEDIA_TYPES: [(&str, &str); 5] = [
    ("image/png", "png"),
    ("image/jpeg", "jpg"),
    ("image/gif", "gif"),
    ("image/svg+xml", "svg"),
    ("image/webp", "webp"),
];
/// The marks at the start of image files, for files whose type is not given.
const SIGNATURES: [(&[u8], &str); 5] = [
    (b"\x89PNG\r\n\x1a\n", "image/png"),
    (b"\xff\xd8\xff", "image/jpeg"),
    (b"GIF87a", "image/gif"),
    (b"GIF89a", "image/gif"),
    (b"RIFF", "image/webp"),
];

/// An image file of the outputs.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct ImageFile {
    /// Its name (`img-001.svg`).
    pub name: String,
    pub media_type: &'static str,
    pub bytes: Vec<u8>,
}

/// The images of a book, and what became of each source.
#[derive(Clone, Debug, Default)]
pub struct Images {
    pub files: Vec<ImageFile>,
    sources: HashMap<String, Result<usize, String>>,
}

/// The key of an image source: data URIs and addresses as they are, paths
/// resolved against their page.
fn key(page: &str, src: &str) -> String {
    if src.starts_with("data:") || links::is_external(src) {
        src.to_owned()
    } else {
        match links::resolve(page, src) {
            Href::Internal(target) => format!("file:{}", target.page),
            Href::External(address) | Href::Broken(address) => address,
        }
    }
}

/// The media type and bytes of a `data:` URI.
pub fn parse_data_uri(src: &str) -> Result<(Option<String>, Vec<u8>), String> {
    let rest = src.strip_prefix("data:").ok_or("not a data URI")?;
    let (header, data) = rest.split_once(',').ok_or("a data URI without a comma")?;
    let mut parameters = header.split(';');
    let media_type = parameters
        .next()
        .map(|media| media.trim().to_ascii_lowercase())
        .filter(|media| !media.is_empty());
    let base64 = parameters.any(|parameter| parameter.trim() == "base64");
    let bytes = if base64 {
        let cleaned: String = data.chars().filter(|c| !c.is_ascii_whitespace()).collect();
        base64::engine::general_purpose::STANDARD
            .decode(links::percent_decode(&cleaned))
            .map_err(|error| format!("bad base64 in a data URI: {error}"))?
    } else {
        links::percent_decode(data).into_bytes()
    };
    Ok((media_type, bytes))
}

/// The type of image bytes by their first bytes (SVG by its root element).
pub fn sniff(bytes: &[u8]) -> Option<&'static str> {
    SIGNATURES
        .iter()
        .find(|(signature, _)| bytes.starts_with(signature))
        .map(|(_, media_type)| *media_type)
        .filter(|media_type| *media_type != "image/webp" || bytes.get(8..12) == Some(b"WEBP"))
        .or_else(|| {
            let head = String::from_utf8_lossy(&bytes[..bytes.len().min(2048)]);
            head.contains("<svg").then_some("image/svg+xml")
        })
}

/// The supported media type (as the constant) and the extension of a type.
fn supported(media_type: &str) -> Option<(&'static str, &'static str)> {
    MEDIA_TYPES
        .iter()
        .find(|(known, _)| *known == media_type)
        .copied()
}

/// Reads one source into a media type and bytes.
fn load(
    page: &str,
    src: &str,
    read: &dyn Fn(&str) -> Option<Vec<u8>>,
) -> Result<(&'static str, Vec<u8>), String> {
    let (declared, bytes) = if src.starts_with("data:") {
        parse_data_uri(src)?
    } else if links::is_external(src) {
        return Err(format!(
            "the image is on another site, which an EPUB cannot show: {src}"
        ));
    } else {
        let path = match links::resolve(page, src) {
            Href::Internal(target) => target.page,
            _ => return Err(format!("the image path leaves the input: {src}")),
        };
        let bytes = read(&path).ok_or_else(|| format!("the image file is missing: {path}"))?;
        (None, bytes)
    };
    let media_type = declared
        .as_deref()
        .and_then(supported)
        .map(|(media_type, _)| media_type)
        .or_else(|| sniff(&bytes))
        .ok_or_else(|| {
            format!(
                "the image is of a type that EPUB readers need not show ({})",
                declared.unwrap_or_else(|| "unknown".to_owned())
            )
        })?;
    Ok((media_type, bytes))
}

impl Images {
    /// The images of pages, in the order they first appear, each once:
    /// `read` gives the bytes of a file of the input.
    pub fn collect(pages: &[Page], read: &dyn Fn(&str) -> Option<Vec<u8>>) -> Self {
        let sources: Vec<(String, String)> = pages
            .iter()
            .flat_map(|page| {
                let visits: Vec<Visit<'_>> = walk_page(page);
                images(&visits)
                    .into_iter()
                    .map(|image| (page.path.clone(), image.src.clone()))
                    .collect::<Vec<_>>()
            })
            .collect();
        sources
            .into_iter()
            .fold(Images::default(), |images, (page, src)| {
                images.with(&page, &src, read)
            })
    }

    /// These images and one more source.
    fn with(mut self, page: &str, src: &str, read: &dyn Fn(&str) -> Option<Vec<u8>>) -> Self {
        let key = key(page, src);
        if self.sources.contains_key(&key) {
            return self;
        }
        let outcome = load(page, src, read).map(|(media_type, bytes)| {
            match self.files.iter().position(|file| file.bytes == bytes) {
                Some(index) => index,
                None => {
                    let extension = supported(media_type).map_or("bin", |(_, ext)| ext);
                    let name = format!("{IMAGE_STEM}-{:03}.{extension}", self.files.len() + 1);
                    self.files.push(ImageFile {
                        name,
                        media_type,
                        bytes,
                    });
                    self.files.len() - 1
                }
            }
        });
        self.sources.insert(key, outcome);
        self
    }

    /// The file of an image source on a page, or why there is none.
    pub fn lookup(&self, page: &str, src: &str) -> Result<&ImageFile, &str> {
        match self.sources.get(&key(page, src)) {
            Some(Ok(index)) => Ok(&self.files[*index]),
            Some(Err(problem)) => Err(problem),
            None => Err("the image was not collected"),
        }
    }

    /// Why sources could not be used, each once, in no particular order.
    pub fn problems(&self) -> Vec<String> {
        let mut problems: Vec<String> = self
            .sources
            .values()
            .filter_map(|outcome| outcome.as_ref().err().cloned())
            .collect();
        problems.sort();
        problems.dedup();
        problems
    }

    /// How many sources were read (references, once each).
    pub fn source_count(&self) -> usize {
        self.sources.len()
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::model::{Attrs, Block, Image, Inline};

    fn page(path: &str, srcs: &[&str]) -> Page {
        Page {
            path: path.to_owned(),
            title: String::new(),
            lang: None,
            blocks: vec![Block::Para {
                attrs: Attrs::default(),
                children: srcs
                    .iter()
                    .map(|src| {
                        Inline::Image(Image {
                            src: (*src).to_owned(),
                            alt: String::new(),
                            width: None,
                            height: None,
                        })
                    })
                    .collect(),
            }],
            notes: Vec::new(),
        }
    }

    const SVG: &str =
        "data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciLz4=";

    #[test]
    fn data_uris_decode() {
        let (media, bytes) = parse_data_uri(SVG).unwrap();
        assert_eq!(media.as_deref(), Some("image/svg+xml"));
        assert!(bytes.starts_with(b"<svg"));
        let (media, bytes) = parse_data_uri("data:,a%20b").unwrap();
        assert_eq!(media, None);
        assert_eq!(bytes, b"a b");
    }

    #[test]
    fn images_are_kept_once_in_order() {
        let png = [b"\x89PNG\r\n\x1a\n".as_slice(), b"rest"].concat();
        let read = |path: &str| (path == "lf/fig.png").then(|| png.clone());
        let pages = vec![
            page("lf/a.html", &[SVG, "fig.png", "https://x.org/a.png"]),
            page("lf/b.html", &[SVG, "../lf/fig.png", "missing.png"]),
        ];
        let images = Images::collect(&pages, &read);
        let names: Vec<&str> = images.files.iter().map(|f| f.name.as_str()).collect();
        assert_eq!(names, vec!["img-001.svg", "img-002.png"]);
        assert_eq!(
            images.lookup("lf/b.html", "../lf/fig.png").unwrap().name,
            "img-002.png"
        );
        assert!(images.lookup("lf/a.html", "https://x.org/a.png").is_err());
        assert_eq!(images.problems().len(), 2);
    }

    #[test]
    fn sniffing_knows_the_core_types() {
        assert_eq!(sniff(b"\xff\xd8\xff\xe0"), Some("image/jpeg"));
        assert_eq!(
            sniff(b"<?xml version=\"1.0\"?><svg/>"),
            Some("image/svg+xml")
        );
        assert_eq!(sniff(b"RIFF....WEBPVP8 "), Some("image/webp"));
        assert_eq!(sniff(b"RIFF....WAVE"), None);
    }
}
