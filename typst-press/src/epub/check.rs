//! Checking an EPUB before it is written.
//!
//! The port of verso-press's `VersoPress.Epub.Check`, widened: every XHTML
//! file must be well-formed XML, ids must be unique in each file, every
//! reference between the files of the book (`a`, `img`, `link`) must lead to
//! a file of the book and, with a fragment, to an id in it, the package
//! document must list every file of the book and nothing else, and it must
//! give the `svg` property to exactly the XHTML files with SVG in them.
//! EPUBCheck checks much more; this check runs every time and proves that no
//! link dangles.

use std::collections::{BTreeMap, BTreeSet, HashMap, HashSet};

use super::SVG_PROPERTY;
use crate::figures::SVG_NAMESPACE;
use crate::links;

/// The attributes that refer to files, by the elements that have them.
const REFERENCES: [(&str, &str); 4] = [
    ("a", "href"),
    ("img", "src"),
    ("link", "href"),
    ("object", "data"),
];
/// The files of an EPUB that the package document does not list.
const UNLISTED: [&str; 2] = ["mimetype", "META-INF/container.xml"];

/// What the check found.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Report {
    /// XHTML files checked.
    pub documents: usize,
    /// References between files of the book that were followed.
    pub references: usize,
    /// References with a fragment, whose id was found.
    pub fragments: usize,
    pub problems: Vec<String>,
}

/// An XHTML file's ids, the references in it, and whether it has SVG.
struct Parsed {
    ids: HashSet<String>,
    references: Vec<String>,
    has_svg: bool,
    problems: Vec<String>,
}

fn parse(name: &str, text: &str) -> Parsed {
    let options = roxmltree::ParsingOptions {
        allow_dtd: true,
        ..roxmltree::ParsingOptions::default()
    };
    match roxmltree::Document::parse_with_options(text, options) {
        Err(error) => Parsed {
            ids: HashSet::new(),
            references: Vec::new(),
            has_svg: false,
            problems: vec![format!("{name}: not well-formed XML: {error}")],
        },
        Ok(document) => {
            let elements: Vec<roxmltree::Node<'_, '_>> = document
                .descendants()
                .filter(|node| node.is_element())
                .collect();
            let ids: Vec<&str> = elements
                .iter()
                .filter_map(|node| node.attribute("id"))
                .collect();
            let unique: HashSet<String> = ids.iter().map(|id| (*id).to_owned()).collect();
            let repeated: BTreeSet<&str> = ids
                .iter()
                .enumerate()
                .filter(|(index, id)| ids[..*index].contains(id))
                .map(|(_, id)| *id)
                .collect();
            let references = elements
                .iter()
                .filter_map(|node| {
                    REFERENCES
                        .iter()
                        .find(|(element, _)| node.tag_name().name() == *element)
                        .and_then(|(_, attribute)| node.attribute(*attribute))
                        .map(str::to_owned)
                })
                .collect();
            Parsed {
                ids: unique,
                references,
                has_svg: elements
                    .iter()
                    .any(|node| node.tag_name().namespace() == Some(SVG_NAMESPACE)),
                problems: repeated
                    .into_iter()
                    .map(|id| format!("{name}: the id {id} repeats"))
                    .collect(),
            }
        }
    }
}

/// The files that the package document lists, by their paths in the
/// container, with their properties.
fn manifest(package: &str, package_path: &str) -> Result<Vec<(String, Vec<String>)>, String> {
    let document = roxmltree::Document::parse(package)
        .map_err(|error| format!("{package_path}: not well-formed XML: {error}"))?;
    Ok(document
        .descendants()
        .filter(|node| node.has_tag_name("item"))
        .filter_map(|node| {
            let path = links::join(
                package_path,
                &links::percent_decode(node.attribute("href")?),
            )?;
            let properties = node
                .attribute("properties")
                .unwrap_or_default()
                .split_whitespace()
                .map(str::to_owned)
                .collect();
            Some((path, properties))
        })
        .collect())
}

