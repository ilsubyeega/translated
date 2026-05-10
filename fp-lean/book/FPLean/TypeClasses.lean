import VersoManual
import FPLean.Examples

import FPLean.TypeClasses.Pos
import FPLean.TypeClasses.Polymorphism
import FPLean.TypeClasses.OutParams
import FPLean.TypeClasses.Indexing
import FPLean.TypeClasses.Coercions
import FPLean.TypeClasses.Conveniences
import FPLean.TypeClasses.StandardClasses
import FPLean.TypeClasses.Summary

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Classes"

set_option pp.rawOnError true

#doc (Manual) "오버로딩과 타입 클래스" =>
%%%
tag := "type-classes"
%%%

많은 언어에서 내장 데이터형(built-in datatype)은 특별 대우를 받는다.
예를 들어 C와 Java에서는 {lit}`+`를 사용해 {c}`float`와 {c}`int`를 더할 수 있지만, 제3자 라이브러리(third-party library)의 임의 정밀도 수(arbitrary-precision number)에는 사용할 수 없다.
비슷하게 숫자 리터럴(numeric literal)은 내장 타입에 대해서는 직접 사용할 수 있지만, 사용자 정의 숫자 타입(user-defined number type)에는 그럴 수 없다.
다른 언어들은 연산자(operator)에 대한 {deftech}_오버로딩(overloading)_ 메커니즘을 제공하여, 같은 연산자에 새 타입에 대한 의미를 부여할 수 있게 한다.
C++과 C# 같은 이런 언어들에서는 매우 다양한 내장 연산자를 오버로드할 수 있고, 컴파일러는 타입 검사기(type checker)를 사용해 특정 구현(implementation)을 선택한다.

숫자 리터럴과 연산자 외에도, 많은 언어는 함수(function)나 메서드(method)의 오버로딩을 허용한다.
C++, Java, C#, Kotlin에서는 인수의 개수와 타입이 다른 여러 메서드 구현을 허용한다.
컴파일러는 인수의 개수와 타입을 사용해 어떤 오버로드가 의도되었는지 결정한다.

함수와 연산자 오버로딩에는 중요한 한계가 있다. 다형적 함수(polymorphic function)는 주어진 오버로드가 존재하는 타입으로만 자신의 타입 인수(type argument)를 제한할 수 없다는 점이다.
예를 들어 오버로드된 메서드가 문자열, 바이트 배열(byte array), 파일 포인터(file pointer)에 대해 정의되어 있어도, 이들 중 아무 타입에나 작동하는 두 번째 메서드를 쓸 방법은 없다.
대신 이 두 번째 메서드 역시 원래 메서드에 대한 오버로드가 있는 각 타입마다 따로 오버로드되어야 하며, 그 결과 단일 다형적 정의 대신 많은 상용구 정의(boilerplate definition)가 생긴다.
이 제한의 또 다른 결과는, 일부 연산자(예를 들어 Java의 동등성(equality))가 그다지 타당하지 않은 경우에도 _모든_ 인수 조합에 대해 정의되어 버린다는 점이다.
프로그래머가 아주 조심하지 않으면, 이는 실행 시점에 충돌(crash)하거나 조용히 잘못된 결과를 계산하는 프로그램으로 이어질 수 있다.

Lean은 Haskell에서 개척된 {deftech}_타입 클래스(type class)_ 라는 메커니즘을 사용해 오버로딩을 구현한다. 이 메커니즘은 다형성과 잘 어울리는 방식으로 연산자, 함수, 리터럴을 오버로드할 수 있게 해 준다.
타입 클래스는 오버로드 가능한 연산들의 모음을 기술한다.
새 타입에 대해 이 연산들을 오버로드하려면, 새 타입에 대한 각 연산의 구현을 담은 _인스턴스(instance)_ 를 만든다.
예를 들어 {anchorName chapterIntro}`Add`라는 이름의 타입 클래스는 덧셈(addition)을 허용하는 타입을 기술하고, {anchorTerm chapterIntro}`Nat`에 대한 {anchorTerm chapterIntro}`Add`의 인스턴스는 {anchorTerm chapterIntro}`Nat`에 대한 덧셈 구현을 제공한다.

_object-oriented_ 언어에 익숙한 사람에게는 _class_ 와 _instance_ 라는 용어가 혼란스러울 수 있다. 객체지향 언어의 클래스와 인스턴스와는 밀접한 관련이 없기 때문이다.
하지만 공통된 뿌리는 있다. 일상 언어에서 “class”는 어떤 공통 속성(attribute)을 공유하는 집단을 뜻한다.
객체지향 프로그래밍의 클래스가 공통 속성을 가진 객체들의 집단을 설명하는 것은 맞지만, 동시에 그것은 그런 집단을 기술하기 위한 특정한 언어 메커니즘을 가리키기도 한다.
타입 클래스 역시 공통 속성(즉, 특정 연산의 구현)을 공유하는 타입들을 설명하는 수단이지만, 객체지향 프로그래밍의 클래스와는 그 외에 사실상 별다른 공통점이 없다.

Lean의 타입 클래스는 Java나 C#의 _인터페이스(interface)_ 와 훨씬 더 비슷하다.
타입 클래스와 인터페이스는 모두, 어떤 타입 또는 타입들의 모음에 대해 구현되는 개념적으로 관련된 연산 집합을 설명한다.
비슷하게 타입 클래스의 인스턴스는 Java나 C# 클래스의 인스턴스라기보다는, 구현된 인터페이스가 요구하는 코드를 Java나 C# 클래스 안에 적어 놓은 것에 더 가깝다.
Java나 C#의 인터페이스와 달리, 어떤 타입의 작성자(author)가 접근할 수 없는 타입 클래스에 대해서도 그 타입에 인스턴스를 부여할 수 있다.
이 점에서 타입 클래스는 Rust의 trait와 매우 비슷하다.

{include 1 FPLean.TypeClasses.Pos}

{include 1 FPLean.TypeClasses.Polymorphism}

{include 1 FPLean.TypeClasses.OutParams}

{include 1 FPLean.TypeClasses.Indexing}

{include 1 FPLean.TypeClasses.StandardClasses}

{include 1 FPLean.TypeClasses.Coercions}

{include 1 FPLean.TypeClasses.Conveniences}

{include 1 FPLean.TypeClasses.Summary}
