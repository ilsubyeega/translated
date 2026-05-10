import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Monads.Class"

#doc (Manual) "예제: 모나드에서의 산술" =>
%%%
tag := "monads-arithmetic-example"
%%%

모나드(monad)는 부수 효과(side effect)가 없는 언어(language) 안에, 부수 효과를 갖는 프로그램(program)을 인코딩(encode)하는 방법이다.
이를 두고 순수 함수형 프로그램(pure functional program)에는 중요한 무언가가 빠져 있어서, 평범한 프로그램 하나를 쓰기 위해서도 프로그래머가 복잡한 우회책을 써야 한다는 자백처럼 받아들이기 쉽다.
하지만 {moduleName}`Monad` API를 사용하는 데에는 분명 문법적 비용(syntactic cost)이 따르지만, 그 대신 두 가지 중요한 이점(benefit)이 있다.
 1. 프로그램은 자신이 어떤 효과(effect)를 사용하는지 타입(type)에 정직하게 드러내야 한다. 타입 시그니처(type signature)를 잠깐 보기만 해도, 그 프로그램이 무엇을 받아 무엇을 돌려주는지만이 아니라 _무엇을 할 수 있는지 전체_ 가 드러난다.
 2. 모든 언어가 같은 효과를 제공하는 것은 아니다. 예를 들어 예외(exception)를 가진 언어는 일부뿐이다. 다른 언어는 Icon의 다중 값 탐색(searching over multiple values)이나 Scheme, Ruby의 continuation처럼 독특하고 이국적인 효과(exotic effect)를 제공하기도 한다. 모나드는 _어떤_ 효과든 인코딩할 수 있기 때문에, 프로그래머는 언어 개발자(language developer)가 미리 제공해 둔 효과에 갇히지 않고, 주어진 애플리케이션(application)에 가장 잘 맞는 효과를 선택할 수 있다.

다양한 모나드에서 의미를 가질 수 있는 프로그램의 한 예는 산술 식(arithmetic expression)을 평가하는 평가기(evaluator)다.

# 산술 식
%%%
tag := "monads-arithmetic-example-expr"
%%%

:::paragraph
산술 식(arithmetic expression)은 리터럴 정수(literal integer)이거나, 두 식에 적용된 원시 이항 연산자(primitive binary operator)다. 여기서 연산자는 덧셈(addition), 뺄셈(subtraction), 곱셈(multiplication), 나눗셈(division)이다.

```anchor ExprArith
inductive Expr (op : Type) where
  | const : Int → Expr op
  | prim : op → Expr op → Expr op → Expr op


inductive Arith where
  | plus
  | minus
  | times
  | div
```
:::

:::paragraph
식 {lit}`2 + 3`은 다음처럼 표현된다.

```anchor twoPlusThree
open Expr in
open Arith in
def twoPlusThree : Expr Arith :=
  prim plus (const 2) (const 3)
```
그리고 {lit}`14 / (45 - 5 * 9)`는 다음처럼 표현된다.
```anchor exampleArithExpr
open Expr in
open Arith in
def fourteenDivided : Expr Arith :=
  prim div (const 14)
    (prim minus (const 45)
      (prim times (const 5)
        (const 9)))
```
:::

# 식 평가하기
%%%
tag := "monads-arithmetic-example-eval"
%%%

:::paragraph
식에는 나눗셈이 포함되어 있고, 0으로 나누기는 정의되지 않으므로 평가(evaluation)는 실패할 수 있다.
실패를 표현하는 한 가지 방법은 {anchorName evaluateOptionCommingled}`Option`을 사용하는 것이다.

```anchor evaluateOptionCommingled
def evaluateOption : Expr Arith → Option Int
  | Expr.const i => pure i
  | Expr.prim p e1 e2 =>
    evaluateOption e1 >>= fun v1 =>
    evaluateOption e2 >>= fun v2 =>
    match p with
    | Arith.plus => pure (v1 + v2)
    | Arith.minus => pure (v1 - v2)
    | Arith.times => pure (v1 * v2)
    | Arith.div => if v2 == 0 then none else pure (v1 / v2)
```
:::

:::paragraph
이 정의는 {anchorTerm MonadOptionExcept}`Monad Option` 인스턴스(instance)를 사용해 이항 연산자의 양쪽 분기(branch)를 평가할 때 생길 수 있는 실패를 전파(propagate)한다.
하지만 이 함수는 두 가지 관심사(concern)를 섞고 있다. 부분식(subexpression)을 평가하는 일과, 그 결과에 이항 연산자를 적용하는 일이다.
이를 두 함수로 분리하면 더 나아진다.

```anchor evaluateOptionSplit
def applyPrim : Arith → Int → Int → Option Int
  | Arith.plus, x, y => pure (x + y)
  | Arith.minus, x, y => pure (x - y)
  | Arith.times, x, y => pure (x * y)
  | Arith.div, x, y => if y == 0 then none else pure (x / y)

def evaluateOption : Expr Arith → Option Int
  | Expr.const i => pure i
  | Expr.prim p e1 e2 =>
    evaluateOption e1 >>= fun v1 =>
    evaluateOption e2 >>= fun v2 =>
    applyPrim p v1 v2
```
:::

:::paragraph
{anchorTerm fourteenDivOption}`#eval evaluateOption fourteenDivided`를 실행하면 예상대로 {anchorInfo fourteenDivOption}`none`이 나오지만, 이것은 그다지 유용한 오류 메시지(error message)는 아니다.
코드가 {anchorName MonadOptionExcept}`none` 생성자를 직접 다루는 대신 {lit}`>>=`를 사용해 작성되어 있기 때문에, 실패 시 오류 메시지를 제공하도록 바꾸려면 아주 작은 수정만으로 충분하다.

