import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.FunctorApplicativeMonad"

#doc (Manual) "적용적 함자(applicative functor)" =>
%%%
tag := "applicative"
%%%

_적용적 함자(applicative functor)_ 는 두 개의 추가 연산(operation), 즉 {anchorName ApplicativeOption}`pure`와 {anchorName ApplicativeOption}`seq`를 사용할 수 있는 함자(functor)다.
{anchorName ApplicativeOption}`pure`는 {anchorName ApplicativeLaws}`Monad`에서도 사용하는 바로 그 연산자인데, 실제로 {anchorName ApplicativeLaws}`Monad`가 {anchorName ApplicativeOption}`Applicative`를 상속하기 때문이다.
{anchorName ApplicativeOption}`seq`는 {anchorName FunctorNames}`map`과 매우 비슷하다. 즉, 데이터형(datatype)의 내용을 변환(transform)하기 위해 함수를 사용할 수 있게 해 준다.
하지만 {anchorName ApplicativeOption}`seq`에서는 함수 자체가 데이터형 안에 들어 있다. 즉, 타입은 {anchorTerm seqType}`f (α → β) → (Unit → f α) → f β`이다.
함수가 {anchorName seqType}`f` 아래에 있다는 점 덕분에, {anchorName ApplicativeOption}`Applicative` 인스턴스(instance)는 그 함수를 어떻게 적용할지 제어할 수 있는 반면, {anchorName FunctorNames}`Functor.map`은 함수를 무조건 적용한다.
두 번째 인수(argument)의 타입이 {anchorTerm seqType}`Unit →`로 시작하는 이유는, 함수가 실제로 적용되지 않을 경우 {anchorName ApplicativeOption}`seq` 정의가 단락 평가(short-circuit)할 수 있도록 하기 위해서다.

이 단락 평가 동작의 가치는 {anchorTerm ApplicativeOption}`Applicative Option` 인스턴스에서 확인할 수 있다.

```anchor ApplicativeOption
instance : Applicative Option where
  pure x := .some x
  seq f x :=
    match f with
    | none => none
    | some g => g <$> x ()
```
이 경우 {anchorName ApplicativeOption}`seq`가 적용할 함수(function)가 없다면, 인수(argument)를 계산할 필요도 없으므로 {anchorName ApplicativeOption}`x`는 결코 호출되지 않는다.
같은 고려는 {anchorName ApplicativeExcept}`Except`에 대한 {anchorName ApplicativeExcept}`Applicative` 인스턴스에도 반영된다.

```anchor ApplicativeExcept
instance : Applicative (Except ε) where
  pure x := .ok x
  seq f x :=
    match f with
    | .error e => .error e
    | .ok g => g <$> x ()
```
이 단락 평가 동작은 함수 자체가 아니라, 그 함수를 _둘러싸고 있는_ {anchorName AlternativeOption}`Option` 또는 {anchorName ApplicativeExcept}`Except` 구조(structure)에만 의존한다.

모나드(monad)는 순차적으로 문장(statement)을 실행한다는 개념을 순수 함수형 언어(pure functional language) 안에 포착하는 한 방법으로 볼 수 있다.
하나의 문장 결과(result)는 이후 어떤 문장들이 실행되는지에 영향을 줄 수 있다.
이는 {anchorName bindType}`bind`의 타입, 즉 {anchorTerm bindType}`m α → (α → m β) → m β`에서 드러난다.
첫 번째 문장의 결과 값(resulting value)은 다음에 실행할 문장을 계산하는 함수의 입력(input)이 된다.
연속된 {anchorName bindType}`bind` 사용은 명령형 프로그래밍 언어(imperative programming language)에서의 문장 열(sequence of statements)과 비슷하며, {anchorName bindType}`bind`는 조건문(conditional)이나 루프(loop) 같은 제어 구조(control structure)를 구현할 수 있을 만큼 강력하다.

이 비유를 따르면, {anchorName ApplicativeId}`Applicative`는 부수 효과(side effect)가 있는 언어에서의 함수 적용(function application)을 포착한다.
Kotlin이나 C# 같은 언어에서 함수 인수는 왼쪽에서 오른쪽으로 평가된다.
앞선 인수들이 수행한 부수 효과는 뒤의 인수들이 수행하는 것보다 먼저 일어난다.
하지만 함수는 인수의 구체적인 _값(value)_ 에 의존하는 사용자 정의 단락 평가 연산자(custom short-circuiting operator)를 구현할 만큼 강력하지는 않다.

