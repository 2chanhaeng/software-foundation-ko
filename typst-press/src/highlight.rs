//! Highlighting code blocks for the EPUB (the `highlight` feature).
//!
//! Typst's HTML export writes code as plain text (with the links and anchors
//! that a book's library puts in it); its highlighting lives only in the PDF.
//! This module highlights code blocks again with syntect, from Sublime Text
//! grammars: syntect's own, and those of the directories that the
//! configuration names (`syntaxes`, such as the Coq grammar that the book's
//! library gives Typst). Each token gets a class from its TextMate scope
//! (`tok-keyword`, `tok-entity-name-function`, …), which the stylesheet
//! colors. Tokens are only ranges over the text: the writer cuts them at
//! links and anchors ([`crate::writers::code`]), so no link is broken.

use std::collections::BTreeMap;
use std::path::PathBuf;

use syntect::parsing::{ParseState, Scope, ScopeStack, SyntaxReference, SyntaxSet};
use syntect::util::LinesWithEndings;

use crate::book::Book;
use crate::error::{Error, Result};
use crate::model::{Code, Page, Token};
use crate::rewrite;

/// The scopes that get a class, most specific first; a token takes the
/// first that its innermost scope starts with (an identifier, which the Coq
/// grammar scopes `variable.other`, gets none).
const CLASSED_SCOPES: [&str; 17] = [
    "comment",
    "string",
    "constant.numeric",
    "constant.character",
    "constant.language",
    "keyword",
    "storage",
    "support.function",
    "support.type",
    "entity.name.function",
    "entity.name.type",
    "entity.name.namespace",
    "entity.name.tag",
    "variable.language",
    "meta.preprocessor",
    "markup.heading",
    "markup.bold",
];
/// How many threads highlight the pages.
const THREADS: usize = 8;

/// What highlighting did.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Report {
    /// Code blocks highlighted.
    pub highlighted: usize,
    /// Code blocks left plain, by their language (`""` for none).
    pub plain: BTreeMap<String, usize>,
}

/// The grammars: syntect's, and those of the directories.
fn syntaxes(directories: &[PathBuf]) -> Result<SyntaxSet> {
    let builder = SyntaxSet::load_defaults_newlines().into_builder();
    let builder = directories
        .iter()
        .try_fold(builder, |mut builder, directory| {
            builder.add_from_folder(directory, true).map_err(|error| {
                Error::Config(format!("syntaxes {}: {error}", directory.display()))
            })?;
            Ok::<_, Error>(builder)
        })?;
    Ok(builder.build())
}

/// The class of a stack of scopes, if any: the scope with hyphens for dots
/// (the writer adds `tok-`).
fn class(stack: &ScopeStack) -> Option<String> {
    stack.as_slice().iter().rev().find_map(|scope: &Scope| {
        let name = scope.build_string();
        CLASSED_SCOPES
            .iter()
            .find(|classed| name == **classed || name.starts_with(&format!("{classed}.")))
            .map(|classed| classed.replace('.', "-"))
    })
}

/// The tokens of code in a grammar, adjacent tokens of a class merged.
fn tokens(text: &str, syntax: &SyntaxReference, set: &SyntaxSet) -> Option<Vec<Token>> {
    let mut state = ParseState::new(syntax);
    let mut stack = ScopeStack::new();
    let mut tokens: Vec<Token> = Vec::new();
    let mut offset = 0;
    for line in LinesWithEndings::from(text) {
        let operations = state.parse_line(line, set).ok()?;
        let mut start = 0;
        for (at, operation) in &operations {
            push(&mut tokens, offset + start, offset + at, class(&stack));
            stack.apply(operation).ok()?;
            start = *at;
        }
        push(
            &mut tokens,
            offset + start,
            offset + line.len(),
            class(&stack),
        );
        offset += line.len();
    }
    Some(tokens)
}

/// Adds a token, merged with the one before when they touch and share a
/// class.
fn push(tokens: &mut Vec<Token>, start: usize, end: usize, class: Option<String>) {
    let Some(class) = class.filter(|_| start < end) else {
        return;
    };
    match tokens.last_mut() {
        Some(last) if last.end == start && last.class == class => last.end = end,
        _ => tokens.push(Token { start, end, class }),
    }
}

