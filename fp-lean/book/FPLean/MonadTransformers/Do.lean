import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.MonadTransformers.Do"


#doc (Manual) "do 표기법의 추가 기능(More do Features)" =>
%%%
tag := "more-do-features"
%%%

Lean의 {kw}`do` 표기법(notation)은 모나드(monad)를 사용하는 프로그램을 명령형 프로그래밍 언어(imperative programming language)와 닮은 구문(syntax)으로 작성할 수 있게 해 준다.
{kw}`do` 표기법은 모나드 프로그램에 편리한 구문을 제공할 뿐 아니라, 특정 모나드 변환자(monad transformer)를 사용하는 문법도 함께 제공한다.

# 단일 분기 {kw}`if`(Single-Branched {kw}`if`)
%%%
tag := "single-branched-if"
%%%

모나드 안에서 작업할 때는 어떤 조건(condition)이 참일 때에만 부수 효과(side effect)를 수행하는 패턴(pattern)이 자주 등장한다.
예를 들어 {anchorName countLettersModify (module := Examples.MonadTransformers.Defs)}`countLetters`에는 모음(vowel)인지 자음(consonant)인지 검사하는 부분이 있고, 그 어느 쪽도 아닌 문자는 상태(state)에 아무 영향도 주지 않는다.
이는 {kw}`else` 분기가 효과가 없는 {anchorTerm countLettersModify (module:=Examples.MonadTransformers.Defs)}`pure ()`로 평가되도록 함으로써 표현된다.

```anchor countLettersModify (module := Examples.MonadTransformers.Defs)
def countLetters (str : String) : StateT LetterCounts (Except Err) Unit :=
  let rec loop (chars : List Char) := do
    match chars with
    | [] => pure ()
    | c :: cs =>
      if c.isAlpha then
        if vowels.contains c then
          modify fun st => {st with vowels := st.vowels + 1}
        else if consonants.contains c then
          modify fun st => {st with consonants := st.consonants + 1}
        else -- modified or non-English letter
          pure ()
      else throw (.notALetter c)
      loop cs
  loop str.toList
```

{kw}`if`가 표현식(expression)이 아니라 {kw}`do` 블록의 문장(statement)으로 쓰일 때는 {anchorTerm countLettersModify (module:=Examples.MonadTransformers.Defs)}`else pure ()`를 그냥 생략할 수 있고, Lean이 이를 자동으로 삽입한다.
다음과 같은 {anchorName countLettersNoElse}`countLetters` 정의는 완전히 동등하다.

```anchor countLettersNoElse
def countLetters (str : String) : StateT LetterCounts (Except Err) Unit :=
  let rec loop (chars : List Char) := do
    match chars with
    | [] => pure ()
    | c :: cs =>
      if c.isAlpha then
        if vowels.contains c then
          modify fun st => {st with vowels := st.vowels + 1}
        else if consonants.contains c then
          modify fun st => {st with consonants := st.consonants + 1}
      else throw (.notALetter c)
      loop cs
  loop str.toList
```
조건을 만족하는 리스트 원소(entry)의 개수를 세기 위해 상태 모나드(state monad)를 사용하는 프로그램은 다음처럼 작성할 수 있다.

```anchor count
def count [Monad m] [MonadState Nat m] (p : α → m Bool) : List α → m Unit
  | [] => pure ()
  | x :: xs => do
    if ← p x then
      modify (· + 1)
    count p xs
```

마찬가지로 {lit}`if not E1 then STMT...`는 {lit}`unless E1 do STMT...`라고 쓸 수 있다.
모나드 검사(monadic check)를 만족하지 _않는_ 원소를 세는 {anchorName count}`count`의 반대 버전은 {kw}`if`를 {kw}`unless`로 바꾸기만 하면 된다.

```anchor countNot
def countNot [Monad m] [MonadState Nat m] (p : α → m Bool) : List α → m Unit
  | [] => pure ()
  | x :: xs => do
    unless ← p x do
      modify (· + 1)
    countNot p xs
```

단일 분기 {kw}`if`와 {kw}`unless`를 이해하는 데에는 모나드 변환자(monad transformer)를 따로 생각할 필요가 없다.
이 둘은 빠진 분기를 {anchorTerm count}`pure ()`로 대체할 뿐이다.
하지만 이 절(section)의 나머지 확장 기능들은 Lean이 {kw}`do` 블록이 작성된 모나드 위에 지역적인 변환자(transformer)를 자동으로 추가하도록 {kw}`do` 블록을 다시 써야 한다.

# 조기 반환(Early Return)
%%%
tag := "early-return"
%%%

표준 라이브러리(standard library)에는 어떤 검사(check)를 만족하는 리스트의 첫 번째 원소를 돌려주는 함수 {anchorName findHuh}`List.find?`가 들어 있다.
{anchorName findHuh}`Option`이 모나드라는 사실을 활용하지 않는 단순한 구현은 재귀 함수(recursive function)로 리스트를 순회하고, 원하는 원소를 찾으면 루프를 멈추기 위해 {kw}`if`를 사용한다.