보통 {anchorName ApplicativeExtendsFunctorOne}`seq`를 직접 호출하지는 않는다.
대신 연산자 {lit}`<*>`를 사용한다.
이 연산자는 두 번째 인수를 {lit}`fun () => ...`로 감싸 호출 위치(call site)를 단순화한다.
다르게 말하면, {anchorTerm seqSugar}`E1 <*> E2`는 {anchorTerm seqSugar}`Seq.seq E1 (fun () => E2)`의 문법 설탕(syntactic sugar)이다.

{anchorName ApplicativeExtendsFunctorOne}`seq`를 여러 인수와 함께 사용할 수 있게 해 주는 핵심 기능(feature)은, 여러 인수를 받는 Lean 함수(function)는 사실 하나의 인수를 받은 뒤 나머지 인수를 기다리는 또 다른 함수를 반환하는 단일 인수 함수(single-argument function)라는 점이다.
즉, {anchorName ApplicativeExtendsFunctorOne}`seq`의 첫 번째 인수가 여러 인수를 기다리고 있다면, {anchorName ApplicativeExtendsFunctorOne}`seq`의 결과도 나머지 인수들을 기다리게 된다.
예를 들어 {anchorTerm somePlus}`some Plus.plus`는 {anchorTerm somePlus}`Option (Nat → Nat → Nat)` 타입을 가질 수 있다.
여기에 인수 하나를 제공하면, 즉 {anchorTerm somePlusFour}`some Plus.plus <*> some 4`는 {anchorTerm somePlusFour}`Option (Nat → Nat)` 타입이 된다.
이는 다시 {anchorName ApplicativeExtendsFunctorOne}`seq`와 함께 사용할 수 있으므로, {anchorTerm somePlusFourSeven}`some Plus.plus <*> some 4 <*> some 7`은 {anchorTerm somePlusFourSeven}`Option Nat` 타입이 된다.

모든 함자가 적용적인 것은 아니다.
{anchorName Pair}`Pair`는 내장 곱 타입(built-in product type) {anchorName names}`Prod`와 비슷하다.

```anchor Pair
structure Pair (α β : Type) : Type where
  first : α
  second : β
```
{anchorName ApplicativeExcept}`Except`와 마찬가지로, {anchorTerm PairType}`Pair`의 타입은 {anchorTerm PairType}`Type → Type → Type`이다.
즉, {anchorTerm FunctorPair}`Pair α`는 {anchorTerm PairType}`Type → Type` 타입을 가지므로, {anchorName FunctorPair}`Functor` 인스턴스가 가능하다.

```anchor FunctorPair
instance : Functor (Pair α) where
  map f x := ⟨x.first, f x.second⟩
```
이 인스턴스는 {anchorName FunctorPair}`Functor` 계약(contract)을 만족한다.

확인해야 할 두 성질(property)은 {anchorEvalStep checkPairMapId 0}`id <$> Pair.mk x y`{lit}` = `{anchorEvalStep checkPairMapId 2}`Pair.mk x y`와, {anchorEvalStep checkPairMapComp1 0}`f <$> g <$> Pair.mk x y`{lit}` = `{anchorEvalStep checkPairMapComp2 0}`(f ∘ g) <$> Pair.mk x y`라는 점이다.
첫 번째 성질은 왼쪽 항(left side)의 평가 과정을 단계별로 따라가고, 그것이 오른쪽 항(right side)으로 평가된다는 점을 확인하면 된다.
```anchorEvalSteps checkPairMapId
id <$> Pair.mk x y
===>
Pair.mk x (id y)
===>
Pair.mk x y
```
두 번째 성질은 양쪽을 모두 단계별로 전개해 같은 결과(result)를 낸다는 점을 확인하면 된다.
```anchorEvalSteps checkPairMapComp1
f <$> g <$> Pair.mk x y
===>
f <$> Pair.mk x (g y)
===>
Pair.mk x (f (g y))
```
```anchorEvalSteps checkPairMapComp2
(f ∘ g) <$> Pair.mk x y
===>
Pair.mk x ((f ∘ g) y)
===>
Pair.mk x (f (g y))
```

