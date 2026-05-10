import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.ProgramsProofs.TCO"

#doc (Manual) "꼬리 재귀(Tail Recursion)" =>
%%%
tag := "tail-recursion"
%%%

Lean의 {kw}`do` 표기법(notation)은 {kw}`for`, {kw}`while` 같은 전통적인 루프(loop) 문법을 사용할 수 있게 해 주지만, 이런 구성들은 내부적으로는 재귀 함수(recursive function) 호출로 번역된다.
대부분의 프로그래밍 언어에서는 재귀 함수가 루프에 비해 중요한 단점을 가진다. 루프는 스택(stack) 공간을 소비하지 않지만, 재귀 함수는 재귀 호출 수에 비례하는 스택 공간을 소비한다.
스택 공간은 보통 제한되어 있으므로, 자연스럽게 재귀 함수로 표현되는 알고리즘도 명시적이고 힙(heap)에 할당된 가변 스택(mutable stack)과 함께 쓰는 루프로 다시 작성해야 하는 경우가 많다.

함수형 프로그래밍(functional programming)에서는 보통 그 반대가 더 가깝다.
자연스럽게 가변 루프로 표현되는 프로그램이 오히려 스택 공간을 쓰게 될 수 있고, 그것을 재귀 함수로 다시 쓰면 더 빠르게 동작할 수도 있다.
이는 함수형 프로그래밍 언어의 핵심 특성인 _꼬리 호출 제거(tail-call elimination)_ 덕분이다.
꼬리 호출(tail call)은 한 함수가 다른 함수를 호출할 때, 현재 스택 프레임(stack frame)을 새 프레임으로 확장하지 않고 단순한 점프(jump)로 컴파일할 수 있는 호출을 말한다.
그리고 꼬리 호출 제거는 이 변환을 구현하는 과정이다.

꼬리 호출 제거는 단순한 선택적 최적화(optional optimization)가 아니다.
효율적인 함수형 코드를 작성할 수 있게 해 주는 근본적인 요소다.
이것이 유용하려면 신뢰할 수 있어야 한다.
프로그래머는 어떤 호출이 꼬리 호출인지 확실히 식별할 수 있어야 하고, 컴파일러가 그것을 실제로 제거한다는 점도 믿을 수 있어야 한다.

함수 {anchorName NonTailSum}`NonTail.sum`은 {anchorName NonTailSum}`Nat` 리스트의 원소를 모두 더한다.

```anchor NonTailSum
def NonTail.sum : List Nat → Nat
  | [] => 0
  | x :: xs => x + sum xs
```
이 함수를 리스트 {anchorTerm NonTailSumOneTwoThree}`[1, 2, 3]`에 적용하면 다음과 같은 평가 단계(evaluation step) 열을 얻는다.
```anchorEvalSteps NonTailSumOneTwoThree
NonTail.sum [1, 2, 3]
===>
1 + (NonTail.sum [2, 3])
===>
1 + (2 + (NonTail.sum [3]))
===>
1 + (2 + (3 + (NonTail.sum [])))
===>
1 + (2 + (3 + 0))
===>
1 + (2 + 3)
===>
1 + 5
===>
6
```
이 평가 단계에서 괄호(parentheses)는 {anchorName NonTailSumOneTwoThree}`NonTail.sum`에 대한 재귀 호출을 나타낸다.
즉, 세 수를 더하려면 프로그램은 먼저 리스트가 비어 있지 않은지 확인해야 한다.
리스트의 머리(head)인 {anchorTerm NonTailSumOneTwoThree}`1`을 꼬리(tail)의 합에 더하려면, 먼저 꼬리의 합을 계산해야 한다.
```anchorEvalStep NonTailSumOneTwoThree 1
1 + (NonTail.sum [2, 3])
```
하지만 꼬리의 합을 계산하려면 그 꼬리가 비어 있는지 다시 확인해야 한다.
비어 있지 않다. 꼬리 역시 {anchorTerm NonTailSumOneTwoThree}`2`를 머리로 가진 리스트이기 때문이다.
그 결과 얻는 단계는 {anchorTerm NonTailSumOneTwoThree}`NonTail.sum [3]`의 반환을 기다리고 있다.
```anchorEvalStep NonTailSumOneTwoThree 2
1 + (2 + (NonTail.sum [3]))
```
런타임(run-time) 호출 스택(call stack)의 핵심 역할은 바로 {anchorTerm NonTailSumOneTwoThree}`1`, {anchorTerm NonTailSumOneTwoThree}`2`, {anchorTerm NonTailSumOneTwoThree}`3`이라는 값들과, 그것들을 재귀 호출의 결과에 더하라는 지시(instruction)를 추적하는 일이다.
재귀 호출이 완료될 때마다 제어(control)는 그 호출을 만든 스택 프레임으로 되돌아가고, 각 덧셈 단계가 수행된다.
리스트의 머리들과 그것들을 더하라는 지시를 저장하는 일은 공짜가 아니다. 리스트 길이에 비례하는 공간이 든다.