```anchor findHuhSimple
def List.find? (p : α → Bool) : List α → Option α
  | [] => none
  | x :: xs =>
    if p x then
      some x
    else
      find? p xs
```

명령형 언어(imperative language)는 보통 함수의 실행을 중단하고 즉시 어떤 값을 호출자(caller)에게 돌려주는 {kw}`return` 키워드(keyword)를 제공한다.
Lean에서도 이것이 {kw}`do` 표기법 안에서 가능하며, {kw}`return`은 {kw}`do` 블록의 실행을 중단하고 자신의 인수(argument)를 그 모나드가 반환하는 값으로 사용한다.
다르게 말해, {anchorName findHuhFancy}`List.find?`는 다음과 같이 쓸 수도 있다.

```anchor findHuhFancy
def List.find? (p : α → Bool) : List α → Option α
  | [] => failure
  | x :: xs => do
    if p x then return x
    find? p xs
```

명령형 언어에서의 조기 반환은 현재 스택 프레임(stack frame)만 되감게 할 수 있는 예외(exception)와 약간 비슷하다.
조기 반환과 예외는 모두 코드 블록의 실행을 끝내고, 사실상 주변 코드를 던져진 값(thrown value)으로 대체한다.
Lean 내부에서는 조기 반환이 {anchorName runCatch}`ExceptT`의 한 변형(version)을 이용해 구현된다.
조기 반환을 사용하는 각 {kw}`do` 블록은 예외 처리기(exception handler)로 감싸진다. 여기서 예외 처리기란 함수 {anchorName MonadExcept (module:=Examples.MonadTransformers.Defs)}`tryCatch`의 의미에서의 처리기다.
조기 반환은 값을 예외처럼 던지는 코드로 번역되고, 처리기는 그 값을 잡아(catch) 즉시 반환한다.
즉, {kw}`do` 블록의 원래 반환값 타입(return type)이 예외 타입(exception type)으로도 사용된다.

이를 조금 더 구체적으로 보면, 도우미 함수 {anchorName runCatch}`runCatch`는 예외 타입과 반환 타입이 같을 때 모나드 변환자 스택(transformer stack) 맨 위의 {anchorName runCatch}`ExceptT` 한 층(layer)을 벗겨 낸다.

```anchor runCatch
def runCatch [Monad m] (action : ExceptT α m α) : m α := do
  match ← action with
  | Except.ok x => pure x
  | Except.error x => pure x
```
조기 반환을 사용하는 {anchorName findHuh}`List.find?`의 {kw}`do` 블록은, {anchorName desugaredFindHuh}`runCatch`로 감싸고 조기 반환을 {anchorName desugaredFindHuh}`throw`로 바꾸면 조기 반환을 쓰지 않는 {kw}`do` 블록으로 번역된다.

```anchor desugaredFindHuh
def List.find? (p : α → Bool) : List α → Option α
  | [] => failure
  | x :: xs =>
    runCatch do
      if p x then throw x else pure ()
      monadLift (find? p xs)
```

조기 반환이 유용한 또 다른 상황은, 명령줄 응용 프로그램(command-line application)이 인수(arguments)나 입력(input)이 잘못되었을 때 초기에 종료해야 하는 경우다.
많은 프로그램은 본체(main body)로 들어가기 전에 인수와 입력을 검증(validate)하는 구간으로 시작한다.
다음 버전의 {ref "running-a-program"}[인사 프로그램 {lit}`hello-name`]은 명령줄 인수가 전혀 주어지지 않았는지 확인한다.
```anchor main (module := EarlyReturn)
def main (argv : List String) : IO UInt32 := do
  let stdin ← IO.getStdin
  let stdout ← IO.getStdout
  let stderr ← IO.getStderr

  unless argv == [] do
    stderr.putStrLn s!"Expected no arguments, but got {argv.length}"
    return 1

  stdout.putStrLn "How would you like to be addressed?"
  stdout.flush

  let name := (← stdin.getLine).trim
  if name == "" then
    stderr.putStrLn s!"No name provided"
    return 1

  stdout.putStrLn s!"Hello, {name}!"

  return 0
```
인수 없이 실행하고 이름으로 {lit}`David`를 입력하면 이전 버전과 같은 결과가 나온다.
```commands «early-return» "early-return"
$ expect -f ./run # lean --run EarlyReturn.lean
How would you like to be addressed?
David
Hello, David!
```

이름을 답변으로 입력하는 대신 명령줄 인수로 주면 오류가 발생한다.
```commands «early-return» "early-return"
$ expect -f ./too-many-args # lean --run EarlyReturn.lean David
Expected no arguments, but got 1
```

이름을 전혀 제공하지 않으면 다른 오류가 발생한다.
```commands «early-return» "early-return"
$ expect -f ./no-name # lean --run EarlyReturn.lean
How would you like to be addressed?

No name provided
```

