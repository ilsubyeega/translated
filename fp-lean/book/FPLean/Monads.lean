import VersoManual
import FPLean.Examples

import FPLean.Monads.Class
import FPLean.Monads.Arithmetic
import FPLean.Monads.Do
import FPLean.Monads.IO
import FPLean.Monads.Conveniences
import FPLean.Monads.Summary


open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Monads"

#doc (Manual) "모나드" =>
%%%
tag := "monads"
%%%

C#과 Kotlin에서 {CSharp}`?.` 연산자는 잠재적으로 {CSharp}`null`일 수 있는 값에서 프로퍼티(property)를 조회하거나 메서드(method)를 호출하는 방법이다.
수신자(receiver)가 {CSharp}`null`이면 전체 식(expression)은 {CSharp}`null`이 된다.
그렇지 않으면 내부의 비-{CSharp}`null` 값이 호출을 받는다.
{CSharp}`?.`의 사용은 연쇄(chaining)할 수 있으며, 이 경우 처음으로 나타나는 {Kotlin}`null` 결과가 조회 사슬(chain of lookups)을 끝낸다.
이처럼 null 검사를 연결하는 방식은 깊게 중첩된 {kw}`if`를 직접 작성하고 유지하는 것보다 훨씬 편리하다.

비슷하게, 예외(exception)는 오류 코드(error code)를 손으로 검사하고 전파(propagate)하는 것보다 훨씬 편리하다.
한편 로깅(logging)은 각 함수가 로그 결과(log result)와 반환값(return value)을 둘 다 돌려주는 방식보다, 전용 로깅 프레임워크(logging framework)를 두는 편이 가장 쉽다.
연쇄된 null 검사와 예외는 대개 언어 설계자(language designer)가 이런 사용 사례(use case)를 미리 예상하고 지원해야 하지만, 로깅 프레임워크는 보통 부수 효과(side effect)를 사용해 로그를 남기는 코드와 로그 축적(accumulation)을 서로 분리(decouple)한다.

# 하나의 API, 다양한 응용
%%%
tag := "monad-api-examples"
%%%

이 모든 기능과 그 밖의 많은 것들은 {moduleName}`Monad`라는 공통 API의 인스턴스(instance)로서 라이브러리 코드(library code)만으로 구현할 수 있다.
Lean은 이 API를 편리하게 사용할 수 있도록 전용 문법(dedicated syntax)을 제공하지만, 그 문법이 내부에서 무슨 일이 일어나는지 이해하는 데 방해가 되기도 한다.
이 장은 null 검사를 수동으로 중첩하는 아주 세세한 예시(nitty-gritty presentation)에서 시작해, 거기서부터 편리하고 일반적인 API로 나아간다.
당분간은 약간의 어색함을 감수하고 따라와 주기 바란다.

## {lit}`none` 검사: 반복하지 않기
%%%
tag := "example-option-monad"
%%%

:::paragraph
Lean에서는 패턴 매칭(pattern matching)을 사용해 null 검사를 연결할 수 있다.
리스트(list)의 첫 번째 항목(entry)을 가져오는 일은 선택적 인덱싱(optional indexing) 표기법(notation)을 그대로 사용하면 된다.

```anchor first
def first (xs : List α) : Option α :=
  xs[0]?
```
:::

:::paragraph
빈 리스트(empty list)에는 첫 번째 항목이 없으므로 결과는 {anchorName first}`Option`이어야 한다.
첫 번째와 세 번째 항목을 꺼내려면 각각이 {moduleName}`none`이 아님을 검사해야 한다.

```anchor firstThird
def firstThird (xs : List α) : Option (α × α) :=
  match xs[0]? with
  | none => none
  | some first =>
    match xs[2]? with
    | none => none
    | some third =>
      some (first, third)
```
비슷하게 첫 번째, 세 번째, 다섯 번째 항목을 꺼내려면 값이 {moduleName}`none`이 아닌지 더 많이 검사해야 한다.

```anchor firstThirdFifth
def firstThirdFifth (xs : List α) : Option (α × α × α) :=
  match xs[0]? with
  | none => none
  | some first =>
    match xs[2]? with
    | none => none
    | some third =>
      match xs[4]? with
      | none => none
      | some fifth =>
        some (first, third, fifth)
```
여기에 일곱 번째 항목까지 더하면 이 연쇄는 금세 다루기 어려워지기 시작한다.

```anchor firstThirdFifthSeventh
def firstThirdFifthSeventh (xs : List α) : Option (α × α × α × α) :=
  match xs[0]? with
  | none => none
  | some first =>
    match xs[2]? with
    | none => none
    | some third =>
      match xs[4]? with
      | none => none
      | some fifth =>
        match xs[6]? with
        | none => none
        | some seventh =>
          some (first, third, fifth, seventh)
```
:::