함수 {anchorName TailSum}`Tail.sum` 역시 {anchorName TailSum}`Nat` 리스트의 원소를 모두 더한다.

```anchor TailSum
def Tail.sumHelper (soFar : Nat) : List Nat → Nat
  | [] => soFar
  | x :: xs => sumHelper (x + soFar) xs

def Tail.sum (xs : List Nat) : Nat :=
  Tail.sumHelper 0 xs
```
이를 리스트 {anchorTerm TailSumOneTwoThree}`[1, 2, 3]`에 적용하면 다음과 같은 평가 단계 열을 얻는다.
```anchorEvalSteps TailSumOneTwoThree
Tail.sum [1, 2, 3]
===>
Tail.sumHelper 0 [1, 2, 3]
===>
Tail.sumHelper (0 + 1) [2, 3]
===>
Tail.sumHelper 1 [2, 3]
===>
Tail.sumHelper (1 + 2) [3]
===>
Tail.sumHelper 3 [3]
===>
Tail.sumHelper (3 + 3) []
===>
Tail.sumHelper 6 []
===>
6
```
내부 도우미 함수(helper function)는 자기 자신을 재귀적으로 호출하지만, 최종 결과를 계산하기 위해 따로 기억해야 할 것이 전혀 없는 방식으로 그렇게 한다.
{anchorName TailSum}`Tail.sumHelper`가 기저 사례(base case)에 도달하면, 제어는 중간의 {anchorName TailSum}`Tail.sumHelper` 호출들을 거치지 않고 곧바로 {anchorName TailSum}`Tail.sum`으로 되돌아갈 수 있다.
그 중간 호출들은 자신의 재귀 호출 결과를 아무 수정 없이 그대로 반환하기 때문이다.
즉, {anchorName TailSum}`Tail.sumHelper`의 각 재귀 호출마다 하나의 스택 프레임만 재사용하면 된다.
꼬리 호출 제거란 정확히 이 스택 프레임 재사용을 뜻하며, {anchorName TailSum}`Tail.sumHelper`는 _꼬리 재귀 함수(tail-recursive function)_ 라고 불린다.

{anchorName TailSum}`Tail.sumHelper`의 첫 번째 인수는, 그렇지 않았다면 호출 스택이 추적해야 했을 모든 정보, 즉 지금까지 만난 숫자들의 합을 담고 있다.
각 재귀 호출에서 이 인수는 새 정보를 반영하도록 갱신되며, 호출 스택에 새 정보를 추가하지 않는다.
호출 스택의 정보를 대신 담는 이런 인수를 _누산기(accumulator)_ 라고 부른다.

이 글을 작성할 당시, 그리고 저자의 컴퓨터에서 {anchorName NonTailSum}`NonTail.sum`은 원소가 216,856개 이상인 리스트를 넘기면 스택 오버플로(stack overflow)로 종료된다.
반면 {anchorName TailSum}`Tail.sum`은 100,000,000개 원소를 가진 리스트도 스택 오버플로 없이 합산할 수 있다.
{anchorName TailSum}`Tail.sum`을 실행하는 동안 새 스택 프레임을 전혀 밀어 넣을 필요가 없기 때문에, 이 함수는 현재 리스트를 담은 가변 변수 하나를 사용하는 {kw}`while` 루프와 완전히 동등하다.
각 재귀 호출에서 스택 위의 함수 인수는 그저 리스트의 다음 노드(node)로 교체될 뿐이다.


# 꼬리 위치와 비꼬리 위치(Tail and Non-Tail Positions)
%%%
tag := "tail-positions"
%%%

{anchorName TailSum}`Tail.sumHelper`가 꼬리 재귀인 이유는 재귀 호출이 _꼬리 위치(tail position)_ 에 있기 때문이다.
비공식적으로 말하면, 함수 호출이 꼬리 위치에 있다는 것은 호출자(caller)가 반환된 값을 어떤 방식으로도 수정할 필요 없이 그냥 그대로 반환하게 되는 경우를 뜻한다.
좀 더 형식적으로는, 꼬리 위치를 식(expression)에 대해 명시적으로 정의할 수 있다.

