import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

example_module Examples.Intro

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Intro"

#doc (Manual) "데이터형과 패턴" =>
%%%
tag := "datatypes-and-patterns"
%%%

구조체는 여러 개의 독립적인 데이터 조각을 결합하여, 완전히 새로운 타입으로 표현되는 하나의 일관된 전체(coherent whole)로 만들 수 있게 해 준다.
이처럼 값들의 모음을 함께 묶는 구조체 같은 타입을 _곱 타입(product type)_ 이라고 부른다.
하지만 많은 도메인 개념(domain concept)은 구조체로 자연스럽게 표현되지 않는다.
예를 들어 어떤 애플리케이션(application)은 사용자 권한(user permission)을 추적해야 할 수 있는데, 어떤 사용자는 문서 소유자(document owner)이고, 어떤 사용자는 문서를 수정할 수 있으며, 다른 사용자는 읽기만 할 수 있다.
계산기(calculator)에는 덧셈(addition), 뺄셈(subtraction), 곱셈(multiplication)처럼 여러 이항 연산자(binary operator)가 있다.
구조체는 여러 선택지(choice)를 쉽게 부호화(encode)하는 방법을 제공하지 않는다.

마찬가지로 구조체는 고정된 필드 집합을 추적하는 데 훌륭하지만, 많은 애플리케이션은 임의 개수(arbitrary number)의 원소(element)를 담을 수 있는 데이터를 필요로 한다.
트리(tree), 리스트(list) 같은 고전적 자료 구조(classic data structure) 대부분은 재귀적 구조(recursive structure)를 가지며, 리스트의 꼬리(tail)가 그 자체로 리스트이거나, 이진 트리(binary tree)의 왼쪽·오른쪽 가지(branch)가 각각 다시 이진 트리이다.
앞서 말한 계산기에서 식(expression)의 구조 자체도 재귀적이다.
예를 들어 덧셈 식의 피연산자(summand)는 그 자체로 곱셈 식일 수도 있다.

선택지를 허용하는 데이터형(datatype)을 _합 타입(sum type)_ 이라고 하고, 자기 자신의 인스턴스(instance)를 포함할 수 있는 데이터형을 _재귀적 데이터형(recursive datatype)_ 이라고 한다.
재귀적 합 타입은 _귀납적 데이터형(inductive datatype)_ 이라고 부르는데, 이는 그에 대한 명제(statement)를 증명(prove)할 때 수학적 귀납법(mathematical induction)을 사용할 수 있기 때문이다.
프로그래밍에서는 귀납적 데이터형을 패턴 매칭(pattern matching)과 재귀 함수(recursive function)로 소비(consume)한다.

:::paragraph
표준 라이브러리(standard library)에 있는 내장 타입(built-in type) 중 상당수는 실제로 귀납적 데이터형이다.
예를 들어 {anchorName Bool}`Bool`은 귀납적 데이터형이다.

```anchor Bool
inductive Bool where
  | false : Bool
  | true : Bool
```

이 정의에는 두 가지 주요 부분이 있다.
첫 번째 줄은 새 타입({anchorName Bool}`Bool`)의 이름을 제공하고, 나머지 줄은 각각 하나의 생성자(constructor)를 설명한다.
구조체의 생성자와 마찬가지로, 귀납적 데이터형의 생성자는 임의의 초기화(initialization)나 검증(validation) 코드를 끼워 넣는 장소가 아니라, 다른 데이터를 담는 단순한 비활성 수신자(inert receiver) 겸 저장소(container)일 뿐이다.
구조체와 달리 귀납적 데이터형은 여러 생성자를 가질 수 있다.
여기에는 {anchorName Bool}`true`, {anchorName Bool}`false`라는 두 생성자가 있으며, 둘 다 인수를 받지 않는다.
구조체 선언이 선언된 타입 이름의 네임스페이스(namespace)에 이름을 배치하듯, 귀납적 데이터형도 생성자 이름을 네임스페이스에 둔다.
Lean 표준 라이브러리에서는 {anchorName BoolNames}`true`, {anchorName BoolNames}`false`를 이 네임스페이스에서 다시 내보내기(re-export) 때문에, 각각 {anchorName BoolNames}`Bool.true`, {anchorName BoolNames}`Bool.false` 대신 단독으로 쓸 수 있다.
:::