```anchor evaluateExcept
def applyPrim : Arith → Int → Int → Except String Int
  | Arith.plus, x, y => pure (x + y)
  | Arith.minus, x, y => pure (x - y)
  | Arith.times, x, y => pure (x * y)
  | Arith.div, x, y =>
    if y == 0 then
      Except.error s!"Tried to divide {x} by zero"
    else pure (x / y)

def evaluateExcept : Expr Arith → Except String Int
  | Expr.const i => pure i
  | Expr.prim p e1 e2 =>
    evaluateExcept e1 >>= fun v1 =>
    evaluateExcept e2 >>= fun v2 =>
    applyPrim p v1 v2
```
차이는 타입 시그니처가 {anchorTerm evaluateExcept}`Except String`을 언급한다는 점과, 실패하는 경우가 {anchorName evaluateExcept}`Except.error`를 사용한다는 점뿐이다. {anchorName evaluateM}`none`을 쓰던 자리를 바꾼 셈이다.
평가기(evaluator)를 자신의 모나드(monad)에 대해 다형적(polymorphic)으로 만들고, {anchorName evaluateM}`applyPrim`을 인수로 넘기면, 하나의 평가기로 두 종류의 오류 보고(error reporting)를 모두 처리할 수 있다.

```anchor evaluateM
def applyPrimOption : Arith → Int → Int → Option Int
  | Arith.plus, x, y => pure (x + y)
  | Arith.minus, x, y => pure (x - y)
  | Arith.times, x, y => pure (x * y)
  | Arith.div, x, y =>
    if y == 0 then
      none
    else pure (x / y)

def applyPrimExcept : Arith → Int → Int → Except String Int
  | Arith.plus, x, y => pure (x + y)
  | Arith.minus, x, y => pure (x - y)
  | Arith.times, x, y => pure (x * y)
  | Arith.div, x, y =>
    if y == 0 then
      Except.error s!"Tried to divide {x} by zero"
    else pure (x / y)

def evaluateM [Monad m]
    (applyPrim : Arith → Int → Int → m Int) :
    Expr Arith → m Int
  | Expr.const i => pure i
  | Expr.prim p e1 e2 =>
    evaluateM applyPrim e1 >>= fun v1 =>
    evaluateM applyPrim e2 >>= fun v2 =>
    applyPrim p v1 v2
```
:::

{anchorName evaluateMOption}`applyPrimOption`과 함께 사용하면, 첫 번째 평가기와 똑같이 동작한다.
```anchor evaluateMOption
#eval evaluateM applyPrimOption fourteenDivided
```
```anchorInfo evaluateMOption
none
```
마찬가지로 {anchorName evaluateMExcept}`applyPrimExcept`와 함께 사용하면, 오류 메시지를 포함하는 버전과 똑같이 동작한다.
```anchor evaluateMExcept
#eval evaluateM applyPrimExcept fourteenDivided
```
```anchorInfo evaluateMExcept
Except.error "Tried to divide 14 by zero"
```

:::paragraph
이 코드는 아직 더 개선할 수 있다.
함수 {anchorName evaluateMOption}`applyPrimOption`과 {anchorName evaluateMExcept}`applyPrimExcept`는 나눗셈을 처리하는 방식만 다르므로, 이 차이를 평가기의 다른 매개변수(parameter)로 뽑아낼 수 있다.

```anchor evaluateMRefactored
def applyDivOption (x : Int) (y : Int) : Option Int :=
    if y == 0 then
      none
    else pure (x / y)

def applyDivExcept (x : Int) (y : Int) : Except String Int :=
    if y == 0 then
      Except.error s!"Tried to divide {x} by zero"
    else pure (x / y)

def applyPrim [Monad m]
    (applyDiv : Int → Int → m Int) :
    Arith → Int → Int → m Int
  | Arith.plus, x, y => pure (x + y)
  | Arith.minus, x, y => pure (x - y)
  | Arith.times, x, y => pure (x * y)
  | Arith.div, x, y => applyDiv x y

def evaluateM [Monad m]
    (applyDiv : Int → Int → m Int) :
    Expr Arith → m Int
  | Expr.const i => pure i
  | Expr.prim p e1 e2 =>
    evaluateM applyDiv e1 >>= fun v1 =>
    evaluateM applyDiv e2 >>= fun v2 =>
    applyPrim applyDiv p v1 v2
```

이렇게 리팩터링(refactor)한 코드에서는 두 코드 경로(code path)가 실패(failure)를 다루는 방식에서만 다르다는 사실이 완전히 드러난다.
:::

# 추가 효과
%%%
tag := "monads-arithmetic-example-effects"
%%%

실패와 예외만이 평가기(evaluator)를 다룰 때 흥미로운 효과(effect)는 아니다.
나눗셈이 만들어 내는 유일한 부수 효과가 실패라면, 식(expression)에 다른 원시 연산자(primitive operator)를 추가하면 또 다른 효과를 표현할 수 있게 된다.

첫 번째 단계는 추가적인 리팩터링으로, 원시 연산자(primitives)의 데이터형에서 나눗셈을 분리하는 것이다.

```anchor PrimCanFail
inductive Prim (special : Type) where
  | plus
  | minus
  | times
  | other : special → Prim special

inductive CanFail where
  | div
```
이름 {anchorName PrimCanFail}`CanFail`은 나눗셈이 도입하는 효과가 잠재적 실패(potential failure)임을 암시한다.

두 번째 단계는 {anchorName evaluateMMorePoly}`evaluateM`의 나눗셈 처리기(handler) 인수의 범위를 넓혀, 어떤 특수 연산자(special operator)든 처리할 수 있게 만드는 것이다.

```anchor evaluateMMorePoly
def divOption : CanFail → Int → Int → Option Int
  | CanFail.div, x, y => if y == 0 then none else pure (x / y)

def divExcept : CanFail → Int → Int → Except String Int
  | CanFail.div, x, y =>
    if y == 0 then
      Except.error s!"Tried to divide {x} by zero"
    else pure (x / y)

def applyPrim [Monad m]
    (applySpecial : special → Int → Int → m Int) :
    Prim special → Int → Int → m Int
  | Prim.plus, x, y => pure (x + y)
  | Prim.minus, x, y => pure (x - y)
  | Prim.times, x, y => pure (x * y)
  | Prim.other op, x, y => applySpecial op x y

def evaluateM [Monad m]
    (applySpecial : special → Int → Int → m Int) :
    Expr (Prim special) → m Int
  | Expr.const i => pure i
  | Expr.prim p e1 e2 =>
    evaluateM applySpecial e1 >>= fun v1 =>
    evaluateM applySpecial e2 >>= fun v2 =>
    applyPrim applySpecial p v1 v2
```