조기 반환을 사용하는 프로그램은, 조기 반환을 쓰지 않는 다음 버전처럼 제어 흐름(control flow)을 중첩(nesting)할 필요가 없다.
```anchor nestedmain (module := EarlyReturn)
def main (argv : List String) : IO UInt32 := do
  let stdin ← IO.getStdin
  let stdout ← IO.getStdout
  let stderr ← IO.getStderr

  if argv != [] then
    stderr.putStrLn s!"Expected no arguments, but got {argv.length}"
    pure 1
  else
    stdout.putStrLn "How would you like to be addressed?"
    stdout.flush

    let name := (← stdin.getLine).trim
    if name == "" then
      stderr.putStrLn s!"No name provided"
      pure 1
    else
      stdout.putStrLn s!"Hello, {name}!"
      pure 0
```

Lean의 조기 반환과 명령형 언어의 조기 반환 사이에는 한 가지 중요한 차이점이 있다.
Lean의 조기 반환은 오직 _현재_ {kw}`do` 블록에만 적용된다.
함수 정의 전체가 같은 {kw}`do` 블록 안에 들어 있을 때는 이 차이가 드러나지 않는다.
그러나 {kw}`do`가 다른 구조 아래에 놓여 있으면 차이가 분명해진다.
예를 들어 다음과 같이 {anchorName greet}`greet`를 정의하면,

```anchor greet
def greet (name : String) : String :=
  "Hello, " ++ Id.run do return name
```
식 {anchorTerm greetDavid}`greet "David"`는 {anchorTerm greetDavid}`"David"`가 아니라 {anchorTerm greetDavid}`"Hello, David"`로 평가된다.

# 루프(Loops)
%%%
tag := "loops"
%%%

가변 상태(mutable state)를 사용하는 모든 프로그램을 상태를 인수(argument)로 전달하는 프로그램으로 다시 쓸 수 있듯이, 모든 루프(loop)도 재귀 함수(recursive function)로 다시 쓸 수 있다.
한 관점(perspective)에서 보면 {anchorName findHuh}`List.find?`는 재귀 함수로 보았을 때 가장 명확하다.
정의가 리스트의 구조(structure)를 그대로 반영하기 때문이다. 머리(head)가 검사를 통과하면 그것을 반환하고, 그렇지 않으면 꼬리(tail)에서 찾는다.
더 이상 원소가 없으면 답은 {anchorName findHuhSimple}`none`이다.
다른 관점에서 보면 {anchorName findHuh}`List.find?`는 루프로 보았을 때 가장 명확하다.
프로그램은 만족스러운 원소를 찾을 때까지 원소를 순서대로 검사하고, 찾는 즉시 종료되기 때문이다.
루프가 반환하지 않은 채 종료되면 답은 {anchorName findHuhSimple}`none`이다.

## {anchorName ForM}`ForM`으로 순회하기(Looping with {anchorName ForM}`ForM`)
%%%
tag := "looping-with-forM"
%%%

Lean에는 어떤 모나드 안에서 컨테이너(container) 타입을 순회(loop)하는 일을 기술하는 타입 클래스(type class)가 들어 있다.
이 클래스의 이름은 {anchorName ForM}`ForM`이다.

```anchor ForM
class ForM (m : Type u → Type v) (γ : Type w₁)
    (α : outParam (Type w₂)) where
  forM [Monad m] : γ → (α → m PUnit) → m PUnit
```
이 클래스는 꽤 일반적(general)이다.
매개변수(parameter) {anchorName ForM}`m`은 원하는 효과(effect)를 가진 모나드이고, {anchorName ForM}`γ`는 순회할 컬렉션(collection)이며, {anchorName ForM}`α`는 그 컬렉션 원소의 타입이다.
보통 {anchorName ForM}`m`은 임의의 모나드가 될 수 있도록 두지만, 예를 들어 {anchorName printArray}`IO`에서만 순회를 지원하는 자료구조(data structure)를 만드는 것도 가능하다.
메서드(method) {anchorName ForM}`forM`은 컬렉션과, 각 원소에 대해 그 효과를 위해 실행할 모나드 동작(action)을 받아, 그 동작들을 실제로 실행할 책임을 진다.

{anchorName ListForM}`List`에 대한 인스턴스(instance)는 {anchorName ListForM}`m`이 어떤 모나드든 될 수 있게 허용하고, {anchorName ForM}`γ`를 {anchorTerm ListForM}`List α`로 두며, 클래스의 {anchorName ForM}`α`를 리스트 안의 같은 {anchorName ListForM}`α`로 설정한다.

```anchor ListForM
def List.forM [Monad m] : List α → (α → m PUnit) → m PUnit
  | [], _ => pure ()
  | x :: xs, action => do
    action x
    forM xs action

instance : ForM m (List α) α where
  forM := List.forM
```
{ref "reader-io-implementation"}[{lit}`doug`의 함수 {anchorName doList (module := DirTree)}`doList`]는 리스트에 대한 {anchorName ForM}`forM`이다.
{anchorName countLettersForM}`forM`은 {kw}`do` 블록 안에서 쓰이도록 의도되었기 때문에, {anchorName OptionTExec}`Applicative`가 아니라 {anchorName ForM}`Monad`를 사용한다.
{anchorName ForM}`forM`을 사용하면 {anchorName countLettersForM}`countLetters`를 훨씬 더 짧게 만들 수 있다.

