import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Classes"

set_option pp.rawOnError true

#doc (Manual) "양수(Positive Numbers)" =>
%%%
tag := "positive-numbers"
%%%

어떤 응용 프로그램(application)에서는 양수(positive number)만이 의미가 있다.
예를 들어 컴파일러와 인터프리터는 보통 소스 위치(source position)를 나타낼 때 1부터 시작하는 줄 번호와 열 번호를 사용하고, 비어 있지 않은 리스트만 표현하는 데이터형(datatype)은 길이(length)가 0이라고 보고할 일이 없다.
자연수(natural number)에 의존하면서 숫자가 0이 아님을 확인하는 단언(assertion)을 코드 곳곳에 흩뿌리는 대신, 양수만 표현하는 데이터형을 직접 설계하는 편이 유용할 수 있다.

양수를 표현하는 한 가지 방법은 {anchorTerm chapterIntro}`Nat`와 매우 비슷하지만, 기저 사례(base case)로 {anchorTerm Nat.zero}`zero` 대신 {anchorTerm Pos}`one`을 사용한다는 점이 다르다.

```anchor Pos
inductive Pos : Type where
  | one : Pos
  | succ : Pos → Pos
```
이 데이터형은 의도한 값의 집합을 정확히 표현하지만, 사용하기는 그다지 편리하지 않다.
예를 들어 숫자 리터럴(numeric literal)은 거부된다.
```anchor sevenOops
def seven : Pos := 7
```
```anchorError sevenOops
합성(synthesize)에 실패했습니다
  OfNat Pos 7
숫자(numeral)는 Lean에서 다형적(polymorphic)이지만, 숫자 리터럴 `7`은 기대되는 타입이 다음인 문맥(context)에서는 사용할 수 없습니다
  Pos
위의 인스턴스(instance)가 없기 때문입니다

힌트(Hint): `set_option diagnostics true` 명령을 사용하면 추가 진단 정보(additional diagnostic information)를 볼 수 있을 수 있습니다.
```
대신 생성자(constructor)를 직접 사용해야 한다.
```anchor seven
def seven : Pos :=
  Pos.succ (Pos.succ (Pos.succ (Pos.succ (Pos.succ (Pos.succ Pos.one)))))
```

마찬가지로 덧셈(addition)과 곱셈(multiplication)도 쉽게 쓸 수 없다.
```anchor fourteenOops
def fourteen : Pos := seven + seven
```
```anchorError fourteenOops
합성(synthesize)에 실패했습니다
  HAdd Pos Pos ?m.3

힌트(Hint): `set_option diagnostics true` 명령을 사용하면 추가 진단 정보(additional diagnostic information)를 볼 수 있을 수 있습니다.
```
```anchor fortyNineOops
def fortyNine : Pos := seven * seven
```
```anchorError fortyNineOops
합성(synthesize)에 실패했습니다
  HMul Pos Pos ?m.3

힌트(Hint): `set_option diagnostics true` 명령을 사용하면 추가 진단 정보(additional diagnostic information)를 볼 수 있을 수 있습니다.
```

이 오류 메시지들은 모두 {lit}`failed to synthesize`로 시작한다.
이는 구현되지 않은 오버로드 연산(overloaded operation) 때문에 생긴 오류이며, 구현해야 할 타입 클래스(type class)가 무엇인지 알려 준다는 뜻이다.

# 클래스와 인스턴스(Classes and Instances)
%%%
tag := "classes-and-instances"
%%%

