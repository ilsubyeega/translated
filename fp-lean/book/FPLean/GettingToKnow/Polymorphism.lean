import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

example_module Examples.Intro

set_option verso.exampleProject "../examples"

set_option verso.exampleModule "Examples.Intro"

#doc (Manual) "다형성" =>
%%%
tag := "polymorphism"
%%%

대부분의 언어와 마찬가지로, Lean의 타입(type)도 인수(argument)를 받을 수 있다.
예를 들어 {anchorTerm fragments}`List Nat`는 자연수(natural number) 리스트를 설명하고, {anchorTerm fragments}`List String`은 문자열(string) 리스트를 설명하며, {anchorTerm fragments}`List (List Point)`는 점(point) 리스트들의 리스트를 설명한다.
이는 C#이나 Java 같은 언어의 {CSharp}`List<Nat>`, {CSharp}`List<String>`, {CSharp}`List<List<Point>>`와 매우 비슷하다.
Lean이 함수(function)에 인수를 전달할 때 공백(space)을 사용하듯, 타입에 인수를 전달할 때도 공백을 사용한다.

함수형 프로그래밍(functional programming)에서 _다형성(polymorphism)_ 이라는 용어는 보통 타입을 인수로 받는 데이터형(datatype)과 정의(definition)를 가리킨다.
이는 객체지향 프로그래밍(object-oriented programming) 공동체에서 이 용어가 대개 슈퍼클래스(superclass)의 일부 동작을 재정의(override)할 수 있는 하위 클래스(subclass)를 가리키는 것과는 다르다.
이 책에서 “다형성”은 항상 첫 번째 의미만을 뜻한다.
이런 타입 인수(type argument)는 데이터형이나 정의 안에서 사용할 수 있으므로, 인수 이름을 다른 타입으로 바꿔 넣기만 하면 같은 데이터형이나 정의를 임의의 타입과 함께 사용할 수 있다.

:::paragraph
{anchorName Point}`Point` 구조체는 {anchorName Point}`x`, {anchorName Point}`y` 필드가 모두 {anchorName Point}`Float`이어야 한다.
하지만 점(point)이라는 개념 자체가 각 좌표(coordinate)의 구체적 표현(representation)을 특정하지는 않는다.
{anchorName Point}`Point`의 다형적 버전인 {anchorName PPoint}`PPoint`는 타입을 하나의 인수로 받아, 그 타입을 두 필드 모두에 사용할 수 있다.

```anchor PPoint
structure PPoint (α : Type) where
  x : α
  y : α
```

:::

함수 정의(definition)의 인수를 정의되는 이름 바로 뒤에 쓰는 것처럼, 구조체의 인수도 구조체 이름 바로 뒤에 쓴다.
보다 구체적인 이름이 떠오르지 않을 때 Lean에서는 타입 인수 이름으로 그리스 문자(Greek letter)를 쓰는 것이 관례이다.
{anchorTerm PPoint}`Type`은 다른 타입을 설명하는 타입이므로, {anchorName Nat}`Nat`, {anchorTerm fragments}`List String`, {anchorTerm fragments}`PPoint Int`는 모두 {anchorTerm PPoint}`Type` 타입을 가진다.

:::paragraph
{anchorName fragments}`List`와 마찬가지로 {anchorName PPoint}`PPoint`도 구체적인 타입을 인수로 주어 사용할 수 있다.

```anchor natPoint
def natOrigin : PPoint Nat :=
  { x := Nat.zero, y := Nat.zero }
```

이 예에서 두 필드는 모두 {anchorName natPoint}`Nat`일 것으로 기대된다.
함수 호출(function call)이 인수 변수(argument variable)를 실제 인수 값으로 바꿔 넣는 것처럼, {anchorName PPoint}`PPoint`에 타입 {anchorName fragments}`Nat`을 인수로 제공하면 필드 {anchorName PPoint}`x`, {anchorName PPoint}`y`의 타입이 {anchorName fragments}`Nat`인 구조체가 된다. 인수 이름 {anchorName PPoint}`α`가 인수 타입 {anchorName fragments}`Nat`으로 치환되기 때문이다.
Lean에서 타입은 보통의 식(expression)이므로, {anchorName PPoint}`PPoint` 같은 다형적 타입에 인수를 전달하는 데 별도 문법은 필요하지 않다.
:::

:::paragraph
정의도 타입을 인수로 받을 수 있으며, 그러면 그 정의 역시 다형적이 된다.
함수 {anchorName replaceX}`replaceX`는 {anchorName replaceX}`PPoint`의 {anchorName replaceX}`x` 필드를 새 값으로 바꾼다.
{anchorName replaceX}`replaceX`가 _모든_ 다형적 점에서 동작하게 하려면, 이 함수 자체도 다형적이어야 한다.
이를 위해 첫 번째 인수를 점의 필드 타입으로 두고, 이후 인수들이 첫 번째 인수의 이름을 참조하도록 한다.

```anchor replaceX
def replaceX (α : Type) (point : PPoint α) (newX : α) : PPoint α :=
  { point with x := newX }
```

즉, 인수 {anchorName replaceX}`point`, {anchorName replaceX}`newX`의 타입이 {anchorName replaceX}`α`를 언급할 때, 그것은 _첫 번째 인수로 제공된 바로 그 타입_ 을 가리킨다.
이는 함수 본문(body)에서 함수 인수 이름이 호출 시 제공된 값을 가리키는 방식과 비슷하다.
:::

:::paragraph
이는 Lean에게 {anchorName replaceX}`replaceX`의 타입을 확인하게 하고, 이어서 {anchorTerm replaceXNatOriginFiveT}`replaceX Nat`의 타입을 확인하게 해 보면 알 수 있다.

```anchorTerm replaceXT
#check (replaceX)
```

```anchorInfo replaceXT
replaceX : (α : Type) → PPoint α → α → PPoint α
```

이 함수 타입(function type)은 첫 번째 인수의 _이름(name)_ 을 포함하고 있으며, 이후 인수 타입들은 이 이름을 다시 참조한다.
함수 적용(function application)의 값이 함수 본문에서 인수 이름을 실제 값으로 치환하여 구해지듯, 함수 적용의 타입은 반환 타입(return type) 안에서 인수 이름을 실제 값으로 치환하여 구해진다.
첫 번째 인수 {anchorName replaceXNatT}`Nat`을 제공하면, 타입의 나머지 부분에 있는 모든 {anchorName replaceX}`α`가 {anchorName replaceXNatT}`Nat`으로 치환된다.