```anchor countLettersForM
def countLetters (str : String) : StateT LetterCounts (Except Err) Unit :=
  forM str.toList fun c => do
    if c.isAlpha then
      if vowels.contains c then
        modify fun st => {st with vowels := st.vowels + 1}
      else if consonants.contains c then
        modify fun st => {st with consonants := st.consonants + 1}
    else throw (.notALetter c)
```


{anchorName ManyForM}`Many`에 대한 인스턴스도 매우 비슷하다.

```anchor ManyForM
def Many.forM [Monad m] : Many α → (α → m PUnit) → m PUnit
  | Many.none, _ => pure ()
  | Many.more first rest, action => do
    action first
    forM (rest ()) action

instance : ForM m (Many α) α where
  forM := Many.forM
```

{anchorName ForM}`γ`는 어떤 타입이든 될 수 있으므로, {anchorName ForM}`ForM`은 다형적(polymorphic)이지 않은 컬렉션도 지원할 수 있다.
아주 단순한 컬렉션의 예는 어떤 주어진 수보다 작은 자연수들을 역순(reverse order)으로 모아 둔 것이다.

```anchor AllLessThan
structure AllLessThan where
  num : Nat
```
이 타입의 {anchorName ForM}`ForM` 연산자는 제공된 동작(action)을 각 더 작은 {anchorName ListCount}`Nat`에 적용한다.

```anchor AllLessThanForM
def AllLessThan.forM [Monad m]
    (coll : AllLessThan) (action : Nat → m Unit) :
    m Unit :=
  let rec countdown : Nat → m Unit
    | 0 => pure ()
    | n + 1 => do
      action n
      countdown n
  countdown coll.num

instance : ForM m AllLessThan Nat where
  forM := AllLessThan.forM
```
다섯보다 작은 각 수에 대해 {anchorName AllLessThanForMRun}`IO.println`을 실행하는 일도 {anchorName ForM}`ForM`으로 할 수 있다.
```anchor AllLessThanForMRun
#eval forM { num := 5 : AllLessThan } IO.println
```
```anchorInfo AllLessThanForMRun
4
3
2
1
0
```

특정 모나드에서만 동작하는 {anchorName ForM}`ForM` 인스턴스의 예로는 표준 입력 같은 IO 스트림(stream)에서 읽은 줄(line)을 순회하는 경우가 있다.
```anchor LinesOf (module := ForMIO)
structure LinesOf where
  stream : IO.FS.Stream

partial def LinesOf.forM
    (readFrom : LinesOf) (action : String → IO Unit) :
    IO Unit := do
  let line ← readFrom.stream.getLine
  if line == "" then return ()
  action line
  forM readFrom action

instance : ForM IO LinesOf String where
  forM := LinesOf.forM
```
{anchorName ForM}`ForM`의 정의에 {kw}`partial`이 붙은 이유는, 스트림(stream)이 유한(finite)하다는 보장이 없기 때문이다.
이 경우 {anchorName ranges}`IO.FS.Stream.getLine`은 {anchorName countToThree}`IO` 모나드에서만 동작하므로, 다른 어떤 모나드도 이 순회에 사용할 수 없다.

다음 예제 프로그램은 이 순회 구성을 사용해 문자가 전혀 없는 줄을 걸러낸다(filter).
```anchor main (module := ForMIO)
def main (argv : List String) : IO UInt32 := do
  if argv != [] then
    IO.eprintln "Unexpected arguments"
    return 1

  forM (LinesOf.mk (← IO.getStdin)) fun line => do
    if line.any (·.isAlpha) then
      IO.print line

  return 0
```
```commands formio "formio" (show := false)
$ ls
expected
test-data
$ cp ../ForMIO.lean .
$ ls
ForMIO.lean
expected
test-data
```
파일 {lit}`test-data`의 내용은 다음과 같다.
```file formio "formio/test-data"
Hello!
!!!!!
12345
abc123

Ok
```
{lit}`ForMIO.lean`에 저장된 이 프로그램을 실행하면 다음 출력을 얻는다.
```commands formio "formio"
$ lean --run ForMIO.lean < test-data
Hello!
abc123
Ok
```

## 반복 중단(Stopping Iteration)
%%%
tag := "break"
%%%

{anchorName ForM}`ForM`만으로는 루프를 일찍 종료(terminate)하기가 어렵다.
{anchorName AllLessThan}`AllLessThan` 안의 {anchorName AllLessThan}`Nat`들을 순회하다가 {anchorTerm OptionTcountToThree}`3`에 도달하면 멈추는 함수를 작성하려면, 중간에 반복(iteration)을 중단할 수단이 필요하다.
이를 달성하는 한 가지 방법은 {anchorName OptionTExec}`OptionT` 모나드 변환자와 함께 {anchorName ForM}`ForM`을 사용하는 것이다.
첫 단계는 {anchorName OptionTExec}`OptionT.exec`를 정의하는 일인데, 이는 반환값(return value)에 대한 정보와 변환된 계산(computation)이 성공했는지 여부를 모두 버린다.