타입 클래스는 이름(name), 몇 개의 매개변수(parameter), 그리고 {deftech}_메서드(method)_ 들의 모음으로 이루어진다.
매개변수는 오버로드 가능한 연산(overloadable operation)을 어떤 타입에 대해 정의하는지를 설명하고, 메서드는 그 오버로드 가능한 연산의 이름과 타입 시그니처(type signature)다.
여기에서도 객체지향 언어(object-oriented language)와 용어 충돌(terminology clash)이 일어난다.
객체지향 프로그래밍에서 메서드는 특정 메모리 객체(object)에 연결되어 있고 그 객체의 비공개 상태(private state)에 특별히 접근할 수 있는 함수와 비슷하다.
객체는 자신의 메서드를 통해 상호작용된다.
하지만 Lean에서 “메서드”라는 말은, 객체나 값, 비공개 필드와 특별한 연결이 있는 것이 아니라, 단지 오버로드 가능하도록 선언된 연산을 뜻한다.

덧셈을 오버로드하는 한 가지 방법은 {anchorName Plus}`Plus`라는 타입 클래스를 정의하고, 그 안에 {anchorName Plus}`plus`라는 덧셈 메서드를 두는 것이다.
{anchorTerm chapterIntro}`Nat`에 대한 {anchorTerm Plus}`Plus` 인스턴스를 정의하면, {anchorName plusNatFiveThree}`Plus.plus`를 사용해 두 {anchorTerm chapterIntro}`Nat`를 더할 수 있게 된다.
```anchor plusNatFiveThree
#eval Plus.plus 5 3
```
```anchorInfo plusNatFiveThree
8
```
인스턴스를 더 정의하면 {anchorName plusNatFiveThree}`Plus.plus`는 더 많은 타입의 인수를 받을 수 있게 된다.

다음 타입 클래스 선언에서 {anchorName Plus}`Plus`는 클래스 이름이고, {anchorTerm Plus}`α : Type`은 유일한 인수(argument)이며, {anchorTerm Plus}`plus : α → α → α`는 유일한 메서드다.

```anchor Plus
class Plus (α : Type) where
  plus : α → α → α
```
이 선언은 타입 {anchorName Plus}`α`에 대해 연산을 오버로드하는 타입 클래스 {anchorName Plus}`Plus`가 있음을 뜻한다.
특히 {anchorName Plus}`plus`라는 오버로드된 연산 하나가 있으며, 이는 두 개의 {anchorName Plus}`α`를 받아 하나의 {anchorName Plus}`α`를 반환한다.

타입 클래스는 타입(types)과 마찬가지로 일급(first-class)이다.
즉, 타입 클래스 역시 또 다른 종류의 타입이다.
{anchorTerm PlusType}`Plus`의 타입은 {anchorTerm PlusType}`Type → Type`인데, 이는 타입 인수 {anchorName Plus}`α`를 받아서 그 타입에 대한 {anchorName Plus}`Plus` 연산의 오버로딩을 기술하는 새로운 타입을 결과로 돌려주기 때문이다.


특정 타입에 대해 {anchorName PlusNat}`plus`를 오버로드하려면 인스턴스를 작성한다.

```anchor PlusNat
instance : Plus Nat where
  plus := Nat.add
```
{anchorTerm PlusNat}`instance` 뒤의 콜론은 {anchorTerm PlusNat}`Plus Nat`이 실제로 하나의 타입이라는 사실을 보여 준다.
클래스 {anchorName Plus}`Plus`의 각 메서드는 {anchorTerm PlusNat}`:=`를 사용해 값을 배정받아야 한다.
이 경우 메서드는 하나뿐이며, 바로 {anchorName PlusNat}`plus`다.

기본적으로 타입 클래스의 메서드는 타입 클래스와 같은 이름의 네임스페이스(namespace) 안에 정의된다.
사용자가 클래스 이름을 먼저 입력하지 않아도 되게 하려면 그 네임스페이스를 {anchorTerm openPlus}`open` 하는 것이 편리할 수 있다.
{kw}`open` 명령에서 괄호(parentheses)는 그 네임스페이스의 이름들 중 지정한 것만 접근 가능하게 만들겠다는 뜻이다.

```anchor openPlus
open Plus (plus)
```
```anchor plusNatFiveThreeAgain
#eval plus 5 3
```
```anchorInfo plusNatFiveThreeAgain
8
```

