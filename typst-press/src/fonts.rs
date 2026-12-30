//! The fonts that the configuration names (`[fonts]`), and the rules that
//! set them at the end of the EPUB's stylesheet.
//!
//! By default the EPUB names no font but the generic `monospace` of code,
//! and leaves the text to the reader's device. `[fonts]` may name the font
//! of the text (with the headings and the navigation) and the font of code,
//! as values of CSS's `font-family`, as verso-press's `[fonts]` does; the
//! stylesheet then ends with rules that set them. No font file is put in the
//! EPUB: a name only works where the font is installed on the reading
//! device.
//!
//! A value is checked as verso-press checks it (`FontFamily.isFontFamily`),
//! so that it cannot leave its declaration: no `;`, `{`, `}`, `(`, `)`, `!`,
//! `@`, `*`, or `/` outside quotes, no `<`, `>`, backslash, or control
//! character anywhere, and no quote left open. An empty value is the same as
//! none.
//!
//! The text's font is set on `body`, from which every other element inherits
//! it. The code's font is set on the selectors of every top-level rule of the
//! stylesheet that sets `font-family` to the generic `monospace` alone: those
//! of the default stylesheet (`code, pre, kbd, samp`) and those of the book's
//! own rules that mark text as code by its font (such as `.bnf-kw` in the
//! repository's `typst-press.toml`). Coming after them with the same
//! selectors, the rules win; other rules that set a font keep it.

use serde::Deserialize;

/// The characters that a value may not hold outside quotes, so that it
/// cannot end its declaration or rule, open a comment, call a function, or
/// be made `!important` by itself (verso-press's `FontFamily.FORBIDDEN`).
const FORBIDDEN: &str = ";{}()<>\\!@*/";
/// The characters that a value may not hold even inside quotes: the escape
/// of CSS, which can leave a string open (`"a\"b`), and markup.
const FORBIDDEN_IN_QUOTES: &str = "\\<>";
/// The quotation marks that may enclose a family's name.
const QUOTES: &str = "\"'";
/// An example of a value, for messages.
const EXAMPLE: &str = "'\"Noto Serif\", serif'";
/// The generic family of code.
const MONOSPACE: &str = "monospace";
/// The generic family of code given twice: browsers shrink text whose only
/// font is a lone `monospace`.
const DOUBLED_MONOSPACE: &str = "monospace, monospace";
/// The property that the rules set.
const FONT_FAMILY: &str = "font-family";
/// The elements whose font is the text's (the others inherit it).
const TEXT_SELECTORS: &str = "body";
/// The comment that starts the rules.
const HEADER: &str = "/* The fonts that the configuration names (typst-press) */";

/// The fonts of `[fonts]`, as values of CSS's `font-family`; no value (or an
/// empty one) leaves a font to the reader's device.
#[derive(Clone, Debug, Default, Deserialize, PartialEq, Eq)]
#[serde(deny_unknown_fields)]
pub struct Fonts {
    /// The font of the text, the headings, and the navigation.
    pub text: Option<String>,
    /// The font of code.
    pub code: Option<String>,
}

impl Fonts {
    /// These fonts over others, key by key: a value that these give wins,
    /// an empty one too (which leaves the font to the device).
    pub fn over(self, base: Fonts) -> Fonts {
        Fonts {
            text: self.text.or(base.text),
            code: self.code.or(base.code),
        }
    }

    /// The fonts that are named: the values without the white space around
    /// them, and none for empty ones.
    pub fn named(&self) -> Fonts {
        let named = |value: &Option<String>| {
            value
                .as_deref()
                .map(str::trim)
                .filter(|value| !value.is_empty())
                .map(str::to_owned)
        };
        Fonts {
            text: named(&self.text),
            code: named(&self.code),
        }
    }