/// Highlights code blocks.
struct Highlight<'a> {
    set: &'a SyntaxSet,
    report: Report,
}

impl Highlight<'_> {
    fn code(&mut self, code: &Code) -> Code {
        let language = code.language.clone().unwrap_or_default();
        let syntax = (!language.is_empty())
            .then(|| self.set.find_syntax_by_token(&language))
            .flatten();
        match syntax.and_then(|syntax| tokens(&code.text, syntax, self.set)) {
            Some(tokens) => {
                self.report.highlighted += 1;
                Code {
                    tokens,
                    ..code.clone()
                }
            }
            None => {
                *self.report.plain.entry(language).or_default() += 1;
                code.clone()
            }
        }
    }
}

impl rewrite::Rewrite for Highlight<'_> {
    fn code_block(&mut self, code: Code) -> Code {
        self.code(&code)
    }
}

/// The book with its code blocks highlighted (its pages dealt out to a few
/// threads in turn).
pub fn apply(book: &Book, directories: &[PathBuf]) -> Result<(Book, Report)> {
    let set = syntaxes(directories)?;
    let parts: Vec<(Vec<(usize, Page)>, Report)> = std::thread::scope(|scope| {
        let handles: Vec<_> = (0..THREADS.min(book.pages.len().max(1)))
            .map(|thread| {
                // Each thread compiles its own regular expressions: shared
                // ones would make the threads wait for each other's caches.
                let set = set.clone();
                scope.spawn(move || {
                    let mut highlight = Highlight {
                        set: &set,
                        report: Report::default(),
                    };
                    let pages = book
                        .pages
                        .iter()
                        .enumerate()
                        .skip(thread)
                        .step_by(THREADS)
                        .map(|(index, page)| (index, rewrite::page(page, &mut highlight)))
                        .collect();
                    (pages, highlight.report)
                })
            })
            .collect();
        handles
            .into_iter()
            .map(|handle| {
                handle
                    .join()
                    .map_err(|_| Error::Input("a highlighting thread panicked".into()))
            })
            .collect::<Result<Vec<_>>>()
    })?;
    let report = parts
        .iter()
        .fold(Report::default(), |total, (_, report)| Report {
            highlighted: total.highlighted + report.highlighted,
            plain: report
                .plain
                .iter()
                .fold(total.plain, |mut plain, (language, count)| {
                    *plain.entry(language.clone()).or_default() += count;
                    plain
                }),
        });
    let mut indexed: Vec<(usize, Page)> = parts.into_iter().flat_map(|(pages, _)| pages).collect();
    indexed.sort_by_key(|(index, _)| *index);
    let pages = indexed.into_iter().map(|(_, page)| page).collect();
    Ok((
        Book {
            pages,
            ..book.clone()
        },
        report,
    ))
}

#[cfg(test)]
mod tests {
    use super::*;

    const COQ: &str = "%YAML 1.2\n---\nname: Mini\nscope: source.mini\nfile_extensions: [mini]\ncontexts:\n  main:\n    - match: '\\b(Definition)\\b'\n      scope: keyword.other.mini\n    - match: '\\(\\*'\n      push:\n        - meta_scope: comment.block.mini\n        - match: '\\*\\)'\n          pop: true\n";

    #[test]
    fn tokens_get_classes_from_their_scopes() {
        let mut builder = SyntaxSet::new().into_builder();
        builder.add(syntect::parsing::SyntaxDefinition::load_from_str(COQ, true, None).unwrap());
        let set = builder.build();
        let syntax = set.find_syntax_by_token("mini").unwrap();
        let tokens = tokens("Definition x (* c *)\nx", syntax, &set).unwrap();
        assert_eq!(
            tokens,
            vec![
                Token {
                    start: 0,
                    end: 10,
                    class: "keyword".into()
                },
                Token {
                    start: 13,
                    end: 20,
                    class: "comment".into()
                },
            ]
        );
    }
}
