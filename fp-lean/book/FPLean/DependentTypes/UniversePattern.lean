import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.DependentTypes.Finite"

#doc (Manual) "유니버스 설계 패턴(universe design pattern)" =>
%%%
tag := "universe-pattern"
%%%

Lean에서는 다른 타입을 분류(classify)하는 {anchorTerm sundries}`Type`, {anchorTerm sundries}`Type 3`, {anchorTerm sundries}`Prop` 같은 타입들을 유니버스(universe)라고 부른다.
하지만 _유니버스(universe)_ 라는 말은, 데이터형(datatype)으로 Lean 타입의 일부 부분집합(subset)을 표현하고, 그 데이터형의 생성자(constructor)를 실제 타입으로 변환하는 함수를 함께 두는 설계 패턴(design pattern)을 가리키는 데에도 쓰인다.
이 데이터형의 값(value)을 그 타입에 대한 _코드(code)_ 라고 한다.

Lean의 내장 유니버스(built-in universe)와 마찬가지로, 이 패턴으로 구현한 유니버스 역시 사용 가능한 타입들의 어떤 집합(collection)을 기술하는 타입들이다.
다만 그 메커니즘(mechanism)은 다르다.
Lean에는 {anchorTerm sundries}`Type`, {anchorTerm sundries}`Type 3`, {anchorTerm sundries}`Prop`처럼 다른 타입을 직접 기술하는 타입이 있다.
이 배열은 {deftech}_Russell 스타일 유니버스(universes à la Russell)_ 라고 부른다.
반면 이 절에서 설명하는 사용자 정의 유니버스(user-defined universe)는 자신이 다루는 모든 타입을 _데이터(data)_ 로 표현하고, 이 코드들을 실제 타입으로 해석(interpret)하는 명시적 함수(function)를 포함한다.
이 배열은 {deftech}_Tarski 스타일 유니버스(universes à la Tarski)_ 라고 부른다.
Lean처럼 의존 타입 이론(dependent type theory)에 기반한 언어는 거의 언제나 Russell 스타일 유니버스를 사용하지만, Tarski 스타일 유니버스는 이런 언어에서 API를 정의할 때 유용한 패턴이다.

사용자 정의 유니버스를 정의하면, 어떤 API와 함께 사용할 수 있는 타입들의 닫힌(closed) 집합을 떼어낼 수 있다.
이 집합은 닫혀 있으므로, 코드에 대한 재귀(recursion)를 사용해 유니버스 안의 _어떤_ 타입에 대해서도 동작하는 프로그램을 작성할 수 있다.
사용자 정의 유니버스의 한 예는 {anchorName NatOrBool}`nat`과 {anchorName NatOrBool}`bool`이라는 코드를 가지는 것인데, 각각 {anchorName NatOrBool}`Nat`과 {anchorName NatOrBool}`Bool`을 뜻한다.

```anchor NatOrBool
inductive NatOrBool where
  | nat | bool

abbrev NatOrBool.asType (code : NatOrBool) : Type :=
  match code with
  | .nat => Nat
  | .bool => Bool
```
코드에 대한 패턴 매칭은 타입을 정제(refine)할 수 있게 해 주는데, 이는 {moduleName (module := Examples.DependentTypes)}`Vect`의 생성자에 대한 패턴 매칭이 기대 길이(expected length)를 정제하는 것과 같다.
예를 들어 이 유니버스의 타입을 문자열(string)에서 역직렬화(deserialize)하는 프로그램은 다음과 같이 쓸 수 있다.

```anchor decode
def decode (t : NatOrBool) (input : String) : Option t.asType :=
  match t with
  | .nat => input.toNat?
  | .bool =>
    match input with
    | "true" => some true
    | "false" => some false
    | _ => none
```
{anchorName decode}`t`에 대한 의존적 패턴 매칭(dependent pattern matching)은 기대 결과 타입(expected result type) {anchorTerm decode}`t.asType`을 각각 {anchorTerm natOrBoolExamples}`NatOrBool.nat.asType`과 {anchorTerm natOrBoolExamples}`NatOrBool.bool.asType`으로 정제하게 해 주며, 이는 실제 타입 {anchorName NatOrBool}`Nat`과 {anchorName NatOrBool}`Bool`로 계산된다.

