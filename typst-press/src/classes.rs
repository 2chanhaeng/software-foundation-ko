//! What the classes of elements mean.
//!
//! Typst writes almost no classes of its own: its HTML is plain HTML, and the
//! classes in a book's HTML come from the book's own templates
//! (`html.elem("div", attrs: (class: "exercise"))`). Which of them are boxes,
//! which are labels, and which are only for the web is therefore the book's
//! to say, in the `[classes]` table of the configuration, as verso-press's
//! `[classes]` table does. An element whose classes the table does not name is
//! read by its tag, keeps its classes in the EPUB, and is reported, so that
//! nothing is dropped silently.
//!
//! The classes that the reader knows without being told are those that Typst
//! itself writes ([`BUILT_IN`]) and `language-NAME`, HTML's mark of the
//! language of code.

use std::collections::BTreeMap;

use serde::Deserialize;

/// The class prefix that names the language of code.
pub const LANGUAGE_PREFIX: &str = "language-";

/// Classes that Typst writes itself: the number of an entry of a table of
/// contents (`<span class="prefix">`).
pub const BUILT_IN: [(&str, Action); 1] = [("prefix", Action::Keep)];

/// What an element with a class becomes.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Deserialize)]
#[serde(rename_all = "lowercase")]
pub enum Action {
    /// Read the element by its tag and keep the class (in the EPUB).
    Keep,
    /// A box set apart from the text: a `div` with the class in the EPUB, a
    /// block quote in Markdown.
    Aside,
    /// Read the content of the element in its place.
    Transparent,
    /// Leave the element out.
    Drop,
    /// Take the text of the element as code.
    Code,
}

/// The rule for a class: the action, and for `keep`, `aside`, and
/// `transparent`, text to put between the element's child elements (such as
/// `", "` between authors that the web separates with CSS).
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct ClassRule {
    pub action: Action,
    pub separator: Option<String>,
}

/// A rule as the configuration writes it: an action, or a table.
#[derive(Clone, Debug, Deserialize)]
#[serde(untagged)]
pub enum RuleConfig {
    Action(Action),
    Table {
        action: Action,
        #[serde(default)]
        separator: Option<String>,
    },
}

impl From<RuleConfig> for ClassRule {
    fn from(config: RuleConfig) -> Self {
        match config {
            RuleConfig::Action(action) => ClassRule {
                action,
                separator: None,
            },
            RuleConfig::Table { action, separator } => ClassRule { action, separator },
        }
    }
}

/// The rules of a book: the built-in ones under those of the configuration.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Classes {
    rules: BTreeMap<String, ClassRule>,
}

/// What the classes of an element say.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Verdict<'a> {
    /// No classes but the language's.
    Plain,
    /// The first class with a rule, and its rule.
    Rule(&'a str, &'a ClassRule),
    /// Classes that no rule names.
    Unknown(Vec<&'a str>),
}

impl Classes {
    /// The built-in rules with those of a configuration over them.
    pub fn new(configured: impl IntoIterator<Item = (String, ClassRule)>) -> Self {
        let built_in = BUILT_IN.iter().map(|(name, action)| {
            (
                (*name).to_owned(),
                ClassRule {
                    action: *action,
                    separator: None,
                },
            )
        });
        Classes {
            rules: built_in.chain(configured).collect(),
        }
    }

    /// The rule of a class.
    pub fn rule(&self, class: &str) -> Option<&ClassRule> {
        self.rules.get(class)
    }

    /// What the classes of an element say: the first class with a rule wins,
    /// as in verso-press; the classes of the language never count.
    pub fn verdict<'a>(&'a self, classes: &[&'a str]) -> Verdict<'a> {
        let named: Vec<&'a str> = classes
            .iter()
            .copied()
            .filter(|class| !class.starts_with(LANGUAGE_PREFIX))
            .collect();
        match named
            .iter()
            .find_map(|class| self.rules.get_key_value(*class))
        {
            Some((name, rule)) => Verdict::Rule(name, rule),
            None if named.is_empty() => Verdict::Plain,
            None => Verdict::Unknown(named),
        }
    }
}

/// The language that classes name (`language-coq` → `coq`).
pub fn language_of<'a>(classes: &[&'a str]) -> Option<&'a str> {
    classes
        .iter()
        .find_map(|class| class.strip_prefix(LANGUAGE_PREFIX))
        .filter(|language| !language.is_empty())
}

#[cfg(test)]
mod tests {
    use super::*;

    fn rule(action: Action) -> ClassRule {
        ClassRule {
            action,
            separator: None,
        }
    }

    #[test]
    fn the_first_named_class_wins() {
        let classes = Classes::new([
            ("box".to_owned(), rule(Action::Aside)),
            ("gone".to_owned(), rule(Action::Drop)),
        ]);
        assert_eq!(
            classes.verdict(&["stars-1", "box", "gone"]),
            Verdict::Rule("box", &rule(Action::Aside))
        );
        assert_eq!(classes.verdict(&["language-coq"]), Verdict::Plain);
        assert_eq!(
            classes.verdict(&["mystery", "language-x"]),
            Verdict::Unknown(vec!["mystery"])
        );
        assert_eq!(
            classes.verdict(&["prefix"]),
            Verdict::Rule("prefix", &rule(Action::Keep))
        );
    }

    #[test]
    fn rules_read_from_toml() {
        let table: BTreeMap<String, RuleConfig> =
            toml::from_str("a = \"drop\"\nb = { action = \"keep\", separator = \", \" }\n")
                .unwrap();
        let rules: BTreeMap<String, ClassRule> =
            table.into_iter().map(|(k, v)| (k, v.into())).collect();
        assert_eq!(rules["a"], rule(Action::Drop));
        assert_eq!(rules["b"].separator.as_deref(), Some(", "));
    }

    #[test]
    fn languages_come_from_classes() {
        assert_eq!(language_of(&["x", "language-coq"]), Some("coq"));
        assert_eq!(language_of(&["language-"]), None);
    }
}