```anchor OptionTExec
def OptionT.exec [Applicative m] (action : OptionT m α) : m Unit :=
  action *> pure ()
```
그 다음에는 {anchorName AlternativeOptionT (module:=Examples.MonadTransformers.Defs)}`Alternative`의 {anchorName OptionTExec}`OptionT` 인스턴스에서의 실패(failure)를 사용해 반복을 조기에 중단할 수 있다.

```anchor OptionTcountToThree
def countToThree (n : Nat) : IO Unit :=
  let nums : AllLessThan := ⟨n⟩
  OptionT.exec (forM nums fun i => do
    if i < 3 then failure else IO.println i)
```
간단한 테스트(test)를 해 보면 이 해법이 동작함을 확인할 수 있다.
```anchor optionTCountSeven
#eval countToThree 7
```
```anchorInfo optionTCountSeven
6
5
4
3
```

하지만 이 코드는 그다지 읽기 쉽지 않다.
루프를 조기에 종료하는 일은 매우 흔한 작업(task)이므로, Lean은 이를 더 쉽게 만들기 위한 추가 문법 설탕(syntactic sugar)을 제공한다.
같은 함수는 다음과 같이도 작성할 수 있다.

```anchor countToThree
def countToThree (n : Nat) : IO Unit := do
  let nums : AllLessThan := ⟨n⟩
  for i in nums do
    if i < 3 then break
    IO.println i
```
테스트해 보면 앞선 버전과 정확히 같은 방식으로 동작함을 알 수 있다.
```anchor countSevenFor
#eval countToThree 7
```
```anchorInfo countSevenFor
6
5
4
3
```

{kw}`for`{lit}` ...`{kw}`in`{lit}` ...`{kw}`do`{lit}` ...` 구문은 {anchorName ForInIOAllLessThan}`ForIn`이라는 타입 클래스(type class)를 사용하는 형태로 디슈가(desugar)된다.
이 클래스는 상태(state)와 조기 종료(early termination)를 추적한다는 점에서 {anchorName ForM}`ForM`의 조금 더 복잡한 버전이다.
표준 라이브러리는 {anchorName ForM}`ForM` 인스턴스를 {anchorName ForInIOAllLessThan}`ForIn` 인스턴스로 바꾸는 어댑터(adapter) {anchorName ForInIOAllLessThan}`ForM.forIn`을 제공한다.
{anchorName ForM}`ForM` 인스턴스를 기반으로 한 {kw}`for` 루프를 사용하려면, {anchorName AllLessThan}`AllLessThan`과 {anchorName AllLessThan}`Nat`를 적절히 바꿔 다음과 같은 선언을 추가하면 된다.

```anchor ForInIOAllLessThan
instance : ForIn m AllLessThan Nat where
  forIn := ForM.forIn
```
다만 이 어댑터는 대부분의 경우처럼, 모나드에 제약(constraint)을 두지 않는 {anchorName ForM}`ForM` 인스턴스에만 적용된다.
어댑터가 기저 모나드(underlying monad)가 아니라 {anchorName SomeMonads (module:=Examples.MonadTransformers.Defs)}`StateT`와 {anchorName SomeMonads (module:=Examples.MonadTransformers.Defs)}`ExceptT`를 사용하기 때문이다.

조기 반환은 {kw}`for` 루프 안에서도 지원된다.
조기 반환을 사용하는 {kw}`do` 블록이 예외 모나드 변환자(exception monad transformer)를 사용하는 형태로 번역되는 과정은, 반복을 중단하기 위해 {anchorName OptionTExec}`OptionT`를 사용했던 앞선 예시와 마찬가지로 {anchorName ForM}`ForM` 아래에서도 잘 작동한다.
다음 버전의 {anchorName findHuh}`List.find?`는 두 기능을 모두 활용한다.

```anchor findHuh
def List.find? (p : α → Bool) (xs : List α) : Option α := do
  for x in xs do
    if p x then return x
  failure
```

{kw}`for` 루프는 {kw}`break` 외에도, 한 반복에서 남은 본문(body)을 건너뛰기 위한 {kw}`continue`를 지원한다.
{anchorName findHuhCont}`List.find?`를 다른 방식으로 쓰면, 검사를 통과하지 못한 원소를 건너뛰는(하지만 다소 혼란스러운) 버전이 된다.

```anchor findHuhCont
def List.find? (p : α → Bool) (xs : List α) : Option α := do
  for x in xs do
    if not (p x) then continue
    return x
  failure
```

{anchorName ranges}`Std.Range`는 시작 수(starting number), 끝 수(ending number), 단계(step)로 이루어진 구조체(structure)다.
이는 시작 수부터 끝 수 직전까지, 매번 단계만큼 증가하는 자연수(natural number)들의 열(sequence)을 나타낸다.
Lean에는 범위를 만드는 특수 구문이 있으며, 대괄호(square brackets), 숫자(numbers), 콜론(colons)을 조합하는 네 가지 형태가 있다.
끝 지점(stopping point)은 항상 제공해야 하고, 시작값과 단계값은 선택 사항(optional)이며 기본값은 각각 {anchorTerm ranges}`0`과 {anchorTerm ranges}`1`이다.

