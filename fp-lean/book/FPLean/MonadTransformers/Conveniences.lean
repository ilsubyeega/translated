import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.MonadTransformers.Conveniences"

#doc (Manual) "추가 편의 기능(additional conveniences)" =>
%%%
tag := "monad-transformer-conveniences"
%%%

# 파이프 연산자(pipe operator)
%%%
tag := "pipe-operators"
%%%

함수(function)는 보통 인수(argument)보다 앞에 쓴다.
프로그램을 왼쪽에서 오른쪽으로 읽을 때, 이런 방식은 함수의 _출력(output)_ 이 가장 중요하다는 관점을 촉진한다. 즉, 함수는 달성해야 할 목표(goal), 다시 말해 계산해야 할 값을 가지고 있고, 그 과정을 돕기 위해 인수를 받는다고 보게 된다.
하지만 어떤 프로그램은 입력(input)이 연속적으로 정제(refine)되어 출력을 만들어 낸다고 보는 편이 더 이해하기 쉽다.
이런 상황을 위해 Lean은 F#이 제공하는 것과 비슷한 _파이프라인(pipeline)_ 연산자를 제공한다.
파이프라인 연산자는 Clojure의 threading macro가 유용한 것과 같은 상황에서 유용하다.

파이프라인 {anchorTerm pipelineShort}`E₁ |> E₂`는 {anchorTerm pipelineShort}`E₂ E₁`의 축약형이다.
예를 들어 다음을 평가하면,
```anchor some5
#eval some 5 |> toString
```
결과는 다음과 같다.
```anchorInfo some5
"(some 5)"
```
이처럼 강조점이 바뀌면 어떤 프로그램은 더 읽기 편해질 수 있지만, 파이프라인이 진가를 발휘하는 것은 구성 요소(component)가 많을 때다.

정의가 다음과 같을 때,

```anchor times3
def times3 (n : Nat) : Nat := n * 3
```
다음 파이프라인은,
```anchor itIsFive
#eval 5 |> times3 |> toString |> ("It is " ++ ·)
```
다음 값을 낸다.
```anchorInfo itIsFive
"It is 15"
```
보다 일반적으로, 파이프라인 열(series) {anchorTerm pipeline}`E₁ |> E₂ |> E₃ |> E₄`는 중첩된 함수 적용(function application) {anchorTerm pipeline}`E₄ (E₃ (E₂ E₁))`의 축약형이다.

파이프라인은 반대 방향(reverse)으로도 쓸 수 있다.
이 경우 데이터 변환(data transformation)의 주체를 맨 앞에 두지는 않지만, 중첩 괄호(nested parenthesis)가 많아 읽기 어려울 때는 적용 단계(step of application)를 더 분명하게 보여 줄 수 있다.
앞의 예제는 다음처럼 동등하게 쓸 수 있다.
```anchor itIsAlsoFive
#eval ("It is " ++ ·) <| toString <| times3 <| 5
```
이는 다음의 축약형이다.
```anchor itIsAlsoFiveParens
#eval ("It is " ++ ·) (toString (times3 5))
```

점(dot) 앞에 타입 이름을 써서 점 뒤 연산자의 네임스페이스(namespace)를 해석하는 Lean의 메서드 점 표기(method dot notation)도 파이프라인과 비슷한 목적을 가진다.
파이프라인 연산자가 없어도 {anchorTerm listReverse}`List.reverse [1, 2, 3]` 대신 {anchorTerm listReverse}`[1, 2, 3].reverse`라고 쓸 수 있다.
하지만 점으로 된 함수를 여러 개 쓸 때도 파이프라인 연산자는 여전히 유용하다.
{anchorTerm listReverseDropReverse}`([1, 2, 3].reverse.drop 1).reverse`는 {anchorTerm listReverseDropReverse}`[1, 2, 3] |> List.reverse |> List.drop 1 |> List.reverse`라고도 쓸 수 있다.
이 버전은 단지 인수를 받는다는 이유로 식에 괄호를 씌워야 하는 일을 피하게 해 주며, Kotlin이나 C# 같은 언어에서의 메서드 호출 연쇄(chain of method calls) 편의성을 되찾아 준다.
하지만 여전히 네임스페이스는 손으로 적어야 한다.
마지막 편의 기능으로, Lean은 파이프라인처럼 함수를 묶되 타입 이름을 사용해 네임스페이스를 해석하는 “파이프라인 점(pipeline dot)” 연산자를 제공한다.
“파이프라인 점”을 쓰면 위 예제는 {anchorTerm listReverseDropReversePipe}`[1, 2, 3] |>.reverse |>.drop 1 |>.reverse`로 다시 쓸 수 있다.

# 무한 루프(infinite loop)
%%%
tag := "infinite-loops"
%%%

{kw}`do` 블록(block) 안에서 {kw}`repeat` 키워드는 무한 루프를 도입한다.
예를 들어 문자열 {anchorTerm spam}`"Spam!"`을 계속 출력하는 프로그램은 다음처럼 쓸 수 있다.

```anchor spam
def spam : IO Unit := do
  repeat IO.println "Spam!"
```
{kw}`repeat` 루프는 {kw}`for` 루프처럼 {kw}`break`와 {kw}`continue`를 지원한다.

{ref "streams"}[{lit}`feline` 구현]에 나온 {anchorName dump (module := FelineLib)}`dump` 함수는 영원히 실행되기 위해 재귀 함수(recursive function)를 사용한다.
```anchor dump (module := FelineLib)
partial def dump (stream : IO.FS.Stream) : IO Unit := do
  let buf ← stream.read bufsize
  if buf.isEmpty then
    pure ()
  else
    let stdout ← IO.getStdout
    stdout.write buf
    dump stream
```
이 함수는 {kw}`repeat`를 사용하면 훨씬 짧게 만들 수 있다.

```anchor dump
def dump (stream : IO.FS.Stream) : IO Unit := do
  let stdout ← IO.getStdout
  repeat do
    let buf ← stream.read bufsize
    if buf.isEmpty then break
    stdout.write buf
```

{anchorName spam}`spam`도 {anchorName dump}`dump`도 {kw}`partial`로 선언할 필요가 없다. 이 함수들 자체가 무한 재귀(infinitely recursive)인 것은 아니기 때문이다.
대신 {kw}`repeat`는 {anchorTerm names}`ForM` 인스턴스가 {kw}`partial`인 타입을 사용한다.
부분성(partiality)은 호출하는 함수로 “전염(infect)”되지 않는다.

# while 루프(while loop)
%%%
tag := "while-loops"
%%%

지역 가변성(local mutability)과 함께 프로그래밍할 때는, {kw}`if`로 보호된 {kw}`break`를 사용하는 {kw}`repeat` 대신 {kw}`while` 루프가 더 편리한 대안이 될 수 있다.

```anchor dumpWhile
def dump (stream : IO.FS.Stream) : IO Unit := do
  let stdout ← IO.getStdout
  let mut buf ← stream.read bufsize
  while not buf.isEmpty do
    stdout.write buf
    buf ← stream.read bufsize
```
배후에서 {kw}`while`은 단지 {kw}`repeat`를 더 간단하게 적는 표기일 뿐이다.
