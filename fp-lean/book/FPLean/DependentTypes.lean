import VersoManual
import FPLean.Examples

import FPLean.DependentTypes.IndexedFamilies
import FPLean.DependentTypes.UniversePattern
import FPLean.DependentTypes.TypedQueries
import FPLean.DependentTypes.IndicesParametersUniverses
import FPLean.DependentTypes.Pitfalls
import FPLean.DependentTypes.Summary

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.DependentTypes"

#doc (Manual) "의존 타입으로 프로그래밍하기" =>

대부분의 정적 타입 언어(statically-typed programming language)에서는 타입의 세계와 프로그램의 세계 사이에 밀봉된 경계(hermetic seal)가 있다.
타입과 프로그램은 서로 다른 문법(grammar)을 가지며 서로 다른 시점에 사용된다.
타입은 보통 컴파일 시점(compile time)에 프로그램이 어떤 불변식(invariant)을 지키는지 검사하는 데 사용된다.
프로그램은 실행 시점(run time)에 실제 계산(computation)을 수행하는 데 사용된다.
둘이 상호작용하는 경우도 대개 “instance-of” 검사나 캐스팅 연산자(casting operator)처럼, 원래는 알 수 없던 정보를 타입 검사기(type checker)에 제공하고 이를 실행 시점에 검증하는 형태다.
즉, 상호작용은 타입이 프로그램의 세계 안으로 삽입되어 제한된 실행 시점 의미(run-time meaning)를 얻게 되는 방식으로 이루어진다.

Lean은 이런 엄격한 분리를 강요하지 않는다.
Lean에서는 프로그램이 타입을 계산할 수 있고, 타입 안에 프로그램이 들어갈 수도 있다.
프로그램을 타입 안에 배치하면 그 완전한 계산 능력(computational power)을 컴파일 시점에 활용할 수 있고, 함수가 타입을 반환할 수 있다는 점은 타입을 프로그래밍 과정의 일급 참여자(first-class participant)로 만든다.

_의존 타입(dependent type)_ 은 비타입 식(non-type expression)을 포함하는 타입이다.
의존 타입의 흔한 원천은 함수의 이름 붙은 인수(named argument)다.
예를 들어 함수 {anchorName natOrStringThree}`natOrStringThree`는 자신이 받은 {anchorName natOrStringThree}`Bool` 값에 따라 자연수(natural number)나 문자열(string) 중 하나를 반환한다.

```anchor natOrStringThree
def natOrStringThree (b : Bool) : if b then Nat else String :=
  match b with
  | true => (3 : Nat)
  | false => "three"
```

의존 타입의 다른 예로는 다음이 있다.
 * {ref "polymorphism"}[다형성(polymorphism) 입문 절]에는 {anchorName posOrNegThree (module:= Examples.Intro)}`posOrNegThree`가 있는데, 여기서는 함수의 반환 타입이 인수의 값에 의존한다.
 * {ref "literal-numbers"}[{anchorName OfNat (module := Examples.Classes)}`OfNat` 타입 클래스(type class)]는 사용 중인 특정 자연수 리터럴(natural number literal)에 의존한다.
 * 검증기(validator) 예제에서 사용한 {ref "validated-input"}[{anchorName CheckedInput (module := Examples.FunctorApplicativeMonad)}`CheckedInput` 구조체(structure)]는 검증이 수행된 연도(year)에 의존한다.
 * {ref "subtypes"}[부분 타입(subtype)]은 특정 값(value)을 참조하는 명제(proposition)를 포함한다.
 * {ref "props-proofs-indexing"}[배열 인덱싱 표기(array indexing notation)]의 타당성을 결정하는 명제를 포함하여, 사실상 거의 모든 흥미로운 명제는 값을 포함하는 타입이며, 따라서 의존 타입이다.

의존 타입은 타입 시스템(type system)의 힘을 크게 높여 준다.
인수 값에 따라 분기하는 반환 타입의 유연성은, 다른 타입 시스템에서는 쉽게 타입을 붙일 수 없는 프로그램을 작성할 수 있게 해 준다.
동시에 의존 타입은 타입 시그니처(type signature)가 함수에서 반환될 수 있는 값을 제한할 수 있게 하여, 강력한 불변식(strong invariant)을 컴파일 시점에 강제할 수 있게 한다.

하지만 의존 타입으로 프로그래밍하는 일은 꽤 복잡할 수 있고, 함수형 프로그래밍(functional programming)을 넘어서는 별도의 기술 집합(skill set)을 요구한다.
표현력 높은 명세(expressive specification)는 충족하기가 어려울 수 있고, 스스로를 복잡한 상황에 얽어매어 프로그램을 끝내지 못할 실제 위험도 있다.
반면 이 과정은 새로운 이해를 낳을 수 있고, 그 이해는 충족 가능한 더 세련된 타입(refined type)으로 표현될 수 있다.
이 장은 의존 타입 프로그래밍(dependently typed programming)의 표면만 살짝 훑을 뿐이지만, 이 주제는 그 자체로 책 한 권이 필요할 만큼 깊다.

{include 1 FPLean.DependentTypes.IndexedFamilies}

{include 1 FPLean.DependentTypes.UniversePattern}

{include 1 FPLean.DependentTypes.TypedQueries}

{include 1 FPLean.DependentTypes.IndicesParametersUniverses}

{include 1 FPLean.DependentTypes.Pitfalls}

{include 1 FPLean.DependentTypes.Summary}
