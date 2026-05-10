import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.DependentTypes"

#doc (Manual) "요약" =>
%%%
tag := "dependent-types-summary"
%%%

# 의존 타입
%%%
tag := none
%%%

함수 호출(function call)과 보통의 데이터 생성자(data constructor)처럼, 타입이 아닌 코드(non-type code)를 포함하는 의존 타입(dependent type)은 타입 시스템(type system)의 표현력(expressive power)을 엄청나게 끌어올린다.
인수의 _값(value)_ 으로부터 타입을 _계산(compute)_ 할 수 있다는 능력은, 함수의 반환 타입(return type)이 어떤 인수가 주어졌는지에 따라 달라질 수 있음을 뜻한다.
이를 사용하면, 예를 들어 데이터베이스 질의의 결과 타입이 데이터베이스의 스키마(schema)와 실제로 수행한 질의에 의존하게 만들 수 있다.
그러면서도 질의 결과에 대해 실패 가능성이 있는 캐스트(cast) 연산을 전혀 사용할 필요가 없다.
질의가 바뀌면 질의 실행 결과의 타입도 함께 바뀌므로, 컴파일 시점(compile time)에 즉각적인 피드백(feedback)을 얻을 수 있다.

함수의 반환 타입이 값에 의존할 때, 그 값을 패턴 매칭(pattern matching)으로 분석하면 타입이 _정제(refined)_ 될 수 있다.
즉 어떤 값을 가리키는 변수가 패턴 안의 생성자로 치환된다.
함수의 타입 시그니처(type signature)는 반환 타입이 인수 값에 어떻게 의존하는지를 문서화하고, 패턴 매칭은 각 가능한 인수에 대해 그 반환 타입을 어떻게 만족시킬 수 있는지를 설명한다.

타입 안에 등장하는 보통의 코드는 타입 검사(type checking) 중에 실행되지만, 무한 루프에 빠질 수 있는 {kw}`partial` 함수는 호출되지 않는다.
대체로 이 계산은 {ref "evaluating"}[이 책 맨 처음]에서 소개한 보통의 평가 규칙(evaluation rule)을 따른다.
즉 식(expression)은 최종 값(final value)이 나올 때까지 점차 그 값으로 치환된다.
하지만 타입 검사 중 계산은 실행 시점 계산(run-time computation)과 중요한 차이가 하나 있다.
타입 안의 어떤 값은 아직 그 값이 알려지지 않은 _변수(variable)_ 일 수 있다는 점이다.
이 경우 패턴 매칭은 “막혀(stuck)” 더 이상 진행하지 않으며, 특정 생성자가 선택될 때까지 기다린다.
예를 들어 다른 패턴 매칭이 그것을 드러내 줄 때까지 그렇다.
타입 수준 계산(type-level computation)은 일종의 부분 평가(partial evaluation)로 볼 수 있다.
충분히 알려진 프로그램 부분만 계산하고, 나머지는 그대로 남겨 두기 때문이다.

# 유니버스 패턴
%%%
tag := none
%%%

의존 타입을 다룰 때 흔히 쓰이는 패턴 하나는 타입 시스템의 일부 부분집합을 떼어 내는 것이다.
예를 들어 데이터베이스 질의 라이브러리는 길이가 가변인 문자열, 길이가 고정된 문자열, 어떤 범위 안의 숫자는 반환할 수 있을지 몰라도, 함수(function), 사용자 정의 데이터형(user-defined datatype), {anchorName otherEx}`IO` 액션은 결코 반환하지 않을 수 있다.
이처럼 특정 영역(domain)에 맞는 타입 시스템 부분집합은, 원하는 타입 구조에 맞는 생성자를 가진 데이터형을 먼저 정의하고, 이어서 이 데이터형의 값을 진짜 타입으로 해석하는 함수를 정의함으로써 만들 수 있다.
이 데이터형의 생성자를 그 타입들의 _코드(code)_ 라고 하며, 이런 전체 패턴을 때로 _Tarski 스타일 유니버스(universe à la Tarski)_ 라고 부른다.
문맥상 {anchorTerm otherEx}`Type 3`이나 {anchorTerm otherEx}`Prop` 같은 보통의 유니버스를 뜻하는 것이 아님이 분명할 때는 그냥 _유니버스(universe)_ 라고도 부른다.

사용자 정의 유니버스(custom universe)는, 관심 있는 각 타입에 대해 인스턴스(instance)를 제공하는 타입 클래스(type class)를 정의하는 방법의 대안이다.
타입 클래스는 확장 가능(extensible)하지만, 확장 가능성이 항상 바람직한 것은 아니다.
사용자 정의 유니버스를 정의하면 타입을 직접 사용하는 것보다 몇 가지 장점이 있다.
 * 동등성 검사(equality testing)나 직렬화(serialization)처럼, 유니버스 안의 _어떤_ 타입에도 적용되는 일반 연산(generic operation)을 코드에 대한 재귀로 구현할 수 있다.
 * 외부 시스템이 받아들일 수 있는 타입을 정확하게 표현할 수 있고, 코드 데이터형의 정의 자체가 무엇을 기대할 수 있는지 문서화 역할을 한다.
 * Lean의 패턴 매칭 완전성 검사기(completeness checker)는 어떤 코드도 빠뜨리지 않았음을 보장해 준다. 반면 타입 클래스 기반 해법은 빠진 인스턴스 오류를 클라이언트 코드(client code)까지 미뤄 둔다.

# 색인된 패밀리
%%%
tag := none
%%%

