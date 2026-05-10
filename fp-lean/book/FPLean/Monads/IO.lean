import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Monads.IO"

#doc (Manual) "IO 모나드" =>
%%%
tag := "io-monad"
%%%

{anchorName names}`IO`를 모나드(monad)로 이해하는 방법에는 두 가지 관점(perspective)이 있으며, 이는 {ref "running-a-program"}[프로그램 실행하기] 절에서 설명했다.
두 관점 모두 {anchorName names}`IO`에 대한 {anchorName names}`pure`와 {anchorName names}`bind`의 의미를 이해하는 데 도움이 된다.

첫 번째 관점에서 {anchorName names}`IO` 액션(action)은 Lean의 실행 시간 시스템(run-time system)에 대한 지시(instruction)다.
예를 들어 그 지시는 “이 파일 디스크립터(file descriptor)에서 문자열(string)을 읽은 뒤, 그 문자열을 가지고 순수 Lean 코드(pure Lean code)를 다시 호출하라”일 수 있다.
이 관점은 운영체제(operating system)의 시점에서 프로그램을 바라보는 _외부적(exterior)_ 관점이다.
이 경우 {anchorName names}`pure`는 실행 시간 시스템(RTS)에 어떤 효과(effect)도 요청하지 않는 {anchorName names}`IO` 액션이며, {anchorName names}`bind`는 RTS에게 먼저 하나의 잠재적으로 효과가 있는 연산(operation)을 수행하고, 그 결과값(resulting value)으로 프로그램의 나머지 부분을 호출하라고 지시한다.

두 번째 관점에서 {anchorName names}`IO` 액션은 세계 전체(the whole world)를 변환(transform)한다.
{anchorName names}`IO` 액션은 유일한 세계(unique world)를 인수로 받아 변화된 세계(changed world)를 돌려주기 때문에 실제로는 순수하다.
이 관점은 Lean 내부에서 {anchorName names}`IO`가 어떻게 표현되는지와 맞아떨어지는 _내부적(interior)_ 관점이다.
세계는 Lean 안에서 토큰(token)으로 표현되며, {anchorName names}`IO` 모나드는 각 토큰이 정확히 한 번만 사용되도록 보장하는 방식으로 구성되어 있다.

이것이 어떻게 동작하는지 보려면 정의(definition)를 한 겹씩 벗겨 보는 것이 도움이 된다.
{kw}`#print` 명령(command)은 Lean의 데이터형(datatype)과 정의의 내부 구조(internals)를 보여 준다.
예를 들어,
```anchor printNat
#print Nat
```
의 결과는 다음과 같다.
```anchorInfo printNat
inductive Nat : Type
number of parameters: 0
constructors:
Nat.zero : Nat
Nat.succ : Nat → Nat
```
그리고
```anchor printCharIsAlpha
#print Char.isAlpha
```
의 결과는 다음과 같다.
```anchorInfo printCharIsAlpha
def Char.isAlpha : Char → Bool :=
fun c => c.isUpper || c.isLower
```

때로는 {kw}`#print`의 출력(output)에 이 책에서 아직 소개하지 않은 Lean 기능(feature)이 포함되기도 한다.
예를 들어,
```anchor printListIsEmpty
#print List.isEmpty
```
는 다음을 출력한다.
```anchorInfo printListIsEmpty
def List.isEmpty.{u} : {α : Type u} → List α → Bool :=
fun {α} x =>
  match x with
  | [] => true
  | head :: tail => false
```
여기에는 정의 이름 뒤의 {lit}`.{u}`와, 단순한 {anchorTerm names}`Type` 대신 {anchorTerm names}`Type u`로 적힌 타입 표기가 포함되어 있다.
지금은 이것을 안전하게 무시해도 된다.

