import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Intro"


#doc (Manual) "함수와 정의" =>
%%%
tag := "functions-and-definitions"
%%%

:::paragraph
Lean에서는 {kw}`def` 키워드를 사용해 정의(definition)를 도입한다.
예를 들어 문자열 {anchorTerm helloNameVal}`"Hello"`를 가리키는 이름 {anchorTerm helloNameVal}`hello`를 정의하려면 다음과 같이 쓴다.

```anchor hello
def hello := "Hello"
```

Lean에서는 새로운 이름을 정의할 때 {anchorTerm hello}`:=`라는 콜론-이퀄 연산자(colon-equal operator)를 사용하며, {anchorTerm helloNameVal}`=`는 사용하지 않는다.
이는 {anchorTerm helloNameVal}`=`가 이미 존재하는 식 사이의 동등성(equality)을 설명하는 데 쓰이기 때문이다. 두 연산자를 구분하면 혼동을 줄일 수 있다.
:::

:::paragraph
{anchorTerm helloNameVal}`hello`의 정의에서 식 {anchorTerm helloNameVal}`"Hello"`는 충분히 단순하므로 Lean이 정의의 타입을 자동으로 결정할 수 있다.
하지만 대부분의 정의는 그렇게 단순하지 않으므로, 보통은 타입을 직접 덧붙여야 한다.
이는 정의되는 이름 뒤에 콜론을 써서 수행한다.

```anchor lean
def lean : String := "Lean"
```

:::

:::paragraph
이제 이름들이 정의되었으므로 사용할 수 있다. 따라서

```anchor helloLean
#eval String.append hello (String.append " " lean)
```

의 출력은

```anchorInfo helloLean
"Hello Lean"
```

이다.
Lean에서는 정의된 이름을 오직 그 정의 뒤에서만 사용할 수 있다.
:::

많은 언어에서 함수의 정의(definition)는 다른 값의 정의와 다른 문법(syntax)을 사용한다.
예를 들어 Python의 함수 정의(function definition)는 {kw}`def` 키워드로 시작하는 반면, 다른 정의는 등호(equal sign)로 쓴다.
Lean에서는 함수도 다른 값과 마찬가지로 같은 {kw}`def` 키워드로 정의한다.
그럼에도 불구하고 {anchorTerm helloNameVal}`hello`와 같은 정의는 호출될 때마다 같은 결과를 돌려주는 0인수 함수(zero-argument function)를 도입하는 것이 아니라, 값 자체를 _직접(directly)_ 가리키는 이름을 도입한다.

# 함수 정의하기
%%%
tag := "defining-functions"
%%%

:::paragraph
Lean에서 함수를 정의하는 방법은 다양하다. 가장 단순한 방법은 함수의 인수(argument)를 정의의 타입(type) 앞에 공백으로 구분해 두는 것이다. 예를 들어 인수에 1을 더하는 함수는 다음처럼 쓸 수 있다.

```anchor add1
def add1 (n : Nat) : Nat := n + 1
```

이 함수를 {kw}`#eval`로 시험하면 예상대로 {anchorInfo add1_7}`8`이 나온다.

```anchor add1_7
#eval add1 7
```

:::

:::paragraph
함수에 여러 인수를 적용할 때 인수 사이를 공백으로 구분하듯이, 여러 인수를 받는 함수도 인수의 이름과 타입 사이를 공백으로 두어 정의한다. 결과가 두 인수 가운데 더 큰 값인 함수 {anchorName maximum}`maximum`은 {anchorName maximum}`Nat` 타입의 인수 {anchorName Nat}`n`, {anchorName maximum}`k` 두 개를 받아 {anchorName maximum}`Nat`을 반환한다.

```anchor maximum
def maximum (n : Nat) (k : Nat) : Nat :=
  if n < k then
    k
  else n
```

마찬가지로 {anchorName spaceBetween}`spaceBetween` 함수는 두 문자열(string) 사이에 공백 하나를 넣어 이어 붙인다.

```anchor spaceBetween
def spaceBetween (before : String) (after : String) : String :=
  String.append before (String.append " " after)
```

:::

:::paragraph
{anchorName maximum_eval}`maximum` 같은 정의된 함수에 인수가 주어지면, 먼저 함수 본문(body)에서 인수 이름을 실제 값으로 치환한 뒤 그 결과 본문을 평가하여 결과가 결정된다. 예를 들어,

```anchorEvalSteps maximum_eval
maximum (5 + 8) (2 * 7)
===>
maximum 13 14
===>
if 13 < 14 then 14 else 13
===>
14
```

와 같이 된다.
:::

