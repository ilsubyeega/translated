import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Classes"

set_option pp.rawOnError true



#doc (Manual) "타입 클래스와 다형성(Type Classes and Polymorphism)" =>
%%%
tag := "tc-polymorphism"
%%%

주어진 함수의 _어떤_ 오버로딩(overloading)에 대해서도 동작하는 함수를 작성하는 일은 유용할 수 있다.
예를 들어 {anchorTerm printlnType}`IO.println`은 {anchorTerm printlnType}`ToString` 인스턴스를 가진 어떤 타입에 대해서도 동작한다.
이는 필요한 인스턴스를 대괄호(square brackets)로 둘러싸 표시한다. 즉 {anchorTerm printlnType}`IO.println`의 타입은 {anchorTerm printlnType}`{α : Type} → [ToString α] → α → IO Unit`이다.
이 타입은 {anchorTerm printlnType}`IO.println`이 타입 {anchorTerm printlnType}`α`의 인수를 받는데, 이 타입은 Lean이 자동으로 결정해야 하며, 동시에 {anchorTerm printlnType}`α`에 대한 {anchorTerm printlnType}`ToString` 인스턴스가 사용 가능해야 한다는 뜻이다.
그리고 결과로 {anchorTerm printlnType}`IO` 동작(action)을 반환한다.


# 다형 함수의 타입 확인하기(Checking Polymorphic Functions' Types)
%%%
tag := "checking-polymorphic-types"
%%%

암시적 인수(implicit argument)를 받거나 타입 클래스를 사용하는 함수의 타입을 확인하려면 약간의 추가 문법이 필요하다.
단순히 다음처럼 쓰면
```anchor printlnMetas
#check (IO.println)
```
메타변수(metavariable)가 포함된 타입이 나온다.
```anchorInfo printlnMetas
IO.println : ?m.2620 → IO Unit
```
이는 Lean이 암시적 인수를 최대한 스스로 찾아내려 하기 때문이며, 메타변수가 남아 있다는 것은 아직 타입 정보(type information)가 충분하지 않아 그 작업을 끝내지 못했다는 뜻이다.
함수의 시그니처(signature)를 이해하려면 함수 이름 앞에 at 기호(at-sign) {anchorTerm printlnNoMetas}`@`를 붙여 이 기능을 끌 수 있다.
```anchor printlnNoMetas
#check @IO.println
```
```anchorInfo printlnNoMetas
@IO.println : {α : Type u_1} → [ToString α] → α → IO Unit
```
여기서 {lit}`Type` 뒤의 {lit}`u_1`은 아직 소개하지 않은 Lean 기능을 사용한 것이다.
지금은 {lit}`Type`의 이런 매개변수(parameter)는 무시해도 된다.

# 인스턴스 암시 인수(instance implicit)를 갖는 다형 함수 정의하기
%%%
tag := "defining-polymorphic-functions-with-instance-implicits"
%%%

:::paragraph
리스트의 모든 원소를 더하는 함수에는 두 개의 인스턴스가 필요하다. {moduleName}`Add`는 원소들을 더할 수 있게 해 주고, {anchorTerm ListSum}`0`에 대한 {moduleName}`OfNat` 인스턴스는 빈 리스트(empty list)에 대해 반환할 적절한 값(value)을 제공한다.

```anchor ListSum
def List.sumOfContents [Add α] [OfNat α 0] : List α → α
  | [] => 0
  | x :: xs => x + xs.sumOfContents
```
이 함수는 {anchorTerm ListSum}`OfNat α 0` 대신 {anchorTerm ListSumZ}`Zero α` 요구사항(requirement)을 사용해서도 정의할 수 있다.
둘은 동등하지만, {anchorTerm ListSumZ}`Zero α`가 읽기 더 쉬울 때가 있다.

```anchor ListSumZ
def List.sumOfContents [Add α] [Zero α] : List α → α
  | [] => 0
  | x :: xs => x + xs.sumOfContents
```
:::

:::paragraph

이 함수는 {anchorTerm fourNats}`Nat` 리스트에는 사용할 수 있다.

```anchor fourNats
def fourNats : List Nat := [1, 2, 3, 4]
```
```anchor fourNatsSum
#eval fourNats.sumOfContents
```
```anchorInfo fourNatsSum
10
```
하지만 {anchorTerm fourPos}`Pos` 숫자의 리스트에는 사용할 수 없다.