{anchorName names}`IO`의 정의를 출력해 보면, 이것이 더 단순한 구조(structure)들로 정의되어 있음을 알 수 있다.
```anchor printIO
#print IO
```
```anchorInfo printIO
@[reducible] def IO : Type → Type :=
EIO IO.Error
```
{anchorName printIOError}`IO.Error`는 {anchorName names}`IO` 액션이 던질 수 있는 모든 오류(error)를 나타낸다.
```anchor printIOError
#print IO.Error
```
```anchorInfo printIOError
inductive IO.Error : Type
number of parameters: 0
constructors:
IO.Error.alreadyExists : Option String → UInt32 → String → IO.Error
IO.Error.otherError : UInt32 → String → IO.Error
IO.Error.resourceBusy : UInt32 → String → IO.Error
IO.Error.resourceVanished : UInt32 → String → IO.Error
IO.Error.unsupportedOperation : UInt32 → String → IO.Error
IO.Error.hardwareFault : UInt32 → String → IO.Error
IO.Error.unsatisfiedConstraints : UInt32 → String → IO.Error
IO.Error.illegalOperation : UInt32 → String → IO.Error
IO.Error.protocolError : UInt32 → String → IO.Error
IO.Error.timeExpired : UInt32 → String → IO.Error
IO.Error.interrupted : String → UInt32 → String → IO.Error
IO.Error.noFileOrDirectory : String → UInt32 → String → IO.Error
IO.Error.invalidArgument : Option String → UInt32 → String → IO.Error
IO.Error.permissionDenied : Option String → UInt32 → String → IO.Error
IO.Error.resourceExhausted : Option String → UInt32 → String → IO.Error
IO.Error.inappropriateType : Option String → UInt32 → String → IO.Error
IO.Error.noSuchThing : Option String → UInt32 → String → IO.Error
IO.Error.unexpectedEof : IO.Error
IO.Error.userError : String → IO.Error
```
{anchorTerm names}`EIO ε α`는 타입이 {anchorName names}`ε`인 오류(error)로 종료되거나 타입이 {anchorName names}`α`인 값으로 성공(success)할 {anchorName names}`IO` 액션을 나타낸다.
이는 {anchorTerm names}`Except ε` 모나드와 마찬가지로, {anchorName names}`IO` 모나드에도 오류 처리(error handling)와 예외(exception)를 정의하는 능력이 포함되어 있음을 뜻한다.

한 겹을 더 벗겨 보면, {anchorName names}`EIO` 자체도 더 단순한 구조로 정의되어 있다.
```anchor printEIO
#print EIO
```
```anchorInfo printEIO
def EIO : Type → Type → Type :=
fun ε α => EST ε IO.RealWorld α
```
{anchorName printEStateM}`EST` 모나드는 오류와 상태(state)를 모두 포함한다. 이는 {anchorName names}`Except`와 {anchorName State (module := Examples.Monads)}`State`를 결합한 것과 비슷하다.
이 모나드는 또 다른 타입인 {anchorName printEStateMResult}`EST.Out`을 사용해 정의된다.
```anchor printEStateM
#print EST
```
```anchorInfo printEStateM
def EST : Type → Type → Type → Type :=
fun ε σ α => Void σ → EST.Out ε σ α
```
즉, 타입이 {anchorTerm EStateMNames}`EST ε σ α`인 프로그램은 타입이 {anchorName EStateMNames}`σ`인 초기 상태(initial state)를 받아 {anchorTerm EStateMNames}`EST.Out ε σ α`를 돌려주는 함수다.
상태는 타입 {anchorName VoidSigma}`Void`로 감싸져 있는데, 이것은 컴파일된 코드(compiled code)에서 값을 지우도록(erased) 만드는 내부 원시 기능(internal primitive)이다. {anchorTerm VoidSigma}`Void σ`는 {anchorName save (module:=Examples.Monads)}`Unit`와 같은 표현(representation)을 가진다.

{anchorName EStateMNames}`EST.Out`은 {anchorName names}`Except`의 정의와 매우 닮아 있으며, 성공적 종료(successful termination)를 나타내는 생성자 하나와 오류(error)를 나타내는 생성자 하나를 갖는다.
```anchor printEStateMResult
#print EST.Out
```
```anchorInfo printEStateMResult
inductive EST.Out : Type → Type → Type → Type
number of parameters: 3
constructors:
EST.Out.ok : {ε σ α : Type} → α → Void σ → EST.Out ε σ α
EST.Out.error : {ε σ α : Type} → ε → Void σ → EST.Out ε σ α
```
{anchorTerm Except (module:=Examples.Monads)}`Except ε α`와 마찬가지로, {anchorName names (show := ok)}`EST.Out.ok` 생성자에는 타입이 {anchorName Except (module:=Examples.Monads)}`α`인 결과(result)가 들어 있고, {anchorName names (show := error)}`EST.Out.error` 생성자에는 타입이 {anchorName Except (module:=Examples.Monads)}`ε`인 예외(exception)가 들어 있다.
하지만 {anchorName names}`Except`와 달리, 두 생성자 모두 계산(computation)의 최종 상태(final state)를 담는 추가 상태 필드(state field)를 하나 더 가진다.

