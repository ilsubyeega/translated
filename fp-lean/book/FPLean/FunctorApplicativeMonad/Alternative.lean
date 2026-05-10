import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.FunctorApplicativeMonad"

#doc (Manual) "대안(alternative)" =>
%%%
tag := "alternative"
%%%


# 실패로부터의 복구(recovery from failure)
%%%
tag := "alternative-recovery"
%%%

{anchorName Validate}`Validate`는 입력(input)이 받아들여질 수 있는 방식이 하나보다 많은 상황에서도 사용할 수 있다.
입력 양식(form) {anchorName RawInput}`RawInput`에 대해, 레거시 시스템(legacy system)의 관례(convention)를 구현하는 대안적 업무 규칙(business rule) 집합은 다음과 같을 수 있다.

 1. 모든 인간 사용자(human user)는 네 자리 출생 연도(birth year)를 제공해야 한다.
 2. 1970년 이전 출생자는 오래된 기록(record)이 불완전하기 때문에 이름을 제공하지 않아도 된다.
 3. 1970년 이후 출생자는 이름을 제공해야 한다.
 4. 회사(company)는 출생 연도로 {anchorTerm checkCompany}`"FIRM"`을 입력하고 회사 이름(company name)을 제공해야 한다.

1970년생 사용자에 대해서는 별도의 규정(provision)이 없다.
이들은 포기하거나, 출생 연도에 대해 거짓말을 하거나, 전화를 걸 것이라고 예상한다.
회사는 이를 용인 가능한 업무 비용(cost of doing business)으로 본다.

다음 귀납적 타입(inductive type)은 이렇게 서술된 규칙들로부터 만들어질 수 있는 값을 포착(capture)한다.

```anchor LegacyCheckedInput
abbrev NonEmptyString := {s : String // s ≠ ""}

inductive LegacyCheckedInput where
  | humanBefore1970 :
    (birthYear : {y : Nat // y > 999 ∧ y < 1970}) →
    String →
    LegacyCheckedInput
  | humanAfter1970 :
    (birthYear : {y : Nat // y > 1970}) →
    NonEmptyString →
    LegacyCheckedInput
  | company :
    NonEmptyString →
    LegacyCheckedInput
deriving Repr
```

하지만 이 규칙들에 대한 검증기(validator)는 세 경우를 모두 다뤄야 하므로 더 복잡하다.
중첩된 {kw}`if` 식(expression)들의 سلسلة처럼 작성할 수도 있지만, 세 경우를 각각 독립적으로 설계한 다음 결합하는 편이 더 쉽다.
이를 위해서는 오류 메시지(error message)를 보존하면서 실패(failure)에서 복구할 수 있는 수단이 필요하다.

```anchor ValidateorElse
def Validate.orElse
    (a : Validate ε α)
    (b : Unit → Validate ε α) :
    Validate ε α :=
  match a with
  | .ok x => .ok x
  | .errors errs1 =>
    match b () with
    | .ok x => .ok x
    | .errors errs2 => .errors (errs1 ++ errs2)
```

이런 실패 복구 패턴(pattern)은 충분히 흔하기 때문에 Lean은 이를 위한 내장 문법(built-in syntax)을 제공하며, 이는 {anchorName OrElse}`OrElse`라는 타입 클래스(type class)에 연결되어 있다.

```anchor OrElse
class OrElse (α : Type) where
  orElse : α → (Unit → α) → α
```
식(expression) {anchorTerm OrElseSugar}`E1 <|> E2`는 {anchorTerm OrElseSugar}`OrElse.orElse E1 (fun () => E2)`의 축약형이다.
{anchorName Validate}`Validate`에 대한 {anchorName OrElse}`OrElse` 인스턴스(instance)를 만들면 이 문법을 오류 복구에 사용할 수 있다.

```anchor OrElseValidate
instance : OrElse (Validate ε α) where
  orElse := Validate.orElse
```

{anchorName LegacyCheckedInput}`LegacyCheckedInput`에 대한 검증기는 각 생성자(constructor)에 대한 검증기로부터 만들 수 있다.
회사에 대한 규칙은 출생 연도가 문자열 {anchorTerm checkCompany}`"FIRM"`이어야 하고, 이름은 비어 있지 않아야 한다고 말한다.
하지만 생성자 {anchorName names1}`LegacyCheckedInput.company`에는 출생 연도를 표현하는 필드가 전혀 없기 때문에, 이를 {anchorTerm checkCompanyProv}`<*>`만으로 직접 처리하기는 쉽지 않다.
핵심은 {anchorTerm checkCompanyProv}`<*>`와 함께 인수(argument)를 무시하는 함수(function)를 사용하는 것이다.

