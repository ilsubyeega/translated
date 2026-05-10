import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.ProgramsProofs.Arrays"

#doc (Manual) "배열(Arrays)과 종료성(Termination)" =>
%%%
tag := "array-termination"
%%%

효율적인 코드를 작성하려면 적절한 자료 구조(data structure)를 고르는 일이 중요하다.
연결 리스트(linked list)도 나름의 자리가 있다. 어떤 응용에서는 리스트의 꼬리(tail)를 공유할 수 있다는 점이 매우 중요하기 때문이다.
하지만 길이가 가변적인 순차 데이터 모음(variable-length sequential collection of data)을 다루는 대부분의 경우에는 배열(array)이 더 적합하다. 배열은 메모리 오버헤드(memory overhead)가 더 적고 지역성(locality)도 더 좋기 때문이다.

하지만 배열은 리스트와 비교했을 때 두 가지 단점이 있다.
 1. 배열은 패턴 매칭(pattern matching)이 아니라 인덱싱(indexing)으로 접근하므로, 안전성(safety)을 유지하기 위해 {ref "props-proofs-indexing"}[증명 의무(proof obligation)]가 생긴다.
 2. 배열 전체를 왼쪽에서 오른쪽으로 처리하는 루프(loop)는 꼬리 재귀 함수(tail-recursive function)지만, 호출마다 감소하는 인수를 갖고 있지 않다.

배열을 효과적으로 사용하려면 배열 인덱스(array index)가 범위 안(in bounds)에 있음을 Lean에 어떻게 증명하는지, 그리고 배열 크기에 가까워지는 인덱스가 프로그램의 종료(termination)도 보장한다는 사실을 어떻게 증명하는지 알아야 한다.
이 두 가지는 모두 명제적 동등성(propositional equality)이 아니라 부등식 명제(inequality proposition)로 표현된다.

# 부등식(Inequality)
%%%
tag := "inequality"
%%%

타입마다 순서(order)에 대한 개념이 다를 수 있으므로, 부등식은 {anchorName ordSugarClasses (module := Examples.Classes)}`LE`와 {anchorName ordSugarClasses (module := Examples.Classes)}`LT`라는 두 타입 클래스(type class)가 담당한다.
{ref "equality-and-ordering"}[표준 타입 클래스(standard type classes)] 절의 표는 이 클래스들이 문법(syntax)과 어떤 관련을 가지는지 설명한다.

:::table +header
*
  * 식(Expression)
  * 디슈거링(Desugaring)
  * 클래스 이름(Class Name)

*
  * {anchorTerm ltDesugar (module := Examples.Classes)}`x < y`
  * {anchorTerm ltDesugar (module := Examples.Classes)}`LT.lt x y`
  * {anchorName ordSugarClasses (module := Examples.Classes)}`LT`

*
  * {anchorTerm leDesugar (module := Examples.Classes)}`x ≤ y`
  * {anchorTerm leDesugar (module := Examples.Classes)}`LE.le x y`
  * {anchorName ordSugarClasses (module := Examples.Classes)}`LE`

*
  * {anchorTerm gtDesugar (module := Examples.Classes)}`x > y`
  * {anchorTerm gtDesugar (module := Examples.Classes)}`LT.lt y x`
  * {anchorName ordSugarClasses (module := Examples.Classes)}`LT`

*
  * {anchorTerm geDesugar (module := Examples.Classes)}`x ≥ y`
  * {anchorTerm geDesugar (module := Examples.Classes)}`LE.le y x`
  * {anchorName ordSugarClasses (module := Examples.Classes)}`LE`

:::

즉, 타입은 {anchorTerm ltDesugar (module:=Examples.Classes)}`<`와 {anchorTerm leDesugar (module:=Examples.Classes)}`≤` 연산자의 의미를 직접 정의할 수 있고, {anchorTerm gtDesugar (module:=Examples.Classes)}`>`와 {anchorTerm geDesugar (module:=Examples.Classes)}`≥`의 의미는 각각 {anchorTerm ltDesugar (module:=Examples.Classes)}`<`, {anchorTerm leDesugar (module:=Examples.Classes)}`≤`로부터 파생된다.
{anchorName ordSugarClasses (module := Examples.Classes)}`LT`와 {anchorName ordSugarClasses (module := Examples.Classes)}`LE` 클래스의 메서드는 {anchorName CoeBoolProp (module:=Examples.Classes)}`Bool`이 아니라 명제(proposition)를 반환한다.

