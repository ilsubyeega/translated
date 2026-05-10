import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Classes"

set_option pp.rawOnError true

#doc (Manual) "인스턴스 검색 제어하기(Controlling Instance Search)" =>
%%%
tag := "out-params"
%%%

{moduleName}`Add` 클래스의 인스턴스(instance)가 있으면 타입이 {moduleName}`Pos`인 두 식(expression)을 편리하게 더해서 다시 {moduleName}`Pos`를 얻을 수 있다.
하지만 많은 경우에는 더 유연하게, 인수(argument)들의 타입이 서로 달라도 되는 _이질적(heterogeneous)_ 연산자 오버로딩(operator overloading)을 허용하는 편이 유용하다.
예를 들어 {moduleName}`Nat`에 {moduleName}`Pos`를 더하거나, {moduleName}`Pos`에 {moduleName}`Nat`를 더하면 언제나 {moduleName}`Pos`가 된다.

```anchor addNatPos
def addNatPos : Nat → Pos → Pos
  | 0, p => p
  | n + 1, p => Pos.succ (addNatPos n p)

def addPosNat : Pos → Nat → Pos
  | p, 0 => p
  | p, n + 1 => Pos.succ (addPosNat p n)
```
이 함수들은 자연수와 양수를 서로 더할 수 있게 해 주지만, {moduleName}`Add` 타입 클래스에는 사용할 수 없다. {moduleName}`Add`는 {moduleName}`add`의 두 인수가 같은 타입이기를 기대하기 때문이다.

# 이질적 오버로딩(Heterogeneous Overloadings)
%%%
tag := "heterogeneous-operators"
%%%

{ref "overloaded-addition"}[오버로드된 덧셈] 절에서 언급했듯이, Lean은 덧셈을 이질적으로 오버로드하기 위한 타입 클래스 {anchorName chapterIntro}`HAdd`를 제공한다.
{anchorName chapterIntro}`HAdd` 클래스는 세 개의 타입 매개변수(parameter), 즉 두 인수의 타입과 반환 타입(return type)을 받는다.
{anchorTerm haddInsts}`HAdd Nat Pos Pos`와 {anchorTerm haddInsts}`HAdd Pos Nat Pos` 인스턴스를 제공하면, 서로 다른 타입을 섞어서도 평범한 덧셈 표기(addition notation)를 사용할 수 있다.

```anchor haddInsts
instance : HAdd Nat Pos Pos where
  hAdd := addNatPos

instance : HAdd Pos Nat Pos where
  hAdd := addPosNat
```
위 두 인스턴스가 있으면 다음 예들이 동작한다.
```anchor posNatEx
#eval (3 : Pos) + (5 : Nat)
```
```anchorInfo posNatEx
8
```
```anchor natPosEx
#eval (3 : Nat) + (5 : Pos)
```
```anchorInfo natPosEx
8
```

:::paragraph
{anchorName chapterIntro}`HAdd` 타입 클래스의 정의는, 대응하는 인스턴스와 함께 보면 다음과 같은 {moduleName}`HPlus` 정의와 매우 비슷하다.

```anchor HPlus
class HPlus (α : Type) (β : Type) (γ : Type) where
  hPlus : α → β → γ
```

```anchor HPlusInstances
instance : HPlus Nat Pos Pos where
  hPlus := addNatPos

instance : HPlus Pos Nat Pos where
  hPlus := addPosNat
```
하지만 {moduleName}`HPlus`의 인스턴스는 {anchorName chapterIntro}`HAdd` 인스턴스보다 훨씬 덜 유용하다.
이 인스턴스를 {kw}`#eval`과 함께 사용하려 하면 오류가 난다.
```anchor hPlusOops
#eval toString (HPlus.hPlus (3 : Pos) (5 : Nat))
```
```anchorError hPlusOops
타입 클래스(typeclass) 인스턴스 문제(instance problem)가 막혔습니다
  HPlus Pos Nat ?m.6

참고(Note): `HPlus`의 세 번째 타입 인수(argument)는 메타변수(metavariable)이므로, Lean은 이 타입 클래스(typeclass) 인스턴스 문제(instance problem)를 해결하려고 시도하지 않습니다. Lean이 타입 클래스를 해결하기 전에 이 인수는 완전히 결정되어야 합니다.

힌트(Hint): 타입 주석(type annotation)을 추가하고 함수(function)에 암묵적 인수(implicit argument)를 제공하면, Lean은 타입 클래스 해결(typeclass resolution)에 더 많은 정보를 얻게 됩니다. 예를 들어 `Nat`로 의도한 변수 `x`가 있는데 Lean이 이를 `?m` 같은 미해결 타입으로 보고한다면, `x`를 `(x : Nat)`로 바꾸면 타입 클래스 해결이 다시 진행될 수 있습니다.
```
메시지는 타입 안에 메타변수(metavariable)가 있어서 Lean이 이를 풀 방법이 없기 때문에 이런 일이 생긴다고 말해 준다.
:::

