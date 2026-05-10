import VersoManual
import FPLean.Examples


open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"

set_option verso.exampleModule "FelineLib"

example_module Examples.Cat

#doc (Manual) "실전 예제: {lit}`cat`" =>
%%%
tag := "example-cat"
%%%

표준 Unix 유틸리티(utility) {lit}`cat`은 여러 개의 명령행 옵션(command-line option)을 받고, 그 뒤에 0개 이상의 입력 파일(input file)을 받는다.
파일이 하나도 주어지지 않거나, 파일들 가운데 하나가 대시(dash) {lit}`-`이면, 파일을 읽는 대신 해당 입력으로 표준 입력(standard input)을 사용한다.
각 입력의 내용은 차례대로 표준 출력(standard output)에 기록된다.
지정된 입력 파일이 존재하지 않으면 그 사실을 표준 오류(standard error)에 알리지만, {lit}`cat`은 나머지 입력을 계속 이어 붙인다(concatenate).
입력 파일 중 하나라도 존재하지 않으면 0이 아닌 종료 코드(non-zero exit code)를 반환한다.

이 절에서는 {lit}`cat`의 단순화된 버전인 {lit}`feline`을 설명한다.
널리 쓰이는 {lit}`cat` 버전들과 달리, {lit}`feline`에는 줄 번호 매기기, 비인쇄 문자(non-printing character) 표시, 도움말(help text) 출력 같은 기능을 위한 명령행 옵션이 없다.
또한 터미널 장치(terminal device)에 연결된 표준 입력에서는 두 번 이상 읽을 수 없다.

이 절에서 최대한 많은 것을 얻으려면 직접 따라 해 보는 것이 좋다.
코드 예제를 복사해 붙여 넣어도 괜찮지만, 가능하면 손으로 직접 입력하는 편이 더 좋다.
그래야 코드를 입력하는 기계적 과정(mechanical process), 실수에서 복구하는 법, 컴파일러의 피드백(feedback)을 해석하는 법을 더 쉽게 익힐 수 있다.

# 시작하기
%%%
tag := "example-cat-start"
%%%

{lit}`feline`을 구현하는 첫 단계는 패키지(package)를 만들고 코드를 어떻게 조직할지 결정하는 것이다.
이 경우 프로그램이 매우 단순하므로, 모든 코드는 {lit}`Main.lean`에 둘 것이다.
먼저 {lit}`lake new feline`을 실행한다.
그다음 Lakefile을 수정해 라이브러리(library)를 제거하고, 생성된 라이브러리 코드와 그것에 대한 참조(reference)를 {lit}`Main.lean`에서 삭제한다.
이 작업이 끝나면 {lit}`lakefile.toml`에는 다음이 들어 있어야 한다.

```plainFile "feline/1/lakefile.toml"
name = "feline"
version = "0.1.0"
defaultTargets = ["feline"]

[[lean_exe]]
name = "feline"
root = "Main"
```

그리고 {lit}`Main.lean`에는 다음과 비슷한 내용이 들어 있어야 한다.
```plainFile "feline/1/Main.lean"
def main : IO Unit :=
  IO.println s!"Hello, cats!"
```
또는 {lit}`lake new feline exe`를 실행하면, {lit}`lake`가 라이브러리 절(section)을 포함하지 않는 템플릿(template)을 사용하라는 뜻이 되어, 파일을 직접 수정할 필요가 없어진다.

{command feline1 "feline/1"}`lake build`를 실행해 코드가 빌드되는지 확인하라.


# 스트림 이어 붙이기
%%%
tag := "example-cat-streams"
%%%

이제 프로그램의 기본 골격(skeleton)을 만들었으니, 실제로 코드를 입력할 차례다.
제대로 구현된 {lit}`cat`은 {lit}`/dev/random` 같은 무한 IO 스트림(infinite IO stream)과 함께 사용할 수 있어야 하므로, 출력을 하기 전에 입력 전체를 메모리에 읽어 둘 수는 없다.
또한 한 번에 문자 하나씩 처리해서도 안 된다. 그렇게 하면 성능(performance)이 심하게 느려진다.
대신 연속된 데이터 블록(block)을 한꺼번에 읽어, 그 데이터를 한 블록씩 표준 출력으로 보내는 편이 낫다.

첫 단계는 읽을 블록의 크기를 정하는 것이다.
단순화를 위해 이 구현에서는 보수적인 20킬로바이트(kilobyte) 블록을 사용한다.
{anchorName bufsize}`USize`는 C의 {c}`size_t`와 비슷한데, 유효한 배열(array) 크기를 모두 표현할 수 있을 만큼 충분히 큰 부호 없는 정수형(unsigned integer type)이다.
```module (anchor:=bufsize)
def bufsize : USize := 20 * 1024
```