하지만 {anchorName ApplicativeExcept}`Applicative` 인스턴스를 정의하려고 하면 그렇게 잘 되지 않는다.
우선 {anchorName Pairpure (show := pure)}`Pair.pure`를 정의해야 한다.
```anchor Pairpure
def Pair.pure (x : β) : Pair α β := _
```
```anchorError Pairpure
플레이스홀더(placeholder)를 합성(synthesize)하는 방법을 알 수 없습니다
문맥(context):
β α : Type
x : β
⊢ Pair α β
```
타입이 {anchorName Pairpure2}`β`인 값(value)은 범위(scope) 안에 있다. 즉 {anchorName Pairpure2}`x`가 있다. 그리고 밑줄(underscore)에 대한 오류 메시지는 다음 단계가 생성자 {anchorName Pairpure2}`Pair.mk`를 사용하는 것임을 시사한다.
```anchor Pairpure2
def Pair.pure (x : β) : Pair α β := Pair.mk _ x
```
```anchorError Pairpure2
인수(argument) `first`에 대한 플레이스홀더를 합성(synthesize)하는 방법을 알 수 없습니다
문맥(context):
β α : Type
x : β
⊢ α
```
안타깝게도 사용할 수 있는 {anchorName Pairpure2}`α` 값은 없다.
{anchorTerm ApplicativePair}`Applicative (Pair α)`의 인스턴스를 정의하려면 {anchorName Pairpure2 (show := pure)}`Pair.pure`가 _모든 가능한 타입_ {anchorName Pairpure2}`α`에 대해 동작해야 하기 때문에, 이는 불가능하다.
결국 호출자(caller)는 {anchorName Pairpure2}`α`를 값이 전혀 없는 {anchorName ApplicativePair}`Empty`로 고를 수도 있기 때문이다.

# 비모나드적 적용적 함자(a non-monadic applicative)
%%%
tag := "validate"
%%%

폼(form)에 대한 사용자 입력(user input)을 검증할 때는, 일반적으로 한 번에 하나의 오류만 보여주는 것보다 여러 오류를 한꺼번에 제공하는 편이 더 좋다고 여겨진다.
이렇게 하면 사용자는 필드(field)별로 오류를 고칠 때마다 계속 지적받는 느낌을 받기보다, 컴퓨터를 만족시키기 위해 무엇이 필요한지 전체 개요(overview)를 한눈에 볼 수 있다.

이상적으로는, 사용자 입력을 검증하는 사실이 그 검증을 수행하는 함수의 타입에 드러나야 한다.
반환 타입(return type)은 구체적(specific)이어야 한다. 예를 들어 어떤 텍스트 상자(text box)에 숫자가 들어 있는지 검사한다면 실제 숫자 타입(actual numeric type)을 반환해야 한다.
검증 루틴(validation routine)은 입력이 검증을 통과하지 못했을 때 예외(exception)를 던질 수도 있다.
하지만 예외에는 큰 단점(drawback)이 있다. 첫 번째 오류에서 프로그램을 종료시켜 버리므로 오류 목록(list of errors)을 누적(accumulate)하는 것이 불가능하다.

반면 오류 목록을 누적한 뒤 비어 있지 않으면 실패시키는 흔한 설계 패턴(design pattern)도 문제를 안고 있다.
입력 데이터(input data)의 각 하위 부분(sub-section)을 검증하는 긴 중첩 {kw}`if` 문장 열은 유지보수(maintain)하기 어렵고, 오류 메시지 한두 개를 놓치기 쉽다.
이상적으로는, 새로운 값을 반환하면서도 자동으로 오류 메시지를 추적(track)하고 누적(accumulate)해 주는 API를 통해 검증을 수행할 수 있어야 한다.

{anchorName Validate}`Validate`라는 적용적 함자는 이런 스타일의 API를 구현하는 한 가지 방법을 제공한다.
{anchorName ApplicativeExcept}`Except` 모나드처럼 {anchorName Validate}`Validate`는 검증된 데이터(validated data)를 정확하게 특징짓는 새 값을 구성하게 해 준다.
하지만 {anchorName ApplicativeExcept}`Except`와 달리, 오류 목록이 비어 있는지 확인하는 일을 깜빡할 위험 없이 여러 오류를 누적할 수 있다.

## 사용자 입력(user input)
%%%
tag := "user-input"
%%%
사용자 입력의 예로 다음 구조체를 보자.

