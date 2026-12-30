//! Links between the pages of the input, and paths inside the outputs.
//!
//! Typst's bundle export writes links between its documents as relative URLs
//! (`../lf/Basics.html#lf-Basics-day`); a single HTML file links to its own ids
//! (`#lf-Basics-day`). The reader resolves every link against the page it is
//! on into a [`Target`] (a page of the input and an id), and the writers turn
//! targets into links between their own files.

use crate::model::{Href, Target};

/// The characters that may stay as they are in a path or a fragment of a
/// URL (RFC 3986 `pchar` with `/`); others are percent-encoded.
const URL_SAFE: &[u8] = b"-._~!$&'()*+,;=:@/";

/// The ASCII characters that may stand in a URL as they are, besides
/// letters and digits (the URL code points of the WHATWG URL Standard, less
/// `#`, which may stand only once, and `%`, which must start an escape).
const URL_CODE_POINTS: &[u8] = b"!$&'()*+,-./:;=?@_~";

/// Whether a link leads elsewhere: it has a scheme (`https:`, `mailto:`) or
/// a network location (`//host`).
pub fn is_external(href: &str) -> bool {
    href.starts_with("//") || scheme(href).is_some()
}

/// The scheme of a URL, as RFC 3986 reads it.
fn scheme(href: &str) -> Option<&str> {
    let (scheme, _) = href.split_once(':')?;
    let mut chars = scheme.chars();
    let first = chars.next()?;
    (first.is_ascii_alphabetic()
        && chars.all(|c| c.is_ascii_alphanumeric() || matches!(c, '+' | '-' | '.')))
    .then_some(scheme)
}

/// An address of another site with the characters that may not stand in a
/// URL percent-encoded (`<` and `>` in a fragment, spaces, a second `#`,
/// non-ASCII characters), so that every reader takes it. HTML is lenient
/// about these; EPUB is not.
pub fn clean_external(href: &str) -> String {
    let (authority, rest) = match href.find("//") {
        Some(start) => {
            let after = start + 2;
            let end = href[after..]
                .find(['/', '?', '#'])
                .map_or(href.len(), |end| after + end);
            href.split_at(end)
        }
        None => match href.find(':') {
            Some(colon) => href.split_at(colon + 1),
            None => ("", href),
        },
    };
    let bytes = rest.as_bytes();
    let fragment = rest.find('#');
    let cleaned: String = bytes
        .iter()
        .enumerate()
        .map(|(index, byte)| {
            let escape_start = *byte == b'%'
                && bytes
                    .get(index + 1..index + 3)
                    .is_some_and(|hex| hex.iter().all(u8::is_ascii_hexdigit));
            let first_hash = *byte == b'#' && Some(index) == fragment;
            if byte.is_ascii_alphanumeric()
                || URL_CODE_POINTS.contains(byte)
                || escape_start
                || first_hash
            {
                char::from(*byte).to_string()
            } else {
                format!("%{byte:02X}")
            }
        })
        .collect();
    format!("{authority}{cleaned}")
}

/// The directory of a `/`-separated path (`""` at the top).
pub fn dirname(path: &str) -> &str {
    path.rfind('/').map_or("", |index| &path[..index])
}

/// The segments of a path with `.` and `..` resolved, or `None` when it
/// leaves the top.
pub fn normalize(path: &str) -> Option<String> {
    let segments = path.split('/').try_fold(Vec::new(), |mut kept, segment| {
        match segment {
            "" | "." => {}
            ".." => {
                kept.pop()?;
            }
            other => kept.push(other),
        }
        Some(kept)
    })?;
    Some(segments.join("/"))
}

/// Joins a relative path to the directory of a page.
pub fn join(page: &str, relative: &str) -> Option<String> {
    match relative.strip_prefix('/') {
        Some(absolute) => normalize(absolute),
        None => normalize(&format!("{}/{relative}", dirname(page))),
    }
}

/// Resolves a link written on a page into where it leads.
pub fn resolve(page: &str, href: &str) -> Href {
    let href = href.trim();
    if is_external(href) {
        return Href::External(clean_external(href));
    }
    let (rest, fragment) = match href.split_once('#') {
        Some((rest, fragment)) => (rest, Some(percent_decode(fragment))),
        None => (href, None),
    };
    if rest.contains('?') {
        return Href::Broken(href.to_owned());
    }
    let fragment = fragment.filter(|fragment| !fragment.is_empty());
    if rest.is_empty() {
        return Href::Internal(Target {
            page: page.to_owned(),
            fragment,
        });
    }
    match join(page, &percent_decode(rest)) {
        Some(path) => Href::Internal(Target {
            page: path,
            fragment,
        }),
        None => Href::Broken(href.to_owned()),
    }
}

/// The relative URL path from the file `from` to the file `to`, both paths
/// from the same top.
pub fn relative(to: &str, from: &str) -> String {
    let from_dirs: Vec<&str> = dirname(from).split('/').filter(|s| !s.is_empty()).collect();
    let to_parts: Vec<&str> = to.split('/').filter(|s| !s.is_empty()).collect();
    let (to_dirs, to_file) = to_parts.split_at(to_parts.len().saturating_sub(1));
    let common = from_dirs
        .iter()
        .zip(to_dirs)
        .take_while(|(a, b)| a == b)
        .count();
    std::iter::repeat_n("..", from_dirs.len() - common)
        .chain(to_dirs[common..].iter().copied())
        .chain(to_file.iter().copied())
        .collect::<Vec<_>>()
        .join("/")
}

