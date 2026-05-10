import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Classes"


set_option pp.rawOnError true

#doc (Manual) "요약(Summary)" =>
%%%
tag :="type-classes-summary"
%%%

# 타입 클래스와 오버로딩(Type Classes and Overloading)
%%%
tag := none
%%%

타입 클래스(type class)는 함수와 연산자(operator)를 오버로드하기 위한 Lean의 메커니즘(mechanism)이다.
다형 함수(polymorphic function)는 여러 타입에서 사용할 수 있지만, 어떤 타입에 사용하든 동일한 방식으로 동작한다.
예를 들어 두 리스트를 이어 붙이는 다형 함수는 리스트 원소의 타입이 무엇이든 사용할 수 있지만, 구체적으로 어떤 타입이 들어 있는지에 따라 다른 동작을 하도록 만들 수는 없다.
반면 타입 클래스로 오버로드된 연산은 여러 타입에 대해 사용할 수도 있고, 각 타입마다 별도의 구현(implementation)을 가질 수도 있다.
즉, 어떤 타입이 주어졌는지에 따라 동작이 달라질 수 있다.

_타입 클래스(type class)_ 는 이름(name), 매개변수(parameter), 그리고 여러 이름과 타입으로 이루어진 본문(body)을 가진다.
이름은 오버로드된 연산을 가리키는 방법이고, 매개변수는 정의 중 어떤 부분이 오버로드될 수 있는지를 결정하며, 본문은 오버로드 가능한 연산들의 이름과 타입 시그니처(type signature)를 제공한다.
각 오버로드 가능한 연산을 타입 클래스의 {deftech}_메서드(method)_ 라고 부른다.
타입 클래스는 어떤 메서드를 다른 메서드들로부터 계산하는 기본 구현(default implementation)으로 제공할 수도 있으며, 이를 통해 필요하지 않을 때는 구현자가 모든 오버로드를 손으로 정의하지 않아도 된다.

타입 클래스의 {deftech}_인스턴스(instance)_ 는 주어진 매개변수에 대해 메서드들의 구현을 제공한다.
인스턴스는 다형적일 수 있으므로 여러 매개변수에 대해 동작할 수 있고, 특정 타입에서 더 효율적인 버전이 있을 때는 기본 메서드의 더 구체적인 구현을 제공할 수도 있다.

타입 클래스 매개변수는 {deftech}_입력 매개변수(input parameter)_ 이거나(기본값), {moduleName}`outParam` 수정자로 표시되는 {deftech}_출력 매개변수(output parameter)_ 이다.
Lean은 모든 입력 매개변수가 더 이상 메타변수(metavariable)가 아닐 때까지 인스턴스 검색을 시작하지 않지만, 출력 매개변수는 인스턴스를 검색하는 동안 풀릴 수 있다.
타입 클래스의 매개변수는 꼭 타입일 필요는 없고, 보통의 값(value)일 수도 있다.
자연수 리터럴을 오버로드하는 데 쓰이는 {moduleName}`OfNat` 타입 클래스는 오버로드되는 {moduleName}`Nat` 자체를 매개변수로 받는데, 덕분에 인스턴스가 허용되는 숫자를 제한할 수 있다.

인스턴스에는 {anchorTerm defaultAdd}`@[default_instance]` 속성(attribute)을 붙일 수 있다.
인스턴스가 기본 인스턴스(default instance)면, 타입 안의 메타변수 때문에 Lean이 원래는 인스턴스를 찾지 못했을 상황에서 대체(fallback)로 선택된다.

# 흔한 문법을 위한 타입 클래스(Type Classes for Common Syntax)
%%%
tag := none
%%%

Lean의 대부분의 중위 연산자(infix operator)는 타입 클래스로 오버로드된다.
예를 들어 덧셈 연산자(addition operator)는 {moduleName}`Add`라는 타입 클래스에 대응한다.
이들 연산자 대부분은 두 인수의 타입이 꼭 같을 필요가 없는 이질적(heterogeneous) 버전도 함께 갖고 있다.
이질적 연산자는 {moduleName}`HAdd`처럼 이름이 {lit}`H`로 시작하는 클래스 버전으로 오버로드된다.

인덱싱 구문(indexing syntax)은 증명(proof)을 수반하는 {moduleName}`GetElem` 타입 클래스로 오버로드된다.
{moduleName}`GetElem`에는 두 개의 출력 매개변수가 있는데, 하나는 컬렉션(collection)에서 추출될 원소의 타입이고 다른 하나는 인덱스 값이 그 컬렉션에서 범위 안(in bounds)이라는 증거로 무엇이 인정되는지를 결정하는 함수(function)다.
이 증거는 명제(proposition)로 기술되며, 배열 인덱싱을 사용할 때 Lean은 이 명제를 증명하려고 시도한다.
Lean이 리스트나 배열 접근이 컴파일 시점에 범위 안이라는 것을 확인하지 못하면, 인덱싱 문법 뒤에 {lit}`?`를 붙여 그 검사를 실행 시간(run time)으로 미룰 수 있다.