/// Checks the files of an EPUB, by their paths in the container.
pub fn check(files: &[(String, Vec<u8>)], package_path: &str) -> Report {
    let names: HashSet<&str> = files.iter().map(|(name, _)| name.as_str()).collect();
    let xhtml: BTreeMap<&str, Parsed> = files
        .iter()
        .filter(|(name, _)| name.ends_with(".xhtml"))
        .map(|(name, bytes)| {
            let parsed = match std::str::from_utf8(bytes) {
                Ok(text) => parse(name, text),
                Err(_) => Parsed {
                    ids: HashSet::new(),
                    references: Vec::new(),
                    has_svg: false,
                    problems: vec![format!("{name}: not UTF-8")],
                },
            };
            (name.as_str(), parsed)
        })
        .collect();
    let followed: Vec<(String, bool, Option<String>)> = xhtml
        .iter()
        .flat_map(|(name, parsed)| {
            parsed
                .references
                .iter()
                .filter(|reference| !links::is_external(reference))
                .map(|reference| {
                    let (path, fragment) = match reference.split_once('#') {
                        Some((path, fragment)) => (path, Some(links::percent_decode(fragment))),
                        None => (reference.as_str(), None),
                    };
                    let target = if path.is_empty() {
                        Some((*name).to_owned())
                    } else {
                        links::join(name, &links::percent_decode(path))
                    };
                    let problem = match &target {
                        None => Some(format!("{name}: {reference} leaves the book")),
                        Some(target) if !names.contains(target.as_str()) => {
                            Some(format!("{name}: {reference} leads to no file"))
                        }
                        Some(target) => fragment.as_ref().and_then(|fragment| {
                            let found = xhtml
                                .get(target.as_str())
                                .is_some_and(|doc| doc.ids.contains(fragment));
                            (!found)
                                .then(|| format!("{name}: {reference} leads to no id in {target}"))
                        }),
                    };
                    (reference.clone(), fragment.is_some(), problem)
                })
                .collect::<Vec<_>>()
        })
        .collect();
    let listed = match files.iter().find(|(name, _)| name == package_path) {
        None => Err(format!("{package_path} is missing")),
        Some((_, bytes)) => std::str::from_utf8(bytes)
            .map_err(|_| format!("{package_path}: not UTF-8"))
            .and_then(|text| manifest(text, package_path)),
    };
    let manifest_problems = match listed {
        Err(problem) => vec![problem],
        Ok(items) => {
            let svg = items
                .iter()
                .filter_map(|(path, properties)| {
                    let declared = properties.iter().any(|p| p == SVG_PROPERTY);
                    let has_svg = xhtml.get(path.as_str()).is_some_and(|doc| doc.has_svg);
                    match (has_svg, declared) {
                        (true, false) => Some(format!(
                            "{path} has SVG in it, but {package_path} does not give it the svg property"
                        )),
                        (false, true) => Some(format!(
                            "{package_path} gives {path} the svg property, but it has no SVG in it"
                        )),
                        _ => None,
                    }
                })
                .collect::<Vec<_>>();
            let listed: Vec<String> = items.into_iter().map(|(path, _)| path).collect();
            let listed_set: HashSet<&str> = listed.iter().map(String::as_str).collect();
            let missing = listed
                .iter()
                .filter(|path| !names.contains(path.as_str()))
                .map(|path| format!("{package_path} lists {path}, which is missing"));
            let unlisted = files
                .iter()
                .map(|(name, _)| name.as_str())
                .filter(|name| {
                    *name != package_path && !UNLISTED.contains(name) && !listed_set.contains(name)
                })
                .map(|name| format!("{name} is not in the manifest of {package_path}"));
            let counts = listed
                .iter()
                .fold(HashMap::<&str, usize>::new(), |mut counts, path| {
                    *counts.entry(path.as_str()).or_default() += 1;
                    counts
                });
            let twice = counts
                .into_iter()
                .filter(|(_, count)| *count > 1)
                .map(|(path, _)| format!("{package_path} lists {path} twice"));
            missing.chain(unlisted).chain(twice).chain(svg).collect()
        }
    };
    Report {
        documents: xhtml.len(),
        references: followed.len(),
        fragments: followed
            .iter()
            .filter(|(_, fragment, problem)| *fragment && problem.is_none())
            .count(),
        problems: xhtml
            .values()
            .flat_map(|parsed| parsed.problems.clone())
            .chain(followed.into_iter().filter_map(|(_, _, problem)| problem))
            .chain(manifest_problems)
            .collect(),
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn file(name: &str, text: &str) -> (String, Vec<u8>) {
        (name.to_owned(), text.as_bytes().to_vec())
    }

    const PACKAGE: &str = "<package><manifest><item href=\"text/a.xhtml\"/><item href=\"text/b.xhtml\"/></manifest></package>";

    #[test]
    fn links_must_land() {
        let files = vec![
            file("mimetype", "application/epub+zip"),
            file("OEBPS/content.opf", PACKAGE),
            file(
                "OEBPS/text/a.xhtml",
                "<!DOCTYPE html><html><body><a href=\"b.xhtml#x\">x</a><a href=\"#me\" id=\"me\">me</a></body></html>",
            ),
            file(
                "OEBPS/text/b.xhtml",
                "<html><body><p id=\"x\"/></body></html>",
            ),
        ];
        let report = check(&files, "OEBPS/content.opf");
        assert_eq!(report.problems, Vec::<String>::new());
        assert_eq!(
            (report.documents, report.references, report.fragments),
            (2, 2, 2)
        );
    }

    #[test]
    fn svg_in_a_page_is_declared() {
        let package = "<package><manifest><item href=\"text/a.xhtml\" properties=\"svg\"/>\
            <item href=\"text/b.xhtml\"/><item href=\"text/c.xhtml\" properties=\"svg\"/>\
            </manifest></package>";
        let svg = "<html xmlns=\"http://www.w3.org/1999/xhtml\"><body>\
            <svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 1 1\"/></body></html>";
        let files = vec![
            file("OEBPS/content.opf", package),
            file("OEBPS/text/a.xhtml", svg),
            file("OEBPS/text/b.xhtml", svg),
            file("OEBPS/text/c.xhtml", "<html><body><p/></body></html>"),
        ];
        assert_eq!(
            check(&files, "OEBPS/content.opf").problems,
            vec![
                "OEBPS/text/b.xhtml has SVG in it, but OEBPS/content.opf does not give it the svg property",
                "OEBPS/content.opf gives OEBPS/text/c.xhtml the svg property, but it has no SVG in it",
            ]
        );
    }

    #[test]
    fn problems_are_found() {
        let files = vec![
            file("OEBPS/content.opf", PACKAGE),
            file(
                "OEBPS/text/a.xhtml",
                "<html><body><a href=\"b.xhtml#y\">x</a><img src=\"../images/no.png\"/><p id=\"d\"/><p id=\"d\"/></body></html>",
            ),
            file("OEBPS/text/b.xhtml", "<html><body><p></body></html>"),
            file("OEBPS/extra.css", ""),
        ];
        let problems = check(&files, "OEBPS/content.opf").problems;
        assert_eq!(problems.len(), 5, "{problems:#?}");
        assert!(problems.iter().any(|p| p.contains("not well-formed")));
        assert!(problems.iter().any(|p| p.contains("the id d repeats")));
        assert!(problems.iter().any(|p| p.contains("leads to no file")));
        assert!(problems.iter().any(|p| p.contains("leads to no id")));
        assert!(
            problems
                .iter()
                .any(|p| p.contains("extra.css is not in the manifest"))
        );
    }
}
