/-!
# Korean interface text

The text that the SFL blocks write into the pages of the Korean edition, in one place. The terms
follow `glossary.md` at the root of the repository: exercise → 연습문제, solution → 해답,
optional → 선택, advanced → 고급, grade → 채점, star → 별, and `(* FILL IN HERE *)` →
`(* 여기를 채우세요 *)`.

Volume titles are not here: `{volumeName}[]` keeps the original English titles (`Volume.lean`), as
the glossary keeps volume titles in the original language.
-/

namespace SFLMeta

/-- The label at the head of an exercise (`:::exercise`). -/
def EXERCISE_LABEL : String := "연습문제"

/-- An advanced exercise (`level := Advanced`). -/
def EXERCISE_ADVANCED : String := "고급"

/-- An exercise that the reader may skip (`optional := true`). -/
def EXERCISE_OPTIONAL : String := "선택"

/-- An exercise that is graded by hand (`manual := true`). -/
def EXERCISE_MANUALLY_GRADED : String := "수동 채점"

/-- The label at the head of a quiz (`::::quiz`). -/
def QUIZ_LABEL : String := "퀴즈"

/-- The label of a quiz's answer (`:::quizSolution`), shown on its own in the EPUB. -/
def QUIZ_SOLUTION_LABEL : String := "해답"

/-- What the button of a quiz's answer adds to `QUIZ_SOLUTION_LABEL` on the site, where the answer
is hidden until it is clicked. -/
def QUIZ_SOLUTION_SHOW : String := " 보기"

/-- The summary of a `:::details` block that gives none. -/
def DETAILS_SUMMARY : String := "세부 사항"

/-- What replaces a `-- SOLUTION … -- END SOLUTION` region of code in the student variant. The two
spaces after `--` are upstream's (see `applyFillInForStudent`). -/
def FILL_IN_HERE : String := "--  여기를 채우세요"

/-- The comment that opens the suggested proof of a `suggested!` exercise in the student variant. -/
def SUGGESTED_PROOF : String := "/- 제안하는 증명입니다. 주석을 풀고 고쳐 써 보세요:"

/-- The heading of Verso's table of contents (`Table of Contents`), as verso-press's Korean
interface text has it. -/
def TABLE_OF_CONTENTS : String := "차례"

end SFLMeta