## 효과가 없는 경우
%%%
tag := "monads-arithmetic-example-no-effects"
%%%

타입 {anchorName applyEmpty}`Empty`에는 생성자(constructor)가 하나도 없고, 따라서 값(value)도 없다. 이는 Scala와 Kotlin의 {Kotlin}`Nothing` 타입과 비슷하다.
Scala와 Kotlin에서 {Kotlin}`Nothing`은 결과를 결코 반환하지 않는 계산(computation), 예를 들어 프로그램을 중단시키거나 예외를 던지거나 영원히 무한 루프(infinite loop)에 빠지는 함수(function)를 나타낼 수 있다.
또한 인수(argument)나 메서드(method)의 타입이 {Kotlin}`Nothing`이라는 것은 적절한 인수값이 결코 존재하지 않으므로 죽은 코드(dead code)라는 뜻이 된다.
Lean은 무한 루프와 예외를 지원하지 않지만, {anchorName applyEmpty}`Empty`는 함수가 호출될 수 없음을 타입 시스템(type system)에 알리는 표시로 여전히 유용하다.
타입에 생성자가 하나도 없을 때, 식 {anchorName nomatch}`E`에 대해 {anchorTerm nomatch}`nomatch E` 구문을 사용하면, Lean에게 현재 식이 결과를 반환할 필요가 없다고 알려 준다. 애초에 호출될 수 없었기 때문이다.

{anchorName PrimCanFail}`Prim`의 매개변수(parameter)로 {anchorName applyEmpty}`Empty`를 사용하면, {anchorName evaluateMMorePoly}`Prim.plus`, {anchorName evaluateMMorePoly}`Prim.minus`, {anchorName evaluateMMorePoly}`Prim.times` 외에 더 이상의 경우(case)가 없음을 뜻하게 된다. {anchorName evaluateMMorePoly}`Prim.other` 생성자에 넣을 {anchorName nomatch}`Empty` 타입의 값을 만들 수 없기 때문이다.
{anchorName nomatch}`Empty` 타입의 연산자를 두 정수에 적용하는 함수는 결코 호출될 수 없으므로, 결과를 실제로 반환할 필요도 없다.
따라서 이 함수는 _어떤_ 모나드에서든 사용할 수 있다.

```anchor applyEmpty
def applyEmpty [Monad m] (op : Empty) (_ : Int) (_ : Int) : m Int :=
  nomatch op
```
이것을 항등 모나드(identity monad) {anchorName evalId}`Id`와 함께 사용하면, 아무 효과도 없는 식을 평가할 수 있다.
```anchor evalId
open Expr Prim in
#eval evaluateM (m := Id) applyEmpty (prim plus (const 5) (const (-14)))
```
```anchorInfo evalId
-9
```

## 비결정적 탐색
%%%
tag := "nondeterministic-search"
%%%

0으로 나누기를 만났을 때 단순히 실패하는 대신, 백트래킹(backtracking)하여 다른 입력(input)을 시도하는 것도 충분히 그럴듯하다.
적절한 모나드(monad)만 있다면, 바로 그 동일한 {anchorName evalId}`evaluateM`가 실패하지 않는 해답(answer)들의 _집합(set)_ 에 대해 비결정적 탐색(nondeterministic search)을 수행할 수 있다.
이를 위해서는 나눗셈뿐 아니라, 결과를 선택(choice)하는 방법을 식의 언어(language of expressions)에 추가해야 한다.
그 한 가지 방법은 {lit}`choose`라는 함수를 추가해, 평가기가 실패하지 않는 결과를 찾는 동안 두 인수 가운데 하나를 고르도록 지시하는 것이다.

이제 평가기의 결과는 단일 값(single value)이 아니라 값의 다중집합(multiset)이 된다.
다중집합으로 평가할 때의 규칙은 다음과 같다.
 * 상수(constants) $`n`은 한 원소 집합(singleton set) $`\{n\}`으로 평가된다.
 * 나눗셈을 제외한 산술 연산자(arithmetic operator)는 두 피연산자의 데카르트 곱(Cartesian product)에 속한 각 쌍에 대해 호출되므로, $`X + Y`는 $`\{ x + y \mid x ∈ X, y ∈ Y \}`로 평가된다.
 * 나눗셈 $`X / Y`는 $`\{ x / y \mid x ∈ X, y ∈ Y, y ≠ 0\}`로 평가된다. 다시 말해 $`Y` 안에 있는 모든 $`0` 값은 버려진다.
 * 선택(choice) $`\mathrm{choose}(x, y)`는 $`\{ x, y \}`로 평가된다.

예를 들어 $`1 + \mathrm{choose}(2, 5)`는 $`\{ 3, 6 \}`으로, $`1 + 2 / 0`은 $`\{\}`으로, $`90 / (\mathrm{choose}(-5, 5) + 5)`는 $`\{ 9 \}`로 평가된다.
진짜 집합(true set) 대신 다중집합을 사용하면, 원소의 유일성(uniqueness)을 검사할 필요가 없어져 코드가 단순해진다.

:::paragraph
이 비결정적 효과(nondeterministic effect)를 나타내는 모나드는, 해답이 전혀 없는 상황과, 최소 하나의 해답이 있으면서 그 뒤에 더 많은 해답이 남아 있는 상황을 표현할 수 있어야 한다.