어떤 사실의 증거(evidence)를 타입(type)에 기록하지 않고도 불리언(Boolean) 조건(condition)이 성립하는지 검사하려면 {anchorName checkThat}`checkThat`을 사용할 수 있다.

```anchor checkThat
def checkThat (condition : Bool)
    (field : Field) (msg : String) :
    Validate (Field × String) Unit :=
  if condition then pure () else reportError field msg
```
이 {anchorName checkCompanyProv}`checkCompany` 정의는 {anchorName checkCompanyProv}`checkThat`을 사용한 다음, 결과로 나온 {anchorName checkThat}`Unit` 값을 버린다.

```anchor checkCompanyProv
def checkCompany (input : RawInput) :
    Validate (Field × String) LegacyCheckedInput :=
  pure (fun () name => .company name) <*>
    checkThat (input.birthYear == "FIRM")
      "birth year" "FIRM if a company" <*>
    checkName input.name
```

하지만 이 정의는 다소 장황(noisy)하다.
이는 두 가지 방식으로 단순화할 수 있다.
첫째는 {anchorTerm checkCompanyProv}`<*>`의 첫 사용을, 첫 번째 인수가 반환한 값을 자동으로 무시하는 특수화된 버전인 {anchorTerm checkCompany}`*>`로 바꾸는 것이다.
이 연산자(operator) 역시 {anchorName ClassSeqRight}`SeqRight`라는 타입 클래스에 의해 제어되며, {anchorTerm seqRightSugar}`E1 *> E2`는 {anchorTerm seqRightSugar}`SeqRight.seqRight E1 (fun () => E2)`의 문법 설탕(syntactic sugar)이다.

```anchor ClassSeqRight
class SeqRight (f : Type → Type) where
  seqRight : f α → (Unit → f β) → f β
```
{anchorName ClassSeqRight}`seqRight`에는 {anchorName fakeSeq}`seq`를 이용한 기본 구현(default implementation)이 있다. 즉, {lit}`seqRight (a : f α) (b : Unit → f β) : f β := pure (fun _ x => x) <*> a <*> b ()`이다.

{anchorName ClassSeqRight}`seqRight`를 사용하면 {anchorName checkCompanyProv2}`checkCompany`는 더 단순해진다.

```anchor checkCompanyProv2
def checkCompany (input : RawInput) :
    Validate (Field × String) LegacyCheckedInput :=
  checkThat (input.birthYear == "FIRM")
    "birth year" "FIRM if a company" *>
  pure .company <*> checkName input.name
```
여기서 한 번 더 단순화할 수 있다.
모든 {anchorName ApplicativeExcept}`Applicative`에 대해 {anchorTerm ApplicativeLaws}`pure f <*> E`는 {anchorTerm ApplicativeLaws}`f <$> E`와 동치(equivalent)다.
즉, {anchorName ApplicativeExtendsFunctorOne}`Applicative` 타입 안에 {anchorName ApplicativeExtendsFunctorOne}`pure`로 넣은 함수를 적용하기 위해 {anchorName fakeSeq}`seq`를 사용하는 것은 과한 일이며, 그 함수는 그냥 {anchorName ApplicativeLaws}`Functor.map`으로 적용해도 된다.
이를 반영하면 다음과 같다.

```anchor checkCompany
def checkCompany (input : RawInput) :
    Validate (Field × String) LegacyCheckedInput :=
  checkThat (input.birthYear == "FIRM")
    "birth year" "FIRM if a company" *>
  .company <$> checkName input.name
```

{anchorName LegacyCheckedInput}`LegacyCheckedInput`의 나머지 두 생성자는 필드에 서브타입(subtype)을 사용한다.
서브타입을 검사하는 범용 도구(general-purpose tool)가 있으면 이를 더 읽기 쉽게 만들 수 있다.

```anchor checkSubtype
def checkSubtype {α : Type} (v : α) (p : α → Prop) [Decidable (p v)]
    (err : ε) : Validate ε {x : α // p x} :=
  if h : p v then
    pure ⟨v, h⟩
  else
    .errors { head := err, tail := [] }
```
함수의 인수 목록(argument list)에서는 타입 클래스 {anchorTerm checkSubtype}`[Decidable (p v)]`가 인수 {anchorName checkSubtype}`v`와 {anchorName checkSubtype}`p`의 명세 뒤에 나오는 것이 중요하다.
그렇지 않으면 이것은 수동으로 제공한 값이 아니라, 추가적인 자동 암묵 인수(automatic implicit argument) 집합을 가리키게 된다.
{anchorName checkSubtype}`Decidable` 인스턴스는 명제(proposition) {anchorTerm checkSubtype}`p v`를 {kw}`if`로 검사할 수 있게 해 주는 것이다.

