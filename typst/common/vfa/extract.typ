// Extract: Coq 프로그램을 OCaml에서 실행하기: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/vfa/extract.typ, lean/<권>/extract.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let extract(id, t, part) = [
= #t("장 제목")[Extract: Coq 프로그램을 OCaml에서 실행하기]
#id("Extract")

#part("Extract 1")

#part("Extract 2")

#part("Extract 3")

#part("Extract 4")

#part("ins")

#part("Extract 5")

#part("Extract 6")

#part("Extract 7")

#part("Extract 8")

#part("Extract 9")

#part("Extract 10")

#part("Extract 11")

#part("Extract 12")

#part("insZ")

#part("Extract 13")

#part("Extract 14")

#part("Extract 15")

#part("Extract 16")

#part("Extract 17")

#part("int")

#part("Extract 18")

#part("Abs")

#part("Extract 19")

#part("ltb")

#part("Extract 20")

#part("Extract 21")

#part("ocaml_plus")

#part("Extract 22")

#part("Extract 23")

#part("Extract 24")

#part("Extract 25")

#link(id("Perm"))[Perm]에서는 불리언 연산자가 명제에 반영된다는 것을 보여 주는 정리를 여러 개 증명했습니다. 아래에서는 #t[`int`][와] #t[`Z`]의 비교에 대해 같은 일을 합니다.

#part("int_ltb_reflect")

#part("Extract 26")

#part("bdestruct_guard")

#part("Extract 27")

#part("Extract 28")

#part("ins_int")

#part("Extract 29")

#part("sorted")

#part("연습문제 sort_int_correct")[
#part("Extract 30")

#part("sort_int_correct")
]

#part("Extract 31")

#t[`int`] 키를 쓰는 BST를 다시 구현할 수 있습니다.

#part("key")

#part("연습문제 lookup_insert_eq")[
#part("lookup_insert_eq")
]

#part("연습문제 lookup_insert_neq")[
#part("lookup_insert_neq")
]

#part("연습문제 int_elements")[
#part("Extract 32")
]

#part("Extract 33")

#part("Extract 34")

== 성능 테스트
#id("성능 테스트")

#part("성능 테스트 1")

#part("성능 테스트 2")

#part("성능 테스트 3")

#part("성능 테스트 4")

#part("성능 테스트 5")

#part("성능 테스트 6")

#part("성능 테스트 7")

#part("성능 테스트 8")

같은 컴퓨터에서는 다음과 같이 출력됩니다.

#part("성능 테스트 9")

물론 연속된 정수에서 성능이 이렇게 훨씬 나쁜 이유는 그런 작업 부하에서 BST가 최악의 경우 성능, 즉 로그 시간이 아닌 선형 시간을 보이기 때문입니다. 로그 시간을 달성하려면 균형 잡힌 탐색 트리가 필요합니다. #part("링크 vfa-Redblack")[Redblack]에서 그것을 다룹니다.

#part("성능 테스트 10")
]