:::paragraph
이 코드의 근본적인 문제는 두 가지 관심사(concern)를 한꺼번에 다루고 있다는 점이다.
하나는 숫자들을 추출(extract)하는 일이고, 다른 하나는 그 값들이 모두 실제로 존재하는지 검사하는 일이다.
두 번째 관심사는 {moduleName}`none` 경우를 처리하는 코드를 복사해 붙여 넣는 방식으로 해결되고 있다.
이처럼 반복적인 부분은 보조 함수(helper function)로 끌어올리는 것이 흔히 좋은 스타일(style)이다.

```anchor andThenOption
def andThen (opt : Option α) (next : α → Option β) : Option β :=
  match opt with
  | none => none
  | some x => next x
```
C#과 Kotlin에서 {CSharp}`?.`가 쓰이는 방식과 비슷하게 사용되는 이 보조 함수는 {moduleName}`none` 값을 전파(propagate)하는 일을 맡는다.
이 함수는 두 인수(argument)를 받는다. 선택적 값(optional value) 하나와, 그 값이 {moduleName}`none`이 아닐 때 적용할 함수(function) 하나다.
첫 번째 인수가 {moduleName}`none`이면 보조 함수는 {moduleName}`none`을 돌려준다.
첫 번째 인수가 {moduleName}`none`이 아니라면, 그 함수는 {moduleName}`some` 생성자(constructor)의 내용물(contents)에 적용된다.
:::

:::paragraph
이제 {anchorName firstThirdandThen}`firstThird`는 패턴 매칭 대신 {anchorName firstThirdandThen}`andThen`을 사용하도록 다시 쓸 수 있다.

```anchor firstThirdandThen
def firstThird (xs : List α) : Option (α × α) :=
  andThen xs[0]? fun first =>
  andThen xs[2]? fun third =>
  some (first, third)
```
Lean에서는 함수를 인수로 전달할 때 반드시 괄호(parenthesis)로 둘러쌀 필요가 없다.
다음의 동등한 정의는 괄호를 더 많이 사용하고, 함수 본문(body)을 들여쓰기 한다.

```anchor firstThirdandThenExpl
def firstThird (xs : List α) : Option (α × α) :=
  andThen xs[0]? (fun first =>
    andThen xs[2]? (fun third =>
      some (first, third)))
```
{anchorName firstThirdandThenExpl}`andThen` 보조 함수는 값(value)들이 흘러가는 일종의 “파이프라인(pipeline)”을 제공하며, 다소 특이한 들여쓰기를 사용하는 버전은 이 사실을 더 잘 드러낸다.
{anchorName firstThirdandThenExpl}`andThen`을 작성하는 데 쓰는 문법(syntax)을 개선하면 이런 계산을 훨씬 더 이해하기 쉽게 만들 수 있다.
:::

### 중위 연산자
%%%
tag := "defining-infix-operators"
%%%


Lean에서는 {kw}`infix`, {kw}`infixl`, {kw}`infixr` 명령(command)을 사용해 중위 연산자(infix operator)를 선언할 수 있으며, 이들은 각각 비결합(non-associative), 왼결합(left-associative), 오른결합(right-associative) 연산자를 만든다.
여러 번 연속해서 사용할 때, {deftech}_왼결합(left associative)_ 연산자는 식의 왼쪽에 여는 괄호를 차곡차곡 쌓는다.
덧셈 연산자 {lit}`+`는 왼결합이므로, {anchorTerm plusFixity}`w + x + y + z`는 {anchorTerm plusFixity}`(((w + x) + y) + z)`와 같다.
거듭제곱 연산자 {lit}`^`는 오른결합이므로, {anchorTerm powFixity}`w ^ x ^ y ^ z`는 {anchorTerm powFixity}`w ^ (x ^ (y ^ z))`와 같다.
{lit}`<` 같은 비교 연산자(comparison operator)는 비결합이므로, {lit}`x < y < z`는 문법 오류(syntax error)가 나며 괄호를 직접 써야 한다.

:::paragraph
다음 선언은 {anchorName andThenOptArr}`andThen`을 중위 연산자로 만든다.

