import VersoManual
import FPLean.Examples


open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "FelineLib"


#doc (Manual) "추가 편의 기능" =>
%%%
tag := "hello-world-conveniences"
%%%

# 중첩 액션
%%%
tag := "nested-actions"
%%%

:::paragraph
{lit}`feline`의 많은 함수에는 {anchorName dump}`IO` 액션의 결과에 이름을 붙인 뒤, 그 이름을 곧바로 단 한 번만 사용하는 반복 패턴이 나타난다.
예를 들어 {moduleName}`dump`에서는 다음과 같다.
```anchor dump
partial def dump (stream : IO.FS.Stream) : IO Unit := do
  let buf ← stream.read bufsize
  if buf.isEmpty then
    pure ()
  else
    let stdout ← IO.getStdout
    stdout.write buf
    dump stream
```

여기서 이 패턴은 {moduleName (anchor:=stdoutBind)}`stdout`에 대해 나타난다.
```anchor stdoutBind
    let stdout ← IO.getStdout
    stdout.write buf
```

비슷하게 {moduleName}`fileStream`에도 다음 조각(snippet)이 들어 있다.
```anchor fileExistsBind
  let fileExists ← filename.pathExists
  if not fileExists then
```
:::

:::paragraph
Lean이 {moduleTerm}`do` 블록을 컴파일할 때, 괄호 바로 아래에 왼쪽 화살표가 있는 식은 가장 가까운 바깥 {moduleTerm}`do`로 끌어올려지고(lift), 그 결과는 고유한 이름(unique name)에 바인딩(binding)된다.
그런 다음 이 고유한 이름이 원래 식이 있던 자리를 대체한다.
즉, {moduleName (module := Examples.Cat)}`dump`는 다음처럼도 쓸 수 있다.

```anchor dump (module:=Examples.Cat)
partial def dump (stream : IO.FS.Stream) : IO Unit := do
  let buf ← stream.read bufsize
  if buf.isEmpty then
    pure ()
  else
    (← IO.getStdout).write buf
    dump stream
```

이 버전의 {anchorName dump (module := Examples.Cat)}`dump`는 한 번만 쓰이는 이름을 도입하지 않으므로, 프로그램을 크게 단순화할 수 있다.
중첩된 식 문맥(expression context)에서 Lean이 끌어올리는 {moduleName (module := Examples.Cat)}`IO` 액션을 _중첩 액션(nested action)_ 이라고 부른다.
:::

:::paragraph
{moduleName (module := Examples.Cat)}`fileStream`도 같은 기법으로 단순화할 수 있다.

```anchor fileStream (module := Examples.Cat)
def fileStream (filename : System.FilePath) : IO (Option IO.FS.Stream) := do
  if not (← filename.pathExists) then
    (← IO.getStderr).putStrLn s!"File not found: {filename}"
    pure none
  else
    let handle ← IO.FS.Handle.mk filename IO.FS.Mode.read
    pure (some (IO.FS.Stream.ofHandle handle))
```

이 경우 {anchorName fileStream (module := Examples.Cat)}`handle`의 지역 이름도 중첩 액션을 사용해 제거할 수 있었지만, 그렇게 하면 결과 식(expression)이 길고 복잡해졌을 것이다.
중첩 액션을 사용하는 것이 흔히 좋은 스타일(style)이기는 하지만, 중간 결과(intermediate result)에 이름을 붙이는 편이 여전히 도움이 되는 경우도 있다.
:::

하지만 중첩 액션은 주변 {moduleTerm (module := Examples.Cat)}`do` 블록 안에 나타나는 {moduleName (module := Examples.Cat)}`IO` 액션에 대한 더 짧은 표기법(shorter notation)일 뿐이라는 점을 기억하는 것이 중요하다.
이들을 실행하는 데 수반되는 부수 효과(side effect)는 여전히 같은 순서로 일어나며, 부수 효과의 실행이 식의 평가와 섞여(interspersed) 일어나는 것은 아니다.
따라서 중첩 액션은 {kw}`if`의 분기(branch) 안에서는 끌어올릴 수 없다.