:::paragraph
데이터 모델링(data modeling)의 관점에서 귀납적 데이터형은 다른 언어에서 sealed abstract class를 쓰는 많은 상황과 비슷한 맥락에서 사용된다.
C#이나 Java 같은 언어에서는 {anchorName Bool}`Bool`을 다음처럼 정의할 수 있다.
```CSharp
abstract class Bool {}
class True : Bool {}
class False : Bool {}
```
하지만 이러한 표현(representation)의 세부 사항은 꽤 다르다.
특히 추상 클래스가 아닌 각 클래스는 새 타입과 데이터를 할당하는 새 방법을 동시에 만든다.
객체지향(object-oriented) 예제에서 {CSharp}`True`와 {CSharp}`False`는 둘 다 {CSharp}`Bool`보다 더 구체적인(specific) 타입인 반면, Lean 정의는 오직 새 타입 {anchorName Bool}`Bool`만 도입한다.
:::

음이 아닌 정수(non-negative integer)의 타입 {anchorName Nat}`Nat`도 귀납적 데이터형이다.

```anchor Nat
inductive Nat where
  | zero : Nat
  | succ (n : Nat) : Nat
```

여기서 {anchorName NatNames}`zero`는 0을 나타내고, {anchorName NatNames}`succ`는 어떤 다른 수의 후속자(successor)를 나타낸다.
{anchorName NatNames}`succ` 선언에 언급된 {anchorName Nat}`Nat`은 바로 지금 정의되고 있는 그 타입 {anchorName Nat}`Nat` 자체이다.
_후속자(successor)_ 란 “하나 더 큰 수”를 뜻하므로, 5의 후속자는 6이고 32,185의 후속자는 32,186이다.
이 정의를 사용하면 {anchorEvalStep four 1}`4`는 {anchorEvalStep four 0}`Nat.succ (Nat.succ (Nat.succ (Nat.succ Nat.zero)))`로 표현된다.
이 정의는 이름만 조금 다를 뿐 {anchorName even}`Bool`의 정의와 거의 같다.
유일한 실질적 차이는 {anchorName NatNames}`succ` 뒤에 {anchorTerm Nat}`(n : Nat)`이 붙어 있다는 점이다. 이는 {anchorName NatNames}`succ` 생성자가 {anchorName Nat}`Nat` 타입의 인수를 하나 받으며, 그 인수의 이름이 {anchorName Nat}`n`이라고 명시한다.
{anchorName NatNames}`zero`, {anchorName NatNames}`succ`라는 이름은 그 타입 이름을 딴 네임스페이스에 있으므로, 각각 {anchorName NatNames}`Nat.zero`, {anchorName NatNames}`Nat.succ`라고 불러야 한다.

{anchorName Nat}`n` 같은 인수 이름(argument name)은 Lean의 오류 메시지(error message)나 수학적 증명(proof)을 작성할 때 제공되는 피드백에 등장할 수 있다.
Lean에는 이름으로 인수를 제공하는 선택적 문법(optional syntax)도 있다.
하지만 일반적으로 인수 이름의 선택은 구조체 필드 이름만큼 중요하지는 않다. 인수 이름은 API의 큰 부분을 이루지 않기 때문이다.

C#이나 Java에서는 {CSharp}`Nat`을 다음처럼 정의할 수 있다.
```CSharp
abstract class Nat {}
class Zero : Nat {}
class Succ : Nat {
    public Nat n;
    public Succ(Nat pred) {
        n = pred;
    }
}
```
위의 {anchorName Bool}`Bool` 예제와 마찬가지로, 이 정의는 Lean에 대응하는 정의보다 더 많은 타입을 만든다.
또한 이 예제는 Lean 데이터형 생성자가 C#이나 Java의 생성자라기보다 추상 클래스의 하위 클래스(subclass)에 훨씬 더 가깝다는 점을 보여 준다. 여기서 보이는 생성자는 실행될 초기화 코드를 포함하기 때문이다.