:::table +header
*
 *  식(Expression)
 *  시작(Start)
 *  끝(Stop)
 *  단계(Step)
 *  리스트로 보면(As List)

*
 *  {anchorTerm rangeStopContents}`[:10]`
 *  {anchorTerm ranges}`0`
 *  {anchorTerm rangeStop}`10`
 *  {anchorTerm ranges}`1`
 *  {anchorInfo rangeStopContents}`[0, 1, 2, 3, 4, 5, 6, 7, 8, 9]`

*
 *  {anchorTerm rangeStartStopContents}`[2:10]`
 *  {anchorTerm rangeStartStopContents}`2`
 *  {anchorTerm rangeStartStopContents}`10`
 *  {anchorTerm ranges}`1`
 *  {anchorInfo rangeStartStopContents}`[2, 3, 4, 5, 6, 7, 8, 9]`

*
 *  {anchorTerm rangeStopStepContents}`[:10:3]`
 *  {anchorTerm ranges}`0`
 *  {anchorTerm rangeStartStopContents}`10`
 *  {anchorTerm rangeStopStepContents}`3`
 *  {anchorInfo rangeStopStepContents}`[0, 3, 6, 9]`

*
 *  {anchorTerm rangeStartStopStepContents}`[2:10:3]`
 *  {anchorTerm rangeStartStopStepContents}`2`
 *  {anchorTerm rangeStartStopStepContents}`10`
 *  {anchorTerm rangeStartStopStepContents}`3`
 *  {anchorInfo rangeStartStopStepContents}`[2, 5, 8]`

:::

시작 수는 범위(range)에 _포함되지만_, 끝 수는 포함되지 않는다는 점에 주의하라.
세 인수(argument)는 모두 {anchorName three}`Nat`이므로, 범위는 거꾸로 세어 내려갈 수 없다. 시작 수가 끝 수보다 크거나 같으면 그 범위에는 아무 수도 들어 있지 않다.

범위는 {kw}`for` 루프와 함께 사용하여 그 안의 숫자를 하나씩 꺼낼 수 있다.
다음 프로그램은 4부터 8까지의 짝수(even number)를 센다.

```anchor fourToEight
def fourToEight : IO Unit := do
  for i in [4:9:2] do
    IO.println i
```
실행 결과는 다음과 같다.
```anchorInfo fourToEightOut
4
6
8
```


마지막으로, {kw}`for` 루프는 여러 컬렉션을 병렬(parallel)로 순회하는 것도 지원하며, 여러 {kw}`in` 절을 쉼표(comma)로 구분하면 된다.
반복은 첫 번째로 원소가 바닥나는 컬렉션에서 멈추므로, 다음 선언은

```anchor parallelLoop
def parallelLoop := do
  for x in ["currant", "gooseberry", "rowan"], y in [4:8] do
    IO.println (x, y)
```
세 줄의 출력을 만든다.
```anchor parallelLoopOut
#eval parallelLoop
```
```anchorInfo parallelLoopOut
(currant, 4)
(gooseberry, 5)
(rowan, 6)
```

많은 자료구조는 {anchorName ForInIOAllLessThan}`ForIn` 타입 클래스의 확장(enhanced) 버전을 구현하는데, 이 버전은 루프 본문에 그 원소가 실제로 해당 컬렉션에서 나왔다는 증거(evidence)까지 제공한다.
이 증거는 원소 이름 앞에 이름을 하나 더 두는 방식으로 사용할 수 있다.
다음 함수는 배열(array)의 모든 원소를 인덱스(index)와 함께 출력하는데, 컴파일러는 증거 {anchorName printArray}`h` 덕분에 배열 조회(array lookup)가 모두 안전(safe)하다고 판단할 수 있다.

```anchor printArray
def printArray [ToString α] (xs : Array α) : IO Unit := do
  for h : i in [0:xs.size] do
    IO.println s!"{i}:\t{xs[i]}"
```
이 예에서 {anchorName printArray}`h`는 {lit}`i ∈ [0:xs.size]`라는 증거이고, {anchorTerm printArray}`xs[i]`가 안전한지 검사하는 전술(tactic)은 이것을 {lit}`i < xs.size`라는 증거로 바꿀 수 있다.

# 가변 변수(Mutable Variables)
%%%
tag := "let-mut"
%%%

Lean은 조기 {kw}`return`, {kw}`else` 없는 {kw}`if`, {kw}`for` 루프 외에도 {kw}`do` 블록 안에서 지역 가변 변수(local mutable variable)를 지원한다.
내부적으로 이 가변 변수들은 진짜 가변 변수를 쓰는 대신 {anchorName twoStateT}`StateT`와 동등한 코드로 디슈가된다.
다시 말해, 함수형 프로그래밍(functional programming)을 사용해 명령형 프로그래밍을 흉내 내는 것이다.

