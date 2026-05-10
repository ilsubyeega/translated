import VersoManual
import FPLean.Examples
import FPLean.GettingToKnow.Evaluating
import FPLean.GettingToKnow.Types
import FPLean.GettingToKnow.FunctionsDefinitions
import FPLean.GettingToKnow.Structures
import FPLean.GettingToKnow.DatatypesPatterns
import FPLean.GettingToKnow.Polymorphism
import FPLean.GettingToKnow.Conveniences
import FPLean.GettingToKnow.Summary

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Hello"


#doc (Manual) "Lean 익히기" =>
%%%
tag := "getting-to-know"
%%%

전통적으로 프로그래밍 언어(programming language)는 콘솔(console)에 {moduleTerm}`"Hello, world!"`를 출력하는 프로그램을 컴파일(compile)하고 실행(run)해 보이며 소개된다.
이 단순한 프로그램은 언어 도구(tooling)가 올바르게 설치되었는지, 그리고 프로그래머(programmer)가 컴파일된 코드(compiled code)를 실행할 수 있는지를 확인해 준다.

하지만 1970년대 이후로 프로그래밍은 달라졌다.
오늘날 컴파일러(compiler)는 보통 텍스트 편집기(text editor)에 통합되어 있으며, 프로그래밍 환경(programming environment)은 프로그램을 작성하는 도중에 피드백(feedback)을 제공한다.
Lean도 예외가 아니다. Lean은 확장된 Language Server Protocol 버전을 구현하여 텍스트 편집기와 통신하고 사용자가 타이핑하는 동안 피드백을 제공할 수 있다.

Python, Haskell, JavaScript처럼 서로 다른 언어들은 식(expression)이나 문장(statement)을 입력할 수 있는 read-eval-print-loop(REPL)를 제공한다. 이는 상호작용 최상위 환경(interactive toplevel)이나 브라우저 콘솔(browser console)이라고도 불린다.
언어는 그 뒤 사용자의 입력 결과를 계산하여 표시한다.
반면 Lean은 이러한 기능을 편집기와의 상호작용 속에 통합하여, 편집기가 프로그램 텍스트 자체에 통합된 피드백을 표시하도록 만드는 명령(command)을 제공한다.
이 장(chapter)은 편집기에서 Lean과 상호작용하는 방법을 짧게 소개하며, {ref "hello-world"}[Hello, World!] 절에서는 전통적인 명령줄(command line)의 배치 모드(batch mode)에서 Lean을 사용하는 방법을 설명한다.

이 책은 편집기에서 Lean을 연 상태로, 예제를 따라 직접 입력해 보면서 읽는 것이 가장 좋다. 예제를 자유롭게 가지고 놀아 보고,
무슨 일이 일어나는지 확인해 보라.

{include 1 FPLean.GettingToKnow.Evaluating}

{include 1 FPLean.GettingToKnow.Types}

{include 1 FPLean.GettingToKnow.FunctionsDefinitions}

{include 1 FPLean.GettingToKnow.Structures}

{include 1 FPLean.GettingToKnow.DatatypesPatterns}

{include 1 FPLean.GettingToKnow.Polymorphism}

{include 1 FPLean.GettingToKnow.Conveniences}

{include 1 FPLean.GettingToKnow.Summary}
