/-
Copyright (c) 2026 ChanHaeng Lee. Released under the MIT License (see LICENSE).

The annotations qctool reads. Each one is a block comment `/-? … -/`, so a
file with annotations is an ordinary Lean file:

- `/-? section NAME -/`, `/-? section NAME extends OTHER … -/` start a section;
- `/-? test PROPERTY -/` is a test of the property named `PROPERTY`;
- `/-? -/`, the original code, an optional `/-?? NAME -/` and one or more
  `/-? CODE -/` make a group of mutants: each `CODE` replaces the original
  code in one mutant.
-/

namespace QCTool

/-- A mutation: code that replaces the original code of its group. -/
structure Mutation where
  /-- The name a `/-?? … -/` annotation gives it. -/
  tag : Option String
  /-- The text between `/-?` and `-/`. -/
  content : String
  /-- The line of its annotation, from 1. -/
  line : Nat
  deriving Repr, Inhabited

/-- A group of mutants: `/-? -/`, the original code and its mutations. -/
structure Group where
  /-- The text of the group in the file, its annotations included. -/
  source : String
  /-- Only blanks precede `/-? -/` on its line. -/
  atLineStart : Bool
  /-- Only blanks follow the last annotation on its line. -/
  atLineEnd : Bool
  /-- The indentation of the first line of the original code. -/
  indent : String
  mutations : Array Mutation
  deriving Repr, Inhabited

/-- A piece of a source file: text every version keeps, or a group of mutants. -/
inductive Piece where
  | text (s : String)
  | group (g : Group)
  deriving Repr, Inhabited

/-- A section annotation. -/
structure SectionDecl where
  name : String
  parents : List String
  line : Nat
  deriving Repr, Inhabited

/-- A test annotation. -/
structure Test where
  property : String
  /-- The namespaces around the annotation, outermost first. -/
  scope : List String
  /-- Its section; `none` is the part of the file before any section. -/
  section? : Option String
  line : Nat
  deriving Repr, Inhabited

/-- A mutant of a file: the mutation `mutation` of the group `group`. -/
structure MutantRef where
  group : Nat
  mutation : Nat
  section? : Option String
  tag : Option String
  line : Nat
  deriving Repr, Inhabited

/-- What qctool reads from a file. -/
structure Parsed where
  pieces : Array Piece := #[]
  sections : Array SectionDecl := #[]
  tests : Array Test := #[]
  mutants : Array MutantRef := #[]
  deriving Repr, Inhabited

/-! ### Lexing -/

/-- What the lexer reports: annotations, and the commands that open and close scopes. -/
inductive Event where
  | annotation (start stop line : Nat) (content : String)
  | enter (names : List String)
  | exit
  deriving Repr, Inhabited

/-- The kinds of annotation. -/
inductive Annotation where
  | start
  | tag (name : String)
  | «section» (name : String) (parents : List String)
  | test (property : String)
  | mutation (content : String)
  deriving Repr, Inhabited

private def slice (cs : Array Char) (start stop : Nat) : String :=
  String.ofList (cs.extract start stop).toList

private def startsAt (cs : Array Char) (i : Nat) : List Char → Bool
  | [] => true
  | c :: rest => cs[i]? == some c && startsAt cs (i + 1) rest

private def isBlank (c : Char) : Bool := c == ' ' || c == '\t' || c == '\r'

private def isIdentChar (c : Char) : Bool :=
  c.isAlphanum || c == '_' || c == '\'' || c == '!' || c == '?' || c.toNat ≥ 128

/-- The index of the end of the line at `i` (its `\n`, or the end of the text). -/
private partial def lineEnd (cs : Array Char) (i : Nat) : Nat :=
  if i ≥ cs.size || cs[i]! == '\n' then i else lineEnd cs (i + 1)

/-- The index just after the end of a comment that is `depth` comments deep at `i`. -/
private partial def commentEnd (cs : Array Char) (i depth : Nat) : Nat :=
  if i ≥ cs.size then cs.size
  else if startsAt cs i ['-', '/'] then
    if depth ≤ 1 then i + 2 else commentEnd cs (i + 2) (depth - 1)
  else if startsAt cs i ['/', '-'] then commentEnd cs (i + 2) (depth + 1)
  else commentEnd cs (i + 1) depth

/-- The index just after the `"` that closes a string literal. -/
private partial def stringEnd (cs : Array Char) (i : Nat) : Nat :=
  match cs[i]? with
  | none => cs.size
  | some '\\' => stringEnd cs (i + 2)
  | some '"' => i + 1
  | some _ => stringEnd cs (i + 1)

