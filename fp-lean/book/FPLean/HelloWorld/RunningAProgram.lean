import VersoManual
import FPLean.Examples


open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"

set_option verso.exampleModule "HelloName"

example_module Hello

#doc (Manual) "프로그램 실행하기" =>
%%%
tag := "running-a-program"
%%%

:::paragraph
Lean 프로그램을 실행하는 가장 단순한 방법은 Lean 실행 파일(executable)의 {lit}`--run` 옵션(option)을 사용하는 것이다.
{lit}`Hello.lean`이라는 파일을 만들고 다음 내용을 입력하라.

```module (module:=Hello)
def main : IO Unit := IO.println "Hello, world!"
```
:::

:::paragraph
그다음 명령행(command line)에서 다음을 실행한다.

{command hello "simple-hello" "lean --run Hello.lean"}

프로그램은 {commandOut hello}`lean --run Hello.lean`을 표시하고 종료한다.
:::



# 인사말의 해부
%%%
tag := "hello-world-parts"
%%%

Lean을 {lit}`--run` 옵션과 함께 호출하면 프로그램의 {lit}`main` 정의를 실행한다.
명령행 인수를 받지 않는 프로그램에서 {moduleName (module := Hello)}`main`의 타입은 {moduleTerm}`IO Unit`이어야 한다.
이는 {moduleName (module := Hello)}`main`이 함수(function)가 아니라는 뜻이다. 타입에 화살표({lit}`→`)가 없기 때문이다.
{moduleTerm}`main`은 부수 효과(side effect)를 가진 함수라기보다는, 수행될 효과(effect)에 대한 설명(description)으로 이루어져 있다.

{ref "polymorphism"}[바로 앞 장]에서 논의했듯이, {moduleTerm}`Unit`은 가장 단순한 귀납형(inductive type)이다.
인수를 받지 않는 {moduleTerm}`unit`이라는 생성자(constructor)를 하나만 가진다.
C 계열 전통의 언어에는 아무 값도 반환하지 않는 {CSharp}`void` 함수라는 개념이 있다.
Lean에서는 모든 함수가 인수를 받고 값을 반환하며, 흥미로운 인수나 반환값이 없다는 사실은 {moduleTerm}`Unit` 타입을 사용해 나타낼 수 있다.
{moduleTerm}`Bool`이 정보 1비트(bit)를 나타낸다면, {moduleTerm}`Unit`은 정보 0비트를 나타낸다.

{moduleTerm}`IO α`는 실행되었을 때 예외(exception)를 던지거나 타입 {moduleTerm}`α`의 값을 반환하는 프로그램의 타입이다.
실행 중에 이 프로그램은 부수 효과를 일으킬 수 있다.
이런 프로그램을 {moduleTerm}`IO` _액션(action)_ 이라고 부른다.
Lean은 식(expression)의 _평가(evaluation)_ 와 {anchorTerm sig}`IO` 액션의 _실행(execution)_ 을 구분한다.
평가는 변수(variable)에 대한 값 치환(substitution)과 부수 효과 없는 부분식(sub-expression)의 축약(reduction)이라는 수학적 모델을 엄격히 따르지만, {anchorTerm sig}`IO` 액션의 실행은 외부 시스템(external system)에 의존해 세계(world)와 상호작용한다.
{moduleTerm}`IO.println`은 문자열(string)에서 {moduleTerm}`IO` 액션으로 가는 함수로, 실행되면 주어진 문자열을 표준 출력(standard output)에 쓴다.
이 액션은 문자열을 출력하는 동안 환경(environment)으로부터 흥미로운 정보를 읽지 않으므로, {moduleTerm}`IO.println`의 타입은 {moduleTerm}`String → IO Unit`이다.
만약 무엇인가 흥미로운 값을 반환했다면, 그것은 {moduleTerm}`IO` 액션이 {moduleTerm}`Unit`이 아닌 다른 타입을 가짐으로써 드러났을 것이다.



# 함수형 프로그래밍과 효과
%%%
tag := "fp-effects"
%%%

Lean의 계산 모델(model of computation)은 수학적 식의 평가에 기반하며, 여기서 변수는 정확히 하나의 값을 가지며 그 값은 시간에 따라 변하지 않는다.
식의 평가 결과는 변하지 않으며, 같은 식을 다시 평가해도 언제나 같은 결과가 나온다.

