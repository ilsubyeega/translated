import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.FunctorApplicativeMonad.ActualDefs"

#doc (Manual) "완전한 정의(the complete definitions)" =>
%%%
tag := "complete-definitions"
%%%

이제 관련된 언어 기능(language feature)을 모두 소개했으므로, 이 절에서는 Lean 표준 라이브러리(standard library)에 실제로 등장하는 {anchorName HonestFunctor}`Functor`, {anchorName Applicative}`Applicative`, {anchorName Monad}`Monad`의 완전하고 정직한 정의(complete, honest definition)를 설명한다.
이해를 돕기 위해 어떤 세부 사항(detail)도 생략하지 않는다.

# Functor
%%%
tag := "complete-functor-definition"
%%%


{anchorName Applicative}`Functor` 클래스의 완전한 정의는 우주 다형성(universe polymorphism)과 기본 메서드 구현(default method implementation)을 사용한다.

```anchor HonestFunctor
class Functor (f : Type u → Type v) : Type (max (u+1) v) where
  map : {α β : Type u} → (α → β) → f α → f β
  mapConst : {α β : Type u} → α → f β → f α :=
    Function.comp map (Function.const _)
```
이 정의에서 {anchorName HonestFunctor}`Function.comp`는 함수 합성(function composition)이며, 보통 연산자 {lit}`∘`로 쓴다.
{anchorName HonestFunctor}`Function.const`는 _상수 함수(constant function)_ 로, 두 개의 인수를 받지만 두 번째 인수는 무시하는 함수다.
이 함수에 인수를 하나만 적용하면 언제나 같은 값을 반환하는 함수가 되는데, API가 함수를 요구하지만 프로그램은 인수마다 다른 결과를 계산할 필요가 없을 때 유용하다.
{anchorName HonestFunctor}`Function.const`의 단순한 버전은 다음처럼 쓸 수 있다.

```anchor simpleConst
def simpleConst  (x : α) (_ : β) : α := x
```
이를 한 개의 인수와 함께 {anchorTerm extras}`List.map`의 함수 인수로 사용하면 그 유용성이 드러난다.
```anchor mapConst
#eval [1, 2, 3].map (simpleConst "same")
```
```anchorInfo mapConst
["same", "same", "same"]
```
실제 함수의 시그니처(signature)는 다음과 같다.
```anchorInfo FunctionConstType
Function.const.{u, v} {α : Sort u} (β : Sort v) (a : α) : β → α
```
여기서 타입 인수(type argument) {anchorName HonestFunctor}`β`는 명시적 인수(explicit argument)이므로, {anchorName HonestFunctor}`mapConst`의 기본 정의는 {anchorTerm HonestFunctor}`_` 인수를 제공해 Lean에게 타입 검사가 통과하도록 {anchorName HonestFunctor}`Function.const`에 전달할 유일한 타입을 찾으라고 지시한다.
{anchorTerm unfoldCompConst}`Function.comp map (Function.const _)`는 {anchorTerm unfoldCompConst}`fun (x : α) (y : f β) => map (fun _ => x) y`와 동치다.

{anchorName HonestFunctor}`Functor` 타입 클래스는 {anchorTerm HonestFunctor}`u+1`과 {anchorTerm HonestFunctor}`v` 중 더 큰 쪽의 우주(universe)에 속한다.
여기서 {anchorTerm HonestFunctor}`u`는 {anchorName HonestFunctor}`f`가 인수로 받는 우주의 수준(level)이고, {anchorTerm HonestFunctor}`v`는 {anchorName HonestFunctor}`f`가 반환하는 우주다.
{anchorName HonestFunctor}`Functor` 타입 클래스를 구현하는 구조체(structure)가 왜 {anchorTerm HonestFunctor}`u`보다 더 큰 우주에 있어야 하는지 보려면, 클래스의 단순화된 정의(simplified definition)부터 시작하자.

```anchor FunctorSimplified
class Functor (f : Type u → Type v) : Type (max (u+1) v) where
  map : {α β : Type u} → (α → β) → f α → f β
```
이 타입 클래스의 구조체 타입은 다음 귀납적 타입(inductive type)과 동등하다.

