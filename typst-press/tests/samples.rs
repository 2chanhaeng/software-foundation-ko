//! Integration tests on the samples of the book's library: the bundles and
//! single files that Typst 0.15.1 exports from `typst/sample/` (checked in
//! under `tests/fixtures/`), made into EPUBs and Markdown trees. They need
//! neither Typst nor Java.

use std::collections::HashMap;
use std::path::{Path, PathBuf};
use std::process::Command;

use typst_press::config::{self, Settings};
use typst_press::run::{self, Outcome};
use typst_press::zip::{self, Method};

/// The directory of the fixtures.
const FIXTURES: &str = concat!(env!("CARGO_MANIFEST_DIR"), "/tests/fixtures");
/// The configuration of the fixtures.
const CONFIG: &str = "typst-press.toml";

/// A new empty directory for a test's outputs.
fn scratch(test: &str) -> PathBuf {
    let directory =
        std::env::temp_dir().join(format!("typst-press-test-{}-{test}", std::process::id()));
    let _ = std::fs::remove_dir_all(&directory);
    std::fs::create_dir_all(&directory).unwrap();
    directory
}

/// Makes a book of the fixtures with outputs in a directory.
fn make(name: &str, input: Option<&str>, out: &Path, extra: Settings) -> Outcome {
    let fixtures = Path::new(FIXTURES);
    let file = config::read(&fixtures.join(CONFIG)).unwrap();
    let overrides = Settings {
        input: input.map(|input| fixtures.join(input)),
        epub: Some(out.join(format!("{name}.epub"))),
        markdown: Some(out.join(format!("{name}-md"))),
        ..extra
    };
    let books = config::books(&file, &[name.to_owned()], &overrides, fixtures).unwrap();
    run::run(&books[0], None).unwrap()
}

/// The files of an EPUB by their names, in the archive's order.
fn files(path: &Path) -> Vec<zip::ReadEntry> {
    zip::read(&std::fs::read(path).unwrap()).unwrap()
}

fn text(files: &[zip::ReadEntry], name: &str) -> String {
    let entry = files
        .iter()
        .find(|entry| entry.name == name)
        .unwrap_or_else(|| panic!("{name} is missing"));
    String::from_utf8(entry.data.clone()).unwrap()
}

/// The text of HTML without its tags and footnote marks (a single file
/// numbers its notes through the book, a bundle in each document), its
/// white space collapsed.
fn visible(markup: &str) -> String {
    let without_marks = markup
        .split("<sup")
        .enumerate()
        .map(|(index, part)| {
            if index == 0 {
                part
            } else {
                part.split_once("</sup>").map_or(part, |(_, rest)| rest)
            }
        })
        .collect::<String>();
    let without_backlinks = without_marks
        .split("<a role=\"doc-backlink\"")
        .enumerate()
        .map(|(index, part)| {
            if index == 0 {
                part
            } else {
                part.split_once("</a>").map_or(part, |(_, rest)| rest)
            }
        })
        .collect::<String>();
    let stripped = without_backlinks
        .split('<')
        .map(|part| part.split_once('>').map_or(part, |(_, text)| text))
        .collect::<String>();
    stripped.split_whitespace().collect::<Vec<_>>().join(" ")
}

