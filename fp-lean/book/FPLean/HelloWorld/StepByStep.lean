import VersoManual
import FPLean.Examples


open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "HelloName"

example_module Examples.HelloWorld



#doc (Manual) "단계별로 보기" =>
%%%
tag := "step-by-step"
%%%

:::paragraph
{moduleTerm}`do` 블록은 한 줄씩 실행할 수 있다.
먼저 바로 앞 절의 프로그램에서 시작하자.

```anchor block1
  let stdin ← IO.getStdin
  let stdout ← IO.getStdout
  stdout.putStrLn "How would you like to be addressed?"
  let input ← stdin.getLine
  let name := input.dropRightWhile Char.isWhitespace
  stdout.putStrLn s!"Hello, {name}!"
```
:::

# 표준 입출력
%%%
tag := "stdio"
%%%

:::paragraph
첫 줄은 {anchor line1}`let stdin ← IO.getStdin`이고, 나머지는 다음과 같다.
```anchor block2
  let stdout ← IO.getStdout
  stdout.putStrLn "How would you like to be addressed?"
  let input ← stdin.getLine
  let name := input.dropRightWhile Char.isWhitespace
  stdout.putStrLn s!"Hello, {name}!"
```
:::

{anchorTerm block2}`←`를 사용하는 {kw}`let` 문장을 실행하려면, 먼저 화살표 오른쪽의 식을 평가한다. 이 경우는 {moduleTerm}`IO.getStdin`이다.
이 식은 단순한 변수(variable)이므로, 그 값을 조회한다.
그 결과 값은 내장 원시(built-in primitive) {moduleTerm}`IO` 액션이다.
다음 단계는 이 {moduleTerm}`IO` 액션을 실행하는 것이고, 그 결과 표준 입력 스트림(standard input stream)을 나타내는 값이 얻어진다. 이 값의 타입은 {moduleTerm}`IO.FS.Stream`이다.
그다음 표준 입력은 {moduleTerm}`do` 블록의 나머지 부분에서 화살표 왼쪽의 이름, 즉 여기서는 {anchorTerm line1}`stdin`에 연결된다.

두 번째 줄 {anchor line2}`let stdout ← IO.getStdout`도 비슷하게 진행된다.
먼저 식 {moduleTerm}`IO.getStdout`을 평가하면 표준 출력(standard output)을 돌려줄 {moduleTerm}`IO` 액션이 나온다.
다음으로 이 액션을 실행해 실제 표준 출력을 얻는다.
마지막으로 이 값은 {moduleTerm}`do` 블록의 나머지 부분에서 {anchorTerm line2}`stdout`이라는 이름에 연결된다.

# 질문하기
%%%
tag := "asking-a-question"
%%%

:::paragraph
이제 {anchorTerm line1}`stdin`과 {anchorTerm line2}`stdout`을 얻었으므로, 블록의 나머지는 질문과 대답으로 이루어진다.
```anchor block3
  stdout.putStrLn "How would you like to be addressed?"
  let input ← stdin.getLine
  let name := input.dropRightWhile Char.isWhitespace
  stdout.putStrLn s!"Hello, {name}!"
```
:::

블록의 첫 번째 문장 {anchor line3}`stdout.putStrLn "How would you like to be addressed?"`는 식(expression)으로 이루어져 있다.
식을 실행하려면 먼저 그것을 평가한다.
이 경우 {moduleTerm}`IO.FS.Stream.putStrLn`의 타입은 {moduleTerm}`IO.FS.Stream → String → IO Unit`이다.
이는 스트림(stream)과 문자열(string)을 받아 {moduleTerm}`IO` 액션을 돌려주는 함수(function)라는 뜻이다.
이 식은 함수 호출을 위해 {ref "behind-the-scenes"}[접근자 표기법(accessor notation)]을 사용한다.
이 함수는 두 인수(argument), 즉 표준 출력 스트림과 문자열에 적용된다.
식의 값은 문자열과 개행 문자(newline character)를 출력 스트림에 쓸 {moduleTerm}`IO` 액션이다.
이 값을 얻은 뒤 다음 단계는 그것을 실행하는 것이며, 그 결과 문자열과 개행 문자가 실제로 {anchorTerm setup}`stdout`에 기록된다.
식만으로 이루어진 문장은 새로운 변수를 도입하지 않는다.

