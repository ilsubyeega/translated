import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.SpecialTypes"

#doc (Manual) "특수 타입(Special Types)" =>
%%%
tag := "runtime-special-types"
%%%

메모리(memory) 안에서 데이터가 어떻게 표현되는지 이해하는 일은 매우 중요하다.
보통은 데이터형(datatype)의 정의로부터 그 표현을 이해할 수 있다.
각 생성자(constructor)는 태그(tag)와 참조 개수(reference count)를 포함하는 헤더(header)를 가진 메모리 객체(object)에 대응한다.
생성자의 인수들은 다른 객체를 가리키는 포인터(pointer)로 표현된다.
다시 말해 {anchorName all}`List`는 정말로 연결 리스트(linked list)이고, {kw}`structure`에서 필드(field)를 꺼내는 일은 정말로 포인터를 하나 따라가는 작업이다.

하지만 이 규칙에는 몇 가지 중요한 예외(exception)가 있다.
여러 타입은 컴파일러에 의해 특별히 취급된다.
예를 들어 타입 {anchorName all}`UInt32`는 논리적으로는 {anchorTerm all}`Fin (2 ^ 32)`로 정의되지만, 실행 시(run-time)에는 기계 워드(machine word)에 기반한 실제 원시(native) 구현으로 대체된다.
마찬가지로 {anchorName all}`Nat`의 정의는 {anchorTerm all}`List Unit`와 비슷한 구현을 암시하지만, 실제 실행 시 표현은 충분히 작은 수에 대해서는 즉시 기계 워드(immediate machine word)를 사용하고, 더 큰 수에 대해서는 효율적인 arbitrary-precision 산술 라이브러리를 사용한다.
Lean 컴파일러는 패턴 매칭(pattern matching)을 사용하는 정의를 이 표현에 맞는 적절한 연산으로 번역하며, 덧셈(addition)이나 뺄셈(subtraction) 같은 연산 호출은 기반 산술 라이브러리의 빠른 연산으로 연결된다.
그렇지 않다면 덧셈이 피연산자(addend)의 크기에 선형(linear) 시간이 걸려서는 안 되기 때문이다.

일부 타입이 특별한 표현을 가진다는 사실은, 그런 타입을 다룰 때 주의가 필요하다는 뜻이기도 하다.
이 타입들 대부분은 컴파일러가 특별히 다루는 {kw}`structure` 형태다.
이 구조체들에서는 생성자나 필드 접근자(accessor)를 직접 사용하는 순간, 증명(proof)에는 편리하지만 느린 표현으로의 값비싼 변환(conversion)이 일어날 수 있다.
예를 들어 {anchorName all}`String`은 문자 리스트(list of characters)를 담는 구조체로 정의되지만, 문자열의 실제 실행 시 표현은 문자 포인터의 연결 리스트가 아니라 UTF-8이다.
생성자를 문자 리스트에 적용하면 그것을 UTF-8로 인코딩한 바이트 배열(byte array)이 만들어지고, 구조체의 필드에 접근하면 UTF-8 표현을 디코드(decoding)하고 연결 리스트를 할당(allocate)하는 데 문자열 길이에 선형인 시간이 든다.
배열(array)도 비슷하다.
논리적 관점(logical perspective)에서 배열은 배열 원소의 리스트를 담는 구조체지만, 실행 시 표현은 동적 크기 배열(dynamically-sized array)이다.
실행 시에는 생성자가 리스트를 배열로 바꾸고, 필드 접근자는 배열로부터 연결 리스트를 할당한다.
다양한 배열 연산은 컴파일러에 의해 더 효율적인 버전으로 대체되며, 가능하면 새 배열을 할당하지 않고 기존 배열을 수정(mutate)한다.

타입 그 자체와 명제(proposition)의 증명들은 컴파일된 코드(compiled code)에서 완전히 소거(erased)된다.
다시 말해, 이들은 공간을 전혀 차지하지 않으며 증명의 일부로 수행되었을 수도 있는 계산도 마찬가지로 모두 지워진다.
이는 문자열과 배열을 귀납적으로 정의된 리스트처럼 다루는 편리한 인터페이스(interface)를 증명에서 활용할 수 있다는 뜻이다. 예를 들어 그 위에서 귀납법(induction)을 사용해 성질을 증명할 수도 있다. 그렇게 해도 프로그램이 실행될 때 느린 변환 단계가 추가되지는 않는다.
이 내장 타입들에 대해서는, 데이터의 논리적으로 편리한 표현이 곧 프로그램의 속도 저하를 뜻하지 않는다.

