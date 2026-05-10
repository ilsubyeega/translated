import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean


set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Intro"

#doc (Manual) "요약" =>
%%%
tag := "getting-to-know-summary"
%%%

# 식 평가하기
%%%
tag := none
%%%

Lean에서는 식(expression)이 평가될 때 계산(computation)이 일어난다.
이는 일반적인 수학적 식의 규칙을 따른다. 즉, 부분식(sub-expression)은 일반적인 연산 순서에 따라 값으로 치환되고, 마침내 전체 식이 하나의 값이 될 때까지 이 과정이 계속된다.
{kw}`if`나 {kw}`match`를 평가할 때는 조건(condition)이나 매치 대상(match subject)의 값이 먼저 구해질 때까지 각 분기(branch)에 있는 식은 평가되지 않는다.

변수(variable)는 한 번 값이 주어지면 결코 바뀌지 않는다.
수학과 비슷하지만 대부분의 프로그래밍 언어와는 다르게, Lean의 변수는 새로운 값을 써 넣을 수 있는 주소(address)가 아니라 단순히 값을 위한 자리표시자(placeholder)이다.
변수의 값은 {kw}`def`를 이용한 전역 정의(global definition), {kw}`let`을 이용한 지역 정의(local definition), 함수(function)의 이름 붙은 인수(named argument), 혹은 패턴 매칭(pattern matching)에서 올 수 있다.

# 함수
%%%
tag := none
%%%

Lean에서 함수는 일급 값(first-class value)이다. 즉, 다른 함수에 인수로 전달되고, 변수에 저장되며, 다른 어떤 값과 마찬가지로 사용될 수 있다.
모든 Lean 함수는 정확히 하나의 인수(argument)를 받는다.
둘 이상의 인수를 받는 함수를 표현하기 위해 Lean은 커링(currying)이라는 기법을 사용한다. 첫 번째 인수를 제공하면 나머지 인수를 기대하는 함수가 반환되는 방식이다.
인수를 받지 않는 함수를 표현할 때 Lean은 가장 정보가 적은 인수 타입인 {moduleName}`Unit` 타입을 사용한다.

함수를 만드는 주요 방법은 세 가지이다.
1. 익명 함수(anonymous function)는 {kw}`fun`을 사용해 쓴다.
   예를 들어 {anchorName fragments}`Point`의 필드를 서로 바꾸는 함수는 {anchorTerm swapLambda}`fun (point : Point) => { x := point.y, y := point.x : Point }`처럼 쓸 수 있다.
2. 아주 단순한 익명 함수는 괄호 안에 하나 이상의 가운데 점(centered dot) {anchorTerm subOneDots}`·`을 놓아 쓴다.
   각각의 가운데 점은 함수의 인수가 되고, 괄호는 함수 본문(body)의 경계를 정한다.
   예를 들어 인수에서 1을 빼는 함수는 {anchorTerm subOneDots}`fun x => x - 1` 대신 {anchorTerm subOneDots}`(· - 1)`로 쓸 수 있다.
3. 함수는 인수 목록(argument list)을 덧붙이거나 패턴 매칭 표기(pattern-matching notation)를 사용하여 {kw}`def` 또는 {kw}`let`으로 정의할 수 있다.

# 타입
%%%
tag := none
%%%