다른 모든 데이터와 마찬가지로, 코드도 재귀적(recursive)일 수 있다.
타입 {anchorName NestedPairs}`NestedPairs`는 쌍(pair) 타입과 자연수 타입의 가능한 모든 중첩(nesting)에 대한 코드를 제공한다.

```anchor NestedPairs
inductive NestedPairs where
  | nat : NestedPairs
  | pair : NestedPairs → NestedPairs → NestedPairs

abbrev NestedPairs.asType : NestedPairs → Type
  | .nat => Nat
  | .pair t1 t2 => asType t1 × asType t2
```
이 경우 해석 함수(interpretation function) {anchorName NestedPairs}`NestedPairs.asType` 역시 재귀적이다.
이는 이 유니버스에 대한 {anchorName NestedPairsbeq}`BEq`를 구현하려면 코드에 대한 재귀가 필요하다는 뜻이다.

```anchor NestedPairsbeq
def NestedPairs.beq (t : NestedPairs) (x y : t.asType) : Bool :=
  match t with
  | .nat => x == y
  | .pair t1 t2 => beq t1 x.fst y.fst && beq t2 x.snd y.snd

instance {t : NestedPairs} : BEq t.asType where
  beq x y := t.beq x y
```

{anchorName beqNoCases}`NestedPairs` 유니버스 안의 모든 타입이 이미 {anchorName beqNoCases}`BEq` 인스턴스(instance)를 가지고 있더라도, 타입 클래스 검색(type class search)은 인스턴스 선언에서 데이터형의 가능한 모든 경우를 자동으로 검사하지 않는다.
{anchorName beqNoCases}`NestedPairs`처럼 경우가 무한히 많을 수도 있기 때문이다.
Lean에게 코드에 대한 재귀로 인스턴스를 찾는 방법을 설명하는 대신, 직접 {anchorName beqNoCases}`BEq` 인스턴스에 기대려고 하면 오류가 난다.
```anchor beqNoCases
instance {t : NestedPairs} : BEq t.asType where
  beq x y := x == y
```
```anchorError beqNoCases
합성(synthesize)에 실패했습니다
  BEq t.asType

힌트(Hint): `set_option diagnostics true` 명령을 사용하면 추가 진단 정보(additional diagnostic information)를 볼 수 있을 수 있습니다.
```
오류 메시지에 있는 {anchorName beqNoCases}`t`는 타입이 {anchorName beqNoCases}`NestedPairs`인 어떤 미지의 값(unknown value)을 뜻한다.

# 타입 클래스와 유니버스
%%%
tag := "type-classes-vs-universe-pattern"
%%%

타입 클래스(type class)는, 필요한 인터페이스(interface)의 구현이 있기만 하면 API와 함께 사용할 수 있는 타입들의 열린(open-ended) 집합을 허용한다.
대부분의 경우 이는 더 바람직하다.
API의 모든 사용 사례(use case)를 미리 예측하기는 어렵고, 타입 클래스는 라이브러리 코드(library code)를 원 저자가 예상하지 못한 더 많은 타입에 대해 사용할 수 있게 해 주는 편리한 방법이기 때문이다.

반면 Tarski 스타일 유니버스는, API를 미리 정해 둔 타입들의 집합에서만 사용할 수 있도록 제한한다.
이는 몇몇 상황에서 유용하다.
 * 함수(function)가 어떤 타입을 받았는지에 따라 매우 다르게 동작해야 할 때. 타입 그 자체에 대해서는 패턴 매칭을 할 수 없지만, 타입의 코드에 대해서는 패턴 매칭을 할 수 있다.
 * 외부 시스템(external system)이 제공될 수 있는 데이터 타입을 본질적으로 제한하며, 더 많은 유연성이 바람직하지 않을 때.
 * 어떤 연산의 구현뿐 아니라, 그 밖의 추가 성질(additional property)까지 타입에 요구될 때.

