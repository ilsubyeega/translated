import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.MonadTransformers.Defs"

#doc (Manual) "모나드 변환자(monad transformer)의 순서" =>
%%%
tag := "monad-transformer-order"
%%%

모나드 변환자 스택(stack)으로 모나드(monad)를 조합할 때는, 모나드 변환자를 어떤 순서(order)로 쌓는지가 중요하다는 점을 의식해야 한다.
같은 변환자 집합을 사용하더라도 순서가 다르면 서로 다른 모나드가 된다.

이 버전의 {anchorName countLettersClassy}`countLetters`는 이전 버전과 거의 같지만, 구체적인 모나드(concrete monad)를 직접 주는 대신 타입 클래스(type class)를 사용해 사용 가능한 효과(effect) 집합을 기술한다는 점이 다르다.

```anchor countLettersClassy
def countLetters [Monad m] [MonadState LetterCounts m] [MonadExcept Err m]
    (str : String) : m Unit :=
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
상태(state)와 예외(exception) 모나드 변환자는 두 가지 서로 다른 순서로 결합할 수 있으며, 각각의 결과 모나드는 두 타입 클래스의 인스턴스를 모두 가진다.

```anchor SomeMonads
abbrev M1 := StateT LetterCounts (ExceptT Err Id)
abbrev M2 := ExceptT Err (StateT LetterCounts Id)
```

프로그램이 예외를 던지지 않는 입력에서 실행하면, 두 모나드는 비슷한 결과를 낸다.
```anchor countLettersM1Ok
#eval countLetters (m := M1) "hello" ⟨0, 0⟩
```
```anchorInfo countLettersM1Ok
Except.ok ((), { vowels := 2, consonants := 3 })
```
```anchor countLettersM2Ok
#eval countLetters (m := M2) "hello" ⟨0, 0⟩
```
```anchorInfo countLettersM2Ok
(Except.ok (), { vowels := 2, consonants := 3 })
```
하지만 이 반환값들 사이에는 미묘한 차이(subtle difference)가 있다.
{anchorName M1eval}`M1`의 경우 가장 바깥쪽 생성자(outermost constructor)는 {anchorName MonadExceptT}`Except.ok`이며, 그 안에 unit 생성자와 최종 상태(final state)의 쌍(pair)이 들어 있다.
{anchorName M2eval}`M2`의 경우 가장 바깥쪽 생성자는 쌍이며, 그 안에는 unit 생성자에만 적용된 {anchorName MonadExceptT}`Except.ok`가 들어 있다.
최종 상태는 {anchorName MonadExceptT}`Except.ok` 바깥에 있다.
두 경우 모두 프로그램은 모음(vowel)과 자음(consonant)의 개수를 반환한다.

반면 문자열이 예외를 던지게 만들면, 두 모나드 가운데 하나만 모음과 자음 개수를 함께 돌려준다.
{anchorName M1eval}`M1`을 사용하면 예외 값(exception value)만 반환된다.
```anchor countLettersM1Error
#eval countLetters (m := M1) "hello!" ⟨0, 0⟩
```
```anchorInfo countLettersM1Error
Except.error (StEx.Err.notALetter '!')
```
{anchorName SomeMonads}`M2`를 사용하면, 예외 값이 예외가 던져졌을 당시의 상태(state)와 함께 쌍으로 반환된다.
```anchor countLettersM2Error
#eval countLetters (m := M2) "hello!" ⟨0, 0⟩
```
```anchorInfo countLettersM2Error
(Except.error (StEx.Err.notALetter '!'), { vowels := 2, consonants := 3 })
```

디버깅(debugging)에 유용할 수 있는 정보를 더 많이 제공하므로 {anchorName SomeMonads}`M2`가 {anchorName SomeMonads}`M1`보다 낫다고 생각하기 쉽다.
하지만 같은 프로그램이 {anchorName SomeMonads}`M1`에서 계산하는 답(answer)과 {anchorName SomeMonads}`M2`에서 계산하는 답이 실제로 _다를_ 수 있으며, 그중 하나가 반드시 더 낫다고 말할 원칙적(principled) 이유는 없다.
예외를 처리(handle)하는 단계를 프로그램에 하나 더 추가하면 이를 볼 수 있다.

```anchor countWithFallback
def countWithFallback
    [Monad m] [MonadState LetterCounts m] [MonadExcept Err m]
    (str : String) : m Unit :=
  try
    countLetters str
  catch _ =>
    countLetters "Fallback"
