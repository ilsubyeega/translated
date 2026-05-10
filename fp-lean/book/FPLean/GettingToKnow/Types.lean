import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

example_module Examples.Intro

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Intro"


#doc (Manual) "타입" =>
%%%
tag := "getting-to-know-types"
%%%

타입(type)은 프로그램(program)을 그것이 계산할 수 있는 값(value)에 따라 분류한다. 타입은 프로그램에서 여러 역할(role)을 수행한다.

 1. 타입은 컴파일러(compiler)가 값의 메모리 내 표현(in-memory representation)에 대해 결정을 내릴 수 있게 해 준다.

 2. 타입은 프로그래머(programmer)가 자신의 의도를 다른 사람에게 전달하도록 도와주며, 함수(function)의 입력(input)과 출력(output)에 대한 가벼운 명세(specification) 역할을 한다.
    컴파일러는 프로그램이 이 명세를 따르도록 보장한다.

 3. 타입은 숫자와 문자열을 더하는 것과 같은 여러 잠재적 실수(potential mistake)를 막아 주며, 따라서 프로그램에 필요한 테스트(test)의 수를 줄여 준다.

 4. 타입은 Lean 컴파일러가 상용구(boilerplate)를 줄여 줄 수 있는 보조 코드(auxiliary code)의 생성을 자동화하도록 도와준다.

Lean의 타입 시스템(type system)은 유난히 표현력이 풍부하다.
타입은 “이 정렬 함수(sorting function)는 입력의 순열(permutation)을 반환한다”와 같은 강한 명세와, “이 함수는 인수의 값에 따라 서로 다른 반환 타입(return type)을 가진다”와 같은 유연한 명세를 표현할 수 있다.
타입 시스템은 심지어 수학적 정리(theorem)를 증명(prove)하기 위한 완전한 논리(logic)로도 사용할 수 있다.
하지만 이런 최첨단(cutting-edge) 표현력 때문에 더 단순한 타입이 불필요해지는 것은 아니며, 그러한 단순한 타입을 이해하는 일은 더 고급 기능(advanced feature)을 사용하는 전제 조건(prerequisite)이다.

:::paragraph
Lean의 모든 프로그램은 반드시 타입을 가져야 한다. 특히 모든 식(expression)은 평가되기 전에 타입을 가져야 한다. 지금까지의 예제에서는 Lean이 스스로 타입을 찾아낼 수 있었지만,
때로는 타입을 직접 제공해야 한다. 이는 괄호 안에서 콜론 연산자(colon operator)를 사용해 수행한다.

```anchor onePlusTwoEval
#eval (1 + 2 : Nat)
```


여기서 {anchorName onePlusTwoEval}`Nat`은 _자연수(natural number)_ 의 타입이며, 임의 정밀도(arbitrary-precision)를 가지는 부호 없는 정수(unsigned integer)이다.
Lean에서 {anchorName onePlusTwoEval}`Nat`은 음이 아닌 정수 리터럴(integer literal)의 기본 타입(default type)이다.
하지만 이 기본 타입이 항상 최선인 것은 아니다.
C에서는 뺄셈 결과가 0보다 작아질 경우, 부호 없는 정수(unsigned integer)는 언더플로(underflow)를 일으켜 표현 가능한 가장 큰 수가 된다.
하지만 {anchorName onePlusTwoEval}`Nat`은 임의로 큰 부호 없는 수를 표현할 수 있으므로, 언더플로될 “가장 큰 수”가 존재하지 않는다.
따라서 {anchorName onePlusTwoEval}`Nat`에서의 뺄셈은 결과가 음수가 되었을 상황에서는 {anchorName Nat}`zero`를 반환한다.
예를 들어,

```anchor oneMinusTwoEval
#eval (1 - 2 : Nat)
```

은 {lit}`-1`이 아니라 {anchorInfo oneMinusTwoEval}`0`으로 평가된다.
음의 정수(negative integer)를 표현할 수 있는 타입을 사용하려면, 그 타입을 직접 지정하면 된다.

```anchor oneMinusTwoIntEval
#eval (1 - 2 : Int)
```

이 타입에서는 예상대로 결과가 {anchorInfo oneMinusTwoIntEval}`-1`이 된다.
:::

:::paragraph
식의 값을 계산하지 않고 타입만 확인하려면 {kw}`#eval` 대신 {kw}`#check`를 사용한다. 예를 들어,

```anchor oneMinusTwoIntType
#check (1 - 2 : Int)
```

은 실제로 뺄셈을 수행하지 않고 {anchorInfo oneMinusTwoIntType}`1 - 2 : Int`를 보고한다.
:::

:::paragraph
프로그램에 타입을 부여할 수 없으면 {kw}`#check`와 {kw}`#eval` 모두에서 오류(error)가 반환된다. 예를 들어,

```anchor stringAppendList
#check String.append ["hello", " "] "world"
```

의 출력은

```anchorError stringAppendList
적용(application) 타입이 맞지 않습니다. 인수(argument)
  ["hello", " "]
의 타입은
  List String
이지만 기대되는 타입은
  String
입니다. 다음 적용에서:
  String.append ["hello", " "]
```

이다. 이는 {anchorName stringAppendList}`String.append`의 첫 번째 인수는 문자열(string)이어야 하는데, 문자열 목록(list of strings)이 대신 제공되었기 때문이다.
:::
