//! The command line of typst-press.

use std::path::{Path, PathBuf};
use std::process::ExitCode;

use clap::Parser;

use typst_press::config::{self, Loaded, Settings};
use typst_press::fonts::Fonts;
use typst_press::report;
use typst_press::run::{self, Outcome};
use typst_press::{Error, Result};

/// The exit code when the run failed.
const FAILURE: u8 = 1;
/// How many warnings are listed one by one before they are grouped.
const MAX_LISTED_WARNINGS: usize = 20;

/// Turns the HTML that Typst exports (a bundle directory or a single HTML
/// file) into an EPUB 3 book and a tree of GitHub-flavoured Markdown files.
#[derive(Debug, Parser)]
#[command(version, about)]
struct Cli {
    /// A bundle directory or an HTML file; overrides the input of the book.
    input: Option<PathBuf>,
    /// The configuration file [default: typst-press.toml, when it exists,
    /// else typst-press.local.toml]; its local file (NAME.local.toml) is
    /// read over it when it exists.
    #[arg(short, long)]
    config: Option<PathBuf>,
    /// Reads no local configuration file (NAME.local.toml).
    #[arg(long)]
    no_local: bool,
    /// Makes only these books of the configuration (repeatable).
    #[arg(short, long = "book", value_name = "NAME")]
    books: Vec<String>,
    /// The name of the book when there is no configuration.
    #[arg(long)]
    name: Option<String>,
    /// Where to write the EPUB.
    #[arg(long, value_name = "FILE")]
    epub: Option<PathBuf>,
    /// Where to write the Markdown tree.
    #[arg(long, value_name = "DIR")]
    markdown: Option<PathBuf>,
    /// Writes no EPUB.
    #[arg(long, conflicts_with = "epub")]
    no_epub: bool,
    /// Writes no Markdown.
    #[arg(long, conflicts_with = "markdown")]
    no_markdown: bool,
    /// The book's title.
    #[arg(long)]
    title: Option<String>,
    /// An author (repeatable).
    #[arg(long = "author", value_name = "NAME")]
    authors: Vec<String>,
    /// A translator (repeatable).
    #[arg(long = "translator", value_name = "NAME")]
    translators: Vec<String>,
    /// The book's language (a BCP 47 tag).
    #[arg(long)]
    language: Option<String>,
    /// The book's dc:identifier.
    #[arg(long)]
    identifier: Option<String>,
    /// The publisher.
    #[arg(long)]
    publisher: Option<String>,
    /// The rights statement.
    #[arg(long)]
    rights: Option<String>,
    /// The date of publication (YYYY, YYYY-MM-DD, …).
    #[arg(long)]
    date: Option<String>,
    /// The time of the files and of dcterms:modified (YYYY-MM-DD,
    /// YYYY-MM-DDTHH:MM:SSZ, or seconds since 1970).
    #[arg(long)]
    modified: Option<String>,
    /// A PNG, JPEG, or SVG cover.
    #[arg(long, value_name = "FILE")]
    cover: Option<PathBuf>,
    /// The document of a bundle that the book starts with.
    #[arg(long, value_name = "PATH")]
    entry: Option<String>,
    /// How many levels of the table of contents start pages when a single
    /// HTML file is split [default: 1].
    #[arg(long, value_name = "N")]
    split_depth: Option<u8>,
    /// Leaves code blocks unhighlighted.
    #[arg(long)]
    no_highlight: bool,
    /// The font of the text, the headings, and the navigation in the EPUB,
    /// as a value of CSS's font-family ('"Noto Serif KR", serif'); an empty
    /// value leaves it to the reader's device.
    #[arg(long, value_name = "FAMILIES")]
    text_font: Option<String>,
    /// The font of code in the EPUB, as a value of CSS's font-family
    /// ('"D2Coding", monospace'); an empty value leaves it to the reader's
    /// device.
    #[arg(long, value_name = "FAMILIES")]
    code_font: Option<String>,
    /// Fails when there are warnings.
    #[arg(long)]
    strict: bool,
    /// Prints only warnings and errors.
    #[arg(short, long)]
    quiet: bool,
}

impl Cli {
    /// The settings that the command line gives, over the configuration's;
    /// its paths are from the current directory.
    fn overrides(&self) -> Settings {
        let list = |values: &[String]| (!values.is_empty()).then(|| values.to_vec());
        let here = std::env::current_dir().unwrap_or_default();
        let path = |path: &Option<PathBuf>| path.as_ref().map(|path| here.join(path));
        Settings {
            name: self.name.clone(),
            input: path(&self.input),
            epub: path(&self.epub),
            markdown: path(&self.markdown),
            title: self.title.clone(),
            language: self.language.clone(),
            identifier: self.identifier.clone(),
            authors: list(&self.authors),
            translators: list(&self.translators),
            publisher: self.publisher.clone(),
            rights: self.rights.clone(),
            date: self.date.clone(),
            cover: path(&self.cover),
            entry: self.entry.clone(),
            highlight: self.no_highlight.then_some(false),
            split_depth: self.split_depth,
            ..Settings::default()
        }
    }

    /// The fonts that the command line gives, over the configuration's.
    fn fonts(&self) -> Result<Fonts> {
        let fonts = Fonts {
            text: self.text_font.clone(),
            code: self.code_font.clone(),
        };
        fonts
            .check(|key| format!("--{key}-font"))
            .map(|()| fonts)
            .map_err(Error::Config)
    }

    /// The configuration file: the one given, else the default when it is
    /// here, else its local file alone (unless `--no-local`).
    fn config_path(&self) -> Option<PathBuf> {
        self.config.clone().or_else(|| {
            std::iter::once(config::DEFAULT_CONFIG)
                .chain((!self.no_local).then_some(config::DEFAULT_LOCAL_CONFIG))
                .map(PathBuf::from)
                .find(|path| path.exists())
        })
    }
}

