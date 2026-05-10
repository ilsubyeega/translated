import VersoManual

import TPiL.Examples

open TPiL

open Verso.Genre Manual
open Verso Code External

#doc (Manual) "서론(Introduction)" =>
%%%
tag := "Intro"
htmlSplit := .never
%%%

# 컴퓨터와 정리 증명(Computers and Theorem Proving)
%%%
tag := "computers-and-theorem-proving"
%%%

_형식 검증(formal verification)_은 논리적 방법(logical methods)과 계산적 방법(computational methods)을 사용하여, 정확한 수학적 용어(mathematical terms)로 표현된 주장(claims)을 확립하는 활동을 말합니다. 여기에는 통상의 수학 정리(mathematical theorems)는 물론이고, 하드웨어나 소프트웨어의 일부, 네트워크 프로토콜(network protocols), 기계 시스템(mechanical systems), 하이브리드 시스템(hybrid systems)이 명세(specifications)를 만족한다는 주장도 포함될 수 있습니다. 실제로는 수학의 한 조각을 검증하는 것과 어떤 시스템의 정확성(correctness)을 검증하는 것 사이에 뚜렷한 경계가 없습니다. 형식 검증은 하드웨어와 소프트웨어 시스템을 수학적 용어로 기술할 것을 요구하고, 그렇게 되면 그 정확성에 관한 주장을 확립하는 일은 곧 정리 증명(theorem proving)의 한 형태가 됩니다. 반대로, 어떤 수학 정리의 증명(proof)에는 긴 계산(computation)이 필요할 수 있는데, 이 경우 그 정리가 참이라는 것을 검증하려면 해당 계산이 의도한 일을 실제로 수행한다는 사실까지 검증해야 합니다.

수학적 주장을 뒷받침하는 가장 높은 기준(gold standard)은 증명을 제시하는 것입니다. 그리고 20세기 논리학의 발전은, 전통적인 증명 방법의 대부분은 물론 거의 전부가 여러 기초 체계(foundational systems) 가운데 하나에서 주어진 소수의 공리(axioms)와 규칙(rules)으로 환원될 수 있음을 보여 주었습니다. 이렇게 환원이 가능해지면, 컴퓨터는 두 가지 방식으로 어떤 주장을 확립하는 데 도움을 줄 수 있습니다. 첫째, 애초에 증명을 찾아내는 일을 도울 수 있습니다. 둘째, 제시된 증명이 올바른지 검증하는 일을 도울 수 있습니다.

_자동 정리 증명(automated theorem proving)_은 이 가운데 “찾아내기(finding)” 측면에 초점을 둡니다. 해소 기반 정리 증명기(resolution theorem provers), 태블로 정리 증명기(tableau theorem provers), 빠른 만족가능성 풀이기(satisfiability solvers) 등은 명제 논리(propositional logic)와 1차 논리(first-order logic)에서 공식(formulas)의 타당성(validity)을 확립하는 수단을 제공합니다. 또 다른 시스템들은 정수(integers)나 실수(real numbers)에 대한 선형 또는 비선형 식(expressions)처럼 특정 언어(language)와 영역(domain)에 특화된 탐색 절차(search procedures)와 결정 절차(decision procedures)를 제공합니다. SMT(이론 결합 만족가능성, satisfiability modulo theories)와 같은 구조(architectures)는 영역 일반적(domain-general) 탐색 방법과 영역 특화(domain-specific) 절차를 결합합니다. 컴퓨터 대수 시스템(computer algebra systems)과 특수 수학 소프트웨어 패키지(mathematical software packages)는 수학적 계산을 수행하고, 수학적 경계(bounds)를 확립하며, 수학적 대상을 찾는 수단을 제공합니다. 계산(calculation) 역시 하나의 증명으로 볼 수 있으므로, 이런 시스템들 또한 수학적 주장을 확립하는 데 기여합니다.