```anchorTerm replaceXNatT
#check replaceX Nat
```

```anchorInfo replaceXNatT
replaceX Nat : PPoint Nat → Nat → PPoint Nat
```

남은 인수들은 이름이 명시되어 있지 않으므로, 더 많은 인수를 제공해도 추가 치환은 일어나지 않는다.

```anchorTerm replaceXNatOriginT
#check replaceX Nat natOrigin
```

```anchorInfo replaceXNatOriginT
replaceX Nat natOrigin : Nat → PPoint Nat
```

```anchorTerm replaceXNatOriginFiveT
#check replaceX Nat natOrigin 5
```

```anchorInfo replaceXNatOriginFiveT
replaceX Nat natOrigin 5 : PPoint Nat
```

:::

:::paragraph
전체 함수 적용식(function application expression)의 타입이 타입 인수를 전달하여 결정되었다는 사실은, 그 식을 평가할 수 있는지 여부와는 관계가 없다.

```anchorTerm replaceXNatOriginFiveV
#eval replaceX Nat natOrigin 5
```

```anchorInfo replaceXNatOriginFiveV
{ x := 5, y := 0 }
```

:::

:::paragraph
다형적 함수는 이름 붙은 타입 인수(named type argument)를 받고, 이후 타입이 그 이름을 참조하는 방식으로 동작한다.
하지만 이름을 붙일 수 있다는 점에서 타입 인수만 특별한 것은 아니다.
양수 또는 음수 부호(sign)를 나타내는 데이터형(datatype)이 있다고 하자.

```anchor Sign
inductive Sign where
  | pos
  | neg
```

:::

:::paragraph
그러면 인수로 부호를 받는 함수를 작성할 수 있다.
인수가 양수면 함수는 {anchorName posOrNegThree}`Nat`를 반환하고, 음수면 {anchorName posOrNegThree}`Int`를 반환한다.

```anchor posOrNegThree
def posOrNegThree (s : Sign) :
    match s with | Sign.pos => Nat | Sign.neg => Int :=
  match s with
  | Sign.pos => (3 : Nat)
  | Sign.neg => (-3 : Int)
```

타입이 일급(first-class)이므로, Lean 언어의 일반 규칙으로 계산될 수 있고, 따라서 데이터형에 대한 패턴 매칭(pattern matching)을 통해서도 계산될 수 있다.
Lean이 이 함수를 검사할 때는 함수 본문의 {kw}`match` 식이 타입의 {kw}`match` 식에 대응한다는 사실을 이용하여, {anchorName Sign}`pos` 경우에는 {anchorName posOrNegThree}`Nat`이 기대 타입(expected type)이 되게 하고, {anchorName Sign}`neg` 경우에는 {anchorName posOrNegThree}`Int`가 기대 타입이 되게 한다.

:::

:::paragraph
{anchorName posOrNegThree}`posOrNegThree`를 {anchorName Sign}`pos`에 적용하면, 함수 본문과 반환 타입 양쪽에 있는 인수 이름 {anchorName posOrNegThree}`s`가 모두 {anchorName Sign}`pos`로 치환된다.
식과 그 타입 양쪽에서 평가가 일어날 수 있다.

```anchorEvalSteps posOrNegThreePos
(posOrNegThree Sign.pos :
 match Sign.pos with | Sign.pos => Nat | Sign.neg => Int)
===>
((match Sign.pos with
  | Sign.pos => (3 : Nat)
  | Sign.neg => (-3 : Int)) :
 match Sign.pos with | Sign.pos => Nat | Sign.neg => Int)
===>
((3 : Nat) : Nat)
===>
3
```

:::

# 연결 리스트(linked list)
%%%
tag := "linked-lists"
%%%

:::paragraph
Lean의 표준 라이브러리에는 정준 연결 리스트 데이터형(canonical linked list datatype)인 {anchorName fragments}`List`가 포함되어 있고, 이를 더 편하게 쓰게 해 주는 특별한 문법도 있다.
리스트는 대괄호(square bracket)로 쓴다.
예를 들어 10보다 작은 소수(prime number)를 담은 리스트는 다음처럼 쓸 수 있다.

```anchor primesUnder10
def primesUnder10 : List Nat := [2, 3, 5, 7]
```

:::

:::paragraph
내부적으로 {anchorName List}`List`는 귀납적 데이터형이며, 다음과 같이 정의된다.

```anchor List
inductive List (α : Type) where
  | nil : List α
  | cons : α → List α → List α
```

표준 라이브러리에 있는 실제 정의는 아직 소개하지 않은 기능을 사용하기 때문에 약간 다르지만, 본질적으로는 매우 비슷하다.
이 정의는 {anchorName List}`List`가 {anchorName PPoint}`PPoint`와 마찬가지로 하나의 타입을 인수로 받는다고 말해 준다.
이 타입은 리스트에 저장되는 원소(entry)의 타입이다.
생성자(constructor)에 따르면 {anchorTerm List}`List α`는 {anchorName List}`nil` 또는 {anchorName List}`cons`로 만들어질 수 있다.
{anchorName List}`nil` 생성자는 빈 리스트(empty list)를 나타내고, {anchorName List}`cons` 생성자는 비어 있지 않은 리스트에 사용된다.
{anchorName List}`cons`의 첫 번째 인수는 리스트의 머리(head)이고, 두 번째 인수는 꼬리(tail)이다.
$`n`개의 원소를 담은 리스트는 $`n`개의 {anchorName List}`cons` 생성자를 가지며, 마지막 생성자의 꼬리는 {anchorName List}`nil`이다.

:::

:::paragraph
{anchorName primesUnder10}`primesUnder10` 예제는 {anchorName List}`List`의 생성자를 직접 사용해 더 명시적으로 쓸 수도 있다.

```anchor explicitPrimesUnder10
def explicitPrimesUnder10 : List Nat :=
  List.cons 2 (List.cons 3 (List.cons 5 (List.cons 7 List.nil)))
```

이 두 정의는 완전히 동등하지만, {anchorName explicitPrimesUnder10}`explicitPrimesUnder10`보다 {anchorName primesUnder10}`primesUnder10` 쪽이 훨씬 읽기 쉽다.
:::