```anchor Many (module := Examples.Monads.Many)
inductive Many (α : Type) where
  | none : Many α
  | more : α → (Unit → Many α) → Many α
```
이 데이터형은 {anchorName fromList (module:=Examples.Monads.Many)}`List`와 매우 닮아 있다.
차이는 {anchorName etc}`List.cons`가 리스트의 나머지 부분(rest of the list)을 저장하는 데 비해, {anchorName Many (module:=Examples.Monads.Many)}`more`는 남은 값들을 필요할 때(on demand) 계산해야 하는 함수(function)를 저장한다는 점이다.
이는 {anchorName Many (module:=Examples.Monads.Many)}`Many`의 소비자(consumer)가 원하는 수만큼 결과를 찾은 시점에서 탐색(search)을 멈출 수 있음을 뜻한다.
:::

:::paragraph
하나의 결과(single result)는 더 이상의 결과를 돌려주지 않는 {anchorName Many (module:=Examples.Monads.Many)}`more` 생성자로 표현된다.

```anchor one (module := Examples.Monads.Many)
def Many.one (x : α) : Many α := Many.more x (fun () => Many.none)
```
:::

:::paragraph
결과 다중집합(result multiset) 둘의 합집합(union)은 첫 번째 다중집합이 비어 있는지 검사해서 계산할 수 있다.
비어 있다면 두 번째 다중집합이 곧 합집합이다.
비어 있지 않다면, 합집합은 첫 번째 다중집합의 첫 원소와, 첫 번째 다중집합의 나머지 부분과 두 번째 다중집합의 합집합으로 이루어진다.

```anchor union (module := Examples.Monads.Many)
def Many.union : Many α → Many α → Many α
  | Many.none, ys => ys
  | Many.more x xs, ys => Many.more x (fun () => union (xs ()) ys)
```
:::

:::paragraph
탐색 과정을 값들의 리스트(list)로 시작하는 것이 편리할 때가 있다.
{anchorName fromList (module:=Examples.Monads.Many)}`Many.fromList`는 리스트를 결과 다중집합으로 바꾼다.

```anchor fromList (module := Examples.Monads.Many)
def Many.fromList : List α → Many α
  | [] => Many.none
  | x :: xs => Many.more x (fun () => fromList xs)
```

비슷하게, 탐색을 한 번 기술(specify)하고 나면, 일정 개수의 값들만 꺼내거나 모든 값을 꺼내는 것도 편리하다.

```anchor take (module := Examples.Monads.Many)
def Many.take : Nat → Many α → List α
  | 0, _ => []
  | _ + 1, Many.none => []
  | n + 1, Many.more x xs => x :: (xs ()).take n

def Many.takeAll : Many α → List α
  | Many.none => []
  | Many.more x xs => x :: (xs ()).takeAll
```
:::

{anchorTerm MonadMany (module:=Examples.Monads.Many)}`Monad Many` 인스턴스는 {anchorName MonadContract}`bind` 연산자를 필요로 한다.
비결정적 탐색에서 두 연산을 순차화(sequence)하는 것은 첫 단계에서 가능한 모든 경우(possibility)를 가져와, 그 각각에 대해 프로그램의 나머지 부분을 실행한 뒤 결과들의 합집합을 취하는 일이다.
다르게 말하면, 첫 단계가 가능한 해답을 셋 돌려주면, 두 번째 단계는 그 셋 모두에 대해 시도되어야 한다.
두 번째 단계는 각 입력마다 임의의 개수의 해답을 돌려줄 수 있으므로, 그 합집합을 취하면 전체 탐색 공간(search space)이 표현된다.

```anchor bind (module := Examples.Monads.Many)
def Many.bind : Many α → (α → Many β) → Many β
  | Many.none, _ =>
    Many.none
  | Many.more x xs, f =>
    (f x).union (bind (xs ()) f)
```

{anchorName MonadMany (module:=Examples.Monads.Many)}`Many.one`과 {anchorName MonadMany (module:=Examples.Monads.Many)}`Many.bind`는 모나드 계약(contract)을 만족한다.
{anchorTerm bindLeft (module:=Examples.Monads.Many)}`Many.bind (Many.one v) f`가 {anchorTerm bindLeft (module:=Examples.Monads.Many)}`f v`와 같은지 확인하려면, 식을 가능한 한 멀리까지 평가해 보면 된다.
```anchorEvalSteps bindLeft (module := Examples.Monads.Many)
Many.bind (Many.one v) f
===>
Many.bind (Many.more v (fun () => Many.none)) f
===>
(f v).union (Many.bind Many.none f)
===>
(f v).union Many.none
```
빈 다중집합(empty multiset)은 {anchorName union (module:=Examples.Monads.Many)}`union`의 오른쪽 항등원(right identity)이므로, 답은 {anchorTerm bindLeft (module:=Examples.Monads.Many)}`f v`와 동치다.
{anchorTerm bindOne (module:=Examples.Monads.Many)}`Many.bind v Many.one`이 {anchorName bindOne (module:=Examples.Monads.Many)}`v`와 같은지 확인하려면, {anchorName bindOne (module:=Examples.Monads.Many)}`Many.bind`가 {anchorName bindOne (module:=Examples.Monads.Many)}`v`의 각 원소에 {anchorName one (module:=Examples.Monads.Many)}`Many.one`을 적용한 결과들의 합집합을 취한다는 점을 생각하면 된다.
즉, {anchorName bindOne (module:=Examples.Monads.Many)}`v`가 {anchorTerm vSet (module:=Examples.Monads.Many)}`{v₁, v₂, v₃, …, vₙ}` 형태라면, {anchorTerm bindOne (module:=Examples.Monads.Many)}`Many.bind v Many.one`은 {anchorTerm vSets (module:=Examples.Monads.Many)}`{v₁} ∪ {v₂} ∪ {v₃} ∪ … ∪ {vₙ}`이고, 이는 다시 {anchorTerm vSet (module:=Examples.Monads.Many)}`{v₁, v₂, v₃, …, vₙ}`와 같다.

