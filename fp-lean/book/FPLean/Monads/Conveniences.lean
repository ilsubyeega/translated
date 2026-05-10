import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Monads.Conveniences"

#doc (Manual) "추가 편의 기능" =>
%%%
tag := "monads-conveniences"
%%%

# 인수를 공유하는 타입
%%%
tag := "shared-argument-types"
%%%

같은 타입을 갖는 여러 인수(argument)를 받는 함수를 정의할 때, 두 인수를 같은 콜론(colon) 앞에 함께 쓸 수 있다.
예를 들어,

```anchor equalHuhOld
def equal? [BEq α] (x : α) (y : α) : Option α :=
  if x == y then
    some x
  else
    none
```
는 다음처럼 쓸 수 있다.

```anchor equalHuhNew
def equal? [BEq α] (x y : α) : Option α :=
  if x == y then
    some x
  else
    none
```
이 표기법은 타입 시그니처(type signature)가 클 때 특히 유용하다.

# 선행 점 표기법
%%%
tag := "leading-dot-notation"
%%%

귀납적 타입(inductive type)의 생성자(constructor)는 네임스페이스(namespace) 안에 있다.
이 덕분에 서로 관련 있는 여러 귀납적 타입이 같은 생성자 이름을 사용할 수 있지만, 프로그램이 장황해질 수도 있다.
문맥(context)상 어떤 귀납적 타입인지가 이미 알려져 있을 때는, 생성자 이름 앞에 점(dot)을 붙여 네임스페이스를 생략할 수 있으며, Lean은 기대 타입(expected type)을 사용해 생성자 이름을 해석(resolve)한다.
예를 들어 이진 트리(binary tree)를 뒤집는 함수는 다음처럼 쓸 수 있다.

```anchor mirrorOld
def BinTree.mirror : BinTree α → BinTree α
  | BinTree.leaf => BinTree.leaf
  | BinTree.branch l x r => BinTree.branch (mirror r) x (mirror l)
```
네임스페이스를 생략하면 프로그램은 훨씬 짧아지지만, Lean 컴파일러(compiler)를 포함하지 않는 코드 리뷰 도구(code review tool) 같은 문맥에서는 읽기가 더 어려워질 수 있다.

```anchor mirrorNew
def BinTree.mirror : BinTree α → BinTree α
  | .leaf => .leaf
  | .branch l x r => .branch (mirror r) x (mirror l)
```

식(expression)의 기대 타입을 사용해 네임스페이스를 모호성 해소(disambiguate)하는 방식은 생성자 이외의 이름(name)에도 적용된다.
예를 들어 {anchorName BinTreeEmpty}`BinTree.empty`가 {anchorName BinTreeEmpty}`BinTree`를 만드는 또 다른 방법으로 정의되어 있다면, 이것 역시 점 표기법(dot notation)과 함께 사용할 수 있다.

```anchor BinTreeEmpty
def BinTree.empty : BinTree α := .leaf
```
```anchor emptyDot
#check (.empty : BinTree Nat)
```
```anchorInfo emptyDot
BinTree.empty : BinTree Nat
```

# or-패턴
%%%
tag := "or-patterns"
%%%

여러 패턴(pattern)을 허용하는 문맥, 예를 들어 {kw}`match` 식(expression)에서는 여러 패턴이 하나의 결과 식(result expression)을 공유할 수 있다.
요일(day of the week)을 나타내는 데이터형 {anchorName Weekday}`Weekday`는 다음과 같다.

```anchor Weekday
inductive Weekday where
  | monday
  | tuesday
  | wednesday
  | thursday
  | friday
  | saturday
  | sunday
deriving Repr
```

패턴 매칭(pattern matching)을 사용해 어떤 날이 주말(weekend)인지 검사할 수 있다.

```anchor isWeekendA
def Weekday.isWeekend (day : Weekday) : Bool :=
  match day with
  | Weekday.saturday => true
  | Weekday.sunday => true
  | _ => false
```
이는 생성자 점 표기법(constructor dot notation)을 써서 이미 더 단순하게 만들 수 있다.

```anchor isWeekendB
def Weekday.isWeekend (day : Weekday) : Bool :=
  match day with
  | .saturday => true
  | .sunday => true
  | _ => false
```
두 주말 패턴이 같은 결과 식({anchorName isWeekendC}`true`)을 가지므로, 이를 하나로 합칠 수 있다.