{ref "polymorphism"}[다형성의 첫 설명]에서 다룬 것처럼, 메타변수는 추론되지 못한 프로그램의 미지 부분(unknown part)을 나타낸다.
{kw}`#eval` 뒤에 식을 쓰면 Lean은 그 타입을 자동으로 결정하려고 시도한다.
이 경우에는 그 일을 할 수 없었다.
{anchorName HPlusInstances}`HPlus`의 세 번째 타입 매개변수(parameter)가 미지수였기 때문에 Lean은 타입 클래스 인스턴스 검색을 수행할 수 없었고, 반대로 인스턴스 검색만이 그 식의 타입을 결정할 유일한 방법이었다.
즉, {anchorTerm HPlusInstances}`HPlus Pos Nat Pos` 인스턴스는 그 식이 {moduleName}`Pos` 타입이어야만 적용될 수 있지만, 프로그램 안에는 인스턴스 자체를 제외하면 이 식이 그런 타입이어야 한다는 정보를 주는 것이 아무것도 없다.

이 문제의 한 가지 해법은 전체 식에 타입 주석(type annotation)을 추가해서 세 타입이 모두 알려지게 만드는 것이다.
```anchor hPlusLotsaTypes
#eval (HPlus.hPlus (3 : Pos) (5 : Nat) : Pos)
```
```anchorInfo hPlusLotsaTypes
8
```
하지만 이 해법은 양수 라이브러리의 사용자 입장에서 그다지 편리하지 않다.


# 출력 매개변수(Output Parameters)
%%%
tag := "output-parameters"
%%%

이 문제는 {anchorName HPlus}`γ`를 _출력 매개변수(output parameter)_ 로 선언함으로써도 해결할 수 있다.
대부분의 타입 클래스 매개변수는 검색 알고리즘(search algorithm)의 입력(input)이다. 즉, 인스턴스를 선택하는 데 사용된다.
예를 들어 {moduleName}`OfNat` 인스턴스에서는 타입과 자연수 둘 다 특정 숫자 리터럴의 해석을 고르는 데 쓰인다.
하지만 어떤 경우에는 일부 타입 매개변수가 아직 알려지지 않았더라도 검색을 시작하는 편이 편리하고, 검색 과정에서 발견된 인스턴스를 사용해 메타변수의 값을 정할 수 있다.
인스턴스 검색을 시작하는 데 필요하지 않은 매개변수는 그 과정의 출력(output)이며, {moduleName}`outParam` 수정자(modifier)로 선언한다.

```anchor HPlusOut
class HPlus (α : Type) (β : Type) (γ : outParam Type) where
  hPlus : α → β → γ
```

이 출력 매개변수 덕분에, 타입 클래스 인스턴스 검색은 {anchorName HPlusOut}`γ`를 미리 알지 못해도 인스턴스를 선택할 수 있다.
예를 들어 다음이 가능하다.
```anchor hPlusWorks
#eval HPlus.hPlus (3 : Pos) (5 : Nat)
```
```anchorInfo hPlusWorks
8
```

출력 매개변수는 일종의 함수(function)를 정의한다고 생각하면 도움이 될 수 있다.
하나 이상의 출력 매개변수를 가진 타입 클래스의 각 인스턴스는, 입력으로부터 출력을 결정하는 방법에 대한 지침(instruction)을 Lean에 제공한다.
경우에 따라 재귀적으로 이루어지는 인스턴스 검색은 단순한 오버로딩보다 더 강력한 결과를 낳는다.
출력 매개변수는 프로그램의 다른 타입까지 결정할 수 있고, 인스턴스 검색은 이런 타입을 가진 프로그램을 이루는 여러 기반 인스턴스를 조립할 수 있다.

# 기본 인스턴스(Default Instances)
%%%
tag := "default-instances"
%%%

매개변수를 입력으로 볼지 출력으로 볼지는 Lean이 언제 타입 클래스 검색을 시작할지를 제어한다.
특히 모든 입력이 알려지기 전에는 타입 클래스 검색이 일어나지 않는다.
하지만 어떤 경우에는 출력 매개변수만으로는 충분하지 않고, 일부 입력이 알려지지 않았더라도 인스턴스 검색이 일어나야 한다.
이는 Python이나 Kotlin의 선택적 함수 인수(optional function argument)에 대한 기본값(default value)과 약간 비슷하지만, 여기서는 기본 _타입_ 을 선택한다.