```anchor andThenOptArr
infixl:55 " ~~> " => andThen
```
콜론 뒤의 숫자는 새 중위 연산자의 {deftech}_우선순위(precedence)_ 를 선언한다.
보통의 수학 표기법(mathematical notation)에서 {anchorTerm plusTimesPrec}`x + y * z`는 {anchorTerm plusTimesPrec}`x + (y * z)`와 같다. {lit}`+`와 {lit}`*`가 모두 왼결합이더라도 그렇다.
Lean에서 {lit}`+`의 우선순위는 65이고 {lit}`*`의 우선순위는 70이다.
우선순위가 높은 연산자가 낮은 연산자보다 먼저 적용된다.
{lit}`~~>`의 선언에 따르면 {lit}`+`와 {lit}`*`는 모두 더 높은 우선순위를 가지므로 먼저 적용된다.
보통 연산자(operator) 묶음의 가장 편리한 우선순위를 찾으려면 어느 정도의 실험(experiment)과 충분히 많은 예제(example)가 필요하다.
:::

새 중위 연산자 뒤에는 이중 화살표(double arrow) {lit}`=>`가 오며, 이는 그 중위 연산자에 사용될 이름 붙은 함수(named function)를 지정한다.
Lean의 표준 라이브러리(standard library)는 이 기능을 사용해 {lit}`+`와 {lit}`*`를 각각 {moduleName}`HAdd.hAdd`와 {moduleName}`HMul.hMul`을 가리키는 중위 연산자로 정의하고, 이를 통해 타입 클래스(type class)를 사용한 중위 연산자 오버로딩(overloading)을 가능하게 한다.
하지만 여기서 {anchorName firstThirdandThen}`andThen`은 그저 평범한 함수일 뿐이다.

:::paragraph
{anchorName andThenOptArr}`andThen`에 대한 중위 연산자를 정의하고 나면, {anchorName firstThirdInfix (show := firstThird)}`firstThirdInfix`는 {moduleName}`none` 검사라는 “파이프라인” 감각을 전면에 드러내는 방식으로 다시 쓸 수 있다.

```anchor firstThirdInfix
def firstThirdInfix (xs : List α) : Option (α × α) :=
  xs[0]? ~~> fun first =>
  xs[2]? ~~> fun third =>
  some (first, third)
```
더 큰 함수(function)를 작성할 때 이 스타일은 훨씬 간결하다.
```anchor firstThirdFifthSeventInfix
def firstThirdFifthSeventh (xs : List α) : Option (α × α × α × α) :=
  xs[0]? ~~> fun first =>
  xs[2]? ~~> fun third =>
  xs[4]? ~~> fun fifth =>
  xs[6]? ~~> fun seventh =>
  some (first, third, fifth, seventh)
```
:::

## 오류 메시지 전파하기
%%%
tag := "example-except-monad"
%%%

순수 함수형 언어(pure functional language)인 Lean에는 오류 처리를 위한 내장 예외 메커니즘(built-in exception mechanism)이 없다.
예외를 던지거나 잡는 일은 식(expression)의 단계적(step-by-step) 평가 모델 밖에 있기 때문이다.
하지만 함수형 프로그램 역시 오류를 처리할 필요가 있다.
{anchorName firstThirdFifthSeventInfix}`firstThirdFifthSeventh`의 경우라면, 사용자에게 리스트(list)의 길이가 얼마였는지, 그리고 조회(lookup)가 어디서 실패했는지를 알려 주는 것이 중요할 가능성이 크다.

:::paragraph
이는 보통 오류(error) 또는 결과(result)를 나타낼 수 있는 데이터형(datatype)을 정의하고, 예외를 사용하는 함수를 이 데이터형을 반환하는 함수로 바꾸는 방식으로 해결한다.

```anchor Except
inductive Except (ε : Type) (α : Type) where
  | error : ε → Except ε α
  | ok : α → Except ε α
deriving BEq, Hashable, Repr
```
타입 변수(type variable) {anchorName Except}`ε`는 함수가 만들어 낼 수 있는 오류의 타입을 나타낸다.
호출자(caller)는 오류와 성공 둘 다 처리해야 하며, 이 때문에 타입 변수 {anchorName Except}`ε`는 Java의 검사 예외(checked exception) 목록과 약간 비슷한 역할을 한다.
:::

:::paragraph
{anchorName first}`Option`과 마찬가지로, {anchorName Except}`Except` 역시 리스트에서 항목을 찾지 못했음을 나타내는 데 사용할 수 있다.
이 경우 오류 타입(error type)은 {moduleName}`String`이다.