:::paragraph
{anchorName List}`List`를 소비하는 함수는 {anchorName Nat}`Nat`을 소비하는 함수와 거의 같은 방식으로 정의할 수 있다.
실제로 연결 리스트를, 각 {anchorName Nat}`succ` 생성자에 추가 데이터 필드 하나가 매달린 {anchorName Nat}`Nat`이라고 생각할 수도 있다.
이 관점에서 리스트의 길이(length)를 계산하는 일은 각 {anchorName List}`cons`를 {anchorName Nat}`succ`로, 마지막 {anchorName List}`nil`을 {anchorName Nat}`zero`로 바꾸는 과정이다.
{anchorName replaceX}`replaceX`가 점의 필드 타입을 인수로 받았던 것처럼, {anchorName length1EvalSummary}`length`도 리스트 원소 타입을 인수로 받는다.
예를 들어 리스트가 문자열을 담고 있다면 첫 번째 인수는 {anchorName length1EvalSummary}`String`이다. 즉, {anchorEvalStep length1EvalSummary 0}`length String ["Sourdough", "bread"]`이다.
이 계산은 다음처럼 진행되어야 한다.

```anchorEvalSteps length1EvalSummary
length String ["Sourdough", "bread"]
===>
length String (List.cons "Sourdough" (List.cons "bread" List.nil))
===>
Nat.succ (length String (List.cons "bread" List.nil))
===>
Nat.succ (Nat.succ (length String List.nil))
===>
Nat.succ (Nat.succ Nat.zero)
===>
2
```

:::

:::paragraph
{anchorName length1}`length`의 정의는 다형적(리스트 원소 타입을 인수로 받기 때문)인 동시에 재귀적(자기 자신을 참조하기 때문)이기도 하다.
일반적으로 함수는 데이터의 모양(shape)을 따른다. 재귀적 데이터형은 재귀 함수로 이어지고, 다형적 데이터형은 다형적 함수로 이어진다.

```anchor length1
def length (α : Type) (xs : List α) : Nat :=
  match xs with
  | List.nil => Nat.zero
  | List.cons y ys => Nat.succ (length α ys)
```

:::

{lit}`xs`, {lit}`ys` 같은 이름은 관례적으로 알 수 없는 값들의 리스트를 뜻하는 데 사용된다.
이름 끝의 {lit}`s`는 복수(plural)임을 나타내므로, 이는 “x s”, “y s”가 아니라 “exes”, “whys”처럼 발음한다.

:::paragraph
리스트에 대한 함수를 더 읽기 쉽게 만들기 위해, 대괄호 표기 {anchorTerm length2}`[]`를 {anchorName List}`nil`에 대한 패턴 매칭에 사용할 수 있고, 중위(infix) 연산자 {anchorTerm length2}`::`를 {anchorName List}`cons` 대신 사용할 수도 있다.

```anchor length2
def length (α : Type) (xs : List α) : Nat :=
  match xs with
  | [] => 0
  | y :: ys => Nat.succ (length α ys)
```

:::

# 암시적 인수
%%%
tag := "implicit-parameters"
%%%

:::paragraph
{anchorName replaceX}`replaceX`와 {anchorName length1}`length`는 둘 다 사용하기에 다소 관료적(bureaucratic)이다. 타입 인수는 대개 뒤의 값들에 의해 유일하게 결정되기 때문이다.
실제로 대부분의 언어에서 컴파일러는 타입 인수를 스스로 결정할 수 있으며, 사용자 도움이 필요한 경우는 드물다.
Lean도 마찬가지이다.
함수를 정의할 때 괄호 대신 중괄호로 감싸면 인수를 _암시적(implicit)_ 으로 선언할 수 있다.
예를 들어 타입 인수를 암시적으로 만든 {anchorName replaceXImp}`replaceX` 버전은 다음과 같다.

```anchor replaceXImp
def replaceX {α : Type} (point : PPoint α) (newX : α) : PPoint α :=
  { point with x := newX }
```

이 버전은 {anchorName replaceXImpNat}`natOrigin`과 함께 사용할 때 {anchorName NatDoubleFour}`Nat`를 명시하지 않아도 된다. Lean이 뒤의 인수들로부터 {anchorName replaceXImp}`α`의 값을 _추론(infer)_ 할 수 있기 때문이다.

```anchor replaceXImpNat
#eval replaceX natOrigin 5
```

```anchorInfo replaceXImpNat
{ x := 5, y := 0 }
```

:::

:::paragraph
비슷하게 {anchorName lengthImp}`length`도 원소 타입을 암시적으로 받도록 다시 정의할 수 있다.

```anchor lengthImp
def length {α : Type} (xs : List α) : Nat :=
  match xs with
  | [] => 0
  | y :: ys => Nat.succ (length ys)
```

이 {anchorName lengthImp}`length` 함수는 {anchorName lengthImpPrimes}`primesUnder10`에 직접 적용할 수 있다.

```anchor lengthImpPrimes
#eval length primesUnder10
```

```anchorInfo lengthImpPrimes
4
```

:::

:::paragraph
표준 라이브러리에서 Lean은 이 함수를 {anchorName lengthExpNat}`List.length`라고 부른다. 즉, 구조체 필드 접근에 쓰이는 점 표기법(dot syntax)을 리스트 길이를 구하는 데에도 사용할 수 있다.

```anchor lengthDotPrimes
#eval primesUnder10.length
```

```anchorInfo lengthDotPrimes
4
```

:::

:::paragraph
C#과 Java에서 가끔 타입 인수를 명시적으로 제공해야 하듯이, Lean도 항상 암시적 인수를 찾아낼 수 있는 것은 아니다.
이런 경우에는 이름을 사용해 암시적 인수를 제공할 수 있다.
예를 들어 정수 리스트에만 작동하는 {anchorName lengthExpNat}`List.length` 버전은 {anchorTerm lengthExpNat}`α`를 {anchorName lengthExpNat}`Int`로 설정하여 지정할 수 있다.

```anchor lengthExpNat
#check List.length (α := Int)
```

```anchorInfo lengthExpNat
List.length : List Int → Nat
```

:::

# 더 많은 내장 데이터형
%%%
tag := "more-built-in-types"
%%%

리스트 외에도 Lean의 표준 라이브러리에는 다양한 맥락(context)에서 사용할 수 있는 여러 구조체와 귀납적 데이터형이 들어 있다.