블록의 다음 문장은 {anchor line4}`let input ← stdin.getLine`이다.
{moduleTerm}`IO.FS.Stream.getLine`의 타입은 {moduleTerm}`IO.FS.Stream → IO String`인데, 이는 스트림에서 문자열을 돌려줄 {moduleTerm}`IO` 액션으로 가는 함수라는 뜻이다.
여기서도 다시 접근자 표기법의 예를 볼 수 있다.
이 {moduleTerm}`IO` 액션이 실행되면, 프로그램은 사용자가 완전한 한 줄의 입력을 칠 때까지 기다린다.
사용자가 “{lit}`David`”라고 입력했다고 가정하자.
그 결과 줄 {lit}`"David\n"`이 {anchorTerm block5}`input`에 연결되며, 여기서 이스케이프 시퀀스(escape sequence) {lit}`\n`은 개행 문자를 나타낸다.

```anchor block5
  let name := input.dropRightWhile Char.isWhitespace
  stdout.putStrLn s!"Hello, {name}!"
```

:::paragraph
다음 줄 {anchor line5}`let name := input.dropRightWhile Char.isWhitespace`는 {kw}`let` 문장이다.
이 프로그램의 다른 {kw}`let` 문장과 달리, 여기서는 {anchorTerm block5}`:=`를 사용하고 {anchorTerm line4}`←`를 사용하지 않는다.
이는 식이 평가되기는 하지만, 그 결과 값이 {moduleTerm}`IO` 액션일 필요는 없고 실행되지도 않는다는 뜻이다.
이 경우 {moduleTerm}`String.dropRightWhile`은 문자열과 문자(character)에 대한 술어(predicate)를 받아, 그 술어를 만족하는 문자열 끝부분의 모든 문자를 제거한 새 문자열을 돌려준다.
예를 들어

```anchorTerm dropBang (module := Examples.HelloWorld)
#eval "Hello!!!".dropRightWhile (· == '!')
```

의 결과는

```anchorInfo dropBang (module := Examples.HelloWorld)
"Hello"
```

이고,

```anchorTerm dropNonLetter (module := Examples.HelloWorld)
#eval "Hello...   ".dropRightWhile (fun c => not (c.isAlphanum))
```

의 결과는

```anchorInfo dropNonLetter (module := Examples.HelloWorld)
"Hello"
```

이며, 문자열 오른쪽의 모든 영숫자 이외 문자(non-alphanumeric character)가 제거되었다.
프로그램의 현재 줄에서는 공백 문자(whitespace character)들(개행 포함)이 입력 문자열 오른쪽에서 제거되어, {moduleTerm (module := Examples.HelloWorld)}`"David"`가 얻어진다. 이 값은 블록의 나머지 부분에서 {anchorTerm block5}`name`에 연결된다.
:::

# 사용자에게 인사하기
%%%
tag := "greeting"
%%%

:::paragraph
{moduleTerm}`do` 블록에서 이제 실행할 것은 문장 하나만 남았다.
```anchor line6
  stdout.putStrLn s!"Hello, {name}!"
```
:::

{anchorTerm line6}`putStrLn`의 문자열 인수는 문자열 보간(string interpolation)으로 구성되며, 그 결과 문자열은 {moduleTerm (module := Examples.HelloWorld)}`"Hello, David!"`가 된다.
이 문장은 식이므로, 표준 출력에 개행과 함께 이 문자열을 출력할 {moduleTerm}`IO` 액션을 만들어 내도록 평가된다.
식이 평가된 뒤, 결과 {moduleTerm}`IO` 액션이 실행되고, 그 결과 인사말이 출력된다.

# 값으로서의 {lit}`IO` 액션
%%%
tag := "actions-as-values"
%%%


위 설명만 보면, 식을 평가하는 것과 {moduleTerm}`IO` 액션을 실행하는 것을 왜 구분해야 하는지 이해하기 어려울 수 있다.
결국 각 액션은 만들어지자마자 곧바로 실행되기 때문이다.
다른 언어처럼, 그냥 평가 도중에 효과를 수행하면 안 되는 이유는 무엇일까?