Lean은 모든 식이 타입(type)을 가지는지 검사한다.
{anchorName fragments}`Int`, {anchorName fragments}`Point`, {anchorTerm fragments}`{α : Type} → Nat → α → List α`, {anchorTerm fragments}`Option (String ⊕ (Nat × String))` 같은 타입은, 어떤 식이 결국 가질 수 있는 값을 설명한다.
다른 언어들처럼 Lean의 타입도 프로그램에 대한 가벼운 명세(lightweight specification)를 표현할 수 있고, Lean 컴파일러가 이를 검사하므로 특정 종류의 단위 테스트(unit test)가 불필요해진다.
하지만 대부분의 언어와 달리 Lean의 타입은 임의의 수학(arbitrary mathematics)까지 표현할 수 있어서, 프로그래밍과 정리 증명(theorem proving)의 세계를 하나로 묶는다.
이 책에서는 Lean을 정리 증명에 사용하는 일은 대체로 범위 밖이지만, _[Theorem Proving in Lean 4](https://leanprover.github.io/theorem_proving_in_lean4/)_ 에서 이 주제에 대한 더 많은 정보를 얻을 수 있다.

어떤 식은 여러 타입을 가질 수 있다.
예를 들어 {lit}`3`은 {anchorName fragments}`Int`일 수도 있고 {anchorName fragments}`Nat`일 수도 있다.
Lean에서는 이것을 같은 것에 두 개의 타입이 붙는 것으로 이해하기보다, 동일한 방식으로 쓰였을 뿐 서로 다른 두 식—하나는 {anchorName fragments}`Nat`, 다른 하나는 {anchorName fragments}`Int` 타입을 갖는 식—으로 이해해야 한다.

Lean은 때때로 타입을 자동으로 판정할 수 있지만, 종종 사용자가 직접 타입을 제공해야 한다.
이는 Lean의 타입 시스템이 매우 표현력이 풍부하기 때문이다.
Lean이 타입을 찾을 수 있을 때조차도, 원하는 타입을 찾지 못할 수 있다. 예를 들어 {lit}`3`을 {anchorName fragments}`Int`로 쓰고 싶어도 추가 제약(constraint)이 없으면 Lean은 그것에 {anchorName fragments}`Nat` 타입을 줄 것이다.
일반적으로는 대부분의 타입을 명시적으로 써 두고, 정말 자명한 타입만 Lean에게 맡기는 편이 좋다.
이렇게 하면 Lean의 오류 메시지가 좋아지고, 프로그래머의 의도도 더 분명해진다.

어떤 함수나 데이터형은 타입을 인수로 받는다.
이를 _다형적(polymorphic)_ 이라고 한다.
다형성(polymorphism)은 리스트의 원소가 어떤 타입인지 신경 쓰지 않고 리스트 길이를 계산하는 프로그램 같은 것을 가능하게 한다.
Lean에서는 타입이 일급이므로, 다형성을 위해 별도의 특별한 문법이 필요 없고, 타입도 다른 인수처럼 전달한다.
함수 타입에서 인수에 이름을 붙이면 이후의 타입이 그 이름을 언급할 수 있고, 함수가 실제 인수에 적용되면 그 결과 항(term)의 타입은 인수 이름을 실제 값으로 치환하여 구한다.

# 구조체와 귀납적 타입
%%%
tag := none
%%%

{kw}`structure` 또는 {kw}`inductive` 기능을 사용하면 Lean에 완전히 새로운 데이터형(datatype)을 도입할 수 있다.
이 새로운 타입들은 정의가 같더라도 다른 어떤 타입과도 동등(equivalent)하다고 간주되지 않는다.
데이터형에는 그 값이 어떤 방식으로 구성될 수 있는지를 설명하는 _생성자(constructor)_ 가 있으며, 각각의 생성자는 일정 수의 인수를 받는다.
Lean의 생성자는 객체지향 언어(object-oriented language)의 생성자와 같지 않다. Lean의 생성자는 할당된 객체를 초기화하는 능동적 코드(active code)가 아니라, 데이터를 담는 비활성 저장소(inert holder)이다.

보통 {kw}`structure`는 곱 타입(product type)(즉 임의 개수의 인수를 받는 생성자가 하나뿐인 타입)을 도입하는 데 쓰고, {kw}`inductive`는 합 타입(sum type)(즉 구별되는 생성자가 여러 개인 타입)을 도입하는 데 쓴다.
{kw}`structure`로 정의된 데이터형은 각 필드마다 접근자 함수(accessor function)를 하나씩 제공받는다.
구조체와 귀납적 데이터형은 모두 패턴 매칭으로 소비될 수 있으며, 이때 생성자를 호출할 때 쓰는 문법의 일부를 사용하여 생성자 안에 저장된 값을 노출(expose)한다.
패턴 매칭은 값을 만드는 법을 안다는 것이 곧 그 값을 소비하는 법도 안다는 뜻이 되게 해 준다.

# 재귀
%%%
tag := none
%%%

정의가 자기 자신의 이름을 정의 내부에서 사용할 때 그 정의를 재귀적(recursive)이라고 한다.
Lean은 프로그래밍 언어일 뿐 아니라 상호작용 정리 증명기(interactive theorem prover)이기도 하므로, 재귀 정의에는 몇 가지 제약(restriction)이 있다.
Lean의 논리(logical) 측면에서 순환 정의(circular definition)는 논리적 비일관성(logical inconsistency)을 초래할 수 있다.

재귀 정의가 Lean의 논리적 측면을 해치지 않도록 보장하기 위해, Lean은 모든 재귀 함수가 어떤 인수로 호출되더라도 종료(terminate)한다는 사실을 증명할 수 있어야 한다.
실제로 이는 재귀 호출이 모두 입력의 구조적으로 더 작은 조각(structurally smaller piece)에 대해 수행되어 항상 기저 사례(base case)를 향해 나아가도록 하거나, 사용자가 함수가 항상 종료한다는 다른 증거(evidence)를 제공해야 함을 뜻한다.
마찬가지로 재귀적 귀납 타입(recursive inductive type)은 자기 타입 _에서_ 함수(function)를 인수로 받는 생성자를 가질 수 없다. 그렇게 되면 종료하지 않는 함수(non-terminating function)를 부호화할 수 있기 때문이다.