_기본 인스턴스(default instance)_ 는 _모든 입력이 알려져 있지 않더라도_ 인스턴스 검색에서 사용할 수 있는 인스턴스다.
이런 인스턴스를 사용할 수 있으면 실제로 사용된다.
그 결과, 알려지지 않은 타입과 메타변수 때문에 오류가 나던 프로그램이 성공적으로 타입 검사를 통과할 수 있다.
반면 기본 인스턴스는 인스턴스 선택을 덜 예측 가능하게 만들 수도 있다.
특히 원치 않는 기본 인스턴스가 선택되면 식의 타입이 예상과 달라질 수 있고, 그로 인해 프로그램의 다른 곳에서 혼란스러운 타입 오류가 생길 수 있다.
따라서 기본 인스턴스는 신중히 골라 사용해야 한다.

기본 인스턴스가 유용한 한 예는 {moduleName}`Add` 인스턴스로부터 유도할 수 있는 {anchorName HPlusOut}`HPlus` 인스턴스다.
즉, 보통의 덧셈은 세 타입이 우연히 모두 같은 경우인 이질적 덧셈의 특수한 경우라고 볼 수 있다.
이는 다음 인스턴스로 구현할 수 있다.

```anchor notDefaultAdd
instance [Add α] : HPlus α α α where
  hPlus := Add.add
```
이 인스턴스를 두면 {anchorName notDefaultAdd}`hPlus`를 {moduleName}`Nat`처럼 덧셈이 가능한 어떤 타입에도 쓸 수 있다.
```anchor hPlusNatNat
#eval HPlus.hPlus (3 : Nat) (5 : Nat)
```
```anchorInfo hPlusNatNat
8
```

하지만 이 인스턴스는 두 인수의 타입이 모두 알려진 상황에서만 사용된다.
예를 들어,
```anchor plusFiveThree
#check HPlus.hPlus (5 : Nat) (3 : Nat)
```
은 예상대로 다음 타입을 낸다.
```anchorInfo plusFiveThree
HPlus.hPlus 5 3 : Nat
```
하지만
```anchor plusFiveMeta
#check HPlus.hPlus (5 : Nat)
```
은 남은 인수 하나와 반환 타입 하나를 위한 두 메타변수를 포함한 타입을 낸다.
```anchorInfo plusFiveMeta
HPlus.hPlus 5 : ?m.15752 → ?m.15754
```

대부분의 경우, 누군가 덧셈에 인수 하나만 제공했다면 다른 인수도 같은 타입일 가능성이 매우 높다.
이 인스턴스를 기본 인스턴스로 만들려면 {anchorTerm defaultAdd}`default_instance` 속성(attribute)을 붙이면 된다.

```anchor defaultAdd
@[default_instance]
instance [Add α] : HPlus α α α where
  hPlus := Add.add
```
이 기본 인스턴스를 두면 예제의 타입이 더 유용해진다.
```anchor plusFive
#check HPlus.hPlus (5 : Nat)
```
은 다음을 낸다.
```anchorInfo plusFive
HPlus.hPlus 5 : Nat → Nat
```

이질적 버전과 동질적(homogeneous) 버전이 모두 존재하는 각 연산자는, 이질적 버전이 기대되는 문맥(context)에서 동질적 버전을 사용할 수 있게 하는 기본 인스턴스라는 같은 패턴(pattern)을 따른다.
중위 연산자(infix operator)는 이질적 버전에 대한 호출로 대체되고, 가능하면 동질적 기본 인스턴스가 선택된다.

비슷하게, 단순히 {anchorTerm fiveType}`5`라고 쓰면 더 많은 정보를 기다리는 메타변수 타입이 아니라 {anchorTerm fiveType}`Nat`가 된다.
이것은 {moduleName}`Nat`에 대한 {moduleName}`OfNat` 인스턴스가 기본 인스턴스이기 때문이다.

기본 인스턴스에는 _우선순위(priority)_ 를 줄 수도 있으며, 둘 이상이 적용될 수 있는 상황에서 어느 것이 선택될지에 영향을 준다.
기본 인스턴스 우선순위에 대한 더 자세한 내용은 Lean 매뉴얼을 참고하라.


# 연습문제(Exercises)
%%%
tag := "out-params-exercises"
%%%

{anchorTerm MulPPoint}`HMul (PPoint α) α (PPoint α)` 인스턴스를 정의하라. 이 인스턴스는 점의 두 좌표(projection)를 모두 스칼라(scalar)로 곱해야 한다.
이는 {anchorName MulPPoint}`α`에 대해 {anchorTerm MulPPoint}`Mul α` 인스턴스가 있는 어떤 타입에 대해서도 동작해야 한다.
예를 들어,
```anchor HMulPPoint
#eval {x := 2.5, y := 3.7 : PPoint Float} * 2.0
```
은 다음을 내야 한다.
```anchorInfo HMulPPoint
{ x := 5.000000, y := 7.400000 }
```
