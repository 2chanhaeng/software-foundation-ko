//! The configuration: `typst-press.toml`, the local file over it
//! (`typst-press.local.toml`), and the command line.
//!
//! A file has `[defaults]`, which every book takes, `[[books]]`, each with
//! the same keys over the defaults, and `[fonts]`, which all books share.
//! Unknown keys and values of the wrong type are errors. Paths are relative
//! to the file's directory. The local file beside a file (`NAME.local.toml`
//! beside `NAME.toml`) is merged into it ([`merge`]) when it exists. See the
//! README for every key.

use std::collections::BTreeMap;
use std::ffi::{OsStr, OsString};
use std::path::{Path, PathBuf};

use serde::Deserialize;

use crate::classes::{ClassRule, Classes, RuleConfig};
use crate::error::{Error, Result};
use crate::fonts::Fonts;

/// The name of the configuration file that is read when none is given.
pub const DEFAULT_CONFIG: &str = "typst-press.toml";
/// The local file of [`DEFAULT_CONFIG`], read over it, or alone when
/// [`DEFAULT_CONFIG`] is not there.
pub const DEFAULT_LOCAL_CONFIG: &str = "typst-press.local.toml";
/// What a local file's stem ends with (`NAME.local.toml`).
const LOCAL_SUFFIX: &str = ".local";
/// The document a bundle starts with.
pub const DEFAULT_ENTRY: &str = "index.html";
/// The heading levels below a page's title that the navigation lists.
pub const DEFAULT_TOC_DEPTH: u8 = 2;
/// The name of the Markdown table of contents.
pub const DEFAULT_MARKDOWN_TOC: &str = "SUMMARY.md";
/// How many levels of the table of contents start pages when a single
/// file is split.
pub const DEFAULT_SPLIT_DEPTH: u8 = 1;
/// The language when neither the configuration nor the input says.
pub const DEFAULT_LANGUAGE: &str = "en";

/// The keys of `[defaults]` and of each `[[books]]` entry.
#[derive(Clone, Debug, Default, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct Settings {
    pub name: Option<String>,
    pub input: Option<PathBuf>,
    pub epub: Option<PathBuf>,
    pub markdown: Option<PathBuf>,
    pub title: Option<String>,
    pub description: Option<String>,
    pub language: Option<String>,
    pub identifier: Option<String>,
    pub authors: Option<Vec<String>>,
    pub authors_class: Option<String>,
    pub translators: Option<Vec<String>>,
    pub publisher: Option<String>,
    pub rights: Option<String>,
    pub date: Option<String>,
    pub modified: Option<String>,
    pub cover: Option<PathBuf>,
    pub entry: Option<String>,
    pub pages: Option<Vec<String>>,
    pub split_depth: Option<u8>,
    pub toc_depth: Option<u8>,
    pub css: Option<String>,
    pub stylesheets: Option<Vec<PathBuf>>,
    pub classes: Option<BTreeMap<String, RuleConfig>>,
    pub markdown_toc: Option<String>,
    pub highlight: Option<bool>,
    pub syntaxes: Option<Vec<PathBuf>>,
}

impl Settings {
    /// These settings over others, key by key: a key that these give wins
    /// (a list whole), and `classes` are merged class by class.
    pub fn over(self, base: Settings) -> Settings {
        Settings {
            name: self.name.or(base.name),
            input: self.input.or(base.input),
            epub: self.epub.or(base.epub),
            markdown: self.markdown.or(base.markdown),
            title: self.title.or(base.title),
            description: self.description.or(base.description),
            language: self.language.or(base.language),
            identifier: self.identifier.or(base.identifier),
            authors: self.authors.or(base.authors),
            authors_class: self.authors_class.or(base.authors_class),
            translators: self.translators.or(base.translators),
            publisher: self.publisher.or(base.publisher),
            rights: self.rights.or(base.rights),
            date: self.date.or(base.date),
            modified: self.modified.or(base.modified),
            cover: self.cover.or(base.cover),
            entry: self.entry.or(base.entry),
            pages: self.pages.or(base.pages),
            split_depth: self.split_depth.or(base.split_depth),
            toc_depth: self.toc_depth.or(base.toc_depth),
            css: self.css.or(base.css),
            stylesheets: self.stylesheets.or(base.stylesheets),
            classes: match (base.classes, self.classes) {
                (Some(base), Some(over)) => Some(base.into_iter().chain(over).collect()),
                (base, over) => over.or(base),
            },
            markdown_toc: self.markdown_toc.or(base.markdown_toc),
            highlight: self.highlight.or(base.highlight),
            syntaxes: self.syntaxes.or(base.syntaxes),
        }
    }
}

