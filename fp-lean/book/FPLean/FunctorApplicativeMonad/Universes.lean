import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Universes"

#doc (Manual) "우주(universe)" =>
%%%
tag := "universe-levels"
%%%

단순성을 위해, 이 책은 지금까지 Lean의 중요한 기능(feature) 하나를 덮어 두고 있었다. 그것이 바로 _우주(universe)_ 다.
우주는 다른 타입(type)을 분류(classify)하는 타입이다.
이미 익숙한 것 두 개가 있다. {anchorTerm TypeType}`Type`과 {anchorTerm PropType}`Prop`이다.
{anchorTerm SomeTypes}`Type`은 {anchorName SomeTypes}`Nat`, {anchorTerm SomeTypes}`String`, {anchorTerm SomeTypes}`Int → String × Char`, {anchorTerm SomeTypes}`IO Unit` 같은 보통 타입(ordinary type)을 분류한다.
{anchorTerm PropType}`Prop`은 {anchorTerm SomeTypes}`"nisse" = "elf"`나 {anchorTerm SomeTypes}`3 > 2`처럼 참 또는 거짓일 수 있는 명제(proposition)를 분류한다.
{anchorTerm PropType}`Prop`의 타입은 {anchorTerm SomeTypes}`Type`이다.
```anchor PropType
#check Prop
```
```anchorInfo PropType
Prop : Type
```

기술적인 이유(technical reason)로, 이 둘보다 더 많은 우주가 필요하다.
특히 {anchorTerm SomeTypes}`Type`은 자기 자신이 {anchorTerm SomeTypes}`Type`일 수 없다.
그렇게 되면 논리적 역설(logical paradox)을 만들 수 있게 되고, 정리 증명기(theorem prover)로서 Lean의 유용성이 무너진다.