#[test]
fn the_coq_bundle_becomes_a_checked_epub() {
    let out = scratch("coq-epub");
    let outcome = make("sample-coq", None, &out, Settings::default());
    assert_eq!(outcome.warnings, vec![], "the sample needs no workarounds");
    assert_eq!(outcome.counts.documents, 3);
    assert_eq!(outcome.counts.links_dropped, 0);
    assert_eq!(outcome.counts.code_blocks_with_links, 3);
    assert_eq!(outcome.counts.images, 1);
    let epub = outcome.epub.unwrap();
    assert_eq!(epub.check.problems, Vec::<String>::new());
    let files = files(&epub.path);
    // The container: mimetype first and stored, without extra fields
    assert_eq!(files[0].name, "mimetype");
    assert_eq!(files[0].method, Method::Stored);
    assert_eq!(files[0].extra, 0);
    assert_eq!(files[0].data, b"application/epub+zip");
    let names: Vec<&str> = files.iter().map(|entry| entry.name.as_str()).collect();
    for name in [
        "META-INF/container.xml",
        "OEBPS/content.opf",
        "OEBPS/nav.xhtml",
        "OEBPS/css/book.css",
        "OEBPS/cover.xhtml",
        "OEBPS/images/cover.svg",
        "OEBPS/text/index.xhtml",
        "OEBPS/text/Basics.xhtml",
        "OEBPS/text/Imp.xhtml",
        "OEBPS/images/img-001.svg",
    ] {
        assert!(names.contains(&name), "{name} is missing from {names:?}");
    }
    let opf = text(&files, "OEBPS/content.opf");
    assert!(opf.contains("<dc:identifier id=\"book-id\">urn:example:sample-coq</dc:identifier>"));
    assert!(opf.contains("<dc:language>ko</dc:language>"));
    assert!(opf.contains("<dc:creator id=\"creator-1\">Benjamin C. Pierce</dc:creator>"));
    assert!(opf.contains("<dc:creator id=\"creator-2\">Arthur Azevedo de Amorim</dc:creator>"));
    assert!(opf.contains("<meta property=\"dcterms:modified\">2025-12-22T00:00:00Z</meta>"));
    assert!(opf.contains("properties=\"cover-image\""));
    // Code keeps its anchors and links, and is highlighted around them
    let basics = text(&files, "OEBPS/text/Basics.xhtml");
    assert!(basics.contains("<span id=\"lf-Basics-day\">day</span>"));
    assert!(basics.contains("(d:<a href=\"#lf-Basics-day\">day</a>)"));
    if cfg!(feature = "highlight") {
        assert!(basics.contains("<span class=\"tok-keyword\">Inductive</span>"));
    }
    // Boxes are boxes; folded boxes are open, their summary a label
    assert!(basics.contains("<div class=\"aside sf-exercise stars-1\">"));
    assert!(basics.contains("<div class=\"details sf-quiz-solution\"><p class=\"details-summary\"><strong>해답</strong></p>"));
    assert!(
        !basics.contains("보기"),
        "the site's button text is CSS content, not text"
    );
    // The authors' names are separated by text of the HTML itself
    let index = text(&files, "OEBPS/text/index.xhtml");
    assert!(
        index.contains("Benjamin C. Pierce</span>, <span class=\"author\">Arthur"),
        "{index}"
    );
    // Footnotes link both ways
    assert!(basics.contains("epub:type=\"noteref\" role=\"doc-noteref\" href=\"#loc-2\""));
    assert!(basics.contains("<li id=\"loc-2\"><p><a role=\"doc-backlink\" href=\"#loc-1\">1</a>"));
    // Links between chapters, images as files, tables and figures
    let imp = text(&files, "OEBPS/text/Imp.xhtml");
    assert!(imp.contains(
        "<a href=\"Basics.xhtml#lf-Basics-day\"><code class=\"language-coq\">day</code></a>"
    ));
    assert!(imp.contains("<img src=\"../images/img-001.svg\" alt=\"장 의존 관계도\""));
    assert!(imp.contains("<figcaption>표\u{a0}1: Imp의 명령</figcaption></figure>"));
    assert!(!imp.contains("data:"), "no image stays a data URI");
    // The chapters' headings start at h1
    assert!(imp.contains("<h1 id=\"lf-Imp\">"));
    // The navigation nests the chapters' sections
    let nav = text(&files, "OEBPS/nav.xhtml");
    assert!(nav.contains(
        "<li><a href=\"text/Basics.xhtml\">Basics: Rocq으로 하는 함수형 프로그래밍</a><ol>"
    ));
    assert!(nav.contains("<li><a href=\"text/Basics.xhtml#lf-Basics-days\">요일</a></li>"));
    assert!(nav.contains("epub:type=\"cover\" href=\"cover.xhtml\""));
}

#[test]
fn the_lean_bundle_keeps_its_boxes_and_grammar() {
    let out = scratch("lean-epub");
    let outcome = make("sample-lean", None, &out, Settings::default());
    assert_eq!(outcome.warnings, vec![]);
    let files = files(&outcome.epub.unwrap().path);
    let basics = text(&files, "OEBPS/text/Basics.xhtml");
    assert!(basics.contains("<div class=\"aside sf-quiz\">"));
    // Lean code is highlighted with the library's grammar
    if cfg!(feature = "highlight") {
        assert!(basics.contains("<span class=\"tok-keyword\">theorem</span>"));
        assert!(basics.contains("<span class=\"tok-comment\">-- nextWorkingDay"));
    }
    assert!(basics.contains("<div class=\"details sf-details\">"));
    let imp = text(&files, "OEBPS/text/Imp.xhtml");
    assert!(imp.contains("<div class=\"sf-bnf\"><table>"));
    assert!(imp.contains("<td class=\"bnf-lhs\">"));
    let markdown = std::fs::read_to_string(out.join("sample-lean-md/Basics.md")).unwrap();
    assert!(markdown.contains("```lean\n"));
    assert!(markdown.contains("> **퀴즈**"));
}