```
이 프로그램은 항상 성공하지만, 성공 결과는 서로 다를 수 있다.
예외가 던져지지 않으면 결과는 {anchorName countWithFallback}`countLetters`와 같다.
```anchor countWithFallbackM1Ok
#eval countWithFallback (m := M1) "hello" ⟨0, 0⟩
```
```anchorInfo countWithFallbackM1Ok
Except.ok ((), { vowels := 2, consonants := 3 })
```
```anchor countWithFallbackM2Ok
#eval countWithFallback (m := M2) "hello" ⟨0, 0⟩
```
```anchorInfo countWithFallbackM2Ok
(Except.ok (), { vowels := 2, consonants := 3 })
```
하지만 예외가 던져지고 잡히면(caught), 최종 상태는 매우 달라진다.
{anchorName countWithFallbackM1Error}`M1`에서는 최종 상태가 {anchorTerm countWithFallback}`"Fallback"`의 문자 개수만 담고 있다.
```anchor countWithFallbackM1Error
#eval countWithFallback (m := M1) "hello!" ⟨0, 0⟩
```
```anchorInfo countWithFallbackM1Error
Except.ok ((), { vowels := 2, consonants := 6 })
```
{anchorName countWithFallbackM2Error}`M2`에서는 최종 상태가 {anchorTerm countWithFallbackM2Error}`"hello!"`와 {anchorTerm countWithFallback}`"Fallback"` 양쪽 모두의 문자 개수를 담고 있으며, 이는 명령형 언어(imperative language)에서 기대하는 바와 비슷하다.
```anchor countWithFallbackM2Error
#eval countWithFallback (m := M2) "hello!" ⟨0, 0⟩
```
```anchorInfo countWithFallbackM2Error
(Except.ok (), { vowels := 4, consonants := 9 })
```

{anchorName countWithFallbackM1Error}`M1`에서는 예외를 던지면 잡히는 지점으로 상태가 “롤백(roll back)”된다.
{anchorName countLettersM2Error}`M2`에서는 상태 수정(state modification)이 예외의 발생과 처리 전반에 걸쳐 유지된다.
이 차이는 {anchorName SomeMonads}`M1`과 {anchorName SomeMonads}`M2`의 정의를 펼쳐 보면 확인할 수 있다.
{anchorTerm M1eval}`M1 α`는 {anchorTerm M1eval}`LetterCounts → Except Err (α × LetterCounts)`로 펼쳐지고, {anchorTerm M2eval}`M2 α`는 {anchorTerm M2eval}`LetterCounts → Except Err α × LetterCounts`로 펼쳐진다.
즉, {anchorTerm M1eval}`M1 α`는 초기 문자 개수(initial letter count)를 받아, 오류(error)나 갱신된 개수와 짝지어진 {anchorName M1eval}`α`를 반환하는 함수를 기술한다.
{anchorName M1eval}`M1`에서 예외가 던져지면 최종 상태가 존재하지 않는다.
{anchorTerm M2eval}`M2 α`는 초기 문자 개수를 받아, 오류나 {anchorName M2eval}`α`와 짝지어진 새로운 문자 개수를 반환하는 함수를 기술한다.
{anchorName M2eval}`M2`에서 예외가 던져지면 상태와 함께 반환된다.

# 교환 가능한 모나드(commuting monads)
%%%
tag := "commuting-monads"
%%%

함수형 프로그래밍(functional programming)의 용어로, 두 모나드 변환자는 프로그램의 의미(meaning)를 바꾸지 않고 순서를 바꿀 수 있을 때 _가환한다(commute)_ 고 말한다.
{anchorName SomeMonads}`StateT`와 {anchorName SomeMonads}`ExceptT`의 순서를 바꾸면 프로그램의 결과가 달라질 수 있다는 사실은, 상태와 예외가 가환하지 않는다는 뜻이다.
일반적으로 모나드 변환자가 가환하리라고 기대해서는 안 된다.

모든 모나드 변환자가 가환하는 것은 아니지만, 가환하는 경우도 있다.
예를 들어 {anchorName SomeMonads}`StateT`를 두 번 사용하는 경우는 순서를 바꿀 수 있다.
{anchorTerm StateTDoubleA}`StateT σ (StateT σ' Id) α`의 정의를 펼치면 타입 {anchorTerm StateTDoubleA}`σ → σ' → ((α × σ) × σ')`가 되고, {anchorTerm StateTDoubleB}`StateT σ' (StateT σ Id) α`는 {anchorTerm StateTDoubleB}`σ' → σ → ((α × σ') × σ)`가 된다.
즉, 둘의 차이는 반환 타입(return type) 안에서 {anchorName StateTDoubleA}`σ`와 {anchorName StateTDoubleA}`σ'` 타입이 중첩되는 위치가 다르고, 인수를 받는 순서가 다르다는 점이다.
클라이언트 코드(client code)는 여전히 같은 입력(input)을 제공해야 하고, 동일한 출력(output)을 받는다.