반면 유용한 프로그램은 세계와 상호작용해야 한다.
입력(input)도 출력(output)도 하지 않는 프로그램은 사용자에게 데이터를 물을 수 없고, 디스크에 파일을 만들 수도 없으며, 네트워크 연결(network connection)을 열 수도 없다.
Lean은 자기 자신으로 작성되어 있고, Lean 컴파일러는 분명 파일을 읽고, 파일을 만들고, 텍스트 편집기와 상호작용한다.
그렇다면 같은 식이 언제나 같은 결과를 내는 언어가, 시간이 지나면서 내용이 바뀔 수 있는 디스크의 파일을 읽는 프로그램을 어떻게 지원할 수 있을까?

이 겉보기 모순(apparent contradiction)은 부수 효과를 조금 다르게 생각하면 풀 수 있다.
커피와 샌드위치를 파는 카페(café)를 상상해 보자.
이 카페에는 두 명의 직원이 있다. 주문을 실제로 처리하는 요리사(cook)와, 손님과 상호작용하며 주문표를 전달하는 카운터 직원(counter worker)이다.
요리사는 무뚝뚝한 사람이라 바깥세상과 접촉하는 것을 정말 싫어하지만, 가게의 명성에 걸맞게 음식과 음료를 일관되게 내놓는 데는 아주 능숙하다.
하지만 그렇게 하려면 조용한 환경이 필요하고, 대화로 방해받아서는 안 된다.
카운터 직원은 친절하지만 주방에서는 완전히 서툴다.
손님은 카운터 직원과 상호작용하고, 카운터 직원은 실제 요리는 모두 요리사에게 맡긴다.
요리사가 손님에게 알레르기 여부를 확인해야 하는 것처럼 질문이 생기면, 작은 쪽지를 카운터 직원에게 보내고, 카운터 직원은 손님과 상호작용한 뒤 결과가 적힌 쪽지를 다시 요리사에게 전달한다.

이 비유에서 요리사는 Lean 언어다.
주문을 받으면 요리사는 요청된 것을 충실하고 일관되게 내놓는다.
카운터 직원은 세계와 상호작용하며 결제를 받고, 음식을 내어 주고, 손님과 대화할 수 있는 주변 실행 시간 시스템(run-time system, RTS)이다.
이 두 직원은 함께 식당의 모든 기능을 제공하지만, 각자가 가장 잘하는 일을 맡도록 책임(responsibility)이 나뉘어 있다.
손님을 주방에서 떼어 놓으면 요리사가 정말 훌륭한 커피와 샌드위치를 만드는 데 집중할 수 있듯이, Lean이 부수 효과를 갖지 않는다는 사실은 프로그램을 형식적 수학 증명(formal mathematical proof)의 일부로 사용할 수 있게 해 준다.
또한 구성 요소(component) 사이에 미묘한 결합(coupling)을 만들어 내는 숨은 상태 변화(hidden state change)가 없으므로, 프로그래머가 프로그램의 각 부분을 서로 독립적으로 이해하는 데도 도움이 된다.
요리사의 쪽지는 Lean 식을 평가해 생성된 {moduleTerm}`IO` 액션을 나타내며, 카운터 직원의 답장은 효과에서 되돌아오는 값(value)이다.

이 부수 효과 모델은 Lean 언어, 그 컴파일러, 실행 시간 시스템 전체가 실제로 동작하는 방식과 꽤 비슷하다.
C로 작성된 실행 시간 시스템의 원시 기능(primitive)이 모든 기본 효과를 구현한다.
프로그램을 실행할 때 RTS는 {moduleTerm}`main` 액션을 호출하고, 이 액션은 RTS가 실행할 새로운 {moduleTerm}`IO` 액션을 되돌려 준다.
RTS는 이 액션들을 실행하면서, 계산을 수행하기 위해 사용자의 Lean 코드에 처리를 위임한다.
Lean의 내부 관점(internal perspective)에서 프로그램은 부수 효과가 없으며, {moduleTerm}`IO` 액션은 그저 수행할 작업(task)에 대한 설명일 뿐이다.
프로그램 사용자(user)의 외부 관점(external perspective)에서는, 프로그램의 핵심 논리(core logic)에 대한 인터페이스(interface)를 만드는 부수 효과의 층(layer)이 존재한다.


# 실제 세계의 함수형 프로그래밍
%%%
tag := "fp-world-passing"
%%%