```anchor less
class LE (α : Type u) where
  le : α → α → Prop

class LT (α : Type u) where
  lt : α → α → Prop
```

{anchorName LENat}`Nat`에 대한 {anchorName LENat}`LE` 인스턴스(instance)는 {anchorName LENat}`Nat.le`에 위임한다.

```anchor LENat
instance : LE Nat where
  le := Nat.le
```
{anchorName LENat}`Nat.le`를 정의하려면 아직 소개하지 않은 Lean의 기능이 필요하다. 바로 귀납적으로 정의된 관계(inductively-defined relation)다.

## 귀납적으로 정의된 명제, 술어, 관계
%%%
tag := "inductive-props"
%%%

{anchorName LENat}`Nat.le`는 _귀납적으로 정의된 관계(inductively-defined relation)_ 다.
{kw}`inductive`가 새로운 자료형(datatype)을 만드는 데 쓰일 수 있듯이, 새로운 명제를 만드는 데도 쓰일 수 있다.
명제가 인수를 하나 받으면, 가능한 모든 인수에 대해 참인 것은 아니지만 일부 인수에 대해서는 참일 수 있는 _술어(predicate)_ 라고 부른다.
인수를 여러 개 받는 명제는 _관계(relation)_ 라고 한다.

귀납적으로 정의된 명제의 각 생성자(constructor)는 그 명제를 증명하는 한 가지 방법이다.
다시 말해, 명제 선언 자체가 그 명제가 참이라는 증거(evidence)가 어떤 형태를 가질 수 있는지 기술한다.
인수를 받지 않고 생성자가 하나뿐인 명제는 증명하기가 꽤 쉬울 수 있다.

```anchor EasyToProve
inductive EasyToProve : Prop where
  | heresTheProof : EasyToProve
```
이 명제의 증명은 그 생성자를 사용하는 것이다.

```anchor fairlyEasy
theorem fairlyEasy : EasyToProve := by
  constructor
```
사실 항상 쉽게 증명되어야 하는 명제 {anchorName True}`True`도 {anchorName EasyToProve}`EasyToProve`와 똑같은 방식으로 정의된다.

```anchor True
inductive True : Prop where
  | intro : True
```

인수를 받지 않는 귀납적 명제는 귀납적 자료형에 비하면 그리 흥미롭지 않다.
데이터(data)는 그 자체로 흥미롭기 때문이다. 자연수 {anchorTerm IsThree}`3`은 {lit}`35`와 다르고, 피자 3판을 주문한 사람은 30분 뒤에 35판이 문 앞에 도착하면 분명 화를 낼 것이다.
명제의 생성자는 그 명제가 참이 될 수 있는 방식을 설명하지만, 일단 명제가 증명되고 나면 그 밑바탕에 어떤 생성자가 사용되었는지를 알 필요는 없다.
그래서 {anchorTerm IsThree}`Prop` 세계(universe)에서 흥미로운 귀납적 타입 대부분은 인수를 받는다.

:::paragraph
귀납적으로 정의된 술어 {anchorName IsThree}`IsThree`는 자신의 인수가 3이라는 사실을 말한다.

```anchor IsThree
inductive IsThree : Nat → Prop where
  | isThree : IsThree 3
```
여기서 쓰인 메커니즘은 {ref "column-pointers"}[{moduleName (module := Examples.DependentTypes.DB)}`HasCol` 같은 인덱스된 패밀리(indexed family)]와 똑같다. 다만 결과 타입이 사용할 데이터가 아니라, 증명할 수 있는 명제라는 점만 다르다.
:::

이 술어를 사용하면 3이 действительно 3이라는 사실을 증명할 수 있다.

```anchor threeIsThree
theorem three_is_three : IsThree 3 := by
  constructor
```
마찬가지로 {anchorName IsFive}`IsFive`는 자기 인수가 {anchorTerm IsFive}`5`라는 사실을 말하는 술어다.

