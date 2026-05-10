import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.MonadTransformers.Defs"

#doc (Manual) "모나드 구성 도구 상자(a monad construction kit)" =>

{anchorName m}`ReaderT`만이 유용한 모나드 변환자(monad transformer)는 아니다.
이 절에서는 추가적인 여러 변환자를 설명한다.
각 모나드 변환자는 다음으로 이루어진다.
 1. 모나드를 인수로 받는 정의(definition) 또는 데이터형(datatype) {anchorName general}`T`.
    보통 타입은 {anchorTerm general}`(Type u → Type v) → Type u → Type v`와 비슷해야 하지만, 모나드 앞에 추가 인수(additional argument)를 더 받을 수도 있다.
 2. {anchorTerm general}`Monad m` 인스턴스에 의존하는 {anchorTerm general}`T m`에 대한 {anchorName general}`Monad` 인스턴스. 이것으로 변환된 모나드를 실제 모나드처럼 사용할 수 있다.
 3. 임의의 모나드 {anchorName general}`m`에 대해, 타입 {anchorTerm general}`m α`의 액션을 타입 {anchorTerm general}`T m α`의 액션으로 번역하는 {anchorName general}`MonadLift` 인스턴스. 이것으로 기반 모나드(underlying monad)의 액션을 변환된 모나드에서 사용할 수 있다.

더 나아가, 변환자에 대한 {anchorName general}`Monad` 인스턴스는 적어도 기반 {anchorName general}`Monad` 인스턴스가 계약(contract)을 만족할 때 {anchorName general}`Monad` 계약을 따라야 한다.
또한 {anchorTerm general}`monadLift (pure x : m α)`는 변환된 모나드 안에서 {anchorTerm general}`pure x`와 동치여야 하며, {anchorName general}`monadLift`는 {anchorName MonadStateT}`bind` 위로 분배(distribute)되어야 한다. 즉, {anchorTerm general}`monadLift (x >>= f : m α)`는 {anchorTerm general}`(monadLift x : m α) >>= fun y => monadLift (f y)`와 같아야 한다.

많은 모나드 변환자는 추가로 {anchorName m}`MonadReader` 스타일의 타입 클래스도 정의하여, 해당 모나드에서 실제로 사용 가능한 효과(actual effect)를 설명한다.
이는 더 큰 유연성(flexibility)을 제공할 수 있다. 프로그램을 인터페이스(interface)에만 의존하도록 작성할 수 있고, 기반 모나드가 특정 변환자로 구현되어야 한다고 제한하지 않아도 되기 때문이다.
타입 클래스는 프로그램이 자신의 요구 사항(requirement)을 표현하는 방법이고, 모나드 변환자는 그 요구 사항을 충족하는 편리한 방법이다.


# {lit}`OptionT`를 이용한 실패(failure)
%%%
tag := "OptionT"
%%%

실패(failure)를 나타내는 {anchorName OptionExcept}`Option` 모나드와, 예외(exception)를 나타내는 {anchorName M1eval}`Except` 모나드에는 각각 대응하는 변환자가 있다.
{anchorName OptionTdef}`Option`의 경우, 원래는 타입 {anchorName OptionTdef}`α` 값을 담을 자리에 타입 {anchorTerm OptionTdef}`Option α` 값을 담도록 바꾸면 어떤 모나드에도 실패를 추가할 수 있다.
예를 들어 {anchorTerm m}`IO (Option α)`는 타입 {anchorName m}`α` 값을 항상 반환하지는 않는 {anchorName m}`IO` 액션을 나타낸다.
이로부터 모나드 변환자 {anchorName OptionTdef}`OptionT`의 정의가 자연스럽게 나온다.

```anchor OptionTdef
def OptionT (m : Type u → Type v) (α : Type u) : Type v :=
  m (Option α)
```

{anchorName OptionTdef}`OptionT`가 실제로 쓰이는 예로, 사용자에게 질문을 하는 프로그램을 생각해 보자.
함수 {anchorName getSomeInput}`getSomeInput`은 한 줄 입력을 받고 양 끝의 공백(whitespace)을 제거한다.
그 결과 잘린(trimmed) 입력이 비어 있지 않으면 그것을 반환하고, 공백이 아닌 문자가 하나도 없으면 함수는 실패한다.

```anchor getSomeInput
def getSomeInput : OptionT IO String := do
  let input ← (← IO.getStdin).getLine
  let trimmed := input.trim
  if trimmed == "" then
    failure
  else pure trimmed
```
이 예제 응용(application)은 사용자의 이름과 가장 좋아하는 딱정벌레 종(species)을 기록한다.

```anchor UserInfo
structure UserInfo where
  name : String
  favoriteBeetle : String
```
사용자에게 입력을 묻는 코드는 {anchorName m}`IO`만 사용하는 함수보다 더 장황하지 않다.

