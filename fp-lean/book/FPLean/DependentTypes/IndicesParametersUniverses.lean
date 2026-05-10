import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.DependentTypes.IndicesParameters"

#doc (Manual) "인덱스(indices), 매개변수(parameters), 그리고 유니버스 수준(universe levels)" =>
%%%
tag := "indices-parameters-universe-levels"
%%%

귀납 타입(inductive type)의 인덱스(index)와 매개변수(parameter)의 구분은, 단순히 생성자(constructor)마다 값이 달라질 수도 있고 달라지지 않을 수도 있는 인수(argument)를 설명하는 방식에 그치지 않는다.
귀납 타입의 어떤 인수가 매개변수인지 인덱스인지에 따라, 그 인수와 유니버스 수준(universe level) 사이의 관계를 결정할 때도 차이가 생긴다.
특히 귀납 타입은 매개변수와는 같은 유니버스 수준에 있을 수 있지만, 인덱스들보다 더 큰 유니버스에 있어야 한다.
이 제한은 Lean이 프로그래밍 언어(programming language)이면서 동시에 정리 증명기(theorem prover)로도 사용될 수 있게 하려면 필요하다.
그렇지 않으면 Lean의 논리(logic)는 비일관적(inconsistent)이 된다.
오류 메시지(error message)를 직접 실험해 보는 것은 이러한 규칙과, 더 나아가 어떤 인수가 매개변수인지 인덱스인지를 판정하는 정확한 규칙을 설명하는 좋은 방법이다.

일반적으로 귀납 타입의 정의는 콜론 앞에 매개변수를, 콜론 뒤에 인덱스를 둔다.
매개변수는 함수 인수처럼 이름을 갖지만, 인덱스는 그 타입만 기술된다.
이는 {anchorName Vect (module := Examples.DependentTypes)}`Vect`의 정의에서 볼 수 있다.

```anchor Vect (module := Examples.DependentTypes)
inductive Vect (α : Type u) : Nat → Type u where
   | nil : Vect α 0
   | cons : α → Vect α n → Vect α (n + 1)
```
이 정의에서 {anchorName Vect (module:=Examples.DependentTypes)}`α`는 매개변수이고 {anchorName Vect (module:=Examples.DependentTypes)}`Nat`은 인덱스다.
매개변수는 정의 전체에서 참조될 수 있지만(예를 들어 {anchorName consNotLengthN (module:=Examples.DependentTypes)}`Vect.cons`는 첫 번째 인수의 타입으로 {anchorName Vect (module:=Examples.DependentTypes)}`α`를 사용한다), 언제나 일관되게 사용되어야 한다.
인덱스는 바뀌는 것이 기대되므로, 데이터형(datatype) 정의의 맨 위에서 인수로 주어지는 대신 각 생성자에서 개별 값이 지정된다.

매개변수를 가지는 매우 단순한 데이터형으로는 {anchorName WithParameter}`WithParameter`가 있다.

```anchor WithParameter
inductive WithParameter (α : Type u) : Type u where
  | test : α → WithParameter α
```
유니버스 수준 {anchorTerm WithParameter}`u`는 매개변수와 귀납 타입 자체에 모두 사용할 수 있다.
이는 매개변수가 데이터형의 유니버스 수준을 올리지 않음을 보여 준다.
마찬가지로 매개변수가 여러 개인 경우에는, 귀납 타입이 그중 더 큰 유니버스 수준을 받는다.

```anchor WithTwoParameters
inductive WithTwoParameters (α : Type u) (β : Type v) : Type (max u v) where
  | test : α → β → WithTwoParameters α β
```
매개변수는 데이터형의 유니버스 수준을 올리지 않으므로, 다루기가 더 편리할 수 있다.
Lean은 인덱스처럼(즉 콜론 뒤에) 적혀 있지만 실제 사용 방식은 매개변수와 같은 인수를 찾아, 그것을 매개변수로 바꾸려고 시도한다.
다음 두 귀납 데이터형은 모두 매개변수를 콜론 뒤에 적고 있다.

```anchor WithParameterAfterColon
inductive WithParameterAfterColon : Type u → Type u where
  | test : α → WithParameterAfterColon α
```

```anchor WithParameterAfterColon2
inductive WithParameterAfterColon2 : Type u → Type u where
  | test1 : α → WithParameterAfterColon2 α
  | test2 : WithParameterAfterColon2 α
```

데이터형 선언의 첫머리에서 매개변수 이름을 직접 주지 않았다면, 각 생성자에서 서로 다른 이름을 사용해도 된다. 단, 사용 방식은 일관되어야 한다.
다음 선언은 허용된다.

```anchor WithParameterAfterColonDifferentNames
inductive WithParameterAfterColonDifferentNames : Type u → Type u where
  | test1 : α → WithParameterAfterColonDifferentNames α
  | test2 : β → WithParameterAfterColonDifferentNames β
```
하지만 이런 유연성은 매개변수 이름을 명시적으로 선언한 데이터형에는 적용되지 않는다.
```anchor WithParameterBeforeColonDifferentNames
inductive WithParameterBeforeColonDifferentNames (α : Type u) : Type u where
  | test1 : α → WithParameterBeforeColonDifferentNames α
  | test2 : β → WithParameterBeforeColonDifferentNames β
```
```anchorError WithParameterBeforeColonDifferentNames
Mismatched inductive type parameter in
  WithParameterBeforeColonDifferentNames β
The provided argument
  β
is not definitionally equal to the expected parameter
  α

참고(Note): 매개변수 `α`의 값은 귀납 선언(inductive declaration) 전체에서 고정되어야 합니다. 이 값이 달라져야 한다면 이 매개변수를 인덱스(index)로 만드는 것을 고려하세요.
```
마찬가지로 인덱스를 매개변수처럼 이름 붙여 놓고 바꾸려 하면 오류가 난다.
```anchor WithNamedIndex
inductive WithNamedIndex (α : Type u) : Type (u + 1) where
  | test1 : WithNamedIndex α
  | test2 : WithNamedIndex α → WithNamedIndex α → WithNamedIndex (α × α)
```
```anchorError WithNamedIndex
Mismatched inductive type parameter in
  WithNamedIndex (α × α)
The provided argument
  α × α
is not definitionally equal to the expected parameter
  α

참고(Note): 매개변수 `α`의 값은 귀납 선언(inductive declaration) 전체에서 고정되어야 합니다. 이 값이 달라져야 한다면 이 매개변수를 인덱스(index)로 만드는 것을 고려하세요.
```