Lean에서 부수 효과를 생각하는 또 다른 유용한 방식은 {moduleTerm}`IO` 액션을 세계 전체를 인수로 받아, 값과 새로운 세계를 함께 돌려주는 함수로 보는 것이다.
이 경우 표준 입력에서 한 줄의 텍스트를 읽는 일 _자체가_ 순수 함수(pure function)가 된다. 매번 다른 세계가 인수로 주어지기 때문이다.
표준 출력에 한 줄의 텍스트를 쓰는 일도 순수 함수가 된다. 함수가 돌려주는 세계가 시작할 때의 세계와 다르기 때문이다.
물론 프로그램은 세계를 다시 사용하지도 않고, 새로운 세계를 반환하지 않아서도 안 된다. 그렇게 되면 시간 여행(time travel)이나 세상의 종말(end of the world)에 해당할 것이기 때문이다.
신중한 추상화 경계(abstraction boundary)를 두면 이런 스타일의 프로그래밍을 안전하게 만들 수 있다.
모든 원시 {moduleTerm}`IO` 액션이 세계 하나를 받아 새 세계 하나를 돌려주고, 이 불변식(invariant)을 보존하는 도구로만 이들을 결합할 수 있다면, 문제는 생기지 않는다.

이 모델은 실제로 그대로 구현할 수는 없다.
우주 전체를 Lean 값으로 바꾸어 메모리에 올릴 수는 없기 때문이다.
하지만 세계를 나타내는 추상 토큰(abstract token)을 사용하는 변형 모델은 구현할 수 있다.
프로그램이 시작될 때 세계 토큰(world token)이 주어진다.
이 토큰은 IO 원시 기능들에 전달되고, 그들이 돌려준 토큰 역시 다음 단계로 전달된다.
프로그램이 끝나면 토큰은 운영체제(operating system)로 반환된다.

이 부수 효과 모델은 Lean 내부에서, RTS가 수행할 작업 설명으로서의 {moduleTerm}`IO` 액션이 어떻게 표현되는지를 잘 설명한다.
실제 세계를 변형하는 함수들은 추상화 장벽(abstraction barrier) 뒤에 있다.
그러나 실제 프로그램은 보통 효과 하나로 이루어져 있지 않고, 효과의 연쇄(sequence of effects)로 이루어진다.
프로그램이 여러 효과를 사용할 수 있게 하기 위해, Lean에는 {kw}`do` 표기법이라는 부분 언어(sub-language)가 있어서, 이 원시 {moduleTerm}`IO` 액션들을 안전하게 합성해 더 크고 유용한 프로그램으로 만들 수 있다.

# {anchorName all}`IO` 액션 결합하기
%%%
tag := "combining-io-actions"
%%%

대부분의 유용한 프로그램은 출력을 만들 뿐 아니라 입력도 받는다.
더 나아가 입력에 따라 결정을 내리며, 입력 데이터를 계산의 일부로 사용하기도 한다.
다음 프로그램 {lit}`HelloName.lean`은 사용자에게 이름을 물은 뒤 인사한다.

```module (anchor:=all)
def main : IO Unit := do
  let stdin ← IO.getStdin
  let stdout ← IO.getStdout

  stdout.putStrLn "How would you like to be addressed?"
  let input ← stdin.getLine
  let name := input.dropRightWhile Char.isWhitespace

  stdout.putStrLn s!"Hello, {name}!"
```

이 프로그램에서 {anchorName all}`main` 액션은 {kw}`do` 블록(block)으로 이루어진다.
이 블록은 _문장(statement)_ 의 나열을 담고 있으며, 이 문장들은 {kw}`let`으로 도입되는 지역 변수(local variable)일 수도 있고 실행될 액션일 수도 있다.
SQL을 데이터베이스와 상호작용하기 위한 특수 목적 언어(special-purpose language)로 볼 수 있듯이, {kw}`do` 문법은 명령형 프로그램(imperative program)을 모델링하기 위해 Lean 내부에 내장된 특수 목적 부분 언어로 볼 수 있다.
{kw}`do` 블록으로 만들어진 {anchorName all}`IO` 액션은 문장들을 순서대로 실행함으로써 실행된다.

이 프로그램 역시 앞선 프로그램과 같은 방식으로 실행할 수 있다.

{command helloName "hello-name" "expect -f ./run" (show := "lean --run HelloName.lean")}