    /// Checks the fonts that are named (`is_font_family`); `place` names a
    /// key (`text`, `code`) in the messages, such as `fonts.text`.
    pub fn check(&self, place: impl Fn(&str) -> String) -> Result<(), String> {
        let named = self.named();
        let problems: Vec<String> = [("text", &named.text), ("code", &named.code)]
            .into_iter()
            .filter_map(|(key, value)| {
                value
                    .as_deref()
                    .filter(|value| !is_font_family(value))
                    .map(|value| {
                        format!(
                            "{} {value:?} is not a value of font-family such as {EXAMPLE} \
                             (names of fonts, quoted when they have spaces, separated by commas)",
                            place(key)
                        )
                    })
            })
            .collect();
        if problems.is_empty() {
            Ok(())
        } else {
            Err(problems.join("; "))
        }
    }
}

/// Whether a text is a value of `font-family` that may be written into a
/// stylesheet: not blank, without a control character, a backslash, `<`, or
/// `>` anywhere, with its quotes closed, and without `FORBIDDEN` characters
/// outside them (verso-press's `FontFamily.isFontFamily`).
pub fn is_font_family(value: &str) -> bool {
    let closed = value.chars().try_fold(None, |quote: Option<char>, c| {
        if c.is_control() || FORBIDDEN_IN_QUOTES.contains(c) {
            return None;
        }
        match quote {
            Some(open) => Some((c != open).then_some(open)),
            None if FORBIDDEN.contains(c) => None,
            None => Some(QUOTES.contains(c).then_some(c)),
        }
    });
    !value.trim().is_empty() && closed == Some(None)
}

/// Whether a value of `font-family` is the generic `monospace` alone (once
/// or more).
fn is_monospace(value: &str) -> bool {
    value
        .split(',')
        .all(|family| family.trim().eq_ignore_ascii_case(MONOSPACE))
}

/// A value as it is written: a lone `monospace` twice, so that browsers do
/// not shrink the text.
fn written(family: &str) -> &str {
    if is_monospace(family) {
        DOUBLED_MONOSPACE
    } else {
        family
    }
}

/// Where a scan of a stylesheet is ([`top_level_rules`]).
#[derive(Debug, Default)]
struct Scan {
    /// The rules found: each one's prelude and the text of its block.
    rules: Vec<(String, String)>,
    /// The text at the top level since the last rule or statement.
    prelude: String,
    /// The text of the open block, nested blocks included.
    block: String,
    /// How many blocks are open.
    depth: usize,
    /// The quotation mark of the open string.
    quote: Option<char>,
    /// Whether a comment is open.
    comment: bool,
    /// The character before, unless it was used up (by an escape, or by the
    /// start or the end of a comment).
    previous: Option<char>,
}

impl Scan {
    /// The text that a character outside a comment goes to.
    fn text(&mut self) -> &mut String {
        if self.depth == 0 {
            &mut self.prelude
        } else {
            &mut self.block
        }
    }

    /// The scan after one more character.
    fn step(mut self, c: char) -> Self {
        let previous = self.previous.replace(c);
        if self.comment {
            if previous == Some('*') && c == '/' {
                self.comment = false;
                self.previous = None;
            }
        } else if let Some(quote) = self.quote {
            self.text().push(c);
            if previous == Some('\\') {
                self.previous = None;
            } else if c == quote {
                self.quote = None;
            }
        } else {
            match c {
                '*' if previous == Some('/') => {
                    self.text().pop();
                    self.comment = true;
                    self.previous = None;
                }
                '"' | '\'' => {
                    self.quote = Some(c);
                    self.text().push(c);
                }
                '{' => {
                    if self.depth > 0 {
                        self.block.push(c);
                    }
                    self.depth += 1;
                }
                '}' if self.depth > 1 => {
                    self.depth -= 1;
                    self.block.push(c);
                }
                '}' if self.depth == 1 => {
                    self.depth = 0;
                    let prelude = std::mem::take(&mut self.prelude)
                        .split_whitespace()
                        .collect::<Vec<_>>()
                        .join(" ");
                    let block = std::mem::take(&mut self.block);
                    self.rules.push((prelude, block));
                }
                ';' if self.depth == 0 => self.prelude.clear(),
                _ => self.text().push(c),
            }
        }
        self
    }
}