```anchor getExcept
def get (xs : List α) (i : Nat) : Except String α :=
  match xs[i]? with
  | none => Except.error s!"Index {i} not found (maximum is {xs.length - 1})"
  | some x => Except.ok x
```
범위 안(in-bounds)의 값을 조회하면 {anchorName ExceptExtra}`Except.ok`가 나온다.
```anchor ediblePlants
def ediblePlants : List String :=
  ["ramsons", "sea plantain", "sea buckthorn", "garden nasturtium"]
```
```anchor success
#eval get ediblePlants 2
```
```anchorInfo success
Except.ok "sea buckthorn"
```
범위를 벗어난(out-of-bounds) 값을 조회하면 {anchorName ExceptExtra}`Except.error`가 나온다.
```anchor failure
#eval get ediblePlants 4
```
```anchorInfo failure
Except.error "Index 4 not found (maximum is 3)"
```
:::

:::paragraph
단일 리스트 조회(one list lookup)는 값 하나나 오류 하나를 편리하게 반환할 수 있다.
```anchor firstExcept
def first (xs : List α) : Except String α :=
  get xs 0
```
하지만 두 번의 리스트 조회를 수행하려면 잠재적 실패(potential failure)를 처리해야 한다.
```anchor firstThirdExcept
def firstThird (xs : List α) : Except String (α × α) :=
  match get xs 0 with
  | Except.error msg => Except.error msg
  | Except.ok first =>
    match get xs 2 with
    | Except.error msg => Except.error msg
    | Except.ok third =>
      Except.ok (first, third)
```
함수에 리스트 조회를 한 번 더 추가하면 오류 처리도 그만큼 더 필요해진다.
```anchor firstThirdFifthExcept
def firstThirdFifth (xs : List α) : Except String (α × α × α) :=
  match get xs 0 with
  | Except.error msg => Except.error msg
  | Except.ok first =>
    match get xs 2 with
    | Except.error msg => Except.error msg
    | Except.ok third =>
      match get xs 4 with
      | Except.error msg => Except.error msg
      | Except.ok fifth =>
        Except.ok (first, third, fifth)
```
그리고 조회를 한 번만 더 추가해도 금세 다루기 어려워지기 시작한다.
```anchor firstThirdFifthSeventhExcept
def firstThirdFifthSeventh (xs : List α) : Except String (α × α × α × α) :=
  match get xs 0 with
  | Except.error msg => Except.error msg
  | Except.ok first =>
    match get xs 2 with
    | Except.error msg => Except.error msg
    | Except.ok third =>
      match get xs 4 with
      | Except.error msg => Except.error msg
      | Except.ok fifth =>
        match get xs 6 with
        | Except.error msg => Except.error msg
        | Except.ok seventh =>
          Except.ok (first, third, fifth, seventh)
```
:::

:::paragraph
다시 한 번 공통 패턴(common pattern)을 보조 함수(helper)로 분리할 수 있다.
함수의 각 단계(step)는 오류가 있는지 검사하고, 결과가 성공이었을 때만 나머지 계산(computation)을 계속 진행한다.
{anchorName andThenExcept}`Except`를 위한 새 버전의 {anchorName andThenExcept}`andThen`은 다음과 같이 정의할 수 있다.

```anchor andThenExcept
def andThen (attempt : Except e α) (next : α → Except e β) : Except e β :=
  match attempt with
  | Except.error msg => Except.error msg
  | Except.ok x => next x
```
{anchorName first}`Option`의 경우와 마찬가지로, 이 버전의 {anchorName andThenExcept}`andThen`을 사용하면 {anchorName firstThirdAndThenExcept}`firstThird'`를 더 간결하게 정의할 수 있다.

```anchor firstThirdAndThenExcept
def firstThird' (xs : List α) : Except String (α × α) :=
  andThen (get xs 0) fun first  =>
  andThen (get xs 2) fun third =>
  Except.ok (first, third)
```
:::

:::paragraph
{anchorName first}`Option`의 경우와 {anchorName andThenExcept}`Except`의 경우 모두, 반복되는 패턴(pattern)은 두 가지다.
하나는 각 단계에서 중간 결과(intermediate result)를 검사하는 일이며, 이것은 {anchorName andThenExcept}`andThen`으로 분리되었다.
다른 하나는 최종적인 성공 결과(final successful result)인데, 각각 {moduleName}`some` 또는 {anchorName andThenExcept}`Except.ok`에 해당한다.
편의를 위해 성공(success)도 {anchorName okExcept}`ok`라는 보조 함수로 분리할 수 있다.

```anchor okExcept
def ok (x : α) : Except ε α := Except.ok x
```
마찬가지로 실패(failure)도 {anchorName failExcept}`fail`이라는 보조 함수로 분리할 수 있다.

```anchor failExcept
def fail (err : ε) : Except ε α := Except.error err
```
{anchorName okExcept}`ok`와 {anchorName failExcept}`fail`을 사용하면 {anchorName getExceptEffects}`get`이 조금 더 읽기 쉬워진다.