가변 상태(mutable state)와 예외 둘 다를 가진 대부분의 프로그래밍 언어는 {anchorName SomeMonads}`M2`처럼 동작한다.
그런 언어에서는 예외가 던져질 때 _롤백되어야_ 하는 상태를 표현하기가 어렵고, 보통은 {anchorName SomeMonads}`M1`에서 명시적 상태 값(explicit state value)을 전달하는 모습과 매우 비슷한 방식으로 흉내 내야 한다.
모나드 변환자는 문제에 맞는 효과 순서(effect ordering)의 해석을 자유롭게 선택할 수 있게 해 주며, 두 선택지 모두 똑같이 쉽게 프로그래밍할 수 있다.
하지만 동시에 변환자의 순서를 고를 때 주의(care)도 요구한다.
큰 표현력(expressive power)에는, 표현된 것이 의도한 것인지 확인할 책임이 따른다. 그리고 {anchorName countWithFallback}`countWithFallback`의 타입 시그니처(type signature)는 아마 필요 이상으로 다형적(polymorphic)일 것이다.


# 연습문제(exercise)
%%%
tag := "monad-transformer-order-exercises"
%%%

 * {anchorName m}`ReaderT`와 {anchorName SomeMonads}`StateT`가 정의를 펼쳤을 때 실제로 가환하는지 확인하라. 펼쳐진 타입(resulting type)을 놓고 추론하면 된다.
 * {anchorName m}`ReaderT`와 {anchorName SomeMonads}`ExceptT`는 가환하는가? 정의를 펼쳐 생기는 타입을 바탕으로 답을 확인하라.
 * {anchorName Many (module:=Examples.Monads.Many)}`Many`의 정의를 바탕으로 모나드 변환자 {lit}`ManyT`를 만들고, 적절한 {anchorName AlternativeOptionT}`Alternative` 인스턴스를 부여하라. 그리고 이것이 {anchorName AlternativeOptionT}`Monad` 계약을 만족하는지 확인하라.
 * {lit}`ManyT`는 {anchorName SomeMonads}`StateT`와 가환하는가? 그렇다면 정의를 펼쳐 생기는 타입을 바탕으로 답을 확인하라. 그렇지 않다면 {lit}`ManyT (StateT σ Id)` 안의 프로그램 하나와 {lit}`StateT σ (ManyT Id)` 안의 프로그램 하나를 작성하라. 각 프로그램은 해당 변환자 순서에서 더 자연스럽게 보이는 예제여야 한다.