## 스트림
%%%
tag := "streams"
%%%

{lit}`feline`의 핵심 작업은 {anchorName dump}`dump`가 맡는다. 이 함수는 입력의 끝(end of input)에 도달할 때까지 입력을 한 블록씩 읽어 그 결과를 표준 출력에 내보낸다.
입력의 끝은 {anchorName dump}`read`가 빈 바이트 배열(empty byte array)을 반환함으로써 표시된다.
```module (anchor:=dump)
partial def dump (stream : IO.FS.Stream) : IO Unit := do
  let buf ← stream.read bufsize
  if buf.isEmpty then
    pure ()
  else
    let stdout ← IO.getStdout
    stdout.write buf
    dump stream
```

{anchorName dump}`dump` 함수는 {anchorTerm dump}`partial`로 선언되는데, 인수보다 즉시 더 작아진다고 볼 수 없는 입력에 대해 자기 자신을 재귀적으로 호출하기 때문이다.
함수가 partial로 선언되면 Lean은 종료한다는 증명(proof of termination)을 요구하지 않는다.
반면 partial 함수는 정당성(correctness) 증명에는 훨씬 덜 적합하다. Lean의 논리(logic) 안에서 무한 루프(infinite loop)를 허용하면 전체 체계가 불건전(unsound)해지기 때문이다.
하지만 {anchorName dump}`dump`가 종료한다는 것을 증명할 방법은 없다. {lit}`/dev/random` 같은 무한 입력(infinite input)은 실제로 종료하지 않기 때문이다.
이런 경우에는 함수를 {anchorTerm dump}`partial`로 선언하는 것 외에 다른 선택지가 없다.

타입 {anchorName dump}`IO.FS.Stream`은 POSIX 스트림(stream)을 나타낸다.
내부적으로는 각 POSIX 스트림 연산(operation)에 대해 하나의 필드를 가진 구조체(structure)로 표현된다.
각 연산은 해당 동작을 제공하는 IO 액션으로 표현된다.

```anchor Stream (module := Examples.Cat)
structure Stream where
  flush   : IO Unit
  read    : USize → IO ByteArray
  write   : ByteArray → IO Unit
  getLine : IO String
  putStr  : String → IO Unit
  isTty   : BaseIO Bool
```

타입 {anchorName Stream (module:=Examples.Cat)}`BaseIO`는 실행 시간 오류(run-time error)를 배제하는 {anchorName Stream (module:=Examples.Cat)}`IO`의 변형(variant)이다.
Lean 컴파일러에는 표준 입력, 표준 출력, 표준 오류를 나타내는 스트림을 얻기 위한 {anchorName Stream (module:=Examples.Cat)}`IO` 액션들이 들어 있다. {anchorName dump}`dump`에서 호출되는 {anchorName dump}`IO.getStdout`이 한 예다.
이들이 보통의 정의가 아니라 {anchorName Stream (module:=Examples.Cat)}`IO` 액션인 이유는, Lean이 프로세스(process) 안에서 이런 표준 POSIX 스트림을 교체(replace)할 수 있도록 허용하기 때문이다. 이는 사용자 정의 {anchorName dump}`IO.FS.Stream`을 작성해 프로그램의 출력을 문자열로 포착(capture)하는 일 등을 더 쉽게 해 준다.

{anchorName dump}`dump`의 제어 흐름(control flow)은 본질적으로 {lit}`while` 루프(loop)다.
{anchorName dump}`dump`가 호출되었을 때 스트림이 파일 끝(end of file)에 도달했다면, {anchorTerm dump}`pure ()`이 {anchorName dump}`Unit`의 생성자를 반환함으로써 함수를 종료한다.
스트림이 아직 파일 끝에 도달하지 않았다면, 블록 하나를 읽고 그 내용을 {anchorName dump}`stdout`에 쓴 뒤, {anchorName dump}`dump`가 자기 자신을 직접 호출한다.
재귀 호출은 {anchorTerm dump}`stream.read`가 빈 바이트 배열을 반환할 때까지 계속되며, 이것이 파일 끝을 뜻한다.