/// A configuration file.
#[derive(Clone, Debug, Default, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct File {
    #[serde(default)]
    pub defaults: Settings,
    #[serde(default)]
    pub books: Vec<Settings>,
    #[serde(default)]
    pub fonts: Fonts,
}

/// A configuration as it was read.
#[derive(Clone, Debug)]
pub struct Loaded {
    /// The configuration file's, with the local file's over it.
    pub file: File,
    /// The configuration file.
    pub path: PathBuf,
    /// The local file that was read over it.
    pub local: Option<PathBuf>,
}

impl Loaded {
    /// The directory that the paths of the configuration are from.
    pub fn base(&self) -> PathBuf {
        self.path
            .parent()
            .map(Path::to_path_buf)
            .unwrap_or_default()
    }
}

/// The metadata of a book's EPUB.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Metadata {
    pub title: Option<String>,
    pub description: Option<String>,
    pub language: Option<String>,
    pub identifier: Option<String>,
    pub authors: Option<Vec<String>>,
    pub authors_class: Option<String>,
    pub translators: Vec<String>,
    pub publisher: Option<String>,
    pub rights: Option<String>,
    pub date: Option<String>,
    pub modified: Option<String>,
}

/// One book to make, with every setting decided.
#[derive(Clone, Debug)]
pub struct Book {
    pub name: String,
    pub input: PathBuf,
    pub epub: Option<PathBuf>,
    pub markdown: Option<PathBuf>,
    pub metadata: Metadata,
    pub cover: Option<PathBuf>,
    pub entry: String,
    pub pages: Option<Vec<String>>,
    pub split_depth: u8,
    pub toc_depth: u8,
    pub css: Option<String>,
    pub stylesheets: Vec<PathBuf>,
    pub classes: Classes,
    pub markdown_toc: String,
    pub highlight: bool,
    pub syntaxes: Vec<PathBuf>,
    /// The fonts that the configuration names (all of them named, none
    /// empty).
    pub fonts: Fonts,
}

/// Reads a configuration file.
pub fn read(path: &Path) -> Result<File> {
    let text = std::fs::read_to_string(path).map_err(|error| Error::io(path, error))?;
    parse(&text).map_err(|error| in_file(path, error))
}

/// An error of a configuration file.
fn in_file(path: &Path, error: String) -> Error {
    Error::Config(format!("{}: {error}", path.display()))
}

/// Parses the text of a configuration file.
pub fn parse(text: &str) -> std::result::Result<File, String> {
    let file: File = toml::from_str(text).map_err(|error| error.to_string())?;
    if file.defaults.name.is_some() || file.defaults.input.is_some() {
        return Err(
            "[defaults] cannot have a name or an input; give them to each [[books]]".into(),
        );
    }
    file.fonts.check(|key| format!("fonts.{key}"))?;
    Ok(file)
}

/// Whether a configuration file is a local file (`NAME.local.toml`).
pub fn is_local(path: &Path) -> bool {
    path.file_stem()
        .is_some_and(|stem| stem.to_string_lossy().ends_with(LOCAL_SUFFIX))
}

/// The local file of a configuration file: `NAME.local.toml` beside
/// `NAME.toml`; none for a local file itself.
pub fn local_path(path: &Path) -> Option<PathBuf> {
    let stem = path.file_stem().filter(|_| !is_local(path))?;
    let name: OsString = [stem, OsStr::new(LOCAL_SUFFIX)]
        .into_iter()
        .chain(
            path.extension()
                .into_iter()
                .flat_map(|extension| [OsStr::new("."), extension]),
        )
        .collect();
    Some(path.with_file_name(name))
}

/// Checks what only a local file must have: a name for each book, which
/// says which book of the main file it changes or that it is a new one, and
/// no name twice.
fn check_local(file: &File) -> std::result::Result<(), String> {
    let names: Vec<&String> = file
        .books
        .iter()
        .filter_map(|book| book.name.as_ref())
        .collect();
    if names.len() < file.books.len() {
        return Err(
            "every [[books]] entry of a local file needs a name: the book of the main file that it changes, or a new one"
                .into(),
        );
    }
    match names
        .iter()
        .enumerate()
        .find(|(index, name)| names[..*index].contains(name))
    {
        Some((_, name)) => Err(format!("two books are named {name}")),
        None => Ok(()),
    }
}

