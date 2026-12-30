//! Writing the document model: XHTML for the EPUB, Markdown for the copies.

pub mod code;
pub mod markdown;
pub mod xhtml;

use crate::model::Block;

/// How far a page's headings move up so that its first level is 1: a
/// chapter whose title is `h3` (in a combined edition) is written from `h1`.
pub fn heading_shift(blocks: &[Block]) -> u8 {
    blocks
        .iter()
        .filter_map(|block| match block {
            Block::Heading { level, .. } => Some(*level),
            _ => None,
        })
        .min()
        .map_or(0, |level| level.saturating_sub(1))
}

/// A heading level after the shift, between 1 and 6.
pub fn shifted(level: u8, shift: u8) -> u8 {
    level.saturating_sub(shift).clamp(1, 6)
}