답은 두 가지다.
첫째, 평가와 실행을 분리하면 프로그램은 어떤 함수(function)가 부수 효과를 가질 수 있는지 명시적으로 드러내야 한다.
효과가 없는 프로그램 부분은 프로그래머의 머릿속에서든 Lean의 형식적 증명(formal proof) 기능을 통해서든 수학적 추론(mathematical reasoning)에 훨씬 더 잘 맞기 때문에, 이런 분리는 버그를 피하는 데 도움이 된다.
둘째, 모든 {moduleTerm}`IO` 액션이 생성되는 즉시 실행될 필요는 없다.
액션을 수행하지 않고도 언급할 수 있다는 능력 덕분에, 보통의 함수도 제어 구조(control structure)로 사용할 수 있다.

:::paragraph
예를 들어 함수 {anchorName twice (module:=Examples.HelloWorld)}`twice`는 {moduleTerm}`IO` 액션 하나를 인수로 받아, 그 인수 액션을 두 번 실행하는 새 액션을 돌려준다.

```anchor twice (module := Examples.HelloWorld)
def twice (action : IO Unit) : IO Unit := do
  action
  action
```

다음 실행은

```anchorTerm twiceShy (module := Examples.HelloWorld)
twice (IO.println "shy")
```

다음이 출력되게 만든다.

```anchorInfo twiceShy (module := Examples.HelloWorld)
shy
shy
```

이 아이디어는 기저 액션(underlying action)을 임의의 횟수만큼 실행하는 버전으로 일반화할 수 있다.

```anchor nTimes (module := Examples.HelloWorld)
def nTimes (action : IO Unit) : Nat → IO Unit
  | 0 => pure ()
  | n + 1 => do
    action
    nTimes action n
```
:::

:::paragraph
{moduleTerm (module := Examples.HelloWorld)}`Nat.zero`에 대한 기저 경우(base case)의 결과는 {moduleTerm (module := Examples.HelloWorld)}`pure ()`이다.
함수 {moduleTerm (module := Examples.HelloWorld)}`pure`는 부수 효과가 없는 {moduleTerm (module := Examples.HelloWorld)}`IO` 액션을 만들지만, 자신의 인수를 반환한다. 여기서는 {moduleTerm (module := Examples.HelloWorld)}`Unit`의 생성자가 그 인수다.
아무 일도 하지 않고 별다른 값도 돌려주지 않는 액션으로서, {moduleTerm (module := Examples.HelloWorld)}`pure ()`은 한편으로는 지극히 심심하고 또 한편으로는 매우 유용하다.
재귀 단계(recursive step)에서는 {moduleTerm (module := Examples.HelloWorld)}`do` 블록을 사용해 먼저 {moduleTerm (module := Examples.HelloWorld)}`action`을 실행하고, 그다음 재귀 호출의 결과를 실행하는 액션을 만든다.
{anchor nTimes3 (module := Examples.HelloWorld)}`#eval nTimes (IO.println "Hello") 3`을 실행하면 다음 출력이 나온다.

```anchorInfo nTimes3 (module := Examples.HelloWorld)
Hello
Hello
Hello
```

:::

:::paragraph
함수를 제어 구조로 사용하는 것 외에도, {moduleTerm (module := Examples.HelloWorld)}`IO` 액션이 일급(first-class) 값이라는 사실은 그것들을 나중에 실행하기 위해 데이터 구조(data structure)에 저장할 수 있음을 뜻한다.
예를 들어 함수 {moduleName (module := Examples.HelloWorld)}`countdown`은 {moduleTerm (module := Examples.HelloWorld)}`Nat`을 받아, 각 {moduleTerm (module := Examples.HelloWorld)}`Nat`마다 하나씩 아직 실행되지 않은 {moduleTerm (module := Examples.HelloWorld)}`IO` 액션의 리스트(list)를 반환한다.

```anchor countdown (module := Examples.HelloWorld)
def countdown : Nat → List (IO Unit)
  | 0 => [IO.println "Blast off!"]
  | n + 1 => IO.println s!"{n + 1}" :: countdown n
```

이 함수는 부수 효과가 전혀 없으며, 아무것도 출력하지 않는다.
예를 들어 인수에 적용한 뒤, 결과 액션 리스트의 길이를 확인할 수 있다.