자연수, 정수(integer), 문자열로 평가되는 식은 각각 그 사실을 나타내는 타입({anchorName Nat}`Nat`, {anchorName Positivity}`Int`, {anchorName Book}`String`)을 가진다.
이 점은 함수에도 마찬가지로 적용된다.
{anchorName Nat}`Nat`을 받아 {anchorName Bool}`Bool`을 반환하는 함수는 {anchorTerm evenFancy}`Nat → Bool` 타입을 가지며, {anchorName Nat}`Nat` 두 개를 받아 {anchorName Nat}`Nat`을 반환하는 함수는 {anchorTerm currying}`Nat → Nat → Nat` 타입을 가진다.

특수한 경우로, 정의된 함수의 이름을 {kw}`#check`와 함께 직접 사용하면 Lean은 함수의 시그니처(signature)를 돌려준다.
예를 들어 {anchorTerm add1sig}`#check add1`을 입력하면 {anchorInfo add1sig}`add1 (n : Nat) : Nat`이 나온다.
하지만 함수 이름을 괄호로 감싸면 Lean이 그것을 일반 식(expression)처럼 취급하게 되어, 함수의 타입을 “보여 주도록” 만들 수 있다. 그래서 {anchorTerm add1type}`#check (add1)`은 {anchorInfo add1type}`add1 : Nat → Nat`을, {anchorTerm maximumType}`#check (maximum)`은 {anchorInfo maximumType}`maximum : Nat → Nat → Nat`을 돌려준다.
이 화살표는 ASCII 대안 화살표(ascii alternative arrow)인 {anchorTerm add1typeASCII}`->`로도 쓸 수 있다. 따라서 앞의 함수 타입은 각각 {anchorTerm add1typeASCII}`example : Nat -> Nat := add1`, {anchorTerm maximumTypeASCII}`example : Nat -> Nat -> Nat := maximum`처럼 쓸 수 있다.

내부적으로는 모든 함수가 실제로는 정확히 하나의 인수만 받는다.
{anchorName maximum3Type}`maximum`처럼 둘 이상의 인수를 받는 것처럼 보이는 함수는 사실 하나의 인수를 받은 뒤 새 함수를 반환하는 함수다.
이 새 함수가 다음 인수를 받고, 더 이상 인수가 남지 않을 때까지 이 과정이 반복된다.
이는 여러 인수를 받는 함수에 하나의 인수만 주어 보면 확인할 수 있다. {anchorTerm maximum3Type}`#check maximum 3`은 {anchorInfo maximum3Type}`maximum 3 : Nat → Nat`을, {anchorTerm stringAppendHelloType}`#check spaceBetween "Hello "`는 {anchorInfo stringAppendHelloType}`spaceBetween "Hello " : String → String`을 돌려준다.
함수를 반환하는 함수로 다인수 함수(multiple-argument function)를 구현하는 방식을 수학자 Haskell Curry의 이름을 따서 _커링(currying)_ 이라고 한다.
함수 화살표(function arrow)는 오른쪽 결합(right-associative)이므로, {anchorTerm currying}`Nat → Nat → Nat`은 {anchorTerm currying}`Nat → (Nat → Nat)`로 괄호를 쳐 이해해야 한다.

## 연습문제
%%%
tag := "function-definition-exercises"
%%%

 * 첫 번째 인수를 두 번째와 세 번째 인수 사이에 넣어 새 문자열을 만드는 함수 {anchorName joinStringsWithEx}`joinStringsWith`를 타입 {anchorTerm joinStringsWith}`String → String → String → String`으로 정의하라. {anchorEvalStep joinStringsWithEx 0}`joinStringsWith ", " "one" "and another"`는 {anchorEvalStep joinStringsWithEx 1}`"one, and another"`로 평가되어야 한다.
 * {anchorTerm joinStringsWith}`joinStringsWith ": "`의 타입은 무엇인가? Lean으로 답을 확인하라.
 * 주어진 높이(height), 너비(width), 깊이(depth)를 갖는 직육면체(rectangular prism)의 부피(volume)를 계산하는 함수 {anchorName volume}`volume`을 타입 {anchorTerm volume}`Nat → Nat → Nat → Nat`으로 정의하라.

# 타입 정의하기
%%%
tag := "defining-types"
%%%

대부분의 정적 타입 언어(typed programming language)는 C의 {c}`typedef`처럼 타입에 대한 별칭(alias)을 정의하는 수단을 어느 정도 제공한다.
하지만 Lean에서 타입은 언어의 일급 부분(first-class part)이며, 다른 것들과 마찬가지로 식이다.
이는 정의가 다른 값뿐 아니라 타입도 가리킬 수 있음을 뜻한다.

:::paragraph
예를 들어 {anchorName StringTypeDef}`String`이라고 치는 것이 너무 길다면, 더 짧은 축약형(abbreviation) {anchorName StringTypeDef}`Str`를 정의할 수 있다.

```anchor StringTypeDef
def Str : Type := String
```

그러면 정의의 타입(type)으로 {anchorName StringTypeDef}`String` 대신 {anchorName aStr}`Str`를 사용할 수 있다.

```anchor aStr
def aStr : Str := "This is a string."
```

:::