```anchor getExceptEffects
def get (xs : List α) (i : Nat) : Except String α :=
  match xs[i]? with
  | none => fail s!"Index {i} not found (maximum is {xs.length - 1})"
  | some x => ok x
```
:::

:::paragraph
{anchorName andThenExceptInfix}`andThen`에 대한 중위 선언(infix declaration)을 추가하고 나면, {anchorName firstThirdInfixExcept}`firstThird`는 {anchorName first}`Option`을 반환하는 버전만큼이나 간결해질 수 있다.

```anchor andThenExceptInfix
infixl:55 " ~~> " => andThen
```

```anchor firstThirdInfixExcept
def firstThird (xs : List α) : Except String (α × α) :=
  get xs 0 ~~> fun first =>
  get xs 2 ~~> fun third =>
  ok (first, third)
```
이 기법은 더 큰 함수에도 비슷하게 잘 확장된다.

```anchor firstThirdFifthSeventInfixExcept
def firstThirdFifthSeventh (xs : List α) : Except String (α × α × α × α) :=
  get xs 0 ~~> fun first =>
  get xs 2 ~~> fun third =>
  get xs 4 ~~> fun fifth =>
  get xs 6 ~~> fun seventh =>
  ok (first, third, fifth, seventh)
```

:::

## 로깅
%%%
tag := "logging"
%%%

:::paragraph
수를 2로 나누었을 때 나머지(remainder)가 없으면 그 수는 짝수(even)다.
```anchor isEven
def isEven (i : Int) : Bool :=
  i % 2 == 0
```
함수 {anchorName sumAndFindEvensDirect}`sumAndFindEvens`는 리스트의 합(sum)을 계산하는 동시에, 그 과정에서 만난 짝수들을 기억한다.
```anchor sumAndFindEvensDirect
def sumAndFindEvens : List Int → List Int × Int
  | [] => ([], 0)
  | i :: is =>
    let (moreEven, sum) := sumAndFindEvens is
    (if isEven i then i :: moreEven else moreEven, sum + i)
```
:::

:::paragraph
이 함수는 흔히 나타나는 패턴(pattern)을 단순화한 예다.
많은 프로그램은 어떤 자료구조(data structure)를 한 번 순회(traverse)하면서, 주된 결과(main result)를 계산하는 동시에 부차적인 추가 결과(tertiary extra result)를 함께 축적(accumulate)해야 한다.
그 한 예가 로깅(logging)이다. {moduleName}`IO` 액션인 프로그램은 언제든 디스크의 파일(file)에 로그를 남길 수 있지만, 디스크는 Lean 함수의 수학적 세계(mathematical world) 밖에 있기 때문에 {moduleName}`IO`를 기반으로 로그에 대해 무엇인가를 증명하기는 훨씬 어려워진다.
또 다른 예는 트리(tree)의 모든 노드를 중위 순회(inorder traversal)로 방문하면서 합을 계산하는 동시에, 방문한 각 노드(node)를 기록하는 함수다.

```anchor inorderSum
def inorderSum : BinTree Int → List Int × Int
  | BinTree.leaf => ([], 0)
  | BinTree.branch l x r =>
    let (leftVisited, leftSum) := inorderSum l
    let (hereVisited, hereSum) := ([x], x)
    let (rightVisited, rightSum) := inorderSum r
    (leftVisited ++ hereVisited ++ rightVisited,
     leftSum + hereSum + rightSum)
```
:::

{anchorName sumAndFindEvensDirect}`sumAndFindEvens`와 {anchorName inorderSum}`inorderSum`은 모두 공통된 반복 구조(repetitive structure)를 갖는다.
계산의 각 단계는 저장해 둔 데이터의 리스트(list)와 주된 결과(primary result)로 이루어진 쌍(pair)을 반환한다.
그 뒤 이 리스트들은 이어 붙여지고(append), 주된 결과는 계산된 다음 이어 붙인 리스트와 다시 짝지어진다.
짝수를 저장하는 관심사와 합을 계산하는 관심사를 더 깨끗하게 분리하도록 {anchorName sumAndFindEvensDirectish}`sumAndFindEvens`를 조금 고쳐 쓰면, 이 공통 구조가 더 분명하게 드러난다.

```anchor sumAndFindEvensDirectish
def sumAndFindEvens : List Int → List Int × Int
  | [] => ([], 0)
  | i :: is =>
    let (moreEven, sum) := sumAndFindEvens is
    let (evenHere, ()) := (if isEven i then [i] else [], ())
    (evenHere ++ moreEven, sum + i)
```

