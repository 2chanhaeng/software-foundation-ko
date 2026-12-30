//! The errors of a run: anything that stops a book from being written.
//!
//! Problems that can be worked around are not errors but warnings
//! ([`crate::report::Warning`]); see the README.

use std::fmt;
use std::io;
use std::path::{Path, PathBuf};

/// Why a run failed.
#[derive(Debug)]
pub enum Error {
    /// A file or directory could not be read or written.
    Io { path: PathBuf, source: io::Error },
    /// The configuration is missing, malformed, or contradicts itself.
    Config(String),
    /// The input is not a Typst HTML export that can be read.
    Input(String),
    /// The cover image cannot be used.
    Cover(String),
    /// The EPUB that was assembled is broken (a bug, or input that the
    /// checks of the writer could not repair).
    Epub(Vec<String>),
    /// The ZIP archive cannot be written (too large, bad name).
    Zip(String),
    /// Warnings were reported and the run was strict.
    Strict(usize),
}

impl Error {
    /// An I/O error at a path.
    pub fn io(path: &Path, source: io::Error) -> Self {
        Error::Io {
            path: path.to_path_buf(),
            source,
        }
    }
}

impl fmt::Display for Error {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Error::Io { path, source } => write!(f, "{}: {source}", path.display()),
            Error::Config(message) => write!(f, "configuration: {message}"),
            Error::Input(message) => write!(f, "input: {message}"),
            Error::Cover(message) => write!(f, "cover: {message}"),
            Error::Epub(problems) => {
                write!(f, "the EPUB is broken ({} problems):", problems.len())?;
                problems
                    .iter()
                    .take(20)
                    .try_for_each(|problem| write!(f, "\n  {problem}"))
            }
            Error::Zip(message) => write!(f, "zip: {message}"),
            Error::Strict(count) => write!(f, "{count} warnings in a strict run"),
        }
    }
}

impl std::error::Error for Error {
    fn source(&self) -> Option<&(dyn std::error::Error + 'static)> {
        match self {
            Error::Io { source, .. } => Some(source),
            _ => None,
        }
    }
}

/// The result of anything that can fail with an [`Error`].
pub type Result<T> = std::result::Result<T, Error>;