```anchor FunctorDatatype
inductive Functor (f : Type u → Type v) : Type (max (u+1) v) where
  | mk : ({α β : Type u} → (α → β) → f α → f β) → Functor f
```
{anchorName FunctorDatatype}`mk`에 인수로 전달되는 {lit}`map` 메서드 구현은 {anchorTerm FunctorDatatype}`Type u`에 있는 두 타입을 인수로 받는 함수를 포함한다.
즉, 그 함수 자체의 타입은 {lit}`Type (u+1)`에 있으므로, {anchorName FunctorDatatype}`Functor` 역시 최소한 {anchorTerm FunctorDatatype}`u+1` 수준에 있어야 한다.
마찬가지로, 함수의 다른 인수들은 {anchorName FunctorDatatype}`f`를 적용해 만든 타입을 가지므로, 최소한 {anchorTerm FunctorDatatype}`v` 수준에도 있어야 한다.
이 절에 나오는 모든 타입 클래스는 이 성질을 공유한다.

# Applicative
%%%
tag := "complete-applicative-definition"
%%%

{anchorName Applicative}`Applicative` 타입 클래스는 실제로는 관련 메서드(method) 일부를 각각 담는 더 작은 클래스들의 집합으로 이루어져 있다.
가장 먼저 나오는 것은 {anchorName Applicative}`Pure`와 {anchorName Applicative}`Seq`인데, 각각 {anchorName Applicative}`pure`와 {anchorName Seq}`seq`를 담고 있다.

```anchor Pure
class Pure (f : Type u → Type v) : Type (max (u+1) v) where
  pure {α : Type u} : α → f α
```

```anchor Seq
class Seq (f : Type u → Type v) : Type (max (u+1) v) where
  seq : {α β : Type u} → f (α → β) → (Unit → f α) → f β
```

이들 외에도, {anchorName Applicative}`Applicative`는 {anchorName SeqRight}`SeqRight`와 그에 대응하는 {anchorName SeqLeft}`SeqLeft` 클래스에도 의존한다.

```anchor SeqRight
class SeqRight (f : Type u → Type v) : Type (max (u+1) v) where
  seqRight : {α β : Type u} → f α → (Unit → f β) → f β
```

```anchor SeqLeft
class SeqLeft (f : Type u → Type v) : Type (max (u+1) v) where
  seqLeft : {α β : Type u} → f α → (Unit → f β) → f α
```

{ref "alternative"}[대안과 검증에 관한 절]에서 소개한 {anchorName SeqRight}`seqRight` 함수는 효과(effect)의 관점에서 이해하는 것이 가장 쉽다.
{anchorTerm seqRightSugar (module := Examples.FunctorApplicativeMonad)}`E1 *> E2`는 {anchorTerm seqRightSugar (module := Examples.FunctorApplicativeMonad)}`SeqRight.seqRight E1 (fun () => E2)`로 디설거(desugar)되는데, 이는 먼저 {anchorName seqRightSugar (module:=Examples.FunctorApplicativeMonad)}`E1`을 실행하고, 그다음 {anchorName seqRightSugar (module:=Examples.FunctorApplicativeMonad)}`E2`를 실행하되, 결과(result)로는 {anchorName seqRightSugar (module:=Examples.FunctorApplicativeMonad)}`E2`의 결과만 남기는 것으로 이해할 수 있다.
{anchorName seqRightSugar (module:=Examples.FunctorApplicativeMonad)}`E1`의 효과는 {anchorName seqRightSugar (module:=Examples.FunctorApplicativeMonad)}`E2`가 실행되지 않게 만들거나, 여러 번 실행되게 만들 수도 있다.
실제로 {anchorName SeqRight}`f`가 {anchorName Monad}`Monad` 인스턴스를 가진다면, {anchorTerm seqRightSugar (module:=Examples.FunctorApplicativeMonad)}`E1 *> E2`는 {lit}`do let _ ← E1; E2`와 동치지만, {anchorName SeqRight}`seqRight`는 모나드가 아닌 {anchorName Validate (module:=Examples.FunctorApplicativeMonad)}`Validate` 같은 타입에도 사용할 수 있다.

그와 짝을 이루는 {anchorName SeqLeft}`seqLeft`는 매우 비슷하지만, 왼쪽 식(leftmost expression)의 값이 반환된다는 점이 다르다.
{anchorTerm seqLeftSugar}`E1 <* E2`는 {anchorTerm seqLeftSugar}`SeqLeft.seqLeft E1 (fun () => E2)`로 디설거된다.
{anchorTerm seqLeftType}`SeqLeft.seqLeft`의 타입은 {anchorTerm seqLeftType}`f α → (Unit → f β) → f α`인데, 반환 타입이 {anchorTerm SeqLeft}`f α`라는 점만 제외하면 {anchorName SeqRight}`seqRight`와 동일하다.
{anchorTerm seqLeftSugar}`E1 <* E2`는 먼저 {anchorName seqLeftSugar}`E1`을 실행하고, 그다음 {anchorName seqLeftSugar}`E2`를 실행한 뒤, {anchorName seqLeftSugar}`E1`의 원래 결과를 반환하는 프로그램으로 이해할 수 있다.
{anchorName SeqLeft}`f`가 {anchorName Monad}`Monad` 인스턴스를 가진다면, {anchorTerm seqLeftSugar}`E1 <* E2`는 {lit}`do let x ← E1; _ ← E2; pure x`와 동치다.
일반적으로 {anchorName SeqLeft}`seqLeft`는 값(value) 자체를 바꾸지 않고도 검증(validation)이나 파서(parser) 같은 작업 흐름(workflow)에서 어떤 값에 대한 추가 조건(extra condition)을 명시하는 데 유용하다.