```anchor isWeekendC
def Weekday.isWeekend (day : Weekday) : Bool :=
  match day with
  | .saturday | .sunday => true
  | _ => false
```
이것은 인수(argument)에 이름을 붙이지 않는 형태로 더 단순화할 수 있다.

```anchor isWeekendD
def Weekday.isWeekend : Weekday → Bool
  | .saturday | .sunday => true
  | _ => false
```

내부적으로는 결과 식이 각 패턴마다 단순히 복제(duplicate)된다.
즉, 패턴이 변수를 바인딩할 수 있다는 뜻이다. 다음 예시는 두 경우 모두 같은 타입의 값을 담고 있는 합 타입(sum type)에서 {anchorName SumNames}`inl`과 {anchorName SumNames}`inr` 생성자를 제거한다.

```anchor condense
def condense : α ⊕ α → α
  | .inl x | .inr x => x
```
결과 식이 복제되기 때문에, 패턴이 바인딩하는 변수(variable)들이 반드시 같은 타입일 필요는 없다.
여러 타입에 대해 동작하는 오버로드된 함수(overloaded function)를 사용하면, 서로 다른 타입의 변수를 바인딩하는 패턴들에 대해서도 하나의 결과 식을 작성할 수 있다.

```anchor stringy
def stringy : Nat ⊕ Weekday → String
  | .inl x | .inr x => s!"It is {repr x}"
```
실제로는 모든 패턴에서 공통으로 존재하는 변수만 결과 식에서 참조할 수 있다. 각 패턴마다 결과가 의미를 가져야 하기 때문이다.
{anchorName getTheNat}`getTheNat`에서는 {anchorName getTheNat}`n`만 접근할 수 있으며, {anchorName getTheNat}`x`나 {anchorName getTheNat}`y`를 사용하려고 하면 오류가 난다.

```anchor getTheNat
def getTheNat : (Nat × α) ⊕ (Nat × β) → Nat
  | .inl (n, x) | .inr (n, y) => n
```
비슷한 정의에서 {anchorName getTheAlpha}`x`에 접근하려고 하면, 두 번째 패턴에는 {anchorName getTheAlpha}`x`가 없기 때문에 오류가 발생한다.
```anchor getTheAlpha
def getTheAlpha : (Nat × α) ⊕ (Nat × α) → α
  | .inl (n, x) | .inr (n, y) => x
```
```anchorError getTheAlpha
알 수 없는 식별자(identifier) `x`
```

결과 식이 사실상 패턴 매치(branch)의 각 분기에 복사-붙여넣기(copy-paste)된다는 사실은 다소 놀라운 동작을 만들 수 있다.
예를 들어 다음 정의들은 허용되는데, 이는 결과 식의 {anchorName SumNames}`inr` 버전이 전역 정의(global definition) {anchorName getTheString}`str`을 참조하기 때문이다.

```anchor getTheString
def str := "Some string"

def getTheString : (Nat × String) ⊕ (Nat × β) → String
  | .inl (n, str) | .inr (n, y) => str
```
이 함수를 두 생성자(constructor) 모두에 대해 호출해 보면 이 헷갈리는 동작이 드러난다.
첫 번째 경우에는 Lean에게 {anchorName getTheString}`β`가 어떤 타입인지 알려 주기 위해 타입 주석(type annotation)이 필요하다.
```anchor getOne
#eval getTheString (.inl (20, "twenty") : (Nat × String) ⊕ (Nat × String))
```
```anchorInfo getOne
"twenty"
```
두 번째 경우에는 전역 정의가 사용된다.
```anchor getTwo
#eval getTheString (.inr (20, "twenty"))
```
```anchorInfo getTwo
"Some string"
```

or-패턴은 {anchorName isWeekendD}`Weekday.isWeekend`처럼 어떤 정의들을 크게 단순화하고 더 명료하게 만들 수 있다.
하지만 여러 타입의 변수나 서로 겹치지 않는 변수 집합(disjoint set of variables)이 등장할 때는 혼란스러운 동작이 생길 수 있으므로, 사용할 때 주의를 기울이는 편이 좋다.
