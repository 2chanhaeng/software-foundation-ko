//! typst-press: the HTML that Typst exports, as an EPUB 3 book and a tree of
//! GitHub-flavoured Markdown files.
//!
//! The pipeline is a chain of pure steps over immutable values:
//!
//! 1. [`input`] reads a bundle directory or a single HTML file into parsed
//!    documents ([`dom`]);
//! 2. [`reader`] turns each into the document model ([`model`]), by the
//!    rules of the classes ([`classes`]);
//! 3. [`book`] puts the pages in reading order from the table of contents,
//!    makes their ids unique, and checks their links ([`links`]);
//! 4. [`epub`] and [`markdown`] write the outputs with the writers in
//!    [`writers`] (the EPUB's stylesheet ending with the rules of the fonts
//!    that the configuration names, [`fonts`]; its SVG images in
//!    `currentColor` in the pages, [`figures`]), and [`report`] says what
//!    happened.

pub mod book;
pub mod classes;
pub mod config;
pub mod dom;
pub mod epub;
pub mod error;
pub mod figures;
pub mod fonts;
#[cfg(feature = "highlight")]
pub mod highlight;
pub mod images;
pub mod input;
pub mod links;
pub mod markdown;
pub mod model;
pub mod reader;
pub mod report;
pub mod rewrite;
pub mod run;
pub mod writers;
pub mod xml;
pub mod zip;

pub use error::{Error, Result};