타입 클래스는 Java나 C#의 인터페이스와 비슷한 많은 상황에서 유용하며, Tarski 스타일 유니버스는 봉인된 클래스(sealed class)를 사용할 법한 경우에 유용할 수 있다. 다만 그 자리에 보통의 귀납 데이터형을 그대로 쓸 수는 없을 때가 그렇다.

# 유한 타입의 유니버스
%%%
tag := "finite-type-universe"
%%%

어떤 API와 함께 사용할 수 있는 타입을 미리 정해 둔 집합으로 제한하면, 열린 API에서는 불가능한 연산을 가능하게 할 수 있다.
예를 들어 함수(function)는 보통 동등성(equality) 비교를 할 수 없다.
함수는 같은 입력(input)에 같은 출력(output)을 대응시킬 때 동등하다고 보아야 한다.
이를 검사하려면 무한한 시간(infinite time)이 걸릴 수도 있는데, 예를 들어 타입이 {anchorTerm sundries}`Nat → Bool`인 두 함수를 비교하려면 모든 {anchorName sundries}`Nat`에 대해 두 함수가 같은 {anchorName sundries}`Bool`을 돌려주는지 확인해야 하기 때문이다.

즉, 무한 타입(infinite type)으로부터 가는 함수는 그 자체로도 무한하다.
함수는 표(table)로 볼 수 있으며, 인수 타입(argument type)이 무한인 함수는 각 경우를 표현하려면 무한히 많은 행(row)이 필요하다.
하지만 유한 타입(finite type)으로부터 가는 함수는 유한한 개수의 행만 있으면 되므로 유한하다.
인수 타입이 유한한 두 함수는 가능한 모든 인수를 열거(enumerate)하고, 각 인수에 대해 함수를 호출한 뒤, 결과를 비교함으로써 동등성 검사를 할 수 있다.
고계 함수(higher-order function)의 동등성 검사를 하려면 주어진 타입의 가능한 모든 함수를 생성해야 하며, 그러려면 반환 타입(return type)도 유한해야 한다. 그래야 인수 타입의 각 원소를 반환 타입의 각 원소에 대응시킬 수 있기 때문이다.
이 방법은 _빠른_ 방법은 아니지만, 유한 시간 안에 끝나기는 한다.

유한 타입을 표현하는 한 가지 방법은 유니버스를 사용하는 것이다.

```anchor Finite
inductive Finite where
  | unit : Finite
  | bool : Finite
  | pair : Finite → Finite → Finite
  | arr : Finite → Finite → Finite

abbrev Finite.asType : Finite → Type
  | .unit => Unit
  | .bool => Bool
  | .pair t1 t2 => asType t1 × asType t2
  | .arr dom cod => asType dom → asType cod
```
이 유니버스에서 생성자 {anchorName Finite}`arr`은 함수 타입(function type)을 뜻하며, 함수 타입은 {anchorName Finite}`arr`ow라는 이름처럼 화살표로 표기된다.

:::paragraph
이 유니버스의 값을 동등성으로 비교하는 일은 {anchorName NestedPairs}`NestedPairs` 유니버스의 경우와 거의 같다.
중요한 차이는 {anchorName Finite}`arr` 경우(case)가 추가된다는 점뿐인데, 여기서는 {anchorName FiniteAll}`Finite.enumerate`라는 도우미(helper)를 사용해 {anchorName FiniteBeq}`dom`이 가리키는 타입의 모든 값을 생성하고, 두 함수가 가능한 모든 입력에 대해 같은 결과를 내는지 확인한다.

