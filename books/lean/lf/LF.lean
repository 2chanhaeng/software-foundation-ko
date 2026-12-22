import VersoManual

import LF.Preface
import LF.Basics
import LF.Induction
import LF.UsingLean
import LF.Lists
import LF.Poly
import LF.Tactics
import LF.Logic
import LF.IndProp
import LF.ProofObjects
import LF.Automation
import LF.Typeclasses
import LF.Postscript
import License

open Verso Genre Manual

-- The title page of the Korean edition, then the chapters as upstream, then the
-- license page (`_sfl/License.lean`) last.  To add a chapter: `import LF.XXX`
-- above and a matching `{include LF.XXX}` line below in book order, before
-- `{include License}`.  (The `#doc` body has no comment syntax, so don't put
-- comments after the includes.)
#doc (Manual) "논리적 기초" =>
%%%
authors := ["Mike Hicks", "Benjamin C. Pierce", "One An", "Roger Burtonpatel", "Jonathan Chan", "Harry Goldstein", "Niklas Halonen", "Chris Henson", "Kihong Heo", "Yipeng Liu", "Daniel Sainati"]
tag := "lf"
%%%

소프트웨어 기초 Lean 판 · 1권

Software Foundations in Lean, Volume 1: Logical Foundations

함께한 이들: Luisa Cicolini, Michael Clarkson, Robert Joseph, Sati, Shriya Thakur

원문 판: 0.1.0 ([sf-in-lean](https://github.com/plclub/sf-in-lean) 커밋 `a911f31`, 2026-12-14), Lean 4.34.0

이 책은 원문을 AI(Claude)가 기계 번역한 비공식 한국어판입니다. Lean 코드는 원문 그대로이며, 번역 오류가 있을 수 있으니 의심스러운 곳은 원문과 대조해 주세요. 원저자들이 검토하거나 승인한 번역이 아닙니다.

원문은 [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0)으로 배포되며, 이 번역본도 원문과 같은 Apache License 2.0으로 배포됩니다. 이 책의 파일들은 원문의 파일을 고친 것입니다. 본문을 한국어로 옮기고, 이 표제지와 라이선스 장을 더하고, 한국어판 빌드에 맞게 책을 만드는 코드를 고쳤습니다. 라이선스 전문과 원문의 `NOTICE`에 든 저작권 고지는 이 책 끝의 {ref "License"}[라이선스] 장에 있습니다.

{include LF.Preface}
{include LF.Basics}
{include LF.Induction}
{include LF.UsingLean}
{include LF.Lists}
{include LF.Poly}
{include LF.Tactics}
{include LF.Logic}
{include LF.IndProp}
{include LF.ProofObjects}
{include LF.Automation}
{include LF.Typeclasses}
{include LF.Postscript}
{include License}