#[test]
fn markdown_keeps_links_anchors_and_notes() {
    let out = scratch("coq-markdown");
    let outcome = make("sample-coq", None, &out, Settings::default());
    let tree = outcome.markdown.unwrap();
    assert_eq!(tree.code_links, outcome.counts.code_links);
    let root = out.join("sample-coq-md");
    let summary = std::fs::read_to_string(root.join("SUMMARY.md")).unwrap();
    assert!(summary.contains("- [Basics: Rocq으로 하는 함수형 프로그래밍](Basics.md)"));
    let basics = std::fs::read_to_string(root.join("Basics.md")).unwrap();
    assert!(
        basics.starts_with("# <a id=\"lf-Basics\"></a>Basics: Rocq으로 하는 함수형 프로그래밍\n")
    );
    // Anchors in code stand before the block; links in code become text
    assert!(basics.contains("<a id=\"lf-Basics-day\"></a><a id=\"lf-Basics-monday\"></a>"));
    assert!(basics.contains("```coq\nInductive day : Type :=\n"));
    assert!(basics.contains("[`day`](#lf-Basics-day)"));
    assert!(basics.contains("[^1]: 각주도"));
    assert!(basics.contains("> **연습문제**"));
    let imp = std::fs::read_to_string(root.join("Imp.md")).unwrap();
    assert!(imp.contains("[앞 장](Basics.md#lf-Basics)"));
    assert!(imp.contains("![장 의존 관계도](images/img-001.svg)"));
    assert!(imp.contains("| **명령** | **의미** | **예** |"));
    assert!(imp.contains("<em>강조</em>은") || imp.contains("*강조*은"));
    assert!(root.join("images/img-001.svg").exists());
    assert!(root.join(".typst-press").exists());
}

#[test]
fn a_single_file_gives_the_bundles_text() {
    let out = scratch("single");
    let bundle = make("sample-coq", None, &out, Settings::default());
    let single = make(
        "sample-coq",
        Some("coq/book.html"),
        &out.join("single"),
        Settings {
            split_depth: Some(1),
            ..Settings::default()
        },
    );
    assert_eq!(single.warnings, vec![]);
    assert_eq!(single.counts.documents, bundle.counts.documents);
    assert_eq!(single.counts.links_internal, bundle.counts.links_internal);
    assert_eq!(single.counts.code_links, bundle.counts.code_links);
    let text_of = |outcome: &Outcome| -> HashMap<String, String> {
        files(&outcome.epub.as_ref().unwrap().path)
            .iter()
            .filter(|entry| entry.name.starts_with("OEBPS/text/"))
            .map(|entry| {
                let body = String::from_utf8(entry.data.clone()).unwrap();
                let body = body.split("<body>").nth(1).unwrap_or_default().to_owned();
                let first_heading = visible(body.split("</h1>").next().unwrap_or_default());
                (first_heading, visible(&body))
            })
            .collect()
    };
    let (bundle_text, single_text) = (text_of(&bundle), text_of(&single));
    for (heading, text) in &bundle_text {
        if heading.contains("Basics") || heading.contains("Imp") {
            assert_eq!(single_text.get(heading), Some(text), "{heading}");
        }
    }
}

#[test]
fn outputs_are_deterministic() {
    let first = make(
        "sample-coq",
        None,
        &scratch("determinism-1"),
        Settings::default(),
    );
    let second = make(
        "sample-coq",
        None,
        &scratch("determinism-2"),
        Settings::default(),
    );
    let read = |outcome: &Outcome| std::fs::read(&outcome.epub.as_ref().unwrap().path).unwrap();
    assert_eq!(read(&first), read(&second));
}

#[test]
fn the_command_line_reports_and_fails_on_mistakes() {
    let out = scratch("cli");
    let binary = env!("CARGO_BIN_EXE_typst-press");
    let run = |arguments: &[&str]| {
        Command::new(binary)
            .args(arguments)
            .current_dir(&out)
            .output()
            .unwrap()
    };
    let config = format!("{FIXTURES}/{CONFIG}");
    let made = run(&[
        "-c",
        &config,
        "-b",
        "sample-lean",
        "--epub",
        "lean.epub",
        "--no-markdown",
    ]);
    assert!(
        made.status.success(),
        "{}",
        String::from_utf8_lossy(&made.stderr)
    );
    let report = String::from_utf8_lossy(&made.stdout);
    assert!(report.contains("documents:   3"), "{report}");
    assert!(report.contains("0 dangling"), "{report}");
    assert!(out.join("lean.epub").exists());
    // Without a configuration, unknown classes are warnings; --strict fails
    let strict = run(&[
        &format!("{FIXTURES}/lean/site"),
        "--strict",
        "--no-markdown",
        "-q",
    ]);
    assert!(!strict.status.success());
    let errors = String::from_utf8_lossy(&strict.stderr);
    assert!(errors.contains("unknown class sf-quiz"), "{errors}");
    // A book that the configuration lacks is an error
    let missing = run(&["-c", &config, "-b", "nope"]);
    assert!(!missing.status.success());
    assert!(String::from_utf8_lossy(&missing.stderr).contains("no book named nope"));
}