```anchor getUserInfo
def getUserInfo : OptionT IO UserInfo := do
  IO.println "What is your name?"
  let name ← getSomeInput
  IO.println "What is your favorite species of beetle?"
  let beetle ← getSomeInput
  pure ⟨name, beetle⟩
```
하지만 이 함수는 단순한 {anchorName m}`IO`가 아니라 {anchorTerm getSomeInput}`OptionT IO` 문맥(context)에서 실행되므로, 첫 번째 {anchorName getSomeInput}`getSomeInput` 호출이 실패하면 전체 {anchorName getUserInfo}`getUserInfo`도 실패하며, 딱정벌레에 대한 질문에는 제어(control)가 도달하지 않는다.
메인 함수 {anchorName interact}`interact`는 순수한 {anchorName m}`IO` 문맥에서 {anchorName interact}`getUserInfo`를 호출하며, 그 덕분에 내부 {anchorName m}`Option`에 대한 패턴 매칭(pattern matching)을 통해 호출이 성공했는지 실패했는지 검사할 수 있다.

```anchor interact
def interact : IO Unit := do
  match ← getUserInfo with
  | none =>
    IO.eprintln "Missing info"
  | some ⟨name, beetle⟩ =>
    IO.println s!"Hello {name}, whose favorite beetle is {beetle}."
```

## Monad 인스턴스(instance)
%%%
tag := "OptionT-monad-instance"
%%%

모나드 인스턴스를 작성해 보면 한 가지 어려움이 드러난다.
타입만 놓고 보면, {anchorName MonadExceptT}`pure`는 기반 모나드 {anchorName firstMonadOptionT}`m`의 {anchorName MonadMissingUni}`pure`와 {anchorName firstMonadOptionT}`some`을 함께 사용해야 한다.
{anchorName m}`Option`의 {anchorName firstMonadOptionT}`bind`가 첫 번째 인수에서 분기(branch)하여 {anchorName firstMonadOptionT}`none`을 전파하는 것처럼, {anchorName firstMonadOptionT}`OptionT`의 {anchorName firstMonadOptionT}`bind`도 첫 번째 인수를 이루는 모나드 액션(monadic action)을 실행하고, 그 결과에 대해 분기한 뒤, {anchorName firstMonadOptionT}`none`을 전파해야 한다.
이 구상을 따라가면 다음 정의가 나오지만, Lean은 이를 받아들이지 않는다.
```anchor firstMonadOptionT
instance [Monad m] : Monad (OptionT m) where
  pure x := pure (some x)
  bind action next := do
    match (← action) with
    | none => pure none
    | some v => next v
```
오류 메시지는 수수께끼 같은 타입 불일치(type mismatch)를 보여 준다.
```anchorError firstMonadOptionT
적용(application) 타입이 맞지 않습니다. 인수(argument)
  some x
의 타입은
  Option α✝
이지만 기대되는 타입은
  α✝
입니다. 다음 적용에서:
  pure (some x)
```
문제는 여기서 Lean이 바깥쪽에서 쓰인 {anchorName firstMonadOptionT}`pure`에 대해 잘못된 {anchorName firstMonadOptionT}`Monad` 인스턴스를 선택하고 있다는 점이다.
비슷한 오류는 {anchorName firstMonadOptionT}`bind`의 정의에서도 발생한다.
한 가지 해결책은 타입 주석(type annotation)을 사용해 Lean이 올바른 {anchorName MonadOptionTAnnots}`Monad` 인스턴스로 유도되도록 하는 것이다.

```anchor MonadOptionTAnnots
instance [Monad m] : Monad (OptionT m) where
  pure x := (pure (some x) : m (Option _))
  bind action next := (do
    match (← action) with
    | none => pure none
    | some v => next v : m (Option _))
```
이 해결책은 동작하지만 우아하지 않고, 코드도 다소 장황해진다.

대안적인 해결책은 타입 시그니처가 Lean을 올바른 인스턴스로 이끌어 주는 함수를 정의하는 것이다.
사실 {anchorName OptionTStructure}`OptionT`는 구조체로 정의할 수도 있었다.

```anchor OptionTStructure
structure OptionT (m : Type u → Type v) (α : Type u) : Type v where
  run : m (Option α)
```
이렇게 하면 생성자 {anchorName OptionTStructuredefs}`OptionT.mk`와 필드 접근자(field accessor) {anchorName OptionTStructuredefs}`OptionT.run`이 타입 클래스 추론(type class inference)을 올바른 인스턴스로 안내하기 때문에 문제가 해결된다.
하지만 이렇게 하면 결과 코드가 더 복잡해지고, 이런 구조체는 증명(proof)을 읽기 더 어렵게 만들 수 있다.
두 방식의 장점을 모두 취하려면, 생성자 {anchorName OptionTStructuredefs}`OptionT.mk`와 필드 {anchorName OptionTStructuredefs}`OptionT.run`과 같은 역할을 하되 직접 정의와 함께 동작하는 함수를 정의하면 된다.

```anchor FakeStructOptionT
def OptionT.mk (x : m (Option α)) : OptionT m α := x

def OptionT.run (x : OptionT m α) : m (Option α) := x
```
두 함수는 입력을 바꾸지 않고 그대로 돌려주지만, {anchorName FakeStructOptionT}`OptionT` 인터페이스를 드러내려는 코드와 기반 모나드 {anchorName FakeStructOptionT}`m`의 인터페이스를 드러내려는 코드 사이의 경계를 표시해 준다.
이 보조 함수들을 사용하면 {anchorName MonadOptionTFakeStruct}`Monad` 인스턴스가 더 읽기 쉬워진다.