지역 가변 변수는 일반 {kw}`let` 대신 {kw}`let mut`으로 도입한다.
효과(effect)를 추가하지 않으면서 {kw}`do` 문법을 사용할 수 있게 하기 위해 항등 모나드(identity monad) {anchorName sameBlock}`Id`를 사용하는 정의 {anchorName two}`two`는 {anchorTerm ranges}`2`까지 센다.

```anchor two
def two : Nat := Id.run do
  let mut x := 0
  x := x + 1
  x := x + 1
  return x
```
이 코드는 {anchorTerm twoStateT}`1`을 두 번 더하는 {anchorName twoStateT}`StateT` 사용 버전과 동등하다.

```anchor twoStateT
def two : Nat :=
  let block : StateT Nat Id Nat := do
    modify (· + 1)
    modify (· + 1)
    return (← get)
  let (result, _finalState) := block 0
  result
```

지역 가변 변수는 모나드 변환자(monad transformer)를 위한 편리한 구문을 제공하는 다른 {kw}`do` 표기법 기능들과도 잘 어울린다.
정의 {anchorName three}`three`는 세 원소가 들어 있는 리스트의 원소 수를 센다.

```anchor three
def three : Nat := Id.run do
  let mut x := 0
  for _ in [1, 2, 3] do
    x := x + 1
  return x
```
마찬가지로 {anchorName six}`six`는 리스트 원소들의 합을 구한다.

```anchor six
def six : Nat := Id.run do
  let mut x := 0
  for y in [1, 2, 3] do
    x := x + y
  return x
```

{anchorName ListCount}`List.count`는 어떤 검사(check)를 만족하는 리스트 원소의 개수를 센다.

```anchor ListCount
def List.count (p : α → Bool) (xs : List α) : Nat := Id.run do
  let mut found := 0
  for x in xs do
    if p x then found := found + 1
  return found
```

지역 가변 변수는 명시적인 로컬 {anchorName twoStateT}`StateT` 사용보다 더 편리하고 읽기 쉬운 경우가 많다.
하지만 명령형 언어의 무제한 가변 변수(unrestricted mutable variable)가 가진 모든 능력을 제공하지는 않는다.
특히, 이 변수들은 도입된 바로 그 {kw}`do` 블록 안에서만 수정될 수 있다.
예를 들어, 이는 {kw}`for` 루프를 겉보기엔 동등한 재귀 도우미 함수(recursive helper function)로 치환할 수 없다는 뜻이다.
다음 {anchorName nonLocalMut}`List.count` 버전은
```anchor nonLocalMut
def List.count (p : α → Bool) (xs : List α) : Nat := Id.run do
  let mut found := 0
  let rec go : List α → Id Unit
    | [] => pure ()
    | y :: ys => do
      if p y then found := found + 1
      go ys
  return found
```
{anchorName nonLocalMut}`found`를 수정하려는 시도에서 다음과 같은 오류를 낸다.
```anchorError nonLocalMut
`found`는 변경(mutate)할 수 없습니다. `let mut`를 사용해 선언한 변수만 변경할 수 있습니다. `found`를 변경하려는 것이 아니라 정의하려던 것이라면 대신 `let found`를 사용하는 것을 고려하세요
```
이는 재귀 함수가 항등 모나드(identity monad) 안에 작성되어 있고, 변수가 도입된 {kw}`do` 블록의 모나드만 {anchorName twoStateT}`StateT`로 변환되기 때문이다.

# 무엇이 {kw}`do` 블록으로 간주되는가?(What counts as a {kw}`do` block?)
%%%
tag := "do-block-boundaries"
%%%

{kw}`do` 표기법의 많은 기능은 단 하나의 {kw}`do` 블록에만 적용된다.
조기 반환은 현재 블록을 끝내고, 가변 변수도 자신이 정의된 블록 안에서만 수정할 수 있다.
이 기능들을 효과적으로 사용하려면 무엇이 “같은 블록”으로 간주되는지 아는 것이 중요하다.

일반적으로 {kw}`do` 키워드 뒤에 오는 들여쓴 블록이 하나의 블록이며, 바로 그 아래의 문장 열(sequence of statements)이 그 블록에 속한다.
비록 어떤 블록 안에 포함되어 있더라도, 그 안에서 다시 독립적으로 생긴 블록의 문장들은 바깥 블록의 일부로 간주되지 않는다.
하지만 정확히 무엇이 같은 블록인지 정하는 규칙(rule)은 다소 미묘(subtle)하므로, 몇 가지 예시가 필요하다.
정확한 규칙의 성격은 가변 변수를 둔 프로그램을 만들어 보고 어디에서 수정이 허용되는지 확인하면 테스트해 볼 수 있다.
다음 프로그램은 가변 변수와 분명히 같은 블록에서 발생하는 수정 예시다.

```anchor sameBlock
example : Id Unit := do
  let mut x := 0
  x := x + 1
```

