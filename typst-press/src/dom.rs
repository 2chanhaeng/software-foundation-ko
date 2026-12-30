//! An owned, immutable HTML tree.
//!
//! Documents are parsed with html5ever (through `scraper`), which follows the
//! HTML5 parsing algorithm: it repairs what browsers repair (a `<ul>` inside a
//! `<p>` closes the paragraph, for example), so the tree is the one a browser
//! would see. The parser's tree is copied into the small types below and then
//! dropped; everything after this module works on these values only.

use std::ops::Deref;

/// The namespace of SVG elements.
pub const SVG_NAMESPACE: &str = "http://www.w3.org/2000/svg";
/// The namespace of MathML elements.
pub const MATHML_NAMESPACE: &str = "http://www.w3.org/1998/Math/MathML";
/// The characters that HTML counts as white space.
pub const HTML_WHITESPACE: [char; 5] = [' ', '\t', '\n', '\r', '\u{c}'];

/// The vocabulary an element belongs to.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Namespace {
    Html,
    Svg,
    MathMl,
}

/// A node of the tree: an element or text. Comments, doctypes, and
/// processing instructions are left out.
#[derive(Clone, Debug, PartialEq)]
pub enum Node {
    Element(Element),
    Text(String),
}

/// An element with its attributes (in source order) and children.
#[derive(Clone, Debug, PartialEq)]
pub struct Element {
    pub name: String,
    pub namespace: Namespace,
    pub attrs: Vec<(String, String)>,
    pub children: Vec<Node>,
}

/// A parsed document: its language and title from the head, and the
/// children of its body.
#[derive(Clone, Debug, PartialEq)]
pub struct Document {
    pub lang: Option<String>,
    pub title: Option<String>,
    pub body: Vec<Node>,
}

impl Node {
    /// The element, if this node is one.
    pub fn element(&self) -> Option<&Element> {
        match self {
            Node::Element(element) => Some(element),
            Node::Text(_) => None,
        }
    }

    /// Whether this is text made of HTML white space only.
    pub fn is_blank(&self) -> bool {
        match self {
            Node::Text(text) => is_blank(text),
            Node::Element(_) => false,
        }
    }

    /// The text of this node and everything inside it.
    pub fn text_content(&self) -> String {
        match self {
            Node::Text(text) => text.clone(),
            Node::Element(element) => element.text_content(),
        }
    }

    /// Whether the node is an element with a name (in the HTML namespace).
    pub fn is(&self, name: &str) -> bool {
        self.element().is_some_and(|element| element.is(name))
    }
}

impl Element {
    /// Whether this is an HTML element of a name.
    pub fn is(&self, name: &str) -> bool {
        self.namespace == Namespace::Html && self.name == name
    }

    /// The value of an attribute.
    pub fn attr(&self, name: &str) -> Option<&str> {
        self.attrs
            .iter()
            .find(|(key, _)| key == name)
            .map(|(_, value)| value.as_str())
    }

    /// The `id`, when it is not empty.
    pub fn id(&self) -> Option<&str> {
        self.attr("id").filter(|id| !id.is_empty())
    }

    /// The classes, in order.
    pub fn classes(&self) -> Vec<&str> {
        self.attr("class")
            .map(|value| {
                value
                    .split(HTML_WHITESPACE)
                    .filter(|c| !c.is_empty())
                    .collect()
            })
            .unwrap_or_default()
    }

    /// Whether the element has a class.
    pub fn has_class(&self, name: &str) -> bool {
        self.classes().contains(&name)
    }

    /// The names of the attributes, in order.
    pub fn attr_names(&self) -> Vec<&str> {
        self.attrs.iter().map(|(key, _)| key.as_str()).collect()
    }

    /// The child elements, in order.
    pub fn child_elements(&self) -> impl Iterator<Item = &Element> {
        self.children.iter().filter_map(Node::element)
    }

    /// The first child element with a name.
    pub fn child(&self, name: &str) -> Option<&Element> {
        self.child_elements().find(|child| child.is(name))
    }

    /// The text of the element and everything inside it.
    pub fn text_content(&self) -> String {
        self.children.iter().map(Node::text_content).collect()
    }