```anchor MonadOptionTFakeStruct
instance [Monad m] : Monad (OptionT m) where
  pure x := OptionT.mk (pure (some x))
  bind action next := OptionT.mk do
    match ← action with
    | none => pure none
    | some v => next v
```
여기서 {anchorName FakeStructOptionT}`OptionT.mk`를 사용했다는 것은, 그 인수(argument)를 {anchorName MonadOptionTFakeStruct}`m`의 인터페이스를 사용하는 코드로 보아야 한다는 신호이며, 덕분에 Lean은 올바른 {anchorName MonadOptionTFakeStruct}`Monad` 인스턴스를 선택할 수 있다.

모나드 인스턴스를 정의한 뒤에는 모나드 계약이 만족되는지 점검하는 것이 좋다.
첫 번째 단계는 {anchorTerm OptionTFirstLaw}`bind (pure v) f`가 {anchorTerm OptionTFirstLaw}`f v`와 같음을 보이는 것이다.
단계는 다음과 같다.

```anchorEqSteps OptionTFirstLaw
bind (pure v) f
={ /-- `bind`와 `pure`의 정의를 펼친다 -/
   by simp [bind, pure, OptionT.mk]
}=
OptionT.mk do
  match ← pure (some v) with
  | none => pure none
  | some x => f x
={
/-- 중첩 액션 문법을 디설거(desugar)한다 -/
}=
OptionT.mk do
  let y ← pure (some v)
  match y with
  | none => pure none
  | some x => f x
={
/-- {kw}`do` 표기를 디설거한다 -/
}=
OptionT.mk
  (pure (some v) >>= fun y =>
    match y with
    | none => pure none
    | some x => f x)
={
  /-- `m`에 대한 첫 번째 모나드 규칙을 사용한다 -/
  by simp [LawfulMonad.pure_bind (m := m)]
}=
OptionT.mk
  (match some v with
   | none => pure none
   | some x => f x)
={
/-- `match`를 줄인다 -/
}=
OptionT.mk (f v)
={
/-- `OptionT.mk`의 정의 -/
}=
f v
```

두 번째 규칙은 {anchorTerm OptionTSecondLaw}`bind w pure`가 {anchorName OptionTSecondLaw}`w`와 같다는 것이다.
이를 보이려면 {anchorName OptionTSecondLaw}`bind`와 {anchorName OptionTSecondLaw}`pure`의 정의를 펼치면 된다. 그러면 다음이 나온다.
```anchorTerm OptionTSecondLaw
OptionT.mk do
    match ← w with
    | none => pure none
    | some v => pure (some v)
```
이 패턴 매칭(pattern match)에서는 두 경우 모두의 결과가, 단지 그 바깥에 {anchorName OptionTSecondLaw}`pure`가 덧붙어 있다는 점만 빼면, 매칭 대상과 동일하다.
즉, 이는 {anchorTerm OptionTSecondLaw}`w >>= fun y => pure y`와 동치이며, 이는 기반 모나드 {anchorName OptionTFirstLaw}`m`의 두 번째 모나드 규칙의 한 사례다.

마지막 규칙은 {anchorTerm OptionTThirdLaw}`bind (bind v f) g`가 {anchorTerm OptionTThirdLaw}`bind v (fun x => bind (f x) g)`와 같다는 것이다.
이 역시 같은 방식으로 확인할 수 있다. {anchorName OptionTThirdLaw}`bind`와 {anchorName OptionTSecondLaw}`pure`의 정의를 펼친 뒤, 나머지는 기반 모나드 {anchorName OptionTFirstLaw}`m`에 위임하면 된다.

## {lit}`Alternative` 인스턴스(instance)
%%%
tag := "OptionT-Alternative-instance"
%%%

{anchorName OptionTdef}`OptionT`를 사용하는 편리한 방법 가운데 하나는 {anchorName AlternativeOptionT}`Alternative` 타입 클래스를 통하는 것이다.
성공적인 반환(successful return)은 이미 {anchorName AlternativeOptionT}`pure`로 표시되며, {anchorName AlternativeOptionT}`Alternative`의 {anchorName AlternativeOptionT}`failure`와 {anchorName AlternativeOptionT}`orElse` 메서드는 여러 하위 프로그램(subprogram) 가운데 첫 번째 성공 결과를 반환하는 프로그램을 쓸 수 있게 해 준다.

```anchor AlternativeOptionT
instance [Monad m] : Alternative (OptionT m) where
  failure := OptionT.mk (pure none)
  orElse x y := OptionT.mk do
    match ← x with
    | some result => pure (some result)
    | none => y ()
```


## 리프팅(lifting)
%%%
tag := "OptionT-lifting"
%%%

{anchorName LiftOptionT}`m`의 액션을 {anchorTerm LiftOptionT}`OptionT m`으로 리프트하는 일은, 계산 결과(result)에 {anchorName LiftOptionT}`some`만 감싸면 된다.