구조체 타입이 타입도 아니고 증명도 아닌 필드(non-type non-proof field)를 단 하나만 가지면, 실행 시에는 생성자 자체가 사라지고 그 유일한 인수로 대체된다.
즉, 서브타입(subtype)은 추가 간접 참조(indirection) 계층 없이 바탕 타입(underlying type)과 완전히 똑같이 표현된다.
마찬가지로 {anchorName all}`Fin`은 메모리 안에서는 그냥 {anchorName all}`Nat`일 뿐이며, 단일 필드 구조체(single-field structure)를 사용하면 성능 손실(performance penalty) 없이 서로 다른 용도의 {anchorName all}`Nat`나 {anchorName all}`String`을 구분해서 추적할 수 있다.
생성자가 타입도 아니고 증명도 아닌 인수를 하나도 갖지 않으면, 그 생성자 역시 사라지고 원래 포인터가 있을 자리에 상수 값(constant value)으로 대체된다.
즉, {anchorName all}`true`, {anchorName all}`false`, {anchorName all}`none`은 힙(heap)에 할당된 객체를 가리키는 포인터가 아니라 상수 값이다.


다음 타입들은 특별한 표현을 가진다.

:::table +header
*
  * 타입(Type)
  * 논리적 표현(Logical representation)
  * 실행 시 표현(Run-time Representation)

*
  * {anchorName all}`Nat`
  * 각 {anchorTerm all}`Nat.succ`에서 하나의 포인터를 가지는 단항 표현(unary)
  * 효율적인 arbitrary-precision 정수

*
  * {anchorName all}`Int`
  * 양수/음수 값을 위한 생성자를 가진 합 타입(sum type), 각 생성자는 {anchorName all}`Nat`를 포함
  * 효율적인 arbitrary-precision 정수

*
  * {anchorTerm all}`BitVec w`
  * 적절한 경계 $`2^w`$를 갖는 {anchorName all}`Fin`
  * 효율적인 arbitrary-precision 정수

*
  * {anchorName all}`UInt8`, {anchorName all}`UInt16`, {anchorName all}`UInt32`, {anchorName all}`UInt64`, {anchorName all}`USize`
  * 올바른 폭(width)을 가진 비트벡터(bitvector)
  * 고정 정밀도 기계 정수(fixed-precision machine integer)

*
  * {anchorName all}`Int8`, {anchorName all}`Int16`, {anchorName all}`Int32`, {anchorName all}`Int64`, {anchorName all}`ISize`
  * 같은 폭을 가진 부호 없는 정수를 감싼 형태(wrapped unsigned integer)
  * 고정 정밀도 기계 정수

*
  * {anchorName all}`Char`
  * 올바른 코드 포인트(code point)라는 증명과 짝지어진 {anchorName all}`UInt32`
  * 보통의 문자(character)

*
  * {anchorName all}`String`
  * {anchorTerm all}`List Char`를 {anchorTerm StringDetail}`data`라는 필드에 담는 구조체
  * UTF-8 인코딩 문자열

*
  * {anchorTerm sequences}`Array α`
  * {anchorName sequences}`toList`라는 필드에 {anchorTerm sequences}`List α`를 담는 구조체
  * {anchorName sequences}`α` 값에 대한 포인터를 조밀하게 저장한 배열(packed array)

*
  * {anchorTerm all}`Sort u`
  * 하나의 타입(type)
  * 완전히 소거됨

*
  * 명제의 증명들(Proofs of propositions)
  * 증거 타입(type of evidence)으로 보았을 때 그 명제가 암시하는 데이터
  * 완전히 소거됨
:::


# 연습문제(Exercise)
%%%
tag := "runtime-special-types-exercise"
%%%

{ref "positive-numbers"}[{anchorName Pos (module := Examples.Classes)}`Pos`의 정의]는 {anchorName all}`Nat`를 효율적인 타입으로 컴파일하는 Lean의 장점을 활용하지 못한다.
실행 시에는 사실상 연결 리스트와 같다.
대신 서브타입(subtype)을 정의하면, {ref "subtypes"}[서브타입의 첫 절]에서 설명한 방식으로 Lean의 빠른 {anchorName all}`Nat` 타입을 내부 표현으로 사용할 수 있다.
실행 시에는 증명(proof)이 소거된다.
그리고 이렇게 얻은 구조체는 데이터 필드가 하나뿐이므로, 그 필드와 동일하게 표현된다.
즉, 이 새로운 {anchorName Pos (module := Examples.Classes)}`Pos` 표현은 {anchorName all}`Nat`의 표현과 완전히 같다.

정리(theorem) {anchorTerm all}`∀ {n k : Nat}, n ≠ 0 → k ≠ 0 → n + k ≠ 0`를 증명한 뒤, 이 새로운 {anchorName Pos (module := Examples.Classes)}`Pos` 표현에 대해 {anchorName all}`ToString`, {anchorName all}`Add` 인스턴스를 정의하라.
그다음 필요한 정리를 추가로 증명하면서 {anchorName all}`Mul` 인스턴스도 정의하라.