명료함(clarity)을 위해, 축적된 결과(accumulated result)와 값(value)의 쌍에 따로 이름을 붙일 수 있다.

```anchor WithLog
structure WithLog (logged : Type) (α : Type) where
  log : List logged
  val : α
```
비슷하게, 누적된 결과(accumulated result)들의 리스트를 저장하면서 값을 계산의 다음 단계로 넘기는 과정(process)도, 다시 한번 {anchorName andThenWithLog}`andThen`이라는 보조 함수로 분리할 수 있다.

```anchor andThenWithLog
def andThen (result : WithLog α β) (next : β → WithLog α γ) : WithLog α γ :=
  let {log := thisOut, val := thisRes} := result
  let {log := nextOut, val := nextRes} := next thisRes
  {log := thisOut ++ nextOut, val := nextRes}
```
오류(errors)의 경우에는 {anchorName okWithLog}`ok`가 언제나 성공하는 연산(operation)을 나타냈다.
하지만 여기서는 아무것도 로깅하지 않고 단순히 값을 돌려주는 연산이다.

```anchor okWithLog
def ok (x : β) : WithLog α β := {log := [], val := x}
```
{anchorName Except}`Except`가 {anchorName failExcept}`fail`을 제공하듯이, {anchorName WithLog}`WithLog`는 항목(item)을 로그에 추가할 수 있어야 한다.
이 연산은 의미 있는 반환값(return value)을 갖지 않으므로 {anchorName save}`Unit`을 반환한다.

```anchor save
def save (data : α) : WithLog α Unit :=
  {log := [data], val := ()}
```

{anchorName WithLog}`WithLog`, {anchorName andThenWithLog}`andThen`, {anchorName okWithLog}`ok`, {anchorName save}`save`를 사용하면 두 프로그램 모두에서 로깅 관심사를 합 계산 관심사와 분리할 수 있다.

```anchor sumAndFindEvensAndThen
def sumAndFindEvens : List Int → WithLog Int Int
  | [] => ok 0
  | i :: is =>
    andThen (if isEven i then save i else ok ()) fun () =>
    andThen (sumAndFindEvens is) fun sum =>
    ok (i + sum)
```

```anchor inorderSumAndThen
def inorderSum : BinTree Int → WithLog Int Int
  | BinTree.leaf => ok 0
  | BinTree.branch l x r =>
    andThen (inorderSum l) fun leftSum =>
    andThen (save x) fun () =>
    andThen (inorderSum r) fun rightSum =>
    ok (leftSum + x + rightSum)
```
그리고 다시 한 번, 중위 연산자는 올바른 단계(step)에 초점을 맞추는 데 도움을 준다.

```anchor infixAndThenLog
infixl:55 " ~~> " => andThen
```

```anchor withInfixLogging
def sumAndFindEvens : List Int → WithLog Int Int
  | [] => ok 0
  | i :: is =>
    (if isEven i then save i else ok ()) ~~> fun () =>
    sumAndFindEvens is ~~> fun sum =>
    ok (i + sum)

def inorderSum : BinTree Int → WithLog Int Int
  | BinTree.leaf => ok 0
  | BinTree.branch l x r =>
    inorderSum l ~~> fun leftSum =>
    save x ~~> fun () =>
    inorderSum r ~~> fun rightSum =>
    ok (leftSum + x + rightSum)
```

## 트리 노드에 번호 붙이기
%%%
tag := "numbering-tree-nodes"
%%%

{deftech}_중위 번호 매기기(inorder numbering)_ 란 트리(tree)의 각 데이터 지점(data point)을 중위 순회(inorder traversal)에서 그 지점을 방문하게 될 순서 번호(step)와 짝짓는 것이다.
예를 들어 {anchorName aTree}`aTree`를 보자.

```anchor aTree
open BinTree in
def aTree :=
  branch
    (branch
       (branch leaf "a" (branch leaf "b" leaf))
       "c"
       leaf)
    "d"
    (branch leaf "e" leaf)
```
이 트리의 중위 번호 매기기 결과는 다음과 같다.
```anchorInfo numberATree
BinTree.branch
  (BinTree.branch
    (BinTree.branch (BinTree.leaf) (0, "a") (BinTree.branch (BinTree.leaf) (1, "b") (BinTree.leaf)))
    (2, "c")
    (BinTree.leaf))
  (3, "d")
  (BinTree.branch (BinTree.leaf) (4, "e") (BinTree.leaf))
```