합 타입(sum type)은 TypeScript에서 문자열 태그(string tag)로 식별 합집합(discriminated union)을 부호화하는 것과도 비슷하다.
TypeScript에서는 {typescript}`Nat`을 다음처럼 정의할 수 있다.
```typescript
interface Zero {
    tag: "zero";
}

interface Succ {
    tag: "succ";
    predecessor: Nat;
}

type Nat = Zero | Succ;
```
C#과 Java와 마찬가지로, 이 부호화 방식도 Lean보다 더 많은 타입을 만든다. {typescript}`Zero`, {typescript}`Succ`가 각각 독자적인 타입이기 때문이다.
또한 이는 Lean의 생성자가 JavaScript나 TypeScript에서 내용을 식별하는 태그(tag)를 포함한 객체(object)에 대응한다는 점도 보여 준다.

# 패턴 매칭
%%%
tag := "pattern-matching"
%%%

많은 언어에서는 이런 종류의 데이터를 먼저 instance-of 연산자로 어떤 하위 클래스(subclass)를 받았는지 검사한 다음, 그 하위 클래스에 존재하는 필드 값을 읽어 소비한다.
instance-of 검사는 어떤 코드를 실행할지 결정하고, 그 코드에 필요한 데이터가 준비되어 있음을 보장한다. 그리고 필드 자체가 실제 데이터를 제공한다.
Lean에서는 이 두 목적을 동시에 _패턴 매칭(pattern matching)_ 이 담당한다.

패턴 매칭을 사용하는 함수의 예로 {anchorName isZero}`isZero`가 있다. 이 함수는 인수가 {anchorName isZero}`Nat.zero`이면 {anchorName isZero}`true`를 반환하고, 그렇지 않으면 false를 반환한다.

```anchor isZero
def isZero (n : Nat) : Bool :=
  match n with
  | Nat.zero => true
  | Nat.succ k => false
```

{kw}`match` 식(expression)은 함수의 인수 {anchorName isZero}`n`을 분해(destructuring)하기 위해 제공받는다.
{anchorName isZero}`n`이 {anchorName isZero}`Nat.zero`로 만들어졌다면, 패턴 매칭의 첫 번째 분기(branch)가 선택되고 결과는 {anchorName isZero}`true`이다.
{anchorName isZero}`n`이 {anchorName isZero}`Nat.succ`로 만들어졌다면, 두 번째 분기가 선택되고 결과는 {anchorName isZero}`false`이다.

:::paragraph
{anchorEvalStep isZeroZeroSteps 0}`isZero Nat.zero`의 평가는 단계별로 다음처럼 진행된다.

```anchorEvalSteps  isZeroZeroSteps
isZero Nat.zero
===>
match Nat.zero with
| Nat.zero => true
| Nat.succ k => false
===>
true
```
:::

:::paragraph
{anchorEvalStep isZeroFiveSteps 0}`isZero 5`의 평가도 비슷하게 진행된다.

```anchorEvalSteps  isZeroFiveSteps
isZero 5
===>
isZero (Nat.succ (Nat.succ (Nat.succ (Nat.succ (Nat.succ Nat.zero)))))
===>
match Nat.succ (Nat.succ (Nat.succ (Nat.succ (Nat.succ Nat.zero)))) with
| Nat.zero => true
| Nat.succ k => false
===>
false
```
:::

{anchorName isZero}`isZero`의 패턴 두 번째 분기에 있는 {anchorName isZero}`k`는 장식용이 아니다.
그 이름은 {anchorName isZero}`Nat.succ`의 인수인 {anchorName isZero}`Nat`을 드러내고, 그 더 작은 수(smaller number)를 이름 붙여 사용할 수 있게 한다.
그러면 그 수를 이용해 식의 최종 결과를 계산할 수 있다.