{kw}`match` 식(expression)이 꼬리 위치에 있으면, 그 각 분기(branch)도 꼬리 위치에 있다.
{kw}`match`가 어느 분기를 고른 뒤에는 제어가 곧바로 그 분기로 넘어가기 때문이다.
비슷하게, {kw}`if` 식 자체가 꼬리 위치에 있으면 그 두 분기 역시 꼬리 위치에 있다.
마지막으로 {kw}`let` 식이 꼬리 위치에 있으면, 그 본문(body)도 꼬리 위치에 있다.

그 외의 모든 위치는 꼬리 위치가 아니다.
함수나 생성자의 인수(argument)는 꼬리 위치가 아닌데, 인수 값을 어디에 적용할지에 대한 함수 또는 생성자를 추적해야 하기 때문이다.
내부 함수(inner function)의 본문도 꼬리 위치가 아니다. 제어가 그곳으로 전달되지 않을 수도 있기 때문이다. 함수 본문은 함수가 실제로 호출될 때까지 평가되지 않는다.
비슷하게 함수 타입(function type)의 본문도 꼬리 위치가 아니다.
{lit}`(x : α) → E`에서 {lit}`E`를 평가하려면, 최종적으로 얻은 타입에 {lit}`(x : α) → ...`가 감싸져야 한다는 사실을 추적해야 한다.

{anchorName NonTailSum}`NonTail.sum`에서 재귀 호출은 꼬리 위치가 아닌데, 그것이 {anchorTerm NonTailSum}`+`의 인수이기 때문이다.
{anchorName TailSum}`Tail.sumHelper`에서는 재귀 호출이 패턴 매치 바로 아래에 있고, 그 패턴 매치가 함수의 본문이기 때문에 꼬리 위치에 있다.

이 글을 쓰는 시점에서 Lean은 재귀 함수 안의 _직접적인_ 꼬리 호출만 제거한다.
즉, {lit}`f`의 정의 안에 있는 {lit}`f`로의 꼬리 호출은 제거되지만, 다른 함수 {lit}`g`로의 꼬리 호출은 제거되지 않는다.
다른 함수로의 꼬리 호출 역시 스택 프레임을 절약하면서 제거하는 것이 분명 가능하지만, 현재 Lean에는 아직 구현되어 있지 않다.

# 리스트 뒤집기(Reversing Lists)
%%%
tag := "reversing-lists-tail-recursively"
%%%

함수 {anchorName NonTailReverse}`NonTail.reverse`는 각 부분 리스트(sub-list)의 머리를 결과의 끝에 덧붙임으로써 리스트를 뒤집는다.

```anchor NonTailReverse
def NonTail.reverse : List α → List α
  | [] => []
  | x :: xs => reverse xs ++ [x]
```
이 함수를 사용해 {anchorTerm NonTailReverseSteps}`[1, 2, 3]`을 뒤집으면 다음과 같은 단계들을 거친다.
```anchorEvalSteps NonTailReverseSteps
NonTail.reverse [1, 2, 3]
===>
(NonTail.reverse [2, 3]) ++ [1]
===>
((NonTail.reverse [3]) ++ [2]) ++ [1]
===>
(((NonTail.reverse []) ++ [3]) ++ [2]) ++ [1]
===>
(([] ++ [3]) ++ [2]) ++ [1]
===>
([3] ++ [2]) ++ [1]
===>
[3, 2] ++ [1]
===>
[3, 2, 1]
```

꼬리 재귀 버전은 각 단계에서 누산기(accumulator)에 대해 {lit}`· ++ [x]` 대신 {lit}`x :: ·`를 사용한다.

```anchor TailReverse
def Tail.reverseHelper (soFar : List α) : List α → List α
  | [] => soFar
  | x :: xs => reverseHelper (x :: soFar) xs

def Tail.reverse (xs : List α) : List α :=
  Tail.reverseHelper [] xs
```
그 이유는 {anchorName NonTailReverse}`NonTail.reverse`로 계산하는 동안 각 스택 프레임에 저장되는 문맥(context)이 기저 사례에서부터 적용되기 때문이다.
“기억된” 각 문맥 조각은 후입선출(last-in, first-out) 순서로 실행된다.
반면 누산기 전달 버전은 원래의 기저 사례에서 출발하는 대신, 리스트의 첫 번째 원소부터 누산기를 수정해 나간다. 이는 다음 감축(reduction) 단계에서 확인할 수 있다.
```anchorEvalSteps TailReverseSteps
Tail.reverse [1, 2, 3]
===>
Tail.reverseHelper [] [1, 2, 3]
===>
Tail.reverseHelper [1] [2, 3]
===>
Tail.reverseHelper [2, 1] [3]
===>
Tail.reverseHelper [3, 2, 1] []
===>
[3, 2, 1]
```
다르게 말하면, 비꼬리 재귀(non-tail-recursive) 버전은 기저 사례에서 시작해 리스트를 따라 오른쪽에서 왼쪽으로 재귀 결과를 수정한다.
리스트 원소들은 선입선출(first-in, first-out) 순서로 누산기에 영향을 준다.
누산기를 사용하는 꼬리 재귀 버전은 리스트의 머리(head)에서 시작해, 초기 누산기 값을 리스트를 따라 왼쪽에서 오른쪽으로 수정해 나간다.