:::paragraph
트리는 재귀 함수(recursive function)로 처리하는 것이 가장 자연스럽지만, 트리에 대한 보통의 재귀 패턴은 중위 번호 매기기를 계산하기 어렵게 만든다.
이는 왼쪽 부분트리(left subtree) 어디에서든 가장 크게 배정된 번호(highest number)가 노드의 데이터 값 번호를 결정하는 데 한 번 쓰이고, 그 다음 오른쪽 부분트리(right subtree)의 번호 매기기 시작점을 정하는 데 또 한 번 쓰이기 때문이다.
명령형 언어(imperative language)에서는 다음에 배정할 번호를 담는 가변 변수(mutable variable)를 사용해 이 문제를 우회할 수 있다.
다음 Python 프로그램은 가변 변수를 사용해 중위 번호 매기기를 계산한다.
```includePython "../examples/inorder_python/inordernumbering.py" (anchor := code)
class Branch:
    def __init__(self, value, left=None, right=None):
        self.left = left
        self.value = value
        self.right = right
    def __repr__(self):
        return f'Branch({self.value!r}, left={self.left!r}, right={self.right!r})'

def number(tree):
    num = 0
    def helper(t):
        nonlocal num
        if t is None:
            return None
        else:
            new_left = helper(t.left)
            new_value = (num, t.value)
            num += 1
            new_right = helper(t.right)
            return Branch(left=new_left, value=new_value, right=new_right)

    return helper(tree)
```
{anchorName aTree}`aTree`의 Python 대응물(equivalent)에 대한 번호 매기기 결과는 다음과 같다.
```includePython "../examples/inorder_python/inordernumbering.py" (anchor := a_tree)
a_tree = Branch("d",
                left=Branch("c",
                            left=Branch("a", left=None, right=Branch("b")),
                            right=None),
                right=Branch("e"))
```
그리고 그 번호 매기기 결과는 다음과 같다.
```command inorderpy "inorder_python" (prompt := ">>> ") (show := "number(a_tree)")
python3 inordernumbering.py
```
```commandOut inorderpy "python3 inordernumbering.py"
Branch((3, 'd'), left=Branch((2, 'c'), left=Branch((0, 'a'), left=None, right=Branch((1, 'b'), left=None, right=None)), right=None), right=Branch((4, 'e'), left=None, right=None))
```
:::


Lean에는 가변 변수가 없지만, 우회 방법(workaround)은 존재한다.
세계의 나머지 부분(rest of the world)에서 보았을 때, 가변 변수는 두 가지 측면(aspect)만 중요하다. 함수가 호출될 때의 값과 함수가 반환할 때의 값이다.
다르게 말하면, 가변 변수를 사용하는 함수는 가변 변수의 시작값(starting value)을 인수(argument)로 받아, 변수의 최종값(final value)과 함수 결과(function result)의 쌍(pair)을 반환하는 함수로 볼 수 있다.
그런 다음 이 최종값을 다음 단계(step)의 인수로 넘기면 된다.

:::paragraph
Python 예제가 가변 변수를 설정하는 바깥 함수(outer function)와 그 변수를 바꾸는 내부 보조 함수(inner helper function)를 사용한 것처럼, 이 함수의 Lean 버전도 변수의 시작값을 제공하는 바깥 함수와, 번호가 붙은 트리(numbered tree)를 계산하는 동안 변수 값을 명시적으로 이어 전달(thread)하는 내부 보조 함수를 사용한다. 결과 역시 함께 반환한다.

```anchor numberDirect
def number (t : BinTree α) : BinTree (Nat × α) :=
  let rec helper (n : Nat) : BinTree α → (Nat × BinTree (Nat × α))
    | BinTree.leaf => (n, BinTree.leaf)
    | BinTree.branch left x right =>
      let (k, numberedLeft) := helper n left
      let (i, numberedRight) := helper (k + 1) right
      (i, BinTree.branch numberedLeft (k, x) numberedRight)
  (helper 0 t).snd
```
이 코드는 {moduleName}`none`을 전파하는 {anchorName first}`Option` 코드, {anchorName exceptNames (show := error)}`Except.error`를 전파하는 {anchorName exceptNames}`Except` 코드, 로그를 축적하는 {moduleName}`WithLog` 코드와 마찬가지로 두 가지 관심사(concern)를 한데 섞는다.
하나는 카운터(counter)의 값을 전파하는 일이고, 다른 하나는 실제로 트리를 순회해 결과를 찾는 일이다.
앞선 경우들과 마찬가지로, 계산의 한 단계에서 다음 단계로 상태(state)를 전파하는 {anchorName andThenState}`andThen` 보조 함수를 정의할 수 있다.
첫 단계는 입력 상태(input state)를 인수로 받아 출력 상태(output state)와 값(value)을 함께 반환하는 패턴에 이름을 붙이는 것이다.