/// The top-level rules of a stylesheet, without its comments: each one's
/// prelude (its selectors, or an at-rule's name and condition), its white
/// space collapsed, and the text of its block.
fn top_level_rules(stylesheet: &str) -> Vec<(String, String)> {
    stylesheet.chars().fold(Scan::default(), Scan::step).rules
}

/// Whether the declarations of a block set `font-family` to the generic
/// `monospace` alone.
fn sets_monospace(block: &str) -> bool {
    block
        .split(';')
        .filter_map(|declaration| declaration.split_once(':'))
        .any(|(property, value)| {
            property.trim().eq_ignore_ascii_case(FONT_FAMILY) && is_monospace(value)
        })
}

/// The selectors of the top-level rules of a stylesheet that set
/// `font-family` to the generic `monospace` alone, each list once, in order.
fn monospace_selectors(stylesheet: &str) -> Vec<String> {
    top_level_rules(stylesheet)
        .into_iter()
        .filter(|(prelude, block)| {
            !prelude.is_empty() && !prelude.starts_with('@') && sets_monospace(block)
        })
        .map(|(prelude, _)| prelude)
        .fold(Vec::new(), |mut lists, list| {
            if !lists.contains(&list) {
                lists.push(list);
            }
            lists
        })
}

/// A rule that sets the font of some elements.
fn rule(selectors: &str, family: &str) -> String {
    format!(
        "{selectors} {{\n    {FONT_FAMILY}: {};\n}}\n",
        written(family)
    )
}

