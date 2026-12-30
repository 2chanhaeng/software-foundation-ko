//! The XML documents of an EPUB: the container, the package document, the
//! navigation document, the cover page, and the shell of content documents.
//!
//! The port of verso-press's `VersoPress.Epub.Documents`.

use super::{NavEntry, Package};
use crate::xml;

/// The content of the `mimetype` file.
pub const MIMETYPE: &str = "application/epub+zip";
/// Where the container document is.
pub const CONTAINER_PATH: &str = "META-INF/container.xml";
/// The XML declaration.
const XML_DECLARATION: &str = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>";
/// The namespace of XHTML.
const XHTML_NAMESPACE: &str = "http://www.w3.org/1999/xhtml";
/// The namespace of the EPUB vocabulary (`epub:type`).
const OPS_NAMESPACE: &str = "http://www.idpf.org/2007/ops";
/// The id of the identifier that makes the book unique.
const IDENTIFIER_ID: &str = "book-id";
/// The class of the cover's page.
const COVER_CLASS: &str = "cover-page";
/// The labels of the navigation that the book does not give, by language.
const LABELS: [(&str, [&str; 3]); 2] = [
    ("ko", ["표지", "차례", "본문"]),
    ("en", ["Cover", "Contents", "Start"]),
];

/// A label of the navigation.
#[derive(Clone, Copy, Debug)]
pub enum Label {
    Cover = 0,
    Contents = 1,
    Start = 2,
}

/// A label in a language (its primary subtag), else in English.
pub fn label(language: &str, which: Label) -> String {
    let primary = language
        .split('-')
        .next()
        .unwrap_or_default()
        .to_ascii_lowercase();
    LABELS
        .iter()
        .find(|(known, _)| *known == primary)
        .unwrap_or(&LABELS[1])
        .1[which as usize]
        .to_owned()
}

/// An item of the manifest.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Item {
    pub id: String,
    pub href: String,
    pub media_type: String,
    pub properties: Option<String>,
}

impl Item {
    pub fn new(id: &str, href: &str, media_type: &str) -> Self {
        Item {
            id: id.to_owned(),
            href: href.to_owned(),
            media_type: media_type.to_owned(),
            properties: None,
        }
    }

    /// The item with properties.
    pub fn with(self, properties: &str) -> Self {
        Item {
            properties: Some(properties.to_owned()),
            ..self
        }
    }
}

/// The container document, which says where the package document is.
pub fn container(package: &str) -> String {
    format!(
        "{XML_DECLARATION}\n<container version=\"1.0\" xmlns=\"urn:oasis:names:tc:opendocument:xmlns:container\">\n\
         <rootfiles>\n<rootfile full-path=\"{}\" media-type=\"application/oebps-package+xml\"/>\n</rootfiles>\n</container>\n",
        xml::attr(package)
    )
}

/// An XHTML document.
pub fn xhtml(title: &str, language: &str, stylesheet: &str, body: &str) -> String {
    format!(
        "{XML_DECLARATION}\n<!DOCTYPE html>\n<html xmlns=\"{XHTML_NAMESPACE}\" xmlns:epub=\"{OPS_NAMESPACE}\" lang=\"{language}\" xml:lang=\"{language}\">\n\
         <head>\n<meta charset=\"UTF-8\"/>\n<title>{}</title>\n<link rel=\"stylesheet\" type=\"text/css\" href=\"{}\"/>\n</head>\n\
         <body>\n{body}\n</body>\n</html>\n",
        xml::text(title),
        xml::attr(stylesheet),
        language = xml::attr(language),
    )
}

/// The cover's page: the image on the whole screen, with the title as its
/// text.
pub fn cover(
    title: &str,
    language: &str,
    image: &str,
    size: Option<(u32, u32)>,
    stylesheet: &str,
) -> String {
    let size = size
        .map(|(width, height)| format!(" width=\"{width}\" height=\"{height}\""))
        .unwrap_or_default();
    let body = format!(
        "<div class=\"{COVER_CLASS}\"><img src=\"{}\" alt=\"{}\"{size}/></div>",
        xml::attr(image),
        xml::attr(title)
    );
    xhtml(title, language, stylesheet, &body)
}

/// Entries of the navigation as nested lists.
fn entries(entries: &[NavEntry]) -> String {
    if entries.is_empty() {
        return String::new();
    }
    let items: String = entries
        .iter()
        .map(|entry| {
            format!(
                "<li><a href=\"{}\">{}</a>{}</li>",
                xml::attr(&entry.href),
                xml::text(&entry.label),
                self::entries(&entry.children)
            )
        })
        .collect::<Vec<_>>()
        .join("\n");
    format!("<ol>\n{items}\n</ol>")
}

/// The landmarks of the book: its cover and its start. (The navigation
/// document is not in the spine, so it cannot be a landmark.)
pub fn landmarks(language: &str, cover: Option<&str>, start: &str) -> String {
    let cover = cover
        .map(|cover| {
            format!(
                "<li><a epub:type=\"cover\" href=\"{}\">{}</a></li>\n",
                xml::attr(cover),
                xml::text(&label(language, Label::Cover))
            )
        })
        .unwrap_or_default();
    format!(
        "<nav epub:type=\"landmarks\" id=\"landmarks\" hidden=\"hidden\">\n<ol>\n{cover}\
         <li><a epub:type=\"bodymatter\" href=\"{}\">{}</a></li>\n</ol>\n</nav>",
        xml::attr(start),
        xml::text(&label(language, Label::Start))
    )
}