자동 추론 시스템(automated reasoning systems)은 대개 보장된 건전성(soundness)을 일정 부분 희생하면서라도 강력함(power)과 효율성(efficiency)을 추구합니다. 이런 시스템에는 버그가 있을 수 있고, 그 결과가 실제로 올바른지 확신하기가 어려울 수도 있습니다. 이에 비해 _상호작용적 정리 증명(interactive theorem proving)_은 정리 증명의 “검증(verification)” 측면에 초점을 맞추며, 모든 주장이 적절한 공리적 기초(axiomatic foundation) 안에서 주어진 증명으로 뒷받침되도록 요구합니다. 이는 매우 높은 기준입니다. 모든 추론 규칙(rule of inference)과 계산의 모든 단계(step)는, 가장 기초적인 공리와 규칙에 이르기까지, 선행 정의(definitions)와 정리(theorems)에 호소하여 정당화되어야 합니다. 실제로 이러한 시스템 가운데 다수는 다른 시스템에 전달하여 독립적으로 점검할 수 있는 완전히 정교화된(elaborated) “증명 객체(proof objects)”를 제공합니다. 이런 증명을 구성하려면 보통 더 많은 사용자 입력과 상호작용이 필요하지만, 그 대신 더 깊고 복잡한 증명을 얻을 수 있습니다.

_Lean 정리 증명기(Lean Theorem Prover)_는 자동 정리 증명과 상호작용적 정리 증명 사이의 간극을 메우는 것을 목표로 합니다. 이를 위해 자동화 도구와 방법을, 사용자 상호작용과 완전히 명세된 공리적 증명의 구성을 지원하는 틀(framework) 안에 위치시킵니다. 목표는 수학적 추론(mathematical reasoning)과 복잡한 시스템에 대한 추론을 모두 지원하고, 두 영역 모두에서 주장을 검증하는 것입니다.

Lean의 기저 논리(underlying logic)는 계산적 해석(computational interpretation)을 가지며, Lean은 프로그래밍 언어(programming language)로 보아도 무방합니다. 더 정확히 말하면, Lean은 정밀한 의미론(semantics)을 갖는 프로그램을 작성하는 시스템이자, 그 프로그램이 계산하는 함수(functions)에 대해 추론하는 시스템으로 볼 수 있습니다. Lean은 또한 자기 자신의 _메타프로그래밍 언어(metaprogramming language)_로 기능할 수 있는 장치(mechanisms)를 갖추고 있어서, Lean 자체를 사용해 자동화를 구현하고 기능을 확장할 수 있습니다. 이러한 측면은 무료 온라인 서적 [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/)에서 다루어지지만, 이 책에서도 시스템의 계산적 측면이 곳곳에 등장할 것입니다.

# Lean에 대하여(About Lean)
%%%
tag := "about-lean"
%%%