```anchor FiniteBeq
def Finite.beq (t : Finite) (x y : t.asType) : Bool :=
  match t with
  | .unit => true
  | .bool => x == y
  | .pair t1 t2 => beq t1 x.fst y.fst && beq t2 x.snd y.snd
  | .arr dom cod =>
    dom.enumerate.all fun arg => beq cod (x arg) (y arg)
```
표준 라이브러리 함수 {anchorName sundries}`List.all`은 주어진 함수가 리스트의 모든 항목에 대해 {anchorName sundries}`true`를 반환하는지 검사한다.
이 함수는 불리언(Booleans) 위의 함수를 동등성으로 비교하는 데 사용할 수 있다.
```anchor arrBoolBoolEq
#eval Finite.beq (.arr .bool .bool) (fun _ => true) (fun b => b == b)
```
```anchorInfo arrBoolBoolEq
true
```
표준 라이브러리의 함수들끼리 비교하는 데에도 사용할 수 있다.
```anchor arrBoolBoolEq2
#eval Finite.beq (.arr .bool .bool) (fun _ => true) not
```
```anchorInfo arrBoolBoolEq2
false
```
심지어 함수 합성(function composition) 같은 도구로 만든 함수도 비교할 수 있다.
```anchor arrBoolBoolEq3
#eval Finite.beq (.arr .bool .bool) id (not ∘ not)
```
```anchorInfo arrBoolBoolEq3
true
```
이는 {anchorName Finite}`Finite` 유니버스가 라이브러리가 만든 특별한 유사물(analogue)이 아니라, Lean의 _실제(actual)_ 함수 타입을 코드화하기 때문이다.
:::

{anchorName FiniteAll}`enumerate`의 구현 역시 {anchorName FiniteAll}`Finite`의 코드에 대한 재귀로 이루어진다.
```anchor FiniteAll
  def Finite.enumerate (t : Finite) : List t.asType :=
    match t with
    | .unit => [()]
    | .bool => [true, false]
    | .pair t1 t2 => t1.enumerate.product t2.enumerate
    | .arr dom cod => dom.functions cod.enumerate
```
{anchorName Finite}`Unit`의 경우에는 값이 하나뿐이다.
{anchorName Finite}`Bool`의 경우에는 반환할 값이 두 개({anchorName sundries}`true`와 {anchorName sundries}`false`) 있다.
쌍(pair)의 경우에는 {anchorName FiniteAll}`t1`이 가리키는 타입의 값들과 {anchorName FiniteAll}`t2`가 가리키는 타입의 값들의 데카르트 곱(Cartesian product)이 결과가 되어야 한다.
즉, {anchorName FiniteAll}`dom`의 모든 값을 {anchorName FiniteAll}`cod`의 모든 값과 짝지어야 한다.
도우미 함수 {anchorName ListProduct}`List.product`는 물론 보통의 재귀 함수로도 작성할 수 있지만, 여기서는 항등 모나드(identity monad)에서 {kw}`for`를 사용해 정의되어 있다.

```anchor ListProduct
def List.product (xs : List α) (ys : List β) : List (α × β) := Id.run do
  let mut out : List (α × β) := []
  for x in xs do
    for y in ys do
      out := (x, y) :: out
  pure out.reverse
```
마지막으로 {anchorName FiniteAll}`Finite.enumerate`의 함수(function) 경우는, 가능한 모든 반환값의 리스트를 인수로 받는 {anchorName FiniteFunctionSigStart}`Finite.functions`라는 도우미에 일을 넘긴다.

일반적으로 어떤 유한 타입에서 어떤 결과값 집합으로 가는 모든 함수를 생성하는 일은, 함수의 표(table)를 생성하는 것으로 생각할 수 있다.
각 함수는 각 입력에 출력 하나를 할당한다. 즉 가능한 인수가 $`k`개 있으면, 하나의 함수는 표에 $`k`개의 행을 갖는다.
그리고 각 행은 가능한 출력 $`n`개 중 아무 것이나 선택할 수 있으므로, 생성해야 할 잠재적 함수의 수는 $`n ^ k`개다.

다시 한 번, 어떤 유한 타입에서 어떤 값 리스트로 가는 함수들을 생성하는 일은 그 유한 타입을 기술하는 코드에 대한 재귀다.
```anchor FiniteFunctionSigStart
def Finite.functions
    (t : Finite)
    (results : List α) : List (t.asType → α) :=
  match t with
```