{anchorTerm names}`EST ε σ`에 대한 {anchorName names}`Monad` 인스턴스는 {anchorName names}`pure`와 {anchorName names}`bind`를 필요로 한다.
{anchorName State (module:=Examples.Monads)}`State`의 경우와 마찬가지로, {anchorName names}`EST`에 대한 {anchorName names}`pure`의 구현은 초기 상태(initial state)를 받아 그것을 바꾸지 않고 그대로 돌려준다. 그리고 {anchorName names}`Except`의 경우와 마찬가지로, 자신의 인수를 {anchorName names (show := ok)}`EST.Out.ok` 생성자 안에 담아 돌려준다.
```anchor printEStateMpure
#print EST.pure
```
```anchorInfo printEStateMpure
protected def EST.pure : {α ε σ : Type} → α → EST ε σ α :=
fun {α ε σ} a s => EST.Out.ok a s
```
{kw}`protected`는 {anchorName names}`EST` 네임스페이스(namespace)를 열었더라도 전체 이름(full name)인 {anchorName printEStateMpure}`EST.pure`를 사용해야 함을 뜻한다.

마찬가지로 {anchorName names}`EST`에 대한 {anchorName names}`bind`는 초기 상태를 인수로 받는다.
그 상태를 첫 번째 액션(action)에 전달한 다음, {anchorName names}`Except`에 대한 {anchorName names}`bind`와 마찬가지로 그 결과가 오류인지 검사한다.
오류라면 오류를 바꾸지 않고 그대로 돌려주며, {anchorName names}`bind`의 두 번째 인수는 사용되지 않는다.
결과가 성공이었다면, 두 번째 인수는 반환된 값과 결과 상태(resulting state) 모두에 적용된다.
```anchor printEStateMbind
#print EST.bind
```
```anchorInfo printEStateMbind
protected def EST.bind : {ε σ α β : Type} → EST ε σ α → (α → EST ε σ β) → EST ε σ β :=
fun {ε σ α β} x f s =>
  match x s with
  | EST.Out.ok a s => f a s
  | EST.Out.error e s => EST.Out.error e s
```

이 모든 것을 종합하면, {anchorName names}`IO`는 상태(state)와 오류(error)를 동시에 추적하는 모나드다.
사용 가능한 오류들의 집합은 {anchorName printIOError}`IO.Error` 데이터형(datatype)이 주며, 여기에는 프로그램에서 발생할 수 있는 여러 문제를 설명하는 생성자(constructor)들이 들어 있다.
상태는 실제 세계(real world)를 나타내는 타입인 {anchorTerm RealWorld}`IO.RealWorld`다.
각 기본 {anchorName names}`IO` 액션은 이 실제 세계를 받아 또 다른 세계를 돌려주며, 그와 함께 오류(error)나 결과(result) 가운데 하나를 짝지어 돌려준다.
{anchorName names}`IO`에서 {anchorName names}`pure`는 세계를 바꾸지 않고 그대로 돌려주며, {anchorName names}`bind`는 한 액션(action)에서 수정된 세계를 다음 액션으로 넘긴다.

우주 전체(the entire universe)는 컴퓨터 메모리(memory)에 들어가지 않으므로, 이리저리 전달되는 세계는 단지 표현(representation)일 뿐이다.
세계 토큰(world token)이 재사용되지 않는 한, 이 표현은 안전하다.
타입 {anchorTerm RealWorld}`IO.RealWorld`는 {anchorName VoidSigma}`Void` 내부에서만 사용되기 때문에 아무 표현도 필요하지 않은 사소한(trivial) 원시 타입(primitive type)이다.