```anchor RawInput
structure RawInput where
  name : String
  birthYear : String
```
구현해야 할 업무 로직(business logic)은 다음과 같다.
 1. 이름은 비어 있어서는 안 된다.
 2. 출생 연도는 숫자여야 하며 음수가 아니어야 한다.
 3. 출생 연도는 1900보다 커야 하고, 양식을 검증하는 해(year)보다 작거나 같아야 한다.

이를 데이터형(datatype)으로 표현하려면 _서브타입(subtype)_ 이라는 새로운 기능이 필요하다.
이 도구를 갖추면, 적용적 함자를 사용해 오류를 추적하는 검증 프레임워크(validation framework)를 작성하고 그 안에서 이 규칙들을 구현할 수 있다.

## 서브타입(subtype)
%%%
tag := "subtypes"
%%%

이 조건들을 표현하는 가장 쉬운 방법은 {anchorName Subtype}`Subtype`이라는 추가 Lean 타입을 사용하는 것이다.

```anchor Subtype
structure Subtype {α : Type} (p : α → Prop) where
  val : α
  property : p val
```
이 구조체는 두 개의 타입 매개변수(type parameter)를 가진다. 하나는 데이터의 타입(type)인 암묵적 매개변수 {anchorName Subtype}`α`이고, 다른 하나는 {anchorName Subtype}`α`에 대한 술어(predicate)인 명시적 매개변수 {anchorName Subtype}`p`다.
_술어(predicate)_ 란 변수(variable)를 하나 포함한 논리적 진술(logical statement)로서, 여기에 값을 대입하면 실제 진술(actual statement)이 된다. 예를 들어 조회(lookup)에서 인덱스(index)가 범위 안에 있다는 것이 무엇을 의미하는지 설명하는 {ref "overloading-indexing"}[{moduleName}`GetElem`의 매개변수(parameter)]가 그렇다.
{anchorName Subtype}`Subtype`의 경우, 이 술어는 {anchorName Subtype}`α`의 값들 가운데 술어가 성립하는 일부 부분집합(subset)을 잘라낸다.
구조체의 두 필드는 각각 {anchorName Subtype}`α`의 값과, 그 값이 술어 {anchorName Subtype}`p`를 만족한다는 증거(evidence)다.
Lean에는 {anchorName Subtype}`Subtype`을 위한 특별한 문법이 있다.
{anchorName Subtype}`p`의 타입이 {anchorTerm Subtype}`α → Prop`이라면, 타입 {anchorTerm subtypeSugarIn}`Subtype p`는 {anchorTerm subtypeSugar}`{x : α // p x}`로도 쓸 수 있고, 타입 {anchorName Subtype}`α`를 자동으로 추론(infer)할 수 있을 때는 {anchorTerm subtypeSugar2}`{x // p x}`로도 쓸 수 있다.

{ref "positive-numbers"}[귀납적 타입으로 양수를 표현하기]는 명확하고 프로그래밍하기도 쉽다.
하지만 중요한 단점이 있다.
{anchorName names}`Nat`와 {anchorName names}`Int`는 Lean 프로그램의 관점에서는 일반적인 귀납적 타입과 같은 구조를 가지지만, 컴파일러(compiler)는 이들을 특별 취급하여 빠른 임의 정밀도 숫자 라이브러리(fast arbitrary-precision number library)로 구현한다.
사용자가 추가로 정의한 타입(user-defined type)은 그렇지 않다.
하지만 {anchorName names}`Nat`의 서브타입으로 0이 아닌 수만 허용하도록 제한하면, 이 새로운 타입은 효율적인 표현(efficient representation)을 유지하면서도 컴파일 시점(compile time)에 0을 배제할 수 있다.

```anchor FastPos
def FastPos : Type := {x : Nat // x > 0}
```

가장 작은 빠른 양수(fast positive number)는 여전히 1이다.
이제 이것은 귀납적 타입의 생성자(constructor)가 아니라, 꺾쇠 괄호(angle bracket)로 구성되는 구조체의 인스턴스(instance)다.
첫 번째 인수는 기반 {anchorName FastPos}`Nat`이고, 두 번째 인수는 그 {anchorName FastPos}`Nat`가 0보다 크다는 증거다.

```anchor one
def one : FastPos := ⟨1, by decide⟩
```
명제(proposition) {anchorTerm onep}`1 > 0`은 결정 가능(decidable)하므로, {tactic}`decide` 전술(tactic)이 필요한 증거를 만들어 낸다.
{anchorName OfNatFastPos}`OfNat` 인스턴스는 {anchorName Pos (module:=Examples.Classes)}`Pos`의 경우와 매우 비슷하지만, {lit}`n + 1 > 0`이라는 증거를 제공하기 위해 짧은 전술 증명(tactic proof)을 사용한다.