{anchorName Finite}`Unit`에서 가는 함수의 표는 한 행만 가진다. 입력으로 무엇이 주어졌는지에 따라 다른 결과를 고를 수 없기 때문이다.
이는 가능한 결과값마다 함수 하나가 생성된다는 뜻이다.
```anchor FiniteFunctionUnit
| .unit =>
  results.map fun r =>
    fun () => r
```
가능한 결과값이 $`n`개일 때 {anchorName sundries}`Bool`에서 가는 함수는 $`n^2`개 있다. 타입이 {anchorTerm sundries}`Bool → α`인 각 함수는 {anchorName sundries}`Bool`을 사용해 두 개의 특정한 {anchorName sundries}`α` 중 하나를 고르기 때문이다.
```anchor FiniteFunctionBool
| .bool =>
  (results.product results).map fun (r1, r2) =>
    fun
      | true => r1
      | false => r2
```
쌍에서 가는 함수를 생성하는 일은 커링(currying)을 활용해 이룰 수 있다.
쌍을 받는 함수는, 쌍의 첫 번째 원소를 받고 두 번째 원소를 기다리는 함수를 반환하는 함수로 바꿀 수 있다.
이렇게 하면 이 경우에 {anchorName FiniteFunctionSigStart}`Finite.functions`를 재귀적으로 사용할 수 있다.
```anchor FiniteFunctionPair
| .pair t1 t2 =>
  let f1s := t1.functions <| t2.functions results
  f1s.map fun f =>
    fun (x, y) =>
      f x y
```

고계 함수를 생성하는 일은 약간 머리를 비트는 작업이다.
각 고계 함수는 함수를 인수로 받는다.
이 인수 함수는 자신의 입력/출력 동작(input/output behavior)으로 다른 함수들과 구별될 수 있다.
일반적으로 고계 함수는 인수 함수를 가능한 모든 인수에 적용할 수 있고, 그 적용 결과를 바탕으로 가능한 어떤 동작도 수행할 수 있다.
이로부터 고계 함수를 구성하는 방법이 암시된다.
 * 먼저, 인수로 들어오는 그 함수에 줄 수 있는 가능한 모든 인수들의 리스트로 시작한다.
 * 각 가능한 인수에 대해, 인수 함수에 그 인수를 적용한 것을 관찰했을 때 나올 수 있는 모든 행동(behavior)을 구성한다. 이는 {anchorName FiniteFunctionSigStart}`Finite.functions`와 나머지 가능한 인수들에 대한 재귀를 사용해 할 수 있다. 재귀 결과는 나머지 인수들에 대한 관찰에 기초한 함수들을 나타내며, {anchorName FiniteFunctionSigStart}`Finite.functions`는 현재 인수에 대한 관찰까지 포함해 그것들을 달성하는 모든 방법을 구성한다.
 * 이러한 관찰에 대한 잠재적 반응(response behavior)에 대해, 인수 함수를 현재 가능한 인수에 적용하는 고계 함수를 구성한다. 그 결과는 관찰 행동(observation behavior)으로 전달된다.
 * 재귀의 기저 경우(base case)는, 각 결과값에 대해 아무것도 관찰하지 않는 고계 함수다. 즉 인수 함수는 무시하고 결과값만 돌려준다.

이 재귀 함수를 직접 정의하면 Lean은 전체 함수가 종료(terminate)함을 증명하지 못한다.
하지만 _오른쪽 폴드(right fold)_ 라는 더 단순한 재귀 형태를 사용하면 종료 검사기(termination checker)가 이 함수의 종료를 알아보기 쉬워진다.
오른쪽 폴드는 세 인수를 받는다. 리스트 머리(head)와 꼬리(tail)에 대한 재귀 결과를 결합하는 단계 함수(step function), 리스트가 비어 있을 때 돌려줄 기본값(default value), 그리고 처리할 리스트다.
그런 다음 리스트를 분석하여, 리스트 안의 각 {lit}`::`를 단계 함수 호출로 바꾸고 {lit}`[]`를 기본값으로 바꾸는 식으로 동작한다.

```anchor foldr
def List.foldr (f : α → β → β) (default : β) : List α → β
  | []     => default
  | a :: l => f a (foldr f default l)
```
리스트 안의 {anchorName sundries}`Nat`들의 합(sum)을 구하는 일은 {anchorName foldrSum}`foldr`로 할 수 있다.
```anchorEvalSteps foldrSum
[1, 2, 3, 4, 5].foldr (· + ·) 0
===>
(1 :: 2 :: 3 :: 4 :: 5 :: []).foldr (· + ·) 0
===>
(1 + 2 + 3 + 4 + 5 + 0)
===>
15
```