이 점이 왜 혼란스러울 수 있는지 보여 주는 예로, 실행되었음을 세상에 알린 뒤 데이터를 반환하는 다음 보조 정의(helper definition)들을 생각해 보자.

```anchor getNumA (module := Examples.Cat)
def getNumA : IO Nat := do
  (← IO.getStdout).putStrLn "A"
  pure 5
```

```anchor getNumB (module := Examples.Cat)
def getNumB : IO Nat := do
  (← IO.getStdout).putStrLn "B"
  pure 7
```

이 정의들은 더 복잡한 {anchorName getNumB (module:=Examples.Cat)}`IO` 코드, 예를 들어 사용자 입력 검증(validate), 데이터베이스 읽기, 파일 열기 등을 대신하는 예시로 생각하면 된다.

숫자 A가 5이면 {moduleTerm (module := Examples.Cat)}`0`을, 그렇지 않으면 숫자 B를 출력하는 프로그램은 다음처럼 작성할 수 있을 것 같다.

```anchor testEffects (module := Examples.Cat)
def test : IO Unit := do
  let a : Nat := if (← getNumA) == 5 then 0 else (← getNumB)
  (← IO.getStdout).putStrLn s!"The answer is {a}"
```

이 프로그램은 사실 다음과 동등하다.

```anchor testEffectsExpanded (module := Examples.Cat)
def test : IO Unit := do
  let x ← getNumA
  let y ← getNumB
  let a : Nat := if x == 5 then 0 else y
  (← IO.getStdout).putStrLn s!"The answer is {a}"
```

즉, {moduleName (module := Examples.Cat)}`getNumA`의 결과가 {moduleTerm (module := Examples.Cat)}`5`와 같은지와 무관하게 {moduleName (module := Examples.Cat)}`getNumB`도 실행된다.
이런 혼란을 막기 위해, 그 자체가 {moduleTerm (module := Examples.Cat)}`do`의 한 줄이 아닌 {kw}`if` 안에서는 중첩 액션이 허용되지 않으며, 그 결과 다음 오류 메시지가 나온다.

```anchorError testEffects (module := Examples.Cat)
`(<- ...)`의 잘못된 사용입니다. 'do' 식 안에 중첩되어 있어야 합니다
```


# {lit}`do`를 위한 유연한 레이아웃
%%%
tag := "do-layout-syntax"
%%%

Lean에서 {moduleTerm (module := Examples.Cat)}`do` 식은 공백(whitespace)에 민감하다.
{moduleName (module := Examples.Cat)}`do` 안의 각 {moduleName (module := Examples.Cat)}`IO` 액션이나 지역 바인딩(local binding)은 자기 자신의 줄에서 시작해야 하며, 모두 같은 들여쓰기(indentation)를 가져야 한다.
거의 모든 {moduleTerm (module := Examples.Cat)}`do` 사용은 이렇게 작성하는 것이 좋다.
하지만 드문 문맥에서는 공백과 들여쓰기를 수동으로 제어해야 할 수도 있고, 여러 작은 액션을 한 줄에 두는 편이 편리할 수도 있다.
이럴 때는 줄바꿈(newline)을 세미콜론(semicolon)으로, 들여쓰기를 중괄호(curly brace)로 바꿀 수 있다.

예를 들어 다음 프로그램들은 모두 서로 동등하다.

```anchor helloOne (module := Examples.Cat)
-- 이 버전은 공백 민감 레이아웃(whitespace-sensitive layout)만 사용합니다
def main : IO Unit := do
  let stdin ← IO.getStdin
  let stdout ← IO.getStdout

  stdout.putStrLn "How would you like to be addressed?"
  let name := (← stdin.getLine).trim
  stdout.putStrLn s!"Hello, {name}!"
```