```anchor OfNatFastPos
instance : OfNat FastPos (n + 1) where
  ofNat := ⟨n + 1, by simp⟩
```
여기서 {tactic}`simp`가 필요한 이유는 {tactic}`decide`는 구체적인 값(concrete value)을 요구하지만, 문제의 명제(proposition)는 {anchorTerm OfNatFastPosp}`n + 1 > 0`이기 때문이다.

서브타입은 양날의 검(two-edged sword)이다.
이들은 검증 규칙(validation rule)을 효율적으로 표현하게 해 주지만, 그 규칙들을 유지할 책임(burden)을 라이브러리 사용자에게 넘긴다. 사용자는 중요한 불변식(invariant)을 어기지 않는다는 것을 _증명(prove)_ 해야 한다.
일반적으로는 서브타입을 라이브러리 내부(internally)에 사용하고, 사용자에게는 필요한 모든 불변식이 자동으로 만족되도록 하는 API를 제공하는 편이 좋다. 필요한 증명은 라이브러리 내부에 숨겨 두면 된다.

타입 {anchorName NatFastPosRemarks}`α`의 값이 서브타입 {anchorTerm NatFastPosRemarks}`{x : α // p x}`에 속하는지 검사하려면, 보통 명제 {anchorTerm NatFastPosRemarks}`p x`가 결정 가능(decidable)해야 한다.
{ref "equality-and-ordering"}[동등성(equality)과 순서(ordering) 클래스에 대한 절]은 결정 가능한 명제를 {kw}`if`와 함께 사용하는 방법을 설명한다.
{kw}`if`를 결정 가능한 명제와 함께 사용할 때는 이름(name)을 붙일 수 있다.
{kw}`then` 분기(branch)에서는 그 이름이 명제가 참이라는 증거에 바인딩되고, {kw}`else` 분기에서는 명제가 거짓이라는 증거에 바인딩된다.
이는 주어진 {anchorName NatFastPos}`Nat`가 양수인지 검사할 때 편리하다.

```anchor NatFastPos
def Nat.asFastPos? (n : Nat) : Option FastPos :=
  if h : n > 0 then
    some ⟨n, h⟩
  else none
```
{kw}`then` 분기에서 {anchorName NatFastPos}`h`는 {anchorTerm NatFastPos}`n > 0`의 증거에 바인딩되며, 이 증거는 {anchorName Subtype}`Subtype` 생성자의 두 번째 인수로 사용할 수 있다.


## 검증된 입력(validated input)
%%%
tag := "validated-input"
%%%

검증된 사용자 입력은 여러 기법(technique)을 사용해 업무 로직을 표현하는 구조체다.
 * 구조체 타입 자체가 유효성(validity)을 검사한 해(year)를 인코딩(encode)하므로, {anchorTerm CheckedInputEx}`CheckedInput 2019`와 {anchorTerm CheckedInputEx}`CheckedInput 2020`은 같은 타입이 아니다.
 * 출생 연도는 {anchorName CheckedInput}`String`이 아니라 {anchorName CheckedInput}`Nat`으로 표현된다.
 * 이름과 출생 연도 필드에 허용되는 값을 제한하기 위해 서브타입이 사용된다.

```anchor CheckedInput
structure CheckedInput (thisYear : Nat) : Type where
  name : {n : String // n ≠ ""}
  birthYear : {y : Nat // y > 1900 ∧ y ≤ thisYear}
```

:::paragraph
입력 검증기(input validator)는 현재 연도(current year)와 {anchorName RawInput}`RawInput`을 인수로 받아, 검증된 입력 또는 적어도 하나의 검증 실패(validation failure)를 반환해야 한다.
이는 {anchorName Validate}`Validate` 타입으로 표현된다.
```anchor Validate
inductive Validate (ε α : Type) : Type where
  | ok : α → Validate ε α
  | errors : NonEmptyList ε → Validate ε α
```
이것은 {anchorName ApplicativeExcept}`Except`와 매우 비슷해 보인다.
유일한 차이는 {anchorName Validate}`errors` 생성자가 하나보다 많은 실패를 담을 수 있다는 점이다.
:::

