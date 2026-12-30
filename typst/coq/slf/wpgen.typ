// WPgen: 최약 사전 조건 생성기: 이 판의 몫. 본문은 /common/slf/wpgen.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/slf/wpgen.typ": wpgen
#show: chapter
#let linked = link-table(read("wpgen.links.tsv"))

#let ids = (
  "WPgen": <slf-WPgen>,
  "첫 번째 훑어보기": <slf-WPgen-lab307>,
  "wpgen의 기본 구조": <slf-WPgen-lab308>,
  "1단계: 항에 대한 재귀 함수로서의 wpgen": <slf-WPgen-lab309>,
  "2단계: 항에 대해 먼저 매칭하도록 다시 쓴 wpgen": <slf-WPgen-lab310>,
  "3단계: 보조 정의로 다시 쓴 wpgen": <slf-WPgen-lab311>,
  "4단계: 구조 규칙 지원을 덧붙인 wpgen": <slf-WPgen-lab312>,
  "더 자세히": <slf-WPgen-lab313>,
  "항 구성자별 wpgen의 정의": <slf-WPgen-lab314>,
  "값에 대한 wpgen의 정의": <slf-WPgen-lab315>,
  "함수에 대한 wpgen의 정의": <slf-WPgen-lab316>,
  "순차에 대한 wpgen의 정의": <slf-WPgen-lab317>,
  "let 바인딩에 대한 wpgen의 정의": <slf-WPgen-lab318>,
  "변수에 대한 wpgen의 정의": <slf-WPgen-lab319>,
  "함수 적용에 대한 wpgen의 정의": <slf-WPgen-lab320>,
  "조건문에 대한 wpgen의 정의": <slf-WPgen-lab321>,
  "지금까지의 정의 요약": <slf-WPgen-lab322>,
  "wpgen으로 계산하기": <slf-WPgen-lab323>,
  "문맥": <slf-WPgen-lab324>,
  "let 바인딩의 경우": <slf-WPgen-lab325>,
  "변수의 경우": <slf-WPgen-lab326>,
  "적용의 경우": <slf-WPgen-lab327>,
  "함수 정의의 경우": <slf-WPgen-lab328>,
  "wpgen: 드디어 실행 가능한 함수": <slf-WPgen-lab329>,
  "구체적인 프로그램에 대해 wpgen 실행하기": <slf-WPgen-lab330>,
  "wpgen의 귀결 성질과 프레임 성질": <slf-WPgen-lab331>,
  "wpgen 출력의 가독성 높이기": <slf-WPgen-lab334>,
  "가독성 1단계: 함수를 분기 안으로 옮기기": <slf-WPgen-lab335>,
  "순차의 경우에 대한 가독성 2단계와 3단계": <slf-WPgen-lab336>,
  "가독성 2단계: 다른 구문에 대한 보조 정의": <slf-WPgen-lab337>,
  "가독성 3단계: 보조 정의를 위한 표기법": <slf-WPgen-lab338>,
  "표기법을 사용한 wpgen 시연": <slf-WPgen-lab339>,
  "구조 규칙을 처리하도록 wpgen 확장하기": <slf-WPgen-lab340>,
  "wpgen의 정의에 mkstruct 도입하기": <slf-WPgen-lab341>,
  "mkstruct의 성질": <slf-WPgen-lab342>,
  "mkstruct의 실현": <slf-WPgen-lab343>,
  "mkstruct를 사용한 wpgen의 정의": <slf-WPgen-lab344>,
  "x-택틱의 구현": <slf-WPgen-lab345>,
  "x-택틱 구현을 위한 x-보조정리": <slf-WPgen-lab346>,
  "x-보조정리를 사용한 증명 예제": <slf-WPgen-lab347>,
  "x-택틱의 정의": <slf-WPgen-lab349>,
  "xapp의 후처리 개선": <slf-WPgen-lab351>,
  "xapp 택틱을 위한 명세 보조정리 데이터베이스": <slf-WPgen-lab352>,
  "x-택틱을 사용한 검증 시연": <slf-WPgen-lab353>,
  "지역 함수에 대한 추론": <slf-WPgen-lab354>,
  "1. 인라인을 통한 지역 함수 추론": <slf-WPgen-lab355>,
  "2. 모듈화된 지역 함수 추론": <slf-WPgen-lab356>,
  "3. 지역 함수에 대한 연습문제": <slf-WPgen-lab357>,
  "증명 구조와 증명 자동화": <slf-WPgen-lab360>,
  "선택 사항": <slf-WPgen-lab361>,
  "추가 택틱 xconseq과 xframe": <slf-WPgen-lab362>,
  "지역 함수 안에서 재귀적으로 wpgen 평가하기": <slf-WPgen-lab365>,
  "1. wpgen이 지역 함수 안으로 재귀해야 하는 동기": <slf-WPgen-lab366>,
  "2. 지역 함수 안으로 재귀하는 wpgen의 새 정의": <slf-WPgen-lab367>,
  "3. 재귀 함수의 처리": <slf-WPgen-lab369>,
  "4. 지역 함수 처리를 포함한 wpgen의 최종 정의": <slf-WPgen-lab370>,
  "5. 함수에 대한 추론을 위한 택틱": <slf-WPgen-lab371>,
  "6. 새 wpgen으로 다시 살펴보는 예제": <slf-WPgen-lab372>,
  "7. 지역 재귀 함수에 대한 연습문제": <slf-WPgen-lab373>,
  "역사적 배경": <slf-WPgen-lab375>,
  "Basic": <slf-Basic>,
  "Repr": <slf-Repr>,
  "Rules": <slf-Rules>,
  "WPsem": <slf-WPsem>,
  "slf-Bib-Hennessy-and_Milner_1985": <slf-Bib-Hennessy-and_Milner_1985>,
  "slf-Bib-Honda_2c_-Berger_2c__and_Yoshida_2006": <slf-Bib-Honda_2c_-Berger_2c__and_Yoshida_2006>,
  "slf-Bib-Chargu_e9_raud-2010": <slf-Bib-Chargu_e9_raud-2010>,
)