```anchor from5  (module := Examples.HelloWorld)
def from5 : List (IO Unit) := countdown 5
```

이 리스트에는 원소가 여섯 개 들어 있다. 각 숫자에 대해 하나씩, 그리고 0에 대해 {moduleTerm (module := Examples.HelloWorld)}`"Blast off!"` 액션이 하나 더 있기 때문이다.

```anchorTerm from5length (module := Examples.HelloWorld)
#eval from5.length
```

```anchorInfo from5length (module := Examples.HelloWorld)
6
```

:::

:::paragraph
함수 {moduleTerm (module := Examples.HelloWorld)}`runActions`는 액션들의 리스트를 받아, 그것들을 순서대로 모두 실행하는 하나의 액션을 구성한다.

```anchor runActions (module := Examples.HelloWorld)
def runActions : List (IO Unit) → IO Unit
  | [] => pure ()
  | act :: actions => do
    act
    runActions actions
```

그 구조는 본질적으로 {moduleName (module := Examples.HelloWorld)}`nTimes`와 같다.
차이는 각 {moduleName (module := Examples.HelloWorld)}`Nat.succ`마다 하나의 액션을 실행하는 대신, 각 {moduleName (module := Examples.HelloWorld)}`List.cons` 아래에 들어 있는 액션을 실행한다는 점이다.
마찬가지로 {moduleName (module := Examples.HelloWorld)}`runActions` 자체가 액션들을 직접 실행하는 것은 아니다.
대신 그것들을 실행할 새 액션을 만들고, 그 액션은 {moduleName (module := Examples.HelloWorld)}`main`의 일부로 실행될 위치에 놓여야 한다.

```anchor main (module := Examples.HelloWorld)
def main : IO Unit := runActions from5
```

이 프로그램을 실행하면 다음 출력이 나온다.

```commands countdownFromFive ""
$ countdown
5
4
3
2
1
Blast off!
```

:::

:::paragraph
이 프로그램이 실행될 때 무슨 일이 일어날까?
첫 단계는 {moduleName (module := Examples.HelloWorld)}`main`을 평가하는 것이다. 과정은 다음과 같다.

```anchorEvalSteps evalMain  (module := Examples.HelloWorld)
main
===>
runActions from5
===>
runActions (countdown 5)
===>
runActions
  [IO.println "5",
   IO.println "4",
   IO.println "3",
   IO.println "2",
   IO.println "1",
   IO.println "Blast off!"]
===>
do IO.println "5"
   IO.println "4"
   IO.println "3"
   IO.println "2"
   IO.println "1"
   IO.println "Blast off!"
   pure ()
```

결과 {moduleTerm (module := Examples.HelloWorld)}`IO` 액션은 {moduleTerm (module := Examples.HelloWorld)}`do` 블록이다.
그다음 {moduleTerm (module := Examples.HelloWorld)}`do` 블록의 각 단계가 한 번에 하나씩 실행되어, 예상한 출력이 생성된다.
마지막 단계 {moduleTerm (module := Examples.HelloWorld)}`pure ()`에는 아무 효과도 없으며, 이는 {moduleTerm (module := Examples.HelloWorld)}`runActions` 정의에 기저 경우가 필요하기 때문에 들어 있을 뿐이다.
:::

# 연습문제
%%%
tag := "step-by-step-exercise"
%%%

:::paragraph
다음 프로그램의 실행을 종이에 한 단계씩 써 보라.

```anchor ExMain (module := Examples.HelloWorld)
def main : IO Unit := do
  let englishGreeting := IO.println "Hello!"
  IO.println "Bonjour!"
  englishGreeting
```

프로그램 실행을 따라가면서, 언제 식(expression)이 평가되고 있는지, 언제 {moduleTerm (module := Examples.HelloWorld)}`IO` 액션이 실행되고 있는지를 구분해 보라.
{moduleTerm (module := Examples.HelloWorld)}`IO` 액션을 실행했을 때 부수 효과가 생기면 그것도 적어 두어라.
그다음 Lean으로 프로그램을 실제로 실행해, 부수 효과에 대한 자신의 예측이 맞았는지 확인하라.
:::