이에 대한 형식적 논증(formal argument)은 _Girard의 역설(Girard's Paradox)_ 로 알려져 있다.
이는 더 널리 알려진 _Russell의 역설(Russell's Paradox)_ 과 관련이 있는데, Russell의 역설은 초기 집합론(set theory) 버전들이 비일관적(inconsistent)이라는 것을 보이는 데 사용되었다.
이런 집합론에서는 어떤 성질(property)로 집합(set)을 정의할 수 있다.
예를 들어 모든 빨간 것들의 집합, 모든 과일의 집합, 모든 자연수의 집합, 심지어 모든 집합의 집합도 생각할 수 있다.
집합이 주어지면 어떤 원소(element)가 그 안에 포함되어 있는지 물을 수 있다.
예를 들어 파랑새(bluebird)는 모든 빨간 것들의 집합에는 속하지 않지만, 모든 빨간 것들의 집합은 모든 집합의 집합에는 속한다.
실제로 모든 집합의 집합은 자기 자신까지도 포함한다.

그렇다면 자기 자신을 포함하지 않는 모든 집합의 집합은 어떨까?
모든 빨간 것들의 집합은 그 자체가 빨갛지 않으므로 여기에 속한다.
반면 모든 집합의 집합은 자기 자신을 포함하므로 여기에 속하지 않는다.
그런데 이 집합은 자기 자신을 포함할까?
자기 자신을 포함한다면 자기 자신을 포함할 수 없어야 한다.
하지만 포함하지 않는다면, 오히려 포함해야 한다.

이것은 모순(contradiction)이며, 초기 가정(initial assumption)에 문제가 있었다는 것을 보여 준다.
특히 임의의 성질을 주어 집합을 만들 수 있게 허용하는 것은 너무 강력하다.
뒤의 집합론 버전에서는 이런 역설을 없애기 위해 집합 형성(set formation)을 제한한다.

이와 관련된 역설은 {anchorTerm SomeTypes}`Type`에 타입 {anchorTerm SomeTypes}`Type`을 부여하는 의존 타입 이론(dependent type theory)의 버전들에서도 구성할 수 있다.
Lean이 일관된 논리적 기초(logical foundation)를 가지고 수학을 위한 도구(tool)로 사용되려면, {anchorTerm SomeTypes}`Type`은 다른 어떤 타입을 가져야 한다.
이 타입이 {anchorTerm SomeTypes}`Type 1`이다.
```anchor TypeType
#check Type
```
```anchorInfo TypeType
Type : Type 1
```
마찬가지로 {anchorTerm Type1Type}`Type 1`은 {anchorTerm Type1Type}`Type 2`이고,
{anchorTerm Type2Type}`Type 2`는 {anchorTerm Type2Type}`Type 3`이며,
{anchorTerm Type3Type}`Type 3`은 {anchorTerm Type3Type}`Type 4`다. 그리고 이런 식으로 계속 이어진다.

함수 타입(function type)은 인수 타입(argument type)과 반환 타입(return type)을 둘 다 담을 수 있는 가장 작은 우주를 차지한다.
즉, {anchorTerm NatNatType}`Nat → Nat`는 {anchorTerm NatNatType}`Type`이고, {anchorTerm Fun00Type}`Type → Type`은 {anchorTerm Fun00Type}`Type 1`이며, {anchorTerm Fun12Type}`Type 3`은 {anchorTerm Fun12Type}`Type 1 → Type 2`다.

이 규칙에는 한 가지 예외(exception)가 있다.
함수의 반환 타입이 {anchorTerm PropType}`Prop`이라면, 인수가 {anchorTerm SomeTypes}`Type`이나 심지어 {anchorTerm SomeTypes}`Type 1`처럼 더 큰 우주에 있더라도, 함수 타입 전체는 {anchorTerm PropType}`Prop`에 속한다.
특히 이는 보통 타입을 가진 값(value)에 대한 술어(predicate)가 {anchorTerm PropType}`Prop`에 있다는 뜻이다.
예를 들어 타입 {anchorTerm FunPropType}`(n : Nat) → n = n + 0`은 어떤 {anchorTerm SomeTypes}`Nat`에서 그 수가 자신에 0을 더한 것과 같다는 증거(evidence)로 가는 함수를 나타낸다.
{anchorTerm SomeTypes}`Nat`이 {anchorTerm SomeTypes}`Type`에 속하더라도, 이 규칙 때문에 함수 타입 전체는 {anchorTerm FunPropType}`Prop`에 속한다.
마찬가지로 {anchorTerm SomeTypes}`Type`이 {anchorTerm SomeTypes}`Type 1`에 속하더라도, 함수 타입 {anchorTerm FunTypePropType}`Type → 2 + 2 = 4`는 여전히 {anchorTerm FunTypePropType}`Prop`에 속한다.

# 사용자 정의 타입(user-defined type)
%%%
tag := "inductive-type-universes"
%%%

구조체(structure)와 귀납적 데이터형(inductive datatype)은 특정 우주에 속하도록 선언할 수 있다.
그다음 Lean은 각 데이터형이 자기 자신의 타입을 담지 못하도록 할 만큼 충분히 큰 우주에 놓여 있는지 검사함으로써 역설을 피하는지 확인한다.
예를 들어 다음 선언에서 {anchorName MyList1}`MyList`는 {anchorTerm SomeTypes}`Type`에 놓이도록 선언되어 있고, 타입 인수(type argument) {anchorName MyList1}`α`도 마찬가지다.

```anchor MyList1
inductive MyList (α : Type) : Type where
  | nil : MyList α
  | cons : α → MyList α → MyList α
```
{anchorTerm MyList1Type}`MyList` 자체는 {anchorTerm MyList1Type}`Type → Type`이다.
즉, 실제 타입(actual type)을 담는 용도로는 사용할 수 없다. 왜냐하면 그렇게 하면 인수가 {anchorTerm SomeTypes}`Type`이 되는데, {anchorTerm SomeTypes}`Type`은 {anchorTerm SomeTypes}`Type 1`이기 때문이다.
```anchor myListNat1Err
def myListOfNat : MyList Type :=
  .cons Nat .nil
```
```anchorError myListNat1Err
적용(application) 타입이 맞지 않습니다. 인수(argument)
  Type
의 타입은
  Type 1
이며 정렬(sort)은 `Type 2`이지만, 기대되는 타입은
  Type
이며 다음 적용에서의 정렬은 `Type 1`입니다.
  MyList Type
```

{anchorName MyList2}`MyList`의 인수가 {anchorTerm MyList2}`Type 1`이 되도록 바꾸면, Lean은 그 정의를 거부한다.
```anchor MyList2
inductive MyList (α : Type 1) : Type where
  | nil : MyList α
  | cons : α → MyList α → MyList α
```
```anchorError MyList2
생성자(constructor) `MyList.cons`에 잘못된 우주 수준(universe level)이 있습니다. 매개변수(parameter)의 타입은
  α
이고 그 우주 수준은
  2
인데, 이는 귀납적 타입의 결과 우주 수준
  1
보다 작거나 같지 않습니다.
```
이 오류는 타입이 {anchorName MyList2}`α`인 {anchorTerm MyList2}`cons`의 인수가 {anchorName MyList2}`MyList`보다 더 큰 우주에서 오기 때문에 발생한다.
{anchorName MyList2}`MyList` 자체를 {anchorTerm SomeTypes}`Type 1`에 두면 이 문제는 해결되지만, 그 대가로 {anchorName MyList2}`MyList` 자체가 이제 {anchorTerm SomeTypes}`Type`을 기대하는 문맥(context)에서 사용하기 불편해진다.

어떤 데이터형이 허용되는지를 지배하는 구체적 규칙(specific rule)은 다소 복잡하다.
일반적으로는 데이터형을 먼저 인수들 가운데 가장 큰 우주와 같은 우주에 두는 것이 가장 쉽다.
그다음 Lean이 그 정의를 거부하면, 우주 수준을 한 단계 올리면 보통은 통과한다.

# 우주 다형성(universe polymorphism)
%%%
tag := "universe-polymorphism"
%%%

데이터형을 특정 우주에 정의하면 코드 중복(code duplication)이 생길 수 있다.
{anchorName MyList1}`MyList`를 {anchorTerm MyList1Type}`Type → Type`에 두면, 실제 타입들의 리스트(list of types)에는 사용할 수 없다.
이를 {anchorTerm MyList15Type}`Type 1 → Type 1`에 두면, 이번에는 타입 리스트들의 리스트에는 사용할 수 없다.
{anchorTerm SomeTypes}`Type`, {anchorTerm SomeTypes}`Type 1`, {anchorTerm Type2Type}`Type 2` 등에 버전을 만들기 위해 데이터형을 복사해서 붙여 넣는(copy-paste) 대신, _우주 다형성(universe polymorphism)_ 이라는 기능을 사용하면 이 모든 우주에 대해 인스턴스화(instantiated)할 수 있는 하나의 정의를 쓸 수 있다.

보통의 다형 타입(polymorphic type)은 정의 안에서 타입을 대신하는 변수(variable)를 사용한다.
그 덕분에 Lean은 그 변수를 다르게 채워 넣어 같은 정의를 여러 타입에 사용할 수 있게 한다.
마찬가지로 우주 다형성은 정의 안에서 우주를 대신하는 변수를 사용하며, Lean이 이를 다르게 채워 넣어 여러 우주에 걸쳐 사용할 수 있게 한다.
타입 인수를 관례적으로 그리스 문자(Greek letter)로 이름 붙이듯이, 우주 인수(universe argument)는 관례적으로 {lit}`u`, {lit}`v`, {lit}`w`라고 이름 붙인다.

{anchorName MyList3}`MyList`의 이 정의는 특정 우주 수준을 지정하지 않고, 대신 아무 수준이나 가리키는 변수 {anchorTerm MyList3}`u`를 사용한다.
결과 데이터형이 {anchorTerm SomeTypes}`Type`과 함께 쓰이면 {anchorTerm MyList3}`u`는 {lit}`0`이고, {anchorTerm Fun12Type}`Type 3`과 함께 쓰이면 {anchorTerm MyList3}`u`는 {lit}`3`이다.

```anchor MyList3
inductive MyList (α : Type u) : Type u where
  | nil : MyList α
  | cons : α → MyList α → MyList α
```

이 정의를 사용하면 같은 {anchorName MyList3}`MyList` 정의로 실제 자연수와 자연수 타입 자체를 모두 담을 수 있다.

```anchor myListOfNat3
def myListOfNumbers : MyList Nat :=
  .cons 0 (.cons 1 .nil)

def myListOfNat : MyList Type :=
  .cons Nat .nil
```
심지어 자기 자신도 담을 수 있다.

```anchor myListOfList3
def myListOfList : MyList (Type → Type) :=
  .cons MyList .nil
```

이렇게 하면 논리적 역설을 쓸 수 있게 되는 것처럼 보일 수 있다.
결국 우주 시스템(universe system)의 핵심 목적은 자기 참조적 타입(self-referential type)을 배제하는 것이기 때문이다.
하지만 배후에서 {anchorName MyList3}`MyList`의 각 등장에는 우주 수준 인수(universe level argument)가 제공된다.
본질적으로, 우주 다형적인 {anchorName MyList3}`MyList` 정의는 각 수준(level)마다 데이터형의 _복사본(copy)_ 을 하나씩 만들어 낸 셈이며, 그 수준 인수가 어떤 복사본을 쓸지 선택한다.
이 수준 인수는 점(dot)과 중괄호(curly brace)로 표기하므로, {anchorTerm MyListDotZero}`MyList.{0} : Type → Type`, {anchorTerm MyListDotOne}`MyList.{1} : Type 1 → Type 1`, {anchorTerm MyListDotTwo}`MyList.{2} : Type 2 → Type 2`가 된다.

수준을 명시적으로 적으면 앞선 예제는 다음과 같이 된다.

```anchor myListOfList3Expl
def myListOfNumbers : MyList.{0} Nat :=
  .cons 0 (.cons 1 .nil)

def myListOfNat : MyList.{1} Type :=
  .cons Nat .nil

def myListOfList : MyList.{1} (Type → Type) :=
  .cons MyList.{0} .nil
```

우주 다형적인 정의가 여러 타입을 인수로 받을 때는, 최대한 유연성(flexibility)을 얻기 위해 각 인수에 고유한 수준 변수를 주는 것이 좋다.
예를 들어 수준 인수를 하나만 쓰는 {anchorName SumNoMax}`Sum`의 버전은 다음처럼 쓸 수 있다.

```anchor SumNoMax
inductive Sum (α : Type u) (β : Type u) : Type u where
  | inl : α → Sum α β
  | inr : β → Sum α β
```
이 정의는 여러 수준에서 사용할 수 있다.

```anchor SumPoly
def stringOrNat : Sum String Nat := .inl "hello"

def typeOrType : Sum Type Type := .inr Nat
```
하지만 이 정의는 두 인수가 같은 우주에 있어야 한다는 요구 사항을 가진다.
```anchor stringOrTypeLevels
def stringOrType : Sum String Type := .inr Nat
```
```anchorError stringOrTypeLevels
적용(application) 타입이 맞지 않습니다. 인수(argument)
  Type
의 타입은
  Type 1
이며 정렬(sort)은 `Type 2`이지만, 기대되는 타입은
  Type
이며 다음 적용에서의 정렬은 `Type 1`입니다.
  Sum String Type
```

이 데이터형은 두 타입 인수의 우주 수준에 서로 다른 변수를 사용하고, 결과 데이터형은 그 둘 중 더 큰 우주에 있다고 선언하면 더 유연하게 만들 수 있다.

```anchor SumMax
inductive Sum (α : Type u) (β : Type v) : Type (max u v) where
  | inl : α → Sum α β
  | inr : β → Sum α β
```
이제 {anchorName SumMax}`Sum`은 서로 다른 우주에서 온 인수들과 함께 사용할 수 있다.

```anchor stringOrTypeSum
def stringOrType : Sum String Type := .inr Nat
```

Lean이 우주 수준을 기대하는 자리에서는 다음 가운데 어느 것이든 올 수 있다.
 * {lit}`0`, {lit}`1` 같은 구체적인 수준(concrete level)
 * {anchorTerm SumMax}`u`, {anchorTerm SumMax}`v`처럼 수준을 나타내는 변수(variable)
 * 수준 두 개의 최댓값(maximum), 즉 수준들에 {anchorTerm SumMax}`max`를 적용한 것
 * {anchorTerm someTrueProps}`+ 1`로 쓰는 수준 증가(level increase)

## 우주 다형 정의(universe-polymorphic definition) 쓰기
%%%
tag := none
%%%

지금까지 이 책에서 정의한 모든 데이터형은 데이터의 가장 작은 우주인 {anchorTerm SomeTypes}`Type`에 있었다.
이 책은 {anchorName SomeTypes}`List`, {anchorName SumMax}`Sum`처럼 Lean 표준 라이브러리에 있는 다형 데이터형(polymorphic datatype)을 소개할 때, 우주 다형적이지 않은 버전(non-universe-polymorphic version)을 만들어 사용했다.
실제 버전은 우주 다형성을 사용해 타입 수준(type-level) 프로그램과 비타입 수준(non-type-level) 프로그램 사이에서 코드 재사용(code re-use)을 가능하게 한다.

우주 다형 타입을 쓸 때 따라야 할 일반적인 지침(guideline)이 몇 가지 있다.
첫째, 서로 독립적인 타입 인수(independent type argument)는 서로 다른 우주 변수를 가져야 한다. 그래야 다형 정의를 더 다양한 인수와 함께 사용할 수 있고, 코드 재사용 가능성도 커진다.
둘째, 전체 타입 전체는 보통 모든 우주 변수의 최댓값(maximum)에 있거나, 그 최댓값보다 하나 큰 우주에 있다.
먼저 둘 중 작은 쪽을 시도해 보라.
마지막으로, 새로운 타입은 가능한 한 작은 우주에 두는 것이 좋다. 그래야 다른 문맥에서 더 유연하게 사용할 수 있다.
{anchorTerm SomeTypes}`Nat`, {anchorName SomeTypes}`String`처럼 다형적이지 않은 타입은 곧바로 {anchorTerm Type0Type}`Type 0`에 둘 수 있다.

## {anchorTerm PropType}`Prop`와 다형성(polymorphism)
%%%
tag := none
%%%


{anchorTerm SomeTypes}`Type`, {anchorTerm SomeTypes}`Type 1` 등이 프로그램과 데이터를 분류하는 타입을 설명하듯이, {anchorTerm PropType}`Prop`은 논리적 명제(logical proposition)를 분류한다.
{anchorTerm PropType}`Prop` 안의 타입은 어떤 것이 한 진술(statement)의 참을 설득력 있게 보여 주는 증거가 되는지를 설명한다.
명제는 여러 면에서 보통 타입과 비슷하다. 귀납적으로 선언할 수 있고, 생성자를 가질 수 있으며, 함수는 명제를 인수로 받을 수 있다.
하지만 데이터형(datatype)과 달리, 어떤 진술이 참이라는 데 _어떤_ 증거가 주어졌는지는 보통 중요하지 않고, 증거가 _있다는 사실_ 만 중요하다.
반면 프로그램이 단지 {anchorTerm SomeTypes}`Nat`을 반환하는 것만으로는 충분하지 않고, 그것이 _올바른(correct)_ {anchorTerm SomeTypes}`Nat`이어야 한다는 점은 매우 중요하다.

{anchorTerm PropType}`Prop`은 우주 계층(universe hierarchy)의 맨 아래(bottom)에 있으며, {anchorTerm PropType}`Prop`의 타입은 {anchorTerm SomeTypes}`Type`이다.
즉, {anchorTerm PropType}`Prop`은 {anchorName SomeTypes}`List`에 제공할 인수로 적합하다. {anchorTerm SomeTypes}`Nat`이 적합한 것과 같은 이유 때문이다.
명제의 리스트는 {anchorTerm SomeTypes}`List Prop` 타입을 가진다.

```anchor someTrueProps
def someTruePropositions : List Prop := [
  1 + 1 = 2,
  "Hello, " ++ "world!" = "Hello, world!"
]
```
우주 인수(universe argument)를 명시적으로 채워 넣으면 {anchorTerm PropType}`Prop`이 {anchorTerm SomeTypes}`Type`이라는 점이 드러난다.

```anchor someTruePropsExp
def someTruePropositions : List.{0} Prop := [
  1 + 1 = 2,
  "Hello, " ++ "world!" = "Hello, world!"
]
```

배후에서 {anchorTerm PropType}`Prop`과 {anchorTerm SomeTypes}`Type`은 {anchorTerm SomeTypes}`Sort`라는 하나의 계층으로 합쳐져 있다.
{anchorTerm PropType}`Prop`은 {anchorTerm sorts}`Sort 0`과 같고, {anchorTerm Type0Type}`Type 0`은 {anchorTerm sorts}`Sort 1`, {anchorTerm SomeTypes}`Type 1`은 {anchorTerm sorts}`Sort 2`다. 그리고 이런 식으로 이어진다.
사실 {anchorTerm sorts}`Type u`는 {anchorTerm sorts}`Sort (u+1)`와 같다.
Lean으로 프로그램을 작성할 때는 보통 이 사실이 중요하지 않지만, 가끔 오류 메시지에 나타날 수 있으며, {anchorName sorts}`CoeSort` 클래스의 이름이 왜 그런지 설명해 주기도 한다.
추가로, {anchorTerm PropType}`Prop`이 {anchorTerm sorts}`Sort 0`이기 때문에 우주 연산자(universe operator) 하나가 더 유용해진다.
우주 수준 {lit}`imax u v`는 {anchorTerm sorts}`v`가 {lit}`0`이면 {lit}`0`이고, 그렇지 않으면 {anchorTerm sorts}`u`, {anchorTerm sorts}`v` 가운데 더 큰 쪽이다.
이것과 {anchorTerm sorts}`Sort`를 함께 사용하면, 가능한 한 {anchorTerm PropType}`Prop` 우주와 {anchorTerm SomeTypes}`Type` 우주 모두에서 이식성(portability)을 갖도록 작성된 코드에서, {anchorTerm PropType}`Prop`을 반환하는 함수에 대한 특별 규칙을 사용할 수 있다.

# 실제에서의 다형성(polymorphism in practice)
%%%
tag := none
%%%

이 책의 남은 부분에서는 다형 데이터형, 구조체, 클래스의 정의에서 Lean 표준 라이브러리와 일관성을 맞추기 위해 우주 다형성을 사용할 것이다.
이 덕분에 {moduleName}`Functor`, {anchorName next}`Applicative`, {anchorName next}`Monad` 클래스의 완전한 제시(presentation)가 실제 정의와 완전히 일치하게 된다.