## {lit}`Option`
%%%
tag := "Option"
%%%
모든 리스트에 첫 번째 원소가 있는 것은 아니다. 어떤 리스트는 비어 있다.
컬렉션(collection)에 대한 많은 연산은 원하는 것을 찾지 못할 수 있다.
예를 들어 리스트에서 첫 번째 원소를 찾는 함수는 아무 원소도 찾지 못할 수 있다.
그러므로 “첫 번째 원소가 없었다”는 사실을 알릴 방법이 필요하다.

많은 언어에는 값이 없음을 나타내는 {CSharp}`null` 값이 있다.
Lean은 기존 타입에 특별한 {CSharp}`null` 값을 넣는 대신, 다른 타입에 “값 없음” 표시자를 덧붙이는 {anchorName Option}`Option`이라는 데이터형을 제공한다.
예를 들어 nullable {anchorName fragments}`Int`는 {anchorTerm nullOne}`Option Int`로 표현되고, 문자열 리스트의 nullable 버전은 {anchorTerm fragments}`Option (List String)`으로 표현된다.
nullability를 표현하기 위해 새로운 타입을 도입하면 타입 시스템이 {CSharp}`null` 검사(check)를 잊지 않도록 보장한다. {anchorTerm nullOne}`Option Int`는 {anchorName nullOne}`Int`가 기대되는 문맥(context)에서 사용할 수 없기 때문이다.

:::paragraph
{anchorName Option}`Option`에는 {anchorName Option}`some`, {anchorName Option}`none`이라는 두 생성자가 있다. 이 둘은 각각 기반 타입(underlying type)의 non-null 버전과 null 버전을 나타낸다.
non-null 생성자 {anchorName Option}`some`은 실제 값을 담고 있으며, {anchorName Option}`none`은 인수를 받지 않는다.

```anchor Option
inductive Option (α : Type) : Type where
  | none : Option α
  | some (val : α) : Option α
```

:::

{anchorName Option}`Option` 타입은 C#이나 Kotlin의 nullable type과 매우 비슷하지만 동일하지는 않다.
이들 언어에서 어떤 타입(예를 들어 {CSharp}`Boolean`)이 항상 실제 값({CSharp}`true`, {CSharp}`false`)만을 가리킨다면, {CSharp}`Boolean?` 또는 {CSharp}`Nullable<Boolean>`는 여기에 더해 {CSharp}`null` 값도 허용한다.
이를 타입 시스템으로 추적하는 일은 매우 유용하다. 타입 검사기(type checker)와 다른 도구(tooling)가 프로그래머에게 {CSharp}`null` 검사를 기억하도록 도와주고, 타입 시그니처(type signature)로 nullability를 명시하는 API는 그렇지 않은 API보다 더 많은 정보를 주기 때문이다.
하지만 이런 nullable type은 Lean의 {anchorName Option}`Option`과 매우 중요한 점 하나에서 다르다. 여러 층의 optionality를 허용하지 않는다는 점이다.
{anchorTerm nullThree}`Option (Option Int)`는 {anchorTerm nullOne}`none`, {anchorTerm nullTwo}`some none`, {anchorTerm nullThree}`some (some 360)`으로 만들 수 있다.
반면 Kotlin은 {Kotlin}`T??`를 {Kotlin}`T?`와 동등하게 취급한다.
이 미묘한 차이는 실제로는 드물게 중요하지만, 때때로 차이를 만들어 낸다.

:::paragraph
리스트의 첫 번째 원소가 존재할 경우 그것을 찾으려면 {anchorName headHuh}`List.head?`를 사용한다.
물음표는 이름의 일부이며, C#이나 Kotlin에서 nullable type을 나타낼 때 쓰는 물음표와는 관계가 없다.
{anchorName headHuh}`List.head?` 정의에서 밑줄(underscore)은 리스트의 꼬리를 나타내는 데 사용된다.
패턴(pattern)에서 밑줄은 무엇이든 매치되지만, 매치된 데이터에 이름을 붙이지는 않는다.
이름 대신 밑줄을 쓰는 것은 입력의 해당 부분을 무시한다는 점을 독자에게 분명히 전달하는 방법이다.

```anchor headHuh
def List.head? {α : Type} (xs : List α) : Option α :=
  match xs with
  | [] => none
  | y :: _ => some y
```

:::

실패할 수 있는 연산을 모아 이름 짓는 Lean의 관례는, {lit}`?`를 {anchorName Option}`Option`을 반환하는 버전, {lit}`!`를 잘못된 입력에서 프로그램을 중단(crash)시키는 버전, {lit}`D`를 실패 대신 기본값(default value)을 반환하는 버전에 붙이는 것이다.
이 패턴에 따르면 {anchorName fragments}`List.head`는 호출자가 리스트가 비어 있지 않다는 수학적 증거(mathematical evidence)를 제공해야 하고, {anchorName fragments}`List.head?`는 {anchorName Option}`Option`을 반환하며, {anchorName fragments}`List.head!`는 빈 리스트를 받으면 프로그램을 중단시키고, {anchorName fragments}`List.headD`는 리스트가 비어 있을 때 반환할 기본값을 받는다.
물음표와 느낌표는 특별 문법이 아니라 이름의 일부이다. Lean의 명명 규칙(naming rule)이 많은 언어보다 더 자유롭기 때문이다.

:::paragraph
{anchorName fragments}`head?`는 {lit}`List` 네임스페이스(namespace)에 정의되어 있으므로, 접근자 표기법(accessor notation)과 함께 사용할 수 있다.

```anchor headSome
#eval primesUnder10.head?
```

```anchorInfo headSome
some 2
```

하지만 빈 리스트에 대해 시험하려고 하면 두 개의 오류가 발생한다.

```anchor headNoneBad
#eval [].head?
```

```anchorError headNoneBad
암시적 인수(implicit argument) `α`를 합성(synthesize)하는 방법을 알 수 없습니다
  @List.nil ?m.3
문맥(context):
⊢ Type ?u.71462
```

```anchorError headNoneBad
암시적 인수(implicit argument) `α`를 합성(synthesize)하는 방법을 알 수 없습니다
  @_root_.List.head? ?m.3 []
문맥(context):
⊢ Type ?u.71462
```

:::