```anchor IsFive
inductive IsFive : Nat → Prop where
  | isFive : IsFive 5
```

어떤 수가 3이라면, 그 수에 2를 더한 결과는 5여야 한다.
이를 정리 문장으로 표현하면 다음과 같다.
```anchor threePlusTwoFive0
theorem three_plus_two_five : IsThree n → IsFive (n + 2) := by
  skip
```
그러면 목표는 함수 타입(function type)을 갖는다.
```anchorError threePlusTwoFive0
해결되지 않은 목표(unsolved goals)
n : Nat
⊢ IsThree n → IsFive (n + 2)
```
따라서 {anchorTerm threePlusTwoFive1}`intro` 전술을 사용해 인수를 가정(assumption)으로 바꿀 수 있다.
```anchor threePlusTwoFive1
theorem three_plus_two_five : IsThree n → IsFive (n + 2) := by
  intro three
```
```anchorError threePlusTwoFive1
해결되지 않은 목표(unsolved goals)
n : Nat
three : IsThree n
⊢ IsFive (n + 2)
```
{anchorName threePlusTwoFive1a}`n`이 3이라는 가정을 갖고 있으므로, {anchorName threePlusTwoFive1a}`IsFive`의 생성자를 사용해 증명을 끝낼 수 있을 것처럼 보인다.
```anchor threePlusTwoFive1a
theorem three_plus_two_five : IsThree n → IsFive (n + 2) := by
  intro three
  constructor
```
하지만 이렇게 하면 오류가 난다.
```anchorError threePlusTwoFive1a
전술(tactic) `constructor`가 실패했습니다: 적용 가능한 생성자(constructor)를 찾지 못했습니다

n : Nat
three : IsThree n
⊢ IsFive (n + 2)
```
이 오류는 {anchorTerm threePlusTwoFive2}`n + 2`가 정의상 {anchorTerm IsFive}`5`와 같지 않기 때문에 발생한다.
보통의 함수 정의에서는 가정 {anchorName threePlusTwoFive2}`three`에 대한 의존적 패턴 매칭(dependent pattern matching)을 사용해 {anchorName threePlusTwoFive2}`n`을 {anchorTerm threeIsThree}`3`으로 정제(refine)할 수 있다.
전술 세계에서 의존적 패턴 매칭에 해당하는 것은 {anchorTerm threePlusTwoFive2}`cases`이며, 구문은 {kw}`induction`과 비슷하다.
```anchor threePlusTwoFive2
theorem three_plus_two_five : IsThree n → IsFive (n + 2) := by
  intro three
  cases three with
  | isThree => skip
```
남은 경우에서 {anchorName threePlusTwoFive2}`n`은 {anchorTerm IsThree}`3`으로 정제되었다.
```anchorError threePlusTwoFive2
해결되지 않은 목표(unsolved goals)
case isThree
⊢ IsFive (3 + 2)
```
{anchorTerm various}`3 + 2`는 정의상 {anchorTerm IsFive}`5`와 같으므로, 이제 생성자를 적용할 수 있다.

```anchor threePlusTwoFive3
theorem three_plus_two_five : IsThree n → IsFive (n + 2) := by
  intro three
  cases three with
  | isThree => constructor
```

표준 거짓 명제 {anchorName various}`False`에는 생성자가 없으므로, 직접적인 증거를 줄 수 없다.
{anchorName various}`False`의 증거를 제공하는 유일한 방법은 어떤 가정 자체가 불가능하다는 것을 이용하는 것이다. 이는 타입 시스템이 도달 불가능하다고 판정한 코드를 표시하기 위해 {kw}`nomatch`를 사용하는 방식과 비슷하다.
{ref "connectives"}[초기 증명 막간]에서 설명했듯이, 부정(negation) {anchorTerm various}`Not A`는 {anchorTerm various}`A → False`의 약식 표현이다.
{anchorTerm various}`Not A`는 {anchorTerm various}`¬A`라고도 쓸 수 있다.

