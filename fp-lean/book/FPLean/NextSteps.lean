import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

#doc (Manual) "다음 단계" =>
%%%
tag := "next-steps"
htmlSplit := .never
%%%

이 책은 Lean에서의 함수형 프로그래밍(functional programming) 기초를 아주 조금의 상호작용 정리 증명(interactive theorem proving)과 함께 소개한다.
Lean과 같은 의존 타입 함수형 언어(dependently-typed functional language)를 사용하는 일은 깊은 주제이며, 할 수 있는 이야기도 매우 많다.
관심 분야에 따라, 다음 자료들이 Lean 4를 배우는 데 도움이 될 수 있다.

# Lean 배우기
%%%
tag := "learning-lean"
%%%

Lean 4 자체는 다음 자료들에서 설명된다.

 * [Theorem Proving in Lean 4](https://lean-lang.org/theorem_proving_in_lean4/)는 Lean을 사용해 증명을 작성하는 법을 다루는 튜토리얼(tutorial)이다.
 * [The Lean 4 Manual](https://lean-lang.org/doc/reference/latest/)은 언어와 그 기능(feature)에 대한 자세한 설명을 제공한다.
 * [How To Prove It With Lean](https://djvelleman.github.io/HTPIwL/)은 좋은 평판을 받는 교재 [_How To Prove It_](https://www.cambridge.org/highereducation/books/how-to-prove-it/6D2965D625C6836CD4A785A2C843B3DA)의 Lean 기반 동반서로, 종이와 연필로 쓰는 수학 증명(mathematical proof) 입문을 제공한다.
 * [Metaprogramming in Lean 4](https://github.com/arthurpaulino/lean4-metaprogramming-book)는 중위 연산자(infix operator)와 표기법(notation)부터 매크로(macro), 사용자 정의 전술(custom tactic), 완전한 사용자 정의 내장 언어(embedded language)에 이르기까지 Lean의 확장 메커니즘(extension mechanism)을 개관한다.
 * [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/)은 재귀(recursion)에 관한 농담을 좋아하는 독자에게 흥미로울 수 있다.

하지만 Lean을 계속 배우는 가장 좋은 방법은 코드를 읽고 쓰기 시작하고, 막히는 부분이 있을 때 문서를 찾아보는 것이다.
또한 [Lean Zulip](https://leanprover.zulipchat.com/)은 다른 Lean 사용자들을 만나고, 도움을 구하고, 다른 사람을 도울 수 있는 훌륭한 장소다.

# Lean에서의 수학
%%%
tag := none
%%%

수학자를 위한 다양한 학습 자료는 [커뮤니티 사이트](https://leanprover-community.github.io/learn.html)에서 찾을 수 있다.

# 컴퓨터 과학에서 의존 타입 사용하기
%%%
tag := none
%%%

Rocq는 Lean과 많은 공통점을 가진 언어다.
컴퓨터 과학자에게는, [Software Foundations](https://softwarefoundations.cis.upenn.edu/) 상호작용 교재 시리즈가 Rocq를 컴퓨터 과학에 적용하는 훌륭한 입문을 제공한다.
Lean과 Rocq의 근본 아이디어(fundamental idea)는 매우 비슷하며, 한 시스템에서 익힌 기술은 다른 시스템으로 쉽게 옮길 수 있다.

# 의존 타입으로 프로그래밍하기
%%%
tag := none
%%%

인덱스 붙은 계열(indexed family)과 의존 타입을 사용해 프로그램 구조를 짜는 법을 배우고 싶은 프로그래머에게는, Edwin Brady의 [_Type Driven Development with Idris_](https://www.manning.com/books/type-driven-development-with-idris)가 훌륭한 입문서다.
Rocq와 마찬가지로 Idris도 Lean의 가까운 친척(closed cousin) 같은 언어이지만, 전술(tactic)은 부족하다.

# 의존 타입 이해하기
%%%
tag := none
%%%

[_The Little Typer_](https://thelittletyper.com/)는 논리(logic)나 프로그래밍 언어 이론(theory of programming languages)을 정식으로 공부하지는 않았지만, 의존 타입 이론(dependent type theory)의 핵심 아이디어(core idea)에 대한 이해를 쌓고 싶은 프로그래머를 위한 책이다.
위 자료들은 모두 가능한 한 실용적(practical)인 것을 목표로 하지만, _The Little Typer_ 는 프로그래밍에서 온 개념만을 사용해, 가장 기초적인 부분부터 의존 타입 이론을 차근차근 쌓아 올리는 접근을 제시한다.
고지(disclaimer): _Functional Programming in Lean_ 의 저자 가운데 한 명은 _The Little Typer_ 의 저자이기도 하다.