:::paragraph
어떤 수 $`n`의 후속자(successor)가 $`n`보다 하나 큰 수(즉 $`n + 1`)인 것처럼, 전임자(predecessor)는 그보다 하나 작은 수이다.
{anchorName pred}`pred`가 {anchorName pred}`Nat`의 전임자를 찾는 함수라면, 다음 예제는 기대한 결과를 내야 한다.

```anchor  predFive
#eval pred 5
```

```anchorInfo predFive
4
```

```anchor predBig
#eval pred 839
```

```anchorInfo predBig
838
```
:::

:::paragraph
{anchorName Nat}`Nat`은 음수를 표현할 수 없기 때문에, {anchorName NatNames}`Nat.zero`는 약간 난처한 경우이다.
보통 {anchorName Nat}`Nat`을 다룰 때 음수를 만들어 낼 연산자(operator)는 {anchorName NatNames}`zero` 자체를 내놓도록 다시 정의된다.

```anchor predZero
#eval pred 0
```
```anchorInfo predZero
0
```
:::


{anchorName pred}`Nat`의 전임자를 찾으려면, 먼저 어떤 생성자가 그것을 만들었는지 확인해야 한다.
만약 {anchorName pred}`Nat.zero`였다면 결과는 {anchorName pred}`Nat.zero`이다.
만약 {anchorName pred}`Nat.succ`였다면, 그 아래에 있는 {anchorName plus}`Nat`을 가리키도록 {anchorName pred}`k`라는 이름을 사용한다.
그리고 이 {anchorName pred}`Nat`이 바로 원하는 전임자이므로, {anchorName pred}`Nat.succ` 분기의 결과는 {anchorName pred}`k`가 된다.

```anchor pred
def pred (n : Nat) : Nat :=
  match n with
  | Nat.zero => Nat.zero
  | Nat.succ k => k
```

:::paragraph
이 함수를 {anchorTerm predFiveSteps}`5`에 적용하면 다음 단계를 거친다.

```anchorEvalSteps  predFiveSteps
pred 5
===>
pred (Nat.succ 4)
===>
match Nat.succ 4 with
| Nat.zero => Nat.zero
| Nat.succ k => k
===>
4
```
:::

:::paragraph
패턴 매칭은 합 타입뿐 아니라 구조체에도 사용할 수 있다.
예를 들어 {anchorName depth}`Point3D`에서 세 번째 차원(third dimension)을 꺼내는 함수는 다음처럼 작성할 수 있다.

```anchor depth
def depth (p : Point3D) : Float :=
  match p with
  | { x:= h, y := w, z := d } => d
```

이 경우에는 단순히 {anchorName fragments}`Point3D.z` 접근자(accessor)를 사용하는 편이 훨씬 쉬웠겠지만, 구조체 패턴(structure pattern)이 가장 간단한 작성법인 경우도 가끔 있다.
:::

# 재귀 함수
%%%
tag := "recursive-functions"
%%%

정의되는 이름 자체를 정의 안에서 참조하는 정의를 _재귀 정의(recursive definition)_ 라고 한다.
귀납적 데이터형은 재귀적일 수 있다. 실제로 {anchorName Nat}`Nat`은 {anchorName Nat}`succ`가 또 다른 {anchorName Nat}`Nat`을 요구하므로 그런 데이터형의 예이다.
재귀적 데이터형은 사용 가능한 메모리(available memory) 같은 기술적 요인에 의해서만 제한되는 임의로 큰 데이터를 표현할 수 있다.
데이터형 정의 안에 자연수 하나마다 생성자 하나를 모두 적어 둘 수 없는 것처럼, 가능한 모든 경우마다 패턴 매칭 분기 하나씩을 적는 것도 불가능하다.