인간 사용자에 대한 두 경우는 추가 도구가 필요 없다.

```anchor checkHumanBefore1970
def checkHumanBefore1970 (input : RawInput) :
    Validate (Field × String) LegacyCheckedInput :=
  (checkYearIsNat input.birthYear).andThen fun y =>
    .humanBefore1970 <$>
      checkSubtype y (fun x => x > 999 ∧ x < 1970)
        ("birth year", "less than 1970") <*>
      pure input.name
```

```anchor checkHumanAfter1970
def checkHumanAfter1970 (input : RawInput) :
    Validate (Field × String) LegacyCheckedInput :=
  (checkYearIsNat input.birthYear).andThen fun y =>
    .humanAfter1970 <$>
      checkSubtype y (· > 1970)
        ("birth year", "greater than 1970") <*>
      checkName input.name
```

세 경우에 대한 검증기는 {anchorTerm OrElseSugar}`<|>`를 사용해 결합할 수 있다.

```anchor checkLegacyInput
def checkLegacyInput (input : RawInput) :
    Validate (Field × String) LegacyCheckedInput :=
  checkCompany input <|>
  checkHumanBefore1970 input <|>
  checkHumanAfter1970 input
```

성공하는 경우에는 예상대로 {anchorName LegacyCheckedInput}`LegacyCheckedInput`의 생성자가 반환된다.
```anchor trollGroomers
#eval checkLegacyInput ⟨"Johnny's Troll Groomers", "FIRM"⟩
```
```anchorInfo trollGroomers
Validate.ok (LegacyCheckedInput.company "Johnny's Troll Groomers")
```
```anchor johnny
#eval checkLegacyInput ⟨"Johnny", "1963"⟩
```
```anchorInfo johnny
Validate.ok (LegacyCheckedInput.humanBefore1970 1963 "Johnny")
```
```anchor johnnyAnon
#eval checkLegacyInput ⟨"", "1963"⟩
```
```anchorInfo johnnyAnon
Validate.ok (LegacyCheckedInput.humanBefore1970 1963 "")
```

가장 나쁜 입력(worst possible input)은 가능한 실패를 모두 반환한다.
```anchor allFailures
#eval checkLegacyInput ⟨"", "1970"⟩
```
```anchorInfo allFailures
Validate.errors
  { head := ("birth year", "FIRM if a company"),
    tail := [("name", "Required"),
             ("birth year", "less than 1970"),
             ("birth year", "greater than 1970"),
             ("name", "Required")] }
```


# {lit}`Alternative` 클래스(class)
%%%
tag := "Alternative"
%%%

많은 타입(type)은 실패(failure)와 복구(recovery)라는 개념을 지원한다.
{ref "nondeterministic-search"}[다양한 모나드에서 산술식(arithmetic expression) 평가하기] 절에 나온 {anchorName AlternativeMany}`Many` 모나드(monad)도 그런 타입 가운데 하나이며, {anchorName AlternativeOption}`Option`도 마찬가지다.
두 타입 모두 실패를 지원하지만 실패의 이유(reason)는 제공하지 않는다. 이는 무엇이 잘못되었는지에 대한 어떤 표시(indication)를 요구하는 {anchorName ApplicativeExcept}`Except`나 {anchorName Validate}`Validate`와는 다르다.

{anchorName FakeAlternative}`Alternative` 클래스는 실패와 복구를 위한 추가 연산자를 가진 적용적 함자(applicative functor)를 설명한다.

```anchor FakeAlternative
class Alternative (f : Type → Type) extends Applicative f where
  failure : f α
  orElse : f α → (Unit → f α) → f α
```
{anchorTerm misc}`Add α`의 구현자(implementor)가 {anchorTerm misc}`HAdd α α α` 인스턴스를 자동으로 얻는 것처럼, {anchorName FakeAlternative}`Alternative`의 구현자도 {anchorName OrElse}`OrElse` 인스턴스를 자동으로 얻는다.

```anchor AltOrElse
instance [Alternative f] : OrElse (f α) where
  orElse := Alternative.orElse
```

{anchorName ApplicativeOption}`Option`에 대한 {anchorName FakeAlternative}`Alternative` 구현은 처음으로 나타나는 non-{anchorName ApplicativeOption}`none` 인수를 유지한다.

