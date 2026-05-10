import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Intro"

#doc (Manual) "서론" =>
%%%
htmlSplit := .never
number := false
%%%

Lean은 의존 타입 이론(dependent type theory)에 기반을 둔 상호작용 정리 증명기(interactive theorem prover)이다.
원래 Microsoft Research에서 개발되었으며, 현재 개발은 [Lean FRO](https://lean-fro.org)에서 이루어지고 있다.
의존 타입 이론은 프로그램(program)과 증명(proof)의 세계를 하나로 묶어 주며, 따라서 Lean은 프로그래밍 언어(programming language)이기도 하다.
Lean은 이러한 이중적 성격을 진지하게 받아들이며, 범용 프로그래밍 언어(general-purpose programming language)로 사용하기에 적합하도록 설계되었다. Lean은 자기 자신으로 구현되어 있기까지 하다.
이 책은 Lean으로 프로그램을 작성하는 방법을 다룬다.

프로그래밍 언어로 보았을 때, Lean은 의존 타입(dependent types)을 갖춘 엄격한(strict) 순수 함수형 언어(pure functional language)이다.
Lean으로 프로그래밍을 배우는 일의 큰 부분은 이러한 속성 각각이 프로그램 작성 방식에 어떤 영향을 미치는지 배우고, 함수형 프로그래머(functional programmer)처럼 사고하는 법을 익히는 데 있다.
엄격성(strictness)이란 Lean에서의 함수 호출이 대부분의 언어와 비슷하게 동작한다는 뜻이다. 즉, 함수 본문(body)이 실행되기 전에 인수(argument)가 완전히 계산된다.
순수성(purity)이란 프로그램의 타입(type)에 그렇게 명시되어 있지 않은 한, Lean 프로그램이 메모리 위치를 수정하거나, 이메일을 보내거나, 파일을 삭제하는 등의 부수 효과(side effect)를 가질 수 없다는 뜻이다.
Lean이 함수형(functional) 언어라는 것은 함수(function)가 다른 값과 마찬가지로 일급 값(first-class value)이며, 실행 모델(execution model)이 수학적 식(mathematical expression)의 평가(evaluation)에서 영감을 받았다는 의미이다.
Lean의 가장 이례적인 특징인 의존 타입(dependent types)은 타입을 언어의 일급 부분(first-class part)로 만들며, 그 결과 타입 안에 프로그램을 담을 수 있고 프로그램이 타입을 계산할 수도 있다.

이 책은 Lean을 배우고 싶지만 반드시 이전에 함수형 프로그래밍 언어를 사용해 본 적은 없는 프로그래머(programmer)를 대상으로 한다.
Haskell, OCaml, F# 같은 함수형 언어(functional language)에 익숙할 필요는 없다.
반면, 이 책은 대부분의 프로그래밍 언어에서 공통적으로 등장하는 반복문(loop), 함수(function), 자료 구조(data structure) 같은 개념에 대한 지식은 전제로 한다.
이 책은 함수형 프로그래밍(functional programming)을 처음 배우는 사람에게 좋은 첫 책이 되도록 의도되었지만, 일반적인 프로그래밍을 처음 배우는 사람을 위한 첫 책으로는 적합하지 않다.

증명 보조기(proof assistant)로 Lean을 사용하는 수학자(mathematician)라면 언젠가 사용자 정의 증명 자동화 도구(custom proof automation tool)를 작성해야 할 가능성이 크다.
이 책은 바로 그런 독자들을 위한 것이기도 하다.
이러한 도구가 정교해질수록 함수형 언어(functional language)로 작성된 프로그램을 더 닮아 가지만, 대다수 현업 수학자들은 Python이나 Mathematica 같은 언어로 교육받는다.
이 책은 그 간극을 메우는 데 도움을 줄 수 있으며, 더 많은 수학자가 유지보수 가능하고 이해하기 쉬운 증명 자동화 도구(proof automation tool)를 작성할 수 있도록 힘을 실어 줄 것이다.

이 책은 처음부터 끝까지 순서대로 읽도록 의도되었다.
개념(concept)은 한 번에 하나씩 도입되며, 뒤의 절(section)은 앞의 절에 대한 친숙함을 전제로 한다.
때로는 뒤의 장(chapter)에서 앞부분에서 잠깐만 다루었던 주제를 깊이 있게 파고든다.
책의 일부 절에는 연습문제(exercise)가 있다.
이 문제들은 해당 절에 대한 이해를 굳히는 데 도움이 되므로 풀어 볼 가치가 있다.
책을 읽는 동안 Lean을 직접 탐색하면서, 배운 내용을 사용할 창의적인 새 방법을 찾아보는 것도 유익하다.

# Lean 설치하기
%%%
tag := "getting-lean"
%%%

Lean으로 작성한 프로그램을 쓰고 실행하려면 먼저 자신의 컴퓨터에 Lean을 설치해야 한다.
Lean 도구 체계(tooling)는 다음 요소로 이루어진다.

 * {lit}`elan`은 {lit}`rustup`이나 {lit}`ghcup`과 비슷하게 Lean 컴파일러 툴체인(compiler toolchain)을 관리한다.
 * {lit}`lake`는 {lit}`cargo`, {lit}`make`, Gradle과 비슷하게 Lean 패키지(package)와 그 의존성(dependency)을 빌드(build)한다.
 * {lit}`lean`은 개별 Lean 파일의 타입 검사(type check)와 컴파일(compile)을 수행하며, 현재 작성 중인 파일에 대한 정보를 프로그래머 도구(programmer tool)에 제공한다.
   보통 {lit}`lean`은 사용자가 직접 호출하기보다는 다른 도구에 의해 호출된다.
 * Visual Studio Code나 Emacs 같은 편집기(editor)용 플러그인(plugin)은 {lit}`lean`과 통신하여 그 정보를 편리하게 보여 준다.

Lean 설치에 대한 최신 지침은 [Lean 매뉴얼(manual)](https://lean-lang.org/lean4/doc/quickstart.html)을 참고하라.

# 표기 관례(typographical conventions)
%%%
tag := "typographical-conventions"
%%%

Lean에 대한 _입력(input)_ 으로 제공되는 코드 예제는 다음과 같이 표시된다.

```anchor add1
def add1 (n : Nat) : Nat := n + 1
```

```anchorTerm add1_7
#eval add1 7
```

위의 마지막 줄({kw}`#eval`로 시작하는 줄)은 Lean에게 답을 계산하라고 지시하는 명령(command)이다.
Lean의 응답(reply)은 다음과 같이 표시된다.

```anchorInfo add1_7
8
```

Lean이 반환하는 오류 메시지(error message)는 다음과 같이 표시된다.

```anchorError add1_string
적용(application) 타입이 맞지 않습니다. 인수(argument)
  "seven"
의 타입은
  String
이지만 기대되는 타입은
  Nat
입니다. 다음 적용에서:
  add1 "seven"
```

경고 메시지(warning)는 다음과 같이 표시된다.

```anchorWarning add1_warn
선언(declaration)이 'sorry'를 사용합니다
```

# 유니코드(Unicode)
%%%
tag := "unicode"
%%%


관용적인 Lean 코드(idiomatic Lean code)는 ASCII에 포함되지 않는 다양한 유니코드(Unicode) 문자를 사용한다.
예를 들어 그리스 문자(Greek letter)인 {lit}`α`, {lit}`β`와 화살표 {lit}`→`는 모두 이 책의 첫 장(chapter)에서 등장한다.
이 덕분에 Lean 코드는 일반적인 수학 표기(mathematical notation)를 더 가깝게 닮을 수 있다.

기본 Lean 설정에서는 Visual Studio Code와 Emacs 모두 백슬래시({lit}`\`) 다음에 이름(name)을 입력하여 이러한 문자를 입력할 수 있다.
예를 들어 {lit}`α`를 입력하려면 {lit}`\alpha`를 입력하면 된다.
Visual Studio Code에서 문자를 어떻게 입력하는지 알아보려면 그 문자 위에 마우스를 올리고 툴팁(tooltip)을 보면 된다.
Emacs에서는 해당 문자 위에 커서를 둔 채 {lit}`C-c C-k`를 사용한다.



# 릴리스 기록(release history)
%%%
tag := "release-history"
number := false
htmlSplit := .never
%%%

## 2025년 10월
%%%
tag := none
%%%

이 책은 최신 안정판(stable) Lean 릴리스(release)인 4.23.0에 맞추어 업데이트되었으며, 이제 함수적 귀납법(functional induction)과 {tactic}`grind` 전술(tactic)을 설명한다.

## 2025년 8월
%%%
tag := none
%%%

이번 릴리스는 책의 코드를 복사하여 붙여넣을 때 발생하던 문제를 해결하기 위한 유지보수 릴리스(maintenance release)이다.

## 2025년 7월
%%%
tag := none
%%%

이 책은 Lean 4.21 버전에 맞추어 업데이트되었다.

## 2025년 6월
%%%
tag := none
%%%

이 책은 Verso를 사용하도록 재구성되었다.

## 2025년 4월
%%%
tag := none
%%%

이 책은 대폭 업데이트되었으며 이제 Lean 4.18 버전을 설명한다.

## 2024년 1월
%%%
tag := none
%%%

이번 릴리스는 예제 프로그램(example program)의 회귀(regression)를 수정하는 작은 버그 수정(bugfix) 릴리스이다.

## 2023년 10월
%%%
tag := none
%%%

첫 번째 유지보수 릴리스에서 여러 작은 문제가 수정되었고, 본문은 최신 Lean 릴리스에 맞추어 갱신되었다.

## 2023년 5월
%%%
tag := none
%%%

이제 책이 완성되었다! 2023년 4월 사전 공개(pre-release) 버전과 비교하면, 많은 작은 세부 사항이 개선되었고 사소한 실수들이 수정되었다.

## 2023년 4월
%%%
tag := none
%%%

이번 릴리스는 전술(tactic)을 사용한 증명(proof) 작성에 관한 막간(interlude)과, 성능(performance) 및 비용 모델(cost model)에 대한 논의를 종료 증명(proof of termination) 및 프로그램 동치(program equivalence) 증명과 결합하는 마지막 장(chapter)을 추가한다.
이 릴리스는 최종 릴리스 직전의 마지막 릴리스이다.

## 2023년 3월
%%%
tag := none
%%%

이번 릴리스는 의존 타입(dependent types)과 색인된 계열(indexed family)로 프로그래밍하는 장을 추가한다.

## 2023년 1월
%%%
tag := none
%%%

이번 릴리스는 {kw}`do` 표기법(do-notation)에서 사용할 수 있는 명령형(imperative) 기능을 설명하는 모나드 변환자(monad transformer) 장을 추가한다.

## 2022년 12월
%%%
tag := none
%%%

이번 릴리스는 적용 가능 함자(applicative functor)에 관한 장을 추가하며, 구조체(structure)와 타입 클래스(type class)도 더 자세히 설명한다.
여기에 더해 모나드(monad)에 대한 설명도 개선되었다.
2022년 12월 릴리스는 겨울 휴가 때문에 2023년 1월까지 미뤄졌다.

## 2022년 11월
%%%
tag := none
%%%
이번 릴리스는 모나드(monad)로 프로그래밍하는 장을 추가한다. 또한 강제 변환(coercion) 절에 있는 JSON 사용 예제가 전체 코드를 포함하도록 업데이트되었다.

## 2022년 10월
%%%
tag := none
%%%
이번 릴리스는 타입 클래스(type class) 장을 완성한다. 또한 타입 클래스 장 바로 앞에 명제(proposition), 증명(proof), 전술(tactic)을 소개하는 짧은 막간(interlude)이 추가되었다. 이 개념들에 조금이라도 익숙하면 표준 라이브러리(standard library)의 일부 타입 클래스를 이해하는 데 도움이 되기 때문이다.

## 2022년 9월
%%%
tag := none
%%%
이번 릴리스는 연산자(operator)의 오버로드(overload)와 코드 조직 및 라이브러리 구조화의 중요한 수단인 Lean의 타입 클래스(type class)에 관한 장의 전반부를 추가한다. 또한 Lean의 stream API 변경 사항을 반영하도록 두 번째 장이 업데이트되었다.

## 2022년 8월
%%%
tag := none
%%%
이번 세 번째 공개 릴리스(public release)는 프로그램을 컴파일하고 실행하는 방법과 부수 효과(side effect)에 대한 Lean의 모델(model)을 설명하는 두 번째 장을 추가한다.

## 2022년 7월
%%%
tag := none
%%%
두 번째 공개 릴리스는 첫 번째 장을 완성한다.

## 2022년 6월
%%%
tag := none
%%%
이것이 첫 번째 공개 릴리스였으며, 서론과 첫 번째 장의 일부로 이루어져 있었다.


# 저자 소개
%%%
tag := "about-the-author"
%%%

David Thrane Christiansen은 20년 동안 함수형 언어(functional language)를 사용해 왔고, 10년 동안 의존 타입(dependent types)을 사용해 왔다.
그는 Daniel P. Friedman과 함께 의존 타입 이론(dependent type theory)의 핵심 아이디어를 소개하는 입문서 [_The Little Typer_](https://thelittletyper.com/)를 집필했다.
그는 코펜하겐 IT University에서 박사학위(Ph.D.)를 받았다.
학업 기간 동안 그는 Idris 언어의 첫 번째 버전에 주요 기여자로 참여했다.
학계를 떠난 뒤에는 미국 오리건주 포틀랜드의 Galois와 덴마크 코펜하겐의 Deon Digital에서 소프트웨어 개발자(software developer)로 일했으며, Haskell Foundation의 Executive Director를 지냈다.
이 글을 쓰는 시점에 그는 [Lean Focused Research Organization](https://lean-fro.org)에서 Lean 개발에 전일제로 종사하고 있다.

# 라이선스(license)
%%%
tag := "license"
%%%

{creativeCommons}

이 책의 원본은 David Thrane Christiansen이 Microsoft Corporation과의 계약에 따라 집필했으며, Microsoft는 이를 Creative Commons Attribution 4.0 International License로 아낌없이 공개했다.
현재 버전은 최신 Lean 버전의 변경 사항을 반영하기 위해 저자가 원본을 수정한 것이다.
변경 사항에 대한 자세한 설명은 책의 [소스 코드 저장소(source code repository)](https://github.com/leanprover/fp-lean/)에서 확인할 수 있다.