/// A local file over a configuration file: its `[defaults]` and `[fonts]`
/// key by key (with `classes` class by class), its books over the books of
/// the same name key by key, and its other books after them. A list is
/// replaced whole. A local file names each of its books once (which
/// [`load`] checks).
pub fn merge(main: File, local: File) -> File {
    let (changes, added): (Vec<Settings>, Vec<Settings>) = local
        .books
        .into_iter()
        .partition(|change| main.books.iter().any(|book| book.name == change.name));
    File {
        defaults: local.defaults.over(main.defaults),
        fonts: local.fonts.over(main.fonts),
        books: main
            .books
            .into_iter()
            .map(
                |book| match changes.iter().find(|change| change.name == book.name) {
                    Some(change) => change.clone().over(book),
                    None => book,
                },
            )
            .chain(added)
            .collect(),
    }
}

/// Reads a configuration file and, with `local`, its local file over it
/// when there is one. Errors of either name their file.
pub fn load(path: &Path, local: bool) -> Result<Loaded> {
    let main = read(path)?;
    let local = local_path(path).filter(|local_path| local && local_path.exists());
    let file = match &local {
        Some(local) => {
            let over = read(local)?;
            check_local(&over).map_err(|error| in_file(local, error))?;
            merge(main, over)
        }
        None => main,
    };
    Ok(Loaded {
        file,
        path: path.to_path_buf(),
        local,
    })
}

/// The value of a key: the book's, else the default's.
fn pick<T: Clone>(book: &Option<T>, defaults: &Option<T>) -> Option<T> {
    book.clone().or_else(|| defaults.clone())
}

/// A path of the configuration, from its directory.
fn located(base: &Path, path: &Path) -> PathBuf {
    if path.is_absolute() {
        path.to_path_buf()
    } else {
        base.join(path)
    }
}

/// The settings of one book: its own over the defaults, over what the
/// command line says (`overrides`), with paths from `base`, and the fonts
/// of its configuration.
pub fn resolve(
    book: &Settings,
    defaults: &Settings,
    fonts: &Fonts,
    overrides: &Settings,
    base: &Path,
) -> Result<Book> {
    let merged = |key: fn(&Settings) -> &Option<String>| {
        pick(key(overrides), &pick(key(book), key(defaults)))
    };
    let name = pick(&overrides.name, &book.name)
        .ok_or_else(|| Error::Config("a book needs a name".into()))?;
    let input = pick(&overrides.input, &book.input)
        .ok_or_else(|| Error::Config(format!("the book {name} needs an input")))?;
    if !name
        .chars()
        .all(|c| c.is_ascii_alphanumeric() || matches!(c, '-' | '_' | '.'))
    {
        return Err(Error::Config(format!(
            "the book name {name:?} may only have ASCII letters, digits, '-', '_', and '.'"
        )));
    }
    let path = |key: fn(&Settings) -> &Option<PathBuf>| {
        pick(key(overrides), &pick(key(book), key(defaults))).map(|path| located(base, &path))
    };
    let classes: Vec<(String, ClassRule)> = [defaults, book, overrides]
        .iter()
        .flat_map(|settings| settings.classes.clone().unwrap_or_default())
        .map(|(name, rule)| (name, rule.into()))
        .collect();
    let lists = |key: fn(&Settings) -> &Option<Vec<String>>| {
        pick(key(overrides), &pick(key(book), key(defaults)))
    };
    let paths = |key: fn(&Settings) -> &Option<Vec<PathBuf>>| {
        pick(key(overrides), &pick(key(book), key(defaults)))
            .unwrap_or_default()
            .iter()
            .map(|path| located(base, path))
            .collect::<Vec<_>>()
    };
    Ok(Book {
        input: located(base, &input),
        epub: path(|s| &s.epub),
        markdown: path(|s| &s.markdown),
        metadata: Metadata {
            title: merged(|s| &s.title),
            description: merged(|s| &s.description),
            language: merged(|s| &s.language),
            identifier: merged(|s| &s.identifier),
            authors: lists(|s| &s.authors),
            authors_class: merged(|s| &s.authors_class),
            translators: lists(|s| &s.translators).unwrap_or_default(),
            publisher: merged(|s| &s.publisher),
            rights: merged(|s| &s.rights),
            date: merged(|s| &s.date),
            modified: merged(|s| &s.modified),
        },
        cover: path(|s| &s.cover),
        entry: merged(|s| &s.entry).unwrap_or_else(|| DEFAULT_ENTRY.to_owned()),
        pages: lists(|s| &s.pages),
        split_depth: pick(
            &overrides.split_depth,
            &pick(&book.split_depth, &defaults.split_depth),
        )
        .unwrap_or(DEFAULT_SPLIT_DEPTH),
        toc_depth: pick(
            &overrides.toc_depth,
            &pick(&book.toc_depth, &defaults.toc_depth),
        )
        .unwrap_or(DEFAULT_TOC_DEPTH),
        css: merged(|s| &s.css),
        stylesheets: paths(|s| &s.stylesheets),
        classes: Classes::new(classes),
        markdown_toc: merged(|s| &s.markdown_toc)
            .unwrap_or_else(|| DEFAULT_MARKDOWN_TOC.to_owned()),
        highlight: pick(
            &overrides.highlight,
            &pick(&book.highlight, &defaults.highlight),
        )
        .unwrap_or(true),
        syntaxes: paths(|s| &s.syntaxes),
        fonts: fonts.named(),
        name,
    })
}