```anchor LiftOptionT
instance [Monad m] : MonadLift m (OptionT m) where
  monadLift action := OptionT.mk do
    pure (some (← action))
```


# 예외(exception)
%%%
tag := "exceptions"
%%%

{anchorName ExceptT}`Except`의 모나드 변환자 버전은 {anchorName m}`Option`의 모나드 변환자 버전과 매우 비슷하다.
타입 {anchorTerm ExceptT}`m`{lit}` `{anchorTerm ExceptT}`α`인 어떤 모나드 액션에 타입 {anchorName ExceptT}`ε`의 예외를 더하려면, {anchorName MonadExcept}`α`에 예외를 추가하여 타입 {anchorTerm ExceptT}`m (Except ε α)`를 만들면 된다.

```anchor ExceptT
def ExceptT (ε : Type u) (m : Type u → Type v) (α : Type u) : Type v :=
  m (Except ε α)
```
{anchorName OptionTdef}`OptionT`는 타입 검사기(type checker)가 올바른 {anchorName MonadOptionTFakeStruct}`Monad` 인스턴스로 향하도록 돕기 위해 {anchorName FakeStructOptionT}`OptionT.mk`와 {anchorName FakeStructOptionT}`OptionT.run` 함수를 제공했다.
이 요령은 {anchorName ExceptTFakeStruct}`ExceptT`에도 유용하다.

```anchor ExceptTFakeStruct
  def ExceptT.mk {ε α : Type u} (x : m (Except ε α)) : ExceptT ε m α := x

  def ExceptT.run {ε α : Type u} (x : ExceptT ε m α) : m (Except ε α) := x
```
{anchorName MonadExceptT}`ExceptT`에 대한 {anchorName MonadExceptT}`Monad` 인스턴스 역시 {anchorName MonadOptionTFakeStruct}`OptionT` 인스턴스와 매우 비슷하다.
유일한 차이는 {anchorName MonadOptionTFakeStruct}`none` 대신 구체적인 오류 값(specific error value)을 전파(propagate)한다는 점이다.

```anchor MonadExceptT
instance {ε : Type u} {m : Type u → Type v} [Monad m] :
    Monad (ExceptT ε m) where
  pure x := ExceptT.mk (pure (Except.ok x))
  bind result next := ExceptT.mk do
    match ← result with
    | .error e => pure (.error e)
    | .ok x => next x
```

{anchorName ExceptTFakeStruct}`ExceptT.mk`와 {anchorName ExceptTFakeStruct}`ExceptT.run`의 타입 시그니처에는 미묘한 세부 사항(subtle detail)이 있다. {anchorName ExceptTFakeStruct}`α`와 {anchorName ExceptTFakeStruct}`ε`의 우주 수준(universe level)을 명시적으로 적어 두었다는 점이다.
이를 명시하지 않으면 Lean은 둘이 서로 다른 다형 우주 변수(polymorphic universe variable)를 갖는 더 일반적인 타입 시그니처를 생성한다.
하지만 {anchorName ExceptTFakeStruct}`ExceptT`의 정의는 둘 다 {anchorName ExceptTFakeStruct}`m`의 인수(argument)로 제공될 수 있으므로 같은 우주에 있어야 한다고 기대한다.
이 때문에 {anchorName MonadStateT}`Monad` 인스턴스에서 우주 수준 해결기(universe level solver)가 해를 찾지 못하는 문제가 생길 수 있다.

```anchor ExceptTNoUnis
def ExceptT.mk (x : m (Except ε α)) : ExceptT ε m α := x
```
```anchor MonadMissingUni
instance {ε : Type u} {m : Type u → Type v} [Monad m] :
    Monad (ExceptT ε m) where
  pure x := ExceptT.mk (pure (Except.ok x))
  bind result next := ExceptT.mk do
    match (← result) with
    | .error e => pure (.error e)
    | .ok x => next x
```
```anchorError MonadMissingUni
우주 제약(universe constraint)을 푸는 과정이 멈췄습니다:
  max ?u.10439 ?u.10440 =?= u
다음을 단일화(unify)하려는 중입니다.
  ExceptT ε m β✝ : Type v
와
  ExceptT.{max ?u.10440 ?u.10439, v} ε m β✝ : Type v
```
이런 종류의 오류 메시지는 보통 제약이 충분히 주어지지 않은 우주 변수(underconstrained universe variable) 때문에 발생한다.
진단(diagnosis)은 까다로울 수 있지만, 좋은 첫 단계는 어떤 정의에서는 다시 사용(reused)되지만 다른 정의에서는 다시 사용되지 않는 우주 변수가 있는지 살펴보는 것이다.

{anchorName m}`Option`과 달리, {anchorName m}`Except` 데이터형은 보통 자료구조(data structure)로 사용되지 않는다.
언제나 {anchorName MonadExceptT}`Monad` 인스턴스를 가진 제어 구조(control structure)로 사용된다.
즉, 기반 모나드 {anchorName ExceptTLiftExcept}`m`의 액션뿐 아니라 {anchorTerm ExceptTLiftExcept}`Except ε` 액션도 {anchorTerm ExceptTLiftExcept}`ExceptT ε m`으로 리프트하는 것이 타당하다.
{anchorName ExceptTLiftExcept}`Except` 액션을 {anchorName ExceptTLiftExcept}`ExceptT` 액션으로 리프트하는 일은, {anchorName ExceptTLiftExcept}`m`의 {anchorName ExceptTLiftExcept}`pure`로 감싸면 된다. 예외 효과만 가진 액션은 모나드 {anchorName ExceptTLiftExcept}`m`의 다른 효과를 가질 수 없기 때문이다.