사용자가 {lit}`David`라고 응답했다면, 프로그램과의 상호작용(interaction) 세션은 다음과 같다.

```commandOut helloName "expect -f ./run"
How would you like to be addressed?
David
Hello, David!
```

타입 시그니처(type signature) 줄은 {lit}`Hello.lean`의 것과 같다.
```module (anchor:=sig)
def main : IO Unit := do
```
유일한 차이는 마지막에 {moduleTerm}`do` 키워드가 붙어 있다는 점이며, 이것이 명령(command)들의 연속(sequence)을 시작한다.
{kw}`do` 키워드 뒤에서 들여쓰기된 각 줄은 모두 같은 명령열의 일부다.

처음 두 줄,
```module (anchor:=setup)
  let stdin ← IO.getStdin
  let stdout ← IO.getStdout
```

은 라이브러리 액션 {moduleTerm (anchor := setup)}`IO.getStdin`과 {moduleTerm (anchor := setup)}`IO.getStdout`를 각각 실행하여 {moduleTerm (anchor := setup)}`stdin`과 {moduleTerm (anchor := setup)}`stdout` 핸들(handle)을 가져온다.
{moduleTerm}`do` 블록에서 {moduleTerm}`let`은 보통 식에서와는 약간 다른 의미를 가진다.
보통 식에서 {moduleTerm}`let`의 지역 정의는 바로 뒤따르는 하나의 식에서만 사용할 수 있다.
하지만 {moduleTerm}`do` 블록에서는 {moduleTerm}`let`으로 도입된 지역 바인딩(local binding)이 다음 한 문장뿐 아니라 블록의 나머지 모든 문장에서 사용 가능하다.
또한 {moduleTerm}`let`은 보통 {lit}`:=`를 사용해 이름과 정의를 연결하지만, {moduleTerm}`do` 안의 일부 {moduleTerm}`let` 바인딩은 대신 왼쪽 화살표({lit}`←` 또는 {lit}`<-`)를 사용한다.
화살표를 사용한다는 것은 오른쪽 식의 값이 실행되어야 할 {moduleTerm}`IO` 액션이며, 그 액션의 실행 결과가 지역 변수에 저장된다는 뜻이다.
즉, 화살표 오른쪽의 식이 타입 {moduleTerm}`IO α`를 가진다면, 블록의 나머지 부분에서 그 변수의 타입은 {moduleTerm}`α`가 된다.
{moduleTerm (anchor := setup)}`IO.getStdin`과 {moduleTerm (anchor := setup)}`IO.getStdout`이 {moduleTerm (anchor := sig)}`IO` 액션인 이유는, 프로그램 안에서 {moduleTerm (anchor := setup)}`stdin`과 {moduleTerm (anchor := setup)}`stdout`을 지역적으로 재정의(override)할 수 있게 하기 위해서이며, 이는 때때로 편리하다.
C처럼 전역 변수(global variable)였다면 의미 있게 재정의할 방법이 없겠지만, {moduleName}`IO` 액션은 실행될 때마다 서로 다른 값을 돌려줄 수 있다.

{moduleTerm}`do` 블록의 다음 부분은 사용자에게 이름을 묻는 역할을 한다.

```module (anchor:=question)
  stdout.putStrLn "How would you like to be addressed?"
  let input ← stdin.getLine
  let name := input.dropRightWhile Char.isWhitespace
```

첫 줄은 질문을 {moduleTerm (anchor := setup)}`stdout`에 쓰고, 둘째 줄은 {moduleTerm (anchor := setup)}`stdin`에서 입력을 요청하며, 셋째 줄은 입력 줄에서 맨 뒤의 개행(newline) 문자와 그 밖의 후행 공백(trailing whitespace)을 제거한다.
{moduleTerm (anchor := question)}`name`의 정의가 {lit}`←`가 아니라 {lit}`:=`를 사용하는 이유는, {moduleTerm}`String.dropRightWhile`이 {moduleTerm (anchor := sig)}`IO` 액션이 아니라 문자열에 대한 일반 함수이기 때문이다.

마지막으로 프로그램의 마지막 줄은 다음과 같다.
```module (anchor:=answer)
  stdout.putStrLn s!"Hello, {name}!"
```
이는 {ref "string-interpolation"}[문자열 보간(string interpolation)]을 사용해 주어진 이름을 인사 문자열에 삽입하고, 그 결과를 {moduleTerm (anchor := setup)}`stdout`에 쓴다.