/-- The index just after a character literal at `i`, if one starts there. -/
private def charEnd? (cs : Array Char) (i : Nat) : Option Nat :=
  if i > 0 && isIdentChar cs[i - 1]! then none
  else if cs[i + 1]? == some '\\' then
    (List.range 12).findSome? fun k =>
      if cs[i + 2 + k]? == some '\'' then some (i + 3 + k) else none
  else if cs[i + 2]? == some '\'' then some (i + 3)
  else none

private def words (s : String) : List String :=
  (s.splitToList Char.isWhitespace).filter (!·.isEmpty)

private def scopeModifiers : List String :=
  ["noncomputable", "public", "private", "protected", "@[expose]"]

/-- The scope a command at the start of a line opens or closes. -/
private def scopeEvent? (line : String) : Option Event :=
  match words ((line.splitOn "--").headD "") with
  | "namespace" :: name :: _ => some (.enter (name.splitOn "."))
  | "section" :: _ | "mutual" :: _ => some (.enter [])
  | m :: "section" :: _ => if scopeModifiers.contains m then some (.enter []) else none
  | "end" :: _ => some .exit
  | _ => none

/-- The line of the index `i`, from 1. -/
private def lineOf (cs : Array Char) (i : Nat) : Nat :=
  (cs.extract 0 i).foldl (fun n c => if c == '\n' then n + 1 else n) 1

/-- The annotations of a text, and its scope commands. -/
partial def lex (cs : Array Char) : Array Event :=
  go 0 #[]
where
  go (i : Nat) (acc : Array Event) : Array Event :=
    if i ≥ cs.size then acc
    else
      let acc :=
        if i == 0 || cs[i - 1]! == '\n' then
          match scopeEvent? (slice cs i (lineEnd cs i)) with
          | some e => acc.push e
          | none => acc
        else acc
      if startsAt cs i ['-', '-'] then go (lineEnd cs i) acc
      else if startsAt cs i ['/', '-', '?'] then
        let stop := commentEnd cs (i + 2) 1
        go stop (acc.push (.annotation i stop (lineOf cs i) (slice cs (i + 3) (stop - 2))))
      else if startsAt cs i ['/', '-'] then go (commentEnd cs (i + 2) 1) acc
      else if cs[i]! == '"' then go (stringEnd cs (i + 1)) acc
      else if cs[i]! == '\'' then go ((charEnd? cs i).getD (i + 1)) acc
      else go (i + 1) acc

/-- What an annotation is, from the text between `/-?` and `-/`. -/
def classify (content : String) : Except String Annotation :=
  if content.startsWith "?" then
    let name := (content.drop 1).trimAscii.toString
    if name.isEmpty then .error "a mutant name `/-?? … -/` is empty" else .ok (.tag name)
  else
    match words content with
    | [] => .ok .start
    | ["section"] => .error "a section needs a name: `/-? section NAME -/`"
    | "section" :: name :: rest =>
      match rest with
      | [] => .ok (.section name [])
      | "extends" :: parents@(_ :: _) => .ok (.section name parents)
      | _ => .error "expected `/-? section NAME -/` or `/-? section NAME extends NAME … -/`"
    | ["test", property] => .ok (.test property)
    | "test" :: _ => .error "expected `/-? test PROPERTY -/`, with one property name"
    | _ => .ok (.mutation content)

/-! ### Parsing -/

private structure State where
  pos : Nat := 0
  parsed : Parsed := {}
  current : Option String := none
  scope : List (List String) := []
  groups : Nat := 0

private def State.emit (st : State) (cs : Array Char) (stop : Nat) : State :=
  if stop ≤ st.pos then st
  else { st with pos := stop, parsed.pieces := st.parsed.pieces.push (.text (slice cs st.pos stop)) }

private def indentOf (original : String) : String :=
  match (original.splitOn "\n").find? (!·.all Char.isWhitespace) with
  | some l => String.ofList (l.toList.takeWhile isBlank)
  | none => ""

/-- The mutations that follow the original code of a group, from event `k` on. -/
private partial def mutationsFrom (cs : Array Char) (events : Array Event) (k last : Nat)
    (pending : Option (String × Nat)) (acc : Array Mutation) :
    Except String (Array Mutation × Nat × Nat) := do
  let finish : Except String (Array Mutation × Nat × Nat) :=
    match pending with
    | some (name, line) => .error s!"line {line}: the mutant name `{name}` is not followed by a mutation"
    | none => .ok (acc, k, last)
  match events[k]? with
  | some (.annotation start stop line content) =>
    if !(slice cs last start).all Char.isWhitespace then finish
    else
      match ← (classify content).mapError (s!"line {line}: " ++ ·) with
      | .tag name =>
        if let some (other, _) := pending then
          throw s!"line {line}: the mutant name `{other}` is not followed by a mutation"
        mutationsFrom cs events (k + 1) stop (some (name, line)) acc
      | .mutation body =>
        mutationsFrom cs events (k + 1) stop none
          (acc.push { tag := pending.map (·.1), content := body, line })
      | _ => finish
  | _ => finish