마지막으로 {anchorName bind (module:=Examples.Monads.Many)}`Many.bind`가 결합적(associative)인지 확인하려면, {anchorTerm bindBindLeft (module:=Examples.Monads.Many)}`Many.bind (Many.bind v f) g`가 {anchorTerm bindBindRight (module:=Examples.Monads.Many)}`Many.bind v (fun x => Many.bind (f x) g)`와 같은지 보면 된다.
{anchorName bindBindRight (module:=Examples.Monads.Many)}`v`가 {anchorTerm vSet (module:=Examples.Monads.Many)}`{v₁, v₂, v₃, …, vₙ}` 형태라면,
```anchorEvalSteps bindUnion (module := Examples.Monads.Many)
Many.bind v f
===>
f v₁ ∪ f v₂ ∪ f v₃ ∪ … ∪ f vₙ
```
이고, 이는 곧 다음을 뜻한다.
```anchorEvalSteps bindBindLeft (module := Examples.Monads.Many)
Many.bind (Many.bind v f) g
===>
Many.bind (f v₁) g ∪
Many.bind (f v₂) g ∪
Many.bind (f v₃) g ∪
… ∪
Many.bind (f vₙ) g
```
비슷하게,
```anchorEvalSteps bindBindRight (module := Examples.Monads.Many)
Many.bind v (fun x => Many.bind (f x) g)
===>
(fun x => Many.bind (f x) g) v₁ ∪
(fun x => Many.bind (f x) g) v₂ ∪
(fun x => Many.bind (f x) g) v₃ ∪
… ∪
(fun x => Many.bind (f x) g) vₙ
===>
Many.bind (f v₁) g ∪
Many.bind (f v₂) g ∪
Many.bind (f v₃) g ∪
… ∪
Many.bind (f vₙ) g
```
따라서 양변은 같고, {anchorName bindAssoc (module:=Examples.Monads.Many)}`Many.bind`는 결합적이다.

그 결과 얻어지는 모나드 인스턴스는 다음과 같다.

```anchor MonadMany (module := Examples.Monads.Many)
instance : Monad Many where
  pure := Many.one
  bind := Many.bind
```
이 모나드를 사용하는 한 가지 탐색 예시는, 리스트 안에서 합이 15가 되는 숫자 조합(combination)들을 모두 찾는다.

```anchor addsTo (module := Examples.Monads.Many)
def addsTo (goal : Nat) : List Nat → Many (List Nat)
  | [] =>
    if goal == 0 then
      pure []
    else
      Many.none
  | x :: xs =>
    if x > goal then
      addsTo goal xs
    else
      (addsTo goal xs).union
        (addsTo (goal - x) xs >>= fun answer =>
         pure (x :: answer))
```
탐색 과정(search process)은 리스트에 대해 재귀적(recursive)이다.
빈 리스트는 목표값(goal)이 {anchorTerm addsTo (module:=Examples.Monads.Many)}`0`일 때 성공적인 탐색(successful search)이며, 그렇지 않으면 실패한다.
리스트가 비어 있지 않을 때는 두 가지 가능성이 있다. 머리(head)가 목표보다 커서 어떤 성공적인 탐색에도 참여할 수 없거나, 그렇지 않아서 참여할 수 있거나 둘 중 하나다.
머리가 후보(candidate)가 _아니라면_, 탐색은 꼬리(tail)에서 계속된다.
머리가 후보라면, {anchorName union (module:=Examples.Monads.Many)}`Many.union`으로 결합해야 하는 두 가지 가능성이 생긴다. 찾은 해답이 머리를 포함하거나, 포함하지 않거나이다.
머리를 포함하지 않는 해답은 꼬리에 대한 재귀 호출(recursive call)로 찾고, 머리를 포함하는 해답은 목표에서 머리를 빼고 재귀 호출의 해답들 앞에 그 머리를 붙여서 얻는다.

보조 함수 {anchorName printList (module:=Examples.Monads.Many)}`printList`는 결과 하나가 한 줄에 하나씩 표시되도록 해 준다.

```anchor printList (module := Examples.Monads.Many)
def printList [ToString α] : List α → IO Unit
  | [] => pure ()
  | x :: xs => do
    IO.println x
    printList xs
```
```anchor addsToFifteen (module := Examples.Monads.Many)
#eval printList (addsTo 15 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]).takeAll
```
```anchorInfo addsToFifteen (module := Examples.Monads.Many)
[7, 8]
[6, 9]
[5, 10]
[4, 5, 6]
[3, 5, 7]
[3, 4, 8]
[2, 6, 7]
[2, 5, 8]
[2, 4, 9]
[2, 3, 10]
[2, 3, 4, 6]
[1, 6, 8]
[1, 5, 9]
[1, 4, 10]
[1, 3, 5, 6]
[1, 3, 4, 7]
[1, 2, 5, 7]
[1, 2, 4, 8]
[1, 2, 3, 9]
[1, 2, 3, 4, 5]
```

:::paragraph
여러 결과의 다중집합(multiset)을 생성하는 산술 평가기로 돌아가 보면, {anchorName NeedsSearch}`choose` 연산자를 사용해 값을 비결정적으로 선택할 수 있고, 0으로 나누는 경우에는 이전까지의 선택이 무효가 된다.

```anchor NeedsSearch
inductive NeedsSearch
  | div
  | choose

def applySearch : NeedsSearch → Int → Int → Many Int
  | NeedsSearch.choose, x, y =>
    Many.fromList [x, y]
  | NeedsSearch.div, x, y =>
    if y == 0 then
      Many.none
    else Many.one (x / y)
```
:::

:::paragraph
이 연산자들을 사용하면 앞선 예제들을 평가할 수 있다.

```anchor opening
open Expr Prim NeedsSearch
```
```anchor searchA
#eval
  (evaluateM applySearch
    (prim plus (const 1)
      (prim (other choose) (const 2)
        (const 5)))).takeAll
```
```anchorInfo searchA
[3, 6]
```
```anchor searchB
#eval
  (evaluateM applySearch
    (prim plus (const 1)
      (prim (other div) (const 2)
        (const 0)))).takeAll
```
```anchorInfo searchB
[]
```
```anchor searchC
#eval
  (evaluateM applySearch
    (prim (other div) (const 90)
      (prim plus (prim (other choose) (const (-5)) (const 5))
        (const 5)))).takeAll
```
```anchorInfo searchC
[9]
```
:::

## 사용자 정의 환경
%%%
tag := "custom-environments"
%%%

