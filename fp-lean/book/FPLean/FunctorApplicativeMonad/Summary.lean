import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.FunctorApplicativeMonad.ActualDefs"

#doc (Manual) "요약" =>
%%%
tag := "structure-applicative-monad-summary"
%%%

# 타입 클래스(type class)와 구조체(structure)
%%%
tag := none
%%%

배후에서 타입 클래스는 구조체로 표현된다.
클래스를 정의하면 구조체가 정의되고, 추가로 빈 인스턴스 표(instance table)도 하나 만들어진다.
인스턴스를 정의하면 그 구조체를 타입으로 갖는 값(value)이나, 그 구조체를 반환할 수 있는 함수(function)가 만들어지고, 표에도 항목(entry)이 추가된다.
인스턴스 탐색(instance search)은 인스턴스 표를 참조해 인스턴스를 구성하는 과정으로 이루어진다.
구조체와 클래스는 모두 필드(field)에 대한 기본값(default value)을 제공할 수 있는데, 이는 메서드(method)의 기본 구현(default implementation)이다.

# 구조체와 상속(structure and inheritance)
%%%
tag := none
%%%

구조체는 다른 구조체를 상속(inherit)할 수 있다.
배후에서, 다른 구조체를 상속하는 구조체는 원래 구조체의 인스턴스를 필드로 포함한다.
즉, 상속은 합성(composition)으로 구현된다.
다중 상속(multiple inheritance)을 사용할 때는 다이아몬드 문제(diamond problem)를 피하기 위해 추가 부모 구조체의 고유 필드(unique field)만 사용하고, 보통 부모 값을 꺼내는 데 쓰일 함수는 그 값을 _구성_ 하도록 조직된다.
레코드 점 표기(record dot notation)는 구조체 상속을 고려한다.

타입 클래스는 약간의 자동화(automation)가 더해진 구조체일 뿐이므로, 이 모든 기능은 타입 클래스에서도 사용할 수 있다.
기본 메서드(default method)와 함께 사용하면, 세밀한 인터페이스(interface) 계층(hierarchy)을 만들 수 있으면서도 클라이언트(client)에게 큰 부담을 주지 않는다. 더 큰 클래스가 상속하는 작은 클래스들은 자동으로 구현될 수 있기 때문이다.

# 적용적 함자(applicative functor)
%%%
tag := none
%%%

적용적 함자는 두 개의 추가 연산을 가진 함자다.
 * {anchorName Applicative}`pure`: {anchorName Monad}`Monad`의 그것과 같은 연산자
 * {anchorName Seq}`seq`: 함자(functor)의 문맥(context) 안에서 함수를 적용할 수 있게 해 주는 연산

모나드가 제어 흐름(control flow)을 갖는 임의의 프로그램(arbitrary program)을 표현할 수 있는 반면, 적용적 함자는 함수 인수를 왼쪽에서 오른쪽으로만 실행할 수 있다.
적용적 함자는 덜 강력하기 때문에, 그 인터페이스를 기준으로 작성된 프로그램에 제공하는 제어력(control)은 더 적지만, 메서드 구현자(implementor)는 더 큰 자유도(degree of freedom)를 가진다.
어떤 유용한 타입은 {anchorName Applicative}`Applicative`는 구현할 수 있지만 {anchorName Monad}`Monad`는 구현하지 못한다.

실제로 타입 클래스 {anchorName HonestFunctor}`Functor`, {anchorName Applicative}`Applicative`, {anchorName Monad}`Monad`는 능력(power)의 계층을 이룬다.
계층을 따라 {anchorName HonestFunctor}`Functor`에서 {anchorName Monad}`Monad` 쪽으로 올라갈수록 더 강력한 프로그램을 작성할 수 있지만, 더 강력한 클래스를 구현하는 타입은 그만큼 적어진다.
다형 프로그램(polymorphic program)은 가능한 한 약한 추상화(abstraction)를 사용하도록 작성해야 하고, 데이터형(datatype)에는 가능한 한 강력한 인스턴스를 부여해야 한다.
그래야 코드 재사용(code re-use)이 최대화된다.
더 강력한 타입 클래스는 덜 강력한 타입 클래스를 확장하므로, {anchorName Monad}`Monad` 구현은 {anchorName HonestFunctor}`Functor`와 {anchorName Applicative}`Applicative` 구현도 공짜로 제공한다.

각 클래스에는 구현해야 할 메서드 집합과, 그 메서드가 따라야 할 추가 규칙(additional rule)을 명시하는 대응 계약(contract)이 있다.
이 인터페이스를 기준으로 작성된 프로그램은 추가 규칙이 지켜진다고 기대하며, 그렇지 않으면 버그가 생길 수 있다.
{anchorName Applicative}`Applicative`의 메서드로부터 {anchorName HonestFunctor}`Functor`의 메서드를 정의하는 기본 구현, 그리고 {anchorName Monad}`Monad`의 메서드로부터 {anchorName Applicative}`Applicative`의 메서드를 정의하는 기본 구현은 이런 규칙을 만족한다.

# 우주(universe)
%%%
tag := none
%%%

Lean을 프로그래밍 언어이자 정리 증명기로 사용하려면 언어에 몇 가지 제약(restriction)이 필요하다.
여기에는 모든 재귀 함수(recursive function)가 종료(terminate)하거나, 그렇지 않다면 {kw}`partial`로 표시되고 비거주(uninhabited) 타입이 아닌 것을 반환하도록 작성되어야 한다는 제약이 포함된다.
또한 어떤 종류의 논리적 역설(logical paradox)은 타입으로 표현할 수 없어야 한다.

특정 역설을 배제하는 제약 가운데 하나는 모든 타입이 _우주(universe)_ 에 배정된다는 점이다.
우주는 {anchorTerm extras}`Prop`, {anchorTerm extras}`Type`, {anchorTerm extras}`Type 1`, {anchorTerm extras}`Type 2` 등과 같은 타입이다.
이 타입들은 다른 타입을 설명한다. 마치 {anchorTerm extras}`0`, {anchorTerm extras}`17`이 {anchorName extras}`Nat`에 의해 설명되는 것처럼, {anchorName extras}`Nat`은 {anchorTerm extras}`Type`에 의해 설명되고, {anchorTerm extras}`Type`은 {anchorTerm extras}`Type 1`에 의해 설명된다.
타입을 인수로 받는 함수의 타입은 그 인수의 우주보다 더 큰 우주에 있어야 한다.

선언된 각 데이터형마다 우주가 있기 때문에, 타입을 데이터처럼 사용하는 코드를 쓰다 보면 금세 번거로워질 수 있다. 각 다형 타입을 {anchorTerm extras}`Type 1`에서 오는 인수도 받도록 복사해서 붙여 넣어야 할 수 있기 때문이다.
_우주 다형성(universe polymorphism)_ 이라는 기능은, 보통의 다형성이 프로그램이 타입을 인수로 받게 해 주는 것과 마찬가지로, Lean 프로그램과 데이터형이 우주 수준(universe level)을 인수로 받게 해 준다.
일반적으로 Lean 라이브러리에서는 다형 연산(polymorphic operation) 라이브러리를 구현할 때 우주 다형성을 사용하는 편이 좋다.