이것이 가능한 이유는 타입도 Lean의 나머지 부분과 동일한 규칙을 따르기 때문이다.
타입은 식이며, 식 안에서는 정의된 이름을 그 정의로 치환할 수 있다.
{anchorName aStr}`Str`가 {anchorName Book}`String`을 뜻하도록 정의되었으므로, {anchorName aStr}`aStr`의 정의는 타당하다.

## 마주칠 수 있는 메시지
%%%
tag := "abbrev-vs-def"
%%%

:::paragraph
타입에 정의를 사용하는 실험은 Lean이 오버로드된 정수 리터럴(overloaded integer literal)을 지원하는 방식 때문에 더 복잡해진다.
{anchorName NaturalNumberTypeDef}`Nat`가 너무 짧다면, 더 긴 이름 {anchorName NaturalNumberTypeDef}`NaturalNumber`를 다음처럼 정의할 수 있다.

```anchor NaturalNumberTypeDef
def NaturalNumber : Type := Nat
```

하지만 정의의 타입으로 {anchorName NaturalNumberTypeDef}`Nat` 대신 {anchorName NaturalNumberTypeDef}`NaturalNumber`를 사용하는 것은 기대한 효과를 내지 않는다.
특히 다음 정의는

```anchor thirtyEight
def thirtyEight : NaturalNumber := 38
```

다음 오류를 발생시킨다.

```anchorError thirtyEight
합성(synthesize)에 실패했습니다
  OfNat NaturalNumber 38
숫자(numeral)는 Lean에서 다형적(polymorphic)이지만, 기대되는 타입이
  NaturalNumber
인 문맥(context)에서는 숫자 `38`을 사용할 수 없습니다.
그 이유는 위 인스턴스(instance)가 없기 때문입니다.

힌트(Hint): `set_option diagnostics true` 명령(command)을 사용하면 추가 진단(diagnostic) 정보를 볼 수 있을 수 있습니다.
```

:::

이 오류는 Lean이 수 리터럴(number literal)의 _오버로드(overload)_ 를 허용하기 때문에 발생한다.
그렇게 하는 것이 타당할 때, 자연수 리터럴(natural number literal)은 마치 새 타입이 시스템에 내장된 것처럼 새로운 타입에 대해서도 사용할 수 있다.
이것은 수학을 편리하게 표현하려는 Lean의 목표(mission)의 일부이며, 수학의 서로 다른 분야(branch)는 수 표기를 매우 다른 목적으로 사용한다.
이 오버로드를 가능하게 하는 구체적 기능(feature)은 오버로드를 찾기 전에 모든 정의된 이름을 그 정의로 치환하지 않기 때문에, 위와 같은 오류 메시지가 생긴다.

:::paragraph
이 제한을 우회하는 한 가지 방법은 정의의 오른쪽에 {anchorName thirtyEightFixed}`Nat` 타입을 제공하여, {anchorTerm thirtyEightFixed}`38`에 대해 {anchorName thirtyEightFixed}`Nat`의 오버로드 규칙(overloading rule)이 사용되게 만드는 것이다.

```anchor thirtyEightFixed
def thirtyEight : NaturalNumber := (38 : Nat)
```

그럼에도 이 정의는 여전히 타입상 올바르다. {anchorEvalStep NaturalNumberDef 0}`NaturalNumber`는 정의상 {anchorEvalStep NaturalNumberDef 1}`Nat`와 같은 타입이기 때문이다.
:::

또 다른 해결책은 {anchorName NaturalNumberDef}`NaturalNumber`에 대해 {anchorName NaturalNumberDef}`Nat`와 동등하게 동작하는 오버로드를 정의하는 것이다.
하지만 이것은 Lean의 더 고급 기능이 필요하다.

:::paragraph
마지막으로, {kw}`def` 대신 {kw}`abbrev`를 사용해 {anchorName NaturalNumberDef}`Nat`의 새 이름을 정의하면, 오버로드 해결(overload resolution)이 정의된 이름을 그 정의로 치환할 수 있다.
{kw}`abbrev`로 작성한 정의는 항상 전개(unfold)된다.
예를 들어,

```anchor NTypeDef
abbrev N : Type := Nat
```

및

```anchor thirtyNine
def thirtyNine : N := 39
```

은 문제없이 받아들여진다.
:::

내부적으로는 어떤 정의는 오버로드 해결 동안 전개될 수 있도록 표시되고, 어떤 정의는 그렇지 않다.
전개될 정의를 _환원 가능(reducible)_ 하다고 부른다.
환원 가능성(reducibility)에 대한 제어는 Lean이 규모 확장(scale)에 대응하는 데 필수적이다. 모든 정의를 완전히 전개하면 기계가 처리하기에 느리고 사용자에게 이해하기 어려운 매우 큰 타입이 생길 수 있기 때문이다.
{kw}`abbrev`로 생성된 정의는 환원 가능으로 표시된다.