:::paragraph
이는 Lean이 식의 타입을 완전히 판정하지 못했기 때문이다.
특히 {anchorName fragments}`List.head?`의 암시적 타입 인수도, {anchorName fragments}`List.nil`의 암시적 타입 인수도 찾지 못했다.
Lean의 출력에서 {lit}`?m.XYZ`는 추론할 수 없었던 프로그램의 일부를 나타낸다.
이런 미지의 부분을 _메타변수(metavariable)_ 라고 하며, 일부 오류 메시지에 등장한다.
식(expression)을 평가하려면 Lean이 그 타입을 알아낼 수 있어야 하는데, 빈 리스트에는 타입을 추론할 원소가 하나도 없기 때문에 타입을 알 수 없었던 것이다.
타입을 명시적으로 제공하면 Lean이 계속 진행할 수 있다.

```anchor headNone
#eval [].head? (α := Int)
```

```anchorInfo headNone
none
```

타입은 타입 주석(type annotation)으로도 제공할 수 있다.

```anchor headNoneTwo
#eval ([] : List Int).head?
```

```anchorInfo headNoneTwo
none
```

오류 메시지는 유용한 단서를 제공한다.
두 메시지 모두 빠진 암시적 인수를 설명하기 위해 _같은_ 메타변수를 사용한다. 이는 Lean이 실제 해(solution)의 값을 결정하지는 못했더라도, 빠진 두 부분이 동일한 해를 공유해야 한다는 점은 알아냈다는 뜻이다.

:::

## {lit}`Prod`
%%%
tag := "prod"
%%%

{anchorName Prod}`Prod` 구조체는 “Product”의 줄임말로, 두 값을 함께 묶는 일반적인(generic) 방법이다.
예를 들어 {anchorTerm fragments}`Prod Nat String`은 {anchorName fragments}`Nat` 하나와 {anchorName fragments}`String` 하나를 담는다.
다시 말해 {anchorTerm natPoint}`PPoint Nat`는 {anchorTerm fragments}`Prod Nat Nat`로 대체할 수도 있다.
{anchorName fragments}`Prod`는 C#의 tuple, Kotlin의 {Kotlin}`Pair`, {Kotlin}`Triple`, C++의 {cpp}`tuple`과 매우 비슷하다.
하지만 많은 애플리케이션은 {anchorName Point}`Point`처럼 단순한 경우에도 자신만의 구조체를 정의하는 편이 더 낫다. 도메인 용어(domain terminology)를 사용하면 코드를 읽기가 쉬워지기 때문이다.
또한 구조체 타입을 정의하면 서로 다른 도메인 개념에 서로 다른 타입을 부여하게 되어, 그것들이 뒤섞이는 일을 막고 더 많은 오류를 잡을 수 있다.

반면, 새 타입을 정의하는 수고(overhead)를 들일 가치가 없는 경우도 있다.
또한 어떤 라이브러리(library)는 너무 일반적이어서 “쌍(pair)”보다 더 구체적인 개념이 없을 수 있다.
마지막으로 표준 라이브러리에는 내장 쌍 타입과 작업하기 쉽게 해 주는 다양한 편의 함수(convenience function)가 들어 있다.

:::paragraph
구조체 {anchorName Prod}`Prod`는 두 개의 타입 인수로 정의된다.

```anchor Prod
structure Prod (α : Type) (β : Type) : Type where
  fst : α
  snd : β
```

:::

:::paragraph
리스트는 너무 자주 사용되기 때문에 더 읽기 쉬운 특별 문법이 있다.
같은 이유로 곱 타입(product type)과 그 생성자에도 특별 문법이 있다.
타입 {anchorTerm ProdSugar}`Prod α β`는 보통 집합의 데카르트 곱(Cartesian product) 표기를 본뜬 {anchorTerm ProdSugar}`α × β`로 쓴다.
마찬가지로 쌍(pair)에 대한 일반적인 수학 표기도 {anchorName ProdSugar}`Prod`에 사용할 수 있다.
즉, 다음처럼 쓰는 대신

```anchor fivesStruct
def fives : String × Int := { fst := "five", snd := 5 }
```

다음처럼 쓰면 충분하다.

```anchor fives
def fives : String × Int := ("five", 5)
```

:::

:::paragraph
두 표기 모두 오른쪽 결합(right-associative)이다.
이는 다음 정의들이 서로 동등함을 뜻한다.

```anchor sevens
def sevens : String × Int × Nat := ("VII", 7, 4 + 3)
```

```anchor sevensNested
def sevens : String × (Int × Nat) := ("VII", (7, 4 + 3))
```

즉, 두 개보다 많은 타입의 모든 곱(product)과 그에 대응하는 생성자(constructor)는 내부적으로는 중첩된 곱과 중첩된 쌍(nested pair)이다.

:::


## {anchorName Sum}`Sum`
%%%
tag := "Sum"
%%%

{anchorName Sum}`Sum` 데이터형(datatype)은 서로 다른 두 타입의 값 가운데 하나를 허용하는 일반적인 방법이다.
예를 들어 {anchorTerm fragments}`Sum String Int`는 {anchorName fragments}`String`이거나 {anchorName fragments}`Int`이다.
{anchorName Prod}`Prod`와 마찬가지로 {anchorName Sum}`Sum`은 매우 일반적인 코드를 작성할 때, 도메인 특화(domain-specific) 타입이 적절하지 않은 아주 작은 코드 구간에서, 혹은 표준 라이브러리에 유용한 함수가 있을 때 사용하는 편이 좋다.
대부분의 상황에서는 사용자 정의 귀납 타입(custom inductive type)을 사용하는 편이 더 읽기 쉽고 유지보수도 쉽다.

:::paragraph
타입 {anchorTerm Sumαβ}`Sum α β`의 값은, 타입 {anchorName Sum}`α`의 값에 생성자 {anchorName Sum}`inl`을 적용한 것이거나, 타입 {anchorName Sum}`β`의 값에 생성자 {anchorName Sum}`inr`을 적용한 것이다.

```anchor Sum
inductive Sum (α : Type) (β : Type) : Type where
  | inl : α → Sum α β
  | inr : β → Sum α β
```

이 이름들은 각각 “left injection”, “right injection”의 줄임말이다.
{anchorName Prod}`Prod`에 데카르트 곱 표기가 쓰이는 것처럼, {anchorName SumSugar}`Sum`에는 “원 안의 플러스(circled plus)” 표기가 쓰인다. 따라서 {anchorTerm SumSugar}`α ⊕ β`는 {anchorTerm SumSugar}`Sum α β`를 쓰는 또 다른 방법이다.
{anchorName FakeSum}`Sum.inl`, {anchorName FakeSum}`Sum.inr`에 대해서는 별도의 특별 문법이 없다.