#let parts = (
  // WPgen
  "WPgen 1": linked(1)[```coq
Set Implicit Arguments.
From SLF Require Import WPsem.

Implicit Types f : var.
Implicit Types b : bool.
Implicit Types v : val.
Implicit Types h : heap.
Implicit Types P : Prop.
Implicit Types H : hprop.
Implicit Types Q : val→hprop.
```],
  // 첫 번째 훑어보기
  "첫 번째 훑어보기 1": ```coq
wp t₁ (fun r ⇒ wp t₂ Q) ==> wp (trm_seq t₁ t₂) Q
```,
  // wpgen의 기본 구조
  "wpgen": ```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  | trm_val v ⇒ Q v
  | trm_var x ⇒ \[False]
  | trm_app v₁ v₂ ⇒ \∃ H, H \* \[triple t H Q]
  | trm_let x t₁ t₂ ⇒ wpgen t₁ (fun v ⇒ wpgen (subst x v t₂) Q)
  ...
  end.
```,
  // 1단계: 항에 대한 재귀 함수로서의 wpgen
  "1단계: 항에 대한 재귀 함수로서의 wpgen 1": [
첫 번째 단계에서는 정의가 구조적으로 재귀하도록 수정합니다. 실제로 위의 정의에서 재귀 호출 `wpgen` `(subst` `x` `v` `t₂)`는 `trm_let` `x` `t₁` `t₂`의 진부분항에 대해 이루어지지 않으므로, Rocq는 이 정의를 지금 모습 그대로는 거부합니다.
],
  "1단계: 항에 대한 재귀 함수로서의 wpgen 2": ```coq
Fixpoint wpgen (E:ctx) (t:trm) (Q:val→hprop) : hprop :=
  match t with
  | trm_val v ⇒ Q v
  | trm_var x ⇒
       match lookup x E with
       | Some v ⇒ Q v
       | None ⇒ \[False]
       end
  | trm_app v₁ v₂ ⇒ \∃ H, H \* \[triple (isubst E t) H Q]
  | trm_let x t₁ t₂ ⇒ wpgen E t₁ (fun v ⇒ wpgen ((x,v)::E) t₂ Q)
  ...
  end.
```,
  // 2단계: 항에 대해 먼저 매칭하도록 다시 쓴 wpgen
  "2단계: 항에 대해 먼저 매칭하도록 다시 쓴 wpgen 1": ```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  match t with
  | trm_val v ⇒  fun (Q:val→hprop) ⇒ Q v
  | trm_var x ⇒  fun (Q:val→hprop) ⇒
       match lookup x E with
       | Some v ⇒ Q v
       | None ⇒ \[False]
       end
  | trm_app t₁ t₂ ⇒ fun (Q:val→hprop) ⇒
                        \∃ H, H \* \[triple (isubst E t) H Q]
  | trm_let x t₁ t₂ ⇒ fun (Q:val→hprop) ⇒
                          wpgen E t₁ (fun v ⇒ wpgen ((x,v)::E) t₂ Q)
  ...
  end.
```,
  // 3단계: 보조 정의로 다시 쓴 wpgen
  "3단계: 보조 정의로 다시 쓴 wpgen 1": ```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  match t with
  | trm_val v ⇒ wpgen_val v
  | trm_var x ⇒ wpgen_var E x
  | trm_app t₁ t₂ ⇒ wpgen_app (isubst E t)
  | trm_let x t₁ t₂ ⇒ wpgen_let (wpgen E t₁) (fun v ⇒ wpgen ((x,v)::E) t₂)
  ...
  end.
```,
  "3단계: 보조 정의로 다시 쓴 wpgen 2": [
`wpgen`을 위해 도입한 각 보조 정의에는 `wpgen`의 출력을 보기 좋게 표시해 주는 전용 표기법이 딸려 있습니다. 예를 들어 표기법 `Let'` `v` `:=` `F₁` `in` `F₂`는 `wpgen_let` `F₁` `(fun` `v` `⇒` `F₂)`를 나타냅니다. 이 표기법 덕분에, `trm` 타입의 Rocq 식인 소스 항 `Let` `x` `:=` `t₁` `in` `t₂`에 대해 `wpgen`을 계산한 결과는 `Let'` `x` `:=` `F₁` `in` `F₂`로 표시되는 `formula` 타입의 Rocq 식이 됩니다.
],
  // 4단계: 구조 규칙 지원을 덧붙인 wpgen
  "4단계: 구조 규칙 지원을 덧붙인 wpgen 1": ```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  mkstruct (match t with
            | trm_val v ⇒ ...
            | ...
            end).
```,
  // 더 자세히
  // 항 구성자별 wpgen의 정의
  "항 구성자별 wpgen의 정의 1": ```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  | trm_val v ⇒ ..
  | trm_seq t₁ t₂ ⇒ ..
  | trm_let x t₁ t₂ ⇒ ..
  | trm_var x ⇒ ..
  | trm_app t₁ t₂ ⇒ ..
  | trm_fun x t₁ ⇒ ..
  | trm_fix f x t₁ ⇒ ..
  | trm_if v₀ t₁ t₂ ⇒ ..
  end.
```,
  "항 구성자별 wpgen의 정의 2": ```coq
wpgen t Q ==> wp t Q
```,
  // 값에 대한 wpgen의 정의
  "wp_val": linked(2)[```coq
Parameter wp_val : ∀ v Q,
  Q v ==> wp (trm_val v) Q.
```],
  "값에 대한 wpgen의 정의 1": ```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  | trm_val v ⇒ Q v
  ...
```,
  // 함수에 대한 wpgen의 정의
  "wp_fun": linked(3)[```coq
Parameter wp_fun : ∀ x t₁ Q,
  Q (val_fun x t₁) ==> wp (trm_fun x t₁) Q.
```],
  "함수에 대한 wpgen의 정의 1": ```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  ...
  | trm_fun x t₁   ⇒ Q (val_fun x t₁)
  | trm_fix f x t₁ ⇒ Q (val_fix f x t₁)
  ...
```,
  // 순차에 대한 wpgen의 정의
  "wp_seq": linked(4)[```coq
Parameter wp_seq : ∀ t₁ t₂ Q,
  wp t₁ (fun v ⇒ wp t₂ Q) ==> wp (trm_seq t₁ t₂) Q.
```],
  "순차에 대한 wpgen의 정의 1": ```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  ...
  | trm_seq t₁ t₂ ⇒ wpgen t₁ (fun v ⇒ wpgen t₂ Q)
  ...
```,
  // let 바인딩에 대한 wpgen의 정의
  "wp_let": linked(5)[```coq
Parameter wp_let : ∀ x t₁ t₂ Q,
  wp t₁ (fun v ⇒ wp (subst x v t₂) Q) ==> wp (trm_let x t₁ t₂) Q.
```],
  "let 바인딩에 대한 wpgen의 정의 1": ```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  ...
  | trm_let x t₁ t₂ ⇒ wpgen t₁ (fun v ⇒ wpgen (subst x v t₂) Q)
  ...
```,
  // 변수에 대한 wpgen의 정의
  "변수에 대한 wpgen의 정의 1": ```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  ...
  | trm_var x ⇒ \[False]
  ...
```,
  "wp_var": linked(6)[```coq
Lemma wp_var : ∀ x Q,
  \[False] ==> wp (trm_var x) Q.
Proof using. intros. intros h Hh. destruct (hpure_inv Hh). false. Qed.

Lemma triple_var : ∀ x H Q,
  False →
  triple (trm_var x) H Q.
Proof using. intros. false. Qed.

Lemma triple_var' : ∀ x Q,
  triple (trm_var x) \[False] Q.
Proof using. intros. rewrite <- wp_equiv. applys wp_var. Qed.
```],
  // 함수 적용에 대한 wpgen의 정의
  "함수 적용에 대한 wpgen의 정의 1": ```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  ...
  | trm_app t₁ t₂ ⇒ ∃ H, H \* \[triple t H Q]
  ...
```,
  "함수 적용에 대한 wpgen의 정의 2": ```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  ...
  | trm_app t₁ t₂ ⇒ wp t Q
  ...
```,
  // 조건문에 대한 wpgen의 정의
  "wp_if": linked(7)[```coq
Parameter wp_if : ∀ (b:bool) t₁ t₂ Q,
  (if b then (wp t₁ Q) else (wp t₂ Q)) ==> wp (trm_if (val_bool b) t₁ t₂) Q.
```],
  "조건문에 대한 wpgen의 정의 1": ```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  ...
  | trm_if t₀ t₁ t₂ ⇒
      \∃ (b:bool), \[t₀ = trm_val (val_bool b)]
        \* (if b then (wpgen t₁) Q else (wpgen t₂) Q)
  ...
```,
  // 지금까지의 정의 요약
  "지금까지의 정의 요약 1": ```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  | trm_val v ⇒ Q v
  | trm_fun x t₁ ⇒ Q (val_fun x t)
  | trm_fix f x t₁ ⇒ Q (val_fix f x t)
  | trm_seq t₁ t₂ ⇒ wpgen t₁ (fun v ⇒ wpgen t₂ Q)
  | trm_let x t₁ t₂ ⇒ wpgen t₁ (fun v ⇒ wpgen (subst x v t₂) Q)
  | trm_var x ⇒ \[False]
  | trm_app t₁ t₂ ⇒ ∃ H, H \* \[triple t H Q]
  | trm_if t₀ t₁ t₂ ⇒
      \∃ (b:bool), \[t₀ = trm_val (val_bool b)]
        \* (if b then (wpgen t₁) Q else (wpgen t₂) Q)
  end.
```,
  "지금까지의 정의 요약 2": [
앞에서 지적했듯이, 이 정의는 재귀 호출 `wpgen` `(subst` `x` `v` `t₂)` `Q` 때문에 구조적으로 재귀하지 않으므로 Rocq가 받아들이지 않습니다. 다음 단계에서는 이 문제를 해결합니다.
],
  // wpgen으로 계산하기
  // 문맥
  "ctx": linked(8)[```coq
Definition ctx : Type := list (var * val).
```],
  "lookup": linked(9)[```coq
Fixpoint lookup (x:var) (E:ctx) : option val :=
  match E with
  | nil ⇒ None
  | (y,v)::E₁ ⇒ if var_eq x y
                   then Some v
                   else lookup x E₁
  end.
```],
  "rem": linked(10)[```coq
Fixpoint rem (x:var) (E:ctx) : ctx :=
  match E with
  | nil ⇒ nil
  | (y,v)::E₁ ⇒
      let E₁' := rem x E₁ in
      if var_eq x y then E₁' else (y,v)::E₁'
  end.
```],
  "isubst": linked(11)[```coq
Fixpoint isubst (E:ctx) (t:trm) : trm :=
  match t with
  | trm_val v ⇒
       v
  | trm_var x ⇒
       match lookup x E with
       | None ⇒ t
       | Some v ⇒ v
       end
  | trm_fun x t₁ ⇒
       trm_fun x (isubst (rem x E) t₁)
  | trm_fix f x t₁ ⇒
       trm_fix f x (isubst (rem x (rem f E)) t₁)
  | trm_app t₁ t₂ ⇒
       trm_app (isubst E t₁) (isubst E t₂)
  | trm_seq t₁ t₂ ⇒
       trm_seq (isubst E t₁) (isubst E t₂)
  | trm_let x t₁ t₂ ⇒
       trm_let x (isubst E t₁) (isubst (rem x E) t₂)
  | trm_if t₀ t₁ t₂ ⇒
       trm_if (isubst E t₀) (isubst E t₁) (isubst E t₂)
  end.
```],
  // let 바인딩의 경우
  "let 바인딩의 경우 1": ```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  mkstruct (match t with
    ...
    | trm_let x t₁ t₂ ⇒ fun Q ⇒
         (wpgen E t₁) (fun v ⇒ wpgen ((x,v)::E) t₂)
    ...
    ) end.
```,
  // 변수의 경우
  "변수의 경우 1": ```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  mkstruct (match t with
    ...
    | trm_var x ⇒ fun Q ⇒
         match lookup x E with
         | Some v ⇒ Q v
         | None ⇒ \[False]
         end
    ...
    ) end.
```,
  // 적용의 경우
  "적용의 경우 1": ```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
   match t with
   ..
   | trm_app t₁ t₂ ⇒ fun Q ⇒ ∃ H, H \* \[triple t H Q]
```,
  "적용의 경우 2": ```coq
Fixpoint wpgen (t:trm) : formula :=
  mkstruct (match t with
    ...
    | trm_app v₁ v₂ ⇒ fun Q ⇒ ∃ H, H \* \[triple (isubst E t) H Q]
    ..
```,
  // 함수 정의의 경우
  "함수 정의의 경우 1": ```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  mkstruct (match t with
    ...
    | trm_fun x t₁ ⇒ fun Q ⇒ Q (val_fun x (isubst (rem x E) t₁))
    | trm_fix f x t₁ ⇒ fun Q ⇒ Q (val_fix f x (isubst (rem x (rem f E)) t₁))
    ...
    ) end.
```,
  // wpgen: 드디어 실행 가능한 함수
  "wpgen: 드디어 실행 가능한 함수 1": linked(12)[```coq
Module WpgenExec1.
```],
  "wpgen: 드디어 실행 가능한 함수 2": linked(13)[```coq
Fixpoint wpgen (E:ctx) (t:trm) (Q:val→hprop) : hprop :=
  match t with
  | trm_val v ⇒ Q v
  | trm_fun x t₁ ⇒ Q (val_fun x (isubst (rem x E) t₁))
  | trm_fix f x t₁ ⇒ Q (val_fix f x (isubst (rem x (rem f E)) t₁))
  | trm_seq t₁ t₂ ⇒ wpgen E t₁ (fun v ⇒ wpgen E t₂ Q)
  | trm_let x t₁ t₂ ⇒ wpgen E t₁ (fun v ⇒ wpgen ((x,v)::E) t₂ Q)
  | trm_var x ⇒
       match lookup x E with
       | Some v ⇒ Q v
       | None ⇒ \[False]
       end
  | trm_app v₁ v₂ ⇒ \∃ H, H \* \[triple (isubst E t) H Q]
  | trm_if t₀ t₁ t₂ ⇒
      \∃ (b:bool), \[t₀ = trm_val (val_bool b)]
        \* (if b then (wpgen E t₁) Q else (wpgen E t₂) Q)
  end.
```],
  "wpgen_sound": linked(14)[```coq
Parameter wpgen_sound : ∀ E t Q,
   wpgen E t Q ==> wp (isubst E t) Q.
```],
  "triple_app_fun": linked(15)[```coq
Parameter triple_app_fun : ∀ x v₁ v₂ t₁ H Q,
  v₁ = val_fun x t₁ →
  triple (subst x v₂ t₁) H Q →
  triple (trm_app v₁ v₂) H Q.
```],
  "triple_app_fun_from_wpgen": linked(16)[```coq
Parameter triple_app_fun_from_wpgen : ∀ v₁ v₂ x t₁ H Q,
  v₁ = val_fun x t₁ →
  H ==> wpgen ((x,v₂)::nil) t₁ Q →
  triple (trm_app v₁ v₂) H Q.
```],
  // 구체적인 프로그램에 대해 wpgen 실행하기
  "구체적인 프로그램에 대해 wpgen 실행하기 1": linked(17)[```coq
Import ExamplePrograms.
```],
  "triple_incr": linked(18)[```coq
Lemma triple_incr : ∀ (p:loc) (n:int),
  triple (trm_app incr p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+1)).
Proof using.
  intros. applys triple_app_fun_from_wpgen. { reflexivity. }
  simpl. (* 여기서 목표를 읽어 보세요... *)
Abort.
```],
  // wpgen의 귀결 성질과 프레임 성질
  "연습문제 wpgen_conseq": body => [
===== 연습문제: 별 3개, 표준, 특히 유용 (wpgen\_conseq) <slf-WPgen-lab332>

#body
],
  "wpgen의 귀결 성질과 프레임 성질 1": [
`wpgen` `E` `t`가 `wp` `t`와 같은 귀결 규칙을 만족함을 증명하세요. 진술은 #link(<slf-WPsem>)[WPsem]의 `wp_conseq`을 그대로 옮겨 온 것입니다. 힌트: 증명을 `intros` `t.` `induction` `t.`로 시작하세요.
],
  "wpgen_conseq": linked(19)[```coq
Lemma wpgen_conseq : ∀ t E Q₁ Q₂,
  Q₁ ===> Q₂ →
  wpgen E t Q₁ ==> wpgen E t Q₂.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 wpgen_frame": body => [
===== 연습문제: 별 4개, 표준, 특히 유용 (wpgen\_frame) <slf-WPgen-lab333>

#body
],
  "wpgen_frame": linked(20)[```coq
Lemma wpgen_frame : ∀ t E H Q,
  (wpgen E t Q) \* H ==> wpgen E t (Q \*+ H).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "wpgen의 귀결 성질과 프레임 성질 2": linked(21)[```coq
End WpgenExec1.
```],
  // wpgen 출력의 가독성 높이기
  "wpgen 출력의 가독성 높이기 1": [
- 첫째, `fun` `(Q:val→hprop)` `⇒`가 `match` `t` `with`를 감싸는 대신 그 분기들 안에 나타나도록 `wpgen`의 표현을 바꿉니다.
- 둘째, `match` `t` `with`의 분기마다 보조 정의를 하나씩 도입합니다.
- 셋째, 이 보조 정의마다 Notation을 하나씩 도입합니다.
],
  // 가독성 1단계: 함수를 분기 안으로 옮기기
  "가독성 1단계: 함수를 분기 안으로 옮기기 1": ```coq
Fixpoint wpgen (E:ctx) (t:trm) (Q:val→hprop) : hprop :=
  match t with
  | trm_val v     ⇒  Q v
  | trm_fun x t₁  ⇒  Q (val_fun x (isubst (rem x E) t₁))
  ...
  end.
```,
  "가독성 1단계: 함수를 분기 안으로 옮기기 2": ```coq
Fixpoint wpgen (E:ctx) (t:trm) : (val→hprop)->hprop :=
  match t with
  | trm_val v     ⇒  fun (Q:val→hprop) ⇒ Q v
  | trm_fun x t₁  ⇒  fun (Q:val→hprop) ⇒ Q (val_fun x (isubst (rem x E) t₁))
  ...
  end.
```,
  "formula": linked(22)[```coq
Definition formula : Type := (val→hprop)->hprop.
```],
  // 순차의 경우에 대한 가독성 2단계와 3단계
  "순차의 경우에 대한 가독성 2단계와 3단계 1": ```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  match t with
  ...
  | trm_seq t₁ t₂ ⇒  fun Q ⇒ (wpgen E t₁) (fun v ⇒ wpgen E t₂ Q)
  ...
  end.
```,
  "순차의 경우에 대한 가독성 2단계와 3단계 2": ```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  match t with
  ...
  | trm_seq t₁ t₂ ⇒  wpgen_seq (wpgen E t₁) (wpgen E t₂)
  ...
 end.
```,
  "wpgen_seq": linked(23)[```coq
Definition wpgen_seq (F₁ F₂:formula) : formula := fun Q ⇒
  F₁ (fun v ⇒ F₂ Q).
```],
  "순차의 경우에 대한 가독성 2단계와 3단계 3": linked(24)[```coq
Notation "'Seq' F₁ ; F₂" :=
  ((wpgen_seq F₁ F₂))
  (at level 68, right associativity,
   format "'[v' 'Seq'  '[' F₁ ']'  ';'  '/'  '[' F₂ ']' ']'").
```],
  "순차의 경우에 대한 가독성 2단계와 3단계 4": [
이 표기법 덕분에 순차 `t₁` `;` `t₂`의 `wpgen`은 `Seq` `F₁` `;` `F₂`로 표시됩니다. 여기서 `F₁`과 `F₂`는 각각 `t₁`과 `t₂`의 `wpgen`을 나타냅니다. 표기법 정의의 "format" 절은 오직 식의 보기 좋은 출력(pretty-printing)을 개선하기 위해 있는 것입니다. `'/'`는 줄바꿈을 권장한다는 뜻입니다. 대괄호는 블록의 경계를 정한다는 뜻입니다. 여는 대괄호 옆의 "v" 문자는 블록들을 세로로 정렬하도록 권장합니다. format 절의 공백 두 칸은 아무 간격도 두지 않는 것이 아니라 공백 한 칸을 출력해야 함을 나타냅니다.
],
  // 가독성 2단계: 다른 구문에 대한 보조 정의
  "wpgen_val": linked(25)[```coq
Definition wpgen_val (v:val) : formula := fun Q ⇒
  Q v.

Definition wpgen_let (F₁:formula) (F2of:val→formula) : formula := fun Q ⇒
  F₁ (fun v ⇒ F2of v Q).

Definition wpgen_if (t:trm) (F₁ F₂:formula) : formula := fun Q ⇒
  \∃ (b:bool), \[t = trm_val (val_bool b)] \* (if b then F₁ Q else F₂ Q).

Definition wpgen_fail : formula := fun Q ⇒
  \[False].

Definition wpgen_var (E:ctx) (x:var) : formula :=
  match lookup x E with
  | None ⇒ wpgen_fail
  | Some v ⇒ wpgen_val v
  end.

Definition wpgen_app (t:trm) : formula := fun Q ⇒
  \∃ H, H \* \[triple t H Q].
```],
  "가독성 2단계: 다른 구문에 대한 보조 정의 1": linked(26)[```coq
Module WpgenExec2.

Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  match t with
  | trm_val v ⇒ wpgen_val v
  | trm_var x ⇒ wpgen_var E x
  | trm_fun x t₁ ⇒ wpgen_val (val_fun x (isubst (rem x E) t₁))
  | trm_fix f x t₁ ⇒ wpgen_val (val_fix f x (isubst (rem x (rem f E)) t₁))
  | trm_app t₁ t₂ ⇒ wpgen_app (isubst E t)
  | trm_seq t₁ t₂ ⇒ wpgen_seq (wpgen E t₁) (wpgen E t₂)
  | trm_let x t₁ t₂ ⇒ wpgen_let (wpgen E t₁) (fun v ⇒ wpgen ((x,v)::E) t₂)
  | trm_if t₀ t₁ t₂ ⇒ wpgen_if (isubst E t₀) (wpgen E t₁) (wpgen E t₂)
  end.

End WpgenExec2.
```],
  // 가독성 3단계: 보조 정의를 위한 표기법
  "가독성 3단계: 보조 정의를 위한 표기법 1": [
순차에 대해 도입한 표기법을 다른 모든 항 구문으로 일반화합니다. 해당 표기법은 아래에 정의되어 있습니다. 고전적 조건문에 대한 TLC 표기법과 충돌하지 않도록 `If` 대신 `If_`로 씁니다.
],
  "가독성 3단계: 보조 정의를 위한 표기법 2": linked(27)[```coq
Declare Scope wpgen_scope.

Notation "'Val' v" :=
  ((wpgen_val v))
  (at level 69) : wpgen_scope.

Notation "'Let' x ':=' F₁ 'in' F₂" :=
  ((wpgen_let F₁ (fun x ⇒ F₂)))
  (at level 69, x name, right associativity,
  format "'[v' '[' 'Let'  x  ':='  F₁  'in' ']'  '/'  '[' F₂ ']' ']'")
  : wpgen_scope.

Notation "'If_' b 'Then' F₁ 'Else' F₂" :=
  ((wpgen_if b F₁ F₂))
  (at level 69) : wpgen_scope.

Notation "'Fail'" :=
  ((wpgen_fail))
  (at level 69) : wpgen_scope.
```],
  "가독성 3단계: 보조 정의를 위한 표기법 3": [
이에 더해, `t`가 적용을 나타낼 때 `wpgen` `t`의 결과를 위한 편리한 표기법을 도입합니다. (여기서는 인자가 하나 또는 두 개인 함수만 다룹니다. 파일 `LibSepReference.v`는 임의의 인자 개수에 대한 일반적인 정의를 제공합니다.)
],
  "가독성 3단계: 보조 정의를 위한 표기법 4": linked(28)[```coq
Notation "'App' f v₁ " :=
  ((wpgen_app (trm_app f v₁)))
  (at level 68, f, v₁ at level 0) : wpgen_scope.

Notation "'App' f v₁ v₂ " :=
  ((wpgen_app (trm_app (trm_app f v₁) v₂)))
  (at level 68, f, v₁, v₂ at level 0) : wpgen_scope.
```],
  // 표기법을 사용한 wpgen 시연
  "표기법을 사용한 wpgen 시연 1": linked(29)[```coq
Module WPgenWithNotation.
Import ExamplePrograms WpgenExec2.
Open Scope wpgen_scope.
```],
  "표기법을 사용한 wpgen 시연 2": linked(30)[```coq
Parameter triple_app_fun_from_wpgen : ∀ v₁ v₂ x t₁ H Q,
  v₁ = val_fun x t₁ →
  H ==> wpgen ((x,v₂)::nil) t₁ Q →
  triple (trm_app v₁ v₂) H Q.
```],
  "표기법을 사용한 wpgen 시연 3": linked(31)[```coq
Lemma triple_incr : ∀ (p:loc) (n:int),
  triple (trm_app incr p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+1)).
Proof using.
  intros. applys triple_app_fun_from_wpgen. { reflexivity. }
  simpl. (* 여기서 목표를 읽어 보세요... 목표는 H ==> F Q 꼴이며,
            F는 incr의 본문 코드와 어렴풋이 닮았습니다. *)
Abort.
```],
  "표기법을 사용한 wpgen 시연 4": [
공백, 알파 변환, 괄호 제거, 그리고 `Let`과 `If` 뒤의 따옴표 제거를 무시하면, 식 `F`는 다음과 같이 읽힙니다.
],
  "표기법을 사용한 wpgen 시연 5": ```coq
Let n := App val_get p in
Let m := App (val_add n) 1 in
App (val_set p) m
```,
  "표기법을 사용한 wpgen 시연 6": linked(32)[```coq
End WPgenWithNotation.
```],
  // 구조 규칙을 처리하도록 wpgen 확장하기
  // wpgen의 정의에 mkstruct 도입하기
  "wpgen의 정의에 mkstruct 도입하기 1": ```coq
Fixpoint wpgen (E:ctx) (t:trm) : (val→hprop)->hprop :=
  mkstruct (
    match t with
    | trm_val v ⇒ wpgen_val v
    ...
    end).
```,
  // mkstruct의 성질
  "mkstruct의 성질 1": linked(33)[```coq
Module MkstructProp.
```],
  "mkstruct": linked(34)[```coq
Parameter mkstruct : formula→formula.
```],
  "mkstruct_frame": linked(35)[```coq
Parameter mkstruct_frame : ∀ (F:formula) H Q,
  (mkstruct F Q) \* H ==> mkstruct F (Q \*+ H).

Parameter mkstruct_conseq : ∀ (F:formula) Q₁ Q₂,
  Q₁ ===> Q₂ →
  mkstruct F Q₁ ==> mkstruct F Q₂.
```],
  "mkstruct_erase": linked(36)[```coq
Parameter mkstruct_erase : ∀ (F:formula) Q,
  F Q ==> mkstruct F Q.
```],
  "mkstruct_monotone": linked(37)[```coq
Parameter mkstruct_monotone : ∀ F₁ F₂ Q,
  (∀ Q, F₁ Q ==> F₂ Q) →
  mkstruct F₁ Q ==> mkstruct F₂ Q.

End MkstructProp.
```],
  // mkstruct의 실현
  "mkstruct의 실현 1": linked(38)[```coq
Definition mkstruct (F:formula) : formula :=
  fun Q ⇒ \∃ Q₁, F Q₁ \* (Q₁ \−−∗ Q).
```],
  "mkstruct'": linked(39)[```coq
Definition mkstruct' (F:formula) : formula :=
  fun (Q:val→hprop) ⇒ \∃ Q₁ H, F Q₁ \* H \* \[Q₁ \*+ H ===> Q].
```],
  "mkstruct_conseq": linked(40)[```coq
Lemma mkstruct_frame : ∀ F H Q,
  (mkstruct F Q) \* H ==> mkstruct F (Q \*+ H).
Proof using. intros. unfold mkstruct. xpull. intros Q'. xsimpl*. Qed.

Lemma mkstruct_conseq : ∀ F Q₁ Q₂,
  Q₁ ===> Q₂ →
  mkstruct F Q₁ ==> mkstruct F Q₂.
Proof using. introv WQ. unfold mkstruct. xpull. intros Q'. xsimpl*. Qed.

Lemma mkstruct_erase : ∀ F Q,
  F Q ==> mkstruct F Q.
Proof using. intros. unfold mkstruct. xsimpl. Qed.

Lemma mkstruct_monotone : ∀ F₁ F₂ Q,
  (∀ Q, F₁ Q ==> F₂ Q) →
  mkstruct F₁ Q ==> mkstruct F₂ Q.
Proof using. introv WF. unfolds mkstruct. xpull. intros Q'. xchanges WF. Qed.
```],
  // mkstruct를 사용한 wpgen의 정의
  "mkstruct를 사용한 wpgen의 정의 1": linked(41)[```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  mkstruct (match t with
  | trm_val v ⇒ wpgen_val v
  | trm_var x ⇒ wpgen_var E x
  | trm_fun x t₁ ⇒ wpgen_val (val_fun x (isubst (rem x E) t₁))
  | trm_fix f x t₁ ⇒ wpgen_val (val_fix f x (isubst (rem x (rem f E)) t₁))
  | trm_app t₁ t₂ ⇒ wpgen_app (isubst E t)
  | trm_seq t₁ t₂ ⇒ wpgen_seq (wpgen E t₁) (wpgen E t₂)
  | trm_let x t₁ t₂ ⇒ wpgen_let (wpgen E t₁) (fun v ⇒ wpgen ((x,v)::E) t₂)
  | trm_if t₀ t₁ t₂ ⇒ wpgen_if (isubst E t₀) (wpgen E t₁) (wpgen E t₂)
  end).
```],
  "mkstruct를 사용한 wpgen의 정의 2": [
`wpgen`의 출력을 읽을 때 군더더기를 줄이기 위해, `mkstruct` `F`를 나타내는 가벼운 약칭을 도입하여 단순히 #raw("`F")로 표시되게 합니다.
],
  "mkstruct를 사용한 wpgen의 정의 3": linked(42)[```coq
Notation "` F" := (mkstruct F) (at level 10, format "` F") : wpgen_scope.
```],
  "mkstruct를 사용한 wpgen의 정의 4": linked(43)[```coq
Parameter triple_app_fun_from_wpgen : ∀ v₁ v₂ x t₁ H Q,
  v₁ = val_fun x t₁ →
  H ==> wpgen ((x,v₂)::nil) t₁ Q →
  triple (trm_app v₁ v₂) H Q.
```],
  // x-택틱의 구현
  // x-택틱 구현을 위한 x-보조정리
  "xstruct_lemma": linked(44)[```coq
Lemma xstruct_lemma : ∀ F H Q,
  H ==> F Q →
  H ==> mkstruct F Q.
Proof using. introv M. xchange M. applys mkstruct_erase. Qed.
```],
  "xval_lemma": linked(45)[```coq
Lemma xval_lemma : ∀ v H Q,
  H ==> Q v →
  H ==> wpgen_val v Q.
Proof using. introv M. applys M. Qed.
```],
  "xlet_lemma": linked(46)[```coq
Lemma xlet_lemma : ∀ H F₁ F2of Q,
  H ==> F₁ (fun v ⇒ F2of v Q) →
  H ==> wpgen_let F₁ F2of Q.
Proof using. introv M. xchange M. Qed.
```],
  "xseq_lemma": linked(47)[```coq
Lemma xseq_lemma : ∀ H F₁ F₂ Q,
  H ==> F₁ (fun v ⇒ F₂ Q) →
  H ==> wpgen_seq F₁ F₂ Q.
Proof using. introv M. xchange M. Qed.
```],
  "xapp_lemma": linked(48)[```coq
Lemma xapp_lemma : ∀ t Q₁ H₁ H₂ H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* H₂ →
  Q₁ \*+ H₂ ===> Q →
  H ==> wpgen_app t Q.
Proof using.
  introv M WH WQ. unfold wpgen_app. xsimpl. applys* triple_conseq_frame M.
Qed.
```],
  "xwp_lemma": linked(49)[```coq
Lemma xwp_lemma : ∀ v₁ v₂ x t₁ H Q,
  v₁ = val_fun x t₁ →
  H ==> wpgen ((x,v₂)::nil) t₁ Q →
  triple (trm_app v₁ v₂) H Q.
Proof using. introv M₁ M₂. applys* triple_app_fun_from_wpgen. Qed.
```],
  // x-보조정리를 사용한 증명 예제
  "x-보조정리를 사용한 증명 예제 1": linked(50)[```coq
Module ProofsWithXlemmas.
Import ExamplePrograms.
Open Scope wpgen_scope.

Lemma triple_incr : ∀ (p:loc) (n:int),
  triple (trm_app incr p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+1)).
Proof using.
  intros.
  applys xwp_lemma. { reflexivity. }
  (* 여기서 wpgen 함수가 계산됩니다. *)
  simpl.
  (* 각 노드가 mkstruct로 시작하는 모습을 눈여겨보세요.
     프로그램 변수가 모두 제거된 모습도 눈여겨보세요. *)
  applys xstruct_lemma.
  applys xlet_lemma.
  applys xstruct_lemma.
  applys xapp_lemma. { apply triple_get. } { xsimpl. }
  xpull; intros ? →.
  applys xstruct_lemma.
  applys xlet_lemma.
  applys xstruct_lemma.
  applys xapp_lemma. { apply triple_add. } { xsimpl. }
  xpull; intros ? →.
  applys xstruct_lemma.
  applys xapp_lemma. { apply triple_set. } { xsimpl. }
  xsimpl.
Qed.
```],
  "연습문제 triple_succ_using_incr_with_xlemmas": body => [
===== 연습문제: 별 2개, 표준, 특히 유용 (triple\_succ\_using\_incr\_with\_xlemmas) <slf-WPgen-lab348>

#body
],
  "triple_succ_using_incr_with_xlemmas": linked(51)[```coq
Lemma triple_succ_using_incr_with_xlemmas : ∀ (n:int),
  triple (trm_app succ_using_incr n)
    \[]
    (fun v ⇒ \[v = n+1]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "x-보조정리를 사용한 증명 예제 2": linked(52)[```coq
End ProofsWithXlemmas.
```],
  // x-택틱의 정의
  "x-택틱의 정의 1": linked(53)[```coq
Tactic Notation "xstruct" :=
  applys xstruct_lemma.
```],
  "x-택틱의 정의 2": linked(54)[```coq
Tactic Notation "xstruct_if_needed" :=
  try match goal with ⊢ ?H ==> mkstruct ?F ?Q ⇒ xstruct end.

Tactic Notation "xval" :=
  xstruct_if_needed; applys xval_lemma.

Tactic Notation "xlet" :=
  xstruct_if_needed; applys xlet_lemma.

Tactic Notation "xseq" :=
  xstruct_if_needed; applys xseq_lemma.
```],
  "x-택틱의 정의 3": linked(55)[```coq
Tactic Notation "xseq_xlet_if_needed" :=
  try match goal with ⊢ ?H ==> mkstruct ?F ?Q ⇒
  match F with
  | wpgen_seq ?F₁ ?F₂ ⇒ xseq
  | wpgen_let ?F₁ ?F2of ⇒ xlet
  end end.

Tactic Notation "xapp_nosubst" constr(E) :=
  xseq_xlet_if_needed; xstruct_if_needed;
  applys xapp_lemma E; [ xsimpl | xpull ].
```],
  "x-택틱의 정의 4": [
`xwp`는 `xwp_lemma`를 적용한 뒤 Rocq에게 `wpgen` 함수를 평가하도록 요청합니다. (기술적인 이유로, 아래 정의에서는 `wpgen_var`를 펼치도록 명시적으로 요청해야 합니다.)
],
  "x-택틱의 정의 5": linked(56)[```coq
Tactic Notation "xwp" :=
  intros; applys xwp_lemma;
  [ first [ reflexivity | eassumption ]
  | simpl; unfold wpgen_var; simpl ].
```],
  "x-택틱의 정의 6": linked(57)[```coq
Module ProofsWithXtactics.
Import ExamplePrograms.
Open Scope wpgen_scope.

Lemma triple_incr : ∀ (p:loc) (n:int),
  triple (trm_app incr p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+1)).
Proof using.
  xwp.
  xapp_nosubst triple_get. intros ? →.
  xapp_nosubst triple_add. intros ? →.
  xapp_nosubst triple_set.
  xsimpl.
Qed.
```],
  "연습문제 triple_succ_using_incr_with_xtactics": body => [
===== 연습문제: 별 2개, 표준, 특히 유용 (triple\_succ\_using\_incr\_with\_xtactics) <slf-WPgen-lab350>

#body
],
  "triple_succ_using_incr_with_xtactics": linked(58)[```coq
Lemma triple_succ_using_incr_with_xtactics : ∀ (n:int),
  triple (trm_app succ_using_incr n)
    \[]
    (fun v ⇒ \[v = n+1]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "x-택틱의 정의 7": linked(59)[```coq
End ProofsWithXtactics.
```],
  // xapp의 후처리 개선
  "xapp의 후처리 개선 1": [
위의 증명들에는 `intros` `?` `→` 패턴이나, 어떤 변수 `x`에 대한 `intros` `?` `x` `→` 패턴이 자주 나타납니다. 이 패턴은 보통 코드에서 호출하는 함수의 명세가 `fun` `v` `⇒` `\[v` `=` `..]` 꼴이나 `fun` `v` `⇒` `\[v` `=` `..]` `\*` `..` 꼴의 사후 조건을 가질 때마다 나타납니다. 이 패턴을 자동으로 처리하는 `xapp`이라는 택틱을 고안해 봅시다.
],
  "xapp의 후처리 개선 2": [
구현에 쓰인 패턴은 `xapp_nosubst` 호출이 만들어 내는 목표의 모양에 대해 매칭합니다. 이 패턴은 도입(intro)과 치환을 시도합니다. 이 Ltac 정의의 세부 사항까지 따라갈 필요는 없습니다.
],
  "xapp의 후처리 개선 3": linked(60)[```coq
Tactic Notation "xapp_try_subst" := (* 내부용으로만 사용 *)
  try match goal with
  | ⊢ ∀ (r:val), (r = _) → _ ⇒ intros ? →
  | ⊢ ∀ (r:val), ∀ x, (r = _) → _ ⇒
      let y := fresh x in intros ? y ->; revert y
  end.

Tactic Notation "xapp" constr(E) :=
  xapp_nosubst E; xapp_try_subst.
```],
  // xapp 택틱을 위한 명세 보조정리 데이터베이스
  "xapp 택틱을 위한 명세 보조정리 데이터베이스 1": [
`xapp_nosubst`나 `xapp`에 인자를 명시적으로 넘기는 것은 번거롭습니다. 이런 수고를 덜기 위해 명세 보조정리의 데이터베이스를 구성합니다. 이 데이터베이스를 사용하면 `xapp`이 관련 명세를 자동으로 찾아낼 수 있습니다. 실제 CFML 도구는 함수 이름을 명세 보조정리에 바인딩하는 제대로 된 조회 테이블을 사용합니다. 하지만 이 과정에서는 `eauto`의 표준 힌트에 기반한 더 단순한 메커니즘에 의존합니다. 이 설정에서는 아래에서 보듯이 `Hint` `Resolve` `...` `:` `triple` 명령으로 명세 보조정리를 등록할 수 있습니다.
],
  "xapp 택틱을 위한 명세 보조정리 데이터베이스 2": ```coq
#[global] Hint Resolve triple_get triple_set triple_ref
                       triple_free triple_add : triple.
```,
  "xapp 택틱을 위한 명세 보조정리 데이터베이스 3": [
인자가 없는 변형인 `xapp_subst`와 `xapp`은 관련 명세를 찾아오기 위해 `eauto` `with` `triple`을 호출하는 방식으로 구현됩니다.
],
  "xapp 택틱을 위한 명세 보조정리 데이터베이스 4": [
`triple` 데이터베이스를 활용하는 `xapp` 택틱의 한 가지 단점은, `eauto`가 풀 수 없는 전제가 들어 있는 명세는 자동으로 적용하지 못한다는 것입니다. 그런 명세를 활용하려면 `xapp` `E`를 사용해 명세를 명시적으로 넘겨야 합니다. 이 택틱은 `LibSepReference.v`에 정의되어 있습니다. 구현이 다소 기술적이므로 여기서는 설명하지 않습니다.
],
  "xapp 택틱을 위한 명세 보조정리 데이터베이스 5": linked(61)[```coq
Tactic Notation "xapp_nosubst" :=
  xseq_xlet_if_needed; xstruct_if_needed;
  applys xapp_lemma; [ solve [ eauto with triple ] | xsimpl | xpull ].

Tactic Notation "xapp" :=
  xapp_nosubst; xapp_try_subst.
```],
  // x-택틱을 사용한 검증 시연
  "x-택틱을 사용한 검증 시연 1": linked(62)[```coq
Module ProofsWithAdvancedXtactics.
Import ExamplePrograms.
Open Scope wpgen_scope.
```],
  "x-택틱을 사용한 검증 시연 2": linked(63)[```coq
Lemma triple_incr : ∀ (p:loc) (n:int),
  triple (trm_app incr p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+1)).
Proof using.
  xwp. xapp. xapp. xapp. xsimpl.
Qed.

#[global] Hint Resolve triple_incr : triple.
```],
  "x-택틱을 사용한 검증 시연 3": linked(64)[```coq
End ProofsWithAdvancedXtactics.
```],
  // 지역 함수에 대한 추론
  "지역 함수에 대한 추론 1": linked(65)[```coq
Module ExampleLocalFunWpgen.
Import DemoPrograms WpgenExec2.
Open Scope wpgen_scope.
```],
  "incrtwice": linked(66)[```coq
Definition incrtwice : val :=
  <{ fun 'p ⇒
       let 'f = (fun_ 'u ⇒ incr 'p) in
       'f ();
       'f () }>.
```],
  // 1. 인라인을 통한 지역 함수 추론
  "triple_incrtwice_using_xval": linked(67)[```coq
Lemma triple_incrtwice_using_xval : ∀ (p:loc) (n:int),
  triple (incrtwice p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+2)).
Proof using.
  xwp.
```],
  "1. 인라인을 통한 지역 함수 추론 1": ```coq
  xlet.
```,
  "1. 인라인을 통한 지역 함수 추론 2": ```coq
  xval.
```,
  "1. 인라인을 통한 지역 함수 추론 3": ```coq
Abort.
```,
  "xletval_lemma": linked(68)[```coq
Lemma xletval_lemma : ∀ H v₁ F2of Q,
  (∀ x, x = v₁ → H ==> F2of x Q) →
  H ==> wpgen_let (mkstruct (wpgen_val v₁)) F2of Q.
Proof using.
  introv M. applys xlet_lemma. apply xstruct_lemma.
  apply xval_lemma. applys* M.
Qed.

Tactic Notation "xletval" :=
  xstruct_if_needed; applys xletval_lemma.

Lemma triple_incrtwice_using_xletval : ∀ (p:loc) (n:int),
  triple (incrtwice p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+2)).
Proof using.
  xwp. xletval. intros f Hf.
```],
  "1. 인라인을 통한 지역 함수 추론 4": ```coq
  xseq.
```,
  "1. 인라인을 통한 지역 함수 추론 5": linked(69)[```coq
  xstruct. unfold wpgen_app. xsimpl.
```],
  "1. 인라인을 통한 지역 함수 추론 6": ```coq
   xwp.
```,
  "1. 인라인을 통한 지역 함수 추론 7": ```coq
  xapp.
```,
  "1. 인라인을 통한 지역 함수 추론 8": ```coq
Abort.
```,
  "xappfun_lemma": linked(70)[```coq
Lemma xappfun_lemma : ∀ t H Q,
  triple t H Q →
  H ==> wpgen_app t Q.
Proof using. introv M. unfold wpgen_app. xsimpl*. Qed.

Tactic Notation "xappfun" :=
  xseq_xlet_if_needed; xstruct_if_needed; applys xappfun_lemma; xwp.
```],
  "triple_incrtwice_using_xletva_and_xapp_fun": linked(71)[```coq
Lemma triple_incrtwice_using_xletva_and_xapp_fun : ∀ (p:loc) (n:int),
  triple (incrtwice p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+2)).
Proof using.
  xwp.
  xletval. intros f Hf. (* f의 정의에 대해 추론합니다. *)
  xappfun. (* f에 대한 첫 번째 호출에 대해 추론합니다. *)
  xapp. (* f에 대한 첫 번째 호출이 일으킨 incr 호출에 대해 추론합니다. *)
  xappfun. (* f에 대한 두 번째 호출에 대해 추론합니다. *)
  xapp. (* f에 대한 두 번째 호출이 일으킨 incr 호출에 대해 추론합니다. *)
  xsimpl. math. (* 증명을 마칩니다. *)
Qed.
```],
  // 2. 모듈화된 지역 함수 추론
  "triple_incrtwice_with_assert": linked(72)[```coq
Lemma triple_incrtwice_with_assert : ∀ (p:loc) (n:int),
  triple (incrtwice p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+2)).
Proof using.
```],
  "2. 모듈화된 지역 함수 추론 1": ```coq
  xwp. xletval. intros f Hf.
```,
  "2. 모듈화된 지역 함수 추론 2": linked(73)[```coq
  assert (Sf : ∀ (m:int),
    triple <{ f () }> (p ~~> m) (fun _ ⇒ p ~~> (m+1))). {
```],
  "2. 모듈화된 지역 함수 추론 3": ```coq
    intros. subst f.
```,
  "2. 모듈화된 지역 함수 추론 4": ```coq
    xwp. xapp. xsimpl. }
```,
  "2. 모듈화된 지역 함수 추론 5": ```coq
    clear Hf.
```,
  "2. 모듈화된 지역 함수 추론 6": ```coq
  xapp.
  xapp.
  xsimpl.
  math.
Qed.
```,
  "xfun_lemma": [
```coq
xfun (fun f ⇒ ∀ (m:int),
  triple <{ f () }> (p ~~> m) (fun _ ⇒ p ~~> (m+1)))
```

#linked(74)[```coq
Lemma xfun_lemma : ∀ (Sof:val→Prop) H v₁ F2of Q,
  Sof v₁ →
  (∀ x, Sof x → H ==> F2of x Q) →
  H ==> wpgen_let (mkstruct (wpgen_val v₁)) F2of Q.
Proof using. introv Sf M. applys xletval_lemma. intros ? →. applys* M. Qed.

Tactic Notation "xfun" constr(Sof) :=
  let f := fresh in let Hf := fresh in
  xstruct_if_needed; applys (@xfun_lemma Sof).
```]
],
  "triple_incrtwice_with_xfun": linked(75)[```coq
Lemma triple_incrtwice_with_xfun : ∀ (p:loc) (n:int),
  triple (incrtwice p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+2)).
Proof using.
  xwp.
```],
  "2. 모듈화된 지역 함수 추론 7": linked(76)[```coq
  xfun (fun (f:val) ⇒ ∀ (m:int),
    triple <{ f () }> (p ~~> m) (fun _ ⇒ p ~~> (m+1))).
```],
  "2. 모듈화된 지역 함수 추론 8": ```coq
  { xwp. xapp. xsimpl. }
```,
  "2. 모듈화된 지역 함수 추론 9": ```coq
  intros f Sf.
```,
  "2. 모듈화된 지역 함수 추론 10": ```coq
  xapp.
  xapp.
  xsimpl.
  math.
Qed.
```,
  // 3. 지역 함수에 대한 연습문제
  "succtwice": linked(77)[```coq
Definition succtwice : val :=
  <{ fun 'n ⇒
       let 'f = (fun_ 'm ⇒ 'm + 1) in
       let 'a = 'f 'n in
       'f 'a }>.
```],
  "연습문제 triple_succtwice_using_xletval": body => [
===== 연습문제: 별 2개, 표준, 선택 (triple\_succtwice\_using\_xletval) <slf-WPgen-lab358>

#body
],
  "triple_succtwice_using_xletval": linked(78)[```coq
Lemma triple_succtwice_using_xletval : ∀ (n:int),
  triple (succtwice n)
    \[]
    (fun r ⇒ \[r = n + 2]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 triple_succtwice_using_xfun": body => [
===== 연습문제: 별 2개, 표준, 선택 (triple\_succtwice\_using\_xfun) <slf-WPgen-lab359>

#body
],
  "triple_succtwice_using_xfun": linked(79)[```coq
Lemma triple_succtwice_using_xfun : ∀ (n:int),
  triple (succtwice n)
    \[]
    (fun r ⇒ \[r = n + 2]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "3. 지역 함수에 대한 연습문제 1": linked(80)[```coq
End ExampleLocalFunWpgen.
```],
  // 증명 구조와 증명 자동화
  "증명 구조와 증명 자동화 1": ```coq
xapp. { prove_side_1_1. } { prove_side_1_2. }
xapp. { prove_side_2_1. } { prove_side_2_2. } { prove_side_2_3. }
xapp. { prove_side_3_1. } { prove_side_3_2. } { prove_side_3_3. }
```,
  "증명 구조와 증명 자동화 2": ```coq
xgo. { prove_side_1_1. } { prove_side_1_2. }
{ prove_side_2_1. } { prove_side_2_2. } { prove_side_2_3. }
{ prove_side_3_1. } { prove_side_3_2. } { prove_side_3_3. }
```,
  // 선택 사항
  // 추가 택틱 xconseq과 xframe
  "xconseq_lemma": linked(81)[```coq
Lemma xconseq_lemma : ∀ Q₁ Q₂ H F,
  H ==> mkstruct F Q₁ →
  Q₁ ===> Q₂ →
  H ==> mkstruct F Q₂.
```],
  "연습문제 xconseq_lemma": body => [
==== 연습문제: 별 1개, 표준, 선택 (xconseq\_lemma) <slf-WPgen-lab363>

#body
],
  "추가 택틱 xconseq과 xframe 1": ```coq
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```,
  "추가 택틱 xconseq과 xframe 2": linked(82)[```coq
Tactic Notation "xconseq" :=
  applys xconseq_lemma.

Tactic Notation "xconseq" constr(Q) :=
  applys xconseq_lemma Q.
```],
  "xframe_lemma": linked(83)[```coq
Lemma xframe_lemma : ∀ H₁ H₂ H Q Q₁ F,
  H ==> H₁ \* H₂ →
  H₁ ==> mkstruct F Q₁ →
  Q₁ \*+ H₂ ===> Q →
  H ==> mkstruct F Q.
```],
  "연습문제 xframe_lemma": body => [
==== 연습문제: 별 2개, 표준, 선택 (xframe\_lemma) <slf-WPgen-lab364>

#body
],
  "추가 택틱 xconseq과 xframe 3": ```coq
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```,
  "추가 택틱 xconseq과 xframe 4": linked(84)[```coq
Tactic Notation "xframe" constr(H) :=
  eapply (@xframe_lemma H); [ xsimpl | | ].

Tactic Notation "xframe_out" constr(H) :=
  eapply (@xframe_lemma _ H); [ xsimpl | | ].
```],
  "triple_incr_frame": linked(85)[```coq
Module ProofsWithStructuralXtactics.
Import ExamplePrograms.
Open Scope wpgen_scope.

Lemma triple_incr_frame : ∀ (p q:loc) (n m:int),
  triple (trm_app incr p)
    (p ~~> n \* q ~~> m)
    (fun _ ⇒ (p ~~> (n+1)) \* (q ~~> m)).
Proof using.
  xwp.
```],
  "추가 택틱 xconseq과 xframe 5": linked(86)[```coq
  xframe (p ~~> n). (* xframe_out (q ~~> m)과 동치입니다. *)
```],
  "추가 택틱 xconseq과 xframe 6": ```coq
  xapp. xapp. xapp.
```,
  "추가 택틱 xconseq과 xframe 7": linked(87)[```coq
  xsimpl.
Qed.

End ProofsWithStructuralXtactics.
```],
  // 지역 함수 안에서 재귀적으로 wpgen 평가하기
  "지역 함수 안에서 재귀적으로 wpgen 평가하기 1": linked(88)[```coq
Module WPgenRec.
Implicit Types vx vf : val.
```],
  // 1. wpgen이 지역 함수 안으로 재귀해야 하는 동기
  "1. wpgen이 지역 함수 안으로 재귀해야 하는 동기 1": ```coq
Fixpoint wpgen (t:trm) (Q:val→hprop) : hprop :=
  match t with
  | trm_val v      ⇒ Q v
  | trm_fun x t₁   ⇒ Q (val_fun x t₁)
  | trm_fix f x t₁ ⇒ Q (val_fix f x t₁)
  ...
  end.
```,
  "1. wpgen이 지역 함수 안으로 재귀해야 하는 동기 2": ```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  mkstruct match t with
  | trm_val v      ⇒ wpgen_val v
  | trm_fun x t₁   ⇒ wpgen_fun (fun vx ⇒ wpgen ((x,vx)::E) t₁)
  | trm_fix f x t₁ ⇒ wpgen_fix (fun vf vx ⇒ wpgen ((f,vf)::(x,vx)::E) t₁)
  ...
  end.
```,
  // 2. 지역 함수 안으로 재귀하는 wpgen의 새 정의
  "2. 지역 함수 안으로 재귀하는 wpgen의 새 정의 1": linked(89)[```coq
Parameter triple_app_fun_from_wpgen : ∀ vf vx x t₁ H' Q',
  vf = val_fun x t₁ →
  H' ==> wpgen ((x,vx)::nil) t₁ Q' →
  triple (trm_app vf vx) H' Q'.
```],
  "2. 지역 함수 안으로 재귀하는 wpgen의 새 정의 2": ```coq
∀ vx H' Q', (H' ==> wpgen ((x,vx)::nil) t₁ Q') →
                 triple (trm_app vf vx) H' Q'
```,
  "2. 지역 함수 안으로 재귀하는 wpgen의 새 정의 3": ```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  mkstruct match t with
  ...
  | trm_fun x t₁ ⇒ fun Q ⇒
     let P vf :=
       (∀ vx H' Q',
          H' ==> wpgen ((x,vx)::E) t₁ Q' →
          triple (trm_app vf vx) H' Q') in
     \∀ vf, \[P vf] \−∗ Q vf
 ...
 end.
```,
  "2. 지역 함수 안으로 재귀하는 wpgen의 새 정의 4": ```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  mkstruct match t with
  ...
  | trm_fun x t₁ ⇒ wpgen_fun (fun vx ⇒ wpgen ((x,vx)::E) t₁)
  ...
  end.
```,
  "wpgen_fun'": linked(90)[```coq
Definition wpgen_fun' (Fof:val→formula) : formula := fun Q ⇒
  \∀ vf, \[∀ vx H' Q',
                  H' ==> Fof vx Q' →
                  triple (trm_app vf vx) H' Q']
              \−∗ Q vf.
```],
  "wpgen_fun": linked(91)[```coq
Definition wpgen_fun (Fof:val→formula) : formula := fun Q ⇒
  \∀ vf, \[∀ vx Q', Fof vx Q' ==> wp (trm_app vf vx) Q'] \−∗ Q vf.
```],
  "연습문제 wpgen_fun_eq": body => [
===== 연습문제: 별 2개, 표준, 선택 (wpgen\_fun\_eq) <slf-WPgen-lab368>

#body
],
  "wpgen_fun_eq": linked(92)[```coq
Lemma wpgen_fun_eq :
  wpgen_fun = wpgen_fun'.
Proof using.
  unfold wpgen_fun, wpgen_fun'. applys fun_ext_2.
  intros Fof Q. applys himpl_antisym.
 { applys himpl_hforall_r. intros vf. xchange (hforall_specialize vf).
   xsimpl. intros M. rewrite hwand_hpure_l. xsimpl.
   introv. rewrite wp_equiv. applys M. xsimpl. }
 (* 여기를 채우세요 *) Admitted.
☐
```],
  "2. 지역 함수 안으로 재귀하는 wpgen의 새 정의 5": linked(93)[```coq
Notation "'Fun' x ':=' F₁" :=
  ((wpgen_fun (fun x ⇒ F₁)))
  (at level 69, x name, right associativity,
  format "'[v' '[' 'Fun'  x  ':='  F₁  ']' ']'").
```],
  // 3. 재귀 함수의 처리
  "3. 재귀 함수의 처리 1": ```coq
∀ vx H' Q',
  H' ==> wpgen ((f,vf)::(x,vx)::E) t₁ Q' →
  triple (trm_app vf vx) H' Q'
```,
  "wpgen_fix": linked(94)[```coq
Definition wpgen_fix (Fof:val→val→formula) : formula := fun Q ⇒
  \∀ vf, \[∀ vx Q', Fof vf vx Q' ==> wp (trm_app vf vx) Q'] \−∗ Q vf.
```],
  "3. 재귀 함수의 처리 2": ```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  mkstruct match t with
  | ..
  | trm_fix f x t₁ ⇒ wpgen_fix (fun vf v ⇒ wpgen ((f,vf)::(x,v)::E) t₁)
  | ..
  end
```,
  "3. 재귀 함수의 처리 3": linked(95)[```coq
Notation "'Fix' f x ':=' F₁" :=
  ((wpgen_fix (fun f x ⇒ F₁)))
  (at level 69, f name, x name, right associativity,
  format "'[v' '[' 'Fix'  f  x  ':='  F₁  ']' ']'").
```],
  // 4. 지역 함수 처리를 포함한 wpgen의 최종 정의
  "4. 지역 함수 처리를 포함한 wpgen의 최종 정의 1": linked(96)[```coq
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  mkstruct match t with
  | trm_val v ⇒ wpgen_val v
  | trm_var x ⇒ wpgen_var E x
  | trm_fun x t₁ ⇒ wpgen_fun (fun v ⇒ wpgen ((x,v)::E) t₁)
  | trm_fix f x t₁ ⇒ wpgen_fix (fun vf v ⇒ wpgen ((f,vf)::(x,v)::E) t₁)
  | trm_app t₁ t₂ ⇒ wpgen_app (isubst E t)
  | trm_seq t₁ t₂ ⇒ wpgen_seq (wpgen E t₁) (wpgen E t₂)
  | trm_let x t₁ t₂ ⇒ wpgen_let (wpgen E t₁) (fun v ⇒ wpgen ((x,v)::E) t₂)
  | trm_if t₀ t₁ t₂ ⇒ wpgen_if (isubst E t₀) (wpgen E t₁) (wpgen E t₂)
  end.
```],
  // 5. 함수에 대한 추론을 위한 택틱
  "xfun_spec_lemma": linked(97)[```coq
Lemma xfun_spec_lemma : ∀ (S:val→Prop) H Q Fof,
  (∀ vf,
    (∀ vx H' Q', (H' ==> Fof vx Q') → triple (trm_app vf vx) H' Q') →
    S vf) →
  (∀ vf, S vf → (H ==> Q vf)) →
  H ==> wpgen_fun Fof Q.
Proof using.
  introv M₁ M₂. unfold wpgen_fun. xsimpl. intros vf N.
  applys M₂. applys M₁. introv K. rewrite <- wp_equiv.
  applys himpl_trans_r K. applys N.
Qed.

Tactic Notation "xfun" constr(S) :=
  xseq_xlet_if_needed; xstruct_if_needed; applys xfun_spec_lemma S.
```],
  "xfun_nospec_lemma": linked(98)[```coq
Lemma xfun_nospec_lemma : ∀ H Q Fof,
  (∀ vf,
     (∀ vx H' Q', (H' ==> Fof vx Q') → triple (trm_app vf vx) H' Q') →
     (H ==> Q vf)) →
  H ==> wpgen_fun Fof Q.
Proof using.
  introv M. unfold wpgen_fun. xsimpl. intros vf N. applys M.
  introv K. rewrite <- wp_equiv. applys himpl_trans_r K. applys N.
Qed.

Tactic Notation "xfun" :=
  xseq_xlet_if_needed; xstruct_if_needed; applys xfun_nospec_lemma.
```],
  "5. 함수에 대한 추론을 위한 택틱 1": [
재귀 함수를 처리하도록 `xfun`을 일반화한 택틱도 정확히 같은 패턴을 따라 정의할 수 있습니다. 자세한 내용은 파일 `LibSepReference.v`에서 찾아볼 수 있습니다.
],
  // 6. 새 wpgen으로 다시 살펴보는 예제
  "6. 새 wpgen으로 다시 살펴보는 예제 1": linked(99)[```coq
Module ExampleLocalFunWpgenRec.
Import DemoPrograms ExampleLocalFunWpgen.
```],
  "6. 새 wpgen으로 다시 살펴보는 예제 2": [
여기서는 `LibSepReference`의 정의들을 가져옵니다. 이 파일은 위의 4소절에서 정의한 것과 정확히 같이 함수 본문 안으로 재귀하는 `wpgen`의 정의를 제공하며, 다른 모든 x-택틱도 앞에서와 같되 이 재귀 버전의 \[wpgen\]에 맞게 정의합니다.
],
  "6. 새 wpgen으로 다시 살펴보는 예제 3": linked(100)[```coq
Import LibSepReference.
Open Scope wp_scope.
```],
  "triple_incrtwice": linked(101)[```coq
Lemma triple_incrtwice : ∀ (p:loc) (n:int),
  triple (trm_app incrtwice p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+2)).
Proof using.
  xwp.
  xfun (fun (f:val) ⇒ ∀ (m:int),
    triple (f())
      (p ~~> m)
      (fun _ ⇒ p ~~> (m+1))); intros f Hf.
  { intros.
    applys Hf. (* Hf는 f의 본문에 대한 가설의 이름입니다 *)
    clear Hf.
    xapp. (* triple_incr를 활용합니다 *) xsimpl. }
  xapp. (* Hf를 활용합니다. *)
  xapp. (* Hf를 활용합니다. *)
  xsimpl. math.
Qed.
```],
  "triple_incrtwice'": linked(102)[```coq
Lemma triple_incrtwice' : ∀ (p:loc) (n:int),
  triple (trm_app incrtwice p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+2)).
Proof using.
  xwp.
  xfun; intros f Hf.
  xapp. (* Hf를 활용합니다 *)
  xapp. (* triple_incr를 활용합니다 *)
  xapp. (* Hf를 활용합니다 *)
  xapp. (* triple_incr를 활용합니다 *)
  xsimpl. math.
Qed.
```],
  // 7. 지역 재귀 함수에 대한 연습문제
  "forloop": linked(103)[```coq
Definition forloop : val :=
  <{ fun 'a 'b 'f ⇒
       let 'g = (fix_ 'g 'i ⇒
          let 'c = 'i < 'b in
          if 'c then
            'f 'i ;
            let 'j = 'i + 1 in
            'g 'j
          end) in
       'g 'a }>.
```],
  "연습문제 triple_forloop": body => [
===== 연습문제: 별 4개, 표준, 특히 유용 (triple\_forloop) <slf-WPgen-lab374>

#body
],
  "7. 지역 재귀 함수에 대한 연습문제 1": [
함수 `forloop`를 검증하세요. 힌트: `xfun`에 `g`의 명세를 넘기세요. 귀납법을 준비하려면 `intros` `i.` `induction_wf` `IH:` `(upto` `b)` `i.` `intros` `Hi.`를 차례로 사용하세요. 그 밖에 택틱 `math_rewrite`가 증명의 한 지점에서 유용합니다.
],
  "triple_forloop": linked(104)[```coq
Lemma triple_forloop : ∀ (I:int→hprop) (a b:int) (f:val),
  a ≤ b →
  (∀ i, a ≤ i ≤ b →
    triple (f i)
      (I i)
      (fun u ⇒ I (i+1))) →
  triple (forloop a b f)
    (I a)
    (fun r ⇒ I b).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "7. 지역 재귀 함수에 대한 연습문제 2": linked(105)[```coq
End ExampleLocalFunWpgenRec.
End WPgenRec.
```],
  // 역사적 배경
  "역사적 배경 1": ```coq
(* 2026-08-24 10:09 *)
```,
)

#wpgen(..side(ids, parts))