{anchorName PlusPos}`Pos`에 대한 덧셈 함수와 {anchorTerm PlusPos}`Plus Pos` 인스턴스를 정의하면, {anchorName PlusPos}`plus`를 사용해 {anchorName PlusPos}`Pos` 값과 {anchorTerm chapterIntro}`Nat` 값을 모두 더할 수 있다.

```anchor PlusPos
def Pos.plus : Pos → Pos → Pos
  | Pos.one, k => Pos.succ k
  | Pos.succ n, k => Pos.succ (n.plus k)

instance : Plus Pos where
  plus := Pos.plus

def fourteen : Pos := plus seven seven
```

아직 {anchorTerm PlusFloat}`Plus Float` 인스턴스는 없으므로, {anchorName plusFloatFail}`plus`로 두 개의 부동소수점 수(floating-point number)를 더하려 하면 익숙한 오류 메시지가 나온다.
```anchor plusFloatFail
#eval plus 5.2 917.25861
```
```anchorError plusFloatFail
합성(synthesize)에 실패했습니다
  Plus Float

힌트(Hint): `set_option diagnostics true` 명령을 사용하면 추가 진단 정보(additional diagnostic information)를 볼 수 있을 수 있습니다.
```
이 오류는 Lean이 주어진 타입 클래스에 대한 인스턴스를 찾지 못했다는 뜻이다.

# 오버로드된 덧셈(Overloaded Addition)
%%%
tag := "overloaded-addition"
%%%

Lean의 내장 덧셈 연산자(addition operator)는 {anchorName chapterIntro}`HAdd`라는 타입 클래스에 대한 문법 설탕(syntactic sugar)이다. 이 클래스는 덧셈의 두 인수가 서로 다른 타입을 가져도 되도록 유연하게 허용한다.
{anchorName chapterIntro}`HAdd`는 _이질적 덧셈(heterogeneous addition)_ 의 줄임말이다.
예를 들어 {anchorName chapterIntro}`Nat`를 {anchorName fiveZeros}`Float`에 더하여 새로운 {anchorName fiveZeros}`Float`를 얻도록 하는 {anchorName chapterIntro}`HAdd` 인스턴스를 작성할 수 있다.
프로그래머가 {anchorTerm plusDesugar}`x + y`를 쓰면, 이는 {anchorTerm plusDesugar}`HAdd.hAdd x y`를 의미하는 것으로 해석된다.

{anchorName chapterIntro}`HAdd`의 완전한 일반성을 이해하려면 이 장의 다른 절 {ref "out-params"}[출력 매개변수]에서 다루는 기능이 필요하지만, 더 단순한 타입 클래스 {anchorName AddPos}`Add`도 있다. 이 클래스는 인수의 타입을 섞는 것을 허용하지 않는다.
Lean 라이브러리는 두 인수의 타입이 같을 때 {anchorName chapterIntro}`HAdd` 인스턴스를 찾는 과정에서 {anchorName AddPos}`Add` 인스턴스를 사용할 수 있도록 구성되어 있다.

{anchorTerm AddPos}`Add Pos` 인스턴스를 정의하면 {anchorTerm AddPos}`Pos` 값에 대해 평범한 덧셈 문법을 사용할 수 있다.

```anchor AddPos
instance : Add Pos where
  add := Pos.plus
```
```anchor betterFourteen
def fourteen : Pos := seven + seven
```

# 문자열로의 변환(Conversion to Strings)
%%%
tag := "conversion-to-strings"
%%%

또 다른 유용한 내장 클래스는 {anchorName UglyToStringPos}`ToString`이다.
{anchorName UglyToStringPos}`ToString`의 인스턴스는 주어진 타입의 값을 문자열(string)로 바꾸는 표준적인 방법을 제공한다.
예를 들어 보간 문자열(interpolated string) 안에 값이 등장하면 {anchorName UglyToStringPos}`ToString` 인스턴스가 사용되며, {ref "running-a-program"}[{anchorName readFile}`IO` 소개의 시작 부분]에서 사용한 함수 {anchorName printlnType}`IO.println`이 값을 어떻게 표시할지도 이 인스턴스가 결정한다.

