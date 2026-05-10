import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Monads.Class"

#doc (Manual) "요약" =>
%%%
tag := "monads-summary"
%%%

# 부수 효과 인코딩하기
%%%
tag := none
%%%

Lean은 순수 함수형 언어(pure functional language)다.
이는 가변 변수(mutable variable), 로깅(logging), 예외(exception) 같은 부수 효과(side effect)를 언어에 내장하고 있지 않다는 뜻이다.
하지만 대부분의 부수 효과는 함수(function)와 귀납적 타입(inductive type) 또는 구조체(structure)의 조합을 사용해 _인코딩(encode)_ 할 수 있다.
예를 들어 가변 상태(mutable state)는 초기 상태(initial state)에서 최종 상태(final state)와 결과(result)의 쌍으로 가는 함수로 인코딩할 수 있고, 예외는 성공적인 종료와 오류를 위한 생성자(constructor)를 가진 귀납적 타입으로 인코딩할 수 있다.

인코딩된 효과(effect)의 각 집합은 하나의 타입(type)이다.
따라서 프로그램이 이러한 인코딩된 효과를 사용한다면, 그 사실은 프로그램의 타입에 드러난다.
함수형 프로그래밍(functional programming)은 프로그램이 효과를 사용할 수 없다는 뜻이 아니라, 어떤 효과를 사용하는지에 대해 프로그램이 _정직(honest)_ 해야 한다는 뜻이다.
Lean의 타입 시그니처(type signature)는 함수가 기대하는 인수의 타입과 반환 결과의 타입뿐 아니라, 그 함수가 어떤 효과를 사용할 수 있는지도 기술한다.

# 모나드 타입 클래스
%%%
tag := none
%%%

효과를 어디서나 허용하는 언어에서도 순수 함수형 프로그램을 작성하는 것은 가능하다.
예를 들어 {python}`2 + 3`은 아무 효과도 없는 유효한 Python 프로그램이다.
마찬가지로 효과가 있는 프로그램들을 결합(combine)하려면, 그 효과들이 어떤 순서(order)로 일어나야 하는지 말할 수 있는 방법이 필요하다.
가령 예외(exception)를 던지는 일이 변수를 수정하기 전인지 후인지가 중요할 수 있기 때문이다.

타입 클래스 {anchorName FakeMonad}`Monad`는 이 두 가지 중요한 성질을 포착한다.
이 클래스에는 두 메서드(method)가 있다. {anchorName FakeMonad}`pure`는 효과가 없는 프로그램을 나타내고, {anchorName FakeMonad}`bind`는 효과가 있는 프로그램들을 순서대로 실행(sequence)한다.
{anchorName FakeMonad}`Monad` 인스턴스(instance)에 대한 계약(contract)은 {anchorName FakeMonad}`bind`와 {anchorName FakeMonad}`pure`가 실제로 순수 계산(pure computation)과 순서화(sequencing)를 제대로 포착하도록 보장한다.

# 모나드를 위한 {kw}`do` 표기법
%%%
tag := none
%%%

{kw}`do` 표기법(notation)은 {moduleName}`IO`에만 한정되지 않고 어떤 모나드에 대해서도 동작한다.
이 표기법을 사용하면 모나드를 쓰는 프로그램을 문장(statement)이 차례로 이어지는 스타일로 작성할 수 있어서, 문장 중심 언어(statement-oriented language)를 떠올리게 한다.
또한 {kw}`do` 표기법은 중첩 액션(nested action) 같은 여러 편의 축약(shorthand)도 제공한다.
{kw}`do`로 작성한 프로그램은 내부적으로 {lit}`>>=` 적용으로 번역된다.

# 사용자 정의 모나드
%%%
tag := none
%%%

서로 다른 언어는 서로 다른 부수 효과 집합을 제공한다.
대부분의 언어에는 가변 변수와 파일 입출력(file I/O)이 있지만, 예외(exception) 같은 기능이 모두에게 있는 것은 아니다.
또 어떤 언어는 드물거나 독특한 효과, 예를 들어 Icon의 검색 기반 프로그램 실행(search-based program execution), Scheme과 Ruby의 continuation, Common Lisp의 재개 가능한 예외(resumable exception)를 제공한다.
효과를 모나드로 인코딩하는 것의 장점은 프로그램이 언어가 제공하는 효과 집합에만 묶이지 않는다는 점이다.
Lean은 어떤 모나드로든 프로그래밍하기 편리하도록 설계되었기 때문에, 프로그래머는 각 애플리케이션(application)에 정확히 맞는 부수 효과 집합을 자유롭게 선택할 수 있다.

# {lit}`IO` 모나드
%%%
tag := none
%%%

실제 세계(real world)에 영향을 줄 수 있는 프로그램은 Lean에서 {moduleName}`IO` 액션(action)으로 작성된다.
{moduleName}`IO`는 많은 모나드 가운데 하나다.
{moduleName}`IO` 모나드는 상태(state)와 예외(exception)를 인코딩하며, 상태는 세계의 상태를 추적하는 데 사용되고 예외는 실패(failure)와 복구(recovery)를 모델링(model)한다.