덧셈은 교환법칙(commutativity)을 만족하므로, {anchorName TailSum}`Tail.sum`에서는 이 점을 따로 고려할 필요가 없었다.
하지만 리스트 이어 붙이기(appending)는 교환적이지 않으므로, 반대 방향으로 실행했을 때 같은 효과를 내는 연산을 주의 깊게 찾아야 한다.
{anchorName NonTailReverse}`NonTail.reverse`에서 재귀 결과 뒤에 {anchorTerm NonTailReverse}`[x]`를 붙이는 일은, 결과를 반대 순서로 만들 때 리스트의 앞에 {anchorName NonTailReverse}`x`를 추가하는 것에 대응한다.

# 여러 재귀 호출(Multiple Recursive Calls)
%%%
tag := "multiple-call-tail-recursion"
%%%

{anchorName mirrorNew (module := Examples.Monads.Conveniences)}`BinTree.mirror`의 정의에는 재귀 호출이 두 개 있다.

```anchor mirrorNew (module := Examples.Monads.Conveniences)
def BinTree.mirror : BinTree α → BinTree α
  | .leaf => .leaf
  | .branch l x r => .branch (mirror r) x (mirror l)
```
명령형 언어(imperative language)는 보통 {anchorName NonTailReverse}`reverse`, {anchorName NonTailSum}`sum` 같은 함수에는 while 루프를 사용하지만, 이런 종류의 순회(traversal)에는 대개 재귀 함수를 사용한다.
이 함수는 최소한 이 책에서 제시한 기법만으로는, 누산기 전달 스타일(accumulator-passing style)을 사용해 간단히 꼬리 재귀로 다시 쓸 수 없다.

보통 재귀 단계마다 둘 이상의 재귀 호출이 필요하다면, 누산기 전달 스타일을 쓰기 어렵다.
이 어려움은 재귀 함수를 루프와 명시적 자료구조(explicit data structure)로 다시 쓰는 어려움과 비슷하며, 여기에 Lean에게 함수의 종료성(termination)까지 납득시켜야 한다는 추가 난점이 있다.
하지만 {anchorName mirrorNew (module:=Examples.Monads.Conveniences)}`BinTree.mirror`처럼 여러 재귀 호출은 흔히 자기 자신을 재귀적으로 여러 번 포함하는 생성자(constructor)를 가진 자료구조를 뜻한다.
이런 경우 구조의 깊이(depth)는 전체 크기에 대해 보통 로그적(logarithmic)이어서, 스택과 힙 사이의 거래 관계(tradeoff)가 그렇게 극단적이지 않다.
이런 함수를 꼬리 재귀로 만드는 체계적인 기법으로는 _연속 전달 스타일(continuation-passing style)_ 과 _디펑셔널라이제이션(defunctionalization)_ 이 있지만, 이는 이 책의 범위를 벗어난다.

# 연습문제(Exercises)
%%%
tag := "tail-recursion-exercises"
%%%

다음 비꼬리 재귀 함수 각각을 누산기 전달 꼬리 재귀 함수(accumulator-passing tail-recursive function)로 바꾸어 보라.


```anchor NonTailLength
def NonTail.length : List α → Nat
  | [] => 0
  | _ :: xs => NonTail.length xs + 1
```


```anchor NonTailFact
def NonTail.factorial : Nat → Nat
  | 0 => 1
  | n + 1 => factorial n * (n + 1)
```

{anchorName NonTailFilter}`NonTail.filter`를 옮긴 결과는, 꼬리 재귀를 통해 상수 스택 공간(constant stack space)을 사용하면서 입력 리스트 길이에 선형(linear) 시간으로 동작하는 프로그램이어야 한다.
원래 버전에 비해 상수 배(constant factor)의 오버헤드는 허용된다.

```anchor NonTailFilter
def NonTail.filter (p : α → Bool) : List α → List α
  | [] => []
  | x :: xs =>
    if p x then
      x :: filter p xs
    else
      filter p xs
```