데이터형(datatype)은 서로 다른 두 종류의 인수를 받을 수 있다.
_매개변수(parameter)_ 는 데이터형의 각 생성자에서 동일하지만, _인덱스(index)_ 는 생성자마다 달라질 수 있다.
주어진 인덱스를 선택하면, 데이터형의 일부 생성자만 사용할 수 있다.
예를 들어 {anchorName otherEx}`Vect.nil`은 길이 인덱스(length index)가 {anchorTerm Vect}`0`일 때만 사용할 수 있고, {anchorName consNotLengthN}`Vect.cons`는 어떤 {anchorName Vect}`n`에 대해 길이 인덱스가 {anchorTerm Vect}`n+1`일 때만 사용할 수 있다.
매개변수는 보통 데이터형 선언에서 콜론 앞에 이름 붙은 인수로 쓰이고, 인덱스는 콜론 뒤 함수 타입(function type)의 인수로 쓰이지만, Lean은 콜론 뒤의 인수가 실제로는 매개변수처럼 사용되는 경우도 추론할 수 있다.

색인된 패밀리는 데이터 사이의 복잡한 관계를 표현하게 해 주며, 이 모든 것은 컴파일러가 검사한다.
데이터형의 불변식(invariant)을 직접 코드화할 수 있고, 그 불변식을 깨뜨리는 일은 잠깐이라도 불가능하다.
데이터형의 불변식을 컴파일러에게 알려 주면 큰 이점이 하나 생긴다.
이제 컴파일러가 그 불변식을 만족시키기 위해 무엇을 해야 하는지 프로그래머에게 알려 줄 수 있기 때문이다.
밑줄(underscore)에서 나오는 오류를 비롯해, 컴파일 시점 오류를 전략적으로 활용하면 프로그래밍 사고 과정의 일부를 Lean에 떠넘길 수 있고, 프로그래머는 다른 문제를 걱정할 정신적 여유를 얻는다.

하지만 색인된 패밀리로 불변식을 부호화하면 어려움도 따른다.
첫째, 각 불변식마다 전용 데이터형이 필요하고, 그에 따라 전용 지원 라이브러리도 필요하다.
결국 {anchorName otherEx}`List.zip`과 {anchorName VectZip}`Vect.zip`은 서로 바꿔 쓸 수 없다.
이는 코드 중복(code duplication)으로 이어질 수 있다.
둘째, 색인된 패밀리를 편리하게 사용하려면, 타입 안에서 사용되는 함수의 재귀 구조가 타입 검사를 받는 프로그램의 재귀 구조와 맞아떨어져야 한다.
색인된 패밀리로 프로그래밍하는 일은 올바른 우연(coincidence)이 일어나도록 배치하는 기술이다.
이런 우연이 부족할 때는 동등성 증명(equality proof)에 기대어 우회할 수도 있지만, 어렵고 프로그램이 암호 같은 정당화(cryptic justification)로 가득 차기 쉽다.
셋째, 타입 검사 중에 큰 값에 대해 복잡한 코드를 실행하면 컴파일 시간(compile time)이 느려질 수 있다.
복잡한 프로그램에서 이런 느려짐을 피하려면 전문적인 기법이 필요할 수 있다.

# 정의상 동등성과 명제적 동등성
%%%
tag := none
%%%

Lean의 타입 검사기는 때때로 두 타입을 서로 바꾸어 써도 되는지 확인해야 한다.
타입에는 임의의 프로그램이 들어갈 수 있으므로, 결국 임의의 프로그램이 서로 같은지도 검사할 수 있어야 한다.
하지만 임의의 프로그램에 대해 완전히 일반적인 수학적 동등성(mathematical equality)을 효율적으로 검사하는 알고리즘은 없다.
이 문제를 우회하기 위해 Lean에는 두 가지 동등성 개념이 있다.

 * _정의상 동등성(definitional equality)_ 은 동등성의 하부근사(underapproximation)로서, 본질적으로 계산(computation)과 묶인 변수(bound variable)의 이름 바꾸기를 무시한 문법적 표현(syntactic representation)의 동등성을 검사한다. Lean은 필요한 상황에서 정의상 동등성을 자동으로 검사한다.

 * _명제적 동등성(propositional equality)_ 은 프로그래머가 명시적으로 증명하고, 또 명시적으로 호출해야 한다. 그 대신 Lean은 그 증명이 유효한지, 그리고 그 호출이 올바른 목표를 달성하는지 자동으로 검사한다.

이 두 동등성 개념은 프로그래머와 Lean 사이의 역할 분담(division of labor)을 나타낸다.
정의상 동등성은 단순하지만 자동이고, 명제적 동등성은 수동이지만 표현력이 높다.
명제적 동등성은 타입 안에서 계산이 멈춰 버린 프로그램을 다시 움직이게 만드는 데 사용할 수 있다.

하지만 타입 수준 계산이 막힌 것을 풀기 위해 명제적 동등성을 자주 사용하는 일은 대체로 코드 냄새(code smell)다.
이는 대개 필요한 우연들이 잘 설계되지 않았다는 뜻이며, 보통은 타입과 인덱스를 다시 설계하거나, 필요한 불변식을 강제하는 다른 기법을 쓰는 편이 낫다.
반면 명제적 동등성이 어떤 프로그램이 명세(specification)를 만족함을 증명하는 데 쓰이거나, 부분 타입(subtype)의 일부로 쓰이는 경우에는 덜 의심해도 된다.