_Lean_ 프로젝트는 2013년에 Microsoft Research Redmond에서 Leonardo de Moura에 의해 시작되었습니다. 이 프로젝트는 계속 진행 중인 장기적(long-term) 노력이며, 자동화(automation)의 잠재력 가운데 많은 부분은 시간이 지나면서 점차 실현될 것입니다. Lean은 [Apache 2.0 라이선스](https://github.com/leanprover/lean4/blob/master/LICENSE)로 배포되며, 이 허용적 오픈 소스 라이선스(permissive open source license)는 다른 사람들이 코드와 수학 라이브러리(mathematical libraries)를 자유롭게 사용하고 확장할 수 있게 합니다.

컴퓨터에 Lean을 설치하려면 [Quickstart](https://lean-lang.org/install/) 안내를 따르는 것이 좋습니다. Lean 소스 코드(source code)와 Lean을 빌드하는 방법은 [https://github.com/leanprover/lean4/](https://github.com/leanprover/lean4/)에서 확인할 수 있습니다.

이 튜토리얼(tutorial)은 현재 버전의 Lean, 곧 Lean 4를 설명합니다.

# 이 책에 대하여(About this Book)
%%%
tag := "about-this-book"
%%%

이 책은 여러분이 Lean에서 증명(proofs)을 개발하고 검증(verify)하는 방법을 익히도록 설계되었습니다. 이를 위해 필요한 배경지식(background information)의 상당 부분은 사실 Lean에만 특수한 것이 아닙니다. 먼저 여러분은 Lean의 기반이 되는 논리 체계(logical system), 즉 거의 모든 통상적인 수학 정리를 증명할 만큼 강력하고, 또 그것을 자연스러운 방식으로 표현할 만큼 풍부한 _의존형 이론(dependent type theory)_의 한 버전을 배우게 됩니다. 더 구체적으로 말하면, Lean은 귀납적 타입(inductive types)을 갖춘 구성 계산법(Calculus of Constructions)의 한 버전에 기반합니다. Lean은 의존형 이론 안에서 수학적 대상을 정의하고 수학적 명제를 표현할 수 있을 뿐 아니라, 증명을 작성하는 언어(language)로도 사용할 수 있습니다.

완전히 상세한 공리적 증명(axiomatic proofs)은 매우 복잡하기 때문에, 정리 증명(theorem proving)의 핵심 과제는 가능한 한 많은 세부 사항을 컴퓨터가 채워 넣도록 하는 데 있습니다. 여러분은 의존형 이론에서 이를 지원하는 여러 방법을 배우게 됩니다. 예를 들어, 항 재작성(term rewriting), 그리고 항(term)과 식(expressions)을 자동으로 단순화하는 Lean의 자동화 방법들이 있습니다. 이와 마찬가지로, 보다 유연한 대수적 추론(algebraic reasoning)을 지원하는 데 사용할 수 있는 _정교화(elaboration)_와 _타입 추론(type inference)_의 방법도 배우게 됩니다.

마지막으로, 시스템과 소통하기 위해 사용하는 언어(language), 그리고 복잡한 이론(theories)과 데이터(data)를 관리하기 위해 Lean이 제공하는 메커니즘(mechanisms)을 포함하여, Lean에 특유한 기능들을 배우게 됩니다.

본문 곳곳에서 여러분은 아래와 같은 Lean 코드 예제를 보게 될 것입니다.

```lean
theorem and_commutative (p q : Prop) : p ∧ q → q ∧ p :=
  fun hpq : p ∧ q =>
  have hp : p := And.left hpq
  have hq : q := And.right hpq
  show q ∧ p from And.intro hq hp
```

이 책에서 각 코드 예제 옆에는 “Copy to clipboard”라는 버튼이 있습니다. 이 버튼을 누르면 코드가 올바르게 컴파일되도록 충분한 주변 문맥과 함께 예제가 복사됩니다. 여러분은 예제 코드를 [VS Code](https://code.visualstudio.com/)에 붙여 넣고 수정해 볼 수 있으며, Lean은 여러분이 타이핑하는 동안 계속해서 결과를 점검하고 피드백(feedback)을 제공합니다. 뒤이어 나오는 각 장을 읽어 나가면서 예제를 직접 실행해 보고 코드를 실험해 보기를 권합니다. VS Code에서 “Lean 4: Docs: Show Documentation Resources” 명령을 실행한 뒤 열리는 탭에서 “Theorem Proving in Lean 4”를 선택하면 이 책을 열 수 있습니다.

# 감사의 말(Acknowledgments)
%%%
tag := "acknowledgments"
%%%

이 튜토리얼은 GitHub에서 유지되는 오픈 액세스(open access) 프로젝트입니다. 많은 사람들이 수정(corrections), 제안(suggestions), 예제(examples), 본문(text)을 제공하며 이 작업에 기여했습니다. 우리는 Ulrik Buchholz, Kevin Buzzard, Mario Carneiro, Nathan Carter, Eduardo Cavazos, Amine Chaieb, Joe Corneli, William DeMeo, Marcus Klaas de Vries, Ben Dyer, Gabriel Ebner, Anthony Hart, Simon Hudon, Sean Leather, Assia Mahboubi, Gihan Marasingha, Patrick Massot, Christopher John Mazey, Sebastian Ullrich, Floris van Doorn, Daniel Velleman, Théo Zimmerman, Paul Chisholm, Chris Lovett, Siddhartha Gadgil의 기여에 깊이 감사드립니다. 최신 기여자 목록은 [lean prover](https://github.com/leanprover/)와 [lean community](https://github.com/leanprover-community/)를 참고하세요.