/// The books of a file, those named in `only` (all when empty), each with
/// the command line's settings over it.
pub fn books(file: &File, only: &[String], overrides: &Settings, base: &Path) -> Result<Vec<Book>> {
    let unknown: Vec<&String> = only
        .iter()
        .filter(|name| {
            !file
                .books
                .iter()
                .any(|book| book.name.as_ref() == Some(*name))
        })
        .collect();
    if !unknown.is_empty() {
        return Err(Error::Config(format!(
            "no book named {}",
            unknown
                .iter()
                .map(|name| name.as_str())
                .collect::<Vec<_>>()
                .join(", ")
        )));
    }
    let names: Vec<&String> = file
        .books
        .iter()
        .filter_map(|book| book.name.as_ref())
        .collect();
    if let Some(repeated) = names
        .iter()
        .enumerate()
        .find(|(index, name)| names[..*index].contains(name))
    {
        return Err(Error::Config(format!("two books are named {}", repeated.1)));
    }
    file.books
        .iter()
        .filter(|book| {
            only.is_empty() || book.name.as_ref().is_some_and(|name| only.contains(name))
        })
        .map(|book| resolve(book, &file.defaults, &file.fonts, overrides, base))
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::classes::Action;

    const FILE: &str = r#"
[defaults]
language = "ko"
translators = ["T"]
[defaults.classes]
box = "aside"
gone = "drop"

[[books]]
name = "coq"
input = "_typst/coq/site"
epub = "dist/coq.epub"
title = "Coq"
[books.classes]
gone = "keep"
"#;

    #[test]
    fn books_take_the_defaults() {
        let file = parse(FILE).unwrap();
        let books = books(&file, &[], &Settings::default(), Path::new("/repo")).unwrap();
        let book = &books[0];
        assert_eq!(book.input, Path::new("/repo/_typst/coq/site"));
        assert_eq!(book.epub.as_deref(), Some(Path::new("/repo/dist/coq.epub")));
        assert_eq!(book.metadata.language.as_deref(), Some("ko"));
        assert_eq!(book.metadata.translators, vec!["T"]);
        assert_eq!(book.classes.rule("box").unwrap().action, Action::Aside);
        assert_eq!(book.classes.rule("gone").unwrap().action, Action::Keep);
        assert_eq!(book.toc_depth, DEFAULT_TOC_DEPTH);
    }

    #[test]
    fn the_command_line_wins() {
        let file = parse(FILE).unwrap();
        let overrides = Settings {
            title: Some("Other".into()),
            ..Settings::default()
        };
        let books = books(&file, &["coq".into()], &overrides, Path::new(".")).unwrap();
        assert_eq!(books[0].metadata.title.as_deref(), Some("Other"));
    }

    #[test]
    fn mistakes_are_errors() {
        assert!(parse("[defaults]\nnmae = \"x\"\n").is_err());
        assert!(parse("[defaults]\nname = \"x\"\n").is_err());
        let file = parse(FILE).unwrap();
        assert!(
            books(
                &file,
                &["lean".into()],
                &Settings::default(),
                Path::new(".")
            )
            .is_err()
        );
        let bad = parse("[[books]]\nname = \"a b\"\ninput = \"x\"\n").unwrap();
        assert!(books(&bad, &[], &Settings::default(), Path::new(".")).is_err());
    }

    /// The main file of the merging tests: `FILE` with fonts.
    fn main_file() -> File {
        parse(&format!(
            "{FILE}\n[fonts]\ntext = \"serif\"\ncode = \"'Courier', monospace\"\n"
        ))
        .unwrap()
    }

    /// A local file of the merging tests.
    const LOCAL: &str = r#"
[defaults]
language = "en"
title = "Local"
translators = ["U", "V"]
[defaults.classes]
box = "keep"

[fonts]
text = ""

[[books]]
name = "coq"
epub = "local/coq.epub"
pages = ["a.html"]
[books.classes]
new = "drop"

[[books]]
name = "lean"
input = "_typst/lean/site"
"#;

    /// The books of the main file with the local file over it.
    fn merged_books(overrides: &Settings) -> Vec<Book> {
        let file = merge(main_file(), parse(LOCAL).unwrap());
        books(&file, &[], overrides, Path::new("/repo")).unwrap()
    }

    #[test]
    fn fonts_are_checked_when_the_file_is_read() {
        let file = parse("[fonts]\ntext = '\"Noto Serif KR\", serif'\ncode = \" \"\n").unwrap();
        let books_of = |file: &File| {
            let file = File {
                books: parse(FILE).unwrap().books,
                ..file.clone()
            };
            books(&file, &[], &Settings::default(), Path::new(".")).unwrap()
        };
        assert_eq!(
            books_of(&file)[0].fonts,
            Fonts {
                text: Some("\"Noto Serif KR\", serif".into()),
                code: None,
            }
        );
        assert_eq!(books_of(&File::default())[0].fonts, Fonts::default());
        let error = parse("[fonts]\ncode = \"x; y\"\n").unwrap_err();
        assert!(error.starts_with("fonts.code \"x; y\" is not"), "{error}");
        assert!(parse("[fonts]\nsize = \"1em\"\n").is_err());
        assert!(parse("[fonts]\ntext = 1\n").is_err());
    }

    #[test]
    fn local_files_are_beside_their_files() {
        assert_eq!(
            local_path(Path::new(DEFAULT_CONFIG)),
            Some(PathBuf::from(DEFAULT_LOCAL_CONFIG))
        );
        assert_eq!(
            local_path(Path::new("/a/b.toml")),
            Some(PathBuf::from("/a/b.local.toml"))
        );
        assert_eq!(local_path(Path::new("b")), Some(PathBuf::from("b.local")));
        assert_eq!(local_path(Path::new("/a/b.local.toml")), None);
        assert!(is_local(Path::new(DEFAULT_LOCAL_CONFIG)));
        assert!(!is_local(Path::new(DEFAULT_CONFIG)));
    }

    #[test]
    fn the_local_file_wins_key_by_key() {
        let books = merged_books(&Settings::default());
        let coq = &books[0];
        // [defaults] key by key: the local file's keys, the main file's others
        assert_eq!(coq.metadata.language.as_deref(), Some("en"));
        // A book's own key still wins over [defaults], the local file's too
        assert_eq!(coq.metadata.title.as_deref(), Some("Coq"));
        // A book of the same name key by key, its paths from the directory
        assert_eq!(coq.input, Path::new("/repo/_typst/coq/site"));
        assert_eq!(coq.epub.as_deref(), Some(Path::new("/repo/local/coq.epub")));
        assert_eq!(coq.pages, Some(vec!["a.html".to_owned()]));
        // classes class by class, in [defaults] and in books
        assert_eq!(coq.classes.rule("box").unwrap().action, Action::Keep);
        assert_eq!(coq.classes.rule("gone").unwrap().action, Action::Keep);
        assert_eq!(coq.classes.rule("new").unwrap().action, Action::Drop);
        // A new book comes after the main file's, with the defaults
        assert_eq!(books.len(), 2);
        assert_eq!(books[1].name, "lean");
        assert_eq!(books[1].input, Path::new("/repo/_typst/lean/site"));
        assert_eq!(books[1].metadata.title.as_deref(), Some("Local"));
        assert_eq!(books[1].classes.rule("box").unwrap().action, Action::Keep);
        assert_eq!(books[1].classes.rule("gone").unwrap().action, Action::Drop);
        assert_eq!(books[1].classes.rule("new"), None);
        // [fonts] key by key: an empty value cancels the main file's
        assert_eq!(
            coq.fonts,
            Fonts {
                text: None,
                code: Some("'Courier', monospace".into()),
            }
        );
    }

    #[test]
    fn lists_are_replaced_whole() {
        let books = merged_books(&Settings::default());
        assert_eq!(books[0].metadata.translators, vec!["U", "V"]);
        let main = parse("[defaults]\nsyntaxes = [\"a\", \"b\"]\n").unwrap();
        let local = parse("[defaults]\nsyntaxes = [\"c\"]\n").unwrap();
        assert_eq!(
            merge(main, local).defaults.syntaxes,
            Some(vec![PathBuf::from("c")])
        );
    }

    #[test]
    fn the_command_line_wins_over_the_local_file() {
        let overrides = Settings {
            language: Some("ja".into()),
            epub: Some("/cli/coq.epub".into()),
            ..Settings::default()
        };
        let merged = merged_books(&overrides);
        assert_eq!(merged[0].metadata.language.as_deref(), Some("ja"));
        assert_eq!(merged[0].epub.as_deref(), Some(Path::new("/cli/coq.epub")));
        // The command line's fonts go over the merged file's
        let file = merge(main_file(), parse(LOCAL).unwrap());
        let file = File {
            fonts: Fonts {
                text: Some("sans-serif".into()),
                code: Some(String::new()),
            }
            .over(file.fonts.clone()),
            ..file
        };
        let books = books(&file, &["coq".into()], &Settings::default(), Path::new(".")).unwrap();
        assert_eq!(
            books[0].fonts,
            Fonts {
                text: Some("sans-serif".into()),
                code: None,
            }
        );
    }

    /// A new directory with configuration files in it.
    fn with_files(test: &str, files: &[(&str, &str)]) -> PathBuf {
        let directory =
            std::env::temp_dir().join(format!("typst-press-config-{}-{test}", std::process::id()));
        let _ = std::fs::remove_dir_all(&directory);
        std::fs::create_dir_all(&directory).unwrap();
        files.iter().for_each(|(name, text)| {
            std::fs::write(directory.join(name), text).unwrap();
        });
        directory
    }

    #[test]
    fn the_local_file_is_read_unless_it_is_turned_off() {
        let directory = with_files(
            "load",
            &[(DEFAULT_CONFIG, FILE), (DEFAULT_LOCAL_CONFIG, LOCAL)],
        );
        let path = directory.join(DEFAULT_CONFIG);
        let loaded = load(&path, true).unwrap();
        assert_eq!(loaded.local, Some(directory.join(DEFAULT_LOCAL_CONFIG)));
        assert_eq!(loaded.base(), directory);
        assert_eq!(loaded.file.books.len(), 2);
        assert_eq!(loaded.file.defaults.language.as_deref(), Some("en"));
        // --no-local
        let alone = load(&path, false).unwrap();
        assert_eq!(alone.local, None);
        assert_eq!(alone.file.books.len(), 1);
        assert_eq!(alone.file.defaults.language.as_deref(), Some("ko"));
        // A local file given as the configuration is read alone
        let local = load(&directory.join(DEFAULT_LOCAL_CONFIG), true).unwrap();
        assert_eq!(local.local, None);
        assert_eq!(local.file.defaults.language.as_deref(), Some("en"));
        // Without a local file, the file alone
        let directory = with_files("no-local", &[(DEFAULT_CONFIG, FILE)]);
        assert_eq!(
            load(&directory.join(DEFAULT_CONFIG), true).unwrap().local,
            None
        );
    }

    #[test]
    fn mistakes_of_the_local_file_name_it() {
        let error_of = |test: &str, local: &str| {
            let directory = with_files(
                test,
                &[(DEFAULT_CONFIG, FILE), (DEFAULT_LOCAL_CONFIG, local)],
            );
            let error = load(&directory.join(DEFAULT_CONFIG), true)
                .unwrap_err()
                .to_string();
            let local_file = directory.join(DEFAULT_LOCAL_CONFIG).display().to_string();
            assert!(error.contains(&local_file), "{error}");
            error
        };
        assert!(error_of("unknown", "[defaults]\nnmae = \"x\"\n").contains("nmae"));
        assert!(error_of("type", "[defaults]\ntoc_depth = \"2\"\n").contains("toc_depth"));
        assert!(error_of("font", "[fonts]\ntext = \"a{\"\n").contains("fonts.text"));
        assert!(error_of("unnamed", "[[books]]\ntitle = \"x\"\n").contains("needs a name"));
        assert!(
            error_of(
                "twice",
                "[[books]]\nname = \"a\"\n[[books]]\nname = \"a\"\n"
            )
            .contains("two books are named a")
        );
    }
}