```anchor helloTwo (module := Examples.Cat)
-- 이 버전은 가능한 한 가장 명시적(explicit)입니다
def main : IO Unit := do {
  let stdin ← IO.getStdin;
  let stdout ← IO.getStdout;

  stdout.putStrLn "How would you like to be addressed?";
  let name := (← stdin.getLine).trim;
  stdout.putStrLn s!"Hello, {name}!"
}
```

```anchor helloThree (module := Examples.Cat)
-- 이 버전은 세미콜론(semicolon)을 사용해 두 동작(action)을 같은 줄에 둡니다
def main : IO Unit := do
  let stdin ← IO.getStdin; let stdout ← IO.getStdout

  stdout.putStrLn "How would you like to be addressed?"
  let name := (← stdin.getLine).trim
  stdout.putStrLn s!"Hello, {name}!"
```


관용적인(idiomatic) Lean 코드에서는 {moduleTerm (module := Examples.Cat)}`do`와 함께 중괄호를 아주 드물게만 사용한다.

# {kw}`#eval`로 {lit}`IO` 액션 실행하기
%%%
tag := "eval-io"
%%%

Lean의 {moduleTerm (module := Examples.Cat)}`#eval` 명령은 단순히 평가하는 데 그치지 않고 {moduleName (module := Examples.Cat)}`IO` 액션을 실행하는 데에도 사용할 수 있다.
보통 Lean 파일에 {moduleTerm (module := Examples.Cat)}`#eval` 명령을 추가하면, Lean은 주어진 식을 평가하고, 결과 값을 문자열로 변환한 뒤, 그 문자열을 툴팁(tooltip)과 정보 창(info window)에 보여 준다.
하지만 {moduleName (module := Examples.Cat)}`IO` 액션은 문자열로 변환할 수 없어서 실패하는 대신, {moduleTerm (module := Examples.Cat)}`#eval`은 그것을 실행해 실제 부수 효과를 수행한다.
실행 결과가 {moduleName (module := Examples.Cat)}`Unit` 값 {moduleTerm (module := Examples.Cat)}`()`이면 결과 문자열은 표시되지 않지만, 문자열로 변환 가능한 타입이면 Lean은 그 결과 값을 표시한다.

:::paragraph
즉, 앞서 정의한 {moduleName (module := Examples.HelloWorld)}`countdown`과 {moduleName (module := Examples.HelloWorld)}`runActions`가 있을 때,

```anchor evalDoesIO (module := Examples.HelloWorld)
#eval runActions (countdown 3)
```

은 다음을 표시한다.

```anchorInfo evalDoesIO (module := Examples.HelloWorld)
3
2
1
Blast off!
```
:::

이는 {moduleName (module := Examples.HelloWorld)}`IO` 액션 자체의 불투명한 표현(opaque representation)이 아니라, 그 액션을 실행해 얻은 출력이다.
즉, {moduleName (module := Examples.HelloWorld)}`IO` 액션에 대해 {moduleTerm (module := Examples.HelloWorld)}`#eval`은 주어진 식을 _평가(evaluate)_ 할 뿐 아니라 결과 액션 값을 _실행(execute)_ 도 한다.

{moduleName (module := Examples.HelloWorld)}`IO` 액션을 {moduleTerm (module := Examples.HelloWorld)}`#eval`로 빠르게 시험하는 것은 전체 프로그램을 컴파일하고 실행하는 것보다 훨씬 편리할 때가 많다.
하지만 몇 가지 한계(limitations)가 있다.
예를 들어 표준 입력(standard input)을 읽는 일은 단순히 빈 입력을 반환한다.
또한 {moduleName (module := Examples.HelloWorld)}`IO` 액션은 Lean이 사용자에게 제공하는 진단 정보(diagnostic information)를 갱신해야 할 때마다 다시 실행되는데, 이런 일은 예측하기 어려운 시점에 일어날 수 있다.
예를 들어 파일을 읽고 쓰는 액션은 예상치 못하게 실제로 파일을 읽고 쓸 수 있다.
