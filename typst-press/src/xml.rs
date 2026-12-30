//! Escaping text for XML.

/// Whether a character may appear in an XML 1.0 document.
fn is_xml_char(c: char) -> bool {
    matches!(c, '\t' | '\n' | '\r' | '\u{20}'..='\u{D7FF}' | '\u{E000}'..='\u{FFFD}' | '\u{10000}'..)
}

/// Text in an element: `&`, `<`, and `>` escaped, and characters that XML
/// cannot hold (control characters) left out.
pub fn text(value: &str) -> String {
    value.chars().filter(|c| is_xml_char(*c)).fold(
        String::with_capacity(value.len()),
        |mut out, c| {
            match c {
                '&' => out.push_str("&amp;"),
                '<' => out.push_str("&lt;"),
                '>' => out.push_str("&gt;"),
                other => out.push(other),
            }
            out
        },
    )
}

/// An attribute value in double quotes.
pub fn attr(value: &str) -> String {
    text(value).replace('"', "&quot;")
}

/// Whether a character may start an XML name without colons (an NCName).
fn is_name_start(c: char) -> bool {
    c == '_' || c.is_alphabetic()
}

/// Whether a character may follow in an XML name without colons.
fn is_name_char(c: char) -> bool {
    is_name_start(c) || c.is_numeric() || matches!(c, '-' | '.' | '\u{B7}')
}

/// An id that XHTML accepts (an NCName): an id that is one stays as it is;
/// in another, each character that may not stand is written `_xHEX_`, and
/// `_` goes before a first character that may not start a name.
pub fn ncname(id: &str) -> String {
    let valid = id.chars().next().is_some_and(is_name_start) && id.chars().all(is_name_char);
    if valid {
        return id.to_owned();
    }
    let escaped: String = id
        .chars()
        .map(|c| {
            if is_name_char(c) {
                c.to_string()
            } else {
                format!("_x{:X}_", u32::from(c))
            }
        })
        .collect();
    if escaped.chars().next().is_some_and(is_name_start) {
        escaped
    } else {
        format!("_{escaped}")
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn escapes_markup_and_drops_control_characters() {
        assert_eq!(text("a < b && c > d\u{1}"), "a &lt; b &amp;&amp; c &gt; d");
        assert_eq!(attr("say \"hi\""), "say &quot;hi&quot;");
        assert_eq!(text("탭\t줄\n"), "탭\t줄\n");
    }

    #[test]
    fn ids_become_names() {
        assert_eq!(ncname("lf-Basics-day"), "lf-Basics-day");
        assert_eq!(ncname("한글"), "한글");
        assert_eq!(ncname("n'"), "n_x27_");
        assert_eq!(ncname("1st"), "_1st");
        assert_eq!(ncname("a:b c"), "a_x3A_b_x20_c");
        assert_eq!(ncname(""), "_");
    }
}