{anchorName dump}`dump`처럼 {kw}`do` 안에서 {kw}`if` 식이 하나의 문장(statement)으로 등장하면, {kw}`if`의 각 분기(branch)는 암묵적으로 자기 자신의 {kw}`do`를 가진다.
즉, {kw}`else` 뒤의 단계(step)들은 마치 맨 앞에 {kw}`do`가 있는 것처럼, 실행되어야 할 {anchorName dump}`IO` 액션들의 연속(sequence)으로 취급된다.
{kw}`if`의 각 분기 안에서 {kw}`let`으로 도입된 이름(name)은 그 분기 안에서만 보이며, {kw}`if` 바깥에서는 범위(scope)에 들어오지 않는다.

재귀 호출이 함수의 정말 마지막 단계에서 일어나고, 그 결과가 추가 계산 없이 직접 반환되므로, {anchorName dump}`dump`를 호출한다고 해서 스택 공간(stack space)이 부족해질 위험은 없다.
이런 종류의 재귀(recursion)를 _꼬리 재귀(tail recursion)_ 라고 하며, {ref "tail-recursion"}[이 책의 뒤쪽]에서 더 자세히 설명한다.
컴파일된 코드가 어떤 상태(state)도 유지할 필요가 없기 때문에, Lean 컴파일러는 이 재귀 호출을 점프(jump)로 컴파일할 수 있다.

{lit}`feline`이 단지 표준 입력을 표준 출력으로 리디렉션(redirect)만 한다면, {anchorName dump}`dump`만으로 충분할 것이다.
하지만 명령행 인수로 주어진 파일을 열고 그 내용을 내보내는 기능도 필요하다.
인수가 실제로 존재하는 파일 이름이면, {anchorName fileStream}`fileStream`은 그 파일 내용을 읽는 스트림을 반환한다.
인수가 파일이 아니면, {anchorName fileStream}`fileStream`은 오류를 출력하고 {anchorName fileStream}`none`을 반환한다.
```module (anchor:=fileStream)
def fileStream (filename : System.FilePath) : IO (Option IO.FS.Stream) := do
  let fileExists ← filename.pathExists
  if not fileExists then
    let stderr ← IO.getStderr
    stderr.putStrLn s!"File not found: {filename}"
    pure none
  else
    let handle ← IO.FS.Handle.mk filename IO.FS.Mode.read
    pure (some (IO.FS.Stream.ofHandle handle))
```

파일을 스트림으로 여는 일은 두 단계가 필요하다.
첫째, 파일을 읽기 모드(read mode)로 열어 파일 핸들(file handle)을 만든다.
Lean의 파일 핸들은 그 아래의 파일 디스크립터(file descriptor)를 추적한다.
파일 핸들 값에 대한 참조(reference)가 더 이상 없으면, 파이널라이저(finalizer)가 파일 디스크립터를 닫는다.
둘째, 파일 핸들은 {anchorName fileStream}`IO.FS.Stream.ofHandle`을 사용해 POSIX 스트림과 같은 인터페이스(interface)를 부여받는다. 이 함수는 {anchorName Names}`Stream` 구조체의 각 필드를 파일 핸들에 작동하는 각각에 대응하는 {anchorName fileStream}`IO` 액션으로 채운다.

## 입력 처리
%%%
tag := "handling-input"
%%%

{lit}`feline`의 메인 루프(main loop)는 {anchorName process}`process`라는 또 다른 꼬리 재귀 함수다.
입력 중 하나라도 읽지 못했을 때 0이 아닌 종료 코드를 반환하기 위해, {anchorName process}`process`는 프로그램 전체의 현재 종료 코드를 나타내는 인수 {anchorName process}`exitCode`를 받는다.
또한 처리할 입력 파일들의 리스트도 받는다.
```module (anchor:=process)
def process (exitCode : UInt32) (args : List String) : IO UInt32 := do
  match args with
  | [] => pure exitCode
  | "-" :: args =>
    let stdin ← IO.getStdin
    dump stdin
    process exitCode args
  | filename :: args =>
    let stream ← fileStream ⟨filename⟩
    match stream with
    | none =>
      process 1 args
    | some stream =>
      dump stream
      process exitCode args
```

{kw}`if`와 마찬가지로, {kw}`do` 안에서 문장으로 사용되는 {kw}`match`의 각 분기에도 암묵적으로 각자의 {kw}`do`가 제공된다.