```anchor ExceptTLiftExcept
instance [Monad m] : MonadLift (Except ε) (ExceptT ε m) where
  monadLift action := ExceptT.mk (pure action)
```
{anchorName ExceptTLiftExcept}`m`의 액션에는 예외가 들어 있지 않으므로, 그 값(value)은 {anchorName MonadExceptT}`Except.ok`로 감싸 주어야 한다.
이는 {anchorName various}`Functor`가 {anchorName various}`Monad`의 상위 클래스(superclass)라는 사실을 사용하면 달성할 수 있다. 어떤 모나드 계산의 결과에 함수를 적용하는 일은 {anchorName various}`Functor.map`으로 표현할 수 있다.

```anchor ExceptTLiftM
instance [Monad m] : MonadLift m (ExceptT ε m) where
  monadLift action := ExceptT.mk (.ok <$> action)
```

## 예외를 위한 타입 클래스(type class)
%%%
tag := "exceptions-type-classes"
%%%

예외 처리(exception handling)는 근본적으로 두 연산으로 이루어진다. 예외를 던질 수 있는 능력과, 예외에서 회복(recover)할 수 있는 능력이다.
지금까지는 각각 {anchorName m}`Except`의 생성자(constructor)와 패턴 매칭을 사용해 이를 수행했다.
하지만 이렇게 하면 예외를 사용하는 프로그램이 특정한 하나의 예외 처리 효과 인코딩(encoding)에 묶이게 된다.
이 연산들을 타입 클래스로 포착하면, 예외를 사용하는 프로그램을 던지기와 잡기(catching)를 지원하는 _어떤_ 모나드에서도 사용할 수 있다.

예외를 던지는 연산은 예외를 인수로 받아야 하고, 모나드 액션이 요구되는 어떤 문맥에서도 허용되어야 한다.
이 “어떤 문맥(any context)”이라는 부분은 타입으로 {anchorTerm MonadExcept}`m α`라고 쓸 수 있다. 임의의 타입에 대한 값을 만들어 낼 방법은 없으므로, {anchorName MonadExcept}`throw` 연산은 프로그램의 그 지점에서 제어를 빠져나가게 하는 어떤 일을 반드시 하고 있어야 한다.
예외를 잡는 연산은 어떤 모나드 액션과 그에 대한 핸들러(handler)를 받아야 하며, 그 핸들러는 예외로부터 원래 액션의 타입으로 어떻게 돌아갈지를 설명해야 한다.

```anchor MonadExcept
class MonadExcept (ε : outParam (Type u)) (m : Type v → Type w) where
  throw : ε → m α
  tryCatch : m α → (ε → m α) → m α
```

{anchorName MonadExcept}`MonadExcept`의 우주 수준은 {anchorName ExceptT}`ExceptT`의 우주 수준과 다르다.
{anchorName ExceptT}`ExceptT`에서는 {anchorName ExceptT}`ε`와 {anchorName ExceptT}`α`가 같은 수준에 있지만, {anchorName MonadExcept}`MonadExcept`는 그런 제한을 두지 않는다.
이는 {anchorName MonadExcept}`MonadExcept`가 예외 값을 {anchorName MonadExcept}`m` 안에 직접 넣지 않기 때문이다.
가장 일반적인 우주 시그니처(universe signature)는 이 정의에서 {anchorName MonadExcept}`ε`와 {anchorName MonadExcept}`α`가 완전히 독립적이라는 사실을 반영한다.
더 일반적이라는 것은 이 타입 클래스가 더 다양한 타입에 대해 인스턴스화될 수 있다는 뜻이다.

{anchorName MonadExcept}`MonadExcept`를 사용하는 프로그램의 예로 간단한 나눗셈 서비스(division service)를 생각해 보자.
이 프로그램은 두 부분으로 나뉜다. 문자열 기반 사용자 인터페이스를 제공하면서 오류를 처리하는 프런트엔드(frontend)와, 실제로 나눗셈을 수행하는 백엔드(backend)다.
프런트엔드와 백엔드 모두 예외를 던질 수 있다. 프런트엔드는 잘못된 입력(ill-formed input) 때문에, 백엔드는 0으로 나누기 오류 때문에 예외를 던진다.
예외는 다음 귀납적 타입이다.

```anchor ErrEx
inductive Err where
  | divByZero
  | notANumber : String → Err
```
백엔드는 0인지 검사하고, 가능하면 나눈다.

```anchor divBackend
def divBackend [Monad m] [MonadExcept Err m] (n k : Int) : m Int :=
  if k == 0 then
    throw .divByZero
  else pure (n / k)
```
프런트엔드의 보조 함수 {anchorName asNumber}`asNumber`는 전달받은 문자열이 숫자가 아니면 예외를 던진다.
전체 프런트엔드는 입력을 {anchorName asNumber}`Int`로 바꾼 뒤 백엔드를 호출하고, 예외를 처리하여 사용자 친화적(user-friendly)인 문자열 오류를 반환한다.

