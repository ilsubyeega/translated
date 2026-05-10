import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.MonadTransformers.Defs"

#doc (Manual) "요약" =>
%%%
tag := "summary"
%%%

# 모나드 결합(combining monads)

모나드는 대개 여러 효과(effect)의 조합을 사용해 정의된다.
예를 들어 상태(state)와 예외(exception)가 함께 있는 프로그램은 두 모나드를 동시에 필요로 한다.
한 모나드의 결과(result)를 다른 모나드의 값으로 삼는 방식으로 모나드를 _겹쳐 놓을(nest)_ 수 있지만, 이 방법만으로는 보통 기대하는 모나드 인터페이스(monad interface)를 자동으로 얻지 못한다.
모나드 변환자(monad transformer)는 기존 모나드 위에 새로운 효과를 추가하는 표준적 방법을 제공한다.

# 효과를 위한 타입 클래스(type class)
%%%
tag := none
%%%

효과는 구체적인 모나드(concrete monad)를 직접 언급하는 대신, 타입 클래스 인터페이스(interface)를 통해 기술할 수 있다.
예를 들어 읽기 전용 환경(read-only environment), 가변 상태, 예외는 각각 {anchorName ReaderT}`MonadReader`, {anchorName ReaderT}`MonadState`, {anchorName ReaderT}`MonadExcept` 같은 인터페이스로 표현할 수 있다.
이렇게 하면 프로그램은 필요한 효과만 선언하고, 그 효과를 어떤 모나드 변환자 스택(transformer stack)으로 제공할지는 나중에 정할 수 있다.
이는 코드 재사용(code re-use)을 크게 늘려 준다.

# 모나드 변환자는 가환하지 않는다(monad transformers don't commute)
%%%
tag := none
%%%

같은 변환자들을 사용하더라도 순서(order)가 달라지면 다른 모나드가 될 수 있다.
특히 상태와 예외를 결합할 때는, 예외가 발생했을 때 상태를 보존할지 롤백할지가 순서에 따라 달라진다.
따라서 모나드 변환자 스택을 설계할 때는, 단순히 필요한 효과 목록만 보는 것이 아니라 그 효과들이 어떤 의미론(semantics)으로 상호작용해야 하는지도 함께 고려해야 한다.

# 모나드 변환자를 위한 {kw}`do` 표기({kw}`do`-notation for monad transformers)
%%%
tag := none
%%%

Lean의 {kw}`do` 표기는 모나드 프로그램을 더 읽기 쉽게 만들어 줄 뿐 아니라, 모나드 변환자와 함께 쓸 때도 여러 편의 기능(convenience feature)을 제공한다.
단일 분기 {kw}`if`, 조기 반환(early return), 루프(loop), 가변 변수(mutable variable)는 모두 {kw}`do` 블록 안에서 명령형 스타일(imperative style)을 부분적으로 재현한다.
하지만 이 기능들은 결국 모나드와 그 위의 변환자들을 사용해 번역되므로, 표면 문법(surface syntax) 뒤에 어떤 모나드 연산이 숨어 있는지 이해하는 것이 중요하다.