    /// Every element inside this one, in document order (not this one).
    pub fn descendants(&self) -> Vec<&Element> {
        self.child_elements()
            .flat_map(|child| std::iter::once(child).chain(child.descendants()))
            .collect()
    }

    /// A short description for messages: `<div class="x">`.
    pub fn describe(&self) -> String {
        let attributes: String = self
            .attrs
            .iter()
            .filter(|(key, _)| key == "class" || key == "role" || key == "id")
            .map(|(key, value)| format!(" {key}=\"{value}\""))
            .collect();
        format!("<{}{attributes}>", self.name)
    }
}

/// Whether text is made of HTML white space only.
pub fn is_blank(text: &str) -> bool {
    text.chars().all(|c| HTML_WHITESPACE.contains(&c))
}

/// Parses an HTML document.
pub fn parse(source: &str) -> Document {
    let html = scraper::Html::parse_document(source);
    let root = html.tree.root();
    let elements: Vec<Element> = root.children().filter_map(convert_element).collect();
    let html_element = elements.iter().find(|element| element.is("html"));
    let head = html_element.and_then(|html| html.child("head"));
    let body = html_element
        .and_then(|html| html.child("body"))
        .map(|body| body.children.clone())
        .unwrap_or_default();
    Document {
        lang: html_element
            .and_then(|html| html.attr("lang"))
            .map(str::to_owned),
        title: head
            .and_then(|head| head.child("title"))
            .map(|title| title.text_content().trim().to_owned()),
        body,
    }
}

/// Copies a node of the parser's tree, without comments and the like.
fn convert(node: ego_tree::NodeRef<'_, scraper::Node>) -> Option<Node> {
    match node.value() {
        scraper::Node::Text(text) => Some(Node::Text(text.deref().to_owned())),
        scraper::Node::Element(_) => convert_element(node).map(Node::Element),
        _ => None,
    }
}

/// Copies an element of the parser's tree, if the node is one.
fn convert_element(node: ego_tree::NodeRef<'_, scraper::Node>) -> Option<Element> {
    let scraper::Node::Element(element) = node.value() else {
        return None;
    };
    let namespace = match element.name.ns.deref() {
        SVG_NAMESPACE => Namespace::Svg,
        MATHML_NAMESPACE => Namespace::MathMl,
        _ => Namespace::Html,
    };
    // `<template>` content lives in a separate fragment that this does not
    // copy; it is inert in a browser too.
    Some(Element {
        name: element.name().to_owned(),
        namespace,
        attrs: element
            .attrs()
            .map(|(key, value)| (key.to_owned(), value.to_owned()))
            .collect(),
        children: node.children().filter_map(convert).collect(),
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn reads_head_and_body() {
        let document = parse(
            "<!DOCTYPE html><html lang=\"ko-KR\"><head><title> T </title></head>\
             <body><p class=\"a  b\" id=\"x\">one<!-- c --> two</p></body></html>",
        );
        assert_eq!(document.lang.as_deref(), Some("ko-KR"));
        assert_eq!(document.title.as_deref(), Some("T"));
        let paragraph = document.body[0].element().unwrap();
        assert_eq!(paragraph.classes(), vec!["a", "b"]);
        assert_eq!(paragraph.id(), Some("x"));
        assert_eq!(paragraph.text_content(), "one two");
    }

    #[test]
    fn repairs_like_a_browser() {
        let document = parse("<p>a<ul><li>b</li></ul>");
        let names: Vec<&str> = document
            .body
            .iter()
            .filter_map(Node::element)
            .map(|element| element.name.as_str())
            .collect();
        assert_eq!(names, vec!["p", "ul"]);
    }

    #[test]
    fn keeps_the_newlines_of_pre_after_the_first() {
        let document = parse("<pre>\n\nx</pre>");
        assert_eq!(document.body[0].text_content(), "\nx");
    }

    #[test]
    fn knows_svg() {
        let document = parse("<p><svg viewBox=\"0 0 1 1\"><rect/></svg></p>");
        let svg = document.body[0].element().unwrap().children[0]
            .element()
            .unwrap();
        assert_eq!(svg.namespace, Namespace::Svg);
        assert_eq!(svg.attr("viewBox"), Some("0 0 1 1"));
    }
}
