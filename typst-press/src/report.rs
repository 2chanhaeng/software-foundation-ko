//! Warnings and the summary of a run.

use std::collections::BTreeMap;
use std::fmt;

/// The most places a grouped warning lists.
const MAX_PLACES: usize = 5;

/// Something the run worked around: where, and what.
#[derive(Clone, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub struct Warning {
    /// The page (its path in the input), or what else it is about.
    pub place: String,
    pub message: String,
}

impl Warning {
    pub fn new(place: impl Into<String>, message: impl Into<String>) -> Self {
        Warning {
            place: place.into(),
            message: message.into(),
        }
    }
}

impl fmt::Display for Warning {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "warning: {}: {}", self.place, self.message)
    }
}

/// Warnings with the same message, each once, with the places they were
/// found and how often: what a reader of a long run wants to see.
pub fn grouped(warnings: &[Warning]) -> Vec<String> {
    let groups = warnings
        .iter()
        .fold(BTreeMap::<&str, Vec<&str>>::new(), |mut groups, warning| {
            groups
                .entry(warning.message.as_str())
                .or_default()
                .push(warning.place.as_str());
            groups
        });
    groups
        .into_iter()
        .map(|(message, places)| {
            let mut unique: Vec<&str> = places.clone();
            unique.dedup();
            let shown = unique
                .iter()
                .take(MAX_PLACES)
                .copied()
                .collect::<Vec<_>>()
                .join(", ");
            let more = if unique.len() > MAX_PLACES {
                format!(", and {} more places", unique.len() - MAX_PLACES)
            } else {
                String::new()
            };
            let times = if places.len() > 1 {
                format!(" ({} times)", places.len())
            } else {
                String::new()
            };
            format!("warning: {message}{times} [{shown}{more}]")
        })
        .collect()
}

/// Counts of a run, for the summary.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Counts {
    pub documents: usize,
    pub headings: usize,
    pub links_internal: usize,
    pub links_external: usize,
    /// Internal links whose id was missing, which lead to the page instead.
    pub links_to_page: usize,
    /// Links that became text (broken, or to pages not in the book).
    pub links_dropped: usize,
    pub code_blocks: usize,
    pub code_blocks_with_links: usize,
    pub code_links: usize,
    pub code_anchors: usize,
    pub notes: usize,
    pub images: usize,
    pub image_references: usize,
}

impl fmt::Display for Counts {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        writeln!(f, "  documents:   {}", self.documents)?;
        writeln!(f, "  headings:    {}", self.headings)?;
        writeln!(
            f,
            "  links:       {} internal, {} external, {} to a page whose id is missing, {} became text",
            self.links_internal, self.links_external, self.links_to_page, self.links_dropped
        )?;
        writeln!(
            f,
            "  code:        {} blocks, {} with links ({} links, {} anchors in code)",
            self.code_blocks, self.code_blocks_with_links, self.code_links, self.code_anchors
        )?;
        writeln!(f, "  footnotes:   {}", self.notes)?;
        write!(
            f,
            "  images:      {} files from {} sources",
            self.images, self.image_references
        )
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn warnings_group_by_message() {
        let warnings = vec![
            Warning::new("a.html", "x"),
            Warning::new("a.html", "x"),
            Warning::new("b.html", "x"),
            Warning::new("c.html", "y"),
        ];
        assert_eq!(
            grouped(&warnings),
            vec![
                "warning: x (3 times) [a.html, b.html]".to_owned(),
                "warning: y [c.html]".to_owned()
            ]
        );
    }
}
