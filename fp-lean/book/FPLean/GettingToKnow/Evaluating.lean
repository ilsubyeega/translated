import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

example_module Examples.Intro

set_option verso.exampleProject "../examples"

set_option verso.exampleModule "Examples.Intro"

#doc (Manual) "식 평가하기" =>
%%%
tag := "evaluating"
%%%


Lean을 배우는 프로그래머(programmer)에게 가장 중요한 것은 평가(evaluation)가 어떻게 작동하는지를 이해하는 일이다.
평가는 산술(arithmetic)에서 하듯이 식(expression)의 값을 찾아내는 과정(process)이다.
예를 들어 $`15 - 6`의 값은 $`9`이고, $`2 × (3 + 1)`의 값은 $`8`이다.
뒤의 식의 값을 구하려면 먼저 $`3 + 1`을 $`4`로 바꾸고, 그러면 $`2 × 4`가 되며, 이것은 다시 $`8`로 환원(reduce)될 수 있다.
때때로 수학적 식(mathematical expression)에는 변수(variable)가 들어 있다. 예를 들어 $`x + 1`의 값은 $`x`의 값을 알아야만 계산할 수 있다.
Lean에서 프로그램(program)은 무엇보다도 먼저 식이며, 계산(computation)을 생각하는 기본 방식은 식을 평가하여 그 값을 찾아내는 것이다.

대부분의 프로그래밍 언어는 명령형(imperative)이며, 이때 프로그램은 결과를 찾기 위해 순서대로 수행되어야 하는 일련의 문장(statement)으로 이루어진다.
프로그램은 가변 메모리(mutable memory)에 접근할 수 있으므로, 변수(variable)가 가리키는 값은 시간이 지나면서 바뀔 수 있다.
가변 상태(mutable state) 외에도, 프로그램에는 파일 삭제, 외부 네트워크 연결(outgoing network connection), 예외(exception)의 발생 및 처리, 데이터베이스(database)에서의 데이터 읽기 같은 다른 부수 효과(side effect)가 있을 수 있다.
“부수 효과(side effects)”란 본질적으로, 수학적 식의 평가 모델(model)을 따르지 않는 프로그램 내 사건을 묘사하는 포괄적 용어(catch-all term)이다.

하지만 Lean에서는 프로그램이 수학적 식과 같은 방식으로 동작한다.
일단 값이 주어지면 변수는 다시 대입될 수 없다. 식을 평가한다고 해서 부수 효과가 생길 수는 없다.
두 식의 값이 같다면, 하나를 다른 하나로 바꾸더라도 프로그램이 다른 결과를 계산하지는 않는다.
그렇다고 해서 Lean으로 {lit}`Hello, world!`를 콘솔에 쓸 수 없다는 뜻은 아니지만, I/O를 수행하는 일은 같은 의미에서 Lean 사용 경험의 핵심은 아니다.
따라서 이 장은 Lean과 상호작용하면서 식을 평가하는 방법에 초점을 맞추고, 다음 장에서는 {lit}`Hello, world!` 프로그램을 작성하고 컴파일하고 실행하는 방법을 설명한다.

:::paragraph
Lean에게 식을 평가하라고 요청하려면 편집기에서 그 식 앞에 {kw}`#eval`을 쓰면 된다. 그러면 Lean이 결과를 돌려준다.
보통 결과는 {kw}`#eval` 위에 커서(cursor)나 마우스 포인터(pointer)를 올리면 확인할 수 있다.
예를 들어,

```anchor threeEval
#eval 1 + 2
```

는 다음 값

```anchorInfo threeEval
3
```

을 산출한다.

:::

:::paragraph
Lean은 산술 연산자(arithmetic operator)에 대한 일반적인 우선순위(precedence)와 결합법칙(associativity)을 따른다. 즉,

```anchor orderOfOperations
#eval 1 + 2 * 5
```

는 {anchorInfo orderOfOperationsWrong}`15`가 아니라 {anchorInfo orderOfOperations}`11`이라는 값을 산출한다.

:::

:::paragraph
일반적인 수학 표기(mathematical notation)와 대다수 프로그래밍 언어는 모두 함수(function)를 인수(argument)에 적용할 때 괄호(parenthesis)를 사용한다(예: {lit}`f(x)`). 반면 Lean은 단순히 함수를 인수 옆에 쓴다(예: {lit}`f x`).
함수 적용(function application)은 가장 흔한 연산(operation) 중 하나이므로, 간결하게 유지하는 편이 유리하다.
{anchorInfo stringAppendHello}`"Hello, Lean!"`를 계산하기 위해

```
#eval String.append("Hello, ", "Lean!")
```

라고 쓰는 대신, 다음과 같이 쓴다.