/// The navigation document.
pub fn navigation(
    title: &str,
    language: &str,
    heading: &str,
    nav: &[NavEntry],
    landmarks: &str,
    stylesheet: &str,
) -> String {
    let body = format!(
        "<nav epub:type=\"toc\" id=\"toc\" role=\"doc-toc\">\n<h1>{}</h1>\n{}\n</nav>\n{landmarks}",
        xml::text(heading),
        entries(nav)
    );
    xhtml(title, language, stylesheet, &body)
}

/// A `<meta>` that refines an element of the metadata.
fn refinement(id: &str, property: &str, value: &str, scheme: Option<&str>) -> String {
    let scheme = scheme
        .map(|scheme| format!(" scheme=\"{scheme}\""))
        .unwrap_or_default();
    format!(
        "<meta refines=\"#{id}\" property=\"{property}\"{scheme}>{}</meta>",
        xml::text(value)
    )
}

/// The package document.
pub fn package(package: &Package, manifest: &[Item], spine: &[&str], has_cover: bool) -> String {
    let people = |names: &[String], element: &str, stem: &str, role: &str| -> Vec<String> {
        names
            .iter()
            .enumerate()
            .flat_map(|(index, name)| {
                let id = format!("{stem}-{}", index + 1);
                [
                    format!(
                        "<dc:{element} id=\"{id}\">{}</dc:{element}>",
                        xml::text(name)
                    ),
                    refinement(&id, "role", role, Some("marc:relators")),
                ]
            })
            .collect()
    };
    let optional = |element: &str, value: &Option<String>| {
        value
            .as_ref()
            .map(|value| format!("<dc:{element}>{}</dc:{element}>", xml::text(value)))
    };
    let metadata: Vec<String> = [
        format!(
            "<dc:identifier id=\"{IDENTIFIER_ID}\">{}</dc:identifier>",
            xml::text(&package.identifier)
        ),
        format!(
            "<dc:title id=\"title\">{}</dc:title>",
            xml::text(&package.title)
        ),
        refinement("title", "title-type", "main", None),
        format!(
            "<dc:language>{}</dc:language>",
            xml::text(&package.language)
        ),
    ]
    .into_iter()
    .chain(people(&package.authors, "creator", "creator", "aut"))
    .chain(people(
        &package.translators,
        "contributor",
        "contributor",
        "trl",
    ))
    .chain(optional("publisher", &package.publisher))
    .chain(optional("date", &package.date))
    .chain(optional("rights", &package.rights))
    .chain(optional("description", &package.description))
    .chain(std::iter::once(format!(
        "<meta property=\"dcterms:modified\">{}</meta>",
        package.modified.iso()
    )))
    .chain(has_cover.then(|| "<meta name=\"cover\" content=\"cover-image\"/>".to_owned()))
    .collect();
    let items: Vec<String> = manifest
        .iter()
        .map(|item| {
            let properties = item
                .properties
                .as_ref()
                .map(|properties| format!(" properties=\"{}\"", xml::attr(properties)))
                .unwrap_or_default();
            format!(
                "<item id=\"{}\" href=\"{}\" media-type=\"{}\"{properties}/>",
                xml::attr(&item.id),
                xml::attr(&crate::links::percent_encode(&item.href)),
                xml::attr(&item.media_type)
            )
        })
        .collect();
    let itemrefs: Vec<String> = spine
        .iter()
        .map(|id| format!("<itemref idref=\"{}\"/>", xml::attr(id)))
        .collect();
    format!(
        "{XML_DECLARATION}\n<package xmlns=\"http://www.idpf.org/2007/opf\" version=\"3.0\" unique-identifier=\"{IDENTIFIER_ID}\" xml:lang=\"{}\">\n\
         <metadata xmlns:dc=\"http://purl.org/dc/elements/1.1/\">\n{}\n</metadata>\n\
         <manifest>\n{}\n</manifest>\n<spine>\n{}\n</spine>\n</package>\n",
        xml::attr(&package.language),
        metadata.join("\n"),
        items.join("\n"),
        itemrefs.join("\n")
    )
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::zip::Timestamp;

    #[test]
    fn packages_list_people_with_roles() {
        let package = Package {
            identifier: "urn:x".into(),
            title: "책 & 제목".into(),
            language: "ko".into(),
            authors: vec!["A".into()],
            translators: vec!["T".into()],
            publisher: None,
            rights: Some("MIT".into()),
            date: None,
            description: None,
            modified: Timestamp::from_unix(0),
        };
        let opf = self::package(
            &package,
            &[Item::new("p", "text/a b.xhtml", "application/xhtml+xml")],
            &["p"],
            false,
        );
        assert!(opf.contains("<dc:title id=\"title\">책 &amp; 제목</dc:title>"));
        assert!(opf.contains(
            "<meta refines=\"#creator-1\" property=\"role\" scheme=\"marc:relators\">aut</meta>"
        ));
        assert!(opf.contains("<dc:contributor id=\"contributor-1\">T</dc:contributor>"));
        assert!(opf.contains("href=\"text/a%20b.xhtml\""));
        assert!(
            opf.contains("<meta property=\"dcterms:modified\">1980-01-01T00:00:00Z</meta>")
                || opf.contains("1970-01-01T00:00:00Z")
        );
        assert!(roxmltree::Document::parse(&opf).is_ok());
    }

    #[test]
    fn labels_follow_the_language() {
        assert_eq!(label("ko-KR", Label::Contents), "차례");
        assert_eq!(label("fr", Label::Cover), "Cover");
    }
}