```anchor asNumber
def asNumber [Monad m] [MonadExcept Err m] (s : String) : m Int :=
  match s.toInt? with
  | none => throw (.notANumber s)
  | some i => pure i
```

```anchor divFrontend
def divFrontend [Monad m] [MonadExcept Err m] (n k : String) : m String :=
  tryCatch (do pure (toString (← divBackend (← asNumber n) (← asNumber k))))
    fun
      | .divByZero => pure "Division by zero!"
      | .notANumber s => pure s!"Not a number: \"{s}\""
```
예외를 던지고 잡는 일은 충분히 흔하기 때문에, Lean은 {anchorName divFrontendSugary}`MonadExcept`를 사용할 때 쓸 수 있는 특별 문법(special syntax)을 제공한다.
{lit}`+`가 {anchorName various}`HAdd.hAdd`의 축약형인 것처럼, {kw}`try`와 {kw}`catch`도 {anchorName MonadExcept}`tryCatch` 메서드의 축약형으로 사용할 수 있다.

```anchor divFrontendSugary
def divFrontend [Monad m] [MonadExcept Err m] (n k : String) : m String :=
  try
    pure (toString (← divBackend (← asNumber n) (← asNumber k)))
  catch
    | .divByZero => pure "Division by zero!"
    | .notANumber s => pure s!"Not a number: \"{s}\""
```

{anchorName m}`Except`, {anchorName ExceptT}`ExceptT` 외에도, 처음에는 예외처럼 보이지 않을 수도 있는 다른 타입에도 유용한 {anchorName MonadExcept}`MonadExcept` 인스턴스가 있다.
예를 들어 {anchorName m}`Option`의 실패는 아무 데이터도 담지 않는 예외를 던지는 것으로 볼 수 있으므로, {anchorTerm OptionExcept}`MonadExcept Unit Option` 인스턴스가 있어 {anchorName m}`Option`과 함께 {kw}`try`{lit}` ...`{kw}`catch`{lit}` ...` 문법을 사용할 수 있다.

# 상태(state)
%%%
tag := "state-monad"
%%%

가변 상태(mutable state)의 시뮬레이션(simulation)은, 모나드 액션이 시작 상태(starting state)를 인수로 받고, 결과와 함께 최종 상태(final state)를 반환하도록 함으로써 모나드에 추가된다.
상태 모나드(state monad)의 bind 연산자는 한 액션의 최종 상태를 다음 액션의 인수로 제공하여, 상태를 프로그램 전체에 걸쳐 꿰어 나른다(threading the state).
이 패턴은 모나드 변환자로도 표현할 수 있다.

```anchor DefStateT
def StateT (σ : Type u)
    (m : Type u → Type v) (α : Type u) : Type (max u v) :=
  σ → m (α × σ)
```


이번에도 모나드 인스턴스는 {anchorName State (module := Examples.Monads)}`State`의 경우와 매우 비슷하다.
유일한 차이는 입력 상태(input state)와 출력 상태(output state)가 순수 코드가 아니라 기반 모나드 안에서 전달되고 반환된다는 점이다.

```anchor MonadStateT
instance [Monad m] : Monad (StateT σ m) where
  pure x := fun s => pure (x, s)
  bind result next := fun s => do
    let (v, s') ← result s
    next v s'
```

이에 대응하는 타입 클래스는 {anchorName MonadState}`get`과 {anchorName MonadState}`set` 메서드를 가진다.
{anchorName MonadState}`get`과 {anchorName MonadState}`set`의 한 가지 단점은 상태를 갱신할 때 잘못된 상태를 {anchorName MonadState}`set`하기 너무 쉬워진다는 점이다.
상태를 꺼내고, 갱신하고, 갱신된 상태를 다시 저장하는 방식이 일부 프로그램을 쓰는 자연스러운 방식이기 때문이다.
예를 들어 다음 프로그램은 문자열 안에 있는 영문 모음과 자음(악센트가 없는 것)의 개수를 센다.

```anchor countLetters
structure LetterCounts where
  vowels : Nat
  consonants : Nat
deriving Repr

inductive Err where
  | notALetter : Char → Err
deriving Repr

def vowels :=
  let lowerVowels := "aeiuoy"
  lowerVowels ++ lowerVowels.map (·.toUpper)

def consonants :=
  let lowerConsonants := "bcdfghjklmnpqrstvwxz"
  lowerConsonants ++ lowerConsonants.map (·.toUpper )

def countLetters (str : String) : StateT LetterCounts (Except Err) Unit :=
  let rec loop (chars : List Char) := do
    match chars with
    | [] => pure ()
    | c :: cs =>
      let st ← get
      let st' ←
        if c.isAlpha then
          if vowels.contains c then
            pure {st with vowels := st.vowels + 1}
          else if consonants.contains c then
            pure {st with consonants := st.consonants + 1}
          else -- modified or non-English letter
            pure st
        else throw (.notALetter c)
      set st'
      loop cs
  loop str.toList
```
여기서 {anchorTerm countLetters}`set st'` 대신 {lit}`set st`라고 써 버리기 아주 쉽다.
큰 프로그램에서는 이런 실수가 진단하기 어려운 버그로 이어질 수 있다.

