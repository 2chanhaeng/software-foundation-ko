# `lean/staging/`: ports in phase 1

A chapter of the original series that is being ported to Lean lives here as
`<VOL>/<Chapter>.lean` with its side file `<VOL>/<Chapter>.toml` (for example
`SLF/WPgen.lean`, `SLF/WPgen.toml`), until `tools/integrate.py` moves it into
the manuscripts under `typst/lean/` and deletes both files; what the
manuscripts do not keep of them (the deviations from the Coq chapter and
their reasons, the dropped blocks, the notes) it writes into the chapter's
record under `lean/deviations/`. A staging file wins over the manuscripts,
so a chapter is never read from both.

Every port so far is integrated (the last on 2026-12-23), so this directory
holds no chapter. Create the volume's directory when you start a port: Git
keeps no empty directory, and the tools need none. See `lean/PORTING.md`
§1 (the two phases) and §5 (porting a chapter).