예를 들어 {anchorName Pos}`Pos`를 {anchorName readFile}`String`으로 바꾸는 한 가지 방법은 내부 구조(inner structure)를 그대로 드러내는 것이다.
함수 {anchorName posToStringStructure}`posToString`은 {anchorName posToStringStructure}`Bool` 값을 하나 받는데, 이것은 {anchorName posToStringStructure}`Pos.succ` 사용을 괄호로 감쌀지 결정한다. 함수의 처음 호출(initial call)에서는 {anchorName CoeBoolProp}`true`여야 하고, 재귀 호출에서는 모두 {anchorName posToStringStructure}`false`여야 한다.

```anchor posToStringStructure
def posToString (atTop : Bool) (p : Pos) : String :=
  let paren s := if atTop then s else "(" ++ s ++ ")"
  match p with
  | Pos.one => "Pos.one"
  | Pos.succ n => paren s!"Pos.succ {posToString false n}"
```
이 함수를 {anchorName UglyToStringPos}`ToString` 인스턴스로 사용하면,

```anchor UglyToStringPos
instance : ToString Pos where
  toString := posToString true
```
정보는 풍부하지만 다소 압도적인(overwhelming) 출력이 만들어진다.
```anchor sevenLong
#eval s!"There are {seven}"
```
```anchorInfo sevenLong
"There are Pos.succ (Pos.succ (Pos.succ (Pos.succ (Pos.succ (Pos.succ Pos.one)))))"
```

반면 모든 양수는 대응하는 {anchorTerm chapterIntro}`Nat`를 가진다.
이를 {anchorTerm chapterIntro}`Nat`로 변환한 뒤 {anchorTerm chapterIntro}`ToString Nat` 인스턴스(즉, {anchorTerm chapterIntro}`Nat`에 대한 {anchorName UglyToStringPos}`ToString` 오버로딩)를 사용하면 훨씬 짧은 출력을 빠르게 얻을 수 있다.

```anchor posToNat
def Pos.toNat : Pos → Nat
  | Pos.one => 1
  | Pos.succ n => n.toNat + 1
```
```anchor PosToStringNat
instance : ToString Pos where
  toString x := toString (x.toNat)
```
```anchor sevenShort
#eval s!"There are {seven}"
```
```anchorInfo sevenShort
"There are 7"
```
인스턴스를 둘 이상 정의하면 가장 최근에 정의한 인스턴스가 우선한다.
또한 어떤 타입에 {anchorName UglyToStringPos}`ToString` 인스턴스가 있으면 {kw}`#eval` 결과를 표시하는 데도 쓸 수 있으므로, {anchorTerm sevenEvalStr}`#eval seven`은 {anchorInfo sevenEvalStr}`7`을 출력한다.

# 오버로드된 곱셈(Overloaded Multiplication)
%%%
tag := "overloaded-multiplication"
%%%

곱셈에 대해서는 {anchorName chapterIntro}`HAdd`와 마찬가지로 인수 타입을 섞을 수 있게 해 주는 타입 클래스 {anchorName MulPPoint}`HMul`이 있다.
{anchorTerm plusDesugar}`x + y`가 {anchorTerm plusDesugar}[`HAdd.hAdd x y`]로 해석되듯이, {anchorTerm timesDesugar}`x * y`는 {anchorTerm timesDesugar}`HMul.hMul x y`로 해석된다.
흔한 경우인 같은 타입 두 값의 곱셈에 대해서는 {anchorName PosMul}`Mul` 인스턴스만으로 충분하다.