4가 3이라는 것은 성립하지 않는다.
```anchor fourNotThree0
theorem four_is_not_three : ¬ IsThree 4 := by
  skip
```
초기 목표에는 {anchorName fourNotThree1}`Not`가 들어 있다.
```anchorError fourNotThree0
해결되지 않은 목표(unsolved goals)
⊢ ¬IsThree 4
```
실제로 이것이 함수 타입이라는 사실은 {anchorTerm fourNotThree1}`unfold`로 드러낼 수 있다.
```anchor fourNotThree1
theorem four_is_not_three : ¬ IsThree 4 := by
  unfold Not
```
```anchorError fourNotThree1
해결되지 않은 목표(unsolved goals)
⊢ IsThree 4 → False
```
목표가 함수 타입이므로 {anchorTerm fourNotThree2}`intro`를 사용해 인수를 가정으로 바꿀 수 있다.
여기서는 {anchorTerm fourNotThree1}`unfold`를 굳이 유지할 필요가 없다. {anchorTerm fourNotThree2}`intro`가 {anchorName fourNotThree1}`Not`의 정의를 스스로 전개할 수 있기 때문이다.
```anchor fourNotThree2
theorem four_is_not_three : ¬ IsThree 4 := by
  intro h
```
```anchorError fourNotThree2
해결되지 않은 목표(unsolved goals)
h : IsThree 4
⊢ False
```
이 증명에서는 {anchorTerm fourNotThreeDone}`cases` 전술이 즉시 목표를 해결한다.

```anchor fourNotThreeDone
theorem four_is_not_three : ¬ IsThree 4 := by
  intro h
  cases h
```
{anchorTerm otherEx (module:=Examples.DependentTypes)}`Vect String 2`에 대한 패턴 매치에 {anchorName otherEx (module:=Examples.DependentTypes)}`Vect.nil` 경우를 쓸 필요가 없듯이, {anchorTerm fourNotThreeDone}`IsThree 4`에 대한 경우 분석에서도 {anchorName IsThree}`isThree` 경우를 쓸 필요가 없다.

## 자연수의 부등식
%%%
tag := "inequality-of-natural-numbers"
%%%

{anchorName NatLe}`Nat.le`의 정의에는 매개변수(parameter) 하나와 인덱스(index) 하나가 있다.

```anchor NatLe
inductive Nat.le (n : Nat) : Nat → Prop
  | refl : Nat.le n n
  | step : Nat.le n m → Nat.le n (m + 1)
```
매개변수 {anchorName NatLe}`n`은 더 작은 쪽 숫자고, 인덱스는 {anchorName NatLe}`n`보다 크거나 같은 수가 되어야 한다.
두 수가 같을 때는 {anchorName NatLe}`refl` 생성자를 사용하고, 인덱스가 {anchorName NatLe}`n`보다 클 때는 {anchorName NatLe}`step` 생성자를 사용한다.

증거의 관점에서 보면, $`n \leq k`의 증명은 어떤 수 $`d`를 찾아 $`n + d = m`이 되게 하는 일과 같다.
Lean에서는 그 증명이 {anchorName leNames}`Nat.le.refl` 생성자를 중심에 두고, 그 바깥을 $`d`개의 {anchorName leNames}`Nat.le.step` 인스턴스가 감싸는 형태가 된다.
각 {anchorName NatLe}`step` 생성자는 자신의 인덱스 인수에 1을 더하므로, $`d`개의 {anchorName NatLe}`step` 생성자는 더 큰 수에 $`d`를 더한 것과 같다.
예를 들어 4가 7 이하라는 증거는 {anchorName NatLe}`refl` 바깥에 {anchorName NatLe}`step` 세 개를 두른 것이다.

```anchor four_le_seven
theorem four_le_seven : 4 ≤ 7 :=
  open Nat.le in
  step (step (step refl))
```

엄격한 작음(strict less-than) 관계는 왼쪽 수에 1을 더하는 것으로 정의된다.

```anchor NatLt
def Nat.lt (n m : Nat) : Prop :=
  Nat.le (n + 1) m

instance : LT Nat where
  lt := Nat.lt
```
4가 7보다 엄격히 작다는 증거는 {anchorName four_lt_seven}`refl` 바깥에 {anchorName four_lt_seven}`step` 두 개를 둔 것이다.

```anchor four_lt_seven
theorem four_lt_seven : 4 < 7 :=
  open Nat.le in
  step (step refl)
```
이는 {anchorTerm four_lt_seven}`4 < 7`이 {anchorTerm four_lt_seven_alt}`5 ≤ 7`과 동치이기 때문이다.