/-- Reads the events from `k` on. -/
private partial def parseFrom (cs : Array Char) (events : Array Event) (k : Nat) (st : State) :
    Except String State := do
  match events[k]? with
  | none => return st.emit cs cs.size
  | some .exit => parseFrom cs events (k + 1) { st with scope := st.scope.drop 1 }
  | some (.enter names) => parseFrom cs events (k + 1) { st with scope := names :: st.scope }
  | some (.annotation start stop line content) =>
    match ← (classify content).mapError (s!"line {line}: " ++ ·) with
    | .section name parents =>
      parseFrom cs events (k + 1) { st with
        current := some name
        parsed.sections := st.parsed.sections.push { name, parents, line } }
    | .test property =>
      let scope := st.scope.reverse.flatten
      parseFrom cs events (k + 1) { st with
        parsed.tests := st.parsed.tests.push { property, scope, section? := st.current, line } }
    | .tag _ | .mutation _ =>
      throw s!"line {line}: a mutation must follow the original code, after `/-? -/`"
    | .start =>
      let noMutation := s!"line {line}: `/-? -/` is not followed by a mutation"
      let some first := (events.extract (k + 1) events.size).findIdx? fun
          | .annotation .. => true
          | _ => false
        | throw noMutation
      let next := k + 1 + first
      let .annotation firstStart .. := events[next]!
        | throw noMutation
      let (mutations, after, last) ← mutationsFrom cs events next firstStart none #[]
      if mutations.isEmpty then throw noMutation
      let before := (cs.extract 0 start).toList.reverse.takeWhile isBlank
      let lineStart := start - before.length
      let atLineStart := lineStart == 0 || cs[lineStart - 1]! == '\n'
      let groupStart := if atLineStart then lineStart else start
      let rest := lineEnd cs last
      let atLineEnd := (slice cs last rest).all isBlank
      let groupStop := if atLineEnd then min (rest + 1) cs.size else last
      let group : Group := {
        source := slice cs groupStart groupStop
        atLineStart, atLineEnd
        indent := indentOf (slice cs stop firstStart)
        mutations }
      let refs := mutations.mapIdx fun i m =>
        ({ group := st.groups, mutation := i, section? := st.current, tag := m.tag
           line := m.line } : MutantRef)
      let st := st.emit cs groupStart
      parseFrom cs events after { st with
        pos := groupStop
        groups := st.groups + 1
        parsed.pieces := st.parsed.pieces.push (.group group)
        parsed.mutants := st.parsed.mutants ++ refs }

/-- Reads the annotations of a file. -/
def parse (text : String) : Except String Parsed := do
  let cs := text.toList.toArray
  return (← parseFrom cs (lex cs) 0 {}).parsed

/-! ### Versions of a file -/

private def newlines (s : String) : Nat := s.toList.count '\n'

/-- The lines of a mutation that spans lines, without its first and last line if they are blank. -/
private def Mutation.lines (m : Mutation) : List String :=
  let blank (l : String) := l.all Char.isWhitespace
  let ls := m.content.splitOn "\n"
  let ls := match ls with
    | l :: rest => if blank l then rest else ls
    | [] => []
  if ls.getLast?.any blank then ls.dropLast else ls

/-- The text that replaces a group in the mutant of its mutation `m`. -/
def Group.render (g : Group) (m : Mutation) : String :=
  let multiline := m.content.contains '\n'
  let body := if multiline then "\n".intercalate m.lines else m.content.trimAscii.toString
  let lead := if !g.atLineStart then " " else if multiline then "" else g.indent
  let text := lead ++ body ++ (if g.atLineEnd then "\n" else " ")
  let padding := if g.atLineEnd then newlines g.source - newlines text else 0
  text ++ String.ofList (List.replicate padding '\n')

/-- The text of the file with the mutation `ref` in place of its original code. -/
def Parsed.mutate (p : Parsed) (ref : MutantRef) : String :=
  let pieces := p.pieces.foldl (init := (#[], 0)) fun (acc, g) piece =>
    match piece with
    | .text s => (acc.push s, g)
    | .group grp =>
      let s := if g == ref.group then grp.render grp.mutations[ref.mutation]! else grp.source
      (acc.push s, g + 1)
  String.join pieces.1.toList

/-- The text of the file as it is (every mutation stays in its comment). -/
def Parsed.base (p : Parsed) : String :=
  String.join (p.pieces.toList.map fun
    | .text s => s
    | .group g => g.source)

end QCTool