{anchorName Applicative}`Applicative`의 정의는 {anchorName Applicative}`Functor`와 함께 이 모든 클래스를 확장한다.

```anchor Applicative
class Applicative (f : Type u → Type v)
    extends Functor f, Pure f, Seq f, SeqLeft f, SeqRight f where
  map      := fun x y => Seq.seq (pure x) fun _ => y
  seqLeft  := fun a b => Seq.seq (Functor.map (Function.const _) a) b
  seqRight := fun a b => Seq.seq (Functor.map (Function.const _ id) a) b
```
{anchorName Applicative}`Applicative`의 완전한 정의는 {anchorName Applicative}`pure`와 {anchorName Seq}`seq`의 정의만 요구한다.
이는 {anchorName Applicative}`Functor`, {anchorName SeqLeft}`SeqLeft`, {anchorName SeqRight}`SeqRight`의 모든 메서드에 대해 기본 정의가 제공되기 때문이다.
{anchorName HonestFunctor}`Functor`의 {anchorName HonestFunctor}`mapConst` 메서드는 {anchorName Applicative}`Functor.map`을 이용한 자기 자신의 기본 구현을 가진다.
이 기본 구현들은 동작 측면에서 동등하지만 더 효율적인 새 함수(function)가 있을 때만 덮어써야 한다.
기본 구현은 자동 생성되는 코드일 뿐 아니라 정당성(correctness)의 명세(specification)로도 보아야 한다.

{anchorName SeqLeft}`seqLeft`의 기본 구현은 매우 간결하다.
여기서 몇몇 이름(name)을 문법 설탕이나 실제 정의로 바꾸면 또 다른 관점을 얻을 수 있다.
즉,
```anchorTerm unfoldMapConstSeqLeft
Seq.seq (Functor.map (Function.const _) a) b
```
는 다음이 된다.
```anchorTerm unfoldMapConstSeqLeft
fun a b => Seq.seq ((fun x _ => x) <$> a) b
```
{anchorTerm unfoldMapConstSeqLeft}`(fun x _ => x) <$> a`는 어떻게 이해해야 할까?
여기서 {anchorName unfoldMapConstSeqLeft}`a`의 타입은 {anchorTerm unfoldMapConstSeqLeft}`f α`이며, {anchorName unfoldMapConstSeqLeft}`f`는 함자다.
{anchorName unfoldMapConstSeqLeft}`f`가 {anchorName extras}`List`라면, {anchorTerm mapConstList}`(fun x _ => x) <$> [1, 2, 3]`는 {anchorTerm mapConstList}`[fun _ => 1, fun _ => 2, fun _ => 3]`로 평가된다.
{anchorName unfoldMapConstSeqLeft}`f`가 {anchorName mapConstOption}`Option`이라면, {anchorTerm mapConstOption}`(fun x _ => x) <$> some "hello"`는 {anchorTerm mapConstOption}`some (fun _ => "hello")`로 평가된다.
각 경우마다 함자 안의 값들은 자신의 인수를 무시하고 원래 값을 반환하는 함수로 대체된다.
이를 {anchorName Seq}`seq`와 결합하면, {anchorName Seq}`seq`의 두 번째 인수에서 오는 값들은 버려진다.