/// The rules that set the fonts that are named, to end a stylesheet (whose
/// monospace rules give the selectors of code); none when no font is named,
/// so that the stylesheet stays as it is. A value that could leave its
/// declaration is an error, whatever checked it before.
pub fn rules(fonts: &Fonts, stylesheet: &str) -> Result<Option<String>, String> {
    fonts.check(|key| format!("fonts.{key}"))?;
    let named = fonts.named();
    let rules: Vec<String> = [
        (named.text, TEXT_SELECTORS.to_owned()),
        (named.code, monospace_selectors(stylesheet).join(", ")),
    ]
    .into_iter()
    .filter(|(_, selectors)| !selectors.is_empty())
    .filter_map(|(family, selectors)| family.map(|family| rule(&selectors, &family)))
    .collect();
    Ok((!rules.is_empty()).then(|| format!("{HEADER}\n\n{}", rules.join("\n"))))
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::epub::DEFAULT_STYLESHEET;

    fn fonts(text: Option<&str>, code: Option<&str>) -> Fonts {
        Fonts {
            text: text.map(str::to_owned),
            code: code.map(str::to_owned),
        }
    }

    #[test]
    fn values_of_font_family_are_accepted() {
        for value in [
            "serif",
            "\"Noto Serif KR\", serif",
            "'D2Coding', monospace",
            "Noto Sans KR, sans-serif",
            "\"a;b{c}(d)!e@f*g/h\", serif",
            "'He said \"hi\"', serif",
        ] {
            assert!(is_font_family(value), "{value}");
        }
    }

    #[test]
    fn values_that_could_leave_their_declaration_are_refused() {
        for value in [
            "",
            "   ",
            "serif; color: red",
            "serif}",
            "{serif",
            "url(x)",
            "serif !important",
            "@import",
            "a*b",
            "a/b",
            "\"a<b\", serif",
            "a>b",
            "\"a\\\"b\"",
            "a\\b",
            "\"open, serif",
            "'open",
            "\"a\nb\"",
            "a\tb",
            "a\u{85}b",
            "a\u{7f}b",
        ] {
            assert!(!is_font_family(value), "{value:?}");
        }
    }

    #[test]
    fn empty_values_name_no_font() {
        let named = fonts(Some("  "), Some(" \"D2Coding\", monospace ")).named();
        assert_eq!(named, fonts(None, Some("\"D2Coding\", monospace")));
        assert_eq!(fonts(Some(""), Some(" ")).named(), Fonts::default());
        assert!(
            fonts(Some(""), Some(" "))
                .check(|key| key.to_owned())
                .is_ok()
        );
    }

    #[test]
    fn checks_name_the_key() {
        let error = fonts(Some("serif; x"), Some("a)"))
            .check(|key| format!("fonts.{key}"))
            .unwrap_err();
        assert!(
            error.starts_with("fonts.text \"serif; x\" is not"),
            "{error}"
        );
        assert!(error.contains("; fonts.code \"a)\" is not"), "{error}");
        assert!(rules(&fonts(None, Some("x}")), DEFAULT_STYLESHEET).is_err());
    }

    #[test]
    fn fonts_over_others_win_key_by_key() {
        let main = fonts(Some("serif"), Some("monospace"));
        assert_eq!(
            fonts(None, Some("\"D2Coding\"")).over(main.clone()),
            fonts(Some("serif"), Some("\"D2Coding\""))
        );
        // An empty value cancels the other's
        let over = fonts(Some(""), None).over(main);
        assert_eq!(over.named(), fonts(None, Some("monospace")));
    }

    #[test]
    fn the_default_stylesheet_sets_code_in_monospace() {
        assert_eq!(
            monospace_selectors(DEFAULT_STYLESHEET),
            vec!["code, pre, kbd, samp"]
        );
    }

    #[test]
    fn the_selectors_of_code_come_from_monospace_rules() {
        let css = "/* a { font-family: monospace } */\n\
            code, pre { font-family: monospace, monospace; }\n\
            .q[title=\"}\"] { content: '/*'; }\n\
            .kw\n  .x { font-weight: normal; FONT-FAMILY : Monospace }\n\
            @media print { .p { font-family: monospace } }\n\
            @import \"x.css\";\n\
            .named { font-family: Courier, monospace; }\n\
            .important { font-family: monospace !important; }\n\
            code,  pre { font-family: monospace; }\n";
        assert_eq!(monospace_selectors(css), vec!["code, pre", ".kw .x"]);
    }

    #[test]
    fn no_fonts_add_no_rules() {
        assert_eq!(rules(&Fonts::default(), DEFAULT_STYLESHEET), Ok(None));
        assert_eq!(
            rules(&fonts(Some(" "), Some("")), DEFAULT_STYLESHEET),
            Ok(None)
        );
    }

    #[test]
    fn the_rules_set_the_text_and_the_code() {
        let stylesheet = format!(
            "{DEFAULT_STYLESHEET}\n.bnf-kw {{ font-family: monospace, monospace; font-weight: normal; }}\n"
        );
        assert_eq!(
            rules(
                &fonts(
                    Some("\"Noto Serif KR\", serif"),
                    Some("\"D2Coding\", monospace")
                ),
                &stylesheet
            )
            .unwrap()
            .unwrap(),
            "/* The fonts that the configuration names (typst-press) */\n\
             \n\
             body {\n    font-family: \"Noto Serif KR\", serif;\n}\n\
             \n\
             code, pre, kbd, samp, .bnf-kw {\n    font-family: \"D2Coding\", monospace;\n}\n"
        );
        assert_eq!(
            rules(&fonts(Some("serif"), None), DEFAULT_STYLESHEET)
                .unwrap()
                .unwrap(),
            format!("{HEADER}\n\nbody {{\n    font-family: serif;\n}}\n")
        );
        // A lone monospace is given twice, so that browsers do not shrink it
        assert_eq!(
            rules(&fonts(None, Some(" MONOSPACE ")), DEFAULT_STYLESHEET)
                .unwrap()
                .unwrap(),
            format!(
                "{HEADER}\n\ncode, pre, kbd, samp {{\n    font-family: monospace, monospace;\n}}\n"
            )
        );
    }
}