{anchorName countLetters}`get` 호출을 중첩 액션(nested action)으로 바꾸면 이런 문제를 줄일 수는 있지만, 모든 문제를 해결하지는 못한다.
예를 들어 어떤 함수가 구조체(structure)의 두 필드 값을 바탕으로 다른 필드를 갱신할 수도 있다.
그러면 {anchorName countLetters}`get`에 대한 중첩 액션 호출을 두 번 따로 써야 한다.
Lean 컴파일러에는 값(value)을 한 번만 참조할 때에만 효과적인 최적화(optimization)가 들어 있으므로, 상태에 대한 참조(reference)를 중복하면 코드가 상당히 느려질 수도 있다.
잠재적인 성능 문제와 잠재적인 버그는 상태를 함수로 변환하는 {anchorName countLettersModify}`modify`를 사용해 함께 피할 수 있다.

```anchor countLettersModify
def countLetters (str : String) : StateT LetterCounts (Except Err) Unit :=
  let rec loop (chars : List Char) := do
    match chars with
    | [] => pure ()
    | c :: cs =>
      if c.isAlpha then
        if vowels.contains c then
          modify fun st => {st with vowels := st.vowels + 1}
        else if consonants.contains c then
          modify fun st => {st with consonants := st.consonants + 1}
        else -- modified or non-English letter
          pure ()
      else throw (.notALetter c)
      loop cs
  loop str.toList
```
이 타입 클래스에는 {anchorName modify}`modify`와 비슷한 {anchorName modify}`modifyGet`이라는 함수도 포함되어 있는데, 이는 반환값(return value)을 계산하는 일과 옛 상태(old state)를 새 상태로 바꾸는 일을 한 단계(step)에서 동시에 하게 해 준다.
이 함수는 쌍(pair)을 반환하는데, 첫 번째 원소는 반환값이고 두 번째 원소는 새 상태다. {anchorName modify}`modify`는 {anchorName modify}`modifyGet`에 사용되는 쌍에 {anchorName modify}`Unit` 생성자를 덧붙이기만 하면 된다.

```anchor modify
def modify [MonadState σ m] (f : σ → σ) : m Unit :=
  modifyGet fun s => ((), f s)
```

{anchorName MonadState}`MonadState`의 정의는 다음과 같다.

```anchor MonadState
class MonadState (σ : outParam (Type u)) (m : Type u → Type v) :
    Type (max (u+1) v) where
  get : m σ
  set : σ → m PUnit
  modifyGet : (σ → α × σ) → m α
```
{anchorName MonadState}`PUnit`은 우주 다형적(universe-polymorphic)인 {anchorName modify}`Unit` 타입 버전으로, {anchorTerm MonadState}`Type`이 아니라 {anchorTerm MonadState}`Type u`에 들어갈 수 있게 해 준다.
{anchorName MonadState}`get`과 {anchorName MonadState}`set`으로부터 {anchorName MonadState}`modifyGet`의 기본 구현(default implementation)을 제공하는 것은 가능하지만, 그렇게 하면 {anchorName MonadState}`modifyGet`가 유용한 이유인 최적화들을 허용하지 않게 되므로, 사실상 이 메서드가 쓸모없어지고 만다.

# {lit}`Of` 클래스와 {lit}`The` 함수
%%%
tag := "of-and-the"
%%%

지금까지 {anchorName MonadExcept}`MonadExcept`의 예외 타입이나 {anchorName MonadState}`MonadState`의 상태 타입처럼 추가 정보(extra information)를 받는 각 모나드 타입 클래스는, 그 추가 정보 타입을 출력 매개변수(output parameter)로 두었다.
간단한 프로그램에서는 이것이 대체로 편리하다. {anchorName MonadStateT}`StateT`, {anchorName m}`ReaderT`, {anchorName ExceptT}`ExceptT`를 각각 한 번씩 결합한 모나드는 상태 타입, 환경 타입, 예외 타입을 하나씩만 가지기 때문이다.
하지만 모나드가 복잡해지면 여러 상태 타입이나 여러 오류 타입을 포함할 수 있다.
이 경우 출력 매개변수를 사용하면 하나의 {kw}`do` 블록에서 두 상태를 동시에 겨냥(target)하는 것이 불가능해진다.

이런 경우를 위해 추가 정보가 출력 매개변수가 아닌 형태의 타입 클래스들이 별도로 있다.
이 버전의 타입 클래스 이름에는 {lit}`Of`라는 단어가 들어간다.
예를 들어 {anchorName getTheType}`MonadStateOf`는 {anchorName MonadState}`MonadState`와 비슷하지만, {anchorName MonadState}`outParam` 수식자가 없다.

