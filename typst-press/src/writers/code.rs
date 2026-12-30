//! Code cut into pieces at its links, anchors, and highlighted tokens.
//!
//! The port of verso-press's `cutRuns`/`placedRuns`/`groupByLink`: the text
//! is cut at every boundary of a mark (a link or an anchor) and of a token,
//! so that each piece lies wholly inside or outside each; consecutive pieces
//! of one mark are then written inside one link or anchor element, with the
//! tokens inside it. Highlighting therefore never breaks a link.

use std::collections::BTreeSet;

use crate::model::{Code, CodeMark, MarkKind};

/// A stretch of code: its text, the mark it lies in (by index), and the
/// class of the token it lies in.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Piece<'a> {
    pub text: &'a str,
    pub mark: Option<usize>,
    pub token: Option<&'a str>,
}

/// A group of pieces in one mark, with the empty anchors that come before
/// it.
#[derive(Clone, Debug, PartialEq)]
pub struct Group<'a> {
    pub empty_anchors: Vec<&'a str>,
    pub mark: Option<&'a CodeMark>,
    pub pieces: Vec<Piece<'a>>,
}

/// The pieces of code.
pub fn pieces(code: &Code) -> Vec<Piece<'_>> {
    let length = code.text.len();
    let valid = |offset: usize| offset <= length && code.text.is_char_boundary(offset);
    let points: BTreeSet<usize> = [0, length]
        .into_iter()
        .chain(code.marks.iter().flat_map(|mark| [mark.start, mark.end]))
        .chain(
            code.tokens
                .iter()
                .flat_map(|token| [token.start, token.end]),
        )
        .filter(|offset| valid(*offset))
        .collect();
    let points: Vec<usize> = points.into_iter().collect();
    // Marks and tokens are in order and do not overlap, so one pass over
    // each finds the mark and the token of every piece.
    points
        .windows(2)
        .scan((0usize, 0usize), |(mark, token), bounds| {
            let (start, end) = (bounds[0], bounds[1]);
            while code.marks.get(*mark).is_some_and(|m| m.end <= start) {
                *mark += 1;
            }
            while code.tokens.get(*token).is_some_and(|t| t.end <= start) {
                *token += 1;
            }
            Some(Piece {
                text: &code.text[start..end],
                mark: code
                    .marks
                    .get(*mark)
                    .filter(|m| m.start <= start && end <= m.end && m.start < m.end)
                    .map(|_| *mark),
                token: code
                    .tokens
                    .get(*token)
                    .filter(|t| t.start <= start && end <= t.end)
                    .map(|t| t.class.as_str()),
            })
        })
        .filter(|piece| !piece.text.is_empty())
        .collect()
}

/// The pieces of code grouped by the mark they lie in, with the anchors that
/// have no text placed before the group that starts where they are.
pub fn groups(code: &Code) -> Vec<Group<'_>> {
    let pieces = pieces(code);
    let empty: Vec<(usize, &str)> = code
        .marks
        .iter()
        .filter(|mark| mark.start == mark.end)
        .filter_map(|mark| match &mark.kind {
            MarkKind::Anchor(id) => Some((mark.start, id.as_str())),
            MarkKind::Link(_) => None,
        })
        .collect();
    let starts: Vec<usize> = pieces
        .iter()
        .scan(0usize, |offset, piece| {
            let start = *offset;
            *offset += piece.text.len();
            Some(start)
        })
        .collect();
    let grouped: Vec<(usize, Vec<Piece<'_>>)> = pieces
        .iter()
        .zip(&starts)
        .collect::<Vec<_>>()
        .chunk_by(|(a, _), (b, _)| a.mark == b.mark && a.mark.is_some())
        .map(|chunk| {
            (
                *chunk[0].1,
                chunk.iter().map(|(piece, _)| (*piece).clone()).collect(),
            )
        })
        .collect();
    let group_starts: Vec<usize> = grouped.iter().map(|(start, _)| *start).collect();
    let anchors_before = |index: usize| -> Vec<&str> {
        let start = group_starts[index];
        let previous = index.checked_sub(1).map(|i| group_starts[i]);
        empty
            .iter()
            .filter(|(at, _)| *at <= start && previous.is_none_or(|p| *at > p))
            .map(|(_, id)| *id)
            .collect()
    };
    let trailing: Vec<&str> = empty
        .iter()
        .filter(|(at, _)| group_starts.last().is_none_or(|last| at > last))
        .map(|(_, id)| *id)
        .collect();
    grouped
        .iter()
        .enumerate()
        .map(|(index, (_, pieces))| Group {
            empty_anchors: anchors_before(index),
            mark: pieces[0].mark.map(|mark| &code.marks[mark]),
            pieces: pieces.clone(),
        })
        .chain((!trailing.is_empty()).then(|| Group {
            empty_anchors: trailing,
            mark: None,
            pieces: Vec::new(),
        }))
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::model::{Href, Token};

    fn mark(start: usize, end: usize, kind: MarkKind) -> CodeMark {
        CodeMark { start, end, kind }
    }

    #[test]
    fn tokens_are_cut_at_links() {
        let code = Code {
            text: "Definition day".into(),
            marks: vec![mark(11, 14, MarkKind::Link(Href::External("x".into())))],
            tokens: vec![Token {
                start: 0,
                end: 14,
                class: "kw".into(),
            }],
            ..Code::default()
        };
        let groups = groups(&code);
        assert_eq!(groups.len(), 2);
        assert_eq!(groups[0].pieces[0].text, "Definition ");
        assert_eq!(groups[0].pieces[0].token, Some("kw"));
        assert!(groups[1].mark.is_some());
        assert_eq!(groups[1].pieces[0].text, "day");
        assert_eq!(groups[1].pieces[0].token, Some("kw"));
    }

    #[test]
    fn empty_anchors_come_first() {
        let code = Code {
            text: "ab".into(),
            marks: vec![
                mark(0, 0, MarkKind::Anchor("x".into())),
                mark(2, 2, MarkKind::Anchor("y".into())),
            ],
            ..Code::default()
        };
        let groups = groups(&code);
        assert_eq!(groups[0].empty_anchors, vec!["x"]);
        assert_eq!(groups.last().unwrap().empty_anchors, vec!["y"]);
        let text: String = groups
            .iter()
            .flat_map(|g| g.pieces.iter().map(|p| p.text))
            .collect();
        assert_eq!(text, "ab");
    }

    #[test]
    fn unicode_offsets_stay_on_boundaries() {
        let code = Code {
            text: "∀ n".into(),
            marks: vec![mark(4, 5, MarkKind::Anchor("n".into()))],
            ..Code::default()
        };
        let pieces = pieces(&code);
        assert_eq!(
            pieces.iter().map(|p| p.text).collect::<Vec<_>>(),
            vec!["∀ ", "n"]
        );
        assert_eq!(pieces[1].mark, Some(0));
    }
}