```anchor State
def State (σ : Type) (α : Type) : Type :=
  σ → (σ × α)
```
:::

:::paragraph
{anchorName State}`State`의 경우, {anchorName okState}`ok`는 입력 상태를 바꾸지 않고 그대로 출력 상태에 넣고, 주어진 값 역시 함께 반환하는 함수다.
```anchor okState
def ok (x : α) : State σ α :=
  fun s => (s, x)
```
:::

:::paragraph
가변 변수를 다룰 때는 두 가지 기본 연산(fundamental operation)이 있다. 값을 읽는 일과 새 값으로 바꾸는 일이다.
현재 값을 읽는 일은 입력 상태를 수정하지 않은 채 출력 상태에 두고, 그 값을 값 필드(value field)에도 함께 넣는 함수로 구현된다.
```anchor get
def get : State σ σ :=
  fun s => (s, s)
```
새 값을 쓰는 일은 입력 상태를 무시하고, 제공된 새 값을 출력 상태에 넣는 방식으로 이루어진다.
```anchor set
def set (s : σ) : State σ Unit :=
  fun _ => (s, ())
```
:::

:::paragraph
마지막으로, 상태(state)를 사용하는 두 계산을 순차화(sequence)하려면 첫 번째 함수의 출력 상태(output state)와 반환값(return value)을 모두 구한 뒤, 둘 다 다음 함수에 넘기면 된다.

```anchor andThenState
def andThen (first : State σ α) (next : α → State σ β) : State σ β :=
  fun s =>
    let (s', x) := first s
    next x s'

infixl:55 " ~~> " => andThen
```
:::

:::paragraph
{anchorName State}`State`와 그 보조 함수들을 사용하면, 국소적 가변 상태(local mutable state)를 흉내 낼 수 있다.

```anchor numberMonadicish
def number (t : BinTree α) : BinTree (Nat × α) :=
  let rec helper : BinTree α → State Nat (BinTree (Nat × α))
    | BinTree.leaf => ok BinTree.leaf
    | BinTree.branch left x right =>
      helper left ~~> fun numberedLeft =>
      get ~~> fun n =>
      set (n + 1) ~~> fun () =>
      helper right ~~> fun numberedRight =>
      ok (BinTree.branch numberedLeft (n, x) numberedRight)
  (helper t 0).snd
```
{anchorName State}`State`는 오직 하나의 국소 변수(local variable)만 흉내 내므로, {anchorName get}`get`과 {anchorName set}`set`은 특정 변수 이름을 언급할 필요가 없다.
:::

## 모나드: 함수형 디자인 패턴
%%%
tag := "monad-as-design-pattern"
%%%

이 예제들 각각은 다음으로 이루어져 있다.
 * {anchorName first}`Option`, {anchorTerm okExcept}`Except ε`, {anchorTerm save}`WithLog α`, {anchorTerm andThenState}`State σ` 같은 다형적(polymorphic) 타입(type)
 * 이 타입을 갖는 프로그램(program)을 순서대로 실행할 때 반복되는 어떤 측면을 처리하는 {lit}`andThen` 연산자(operator)
 * 어떤 의미에서는 그 타입을 사용하는 가장 단순한 사용법인 {lit}`ok` 연산자(operator)
 * {moduleName}`none`, {anchorName failExcept}`fail`, {anchorName save}`save`, {anchorName get}`get`처럼 그 타입을 사용하는 여러 방식을 이름 붙여 주는 다른 연산들

이런 스타일의 API를 {deftech}_모나드(monad)_ 라고 부른다.
모나드라는 아이디어는 범주론(category theory)이라는 수학의 한 분야에서 유래했지만, 프로그래밍에 사용하기 위해 범주론을 이해할 필요는 전혀 없다.
모나드의 핵심 아이디어는 각각의 모나드가 순수 함수형 언어인 Lean이 제공하는 도구를 사용해 특정 종류의 부수 효과(side effect)를 인코딩한다는 것이다.
예를 들어 {anchorName first}`Option`은 {moduleName}`none`을 반환해 실패할 수 있는 프로그램을 나타내고, {moduleName}`Except`는 예외를 던질 수 있는 프로그램을 나타내며, {moduleName}`WithLog`는 실행 중 로그를 축적하는 프로그램을 나타내고, {anchorName State}`State`는 하나의 가변 변수를 가진 프로그램을 나타낸다.

{include 1 FPLean.Monads.Class}

{include 1 FPLean.Monads.Arithmetic}

{include 1 FPLean.Monads.Do}

{include 1 FPLean.Monads.IO}

{include 1 FPLean.Monads.Conveniences}

{include 1 FPLean.Monads.Summary}