평가기(evaluator)는 문자열(string)을 연산자로 사용할 수 있게 하고, 그 문자열을 구현 함수(function implementation)에 대응시키는 매핑(mapping)을 제공함으로써 사용자 확장 가능(user-extensible)하게 만들 수 있다.
예를 들어 사용자는 나머지(remainder) 연산자나, 두 인수 가운데 최댓값(maximum)을 돌려주는 연산자를 추가해 평가기를 확장할 수 있다.
함수 이름(function name)에서 함수 구현으로 가는 이 매핑을 _환경(environment)_ 이라고 부른다.

환경(environment)은 각 재귀 호출에 전달되어야 한다.
처음에는 {anchorName evaluateM}`evaluateM`에 환경을 담는 추가 인수(extra argument)가 필요하고, 그 인수를 각 재귀 호출에 넘겨야 할 것처럼 보일 수 있다.
하지만 이런 식으로 인수를 전달하는 것 자체가 또 하나의 모나드(monad) 형태이므로, 적절한 {anchorName evaluateM}`Monad` 인스턴스를 사용하면 평가기를 전혀 바꾸지 않고도 쓸 수 있다.

함수(function)를 모나드로 사용하는 방식은 보통 _리더(reader)_ 모나드라고 불린다.
리더 모나드에서 식을 평가할 때는 다음 규칙을 사용한다.
 * 상수 $`n`은 상수 함수(constant function) $`λ e . n`으로 평가된다.
 * 산술 연산자(arithmetic operator)는 인수를 그대로 전달하는 함수로 평가되므로, $`f + g`는 $`λ e . f(e) + g(e)`로 평가된다.
 * 사용자 정의 연산자(custom operator)는 사용자 정의 연산자를 인수에 적용한 결과로 평가되므로, $`f \ \mathrm{OP}\ g`는
   $$`
     λ e .
     \begin{cases}
     h(f(e), g(e)) & \mathrm{if}\ e\ \mathrm{contains}\ (\mathrm{OP}, h) \\
     0 & \mathrm{otherwise}
     \end{cases}
   `
   로 평가된다. 여기서 알 수 없는 연산자(unknown operator)가 적용된 경우를 위한 대체값(fallback)으로 $`0`을 사용한다.

:::paragraph
Lean에서 리더 모나드를 정의하려면, 첫 단계는 {anchorName Reader}`Reader` 타입과 사용자가 환경(environment)을 얻도록 해 주는 효과(effect)를 정의하는 것이다.

```anchor Reader
def Reader (ρ : Type) (α : Type) : Type := ρ → α

def read : Reader ρ ρ := fun env => env
```
관례적으로(convention), 환경(environment)을 나타내는 그리스 문자(greek letter) {anchorName Reader}`ρ`는 “rho”라고 읽는다.
:::

:::paragraph
산술 식에서 상수(constant)가 상수 함수로 평가된다는 사실은, {anchorName Reader}`Reader`에 대한 {anchorName IdMonad}`pure`의 적절한 정의가 상수 함수라는 점을 시사한다.

```anchor ReaderPure
def Reader.pure (x : α) : Reader ρ α := fun _ => x
```
:::


반면 {anchorName MonadContract}`bind`는 조금 더 까다롭다.
그 타입은 {anchorTerm readerBindType}`Reader ρ α → (α → Reader ρ β) → Reader ρ β`이다.
이 타입은 {anchorName Reader}`Reader`의 정의를 펼쳐 보면 이해하기가 더 쉽다. 그러면 {anchorTerm readerBindTypeEval}`(ρ → α) → (α → ρ → β) → (ρ → β)`가 된다.
첫 번째 인수는 환경을 받는 함수(environment-accepting function)여야 하고, 두 번째 인수는 그 함수의 결과(result)를 또 다른 환경-수용 함수로 바꾸어야 한다.
이 둘을 결합한 결과도 결국 환경을 기다리는 함수다.

이 함수를 작성할 때 Lean을 대화형(interactively)으로 사용하면 도움을 받을 수 있다.
첫 단계는 인수(arguments)와 반환 타입(return type)을 최대한 명시적으로 적고, 정의 본문에는 밑줄(underscore)을 넣는 것이다.
```anchor readerbind0
def Reader.bind {ρ : Type} {α : Type} {β : Type}
  (result : ρ → α) (next : α → ρ → β) : ρ → β :=
  _
```
Lean은 현재 범위(scope)에 어떤 변수들이 있는지와, 결과로 기대되는 타입(expected type)이 무엇인지 알려 주는 메시지를 제공한다.
지하철 개찰구와 닮았기 때문에 {deftech}_턴스타일(turnstile)_ 이라고 부르는 기호 {lit}`⊢`는 지역 변수(local variable)와 원하는 타입을 구분해 준다. 이 메시지에서 원하는 타입은 {anchorTerm readerbind0}`ρ → β`다.
```anchorError readerbind0
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
ρ α β : Type
result : ρ → α
next : α → ρ → β
⊢ ρ → β
```

반환 타입(return type)이 함수이므로, 첫 단계로 밑줄 주변에 {kw}`fun`을 씌우는 것이 좋다.
```anchor readerbind1
def Reader.bind {ρ : Type} {α : Type} {β : Type}
  (result : ρ → α) (next : α → ρ → β) : ρ → β :=
  fun env => _
```
그러면 메시지에는 함수의 인수(argument)가 지역 변수로 나타난다.
```anchorError readerbind1
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
ρ α β : Type
result : ρ → α
next : α → ρ → β
env : ρ
⊢ β
```

문맥(context)에서 {anchorName readerbind2a}`β`를 만들 수 있는 것은 {anchorName readerbind2a}`next`뿐이고, 그러려면 인수 두 개가 필요하다.
각 인수는 다시 밑줄로 둘 수 있다.
```anchor readerbind2a
def Reader.bind {ρ : Type} {α : Type} {β : Type}
  (result : ρ → α) (next : α → ρ → β) : ρ → β :=
  fun env => next _ _
```
이 두 밑줄에 대해 각각 다음과 같은 메시지가 나온다.
```anchorError readerbind2a
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
ρ α β : Type
result : ρ → α
next : α → ρ → β
env : ρ
⊢ α
```
```anchorError readerbind2b
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
ρ α β : Type
result : ρ → α
next : α → ρ → β
env : ρ
⊢ ρ
```

