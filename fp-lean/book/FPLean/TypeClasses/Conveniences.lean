import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Classes"

set_option pp.rawOnError true


#doc (Manual) "추가 편의 기능(Additional Conveniences)" =>
%%%
tag := "type-class-conveniences"
%%%

# 인스턴스를 위한 생성자 구문(Constructor Syntax for Instances)
%%%
tag := "instance-constructor-syntax"
%%%

내부적으로 보면 타입 클래스(type class)는 구조체 타입(structure type)이고, 인스턴스(instance)는 그 타입의 값(value)이다.
차이점은 Lean이 어떤 매개변수(parameter)가 출력 매개변수(output parameter)인지 같은 추가 정보를 타입 클래스에 대해 저장한다는 점, 그리고 인스턴스는 검색(search)을 위해 등록된다는 점뿐이다.
보통 구조체 타입의 값은 {lit}`⟨...⟩` 구문이나 중괄호와 필드(field)를 사용해 정의하고, 인스턴스는 대개 {kw}`where`를 사용해 정의하지만, 사실 두 종류의 정의 모두에서 이 모든 문법이 사용할 수 있다.

:::paragraph
예를 들어, 임업(forestry) 응용 프로그램(application)은 나무를 다음과 같이 표현할 수 있다.

```anchor trees
structure Tree : Type where
  latinName : String
  commonNames : List String

def oak : Tree :=
  ⟨"Quercus robur", ["common oak", "European oak"]⟩

def birch : Tree :=
  { latinName := "Betula pendula",
    commonNames := ["silver birch", "warty birch"]
  }

def sloe : Tree where
  latinName := "Prunus spinosa"
  commonNames := ["sloe", "blackthorn"]
```
세 가지 구문은 모두 동등하다.
:::

:::paragraph
마찬가지로 타입 클래스 인스턴스도 세 가지 구문을 모두 사용해 정의할 수 있다.

```anchor Display
class Display (α : Type) where
  displayName : α → String

instance : Display Tree :=
  ⟨Tree.latinName⟩

instance : Display Tree :=
  { displayName := Tree.latinName }

instance : Display Tree where
  displayName t := t.latinName
```
보통 인스턴스에는 {kw}`where` 구문을 사용하고, 구조체에는 중괄호 구문이나 {kw}`where` 구문을 사용한다.
{lit}`⟨...⟩` 구문은 구조체 타입이 사실상 이름 붙은 필드를 가진 튜플(tuple)과 매우 비슷하며, 지금 당장은 그 이름들이 중요하지 않다는 점을 강조할 때 유용할 수 있다.
하지만 다른 대안을 쓰는 것이 더 자연스러운 상황도 있다.
특히 라이브러리(library)가 인스턴스 값을 만드는 함수를 제공할 수도 있는데, 이런 함수를 사용하려면 인스턴스 선언에서 {lit}`:=` 뒤에 그 함수 호출을 두는 방식이 가장 간단하다.
:::

# 예제(Examples)
%%%
tag := "example-command"
%%%

Lean 코드를 실험(experiment)할 때는 {kw}`#eval`이나 {kw}`#check` 명령(command)보다 정의(definition)를 사용하는 편이 더 편리할 수 있다.
첫째, 정의는 출력을 만들지 않으므로 독자의 주의를 가장 흥미로운 출력에 더 잘 집중시킬 수 있다.
둘째, 대부분의 Lean 프로그램은 타입 서명(type signature)에서 시작하는 편이 가장 작성하기 쉽고, 이렇게 하면 프로그램 자체를 쓰는 동안 Lean이 더 많은 도움과 더 나은 오류 메시지(error message)를 제공할 수 있다.
반면 {kw}`#eval`과 {kw}`#check`는 Lean이 주어진 식(expression)만으로 타입을 결정할 수 있는 상황에서 가장 쓰기 쉽다.
셋째, {moduleName}`ToString`이나 {moduleName}`Repr` 인스턴스가 없는 타입, 예를 들어 함수(function) 타입을 가진 식에는 {kw}`#eval`을 사용할 수 없다.
마지막으로 여러 단계의 {kw}`do` 블록, {kw}`let` 식(expression), 그리고 여러 줄을 차지하는 다른 문법 형태는 {kw}`#eval`이나 {kw}`#check`에서 타입 주석(type annotation)과 함께 쓰기가 특히 까다롭다. 필요한 괄호(parenthesization)를 미리 예측하기 어렵기 때문이다.

:::paragraph
이 문제들을 피하기 위해 Lean은 소스 파일(source file) 안에서 예제를 명시적으로 나타내는 기능을 지원한다.
예제(example)는 이름이 없는 정의와 비슷하다.
예를 들어 코펜하겐의 녹지(green space)에서 흔히 볼 수 있는 새들의 비어 있지 않은 리스트(non-empty list)는 다음처럼 쓸 수 있다.

```anchor birdExample
example : NonEmptyList String :=
  { head := "Sparrow",
    tail := ["Duck", "Swan", "Magpie", "Eurasian coot", "Crow"]
  }
```
:::

:::paragraph
예제는 인수(argument)를 받아 함수를 정의할 수도 있다.

```anchor commAdd
example (n : Nat) (k : Nat) : Bool :=
  n + k == k + n
```
이 선언은 내부적으로 함수를 만들지만, 그 함수에는 이름이 없으므로 호출할 수는 없다.
그럼에도 이것은, 어떤 라이브러리(library)를 주어진 타입의 임의의 값 또는 아직 알 수 없는 값과 함께 어떻게 사용할 수 있는지 보여 주는 데 유용하다.
소스 파일에서 {kw}`example` 선언은, 그 예제가 라이브러리의 개념을 어떻게 보여 주는지 설명하는 주석(comment)과 함께 둘 때 가장 효과적이다.
:::