# 함자(Functors)
%%%
tag := none
%%%


함자(functor)는 매핑 연산(mapping operation)을 지원하는 다형 타입(polymorphic type)이다.
이 매핑 연산은 다른 구조는 전혀 바꾸지 않고 원소들을 “제자리에서(in place)” 변환한다.
예를 들어 리스트는 함자이며, 매핑 연산은 리스트 원소를 제거(drop), 복제(duplicate), 뒤섞기(mix up)할 수 없다.

함자는 {anchorName FunctorDef}`map`을 가짐으로써 정의되지만, Lean의 {anchorName FunctorDef}`Functor` 타입 클래스에는 추가적인 기본 메서드(default method)도 들어 있다.
이 메서드는 상수 함수(constant function)를 값에 매핑하여, 다형 타입 변수(polymorphic type variable)가 가리키는 타입의 모든 값을 동일한 새 값으로 바꾸는 역할을 한다.
어떤 함자에서는 구조 전체를 순회(traverse)하는 것보다 이 작업을 더 효율적으로 수행할 수 있다.

# 인스턴스 자동 유도(Deriving Instances)
%%%
tag := none
%%%


많은 타입 클래스는 구현 방식이 매우 표준적이다.
예를 들어 불리언 동치(Boolean equality) 클래스 {moduleName}`BEq`는 보통 두 인수가 같은 생성자(constructor)로 만들어졌는지 먼저 확인하고, 그다음 모든 인수가 서로 같은지 검사하는 방식으로 구현된다.
이런 클래스의 인스턴스는 _자동으로_ 만들 수 있다.

귀납적 타입(inductive type)이나 구조체를 정의할 때 선언 끝에 {kw}`deriving` 절(clause)을 두면 인스턴스가 자동 생성된다.
또한 데이터형(datatype) 정의 바깥에서도 {kw}`deriving instance`﻿{lit}` ... `﻿{kw}`for`﻿{lit}` ...` 명령을 사용해 인스턴스를 생성하도록 할 수 있다.
인스턴스를 자동 유도할 수 있으려면 클래스마다 특별한 처리(special handling)가 필요하므로, 모든 클래스가 유도 가능한 것은 아니다.

# 강제 변환(Coercions)
%%%
tag := none
%%%


강제 변환(coercion)은 보통이라면 컴파일 시점 오류가 되었을 상황에서, 한 타입의 데이터를 다른 타입으로 바꾸는 함수(function) 호출을 자동 삽입하여 Lean이 오류에서 회복하도록 해 준다.
예를 들어 임의의 타입 {anchorName CoeOption}`α`에서 {anchorTerm CoeOption}`Option α`로 가는 강제 변환 덕분에 {anchorName CoeOption}`some` 생성자를 직접 쓰지 않고도 값을 곧바로 적을 수 있으며, 이로써 {anchorName CoeOption}`Option`이 객체지향 언어(object-oriented language)의 nullable 타입처럼 동작하게 된다.

강제 변환에는 여러 종류가 있다.
이들은 서로 다른 종류의 오류를 복구(recover)하며, 각각 자기만의 타입 클래스로 표현된다.
{anchorName CoeOption}`Coe` 클래스는 타입 오류(type error)를 복구하는 데 사용된다.
Lean이 타입 {anchorName Coe}`α`의 식을, 타입 {anchorName Coe}`β`가 기대되는 문맥에서 만나면, Lean은 먼저 {anchorName Coe}`α`를 {anchorName Coe}`β`로 바꾸는 강제 변환의 사슬(chain)을 이어 붙일 수 있는지 시도해 보고, 그것이 불가능할 때에만 오류를 표시한다.
{moduleName}`CoeDep` 클래스는 강제 변환되는 구체적인 값(value)을 추가 매개변수로 받으므로, 그 값에 대해 추가적인 타입 클래스 검색을 하거나, 생성자를 인스턴스에 사용해 변환의 적용 범위를 제한할 수 있다.
{moduleName}`CoeFun` 클래스는 함수 적용(function application)을 컴파일할 때 원래라면 “함수가 아님(not a function)” 오류가 되었을 상황을 가로채어, 가능하다면 함수 위치(function position)의 값을 실제 함수로 변환할 수 있게 해 준다.