```anchor fourPos
def fourPos : List Pos := [1, 2, 3, 4]
```
```anchor fourPosSum
#eval fourPos.sumOfContents
```
```anchorError fourPosSum
합성(synthesize)에 실패했습니다
  Zero Pos

힌트(Hint): `set_option diagnostics true` 명령을 사용하면 추가 진단 정보(additional diagnostic information)를 볼 수 있을 수 있습니다.
```
Lean 표준 라이브러리에는 이 함수가 이미 포함되어 있으며, 이름은 {moduleName}`List.sum`이다.

:::

대괄호 안에 필요한 인스턴스를 적는 방식은 _인스턴스 암시 인수(instance implicit)_ 라고 부른다.
내부적으로는 모든 타입 클래스가 오버로드된 연산(operation)마다 하나의 필드(field)를 가진 구조체(structure)를 정의한다.
인스턴스는 그 구조체 타입의 값이며, 각 필드에는 구현(implementation)이 들어 있다.
호출 위치(call site)에서 Lean은 각 인스턴스 암시 인수에 대해 전달할 인스턴스 값을 찾아낼 책임이 있다.
일반 암시 인수와 인스턴스 암시 인수의 가장 중요한 차이는, Lean이 인수 값을 찾는 전략(strategy)에 있다.
일반 암시 인수의 경우 Lean은 _단일화(unification)_ 라는 기법을 사용하여, 프로그램이 타입 검사기(type checker)를 통과하게 만드는 하나의 고유한 인수 값을 찾는다.
이 과정은 함수 정의와 호출 위치에 등장한 구체적인 타입에만 의존한다.
반면 인스턴스 암시 인수의 경우 Lean은 내장된 인스턴스 표(table)를 조회한다.

{anchorName OfNatPos}`Pos`에 대한 {anchorTerm OfNatPos}`OfNat` 인스턴스가 자연수 {anchorName OfNatPos}`n`을 자동 암시 인수(automatic implicit argument)로 받았던 것처럼, 인스턴스 자신도 또 다른 인스턴스 암시 인수를 받을 수 있다.
{ref "polymorphism"}[다형성(polymorphism) 절]에서는 다음과 같은 다형 점(point) 타입을 소개했다.

```anchor PPoint
structure PPoint (α : Type) where
  x : α
  y : α
```
점의 덧셈(addition)은 내부 {anchorName PPoint}`x`, {anchorName PPoint}`y` 필드를 각각 더해야 한다.
따라서 {anchorName AddPPoint}`PPoint`에 대한 {anchorName AddPPoint}`Add` 인스턴스를 만들려면, 그 필드의 타입에 대한 {anchorName AddPPoint}`Add` 인스턴스가 필요하다.
즉, {anchorName AddPPoint}`PPoint`에 대한 {anchorName AddPPoint}`Add` 인스턴스는 {anchorName AddPPoint}`α`에 대한 또 하나의 {anchorName AddPPoint}`Add` 인스턴스를 요구한다.

```anchor AddPPoint
instance [Add α] : Add (PPoint α) where
  add p1 p2 := { x := p1.x + p2.x, y := p1.y + p2.y }
```
Lean이 두 점의 덧셈을 만나면 이 인스턴스를 검색해서 찾아낸다.
그 다음으로 {anchorTerm AddPPoint}`Add α` 인스턴스를 다시 한 번 검색한다.

이런 방식으로 구성된 인스턴스 값은 타입 클래스 구조체 타입의 값이다.
재귀적(recursive) 인스턴스 검색이 성공하면, 다른 구조체 값을 참조(reference)하는 구조체 값이 만들어진다.
예를 들어 {anchorTerm AddPPointNat}`Add (PPoint Nat)` 인스턴스는 검색 과정에서 발견된 {anchorTerm AddPPointNat}`Add Nat` 인스턴스에 대한 참조를 포함한다.