# 종료성 증명하기
%%%
tag := "proving-termination"
%%%

함수 {anchorName ArrayMap}`Array.map`은 함수를 사용해 배열을 변환하고, 입력 배열의 각 원소에 함수를 적용한 결과를 담은 새 배열을 돌려준다.
이를 꼬리 재귀 함수로 작성할 때는 보통의 패턴대로 출력 배열을 누산기로 전달하는 도우미 함수(helper function)에 위임한다.
누산기는 빈 배열(empty array)로 초기화한다.
이 누산기 전달 도우미 함수는 현재 배열 인덱스를 추적하는 인수도 받으며, 이 값은 {anchorTerm ArrayMap}`0`에서 시작한다.

```anchor ArrayMap
def Array.map (f : α → β) (arr : Array α) : Array β :=
  arrayMapHelper f arr Array.empty 0
```

도우미 함수는 각 반복(iteration)에서 인덱스가 아직 범위 안에 있는지 검사해야 한다.
범위 안이라면 변환된 원소를 누산기 끝에 추가하고 인덱스를 {anchorTerm mapHelperIndexIssue}`1`만큼 증가시킨 상태로 다시 루프를 돌아야 한다.
그렇지 않다면 종료하고 누산기를 돌려주어야 한다.
이 코드를 처음 구현하면 Lean이 배열 인덱스의 유효성을 증명하지 못해 실패한다.
```anchor mapHelperIndexIssue
def arrayMapHelper (f : α → β) (arr : Array α)
    (soFar : Array β) (i : Nat) : Array β :=
  if i < arr.size then
    arrayMapHelper f arr (soFar.push (f arr[i])) (i + 1)
  else soFar
```
```anchorError mapHelperIndexIssue
인덱스(index)가 유효함을 증명하지 못했습니다. 가능한 해결책은 다음과 같습니다:
  - 인덱스가 유효함을 증명하기 위해 `have` 식(expressions)을 사용하세요
  - 대신 `a[i]!` 표기를 사용하세요. 그러면 실행 시 검사(runtime check)가 수행되고, 인덱스가 유효하지 않으면 'Panic' 오류 메시지가 생성됩니다
  - 대신 `a[i]?` 표기를 사용하세요. 그러면 결과는 `Option` 타입이 됩니다
  - Use `a[i]'h` notation instead, where `h` is a proof that index is valid
α : Type ?u.1811
β : Type ?u.1814
f : α → β
arr : Array α
soFar : Array β
i : Nat
⊢ i < arr.size
```
하지만 조건식 자체가 배열 인덱스가 유효하기 위해 정확히 필요한 조건, 즉 {anchorTerm arrayMapHelperTermIssue}`i < arr.size`를 이미 검사하고 있다.
{kw}`if`에 이름을 붙이면 문제가 해결된다. 그러면 배열 인덱싱 전술이 사용할 수 있는 가정이 추가되기 때문이다.

```anchor arrayMapHelperTermIssue
def arrayMapHelper (f : α → β) (arr : Array α)
    (soFar : Array β) (i : Nat) : Array β :=
  if inBounds : i < arr.size then
    arrayMapHelper f arr (soFar.push (f arr[i])) (i + 1)
  else soFar