{anchorTerm PosMul}`Mul` 인스턴스를 두면 {anchorName PosMul}`Pos`에 대해 평범한 곱셈 문법을 사용할 수 있다.

```anchor PosMul
def Pos.mul : Pos → Pos → Pos
  | Pos.one, k => k
  | Pos.succ n, k => n.mul k + k

instance : Mul Pos where
  mul := Pos.mul
```
이 인스턴스를 두면 곱셈은 기대한 대로 동작한다.
```anchor muls
#eval [seven * Pos.one,
       seven * seven,
       Pos.succ Pos.one * seven]
```
```anchorInfo muls
[7, 49, 14]
```

# 숫자 리터럴(Literal Numbers)
%%%
tag := "literal-numbers"
%%%

양수를 생성자들의 연속(sequence of constructors)으로 일일이 적는 것은 상당히 불편하다.
이 문제를 피하는 한 가지 방법은 {anchorTerm chapterIntro}`Nat`를 {anchorName Pos}`Pos`로 바꾸는 함수를 제공하는 것이다.
하지만 이 접근에는 단점이 있다.
첫째, {anchorName PosMul}`Pos`는 {anchorTerm nats}`0`을 표현할 수 없으므로, 그런 함수는 {anchorTerm chapterIntro}`Nat`를 더 큰 수로 바꾸든지 아니면 {anchorTerm PosStuff}`Option Pos`를 반환해야 한다.
이 둘 다 사용자에게 특별히 편리하지 않다.
둘째, 함수를 명시적으로 호출해야 한다는 사실 때문에 양수를 사용하는 프로그램은 {anchorTerm chapterIntro}`Nat`를 사용하는 프로그램보다 훨씬 쓰기 불편해진다.
정밀한 타입(precise type)과 편리한 API 사이에 거래 관계(trade-off)가 생기면, 정밀한 타입의 실용성도 그만큼 떨어진다.

숫자 리터럴을 오버로드하는 데에는 세 가지 타입 클래스, 즉 {anchorName Zero}`Zero`, {anchorName One}`One`, {anchorName OfNat}`OfNat`이 사용된다.
많은 타입은 {anchorTerm nats}`0`으로 자연스럽게 쓰이는 값을 가지므로, {anchorName Zero}`Zero` 클래스는 이러한 특정 값을 오버로드할 수 있게 해 준다.
정의는 다음과 같다.

```anchor Zero
class Zero (α : Type) where
  zero : α
```
{anchorTerm nats}`0`은 양수가 아니므로, {anchorTerm PosStuff}`Zero Pos` 인스턴스는 있어서는 안 된다.

비슷하게 많은 타입은 {anchorTerm nats}`1`로 자연스럽게 쓰이는 값을 가진다.
{anchorName One}`One` 클래스는 이를 오버로드할 수 있게 해 준다.
```anchor One
class One (α : Type) where
  one : α
```
{anchorTerm OnePos}`One Pos` 인스턴스는 아주 자연스럽다.
```anchor OnePos
instance : One Pos where
  one := Pos.one
```
이 인스턴스를 두면 {anchorTerm OnePos}`Pos.one` 대신 {anchorTerm onePos}`1`을 사용할 수 있다.
```anchor onePos
#eval (1 : Pos)
```
```anchorInfo onePos
1
```

Lean에서 자연수 리터럴은 {anchorName OfNat}`OfNat`이라는 타입 클래스를 사용해 해석된다.

```anchor OfNat
class OfNat (α : Type) (_ : Nat) where
  ofNat : α
```
이 타입 클래스는 두 인수를 받는다. {anchorTerm OfNat}`α`는 자연수를 오버로드할 대상 타입이고, 이름 없는 {anchorTerm chapterIntro}`Nat` 인수는 프로그램에서 실제로 마주친 리터럴 숫자다.
메서드 {anchorName OfNat}`ofNat`가 숫자 리터럴의 값으로 사용된다.
이 클래스 안에 {anchorTerm chapterIntro}`Nat` 인수가 들어 있기 때문에, 숫자가 의미 있는 값들에 대해서만 인스턴스를 정의하는 것이 가능해진다.