적절한 유니버스 수준을 사용하고 인덱스를 콜론 뒤에 두면, 허용 가능한 선언을 얻을 수 있다.

```anchor WithIndex
inductive WithIndex : Type u → Type (u + 1) where
  | test1 : WithIndex α
  | test2 : WithIndex α → WithIndex α → WithIndex (α × α)
```

Lean이 때때로 귀납 타입 선언에서 콜론 뒤에 있는 인수가 모든 생성자에서 일관되게 사용되면 그것이 매개변수라고 판별할 수 있더라도, 여전히 모든 매개변수는 모든 인덱스보다 앞에 와야 한다.
인덱스 뒤에 매개변수를 두려고 하면, 그 인수는 인덱스 자체로 간주되고, 그러면 데이터형의 유니버스 수준이 증가해야 한다.
```anchor ParamAfterIndex
inductive ParamAfterIndex : Nat → Type u → Type u where
  | test1 : ParamAfterIndex 0 γ
  | test2 : ParamAfterIndex n γ → ParamAfterIndex k γ → ParamAfterIndex (n + k) γ
```
```anchorError ParamAfterIndex
생성자 `ParamAfterIndex.test1`의 우주 수준(universe level)이 잘못되었습니다: 매개변수 `γ`의 타입은 다음과 같습니다
  Type u
다음 우주 수준(universe level)에서
  u+2
이는 귀납형(inductive type)의 결과 우주 수준보다 작거나 같지 않습니다
  u+1
```

매개변수는 꼭 타입일 필요는 없다.
다음 예시는 {anchorName NatParamFour}`Nat` 같은 보통의 데이터형도 매개변수로 쓸 수 있음을 보여 준다.
```anchor NatParamFour
inductive NatParam (n : Nat) : Nat → Type u where
  | five : NatParam 4 5
```
```anchorError NatParamFour
Mismatched inductive type parameter in
  NatParam 4 5
The provided argument
  4
is not definitionally equal to the expected parameter
  n

참고(Note): 매개변수 `n`의 값은 귀납 선언(inductive declaration) 전체에서 고정되어야 합니다. 이 값이 달라져야 한다면 이 매개변수를 인덱스(index)로 만드는 것을 고려하세요.
```
제안된 대로 {anchorName NatParam}`n`을 사용하면 선언이 허용된다.

```anchor NatParam
inductive NatParam (n : Nat) : Nat → Type u where
  | five : NatParam n 5
```

그렇다면 이 실험들에서 무엇을 결론 내릴 수 있을까?
매개변수와 인덱스의 규칙은 다음과 같다.
 1. 매개변수는 각 생성자의 타입에서 동일하게 사용되어야 한다.
 2. 모든 매개변수는 모든 인덱스보다 앞에 와야 한다.
 3. 정의되는 데이터형의 유니버스 수준은 가장 큰 매개변수만큼은 되어야 하며, 가장 큰 인덱스보다는 반드시 더 커야 한다.
 4. 콜론 앞에 이름과 함께 적힌 인수는 항상 매개변수이고, 콜론 뒤의 인수는 보통 인덱스다. 다만 콜론 뒤의 인수라도 모든 생성자에서 일관되게 사용되고 어떤 인덱스 뒤에 오지 않는다면, Lean이 그것을 매개변수로 판정할 수 있다.

확신이 서지 않을 때는 Lean 명령 {kw}`#print`를 사용해 데이터형의 인수 중 몇 개가 매개변수인지 확인할 수 있다.
예를 들어 {anchorTerm printVect}`Vect`에 대해 실행하면 매개변수의 개수가 1이라고 알려 준다.
```anchor printVect
#print Vect
```
```anchorInfo printVect
inductive Vect.{u} : Type u → Nat → Type u
number of parameters: 1
constructors:
Vect.nil : {α : Type u} → Vect α 0
Vect.cons : {α : Type u} → {n : Nat} → α → Vect α n → Vect α (n + 1)
```

데이터형의 인수 순서를 정할 때는 어떤 인수가 매개변수여야 하고 어떤 인수가 인덱스여야 하는지를 숙고할 가치가 있다.
가능한 한 많은 인수를 매개변수로 두면 유니버스 수준을 통제하기 쉬워지고, 그 결과 복잡한 프로그램도 타입 검사가 더 수월해질 수 있다.
이를 가능하게 하는 한 가지 방법은, 인수 목록에서 모든 매개변수가 모든 인덱스보다 앞에 오도록 만드는 것이다.

또한 Lean은 콜론 뒤의 인수도 사용 방식에 따라 매개변수라고 판별할 수 있지만, 그래도 매개변수는 명시적인 이름과 함께 적어 두는 편이 좋다.
이렇게 하면 독자에게 의도가 분명해지고, 생성자들 사이에서 그 인수가 실수로 불일관하게 사용되었을 때 Lean이 오류를 보고하게 된다.