```
수정된 프로그램은 재귀 호출이 입력 생성자의 인수 위에서 이루어지지 않는데도 Lean이 받아들인다.
사실 누산기와 인덱스는 둘 다 줄어드는 대신 커진다.

내부적으로 Lean의 증명 자동화(proof automation)는 종료성 증명(termination proof)을 구성한다.
이 증명을 재구성해 보면, Lean이 자동으로 인식하지 못하는 경우를 이해하기가 쉬워질 수 있다.

왜 {anchorName arrayMapHelperTermIssue}`arrayMapHelper`는 종료할까?
각 반복에서 배열 {anchorName arrayMapHelperTermIssue}`arr`에 대해 인덱스 {anchorName arrayMapHelperTermIssue}`i`가 아직 범위 안에 있는지 검사한다.
범위 안이면 {anchorName arrayMapHelperTermIssue}`i`를 증가시키고 루프를 계속한다.
그렇지 않으면 프로그램은 종료한다.
{anchorTerm arrayMapHelperTermIssue}`arr.size`는 유한한 수(finite number)이므로, {anchorName arrayMapHelperTermIssue}`i`는 유한한 횟수만큼만 증가할 수 있다.
함수의 어떤 인수도 호출마다 감소하지는 않지만, {anchorTerm ArrayMapHelperOk}`arr.size - i`는 0을 향해 감소한다.

각 재귀 호출에서 감소하는 값을 _측도(measure)_ 라고 한다.
정의 끝에 {kw}`termination_by` 절을 제공하면 Lean에게 어떤 식(expression)을 종료성 측도로 사용할지 지시할 수 있다.
{anchorName ArrayMapHelperOk}`arrayMapHelper`에 대해 명시적인 측도는 다음과 같다.

```anchor ArrayMapHelperOk
def arrayMapHelper (f : α → β) (arr : Array α)
    (soFar : Array β) (i : Nat) : Array β :=
  if inBounds : i < arr.size then
    arrayMapHelper f arr (soFar.push (f arr[i])) (i + 1)
  else soFar
termination_by arr.size - i
```

비슷한 종료성 증명을 사용하면 배열 안에서 어떤 불리언 함수(Boolean function)를 만족하는 첫 번째 원소를 찾아 그 원소와 인덱스를 함께 반환하는 함수 {anchorName ArrayFind}`Array.find`도 작성할 수 있다.

```anchor ArrayFind
def Array.find (arr : Array α) (p : α → Bool) :
    Option (Nat × α) :=
  findHelper arr p 0
```
여기서도 역시 도우미 함수(helper function)는 {lit}`i`가 증가할수록 {lit}`arr.size - i`가 감소하기 때문에 종료한다.

```anchor ArrayFindHelper
def findHelper (arr : Array α) (p : α → Bool)
    (i : Nat) : Option (Nat × α) :=
  if h : i < arr.size then
    let x := arr[i]
    if p x then
      some (i, x)
    else findHelper arr p (i + 1)
  else none
```

{kw}`termination_by`에 물음표를 붙여 {kw}`termination_by?`를 사용하면 Lean이 자기가 선택한 측도를 명시적으로 제안해 준다.
{lit}`[apply]`를 클릭하면 {kw}`termination_by?`가 제안된 측도로 대체된다.
```anchor ArrayFindHelperSugg
def findHelper (arr : Array α) (p : α → Bool)
    (i : Nat) : Option (Nat × α) :=
  if h : i < arr.size then
    let x := arr[i]
    if p x then
      some (i, x)
    else findHelper arr p (i + 1)
  else none
termination_by?
```
```anchorInfo ArrayFindHelperSugg
Try this:
  [apply] termination_by arr.size - i
```

모든 종료성 논증이 이 예처럼 단순한 것은 아니다.
하지만 함수 인수들에 기반한 어떤 식을 골라, 그것이 각 호출마다 감소한다는 점을 식별하는 기본 구조는 모든 종료성 증명에 공통적으로 나타난다.
때로는 함수가 _왜_ 종료하는지 알아내기 위해 창의성이 필요할 수 있고, 때로는 그 측도가 실제로 감소한다는 사실을 Lean이 받아들이게 하려면 추가 증명이 필요하다.



# 연습문제
%%%
tag := "array-termination-exercises"
%%%

 * 배열에 대해 꼬리 재귀 누산기 전달 함수와 {kw}`termination_by` 절을 사용하여 {anchorTerm ForMArr}`ForM m (Array α)` 인스턴스를 구현하라.
 * {anchorName ArrayMap}`Array.map`, {anchorName ArrayFind}`Array.find`, 그리고 {anchorName ForMArr}`ForM` 인스턴스를 항등 모나드(identity monad)에서 {kw}`for`{lit}` ... `{kw}`in`{lit}` ...` 루프로 다시 구현하고, 생성된 코드를 비교하라.
 * 항등 모나드에서 {kw}`for`{lit}` ... `{kw}`in`{lit}` ...` 루프를 사용해 배열 뒤집기를 다시 구현하라. 이를 꼬리 재귀 함수와 비교하라.
