import VersoManual
import FPLean.Examples
import FPLean.FunctorApplicativeMonad.Inheritance
import FPLean.FunctorApplicativeMonad.Applicative
import FPLean.FunctorApplicativeMonad.ApplicativeContract
import FPLean.FunctorApplicativeMonad.Alternative
import FPLean.FunctorApplicativeMonad.Universes
import FPLean.FunctorApplicativeMonad.Complete
import FPLean.FunctorApplicativeMonad.Summary


open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.FunctorApplicativeMonad"

#doc (Manual) "함자, 적용적 함자, 그리고 모나드" =>

{anchorTerm FunctorPair}`Functor`와 {moduleName}`Monad`는 둘 다 여전히 타입 인수(type argument)를 기다리고 있는 타입에 대한 연산(operation)을 설명한다.
이를 이해하는 한 가지 방법은 {anchorTerm FunctorPair}`Functor`가 내부 데이터를 변환할 수 있는 컨테이너(container)를 설명하고, {moduleName}`Monad`가 부수 효과(side effect)를 가진 프로그램의 인코딩(encoding)을 설명한다고 보는 것이다.
하지만 이런 이해만으로는 충분하지 않다.
예를 들어 {moduleName}`Option`은 {moduleName}`Functor`와 {moduleName}`Monad`에 대한 인스턴스(instance)를 모두 가지며, 동시에 선택적 값(optional value) _이자_ 값을 반환하지 못할 수도 있는 계산(computation)을 나타낸다.

데이터 구조(data structure)의 관점에서 보면 {anchorName AlternativeOption}`Option`은 nullable 타입이나 최대 한 개의 항목만 담을 수 있는 리스트(list)와 조금 비슷하다.
제어 구조(control structure)의 관점에서 보면 {anchorName AlternativeOption}`Option`은 결과 없이 조기 종료(early termination)할 수도 있는 계산을 나타낸다.
보통 {anchorName FunctorValidate}`Functor` 인스턴스를 사용하는 프로그램은 {anchorName AlternativeOption}`Option`을 데이터 구조로 생각하는 것이 가장 쉽고, {anchorName MonadExtends}`Monad` 인스턴스를 사용하는 프로그램은 {anchorName AlternativeOption}`Option`을 조기 실패(early failure)를 허용하는 장치로 생각하는 것이 가장 쉽다. 그러나 이 두 관점을 모두 유창하게 활용하는 법을 배우는 것은 함수형 프로그래밍에 능숙해지는 데 중요한 부분이다.

함자(functor)와 모나드(monad) 사이에는 더 깊은 관계가 있다.
사실 _모든 모나드는 함자다(every monad is a functor)_ .
다르게 말하면, 모든 함자가 모나드는 아니므로 모나드 추상화(monad abstraction)가 함자 추상화(functor abstraction)보다 더 강력하다는 뜻이다.
또한 _적용적 함자(applicative functor)_ 라는 추가적인 중간 추상화(intermediate abstraction)가 있는데, 이는 많은 흥미로운 프로그램을 작성할 수 있을 만큼 충분한 힘을 가지면서도 {anchorName MonadExtends}`Monad` 인터페이스를 사용할 수 없는 라이브러리(library)도 허용한다.
타입 클래스 {anchorName ApplicativeValidate}`Applicative`는 적용적 함자의 오버로드 가능한 연산(overloadable operation)을 제공한다.
모든 모나드는 적용적 함자이고, 모든 적용적 함자는 함자이지만, 그 역(converse)은 성립하지 않는다.

{include 1 FPLean.FunctorApplicativeMonad.Inheritance}

{include 1 FPLean.FunctorApplicativeMonad.Applicative}

{include 1 FPLean.FunctorApplicativeMonad.ApplicativeContract}

{include 1 FPLean.FunctorApplicativeMonad.Alternative}

{include 1 FPLean.FunctorApplicativeMonad.Universes}

{include 1 FPLean.FunctorApplicativeMonad.Complete}

{include 1 FPLean.FunctorApplicativeMonad.Summary}