:::paragraph
첫 번째 밑줄부터 공략해 보자. 문맥 안에서 {anchorName readerbind3}`α`를 만들 수 있는 것은 {anchorName readerbind3}`result` 하나뿐이다.
```anchor readerbind3
def Reader.bind {ρ : Type} {α : Type} {β : Type}
  (result : ρ → α) (next : α → ρ → β) : ρ → β :=
  fun env => next (result _) _
```
이제 두 밑줄은 같은 오류 메시지를 갖는다.
```anchorError readerbind3
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
ρ α β : Type
result : ρ → α
next : α → ρ → β
env : ρ
⊢ ρ
```
:::

:::paragraph
다행히도 두 밑줄 모두 {anchorName readerbind4}`env`로 대체할 수 있다.

```anchor readerbind4
def Reader.bind {ρ : Type} {α : Type} {β : Type}
  (result : ρ → α) (next : α → ρ → β) : ρ → β :=
  fun env => next (result env) env
```
:::

{anchorName Readerbind}`Reader`의 펼침을 되돌리고, 지나치게 명시적인 세부사항(explicit detail)을 정리하면 최종 버전을 얻을 수 있다.

```anchor Readerbind
def Reader.bind
    (result : Reader ρ α)
    (next : α → Reader ρ β) : Reader ρ β :=
  fun env => next (result env) env
```

타입을 따라가기만 하여 올바른 함수를 쓸 수 있는 것은 항상 아니며, 그렇게 하면 결과 프로그램을 이해하지 못할 위험도 있다.
하지만 아직 쓰이지 않은 프로그램보다는 일단 쓰인 프로그램이 더 이해하기 쉬울 때도 있고, 밑줄을 채워 넣는 과정이 통찰(insight)을 주기도 한다.
이 경우 {anchorName Readerbind}`Reader.bind`는 {anchorName IdMonad}`Id`에 대한 {anchorName IdMonad}`bind`와 똑같이 동작하되, 추가 인수 하나를 받아 그것을 자신의 인수들에 전달한다는 점만 다르다. 이 직관은 동작 방식을 이해하는 데 도움이 된다.

상수 함수를 만들어 내는 {anchorName ReaderPure}`Reader.pure`와 {anchorName Readerbind}`Reader.bind`는 모나드 계약(contract)을 만족한다.
{anchorTerm ReaderMonad1}`Reader.bind (Reader.pure v) f`가 {anchorTerm ReaderMonad1}`f v`와 같은지 확인하려면, 마지막 단계까지 정의를 계속 치환(replace)하면 된다.
```anchorEvalSteps ReaderMonad1
Reader.bind (Reader.pure v) f
===>
fun env => f ((Reader.pure v) env) env
===>
fun env => f ((fun _ => v) env) env
===>
fun env => f v env
===>
f v
```
모든 함수(function) {anchorName eta}`f`에 대해 {anchorTerm eta}`fun x => f x`는 {anchorName eta}`f`와 같으므로, 계약의 첫 부분이 만족된다.
{anchorTerm ReaderMonad2}`Reader.bind r Reader.pure`가 {anchorName ReaderMonad2}`r`와 같은지 확인하는 데도 비슷한 기법이 통한다.
```anchorEvalSteps ReaderMonad2
Reader.bind r Reader.pure
===>
fun env => Reader.pure (r env) env
===>
fun env => (fun _ => (r env)) env
===>
fun env => r env
```
리더 액션(reader action) {anchorName ReaderMonad2}`r` 자체가 함수이므로, 이는 {anchorName ReaderMonad2}`r`와 같다.
결합법칙(associativity)을 확인하려면, {anchorEvalStep ReaderMonad3a 0}`Reader.bind (Reader.bind r f) g`와 {anchorEvalStep ReaderMonad3b 0}`Reader.bind r (fun x => Reader.bind (f x) g)`를 둘 다 같은 방식으로 전개하면 된다.
```anchorEvalSteps ReaderMonad3a
Reader.bind (Reader.bind r f) g
===>
fun env => g ((Reader.bind r f) env) env
===>
fun env => g ((fun env' => f (r env') env') env) env
===>
fun env => g (f (r env) env) env
```

{anchorEvalStep ReaderMonad3b 0}`Reader.bind r (fun x => Reader.bind (f x) g)` 역시 같은 식으로 줄어든다.
```anchorEvalSteps ReaderMonad3b
Reader.bind r (fun x => Reader.bind (f x) g)
===>
Reader.bind r (fun x => fun env => g (f x env) env)
===>
fun env => (fun x => fun env' => g (f x env') env') (r env) env
===>
fun env => (fun env' => g (f (r env) env') env') env
===>
fun env => g (f (r env) env) env
```

따라서 {anchorTerm MonadReaderInst}`Monad (Reader ρ)` 인스턴스는 정당화된다.

```anchor MonadReaderInst
instance : Monad (Reader ρ) where
  pure x := fun _ => x
  bind x f := fun env => f (x env) env
```

식 평가기에 전달할 사용자 정의 환경(custom environment)은 쌍(pair)의 리스트로 표현할 수 있다.

```anchor Env
abbrev Env : Type := List (String × (Int → Int → Int))
```
예를 들어 {anchorName exampleEnv}`exampleEnv`는 최댓값(maximum) 함수와 나머지(modulus) 함수를 담고 있다.

```anchor exampleEnv
def exampleEnv : Env := [("max", max), ("mod", (· % ·))]
```

Lean에는 이미 쌍의 리스트에서 키(key)에 해당하는 값을 찾는 {anchorName etc}`List.lookup` 함수가 있으므로, {anchorName applyPrimReader}`applyPrimReader`는 사용자 정의 함수가 환경에 있는지만 검사하면 된다. 함수가 알려지지 않았을 때는 {anchorTerm applyPrimReader}`0`을 반환한다.