이 재귀적 검색 과정 덕분에 타입 클래스는 단순한 오버로드 함수보다 훨씬 더 강력하다.
다형 인스턴스의 라이브러리는, 원하는 타입만 주어지면 컴파일러가 스스로 조립할 수 있는 코드 구성 블록(building block)의 집합이라고 볼 수 있다.
인스턴스 인수를 받는 다형 함수는, 내부적으로 필요한 도우미 함수를 타입 클래스 메커니즘이 조립해 달라는 잠재적 요청(latent request)이다.
API 사용자는 모든 구성 요소를 직접 연결(plumbing)해야 하는 부담에서 벗어난다.


# 메서드와 암시적 인수(Methods and Implicit Arguments)
%%%
tag := "method-implicit-params"
%%%

{anchorTerm ofNatType}`OfNat.ofNat`의 타입은 다소 의외일 수 있다.
그 타입은 {anchorTerm ofNatType}`: {α : Type} → (n : Nat) → [OfNat α n] → α`이며, 여기서는 {anchorTerm ofNatType}`Nat` 인수 {anchorTerm ofNatType}`n`이 명시적 함수 매개변수(explicit function parameter)로 나타난다.
하지만 메서드 선언 자체에서는 {anchorName OfNat}`ofNat`가 단지 타입 {anchorName ofNatType}`α`를 가진 것처럼 보인다.
이 겉보기 불일치는 타입 클래스를 선언하면 실제로는 다음 세 가지가 함께 선언되기 때문에 생긴다.

 * 각 오버로드된 연산의 구현을 담는 구조체 타입
 * 클래스와 같은 이름의 네임스페이스(namespace)
 * 각 메서드에 대해, 인스턴스에서 그 구현을 꺼내 오는 클래스 네임스페이스 안의 함수

이는 새로운 구조체(structure)를 선언할 때 접근자(accessor) 함수도 함께 선언되는 방식과 비슷하다.
주된 차이는 구조체 접근자는 구조체 값을 명시적 인수(explicit parameter)로 받는 반면, 타입 클래스의 메서드는 인스턴스 값을 Lean이 자동으로 찾아내는 인스턴스 암시 인수(instance implicit)로 받는다는 점이다.

Lean이 인스턴스를 찾으려면 그 매개변수들이 사용 가능해야 한다.
따라서 타입 클래스의 각 매개변수는, 인스턴스보다 앞서 등장하는 메서드의 매개변수여야 한다.
이 매개변수들이 암시적(implicit)일 때가 가장 편리한데, Lean이 그 값을 스스로 찾아내기 때문이다.
예를 들어 {anchorTerm addType}`Add.add`의 타입은 {anchorTerm addType}`{α : Type} → [Add α] → α → α → α`다.
이 경우 타입 매개변수 {anchorTerm addType}`α`는 암시적으로 둘 수 있는데, {anchorTerm addType}`Add.add`에 실제로 전달되는 인수들이 사용자가 의도한 타입이 무엇인지에 대한 정보를 제공하기 때문이다.
그렇게 얻은 타입을 바탕으로 {anchorTerm addType}`Add` 인스턴스를 검색할 수 있다.

하지만 {anchorName ofNatType}`OfNat.ofNat`의 경우에는, 해석해야 할 구체적인 {moduleName}`Nat` 리터럴(literal)이 다른 어떤 매개변수의 타입에도 나타나지 않는다.
즉, Lean은 암시적 매개변수 {anchorName ofNatType}`n`을 알아내는 데 사용할 정보가 전혀 없게 된다.
그 결과 API가 매우 불편해진다.
그래서 이런 경우 Lean은 클래스 메서드에 명시적 매개변수를 사용한다.



# 연습문제(Exercises)
%%%
tag := "type-class-polymorphism-exercises"
%%%

## 짝수 리터럴(Even Number Literals)
%%%
tag := none
%%%


이전 절의 연습문제 {ref "even-numbers-ex"}[짝수 숫자 datatype]에 대해, 재귀적 인스턴스 검색(recursive instance search)을 사용하는 {anchorName ofNatType}`OfNat` 인스턴스를 작성하라.

## 재귀적 인스턴스 검색 깊이(Recursive Instance Search Depth)
%%%
tag := none
%%%

Lean 컴파일러가 재귀적 인스턴스 검색을 시도하는 횟수에는 한계(limit)가 있다.
이는 앞선 연습문제에서 정의한 짝수 리터럴의 크기에도 제한을 둔다.
실험적으로 그 한계가 얼마인지 알아내라.