{anchorTerm OfNat}`OfNat`은 타입 클래스의 인수가 꼭 타입일 필요는 없다는 점을 보여 준다.
Lean의 타입은 일급 참가자(first-class participant)라서 함수의 인수로 전달할 수 있고 {kw}`def`나 {kw}`abbrev`로 정의를 붙일 수도 있으므로, 더 경직된 언어라면 허용하지 못할 위치에서도 타입이 아닌 인수를 두는 데 장벽이 없다.
이 유연성(flexibility) 덕분에 특정 타입뿐 아니라 특정 값에 대해서도 오버로드 연산을 제공할 수 있다.
또한 Lean 표준 라이브러리는 {anchorTerm ListSum}`OfNat α 0` 인스턴스가 있을 때마다 {anchorTerm ListSumZ}`Zero α` 인스턴스도 있고, 그 반대도 성립하도록 구성할 수 있다.
비슷하게 {anchorTerm OneExamples}`One α` 인스턴스가 있으면 {anchorTerm OneExamples}`OfNat α 1` 인스턴스가 따라오고, {anchorTerm OneExamples}`OfNat α 1` 인스턴스가 있으면 {anchorTerm OneExamples}`One α` 인스턴스도 따라온다.

4보다 작은 자연수를 나타내는 합 타입(sum type)은 다음처럼 정의할 수 있다.

```anchor LT4
inductive LT4 where
  | zero
  | one
  | two
  | three
```
이 타입에 _모든_ 숫자 리터럴을 허용하는 것은 말이 되지 않지만, 4보다 작은 수는 분명 의미가 있다.

```anchor LT4ofNat
instance : OfNat LT4 0 where
  ofNat := LT4.zero

instance : OfNat LT4 1 where
  ofNat := LT4.one

instance : OfNat LT4 2 where
  ofNat := LT4.two

instance : OfNat LT4 3 where
  ofNat := LT4.three
```
이 인스턴스들이 있으면 다음 예들은 잘 동작한다.
```anchor LT4three
#eval (3 : LT4)
```
```anchorInfo LT4three
LT4.three
```
```anchor LT4zero
#eval (0 : LT4)
```
```anchorInfo LT4zero
LT4.zero
```
반면 범위를 벗어난(out-of-bounds) 리터럴은 여전히 허용되지 않는다.
```anchor LT4four
#eval (4 : LT4)
```
```anchorError LT4four
합성(synthesize)에 실패했습니다
  OfNat LT4 4
숫자(numeral)는 Lean에서 다형적(polymorphic)이지만, 숫자 리터럴 `4`은 기대되는 타입이 다음인 문맥(context)에서는 사용할 수 없습니다
  LT4
위의 인스턴스(instance)가 없기 때문입니다

힌트(Hint): `set_option diagnostics true` 명령을 사용하면 추가 진단 정보(additional diagnostic information)를 볼 수 있을 수 있습니다.
```

{anchorName PosMul}`Pos`에 대해서는, {anchorTerm OfNat}`OfNat` 인스턴스가 {anchorName PosStuff}`Nat.zero`를 제외한 _모든_ {anchorTerm chapterIntro}`Nat`에 대해 동작해야 한다.
이를 다른 말로 하면, 모든 자연수 {anchorTerm posrec}`n`에 대해 그 인스턴스는 {anchorTerm posrec}`n + 1`에서 동작해야 한다는 뜻이다.
{anchorTerm posrec}`α` 같은 이름이 함수의 자동 암시 인수(automatic implicit argument)가 되어 Lean이 스스로 채우는 것처럼, 인스턴스도 자동 암시 인수를 가질 수 있다.
이 인스턴스에서 인수 {anchorTerm OfNatPos}`n`은 임의의 {anchorTerm chapterIntro}`Nat`를 나타내며, 인스턴스는 그보다 하나 큰 자연수에 대해 정의된다.

