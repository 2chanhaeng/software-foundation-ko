//! Reading the input: a bundle directory or a single HTML file.
//!
//! A bundle (`typst compile --format bundle`) is a directory of HTML
//! documents, one per `document(...)` of the source, plus its assets. Every
//! `.html` file in it is read; the reading order comes later, from the table
//! of contents of the entry document ([`crate::book`]). A single HTML file
//! (`--format html`) is one document, which the book splits.

use std::path::{Path, PathBuf};

use crate::dom::{self, Document};
use crate::error::{Error, Result};

/// The extensions of HTML documents.
const HTML_EXTENSIONS: [&str; 2] = ["html", "htm"];
/// How many threads parse the documents of a bundle.
const PARSE_THREADS: usize = 8;

/// What the input is.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Kind {
    Bundle,
    Single,
}

/// The documents of the input, parsed, by their paths (`/`-separated, from
/// the bundle's directory), in the order of their paths.
#[derive(Clone, Debug)]
pub struct Input {
    pub kind: Kind,
    /// The bundle's directory, or the directory of the single file.
    pub root: PathBuf,
    /// The path of the document that the book starts with.
    pub entry: String,
    pub documents: Vec<(String, Document)>,
}

impl Input {
    /// The bytes of a file of the input, by its path from the root.
    pub fn read_file(&self, path: &str) -> Option<Vec<u8>> {
        let relative = crate::links::normalize(path)?;
        std::fs::read(self.root.join(relative)).ok()
    }
}

/// The `/`-separated path of a file under a directory.
fn relative_path(root: &Path, file: &Path) -> Option<String> {
    let relative = file.strip_prefix(root).ok()?;
    relative
        .components()
        .map(|component| component.as_os_str().to_str().map(str::to_owned))
        .collect::<Option<Vec<_>>>()
        .map(|parts| parts.join("/"))
}

/// The HTML files under a directory, sorted by path.
fn html_files(root: &Path) -> Result<Vec<PathBuf>> {
    let entries = std::fs::read_dir(root).map_err(|error| Error::io(root, error))?;
    let mut paths = entries
        .map(|entry| {
            entry
                .map(|entry| entry.path())
                .map_err(|error| Error::io(root, error))
        })
        .collect::<Result<Vec<_>>>()?;
    paths.sort();
    paths
        .into_iter()
        .filter(|path| {
            !path
                .file_name()
                .and_then(|name| name.to_str())
                .is_some_and(|name| name.starts_with('.'))
        })
        .map(|path| {
            if path.is_dir() {
                html_files(&path)
            } else {
                let html = path
                    .extension()
                    .and_then(|ext| ext.to_str())
                    .is_some_and(|ext| {
                        HTML_EXTENSIONS.contains(&ext.to_ascii_lowercase().as_str())
                    });
                Ok(if html { vec![path] } else { Vec::new() })
            }
        })
        .collect::<Result<Vec<_>>>()
        .map(|nested| nested.into_iter().flatten().collect())
}

/// Reads and parses files, on several threads, keeping their order.
fn parse_files(root: &Path, files: &[PathBuf]) -> Result<Vec<(String, Document)>> {
    let chunk = files.len().div_ceil(PARSE_THREADS).max(1);
    std::thread::scope(|scope| {
        let handles: Vec<_> = files
            .chunks(chunk)
            .map(|part| {
                scope.spawn(move || {
                    part.iter()
                        .map(|file| {
                            let text = std::fs::read_to_string(file)
                                .map_err(|error| Error::io(file, error))?;
                            let path = relative_path(root, file).ok_or_else(|| {
                                Error::Input(format!(
                                    "{} has a path that is not UTF-8",
                                    file.display()
                                ))
                            })?;
                            Ok((path, dom::parse(&text)))
                        })
                        .collect::<Result<Vec<_>>>()
                })
            })
            .collect();
        handles
            .into_iter()
            .map(|handle| {
                handle
                    .join()
                    .unwrap_or_else(|_| Err(Error::Input("a parser thread panicked".into())))
            })
            .collect::<Result<Vec<_>>>()
            .map(|parts| parts.into_iter().flatten().collect())
    })
}

/// Reads a bundle directory or a single HTML file.
pub fn read(path: &Path, entry: &str) -> Result<Input> {
    if path.is_dir() {
        let files = html_files(path)?;
        let documents = parse_files(path, &files)?;
        if !documents.iter().any(|(name, _)| name == entry) {
            return Err(Error::Input(format!(
                "the bundle {} has no {entry}; give its first document with `entry`",
                path.display()
            )));
        }
        Ok(Input {
            kind: Kind::Bundle,
            root: path.to_path_buf(),
            entry: entry.to_owned(),
            documents,
        })
    } else if path.is_file() {
        let root = path.parent().unwrap_or(Path::new(".")).to_path_buf();
        let documents = parse_files(&root, &[path.to_path_buf()])?;
        let entry = documents
            .first()
            .map(|(name, _)| name.clone())
            .unwrap_or_default();
        Ok(Input {
            kind: Kind::Single,
            root,
            entry,
            documents,
        })
    } else {
        Err(Error::Input(format!(
            "{} is neither a bundle directory nor an HTML file",
            path.display()
        )))
    }
}