/// The name of a book from its input.
fn name_of(input: &Path) -> String {
    let stem = input
        .file_stem()
        .and_then(|stem| stem.to_str())
        .unwrap_or("book");
    let cleaned: String = stem
        .chars()
        .map(|c| {
            if c.is_ascii_alphanumeric() || matches!(c, '-' | '_' | '.') {
                c
            } else {
                '-'
            }
        })
        .collect();
    if cleaned.is_empty() {
        "book".to_owned()
    } else {
        cleaned
    }
}

/// The configuration, when there is one.
fn configuration(cli: &Cli) -> Result<Option<Loaded>> {
    cli.config_path()
        .map(|path| config::load(&path, !cli.no_local))
        .transpose()
}

/// The line that says that a local configuration file was read, when one
/// was.
fn local_note(loaded: &Loaded) -> Option<String> {
    match &loaded.local {
        Some(local) => Some(format!(
            "local configuration: {} (over {})",
            local.display(),
            loaded.path.display()
        )),
        None => config::is_local(&loaded.path).then(|| {
            format!(
                "local configuration: {} (read alone)",
                loaded.path.display()
            )
        }),
    }
}

/// The books to make.
fn books(cli: &Cli, loaded: Option<Loaded>) -> Result<Vec<config::Book>> {
    let overrides = cli.overrides();
    let fonts = cli.fonts()?;
    let books = match loaded {
        Some(loaded) => {
            let base = loaded.base();
            let file = config::File {
                fonts: fonts.over(loaded.file.fonts),
                ..loaded.file
            };
            let books = config::books(&file, &cli.books, &overrides, &base)?;
            let single_only = cli.input.is_some() || cli.epub.is_some() || cli.markdown.is_some();
            if single_only && books.len() > 1 {
                return Err(Error::Config(
                    "an input, --epub, or --markdown applies to one book; choose it with --book"
                        .into(),
                ));
            }
            books
        }
        None => {
            let input = cli.input.clone().ok_or_else(|| {
                Error::Config(format!(
                    "give an input, or a configuration ({} is not here)",
                    config::DEFAULT_CONFIG
                ))
            })?;
            let name = cli.name.clone().unwrap_or_else(|| name_of(&input));
            let file = config::File {
                books: vec![Settings {
                    name: Some(name.clone()),
                    epub: Some(PathBuf::from(format!("{name}.epub"))),
                    ..Settings::default()
                }],
                fonts,
                ..config::File::default()
            };
            config::books(&file, &[], &overrides, Path::new(""))?
        }
    };
    Ok(books
        .into_iter()
        .map(|book| config::Book {
            epub: book.epub.filter(|_| !cli.no_epub),
            markdown: book.markdown.filter(|_| !cli.no_markdown),
            ..book
        })
        .collect())
}

/// Prints what a run made.
fn print(outcome: &Outcome, quiet: bool) {
    let warnings = &outcome.warnings;
    if warnings.len() <= MAX_LISTED_WARNINGS {
        warnings
            .iter()
            .for_each(|warning| eprintln!("{}: {warning}", outcome.name));
    } else {
        report::grouped(warnings)
            .iter()
            .for_each(|line| eprintln!("{}: {line}", outcome.name));
    }
    if quiet {
        return;
    }
    println!("{}:", outcome.name);
    println!("{}", outcome.counts);
    if let Some(epub) = &outcome.epub {
        println!(
            "  EPUB:        {} ({} bytes, {} files; {} XHTML documents, {} references checked, {} with ids, 0 dangling)",
            epub.path.display(),
            epub.size,
            epub.files,
            epub.check.documents,
            epub.check.references,
            epub.check.fragments
        );
    }
    if let Some(markdown) = &outcome.markdown {
        println!(
            "  Markdown:    {} ({} files; {} links in code became text)",
            markdown.path.display(),
            markdown.files,
            markdown.code_links
        );
    }
    if let Some(highlighted) = &outcome.highlighted {
        let plain: Vec<String> = highlighted
            .plain
            .iter()
            .map(|(language, count)| {
                format!(
                    "{count} in {}",
                    if language.is_empty() {
                        "no language"
                    } else {
                        language
                    }
                )
            })
            .collect();
        println!(
            "  highlight:   {} code blocks; left plain (no grammar): {}",
            highlighted.blocks,
            if plain.is_empty() {
                "none".to_owned()
            } else {
                plain.join(", ")
            }
        );
    }
    println!("  warnings:    {}", warnings.len());
    println!("  time:        {:.2} s", outcome.seconds);
}

fn main() -> ExitCode {
    let cli = Cli::parse();
    let result = configuration(&cli)
        .and_then(|loaded| {
            if let Some(note) = loaded.as_ref().and_then(local_note).filter(|_| !cli.quiet) {
                println!("{note}");
            }
            books(&cli, loaded)
        })
        .and_then(|books| {
            books
                .iter()
                .map(|book| {
                    let outcome = run::run(book, cli.modified.as_deref())?;
                    print(&outcome, cli.quiet);
                    Ok(outcome.warnings.len())
                })
                .collect::<Result<Vec<usize>>>()
        });
    match result {
        Ok(warnings) => {
            let total: usize = warnings.iter().sum();
            if cli.strict && total > 0 {
                eprintln!("error: {}", Error::Strict(total));
                ExitCode::from(FAILURE)
            } else {
                ExitCode::SUCCESS
            }
        }
        Err(error) => {
            eprintln!("error: {error}");
            ExitCode::from(FAILURE)
        }
    }
}