```anchor AlternativeOption
instance : Alternative Option where
  failure := none
  orElse
    | some x, _ => some x
    | none, y => y ()
```
마찬가지로, {anchorName AlternativeMany}`Many`에 대한 구현은 {moduleName (module := Examples.Monads.Many)}`Many.union`의 일반 구조(general structure)를 따르는데, 게으름(laziness)을 유도하는 {anchorName guard}`Unit` 매개변수(parameter)가 다른 위치에 놓여 있다는 점 때문에 약간의 차이가 있다.

```anchor AlternativeMany
def Many.orElse : Many α → (Unit → Many α) → Many α
  | .none, ys => ys ()
  | .more x xs, ys => .more x (fun () => orElse (xs ()) ys)

instance : Alternative Many where
  failure := .none
  orElse := Many.orElse
```

다른 타입 클래스와 마찬가지로, {anchorName FakeAlternative}`Alternative`는 {anchorName FakeAlternative}`Alternative`를 구현하는 _모든_ 적용적 함자에 대해 작동하는 다양한 연산(operation)을 정의할 수 있게 한다.
그중 가장 중요한 것 가운데 하나가 {anchorName guard}`guard`인데, 결정 가능한 명제(decidable proposition)가 거짓일 때 {anchorName guard}`failure`를 발생시킨다.

```anchor guard
def guard [Alternative f] (p : Prop) [Decidable p] : f Unit :=
  if p then
    pure ()
  else failure
```
이는 모나드 프로그램(monadic program)에서 실행(execution)을 일찍 종료(terminate)하는 데 매우 유용하다.
{anchorName evenDivisors}`Many`에서는 자연수(natural number)의 모든 짝수 약수(even divisor)를 계산하는 다음 프로그램처럼, 탐색(search)의 전체 분기(branch)를 걸러내는 데 사용할 수 있다.

```anchor evenDivisors
def Many.countdown : Nat → Many Nat
  | 0 => .none
  | n + 1 => .more n (fun () => countdown n)

def evenDivisors (n : Nat) : Many Nat := do
  let k ← Many.countdown (n + 1)
  guard (k % 2 = 0)
  guard (n % k = 0)
  pure k
```
이를 {anchorTerm evenDivisors20}`20`에 대해 실행하면 예상한 결과가 나온다.
```anchor evenDivisors20
#eval (evenDivisors 20).takeAll
```
```anchorInfo evenDivisors20
[20, 10, 4, 2]
```


# 연습문제(exercise)
%%%
tag := "Alternative-exercises"
%%%

## 검증(validation)을 더 친화적으로 만들기
%%%
tag := none
%%%

{anchorTerm OrElseSugar}`<|>`를 사용하는 {anchorName Validate}`Validate` 프로그램이 반환하는 오류는 읽기 어려울 수 있다.
오류 목록(list of errors)에 포함되었다는 사실은 단지 그 오류가 _어떤_ 코드 경로(code path)를 통해 도달 가능하다는 뜻일 뿐이기 때문이다.
더 구조화된(structured) 오류 보고(error report)를 사용하면 사용자를 더 정확하게 안내할 수 있다.

 * {anchorName misc}`Validate.errors`의 {anchorName Validate}`NonEmptyList`를 맨 타입 변수(type variable)로 바꾸고, {anchorTerm ApplicativeValidate}`Applicative (Validate ε)` 및 {anchorTerm OrElseValidate}`OrElse (Validate ε α)` 인스턴스의 정의를 갱신하여 {anchorTerm misc}`Append ε` 인스턴스만 있으면 되게 하라.
 * 검증 실행(validation run)에서 발생한 모든 오류를 변환(transform)하는 함수 {anchorTerm misc}`Validate.mapErrors : Validate ε α → (ε → ε') → Validate ε' α`를 정의하라.
 * 오류를 표현하기 위해 데이터형(datatype) {anchorName TreeError}`TreeError`를 사용하여, 세 대안(alternative)을 따라가는 경로(path)를 추적하도록 레거시 검증 시스템을 다시 작성하라.
 * 누적된 경고(warning)와 오류(error)를 사용자 친화적(user-friendly) 형태로 출력하는 함수 {anchorTerm misc}`report : TreeError → String`를 작성하라.

```anchor TreeError
inductive TreeError where
  | field : Field → String → TreeError
  | path : String → TreeError → TreeError
  | both : TreeError → TreeError → TreeError

instance : Append TreeError where
  append := .both
```