/// The comment that starts the rules of the fonts in the EPUB's stylesheet.
const FONTS_HEADER: &str = "/* The fonts that the configuration names (typst-press) */";

#[test]
fn the_local_file_and_the_command_line_name_fonts() {
    let out = scratch("local");
    let binary = env!("CARGO_BIN_EXE_typst-press");
    let run = |directory: &Path, arguments: &[&str]| {
        Command::new(binary)
            .args(arguments)
            .current_dir(directory)
            .output()
            .unwrap()
    };
    let succeeded = |output: &std::process::Output| {
        assert!(
            output.status.success(),
            "{}",
            String::from_utf8_lossy(&output.stderr)
        );
        String::from_utf8_lossy(&output.stdout).into_owned()
    };
    let stylesheet = |epub: &Path| text(&files(epub), "OEBPS/css/book.css");
    let book = |name: &str, site: &str| {
        format!(
            "[[books]]\nname = \"{name}\"\ninput = \"{FIXTURES}/{site}\"\nidentifier = \"urn:x:{name}\"\n"
        )
    };
    std::fs::write(out.join("typst-press.toml"), book("lean", "lean/site")).unwrap();
    std::fs::write(
        out.join("typst-press.local.toml"),
        format!(
            "[fonts]\ncode = '\"D2Coding\", monospace'\n\n\
             [[books]]\nname = \"lean\"\nepub = \"lean.epub\"\n\n{}epub = \"coq.epub\"\n",
            book("coq", "coq/site")
        ),
    )
    .unwrap();
    // Without -c, typst-press.toml is read with its local file over it
    let report = succeeded(&run(&out, &["--no-markdown"]));
    assert!(
        report.starts_with("local configuration: typst-press.local.toml (over typst-press.toml)\n"),
        "{report}"
    );
    assert_eq!(report.matches("local configuration").count(), 1);
    let lean = stylesheet(&out.join("lean.epub"));
    assert!(lean.ends_with(&format!(
        "{FONTS_HEADER}\n\ncode, pre, kbd, samp {{\n    font-family: \"D2Coding\", monospace;\n}}\n"
    )));
    assert!(out.join("coq.epub").exists(), "the local file's new book");
    // --no-local reads the main file alone, which gives no fonts
    let plain = run(
        &out,
        &["--no-local", "--epub", "plain.epub", "--no-markdown"],
    );
    assert!(!succeeded(&plain).contains("local configuration"));
    let plain = stylesheet(&out.join("plain.epub"));
    assert!(!plain.contains(FONTS_HEADER));
    assert!(lean.starts_with(&plain));
    // The command line wins over both files; an empty value names no font
    succeeded(&run(
        &out,
        &[
            "-b",
            "lean",
            "--text-font",
            "\"Noto Serif KR\", serif",
            "--code-font",
            "",
            "--epub",
            "cli.epub",
            "--no-markdown",
            "-q",
        ],
    ));
    assert!(stylesheet(&out.join("cli.epub")).ends_with(&format!(
        "{FONTS_HEADER}\n\nbody {{\n    font-family: \"Noto Serif KR\", serif;\n}}\n"
    )));
    // A value that could leave its declaration is an error naming its flag
    let bad = run(&out, &["-b", "lean", "--text-font", "serif; color: red"]);
    assert!(!bad.status.success());
    assert!(String::from_utf8_lossy(&bad.stderr).contains("--text-font \"serif; color: red\""));
    // Without typst-press.toml, the local file is the configuration
    std::fs::remove_file(out.join("typst-press.toml")).unwrap();
    let alone = succeeded(&run(&out, &["-b", "coq", "--no-markdown"]));
    assert!(
        alone.starts_with("local configuration: typst-press.local.toml (read alone)\n"),
        "{alone}"
    );
    let ignored = run(&out, &["--no-local"]);
    assert!(!ignored.status.success());
    assert!(String::from_utf8_lossy(&ignored.stderr).contains("give an input"));
}