:::paragraph
재귀적 데이터형은 재귀 함수와 잘 어울린다.
{anchorName even}`Nat` 위의 간단한 재귀 함수 하나는 인수가 짝수(even)인지 검사한다.
이 경우 {anchorName even}`Nat.zero`는 짝수이다.
이처럼 재귀가 없는 코드 분기를 _기저 사례(base case)_ 라고 부른다.
홀수의 후속자는 짝수이고, 짝수의 후속자는 홀수이다.
즉, {anchorName even}`Nat.succ`로 만들어진 수는 그 인수가 짝수가 아닐 때 그리고 그때에만 짝수이다.

```anchor even
def even (n : Nat) : Bool :=
  match n with
  | Nat.zero => true
  | Nat.succ k => not (even k)
```

:::


{anchorName even}`Nat`에 대한 재귀 함수를 작성할 때 이러한 사고 패턴은 전형적이다.
먼저 {anchorName even}`Nat.zero`에 대해 무엇을 할지 정한다.
그다음 임의의 {anchorName even}`Nat`에 대한 결과를 그 후속자에 대한 결과로 바꾸는 방법을 결정하고, 그 변환을 재귀 호출(recursive call)의 결과에 적용한다.
이 패턴을 _구조적 재귀(structural recursion)_ 라고 부른다.

:::paragraph
많은 언어와 달리 Lean은 기본적으로 모든 재귀 함수가 결국 기저 사례에 도달하도록 보장한다.
프로그래밍 관점에서 이는 우발적인 무한 루프(infinite loop)를 막아 준다.
하지만 이 기능은 정리(theorem)를 증명할 때 특히 중요하다. 무한 루프는 큰 어려움을 일으키기 때문이다.
그 결과 Lean은 원래 수 자체에 대해 재귀 호출을 시도하는 {anchorName even}`even` 버전을 받아들이지 않는다.

```anchor evenLoops
def evenLoops (n : Nat) : Bool :=
  match n with
  | Nat.zero => true
  | Nat.succ k => not (evenLoops n)
```
오류 메시지(error message)의 핵심은 Lean이 이 재귀 함수가 항상 기저 사례에 도달한다는 사실을 판정하지 못했다는 점이다(실제로 도달하지 않기 때문이다).

```anchorError evenLoops
다음 함수의 종료(termination)를 보일 수 없습니다
  evenLoops
오류:
구조적 재귀(structural recursion)를 추론하지 못했습니다:
evenLoops의 매개변수(parameter) n은 고려하지 않습니다:
  재귀 호출(recursive call)에서 바뀌지 않기 때문입니다
구조적 재귀에 적합한 매개변수가 없습니다

well-founded recursion을 사용할 수 없습니다. `evenLoops`는 (고정되지 않은) 인수를 받지 않습니다
```

:::

:::paragraph
덧셈(addition)은 인수를 두 개 받지만, 실제로는 그중 하나만 검사하면 된다.
수 $`n`에 0을 더하려면 그냥 $`n`을 반환하면 된다.
$`k`의 후속자를 $`n`에 더하려면, $`k`를 $`n`에 더한 결과의 후속자를 취하면 된다.

```anchor plus
def plus (n : Nat) (k : Nat) : Nat :=
  match k with
  | Nat.zero => n
  | Nat.succ k' => Nat.succ (plus n k')
```

:::

:::paragraph
{anchorName plus}`plus` 정의에서 {anchorName plus}`k'`라는 이름은 그것이 인수 {anchorName plus}`k`와 관련은 있지만 동일하지는 않다는 점을 나타내기 위해 선택되었다.
예를 들어 {anchorEvalStep plusThreeTwo 0}`plus 3 2`의 평가 과정을 따라가면 다음 단계를 거친다.