/// A link to a file and an id in it, from a file, both from the same top:
/// `#id` within the same file.
pub fn link(to: &str, fragment: Option<&str>, from: &str) -> String {
    let path = if to == from && fragment.is_some() {
        String::new()
    } else {
        percent_encode(&relative(to, from))
    };
    match fragment {
        Some(fragment) => format!("{path}#{}", percent_encode(fragment)),
        None => path,
    }
}

/// Percent-encodes what may not stand in a path or fragment of a URL.
pub fn percent_encode(text: &str) -> String {
    text.bytes()
        .map(|byte| {
            if byte.is_ascii_alphanumeric() || URL_SAFE.contains(&byte) {
                char::from(byte).to_string()
            } else {
                format!("%{byte:02X}")
            }
        })
        .collect()
}

/// Decodes `%XX` escapes (left as they are when malformed or not UTF-8).
pub fn percent_decode(text: &str) -> String {
    let bytes = text.as_bytes();
    let decoded = decode_bytes(bytes, 0, Vec::with_capacity(bytes.len()));
    String::from_utf8(decoded).unwrap_or_else(|_| text.to_owned())
}

fn decode_bytes(bytes: &[u8], index: usize, mut out: Vec<u8>) -> Vec<u8> {
    let mut index = index;
    while index < bytes.len() {
        let escaped = (bytes[index] == b'%')
            .then(|| bytes.get(index + 1..index + 3))
            .flatten()
            .and_then(|hex| std::str::from_utf8(hex).ok())
            .and_then(|hex| u8::from_str_radix(hex, 16).ok());
        match escaped {
            Some(byte) => {
                out.push(byte);
                index += 3;
            }
            None => {
                out.push(bytes[index]);
                index += 1;
            }
        }
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    fn internal(page: &str, fragment: Option<&str>) -> Href {
        Href::Internal(Target {
            page: page.to_owned(),
            fragment: fragment.map(str::to_owned),
        })
    }

    #[test]
    fn external_links_have_a_scheme_or_a_host() {
        assert!(is_external("https://example.org/"));
        assert!(is_external("mailto:a@b.c"));
        assert!(is_external("//cdn.example.org/x"));
        assert!(!is_external("Basics.html#x"));
        assert!(!is_external("../x.html"));
    }

    #[test]
    fn links_resolve_against_their_page() {
        assert_eq!(
            resolve("plf/Hoare.html", "../lf/Basics.html#lf-Basics-day"),
            internal("lf/Basics.html", Some("lf-Basics-day"))
        );
        assert_eq!(
            resolve("lf/Basics.html", "#x"),
            internal("lf/Basics.html", Some("x"))
        );
        assert_eq!(
            resolve("index.html", "lf/index.html"),
            internal("lf/index.html", None)
        );
        assert_eq!(resolve("a.html", ""), internal("a.html", None));
        assert_eq!(
            resolve("a.html", "../../x.html"),
            Href::Broken("../../x.html".into())
        );
        assert_eq!(
            resolve("a.html", "b.html?q=1"),
            Href::Broken("b.html?q=1".into())
        );
        assert_eq!(
            resolve("a/b.html", "/c.html#%ED%95%9C"),
            internal("c.html", Some("한"))
        );
    }

    #[test]
    fn relative_paths_climb_and_descend() {
        assert_eq!(
            relative("lf/Basics.xhtml", "plf/Hoare.xhtml"),
            "../lf/Basics.xhtml"
        );
        assert_eq!(
            relative("lf/Basics.xhtml", "lf/Lists.xhtml"),
            "Basics.xhtml"
        );
        assert_eq!(relative("index.xhtml", "lf/Lists.xhtml"), "../index.xhtml");
        assert_eq!(relative("text/a/b.xhtml", "nav.xhtml"), "text/a/b.xhtml");
        assert_eq!(
            relative("images/x.svg", "text/lf/a.xhtml"),
            "../../images/x.svg"
        );
    }

    #[test]
    fn links_within_a_file_are_fragments() {
        assert_eq!(link("a/b.xhtml", Some("x"), "a/b.xhtml"), "#x");
        assert_eq!(link("a/b.xhtml", None, "a/b.xhtml"), "b.xhtml");
        assert_eq!(
            link("a/c d.xhtml", Some("한"), "a/b.xhtml"),
            "c%20d.xhtml#%ED%95%9C"
        );
    }

    #[test]
    fn decoding_survives_bad_escapes() {
        assert_eq!(percent_decode("a%2"), "a%2");
        assert_eq!(percent_decode("%zz"), "%zz");
        assert_eq!(percent_decode("%41b"), "Ab");
        assert_eq!(percent_decode(&percent_encode("x y/한#")), "x y/한#");
    }

    #[test]
    fn external_addresses_are_cleaned() {
        assert_eq!(
            clean_external("https://rocq-prover.org/doc/x.html#::type_scope:x_'->'_x"),
            "https://rocq-prover.org/doc/x.html#::type_scope:x_'-%3E'_x"
        );
        assert_eq!(
            clean_external("https://a.b/c d?e=f#g#h"),
            "https://a.b/c%20d?e=f#g%23h"
        );
        assert_eq!(
            clean_external("https://[::1]/%41%zz"),
            "https://[::1]/%41%25zz"
        );
        assert_eq!(clean_external("mailto:한@x"), "mailto:%ED%95%9C@x");
    }
}