수정이 {lit}`:=`를 사용해 이름을 정의하는 {kw}`let` 문 아래의 {kw}`do` 블록에서 일어나면, 이는 같은 블록의 일부로 간주되지 않는다.
```anchor letBodyNotBlock
example : Id Unit := do
  let mut x := 0
  let other := do
    x := x + 1
  other
```
```anchorError letBodyNotBlock
`x`는 변경(mutate)할 수 없습니다. `let mut`를 사용해 선언한 변수만 변경할 수 있습니다. `x`를 변경하려는 것이 아니라 정의하려던 것이라면 대신 `let x`를 사용하는 것을 고려하세요
```
하지만 {lit}`←`를 사용해 이름을 정의하는 {kw}`let` 문 아래에 나타나는 {kw}`do` 블록은 주변 블록의 일부로 간주된다.
다음 프로그램은 허용된다.

```anchor letBodyArrBlock
example : Id Unit := do
  let mut x := 0
  let other ← do
    x := x + 1
  pure other
```

비슷하게, 함수의 인수(argument)로 나타나는 {kw}`do` 블록은 주변 블록과는 독립적이다.
다음 프로그램은 허용되지 않는다.
```anchor funArgNotBlock
example : Id Unit := do
  let mut x := 0
  let addFour (y : Id Nat) := Id.run y + 4
  addFour do
    x := 5
```
```anchorError funArgNotBlock
`x`는 변경(mutate)할 수 없습니다. `let mut`를 사용해 선언한 변수만 변경할 수 있습니다. `x`를 변경하려는 것이 아니라 정의하려던 것이라면 대신 `let x`를 사용하는 것을 고려하세요
```

{kw}`do` 키워드가 완전히 중복(redundant)되는 경우에는 새로운 블록을 도입하지 않는다.
다음 프로그램은 허용되며, 이 절의 첫 번째 프로그램과 동등하다.

```anchor collapsedBlock
example : Id Unit := do
  let mut x := 0
  do x := x + 1
```

{kw}`do` 아래의 분기(branch) 내용({kw}`match`나 {kw}`if`가 만드는 분기 등)은, 중복된 {kw}`do`를 하나 더 넣었는지와 무관하게 주변 블록의 일부로 간주된다.
다음 프로그램들은 모두 허용된다.

```anchor ifDoSame
example : Id Unit := do
  let mut x := 0
  if x > 2 then
    x := x + 1
```

```anchor ifDoDoSame
example : Id Unit := do
  let mut x := 0
  if x > 2 then do
    x := x + 1
```

```anchor matchDoSame
example : Id Unit := do
  let mut x := 0
  match true with
  | true => x := x + 1
  | false => x := 17
```

```anchor matchDoDoSame
example : Id Unit := do
  let mut x := 0
  match true with
  | true => do
    x := x + 1
  | false => do
    x := 17
```
마찬가지로 {kw}`for`와 {kw}`unless` 문법의 일부로 등장하는 {kw}`do`도 그 문법의 구성 요소일 뿐이며, 새로운 {kw}`do` 블록을 만들지 않는다.
다음 프로그램들도 허용된다.

```anchor doForSame
example : Id Unit := do
  let mut x := 0
  for y in [1:5] do
   x := x + y
```

```anchor doUnlessSame
example : Id Unit := do
  let mut x := 0
  unless 1 < 5 do
    x := x + 1
```


# 명령형인가 함수형인가?(Imperative or Functional Programming?)
%%%
tag := none
%%%

Lean의 {kw}`do` 표기법이 제공하는 명령형 기능(imperative feature) 덕분에, 많은 프로그램은 Rust, Java, C# 같은 언어의 대응물(counterpart)과 매우 비슷한 모습이 될 수 있다.
이런 유사성(resemblance)은 명령형 알고리즘(imperative algorithm)을 Lean으로 옮길 때 매우 편리하며, 어떤 작업은 원래부터 명령형 관점에서 생각하는 편이 가장 자연스럽다.
모나드와 모나드 변환자(monad transformer)의 도입은 순수 함수형 언어(purely functional language) 안에서도 명령형 프로그램을 작성할 수 있게 해 주며, 모나드(필요하다면 지역적으로 변환된 모나드)를 위한 특수 구문인 {kw}`do` 표기법은 함수형 프로그래머(functional programmer)에게 두 세계의 장점을 모두 제공한다.
즉, 불변성(immutability)이 주는 강한 추론 원리(reasoning principle)와 타입 시스템(type system)을 통한 사용 가능한 효과의 정밀한 통제가, 효과를 사용하는 프로그램도 익숙하고 읽기 쉬운 모양으로 작성할 수 있게 하는 구문 및 라이브러리와 결합된다.
모나드와 모나드 변환자는 함수형 프로그래밍과 명령형 프로그래밍의 차이를 본질적 대립이 아니라 관점의 문제로 만들어 준다.


# 연습문제(Exercises)
%%%
tag := "monad-transformer-do-exercises"
%%%

 * {lit}`doug`를 {anchorName doList (module:=DirTree)}`doList` 함수 대신 {kw}`for`를 사용하도록 다시 작성하라.
 * 이 절에서 도입한 기능을 사용해 코드를 더 개선할 수 있는 다른 기회가 있는가? 있다면 실제로 적용해 보라.
