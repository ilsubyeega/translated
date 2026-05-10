import VersoManual
import FPLean.Examples

import FPLean.HelloWorld.RunningAProgram
import FPLean.HelloWorld.StepByStep
import FPLean.HelloWorld.StartingAProject
import FPLean.HelloWorld.Cat
import FPLean.HelloWorld.Conveniences
import FPLean.HelloWorld.Summary


open Verso.Genre Manual
open Verso Code External

open FPLean


#doc (Manual) "Hello, World!" =>
%%%
tag := "hello-world"
%%%

Lean은 프로그래머(programmer)가 자신이 선호하는 텍스트 편집기(text editor)를 벗어나지 않고도 언어로부터 매우 많은 피드백(feedback)을 받을 수 있는 풍부한 대화형 환경(interactive environment)을 갖추도록 설계되었지만, 동시에 실제 프로그램(real program)을 작성할 수 있는 언어이기도 하다.
이는 곧 배치 모드(batch-mode) 컴파일러(compiler), 빌드 시스템(build system), 패키지 관리자(package manager), 그리고 프로그램 작성을 위해 필요한 그 밖의 모든 도구를 함께 가진다는 뜻이기도 하다.

{ref "getting-to-know"}[이전 장]에서 Lean에서의 함수형 프로그래밍(functional programming) 기초를 소개했다면, 이 장에서는 프로그래밍 프로젝트(programming project)를 시작하고, 컴파일하고, 그 결과를 실행하는 방법을 설명한다.
실행되어 환경과 상호작용하는 프로그램(예를 들어 표준 입력(standard input)에서 입력을 읽거나 파일을 만드는 프로그램)은 계산(computation)을 수학적 식(mathematical expression)의 평가(evaluation)로 이해하는 관점과 조화시키기 어렵다.
이 장은 Lean의 빌드 도구(build tool)를 설명할 뿐 아니라, 세계(world)와 상호작용하는 함수형 프로그램(functional program)을 어떻게 이해할 수 있는지도 함께 제시한다.

{include 1 FPLean.HelloWorld.RunningAProgram}

{include 1 FPLean.HelloWorld.StepByStep}

{include 1 FPLean.HelloWorld.StartingAProject}

{include 1 FPLean.HelloWorld.Cat}

{include 1 FPLean.HelloWorld.Conveniences}

{include 1 FPLean.HelloWorld.Summary}