{anchorName Validate}`Validate`는 함자(functor)다.
그 위에 함수를 사상(map)하면, {anchorName ApplicativeExcept}`Except`에 대한 {anchorName FunctorValidate}`Functor` 인스턴스에서와 마찬가지로, 존재할 수 있는 성공 값(successful value)을 변환한다.

```anchor FunctorValidate
instance : Functor (Validate ε) where
  map f
   | .ok x => .ok (f x)
   | .errors errs => .errors errs
```

{anchorName ApplicativeValidate}`Validate`에 대한 {anchorName ApplicativeValidate}`Applicative` 인스턴스는 {anchorName ApplicativeExcept}`Except`에 대한 인스턴스와 중요한 차이가 있다. {anchorName ApplicativeExcept}`Except` 인스턴스는 첫 번째 오류에서 종료되지만, {anchorName ApplicativeValidate}`Validate` 인스턴스는 함수 분기(function branch)와 인수 분기(argument branch) _양쪽 모두_ 에서 나온 오류를 누적하도록 주의 깊게 작성되어 있다.

```anchor ApplicativeValidate
instance : Applicative (Validate ε) where
  pure := .ok
  seq f x :=
    match f with
    | .ok g => g <$> (x ())
    | .errors errs =>
      match x () with
      | .ok _ => .errors errs
      | .errors errs' => .errors (errs ++ errs')
```

:::paragraph
{anchorName ApplicativeValidate}`.errors`와 {anchorName Validate}`NonEmptyList` 생성자를 함께 쓰는 것은 다소 장황하다.
{anchorName reportError}`reportError` 같은 보조 함수(helper)를 사용하면 코드를 더 읽기 쉽게 만들 수 있다.
이 응용(application)에서 오류 보고(error report)는 필드 이름(field name)과 메시지(message)의 쌍으로 구성된다.

```anchor Field
def Field := String
```

```anchor reportError
def reportError (f : Field) (msg : String) : Validate (Field × String) α :=
  .errors { head := (f, msg), tail := [] }
```
:::

{anchorName ApplicativeValidate}`Validate`에 대한 {anchorName ApplicativeValidate}`Applicative` 인스턴스 덕분에, 각 필드에 대한 검사 절차(checking procedure)를 독립적으로 작성한 뒤 이를 조합(compose)할 수 있다.
이름을 검사하는 일은 문자열이 비어 있지 않은지 확인한 다음, 그 사실의 증거를 {anchorName Subtype}`Subtype` 형태로 반환하는 것이다.
여기에는 증거를 이름에 바인딩하는 형태의 {kw}`if`가 사용된다.

```anchor checkName
def checkName (name : String) :
    Validate (Field × String) {n : String // n ≠ ""} :=
  if h : name = "" then
    reportError "name" "Required"
  else pure ⟨name, h⟩
```
{kw}`then` 분기에서는 {anchorName checkName}`h`가 {anchorTerm checkName}`name = ""`의 증거에 바인딩되고, {kw}`else` 분기에서는 {lit}`¬name = ""`의 증거에 바인딩된다.

어떤 검증 오류(validation error)는 다른 검사를 불가능하게 만드는 것이 분명하다.
예를 들어, 혼란스러운 사용자가 숫자 대신 {anchorTerm checkDavidSyzygy}`"syzygy"`라는 단어를 적었다면 출생 연도 필드가 1900보다 큰지 검사하는 것은 아무 의미가 없다.
숫자의 허용 범위(allowed range)를 검사하는 것은 그 필드가 실제로 숫자를 담고 있음을 먼저 확인한 뒤에야 의미가 있다.
이는 함수 {anchorName ValidateAndThen (show := andThen)}`Validate.andThen`으로 표현할 수 있다.

```anchor ValidateAndThen
def Validate.andThen (val : Validate ε α)
    (next : α → Validate ε β) : Validate ε β :=
  match val with
  | .errors errs => .errors errs
  | .ok x => next x
```
이 함수의 타입 시그니처(type signature)는 이를 {anchorName bindType}`Monad` 인스턴스의 {anchorName bindType}`bind`로 쓰기에 적합해 보이지만, 실제로 그렇게 하지 말아야 할 좋은 이유들이 있다.
그 이유는 {anchorName ApplicativeExcept}`Applicative` 계약(contract)을 설명하는 {ref "additional-stipulations"}[절]에서 다룬다.