```anchor stringAppendHello
#eval String.append "Hello, " "Lean!"
```

여기서 함수의 두 인수는 공백으로 구분하여 함수 바로 옆에 적는다.
:::


:::paragraph
산술의 연산 순서 규칙 때문에 식 {anchorTerm orderOfOperationsWrong}`(1 + 2) * 5`에서 괄호가 필요한 것처럼, 함수의 인수가 다른 함수 호출(function call)로 계산되어야 할 때도 괄호가 필요하다.
예를 들어,

```anchor stringAppendNested
#eval String.append "great " (String.append "oak " "tree")
```

에서 괄호는 필수다. 그렇지 않으면 두 번째 {moduleTerm (anchor := stringAppendNested)}`String.append`는 첫 번째 함수의 인수로 해석되고, {moduleTerm (anchor := stringAppendNested)}`"oak "`과 {moduleTerm (anchor := stringAppendNested)}`"tree"`를 받는 함수로 해석되지 않기 때문이다.
먼저 안쪽 {anchorTerm stringAppendNested}`String.append` 호출의 값을 구한 다음, 그 결과를 {moduleTerm (anchor := stringAppendNested)}`"great "`에 덧붙일 수 있으며, 최종 값은 {anchorInfo stringAppendNested}`"great oak tree"`가 된다.
:::

:::paragraph
명령형 언어(imperative language)에는 흔히 두 종류의 조건식이 있다. 하나는 불리언 값(Boolean value)에 따라 어떤 명령을 수행할지 결정하는 조건문(conditional _statement_)이고, 다른 하나는 불리언 값에 따라 두 식 가운데 어느 것을 평가할지 결정하는 조건식(conditional _expression_)이다.
예를 들어 C와 C++에서 조건문은 {c}`if`와 {c}`else`로 쓰고, 조건식은 {c}`?`와 {c}`:`로 조건과 분기를 나누는 삼항 연산자(ternary operator)로 쓴다.
Python에서 조건문은 {python}`if`로 시작하고, 조건식은 {python}`if`를 중간에 둔다.
Lean은 식 지향(expression-oriented) 함수형 언어(functional language)이므로 조건문은 없고 조건식만 있다.
조건식은 {kw}`if`, {kw}`then`, {kw}`else`를 사용해 쓴다.
예를 들어,

```anchorEvalStep stringAppend 0
String.append "it is " (if 1 > 2 then "yes" else "no")
```

는 다음으로 평가된다.

```anchorEvalStep stringAppend 1
String.append "it is " (if false then "yes" else "no")
```

그리고 다시

```anchorEvalStep stringAppend 2
String.append "it is " "no"
```

로 평가되며, 마지막으로 {anchorEvalStep stringAppend 3}`"it is no"`가 된다.


:::


:::paragraph
간결함을 위해, 이런 일련의 평가 단계(evaluation step)는 때때로 화살표로 연결해 다음처럼 쓴다.

```anchorEvalSteps stringAppend
String.append "it is " (if 1 > 2 then "yes" else "no")
===>
String.append "it is " (if false then "yes" else "no")
===>
String.append "it is " "no"
===>
"it is no"
```
:::


# 마주칠 수 있는 메시지
%%%
tag := "evaluating-messages"
%%%

:::paragraph
인수가 빠진 함수 적용(function application)을 Lean에게 평가하라고 하면 오류 메시지(error message)가 발생한다.
특히 다음 예제는

```anchor stringAppendReprFunction
#eval String.append "it is "
```

꽤 긴 오류 메시지를 낸다.

```anchorError stringAppendReprFunction
타입(type)
  String → String
에 대한 `ToExpr`, `Repr`, 또는 `ToString` 인스턴스(instance)를 합성(synthesize)할 수 없습니다
```

:::

이 메시지는 Lean에서 일부 인수에만 적용된 함수가 나머지 인수를 기다리는 새 함수(function)를 반환하기 때문에 발생한다.
Lean은 사용자에게 함수를 그대로 표시할 수 없으므로, 그렇게 하라고 요청받으면 오류를 반환한다.


# 연습문제
%%%
tag := "evaluating-exercises"
%%%

다음 식의 값은 무엇인가? 먼저 손으로 계산해 보고,
그다음 Lean에 입력해 답을 확인하라.

 * {anchorTerm evalEx}`42 + 19`
 * {anchorTerm evalEx}`String.append "A" (String.append "B" "C")`
 * {anchorTerm evalEx}`String.append (String.append "A" "B") "C"`
 * {anchorTerm evalEx}`if 3 == 3 then 5 else 7`
 * {anchorTerm evalEx}`if 3 == 4 then "equal" else "not equal"`