{anchorName SeqRight}`seqRight`의 기본 구현도 매우 비슷하지만, {anchorName FunctionConstType}`Function.const`에 추가 인수인 {anchorName Applicative}`id`가 들어간다는 점이 다르다.
이 정의도 표준 문법 설탕을 먼저 도입하고 이름 몇 개를 그 정의로 바꿔 보면 비슷하게 이해할 수 있다.
```anchorEvalSteps unfoldMapConstSeqRight
fun a b => Seq.seq (Functor.map (Function.const _ id) a) b
===>
fun a b => Seq.seq ((fun _ => id) <$> a) b
===>
fun a b => Seq.seq ((fun _ => fun x => x) <$> a) b
===>
fun a b => Seq.seq ((fun _ x => x) <$> a) b
```
{anchorTerm unfoldMapConstSeqRight}`(fun _ x => x) <$> a`는 어떻게 이해해야 할까?
다시 말해 예제가 유용하다.
{anchorTerm mapConstIdList}`fun _ x => x) <$> [1, 2, 3]`는 {anchorTerm mapConstIdList}`[fun x => x, fun x => x, fun x => x]`와 동치이고, {anchorTerm mapConstIdOption}`(fun _ x => x) <$> some "hello"`는 {anchorTerm mapConstIdOption}`some (fun x => x)`와 동치다.
즉, {anchorTerm unfoldMapConstSeqRight}`(fun _ x => x) <$> a`는 {anchorName unfoldMapConstSeqRight}`a`의 전체 형태(shape)는 보존하지만, 각 값은 항등 함수(identity function)로 바꿔 놓는다.
효과의 관점에서 보면 {anchorName unfoldMapConstSeqRight}`a`의 부수 효과(side effect)는 일어나지만, 이것을 {anchorName Seq}`seq`와 함께 사용할 때 값들은 버려진다.

# Monad
%%%
tag := "complete-monad-definition"
%%%

{anchorName Applicative}`Applicative`의 구성 연산(constituent operation)이 각자의 타입 클래스로 나뉘어 있듯이, {anchorName Bind}`Bind`도 자기 자신의 클래스를 가진다.

```anchor Bind
class Bind (m : Type u → Type v) where
  bind : {α β : Type u} → m α → (α → m β) → m β
```
{anchorName Monad}`Monad`는 {anchorName Bind}`Bind`를 더한 형태로 {anchorName Applicative}`Applicative`를 확장한다.

```anchor Monad
class Monad (m : Type u → Type v) : Type (max (u+1) v)
    extends Applicative m, Bind m where
  map      f x := bind x (Function.comp pure f)
  seq      f x := bind f fun y => Functor.map y (x ())
  seqLeft  x y := bind x fun a => bind (y ()) (fun _ => pure a)
  seqRight x y := bind x fun _ => y ()
```
상속된 메서드와 기본 메서드를 전체 계층(hierarchy)을 따라 추적해 보면, {anchorName Monad}`Monad` 인스턴스는 실제로 {anchorName Bind}`bind`와 {anchorName Pure}`pure`의 구현만 요구한다.
다르게 말하면, {anchorName Monad}`Monad` 인스턴스는 자동으로 {anchorName Seq}`seq`, {anchorName SeqLeft}`seqLeft`, {anchorName SeqRight}`seqRight`, {anchorName HonestFunctor}`map`, {anchorName HonestFunctor}`mapConst` 구현도 함께 얻게 된다.
API 경계(API boundary)의 관점에서 보면, {anchorName Monad}`Monad` 인스턴스를 가진 모든 타입은 {anchorName Bind}`Bind`, {anchorName Pure}`Pure`, {anchorName Seq}`Seq`, {anchorName Applicative}`Functor`, {anchorName SeqLeft}`SeqLeft`, {anchorName SeqRight}`SeqRight` 인스턴스도 얻는다.


# 연습문제(exercise)
%%%
tag := "complete-functor-applicative-monad-exercises"
%%%

 1. {anchorName Monad}`Monad` 안에 있는 {anchorName HonestFunctor}`map`, {anchorName Seq}`seq`, {anchorName SeqLeft}`seqLeft`, {anchorName SeqRight}`seqRight`의 기본 구현을, {anchorName mapConstOption}`Option`과 {anchorName ApplicativeExcept (module:=Examples.FunctorApplicativeMonad)}`Except` 같은 예제를 통해 이해하라. 다시 말해, {anchorName Bind}`bind`와 {anchorName Pure}`pure`의 정의를 기본 구현에 대입(substitute)하고 단순화하여, 손으로 직접 썼을 법한 {anchorName HonestFunctor}`map`, {anchorName Seq}`seq`, {anchorName SeqLeft}`seqLeft`, {anchorName SeqRight}`seqRight` 버전을 되찾아 보라.
 2. 종이나 텍스트 파일(text file)에, {anchorName HonestFunctor}`map`과 {anchorName Seq}`seq`의 기본 구현이 {anchorName Applicative}`Functor` 및 {anchorName Applicative}`Applicative`의 계약을 만족한다는 것을 스스로 증명해 보라. 이 논증에서는 {anchorName Monad}`Monad` 계약의 규칙과 일반적인 식 평가(expression evaluation)를 사용해도 된다.