{anchorName foldrSum}`foldr`를 사용하면 고계 함수는 다음과 같이 만들 수 있다.
```anchor FiniteFunctionArr
    | .arr t1 t2 =>
      let args := t1.enumerate
      let base :=
        results.map fun r =>
          fun _ => r
      args.foldr
        (fun arg rest =>
          (t2.functions rest).map fun more =>
            fun f => more (f arg) f)
        base
```
{anchorName FiniteFunctions}`Finite.functions`의 전체 정의는 다음과 같다.
```anchor FiniteFunctions
def Finite.functions
    (t : Finite)
    (results : List α) : List (t.asType → α) :=
  match t with
| .unit =>
  results.map fun r =>
    fun () => r
| .bool =>
  (results.product results).map fun (r1, r2) =>
    fun
      | true => r1
      | false => r2
| .pair t1 t2 =>
  let f1s := t1.functions <| t2.functions results
  f1s.map fun f =>
    fun (x, y) =>
      f x y
    | .arr t1 t2 =>
      let args := t1.enumerate
      let base :=
        results.map fun r =>
          fun _ => r
      args.foldr
        (fun arg rest =>
          (t2.functions rest).map fun more =>
            fun f => more (f arg) f)
        base
```

{anchorName MutualStart}`Finite.enumerate`와 {anchorName FiniteFunctions}`Finite.functions`는 서로를 호출하므로, 둘은 {kw}`mutual` 블록 안에서 정의되어야 한다.
즉 {anchorName MutualStart}`Finite.enumerate`의 정의 바로 앞에는 {kw}`mutual` 키워드가 있다.
```anchor MutualStart
mutual
  def Finite.enumerate (t : Finite) : List t.asType :=
    match t with
```
그리고 {anchorName FiniteFunctions}`Finite.functions` 정의 바로 뒤에는 {kw}`end` 키워드가 온다.
```anchor MutualEnd
    | .arr t1 t2 =>
      let args := t1.enumerate
      let base :=
        results.map fun r =>
          fun _ => r
      args.foldr
        (fun arg rest =>
          (t2.functions rest).map fun more =>
            fun f => more (f arg) f)
        base
end
```

이 함수 비교 알고리즘은 그다지 실용적(practical)이지는 않다.
검사해야 할 경우의 수(number of cases)가 지수적으로(exponentially) 증가하기 때문이다.
심지어 {anchorTerm lots}`((Bool × Bool) → Bool) → Bool`처럼 단순한 타입조차 서로 다른 함수 {anchorInfoText nestedFunLength}`65536`개를 기술한다.
왜 이렇게 많을까?
위의 논리와, 타입 $`T`가 기술하는 값의 개수를 나타내는 표기 $`\left| T \right|`를 쓰면,
$$`\left| \left( \left( \mathtt{Bool} \times \mathtt{Bool} \right) \rightarrow \mathtt{Bool} \right) \rightarrow \mathtt{Bool} \right|`
$$
의 값은
$$`\left|\mathrm{Bool}\right|^{\left| \left( \mathtt{Bool} \times \mathtt{Bool} \right) \rightarrow \mathtt{Bool} \right| },`
$$
이고, 이는
$$`2^{2^{\left| \mathtt{Bool} \times \mathtt{Bool} \right| }},`
$$
즉
$$`2^{2^4}`
$$
가 되어 65536이다.
중첩된 지수(nested exponential)는 빠르게 커지고, 고계 함수도 많다.

# 연습문제
%%%
tag := "universe-exercises"
%%%

 * {anchorName Finite}`Finite`가 코드화하는 타입의 값을 어떤 것이든 문자열로 바꾸는 함수를 작성하라. 함수는 자신의 표(table)로 표현해야 한다.
 * {anchorName sundries}`Empty` 타입을 {anchorName Finite}`Finite`와 {anchorName FiniteBeq}`Finite.beq`에 추가하라.
 * {anchorName sundries}`Option`을 {anchorName Finite}`Finite`와 {anchorName FiniteBeq}`Finite.beq`에 추가하라.
