import SFLMeta

open Verso.Genre Manual
open SFLMeta

/-!
Single shared source for the Credits section that appears in the
front matter of every volume.  Each volume's Preface includes it with
`{include 2 Credits}`, so edits here propagate to all volumes.
-/

#doc (Manual) "만든 사람들" =>

*총괄:* Mike Hicks와 Benjamin C. Pierce가 SF-in-Lean 프로젝트를 이끌고 있습니다.

*저자:* _Software Foundations_의 Lean판은 Mike Hicks, Benjamin C. Pierce, One An, Roger Burtonpatel, Jonathan Chan, Harry Goldstein, Niklas Halonen, Chris Henson, Kihong Heo, Yipeng Liu, 그리고 Daniel Sainati가 만들었습니다.

*... 기여해 주신 분들:* Luisa Cicolini, Michael Clarkson, Robert Joseph, Sati, 그리고 Shriya Thakur

*... 감사의 말씀:* Lean의 Verso 문서 작성 시스템의 복잡한 세부 사항을 이해하도록 도와주신 David Thrane Christiansen께 감사드립니다.

*Rocq판 SF:* _Software Foundations in Lean_의 처음 세 권(_Logical Foundations in Lean_, _Type Systems in Lean_, _Hoare Logic in Lean_)은 원래의 Rocq판 _Software Foundations_ 시리즈 가운데 _Logical Foundations_ 권과 _Programming Language Foundations_ 권을 바탕으로 만들었습니다. 원래의 시리즈는 2008년부터 2026년까지 Benjamin C. Pierce가 이끄는 저자 및 기여자 팀이 개발했습니다.

원래의 _Logical Foundations_는 Benjamin C. Pierce, Arthur Azevedo de Amorim, Chris Casinghino, Marco Gaboardi, Michael Greenberg, Cătălin Hriţcu, Vilhelm Sjöberg, 그리고 Brent Yorgey가 썼고, Loris D'Antoni, Andrew W. Appel, Arthur Charguéraud, Michael Clarkson, Anthony Cowley, Jeffrey Foster, Dmitri Garbuzov, Olek Gierczak, Michael Hicks, Ranjit Jhala, Ori Lahav, Yishuai Li, Greg Morrisett, Jennifer Paykin, Mukund Raghothaman, Chung-chieh Shan, Leonid Spesivtsev, Caleb Stanford, Andrew Tolmach, Philip Wadler, Stephanie Weirich, Li-Yao Xia, 그리고 Steve Zdancewic이 기여했습니다.

원래의 _Programming Language Foundations_는 Benjamin C. Pierce, Arthur Azevedo de Amorim, Chris Casinghino, Marco Gaboardi, Michael Greenberg, Cătălin Hriţcu, Vilhelm Sjöberg, Andrew Tolmach, 그리고 Brent Yorgey가 썼고, Loris D'Antoni, Andrew W. Appel, Arthur Chargueraud, Michael Clarkson, Anthony Cowley, Jeffrey Foster, Dmitri Garbuzov, Michael Hicks, Ranjit Jhala, Ori Lahav, Yishuai Li, Greg Morrisett, Jennifer Paykin, Mukund Raghothaman, Chung-Chieh Shan, Leonid Spesivtsev, Caleb Stanford, Philip Wadler, Stephanie Weirich, Li-Yao Xia, 그리고 Steve Zdancewic이 기여했습니다.

*연구비 지원:* 원래의 _Software Foundations_ 시리즈의 개발은 부분적으로 미국 국립과학재단(National Science Foundation)의 NSF Expeditions 연구비 1521523, _The Science of Deep Specification_의 지원을 받았습니다.

:::dev "Benjamin Pierce (bcpierce00)"
Other funding should be acknowledged here...
:::