가능한 경우는 세 가지다.
하나는 더 이상 처리할 파일이 남아 있지 않은 경우로, 이때 {anchorName process}`process`는 오류 코드를 바꾸지 않고 반환한다.
다른 하나는 지정된 파일 이름이 {anchorTerm process}`"-"`인 경우로, 이때 {anchorName process}`process`는 표준 입력의 내용을 내보낸 뒤 남은 파일 이름들을 처리한다.
마지막 가능성은 실제 파일 이름이 지정된 경우다.
이 경우 {anchorName process}`fileStream`을 사용해 그 파일을 POSIX 스트림으로 열 수 있는지 시도한다.
그 인수가 {lit}`⟨ ... ⟩`로 둘러싸인 이유는 {anchorName Names}`FilePath`가 문자열 하나를 담는 단일 필드 구조체(single-field structure)이기 때문이다.
파일을 열 수 없으면 건너뛰고, {anchorName process}`process`의 재귀 호출은 종료 코드를 {anchorTerm process}`1`로 설정한다.
열 수 있었다면 내용을 내보내고, 재귀 호출은 종료 코드를 바꾸지 않는다.

{anchorName process}`process`는 구조적 재귀(structural recursion)이므로 {kw}`partial`로 표시할 필요가 없다.
각 재귀 호출은 입력 리스트의 꼬리(tail)를 받으며, Lean의 모든 리스트는 유한(finite)하다.
따라서 {anchorName process}`process`는 비종료(non-termination)를 도입하지 않는다.

## 메인
%%%
tag := "example-cat-main"
%%%

마지막 단계는 {anchorName main}`main` 액션을 작성하는 것이다.
이전 예제들과 달리, {lit}`feline`의 {anchorName main}`main`은 함수다.
Lean에서 {anchorName main}`main`은 다음 세 가지 타입 가운데 하나를 가질 수 있다.
 * {anchorTerm Names}`main : IO Unit`은 명령행 인수를 읽을 수 없고 언제나 종료 코드 {anchorTerm Names}`0`으로 성공을 나타내는 프로그램에 해당하고,
 * {anchorTerm Names}`main : IO UInt32`는 인수가 없지만 종료 코드를 반환하는 프로그램에 대해 C의 {c}`int main(void)`에 해당하며,
 * {anchorTerm Names}`main : List String → IO UInt32`는 인수를 받고 성공 또는 실패를 신호하는 프로그램에 대해 C의 {c}`int main(int argc, char **argv)`에 해당한다.

인수가 전혀 주어지지 않았다면, {lit}`feline`은 단일 인수 {anchorTerm main}`"-"`로 호출된 것처럼 표준 입력에서 읽어야 한다.
그렇지 않으면 인수들을 하나씩 차례대로 처리해야 한다.
```module (anchor:=main)
def main (args : List String) : IO UInt32 :=
  match args with
  | [] => process 0 ["-"]
  | _ =>  process 0 args
```

# 야옹!
%%%
tag := "example-cat-running"
%%%

:::paragraph
{lit}`feline`이 제대로 작동하는지 확인하려면, 먼저 {command feline2 "feline/2"}`lake build`로 빌드한다.
우선 인수 없이 호출했을 때 표준 입력으로 받은 내용을 그대로 내보내야 한다.
다음 명령이
```command feline2 "feline/2" (shell := true)
echo "It works!" | lake exe feline
```
{commandOut feline2}`echo "It works!" | lake exe feline`를 출력하는지 확인하라.
:::

:::paragraph
둘째, 파일을 인수로 주면 그 파일들의 내용을 출력해야 한다.
파일 {lit}`test1.txt`에
```plainFile "feline/2/test1.txt"
It's time to find a warm spot
```

이 들어 있고, {lit}`test2.txt`에
```plainFile "feline/2/test2.txt"
and curl up!
```

이 들어 있다면, 다음 명령은

{command feline2 "feline/2" "lake exe feline test1.txt test2.txt"}

다음을 출력해야 한다.
```commandOut feline2 "lake exe feline test1.txt test2.txt"
It's time to find a warm spot
and curl up!
```
:::

마지막으로 {lit}`-` 인수도 적절히 처리되어야 한다.
```command feline2 "feline/2" (shell := true)
echo "and purr" | lake exe feline test1.txt - test2.txt
```

은 다음 결과를 내야 한다.
```commandOut feline2 "echo \"and purr\" | lake exe feline test1.txt - test2.txt"
It's time to find a warm spot
and purr
and curl up!
```


# 연습문제
%%%
tag := "example-cat-exercise"
%%%

{lit}`feline`을 확장해 사용법(usage information) 정보를 지원해 보라.
확장된 버전은 이용 가능한 명령행 옵션에 대한 문서를 표준 출력에 쓰게 만드는 {lit}`--help` 명령행 인수를 받아들여야 한다.