:::

:::paragraph
예를 들어 반려동물 이름이 개 이름이거나 고양이 이름일 수 있다고 하면, 그 타입은 문자열의 합(sum)으로 도입할 수 있다.

```anchor PetName
def PetName : Type := String ⊕ String
```

실제 프로그램에서는 보통 더 정보가 풍부한 생성자 이름을 가진 사용자 정의 귀납 데이터형을 이 목적으로 정의하는 편이 낫다.
여기서는 {anchorName animals}`Sum.inl`을 개 이름에, {anchorName animals}`Sum.inr`을 고양이 이름에 사용한다.
이 생성자들은 다음과 같은 동물 이름 리스트를 작성하는 데 사용할 수 있다.

```anchor animals
def animals : List PetName :=
  [Sum.inl "Spot", Sum.inr "Tiger", Sum.inl "Fifi",
   Sum.inl "Rex", Sum.inr "Floof"]
```

:::

:::paragraph
패턴 매칭은 두 생성자를 구별하는 데 사용할 수 있다.
예를 들어 동물 이름 리스트에서 개의 수({anchorName howManyDogs}`Sum.inl` 생성자의 수)를 세는 함수는 다음과 같다.

```anchor howManyDogs
def howManyDogs (pets : List PetName) : Nat :=
  match pets with
  | [] => 0
  | Sum.inl _ :: morePets => howManyDogs morePets + 1
  | Sum.inr _ :: morePets => howManyDogs morePets
```

함수 호출은 중위 연산자보다 먼저 평가되므로, {anchorTerm howManyDogsAdd}`howManyDogs morePets + 1`은 {anchorTerm howManyDogsAdd}`(howManyDogs morePets) + 1`과 같다.
예상대로 {anchor dogCount}`#eval howManyDogs animals`는 {anchorInfo dogCount}`3`을 산출한다.
:::

## {anchorName Unit}`Unit`
%%%
tag := "Unit"
%%%

:::paragraph
{anchorName Unit}`Unit`은 인수를 받지 않는 생성자 하나만 가진 타입이며, 그 이름은 {anchorName Unit}`unit`이다.
즉, 이 타입은 그 생성자를 아무 인수 없이 적용한 하나의 값만을 설명한다.
{anchorName Unit}`Unit`은 다음과 같이 정의된다.

```anchor Unit
inductive Unit : Type where
  | unit : Unit
```

:::

:::paragraph
그 자체로는 {anchorName Unit}`Unit`이 그다지 유용하지 않다.
하지만 다형적 코드(polymorphic code)에서는 빠진 데이터를 나타내는 자리표시자(placeholder)로 사용할 수 있다.
예를 들어 다음 귀납적 데이터형은 산술 식(arithmetic expression)을 나타낸다.

```anchor ArithExpr
inductive ArithExpr (ann : Type) : Type where
  | int : ann → Int → ArithExpr ann
  | plus : ann → ArithExpr ann → ArithExpr ann → ArithExpr ann
  | minus : ann → ArithExpr ann → ArithExpr ann → ArithExpr ann
  | times : ann → ArithExpr ann → ArithExpr ann → ArithExpr ann
```

타입 인수 {anchorName ArithExpr}`ann`은 annotation을 뜻하며, 각 생성자에는 annotation이 붙는다.
파서(parser)에서 온 식은 소스 위치(source location)로 주석(annotation)될 수 있으므로, 반환 타입이 {anchorTerm ArithExprEx}`ArithExpr SourcePos`이면 파서가 각 부분식(subexpression)에 {anchorName ArithExprEx}`SourcePos`를 붙였음을 보장할 수 있다.
반면 파서에서 오지 않은 식은 소스 위치가 없으므로, 그 타입은 {anchorTerm ArithExprEx}`ArithExpr Unit`이 될 수 있다.

:::

또한 모든 Lean 함수가 인수를 가지므로, 다른 언어의 0인수 함수(zero-argument function)는 {anchorName ArithExprEx}`Unit` 인수를 받는 함수로 표현할 수 있다.
반환 위치(return position)에서 {anchorName ArithExprEx}`Unit` 타입은 C 계열 언어의 {CSharp}`void`와 비슷하다.
C 계열에서 {CSharp}`void`를 반환하는 함수는 호출자(caller)에게 제어(control)를 돌려주지만, 의미 있는 값은 돌려주지 않는다.
{anchorName ArithExprEx}`Unit`은 의도적으로 흥미 없는 값이기 때문에, 타입 시스템에 특별한 {CSharp}`void` 기능을 추가하지 않고도 이를 표현할 수 있게 해 준다.
Unit의 생성자는 빈 괄호로 쓸 수 있다: {anchorTerm unitParens}`() : Unit`.

## {lit}`Empty`
%%%
tag := "Empty"
%%%

{anchorName fragments}`Empty` 데이터형은 생성자가 전혀 없다.
따라서 이 타입은 도달 불가능한 코드(unreachable code)를 뜻한다. 어떤 호출 연쇄(series of calls)도 {anchorName fragments}`Empty` 타입의 값으로 끝날 수 없기 때문이다.

{anchorName fragments}`Empty`는 {anchorName fragments}`Unit`만큼 자주 쓰이진 않는다.
하지만 특수한 몇몇 맥락에서는 유용하다.
많은 다형적 데이터형은 모든 생성자에서 모든 타입 인수를 다 사용하지 않는다.
예를 들어 {anchorName animals}`Sum.inl`, {anchorName animals}`Sum.inr`은 각각 {anchorName fragments}`Sum`의 타입 인수 중 하나만 사용한다.
프로그램의 어떤 지점에서 {anchorName fragments}`Sum`의 타입 인수 중 하나로 {anchorName fragments}`Empty`를 사용하면 생성자 중 하나를 배제할 수 있다.
이 덕분에 추가 제약이 있는 맥락에서도 일반 코드를 사용할 수 있게 된다.

## 이름 붙이기: 합, 곱, 그리고 단위
%%%
tag := "sum-products-units"
%%%