```anchor OfNatPos
instance : OfNat Pos (n + 1) where
  ofNat :=
    let rec natPlusOne : Nat → Pos
      | 0 => Pos.one
      | k + 1 => Pos.succ (natPlusOne k)
    natPlusOne n
```
{anchorTerm OfNatPos}`n`은 사용자가 쓴 수보다 하나 작은 {anchorTerm chapterIntro}`Nat`를 뜻하므로, 도우미 함수 {anchorName OfNatPos}`natPlusOne`은 자신의 인수보다 하나 큰 {anchorName OfNatPos}`Pos`를 반환한다.
이렇게 하면 양수에는 자연수 리터럴을 쓸 수 있지만, 0에는 쓸 수 없다.

```anchor eight
def eight : Pos := 8
```
```anchor zeroBad
def zero : Pos := 0
```
```anchorError zeroBad
합성(synthesize)에 실패했습니다
  OfNat Pos 0
숫자(numeral)는 Lean에서 다형적(polymorphic)이지만, 숫자 리터럴 `0`은 기대되는 타입이 다음인 문맥(context)에서는 사용할 수 없습니다
  Pos
위의 인스턴스(instance)가 없기 때문입니다

힌트(Hint): `set_option diagnostics true` 명령을 사용하면 추가 진단 정보(additional diagnostic information)를 볼 수 있을 수 있습니다.
```

# 연습문제(Exercises)
%%%
tag := "positive-numbers-exercises"
%%%

## 다른 표현(Another Representation)
%%%
tag := "positive-numbers-another-representation"
%%%

양수를 표현하는 또 다른 방법은 어떤 {anchorTerm chapterIntro}`Nat`의 후속자(successor)로 보는 것이다.
{anchorName PosStuff}`Pos`의 정의를, 생성자 이름이 {anchorName AltPos}`succ`이고 내부에 {anchorTerm chapterIntro}`Nat`를 담는 구조체(structure)로 바꾸어 보라.

```anchor AltPos
structure Pos where
  succ ::
  pred : Nat
```
이 버전의 {anchorName AltPos}`Pos`를 편리하게 사용할 수 있도록 {moduleName}`Add`, {moduleName}`Mul`, {anchorName UglyToStringPos}`ToString`, {moduleName}`OfNat` 인스턴스를 정의하라.

## 짝수(Even Numbers)
%%%
tag := "even-numbers-ex"
%%%

짝수만 표현하는 데이터형(datatype)을 정의하라. 이를 편리하게 사용할 수 있도록 {moduleName}`Add`, {moduleName}`Mul`, {anchorName UglyToStringPos}`ToString` 인스턴스를 정의하라.
{moduleName}`OfNat`에는 다음 절 {ref "tc-polymorphism"}[타입 클래스와 다형성]에서 소개하는 기능이 필요하다.

## HTTP 요청(HTTP Requests)
%%%
tag := "http-request-ex"
%%%

HTTP 요청(request)은 {lit}`GET`, {lit}`POST` 같은 HTTP 메서드(method)의 식별과 URI, 그리고 HTTP 버전(version)으로 시작한다.
흥미로운 HTTP 메서드의 일부를 표현하는 귀납적 타입(inductive type)과 HTTP 응답(response)을 표현하는 구조체를 정의하라.
응답에는 디버깅(debugging)이 가능하도록 {anchorName UglyToStringPos}`ToString` 인스턴스가 있어야 한다.
타입 클래스를 사용해 각 HTTP 메서드에 서로 다른 {moduleName}`IO` 동작(action)을 연결하고, 각 메서드를 호출해 그 결과를 출력하는 테스트 하네스(test harness)를 {moduleName}`IO` 동작으로 작성하라.