출생 연도가 숫자인지 검사하려면 {anchorTerm CheckedInputEx}`String.toNat? : String → Option Nat`라는 내장 함수(built-in function)가 유용하다.
사용자 친화적(user-friendly)으로 하려면, 먼저 {anchorName CheckedInputEx}`String.trim`을 사용해 앞뒤 공백(leading and trailing whitespace)을 제거하는 편이 좋다.

```anchor checkYearIsNat
def checkYearIsNat (year : String) : Validate (Field × String) Nat :=
  match year.trim.toNat? with
  | none => reportError "birth year" "Must be digits"
  | some n => pure n
```

:::paragraph
주어진 연도가 기대한 범위(expected range)에 들어 있는지 확인하려면, 증거를 제공하는 형태의 {kw}`if`를 중첩해서 사용하면 된다.

```anchor checkBirthYear
def checkBirthYear (thisYear year : Nat) :
    Validate (Field × String) {y : Nat // y > 1900 ∧ y ≤ thisYear} :=
  if h : year > 1900 then
    if h' : year ≤ thisYear then
      pure ⟨year, by simp [*]⟩
    else reportError "birth year" s!"Must be no later than {thisYear}"
  else reportError "birth year" "Must be after 1900"
```
:::

:::paragraph
마지막으로, 이 세 구성 요소(component)는 {anchorTerm checkInput}`<*>`를 사용해 결합할 수 있다.

```anchor checkInput
def checkInput (year : Nat) (input : RawInput) :
    Validate (Field × String) (CheckedInput year) :=
  pure CheckedInput.mk <*>
    checkName input.name <*>
    (checkYearIsNat input.birthYear).andThen fun birthYearAsNat =>
      checkBirthYear year birthYearAsNat
```
:::

:::paragraph
{anchorName checkDavid1984}`checkInput`을 시험해 보면 실제로 여러 피드백을 반환할 수 있음을 알 수 있다.
```anchor checkDavid1984
#eval checkInput 2023 {name := "David", birthYear := "1984"}
```
```anchorInfo checkDavid1984
Validate.ok { name := "David", birthYear := 1984 }
```
```anchor checkBlank2045
#eval checkInput 2023 {name := "", birthYear := "2045"}
```
```anchorInfo checkBlank2045
Validate.errors { head := ("name", "Required"), tail := [("birth year", "Must be no later than 2023")] }
```
```anchor checkDavidSyzygy
#eval checkInput 2023 {name := "David", birthYear := "syzygy"}
```
```anchorInfo checkDavidSyzygy
Validate.errors { head := ("birth year", "Must be digits"), tail := [] }
```
:::

{anchorName checkInput}`checkInput`을 이용한 폼 검증(form validation)은 {anchorName MonadExtends}`Monad`에 비해 {anchorName ApplicativeNames}`Applicative`가 가지는 핵심 장점(key advantage)을 보여 준다.
{lit}`>>=`는 첫 단계(first step)의 값을 바탕으로 이후 프로그램의 실행(execution)을 바꿀 만큼 충분한 힘을 제공하기 때문에, 그 값을 다음 단계로 넘겨주기 위해 _반드시_ 첫 단계의 값을 받아야 한다.
값을 받지 못하면(예를 들어 오류가 발생한 경우) {lit}`>>=`는 프로그램의 나머지 부분을 실행할 수 없다.
{anchorName Validate}`Validate`는 왜 때로는 프로그램의 나머지 부분을 _그래도_ 실행하는 것이 유용한지 보여 준다. 앞선 데이터가 필요하지 않은 경우라면, 나머지를 실행함으로써 유용한 정보(이 경우 더 많은 검증 오류)를 얻을 수 있기 때문이다.
{anchorName ApplicativeNames}`Applicative`의 {lit}`<*>`는 두 인수를 모두 실행한 뒤 결과를 다시 결합할 수 있다.
마찬가지로 {lit}`>>=`는 순차 실행(sequential execution)을 강제한다.
각 단계는 다음 단계가 실행되기 전에 완료되어야 한다.
이는 일반적으로 유용하지만, 프로그램의 실제 데이터 의존성(data dependency)으로부터 자연스럽게 드러나는 서로 다른 스레드(thread)의 병렬 실행(parallel execution)을 불가능하게 만든다.
{anchorName MonadExtends}`Monad`처럼 더 강력한 추상화(abstraction)는 API 사용자에게 허용되는 유연성(flexibility)을 늘려 주지만, API 구현자가 가질 수 있는 유연성은 줄인다.