일반적으로 여러 생성자를 제공하는 타입을 _합 타입(sum type)_ 이라고 하고, 하나의 생성자가 여러 인수를 받는 타입을 {deftech}_곱 타입(product type)_ 이라고 한다.
이 용어는 보통의 산술에서 쓰는 합(sum)과 곱(product)과 관련이 있다.
관련된 타입이 유한 개의 값만 담을 때 그 관계가 가장 쉽게 드러난다.
타입 {anchorName SumProd}`α`, {anchorName SumProd}`β`가 각각 $`n`, $`k`개의 서로 다른 값을 가진다면, {anchorTerm SumProd}`α ⊕ β`는 $`n + k`개의 서로 다른 값을 담고, {anchorTerm SumProd}`α × β`는 $`n \times k`개의 서로 다른 값을 담는다.
예를 들어 {anchorName fragments}`Bool`에는 {anchorName BoolNames}`true`, {anchorName BoolNames}`false`라는 두 값이 있고, {anchorName Unit}`Unit`에는 {anchorName BooloUnit}`Unit.unit`이라는 한 값이 있다.
곱 {anchorTerm fragments}`Bool × Unit`에는 {anchorTerm BoolxUnit}`(true, Unit.unit)`, {anchorTerm BoolxUnit}`(false, Unit.unit)`라는 두 값이 있고, 합 {anchorTerm fragments}`Bool ⊕ Unit`에는 {anchorTerm BooloUnit}`Sum.inl true`, {anchorTerm BooloUnit}`Sum.inl false`, {anchorTerm BooloUnit}`Sum.inr Unit.unit`이라는 세 값이 있다.
마찬가지로 $`2 \times 1 = 2`이고, $`2 + 1 = 3`이다.

# 마주칠 수 있는 메시지
%%%
tag := "polymorphism-messages"
%%%

:::paragraph
정의 가능한 모든 구조체나 귀납 타입이 {anchorTerm Prod}`Type` 타입을 가질 수 있는 것은 아니다.
특히 생성자가 임의의 타입을 인수로 받는다면, 그 귀납 타입은 다른 타입을 가져야 한다.
이런 오류는 보통 “우주 수준(universe level)”에 대해 말한다.
예를 들어 다음 귀납 타입에 대해

```anchor TypeInType
inductive MyType : Type where
  | ctor : (α : Type) → α → MyType
```

Lean은 다음 오류를 낸다.

```anchorError TypeInType
생성자 `MyType.ctor`의 우주 수준(universe level)이 잘못되었습니다: 매개변수(parameter) `α`의 타입은
  Type
이며 우주 수준은
  2
입니다. 이는 귀납 타입 결과의 우주 수준
  1
보다 작거나 같지 않습니다
```

뒤의 장에서 왜 이런 일이 생기는지, 그리고 정의를 어떻게 고쳐야 하는지 설명한다.
지금은 생성자에 타입을 넣는 대신, 귀납 타입 전체의 인수로 타입을 두어 보라.
:::

:::paragraph
비슷하게 생성자의 인수가 지금 정의 중인 데이터형을 인수로 받는 함수(function)라면, 그 정의는 거부된다.
예를 들어

```anchor Positivity
inductive MyType : Type where
  | ctor : (MyType → Int) → MyType
```

는 다음 메시지를 낸다.

```anchorError Positivity
(kernel) 'MyType.ctor'의 인수 #1에 선언 중인 데이터형의 비양(非陽) 출현(non positive occurrence)이 있습니다
```

기술적인 이유로 이런 데이터형을 허용하면 Lean의 내부 논리(internal logic)를 무너뜨릴 수 있으며, 그러면 Lean을 정리 증명기(theorem prover)로 사용하기 부적절해질 수 있다.
:::

:::paragraph
매개변수(parameter)를 두 개 받는 재귀 함수는 그 쌍(pair)에 대해 매치하기보다, 각 매개변수에 대해 독립적으로 매치해야 한다.
그렇지 않으면 재귀 호출이 더 작은 값에 대해 수행되는지 확인하는 Lean의 메커니즘(mechanism)이 입력 값과 재귀 호출 인수 사이의 연결을 볼 수 없게 된다.
예를 들어 두 리스트의 길이가 같은지 판단하는 다음 함수는 거부된다.

```anchor sameLengthPair
def sameLength (xs : List α) (ys : List β) : Bool :=
  match (xs, ys) with
  | ([], []) => true
  | (x :: xs', y :: ys') => sameLength xs' ys'
  | _ => false
```

오류 메시지는 다음과 같다.

```anchorError sameLengthPair
다음 함수의 종료(termination)를 보일 수 없습니다
  sameLength
오류:
구조적 재귀(structural recursion)를 추론하지 못했습니다:
sameLength의 매개변수 α는 고려하지 않습니다:
  재귀 호출에서 바뀌지 않기 때문입니다
sameLength의 매개변수 β는 고려하지 않습니다:
  재귀 호출에서 바뀌지 않기 때문입니다
매개변수 xs를 사용할 수 없습니다:
  재귀 적용(recursive application)을 제거하지 못했습니다
    sameLength xs' ys'
매개변수 ys를 사용할 수 없습니다:
  재귀 적용(recursive application)을 제거하지 못했습니다
    sameLength xs' ys'

감소하는 척도(decreasing measure)를 찾을 수 없습니다.
기본 척도들은 각 재귀 호출에서 다음과 같이 관련됩니다:
(<, ≤, =: 증명된 관계, ? 모든 증명 실패, _: 증명 시도 안 함)
              xs ys
1) 1760:28-46  ?  ?
감소하는 척도를 지정하려면 `termination_by`를 사용하세요.
```

이 문제는 중첩 패턴 매칭(nested pattern matching)을 통해 고칠 수 있다.

```anchor sameLengthOk1
def sameLength (xs : List α) (ys : List β) : Bool :=
  match xs with
  | [] =>
    match ys with
    | [] => true
    | _ => false
  | x :: xs' =>
    match ys with
    | y :: ys' => sameLength xs' ys'
    | _ => false
```

다음 절에서 설명하는 {ref "simultaneous-matching"}[동시 매칭(simultaneous matching)]도, 이 문제를 해결하는 또 다른 방법이며 흔히 더 우아하다.
:::

:::paragraph
귀납 타입에 대한 인수를 빼먹어도 혼란스러운 메시지가 나올 수 있다.
예를 들어 인수 {anchorName MissingTypeArg}`α`를 {anchorTerm MissingTypeArg}`ctor`의 타입 안에서 {anchorName MissingTypeArg}`MyType`에 전달하지 않으면