이 클래스들은 {anchorName MonadState}`outParam` 대신, 각각의 상태, 환경, 예외 타입에 대해 {anchorName various}`semiOutParam`을 사용한다.
{anchorName MonadState}`outParam`과 마찬가지로, {anchorName various}`semiOutParam`도 Lean이 인스턴스 검색(instance search)을 시작하기 전에 반드시 알려져 있을 필요는 없다.
하지만 중요한 차이가 하나 있다. {anchorName MonadState}`outParam`은 인스턴스 검색 동안 무시되므로, 진짜로 출력값(output)이다.
만약 {anchorName MonadState}`outParam`이 검색 전에 이미 알려져 있으면, Lean은 단지 검색 결과가 원래 알고 있던 것과 같은지 확인만 한다.
반면 검색 시작 전에 이미 알려진 {anchorName various}`semiOutParam`은 입력 매개변수(input parameter)처럼 후보(candidate)를 좁히는 데 사용할 수 있다.

상태 모나드의 상태 타입이 {anchorName MonadState}`outParam`이면, 각 모나드는 최대 하나의 상태 타입만 가질 수 있다.
이는 타입 추론(type inference)을 향상시켜 주므로 편리하다. 더 많은 상황에서 상태 타입을 추론할 수 있기 때문이다.
하지만 한편으로는 여러 번의 {anchorName countLetters}`StateT` 사용으로 만들어진 모나드가 유용한 {anchorName modify}`MonadState` 인스턴스를 제공할 수 없게 되므로 불편하다.
반면 {anchorName modifyTheType}`MonadStateOf`를 사용하면 상태 타입이 알려져 있을 때 Lean이 어떤 인스턴스를 쓸지 선택하는 데 그 상태 타입을 고려하게 되므로, 하나의 모나드가 여러 종류의 상태를 제공할 수 있다.
그 대가로, 상태 타입이 충분히 명시되지 않았을 때 의도하지 않은 인스턴스가 선택될 수 있으며, 이는 혼란스러운 오류 메시지(confusing error message)로 이어질 수 있다.

마찬가지로, 추가 정보 타입을 암묵적(implicit) 인수가 아니라 _명시적(explicit)_ 인수로 받는 타입 클래스 메서드 버전도 있다.
{anchorName modifyTheType}`MonadStateOf`의 경우, 타입이 다음과 같은 {anchorTerm getTheType}`getThe`
```anchorTerm getTheType
(σ : Type u) → {m : Type u → Type v} → [MonadStateOf σ m] → m σ
```
와 타입이 다음과 같은 {anchorTerm modifyTheType}`modifyThe`가 있다.
```anchorTerm modifyTheType
(σ : Type u) → {m : Type u → Type v} → [MonadStateOf σ m] → (σ → σ) → m PUnit
```
{lit}`setThe`는 없다. 새 상태의 타입(type of new state)만으로도 어떤 바깥쪽 상태 모나드 변환자를 사용해야 하는지 결정하기에 충분하기 때문이다.

Lean 표준 라이브러리에서는, {lit}`Of`가 없는 버전의 클래스 인스턴스를 {lit}`Of` 버전의 인스턴스로부터 정의해 놓았다.
즉, {lit}`Of` 버전을 구현하면 두 버전 모두에 대한 구현을 얻게 된다.
일반적으로는 {lit}`Of` 버전을 구현해 두고, 프로그램을 쓸 때는 먼저 {lit}`Of`가 없는 버전의 클래스를 사용하다가, 출력 매개변수가 불편해지는 시점에 {lit}`Of` 버전으로 옮겨 가는 것이 좋다.

# 변환자(transformer)와 {lit}`Id`
%%%
tag := "transformers-and-Id"
%%%

항등 모나드(identity monad) {anchorName various}`Id`는 아무 효과(effect)도 가지지 않는 모나드로, 어떤 이유로 모나드가 필요하지만 실제로는 효과가 전혀 필요 없는 문맥(context)에서 사용된다.
{anchorName various}`Id`의 또 다른 용도는 모나드 변환자 스택의 바닥(bottom) 역할을 하는 것이다.
예를 들어 {anchorTerm StateTDoubleB}`StateT σ Id`는 {anchorTerm set (module:=Examples.Monads)}`State σ`와 똑같이 동작한다.


# 연습문제(exercise)
%%%
tag := "monad-transformer-exercises"
%%%

## Monad 계약(contract)
%%%
tag := none
%%%

연필과 종이를 사용해, 이 절에 나온 각 모나드 변환자가 변환자 계약의 규칙(rule)을 만족하는지 확인하라.

## 로깅 변환자(logging transformer)
%%%
tag := none
%%%

{anchorName WithLog (module:=Examples.Monads)}`WithLog`의 모나드 변환자 버전을 정의하라.
또한 대응하는 타입 클래스 {lit}`MonadWithLog`도 정의하고, 로깅(logging)과 예외를 결합하는 프로그램을 작성하라.

## 파일 개수 세기(counting files)
%%%
tag := none
%%%

{lit}`doug`의 모나드에 {anchorName MonadStateT}`StateT`를 추가하여, 방문한 디렉터리와 파일의 개수를 세도록 수정하라.
실행이 끝나면 다음과 같은 보고(report)를 표시해야 한다.
```
  Viewed 38 files in 5 directories.
```