```anchorEvalSteps  plusThreeTwo
plus 3 2
===>
plus 3 (Nat.succ (Nat.succ Nat.zero))
===>
match Nat.succ (Nat.succ Nat.zero) with
| Nat.zero => 3
| Nat.succ k' => Nat.succ (plus 3 k')
===>
Nat.succ (plus 3 (Nat.succ Nat.zero))
===>
Nat.succ (match Nat.succ Nat.zero with
| Nat.zero => 3
| Nat.succ k' => Nat.succ (plus 3 k'))
===>
Nat.succ (Nat.succ (plus 3 Nat.zero))
===>
Nat.succ (Nat.succ (match Nat.zero with
| Nat.zero => 3
| Nat.succ k' => Nat.succ (plus 3 k')))
===>
Nat.succ (Nat.succ 3)
===>
5
```
:::

:::paragraph
덧셈을 생각하는 한 가지 방법은 $`n + k`가 {anchorName times}`Nat.succ`를 $`k`번 $`n`에 적용하는 것이라고 보는 것이다.
비슷하게 곱셈 $`n × k`는 $`n`을 자기 자신에게 $`k`번 더하는 것이고, 뺄셈 $`n - k`는 $`n`의 전임자를 $`k`번 취하는 것이다.

```anchor times
def times (n : Nat) (k : Nat) : Nat :=
  match k with
  | Nat.zero => Nat.zero
  | Nat.succ k' => plus n (times n k')
```

```anchor minus
def minus (n : Nat) (k : Nat) : Nat :=
  match k with
  | Nat.zero => n
  | Nat.succ k' => pred (minus n k')
```

:::

:::paragraph
모든 함수를 구조적 재귀만으로 쉽게 작성할 수 있는 것은 아니다.
덧셈을 반복된 {anchorName plus}`Nat.succ`로, 곱셈을 반복된 덧셈으로, 뺄셈을 반복된 전임자 취하기로 이해하면, 나눗셈(division)은 반복된 뺄셈으로 구현할 수 있을 것처럼 보인다.
이 경우 분자(numerator)가 제수(divisor)보다 작으면 결과는 0이다.
그렇지 않으면 결과는, 분자에서 제수를 뺀 값을 제수로 나눈 결과의 후속자이다.

```anchor div
def div (n : Nat) (k : Nat) : Nat :=
  if n < k then
    0
  else Nat.succ (div (n - k) k)
```
:::

:::paragraph
두 번째 인수가 {anchorTerm div}`0`이 아니기만 하면, 이 프로그램은 항상 기저 사례(base case)를 향해 전진하므로 종료한다.
하지만 이것은 구조적 재귀는 아니다. 0에 대한 결과를 찾고, 더 작은 {anchorName div}`Nat`에 대한 결과를 그것의 후속자에 대한 결과로 바꾸는 패턴을 따르지 않기 때문이다.
특히 함수의 재귀 호출은 입력 생성자(constructor)의 인수가 아니라 다른 함수 호출의 결과에 적용된다.
따라서 Lean은 다음 메시지와 함께 이를 거부한다.

```anchorError div
다음 함수의 종료(termination)를 보일 수 없습니다
  div
오류:
구조적 재귀(structural recursion)를 추론하지 못했습니다:
div의 매개변수(parameter) k는 고려하지 않습니다:
  재귀 호출에서 바뀌지 않기 때문입니다
매개변수 k를 사용할 수 없습니다:
  재귀 적용(recursive application)을 제거하지 못했습니다
    div (n - k) k


종료를 증명(prove)하지 못했습니다. 가능한 해결책:
  - 남은 목표(goal)를 증명하기 위해 `have` 식(expression)을 사용한다
  - 다른 well-founded relation을 지정하기 위해 `termination_by`를 사용한다
  - 이런 종류의 목표를 처리할 자신만의 tactic을 지정하기 위해 `decreasing_by`를 사용한다
k n : Nat
h✝ : ¬n < k
⊢ n - k < n
```

이 메시지는 {anchorName div}`div`에 종료에 대한 수동 증명(manual proof of termination)이 필요하다는 뜻이다.
이 주제는 {ref "division-as-iterated-subtraction"}[마지막 장]에서 살펴본다.
:::