```anchor MissingTypeArg
inductive MyType (α : Type) : Type where
  | ctor : α → MyType
```

Lean은 다음 오류를 돌려준다.

```anchorError MissingTypeArg
type이 필요하지만 다음을 얻었습니다
  (MyType : Type → Type)
```

이 오류 메시지는 {anchorName MissingTypeArg}`MyType`의 타입인 {anchorTerm MissingTypeArgT}`Type → Type`이 그 자체로는 타입을 설명하지 않는다고 말하는 것이다.
{anchorName MissingTypeArg}`MyType`는 실제 타입이 되려면 인수가 하나 필요하다.

:::

:::paragraph
정의의 타입 시그니처처럼 다른 맥락에서 타입 인수를 생략해도 같은 메시지가 나타날 수 있다.

```anchor MyTypeDef
inductive MyType (α : Type) : Type where
  | ctor : α → MyType α
```

```anchor MissingTypeArg2
def ofFive : MyType := ctor 5
```

```anchorError MissingTypeArg2
type이 필요하지만 다음을 얻었습니다
  (MyType : Type → Type)
```

:::

:::paragraph
다형적 타입을 사용하는 식을 평가할 때, Lean이 값을 표시할 수 없는 상황이 발생할 수 있다.
{anchorTerm evalAxe}`#eval` 명령은 주어진 식을 평가하고, 식의 타입을 사용해 결과를 어떻게 표시할지 결정한다.
함수(function) 같은 일부 타입에서는 이 과정이 실패하지만, 대부분의 다른 타입에 대해서는 Lean이 표시 코드를 자동으로 생성할 수 있다.
예를 들어 {anchorName WoodSplittingTool}`WoodSplittingTool`에 대해서는 별도의 표시 코드를 제공할 필요가 없다.
```anchor WoodSplittingTool
inductive WoodSplittingTool where
  | axe
  | maul
  | froe
```
```anchor evalAxe
#eval WoodSplittingTool.axe
```
```anchorInfo evalAxe
WoodSplittingTool.axe
```
하지만 여기에도 자동화의 한계가 있다.
{anchorName allTools}`allTools`는 세 도구 모두를 담은 리스트이다.
```anchor allTools
def allTools : List WoodSplittingTool := [
  WoodSplittingTool.axe,
  WoodSplittingTool.maul,
  WoodSplittingTool.froe
]
```
이것을 평가하면 오류가 발생한다.
```anchor evalAllTools
#eval allTools
```
```anchorError evalAllTools
type
  List WoodSplittingTool
에 대한 `ToExpr`, `Repr`, 또는 `ToString` 인스턴스(instance)를 합성(synthesize)할 수 없습니다
```
이는 Lean이 리스트를 표시하기 위해 내장 표(built-in table)의 코드를 사용하려고 시도하지만, 그 코드는 {anchorName WoodSplittingTool}`WoodSplittingTool`에 대한 표시 코드가 이미 존재한다고 요구하기 때문이다.
이 오류는 {anchorTerm evalAllTools}`#eval`을 수행하는 마지막 순간에 표시 코드를 만들게 두는 대신, 데이터형이 정의될 때 {anchorTerm Firewood}`deriving Repr`을 덧붙여 Lean에게 표시 코드를 생성하라고 지시함으로써 우회할 수 있다.
```anchor Firewood
inductive Firewood where
  | birch
  | pine
  | beech
deriving Repr
```
{anchorName Firewood}`Firewood`의 리스트를 평가하면 성공한다.
```anchor allFirewood
def allFirewood : List Firewood := [
  Firewood.birch,
  Firewood.pine,
  Firewood.beech
]
```
```anchor evalAllFirewood
#eval allFirewood
```
```anchorInfo evalAllFirewood
[Firewood.birch, Firewood.pine, Firewood.beech]
```
:::

# 연습문제
%%%
tag := "polymorphism-exercises"
%%%

 * 리스트의 마지막 원소를 찾는 함수를 작성하라. 반환값은 {anchorName fragments}`Option`이어야 한다.
 * 주어진 술어(predicate)를 만족하는 리스트의 첫 번째 원소를 찾는 함수를 작성하라. 정의는 {anchorTerm List.findFirst?Ex}`def List.findFirst? {α : Type} (xs : List α) (predicate : α → Bool) : Option α := …`로 시작하라.
 * 쌍(pair)의 두 필드를 서로 바꾸는 함수 {anchorName Prod.switchEx}`Prod.switch`를 작성하라. 정의는 {anchor Prod.switchEx}`def Prod.switch {α β : Type} (pair : α × β) : β × α := …`로 시작하라.
 * {anchorName PetName}`PetName` 예제를 사용자 정의 데이터형(custom datatype)을 사용하도록 다시 작성하고, {anchorName Sum}`Sum`을 사용하는 버전과 비교하라.
 * 두 리스트를 쌍의 리스트로 결합하는 함수 {anchorName zipEx}`zip`을 작성하라. 결과 리스트의 길이는 더 짧은 입력 리스트의 길이와 같아야 한다. 정의는 {anchor zipEx}`def zip {α β : Type} (xs : List α) (ys : List β) : List (α × β) := …`로 시작하라.
 * 리스트의 처음 $`n`개 원소를 반환하는 다형적 함수 {anchorName takeOne}`take`를 작성하라. 여기서 $`n`은 {anchorName fragments}`Nat`이다. 리스트 원소 수가 $`n`보다 적다면 결과 리스트는 입력 리스트 전체여야 한다. {anchorTerm takeThree}`#eval take 3 ["bolete", "oyster"]`는 {anchorInfo takeThree}`["bolete", "oyster"]`를, {anchor takeOne}`#eval take 1 ["bolete", "oyster"]`는 {anchorInfo takeOne}`["bolete"]`를 산출해야 한다.
 * 타입과 산술 사이의 비유를 사용하여, 곱이 합 위로 분배(distribute)되는 함수를 작성하라. 즉 타입은 {anchorTerm distr}`α × (β ⊕ γ) → (α × β) ⊕ (α × γ)`이어야 한다.
 * 타입과 산술 사이의 비유를 사용하여, 2와의 곱을 합으로 바꾸는 함수를 작성하라. 즉 타입은 {anchorTerm distr}`Bool × α → α ⊕ α`이어야 한다.