```anchor applyPrimReader
def applyPrimReader (op : String) (x : Int) (y : Int) : Reader Env Int :=
  read >>= fun env =>
  match env.lookup op with
  | none => pure 0
  | some f => pure (f x y)
```

{anchorName readerEval}`evaluateM`를 {anchorName readerEval}`applyPrimReader` 및 어떤 식(expression)과 함께 사용하면, 결과는 환경을 기다리는 함수가 된다.
다행히 {anchorName readerEval}`exampleEnv`가 준비되어 있다.
```anchor readerEval
open Expr Prim in
#eval
  evaluateM applyPrimReader
    (prim (other "max") (prim plus (const 5) (const 4))
      (prim times (const 3)
        (const 2)))
    exampleEnv
```
```anchorInfo readerEval
9
```

{anchorName Many (module:=Examples.Monads.Many)}`Many`와 마찬가지로, {anchorName Reader}`Reader` 역시 대부분의 언어에서 인코딩하기 쉽지 않은 효과(effect)의 한 예다. 하지만 타입 클래스(type class)와 모나드 덕분에 다른 어떤 효과만큼이나 편리하게 사용할 수 있다.
Common Lisp, Clojure, Emacs Lisp의 동적 변수(dynamic variable)나 특수 변수(special variable)는 {anchorName Reader}`Reader`와 비슷하게 사용할 수 있다.
비슷하게 Scheme과 Racket의 parameter object는 정확히 {anchorName Reader}`Reader`에 해당하는 효과다.
Kotlin의 컨텍스트 객체(context object) 관용구(idiom)도 비슷한 문제를 해결할 수 있지만, 이것은 근본적으로 함수 인수를 자동으로 전달하는 수단이므로, 언어 차원의 효과라기보다는 리더 모나드로 인코딩한 경우에 더 가깝다.

## 연습문제
%%%
tag := "monads-arithmetic-example-exercises"
%%%

### 계약 확인하기
%%%
tag := none
%%%

{anchorTerm StateMonad}`State σ`와 {anchorTerm MonadOptionExcept}`Except ε`에 대해 모나드 계약을 확인하라.


### 실패를 동반한 리더
%%%
tag := none
%%%
사용자 정의 연산자(custom operator)가 정의되어 있지 않을 때 단순히 0을 반환하는 대신, 실패(failure) 역시 나타낼 수 있도록 리더 모나드 예제를 바꾸어 보라.
다시 말해, 다음 정의가 주어졌을 때

```anchor ReaderFail
def ReaderOption (ρ : Type) (α : Type) : Type := ρ → Option α

def ReaderExcept (ε : Type) (ρ : Type) (α : Type) : Type := ρ → Except ε α
```
다음을 수행하라.
 1. 적절한 {lit}`pure`와 {lit}`bind` 함수를 작성하라.
 2. 이 함수들이 {anchorName evaluateM}`Monad` 계약(contract)을 만족하는지 확인하라.
 3. {anchorName ReaderFail}`ReaderOption`과 {anchorName ReaderFail}`ReaderExcept`에 대한 {anchorName evaluateM}`Monad` 인스턴스를 작성하라.
 4. 적절한 {anchorName evaluateM}`applyPrim` 연산자를 정의하고, 몇 가지 예제 식에 대해 {anchorName evaluateM}`evaluateM`와 함께 시험해 보라.

### 추적 평가기
%%%
tag := "monads-arithmetic-example-exercise-trace"
%%%

{anchorName MonadWriter}`WithLog` 타입은 평가기와 함께 사용되어, 일부 연산에 대한 선택적 추적(optional tracing)을 추가할 수 있다.
특히 타입 {anchorName ToTrace}`ToTrace`는 주어진 연산자(operator)를 추적하라는 신호(signal)로 사용할 수 있다.

```anchor ToTrace
inductive ToTrace (α : Type) : Type where
  | trace : α → ToTrace α
```
추적 평가기(tracing evaluator)에서 식(expression)의 타입은 {anchorTerm ToTraceExpr}`Expr (Prim (ToTrace (Prim Empty)))`이어야 한다.
이는 식 안의 연산자가 덧셈, 뺄셈, 곱셈으로 이루어져 있으며, 각각에 대해 추적된(traced) 버전이 추가되어 있음을 뜻한다.
가장 안쪽 인수(innermost argument)가 {anchorName ToTraceExpr}`Empty`인 이유는 {anchorName ToTrace}`trace` 내부에 더 이상의 특수 연산자(special operator)가 없고, 오직 세 가지 기본 연산자만 있음을 나타내기 위해서다.

다음을 수행하라.
 1. {anchorTerm MonadWriter}`Monad (WithLog logged)` 인스턴스를 구현하라.
 2. 추적된 연산자를 인수들(arguments)에 적용하고, 연산자와 인수 모두를 로그에 남기는 {anchorName applyTracedType}`applyTraced` 함수를 작성하라. 타입은 {anchorTerm applyTracedType}`ToTrace (Prim Empty) → Int → Int → WithLog (Prim Empty × Int × Int) Int`이다.

연습문제를 올바르게 완료했다면,
```anchor evalTraced
open Expr Prim ToTrace in
#eval
  evaluateM applyTraced
    (prim (other (trace times))
      (prim (other (trace plus)) (const 1)
        (const 2))
      (prim (other (trace minus)) (const 3)
        (const 4)))
```
의 결과는 다음과 같아야 한다.
```anchorInfo evalTraced
{ log := [(Prim.plus, 1, 2), (Prim.minus, 3, 4), (Prim.times, 3, -1)], val := -3 }
```

 힌트(hint): 결과 로그(log)에는 {anchorTerm ToTraceExpr}`Prim Empty` 타입의 값들이 나타난다. 이를 {kw}`#eval` 결과로 표시하려면 다음 인스턴스가 필요하다.

```anchor ReprInstances
deriving instance Repr for WithLog
deriving instance Repr for Empty
deriving instance Repr for Prim
```
