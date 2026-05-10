import VersoManual
import TPiL.Intro
import TPiL.DependentTypeTheory
import TPiL.PropositionsAndProofs
import TPiL.QuantifiersEquality
import TPiL.Tactics
import TPiL.InteractingWithLean
import TPiL.InductiveTypes
import TPiL.InductionAndRecursion
import TPiL.StructuresAndRecords
import TPiL.TypeClasses
import TPiL.Conv
import TPiL.AxiomsComputation

open Verso.Genre Manual
open Verso Code External

open Verso Doc Elab in
open Lean (quote) in
@[role_expander versionString]
def versionString : RoleExpander
  | #[], #[] => do
    let version ← IO.FS.readFile "../examples/lean-toolchain"
    let version := version.dropPrefix "leanprover/lean4:" |>.dropPrefix "v" |>.trimAscii |>.copy
    pure #[← ``(Verso.Doc.Inline.code $(quote version))]
  | _, _ => throwError "Unexpected arguments"


#doc (Manual) "Lean 4에서의 정리 증명(Theorem Proving in Lean 4)" =>

%%%
authors := ["Jeremy Avigad", "Leonardo de Moura", "Soonho Kong", "Sebastian Ullrich"]
authorshipNote := some "Lean Community의 기여와 함께"
%%%

이 버전의 본문은 Lean 4(구체적으로는 {versionString}[])를 사용한다고 가정합니다. Lean 설치 방법은 Lean 문서의 [Quickstart 섹션](https://lean-lang.org/documentation/setup/)을 참조하세요. 이 책의 첫 번째 판은 Lean 2를 대상으로 작성되었고, Lean 3 판은 [여기](https://leanprover.github.io/theorem_proving_in_lean/)에서 볼 수 있습니다.

{include 1 TPiL.Intro}

{include 1 TPiL.DependentTypeTheory}

{include 1 TPiL.PropositionsAndProofs}

{include 1 TPiL.QuantifiersEquality}

{include 1 TPiL.Tactics}

{include 1 TPiL.InteractingWithLean}

{include 1 TPiL.InductiveTypes}

{include 1 TPiL.InductionAndRecursion}

{include 1 TPiL.StructuresAndRecords}

{include 1 TPiL.TypeClasses}

{include 1 TPiL.Conv}

{include 1 TPiL.AxiomsComputation}
