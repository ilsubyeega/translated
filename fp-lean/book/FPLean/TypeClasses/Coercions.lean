import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Classes"

set_option pp.rawOnError true

#doc (Manual) "강제 변환(Coercions)" =>
%%%
tag := "coercions"
%%%


수학(mathematics)에서는 어떤 대상(object)의 서로 다른 측면(aspect)을 서로 다른 문맥(context)에서 같은 기호(symbol)로 나타내는 일이 흔하다.
예를 들어 환(ring)을 집합(set)이 기대되는 문맥에서 언급하면, 환의 바탕 집합(underlying set)을 뜻하는 것으로 이해한다.
프로그래밍 언어(programming language)에서도 한 타입의 값을 다른 타입의 값으로 자동 변환하는 규칙이 흔하다.
Java는 {java}`byte`를 {java}`int`로 자동 승격(promote)할 수 있고, Kotlin은 nullable 버전의 타입이 기대되는 문맥에서 non-nullable 타입을 쓸 수 있게 한다.

Lean에서는 이 두 목적이 모두 {deftech}_강제 변환(coercion)_ 이라는 메커니즘(mechanism)으로 처리된다.
Lean이 한 타입의 식(expression)을, 다른 타입이 기대되는 문맥에서 만나면, 타입 오류(type error)를 보고하기 전에 먼저 그 식을 강제 변환하려고 시도한다.
Java, C, Kotlin과 달리, Lean의 강제 변환은 타입 클래스의 인스턴스를 정의함으로써 확장 가능하다(extensible).

# 문자열과 경로(Strings and Paths)
%%%
tag := "string-path-coercion"
%%%

{ref "handling-input"}[{lit}`feline`의 소스 코드(source code)]에서는 익명 생성자 구문(anonymous constructor syntax)을 사용해 {moduleName}`String`을 {moduleName}`FilePath`로 바꾸었다.
사실 이것은 꼭 필요하지 않았다. Lean은 {moduleName}`String`에서 {moduleName}`FilePath`로 가는 강제 변환을 이미 정의하고 있으므로, 경로(path)가 기대되는 자리에 문자열을 그냥 사용할 수 있다.
함수 {anchorTerm readFile}`IO.FS.readFile`의 타입이 {anchorTerm readFile}`System.FilePath → IO String`임에도, 다음 코드는 Lean에서 허용된다.

```anchor fileDumper
def fileDumper : IO Unit := do
  let stdin ← IO.getStdin
  let stdout ← IO.getStdout
  stdout.putStr "Which file? "
  stdout.flush
  let f := (← stdin.getLine).trim
  stdout.putStrLn s!"'The file {f}' contains:"
  stdout.putStrLn (← IO.FS.readFile f)
```
{moduleName}`String.trim`은 문자열의 앞뒤 공백(whitespace)을 제거한다.
{anchorName fileDumper}`fileDumper`의 마지막 줄에서는 {moduleName}`String`에서 {moduleName}`FilePath`로 가는 강제 변환이 자동으로 {anchorName fileDumper}`f`를 바꾸기 때문에, {lit}`IO.FS.readFile ⟨f⟩`라고 쓸 필요가 없다.

# 양수(Positive Numbers)
%%%
tag := "positive-number-coercion"
%%%

모든 양수(positive number)는 하나의 자연수(natural number)에 대응한다.
앞서 정의한 함수 {anchorName posToNat}`Pos.toNat`은 {moduleName}`Pos`를 대응하는 {moduleName}`Nat`로 변환한다.

```anchor posToNat
def Pos.toNat : Pos → Nat
  | Pos.one => 1
  | Pos.succ n => n.toNat + 1
```
타입이 {anchorTerm drop}`{α : Type} → Nat → List α → List α`인 함수 {anchorName drop}`List.drop`은 리스트의 앞부분(prefix)을 제거한다.
하지만 {anchorName drop}`List.drop`에 {moduleName}`Pos`를 적용하면 타입 오류가 난다.
```anchorTerm dropPos
[1, 2, 3, 4].drop (2 : Pos)
```
```anchorError dropPos
적용(application) 타입이 일치하지 않습니다: 인수(argument)
  2
다음 타입을 가집니다
  Pos
하지만 기대되는 타입은 다음과 같습니다
  Nat
다음 적용(application)에서
  List.drop 2
```
{anchorName drop}`List.drop`의 작성자가 이것을 타입 클래스의 메서드(method)로 만들지 않았기 때문에, 새 인스턴스를 정의해 오버로드할 수는 없다.

:::paragraph
타입 클래스 {moduleName}`Coe`는 한 타입에서 다른 타입으로의 오버로드된 강제 변환을 기술한다.

```anchor Coe
class Coe (α : Type) (β : Type) where
  coe : α → β
```
{anchorTerm CoePosNat}`Coe Pos Nat` 인스턴스 하나만 있어도 앞선 코드를 동작시킬 수 있다.

```anchor CoePosNat
instance : Coe Pos Nat where
  coe x := x.toNat
```
```anchor dropPosCoe
#eval [1, 2, 3, 4].drop (2 : Pos)
```
```anchorInfo dropPosCoe
[3, 4]
```
{kw}`#check`를 사용하면 내부적으로 사용된 인스턴스 검색(instance search)의 결과를 볼 수 있다.
```anchor checkDropPosCoe
#check [1, 2, 3, 4].drop (2 : Pos)
```
```anchorInfo checkDropPosCoe
List.drop (Pos.toNat 2) [1, 2, 3, 4] : List Nat
```
:::

# 강제 변환 연결하기(Chaining Coercions)
%%%
tag := "chaining-coercions"
%%%

강제 변환을 검색할 때 Lean은 여러 작은 강제 변환의 사슬(chain)로부터 하나의 강제 변환을 조립하려고 시도한다.
예를 들어 {anchorName chapterIntro}`Nat`에서 {anchorName chapterIntro}`Int`로 가는 강제 변환은 이미 존재한다.
그 인스턴스와 {anchorTerm CoePosNat}`Coe Pos Nat` 인스턴스를 함께 사용하면, 다음 코드는 허용된다.

```anchor posInt
def oneInt : Int := Pos.one
```
이 정의에는 두 번의 강제 변환이 사용된다. 먼저 {anchorTerm CoePosNat}`Pos`에서 {anchorTerm CoePosNat}`Nat`로, 그다음 {anchorTerm CoePosNat}`Nat`에서 {anchorTerm chapterIntro}`Int`로 바뀐다.

Lean 컴파일러는 순환(circular) 강제 변환이 있더라도 거기에 갇히지 않는다.
예를 들어 두 타입 {anchorName CoercionCycle}`A`, {anchorName CoercionCycle}`B`가 서로로 강제 변환될 수 있어도, 그 상호 강제 변환을 이용해 경로(path)를 찾을 수 있다.

```anchor CoercionCycle
inductive A where
  | a

inductive B where
  | b

instance : Coe A B where
  coe _ := B.b

instance : Coe B A where
  coe _ := A.a

instance : Coe Unit A where
  coe _ := A.a

def coercedToB : B := ()
```
{anchorTerm CoercionCycle}`()`라는 이중 괄호는 생성자 {anchorName chapterIntro}`Unit.unit`의 약어라는 점을 기억하라.
{anchorTerm ReprB}`deriving instance Repr for B`로 {anchorTerm ReprBTm}`Repr B` 인스턴스를 유도한 뒤,
```anchor coercedToBEval
#eval coercedToB
```
를 실행하면 다음 결과를 얻는다.
```anchorInfo coercedToBEval
B.b
```

:::paragraph
{anchorName CoeOption}`Option` 타입은 C#과 Kotlin의 nullable 타입처럼 사용할 수 있다. 생성자 {anchorName NEListGetHuh}`none`은 값의 부재(absence)를 나타낸다.
Lean 표준 라이브러리는 임의의 타입 {anchorName CoeOption}`α`에서 {anchorTerm CoeOption}`Option α`로 가는 강제 변환을 정의해 두었으며, 이 변환은 값을 {anchorName CoeOption}`some`으로 감싼다.
그 결과 option 타입을 nullable 타입과 훨씬 더 비슷하게 사용할 수 있는데, {anchorName CoeOption}`some`을 생략할 수 있기 때문이다.
예를 들어 리스트의 마지막 원소를 찾는 함수 {anchorName lastHuh}`List.last?`는 반환값 {anchorName lastHuh}`x`를 {anchorName CoeOption}`some`으로 감싸지 않고도 다음처럼 쓸 수 있다.

```anchor lastHuh
def List.last? : List α → Option α
  | [] => none
  | [x] => x
  | _ :: x :: xs => last? (x :: xs)
```
인스턴스 검색은 강제 변환을 찾아내고, 인수를 {anchorName CoeOption}`some`으로 감싸는 {anchorName Coe}`coe` 호출을 삽입한다.
이 강제 변환들은 서로 연결될 수 있으므로, {anchorName CoeOption}`Option`의 중첩된 사용에서도 중첩된 {anchorName CoeOption}`some` 생성자를 일일이 쓸 필요가 없다.

```anchor perhapsPerhapsPerhaps
def perhapsPerhapsPerhaps : Option (Option (Option String)) :=
  "Please don't tell me"
```
:::

:::paragraph
강제 변환은 Lean이 추론한 타입과 프로그램의 나머지가 강제하는 타입 사이에 _불일치(mismatch)_ 가 있을 때만 자동으로 활성화된다.
다른 종류의 오류에서는 강제 변환이 자동으로 작동하지 않는다.
예를 들어 문제점이 “인스턴스가 없음(missing instance)”이라면 강제 변환은 사용되지 않는다.
```anchor ofNatBeforeCoe
def perhapsPerhapsPerhapsNat : Option (Option (Option Nat)) :=
  392
```
```anchorError ofNatBeforeCoe
합성(synthesize)에 실패했습니다
  OfNat (Option (Option (Option Nat))) 392
숫자(numeral)는 Lean에서 다형적(polymorphic)이지만, 숫자 리터럴 `392`은 기대되는 타입이 다음인 문맥(context)에서는 사용할 수 없습니다
  Option (Option (Option Nat))
위의 인스턴스(instance)가 없기 때문입니다

힌트(Hint): `set_option diagnostics true` 명령을 사용하면 추가 진단 정보(additional diagnostic information)를 볼 수 있을 수 있습니다.
```
:::

:::paragraph
이 문제는 {moduleName}`OfNat`에 사용할 원하는 타입을 수동으로 표시하면 우회할 수 있다.

```anchor perhapsPerhapsPerhapsNat
def perhapsPerhapsPerhapsNat : Option (Option (Option Nat)) :=
  (392 : Nat)
```
또한 위쪽 화살표(up arrow)를 사용해 강제 변환을 수동으로 삽입할 수도 있다.

```anchor perhapsPerhapsPerhapsNatUp
def perhapsPerhapsPerhapsNat : Option (Option (Option Nat)) :=
  ↑(392 : Nat)
```
어떤 경우에는 이것이 Lean이 올바른 인스턴스를 찾게 도와줄 수 있다.
또한 프로그래머의 의도를 더 분명하게 보여 주는 데에도 도움이 된다.
:::

# 비어 있지 않은 리스트와 종속 강제 변환(Non-Empty Lists and Dependent Coercions)
%%%
tag := "CoeDep"
%%%

{anchorTerm chapterIntro}`Coe α β` 인스턴스는 타입 {anchorName chapterIntro}`β`가 타입 {anchorName chapterIntro}`α`의 모든 값을 표현할 수 있을 때 자연스럽다.
예를 들어 {moduleName}`Nat`에서 {moduleName}`Int`로의 강제 변환은 타당한데, {moduleName}`Int`에는 모든 자연수가 포함되기 때문이다.
반면 {moduleName}`Int`에서 {moduleName}`Nat`로의 강제 변환은 좋은 생각이 아니다. {moduleName}`Nat`에는 음수(negative number)가 없기 때문이다.
비슷하게 비어 있지 않은 리스트에서 보통 리스트로의 강제 변환도 자연스럽다. {moduleName}`List` 타입이 모든 비어 있지 않은 리스트를 표현할 수 있기 때문이다.

```anchor CoeNEList
instance : Coe (NonEmptyList α) (List α) where
  coe
    | { head := x, tail := xs } => x :: xs
```
이 덕분에 비어 있지 않은 리스트도 {moduleName}`List`의 전체 API와 함께 사용할 수 있다.

반면 {anchorTerm coeNope}`Coe (List α) (NonEmptyList α)` 인스턴스는 쓸 수 없다. 빈 리스트를 표현할 수 있는 비어 있지 않은 리스트는 존재하지 않기 때문이다.
이 한계는 _종속 강제 변환(dependent coercion)_ 이라는 다른 종류의 강제 변환으로 우회할 수 있다.
종속 강제 변환은 한 타입에서 다른 타입으로 강제 변환할 수 있는지가 _구체적으로 어떤 값(value)_ 을 강제 변환하려는지에 따라 달라질 때 사용할 수 있다.
{anchorName OfNat}`OfNat` 타입 클래스가 오버로드되는 특정 {moduleName}`Nat`를 매개변수(parameter)로 받듯이, 종속 강제 변환도 강제 변환되는 값을 매개변수로 받는다.

```anchor CoeDep
class CoeDep (α : Type) (x : α) (β : Type) where
  coe : β
```
이것은 특정 값들만 골라 선택할 수 있는 기회다. 값에 대해 추가 타입 클래스 제약(constraint)을 걸거나, 특정 생성자를 직접 적는 방식 모두 가능하다.
예를 들어 실제로 비어 있지 않은 모든 {moduleName}`List`는 {moduleName}`NonEmptyList`로 강제 변환될 수 있다.

```anchor CoeDepListNEList
instance : CoeDep (List α) (x :: xs) (NonEmptyList α) where
  coe := { head := x, tail := xs }
```

# 타입으로의 강제 변환(Coercing to Types)
%%%
tag := "CoeSort"
%%%

수학에서는 어떤 집합(set)에 추가 구조(additional structure)가 더해진 개념을 다루는 일이 흔하다.
예를 들어 모노이드(monoid)는 어떤 집합 $`S`, $`S`의 원소 $`s`, 그리고 $`S` 위의 결합적(associative) 이항 연산(binary operator)으로 이루어지며, 이때 $`s`는 그 연산에 대해 좌우 모두 항등원(neutral element)이어야 한다.
$`S`는 모노이드의 “운반 집합(carrier set)”이라고 불린다.
자연수와 0, 덧셈은 하나의 모노이드를 이룬다. 덧셈은 결합적이고 0을 더하면 항등이기 때문이다.
마찬가지로 자연수와 1, 곱셈도 모노이드를 이룬다.
모노이드는 함수형 프로그래밍(functional programming)에서도 널리 쓰인다. 리스트와 빈 리스트, append 연산은 하나의 모노이드를 이루고, 문자열과 빈 문자열, 문자열 이어 붙이기도 마찬가지다.

```anchor Monoid
structure Monoid where
  Carrier : Type
  neutral : Carrier
  op : Carrier → Carrier → Carrier

def natMulMonoid : Monoid :=
  { Carrier := Nat, neutral := 1, op := (· * ·) }

def natAddMonoid : Monoid :=
  { Carrier := Nat, neutral := 0, op := (· + ·) }

def stringMonoid : Monoid :=
  { Carrier := String, neutral := "", op := String.append }

def listMonoid (α : Type) : Monoid :=
  { Carrier := List α, neutral := [], op := List.append }
```

모노이드가 주어지면, 리스트의 각 원소를 모노이드의 운반 집합(carrier set)으로 변환한 다음 모노이드의 연산자로 결합하는 {anchorName firstFoldMap}`foldMap` 함수를 한 번의 순회(single pass)로 작성할 수 있다.
모노이드에는 항등원(neutral element)이 있으므로 빈 리스트에 대해 자연스럽게 반환할 결과가 있고, 연산자는 결합적(associative)이므로 재귀 함수가 원소를 왼쪽에서 오른쪽으로 결합하든 오른쪽에서 왼쪽으로 결합하든 함수의 사용자는 신경 쓸 필요가 없다.

```anchor firstFoldMap
def foldMap (M : Monoid) (f : α → M.Carrier) (xs : List α) : M.Carrier :=
  let rec go (soFar : M.Carrier) : List α → M.Carrier
    | [] => soFar
    | y :: ys => go (M.op soFar (f y)) ys
  go M.neutral xs
```

모노이드는 세 가지 독립된 정보 조각(piece of information)으로 이루어져 있지만, 실무와 수학에서는 그 운반 집합을 가리키기 위해 모노이드의 이름 자체를 그냥 사용하는 일이 흔하다.
“모노이드 A를 두고, 그 운반 집합의 원소 _x_, _y_를 두자”라고 말하는 대신, “모노이드 _A_를 두고, _x_, _y_를 _A_의 원소라 하자”라고 말하는 식이다.
이 관습은 모노이드에서 그 운반 집합으로 가는 새로운 종류의 강제 변환을 정의함으로써 Lean에 반영할 수 있다.

{anchorName CoeMonoid}`CoeSort` 클래스는 {anchorName CoePosNat}`Coe` 클래스와 거의 같지만, 강제 변환의 목표(target)가 반드시 _sort_ 여야 한다는 점만 다르다. 즉 {anchorTerm chapterIntro}`Type` 또는 {anchorTerm chapterIntro}`Prop`이어야 한다.
Lean에서 _sort_ 라는 용어는 다른 타입들을 분류하는 이 타입들을 가리킨다. {anchorTerm Coe}`Type`은 데이터를 분류하는 타입들을 분류하고, {anchorTerm chapterIntro}`Prop`은 참이라는 사실의 증거를 분류하는 명제들을 분류한다.
{anchorName CoePosNat}`Coe`가 타입 불일치(type mismatch) 시점에 확인되듯이, {anchorName CoeMonoid}`CoeSort`는 sort가 기대되는 자리에 sort가 아닌 것이 제공될 때 사용된다.

모노이드에서 그 운반 집합으로의 강제 변환은 운반 집합을 꺼내기만 하면 된다.

```anchor CoeMonoid
instance : CoeSort Monoid Type where
  coe m := m.Carrier
```
이 강제 변환 덕분에 타입 서명(type signature)은 덜 관료적(bureaucratic)으로 바뀐다.

```anchor foldMap
def foldMap (M : Monoid) (f : α → M) (xs : List α) : M :=
  let rec go (soFar : M) : List α → M
    | [] => soFar
    | y :: ys => go (M.op soFar (f y)) ys
  go M.neutral xs
```

{anchorName CoeMonoid}`CoeSort`의 또 다른 유용한 예는 {anchorName types}`Bool`과 {anchorTerm chapterIntro}`Prop` 사이의 간극(gap)을 메우는 데 쓰인다.
{ref "equality-and-ordering"}[순서와 동치 절]에서 설명했듯이, Lean의 {kw}`if` 식은 {anchorName types}`Bool`이 아니라 판정 가능한 명제(decidable proposition)를 조건으로 기대한다.
하지만 프로그램은 보통 불리언 값(Boolean value)에 따라 분기(branch)할 수 있어야 한다.
Lean 표준 라이브러리는 {kw}`if` 식을 두 종류로 나누지 않고, 대신 {anchorName types}`Bool`에서 “그 {anchorName types}`Bool` 값이 {anchorName types}`true`와 같다”는 명제로 가는 강제 변환을 정의해 둔다.

```anchor CoeBoolProp
instance : CoeSort Bool Prop where
  coe b := b = true
```
이 경우 목표 sort는 {anchorTerm chapterIntro}`Type`이 아니라 {anchorTerm chapterIntro}`Prop`이다.

# 함수로의 강제 변환(Coercing to Functions)
%%%
tag := "CoeFun"
%%%

프로그래밍에서 자주 등장하는 많은 데이터형(datatype)은 함수(function) 하나와 그에 대한 부가 정보(extra information)로 이루어진다.
예를 들어 함수에 로그(log)에 표시할 이름(name)이나 설정 데이터(configuration data)가 함께 붙어 있을 수 있다.
또한 {anchorName Monoid}`Monoid` 예시처럼, 구조체의 필드에 타입을 넣는 설계도 의미가 있을 수 있다. 특히 어떤 연산을 구현하는 방법이 하나 이상 있고, 타입 클래스가 허용하는 것보다 더 수동적인 제어(manual control)가 필요할 때 그렇다.
예를 들어 JSON 직렬화기(serializer)가 방출하는 값의 구체적 형식(format)은, 다른 응용 프로그램이 특정 형식을 기대할 수 있기 때문에 중요할 수 있다.
때로는 함수 자체를 설정 데이터만으로부터 유도(derive)할 수도 있다.

{anchorName CoeFun}`CoeFun`이라는 타입 클래스는 함수가 아닌 타입의 값을 함수 타입(function type)으로 바꿀 수 있게 해 준다.
{anchorName CoeFun}`CoeFun`에는 두 개의 매개변수가 있다. 첫 번째는 함수로 변환할 값의 타입이고, 두 번째는 정확히 어떤 함수 타입을 목표로 할지를 결정하는 출력 매개변수(output parameter)다.

```anchor CoeFun
class CoeFun (α : Type) (makeFunctionType : outParam (α → Type)) where
  coe : (x : α) → makeFunctionType x
```
두 번째 매개변수는 스스로 하나의 타입을 계산하는 함수다.
Lean에서는 타입도 일급(first-class)이어서, 다른 값들처럼 함수에 전달되거나 반환될 수 있다.

예를 들어 인수(argument)에 어떤 상수량(constant amount)을 더하는 함수는, 실제 함수를 정의하는 대신 “얼마를 더할지”를 감싼 래퍼(wrapper)로 표현할 수 있다.

```anchor Adder
structure Adder where
  howMuch : Nat
```
인수에 5를 더하는 함수는 {anchorName Adder}`howMuch` 필드에 {anchorTerm add5}`5`를 넣으면 된다.

```anchor add5
def add5 : Adder := ⟨5⟩
```
이 {anchorName Adder}`Adder` 타입은 함수가 아니므로, 인수에 적용(apply)하면 오류가 난다.
```anchor add5notfun
#eval add5 3
```
```anchorError add5notfun
다음 위치에서는 함수(function)가 기대되었습니다
  add5
하지만 이 항(term)의 타입은 다음과 같습니다
  Adder

참고(Note): 이 항(term)이 다음 인수(argument)에 적용되고 있으므로 함수(function)가 기대됩니다
  3
```
{anchorName CoeFunAdder}`CoeFun` 인스턴스를 정의하면 Lean은 이 adder를 타입 {anchorTerm CoeFunAdder}`Nat → Nat`의 함수로 변환한다.

```anchor CoeFunAdder
instance : CoeFun Adder (fun _ => Nat → Nat) where
  coe a := (· + a.howMuch)
```
```anchor add53
#eval add5 3
```
```anchorInfo add53
8
```
모든 {anchorName CoeFunAdder}`Adder`가 {anchorTerm CoeFunAdder}`Nat → Nat` 함수로 변환되어야 하므로, {anchorName CoeFunAdder}`CoeFun`의 두 번째 매개변수에 전달된 함수는 인수를 무시했다.

:::paragraph
하지만 올바른 함수 타입을 결정하는 데 값 자체가 필요하다면, {anchorName CoeFunAdder}`CoeFun`의 두 번째 매개변수는 더 이상 무시되지 않는다.
예를 들어 JSON 값을 다음과 같이 표현한다고 하자.

```anchor JSON
inductive JSON where
  | true : JSON
  | false : JSON
  | null : JSON
  | string : String → JSON
  | number : Float → JSON
  | object : List (String × JSON) → JSON
  | array : List JSON → JSON
```
JSON 직렬화기(serializer)는 직렬화할 수 있는 타입과 실제 직렬화 코드를 함께 추적하는 구조체다.

```anchor Serializer
structure Serializer where
  Contents : Type
  serialize : Contents → JSON
```
문자열용 직렬화기는 주어진 문자열을 {anchorName StrSer}`JSON.string` 생성자로 감싸기만 하면 된다.

```anchor StrSer
def Str : Serializer :=
  { Contents := String,
    serialize := JSON.string
  }
```
:::

:::paragraph
JSON 직렬화기를, 자신의 인수를 직렬화하는 함수처럼 보이게 하려면 직렬화 가능한 데이터의 내부 타입(inner type)을 꺼내야 한다.

```anchor CoeFunSer
instance : CoeFun Serializer (fun s => s.Contents → JSON) where
  coe s := s.serialize
```
이 인스턴스를 두면 직렬화기를 인수에 직접 적용할 수 있다.

```anchor buildResponse
def buildResponse (title : String) (R : Serializer)
    (record : R.Contents) : JSON :=
  JSON.object [
    ("title", JSON.string title),
    ("status", JSON.number 200),
    ("record", R record)
  ]
```
직렬화기는 {anchorName buildResponseOut}`buildResponse`에 직접 전달할 수 있다.
```anchor buildResponseOut
#eval buildResponse "Functional Programming in Lean" Str "Programming is fun!"
```
```anchorInfo buildResponseOut
JSON.object
  [("title", JSON.string "Functional Programming in Lean"),
   ("status", JSON.number 200.000000),
   ("record", JSON.string "Programming is fun!")]
```
:::

## 덧붙임: 문자열로 본 JSON(Aside: JSON as a String)
%%%
tag := "json-string"
%%%

JSON이 Lean 객체(object)로 인코딩되어 있으면 읽기가 다소 어려울 수 있다.
직렬화된 응답(serialized response)이 기대한 것인지 확인하기 쉽도록, {anchorName JSON}`JSON`에서 {anchorName dropDecimals}`String`으로 가는 간단한 변환기를 작성하는 것이 편리할 수 있다.
첫 단계는 숫자(number)의 표시(display)를 단순화하는 것이다.
{anchorName JSON}`JSON`은 정수(integer)와 부동소수점 수(floating point number)를 구분하지 않으며, 둘 다를 표현하기 위해 타입 {anchorName JSON}`Float`를 사용한다.
Lean에서 {anchorName chapterIntro}`Float.toString`은 뒤에 0이 여러 개 붙은 문자열을 만든다.
```anchor fiveZeros
#eval (5 : Float).toString
```
```anchorInfo fiveZeros
"5.000000"
```
해법은 뒤쪽의 0들을 모두 떼고, 이어서 남을 수 있는 소수점(decimal point)도 제거하는 작은 함수를 쓰는 것이다.

```anchor dropDecimals
def dropDecimals (numString : String) : String :=
  if numString.contains '.' then
    let noTrailingZeros := numString.dropRightWhile (· == '0')
    noTrailingZeros.dropRightWhile (· == '.')
  else numString
```
이 정의를 사용하면 {anchorTerm dropDecimalExample}`dropDecimals (5 : Float).toString`은 {anchorTerm dropDecimalExample}`5`를 내고, {anchorTerm dropDecimalExample2}`dropDecimals (5.2 : Float).toString`은 {anchorTerm dropDecimalExample2}`5.2`를 낸다.

다음 단계는 문자열 리스트를, 중간마다 구분자(separator)를 넣어 이어 붙이는 도우미 함수(helper function)를 정의하는 것이다.

```anchor Stringseparate
def String.separate (sep : String) (strings : List String) : String :=
  match strings with
  | [] => ""
  | x :: xs => String.join (x :: xs.map (sep ++ ·))
```
이 함수는 JSON 배열(array)과 객체(object)에서 쉼표로 구분된 원소들을 표현할 때 유용하다.
{anchorTerm sep2ex}`", ".separate ["1", "2"]`는 {anchorInfo sep2ex}`"1, 2"`를 내고, {anchorTerm sep1ex}`", ".separate ["1"]`는 {anchorInfo sep1ex}`"1"`을 내며, {anchorTerm sep0ex}`", ".separate []`는 {anchorInfo sep0ex}`""`를 낸다.
Lean 표준 라이브러리에서는 이 함수가 {anchorName chapterIntro}`String.intercalate`라는 이름으로 제공된다.

마지막으로 JSON 문자열을 위한 문자열 이스케이프(string escaping) 절차가 필요하다. 그래야 {anchorTerm chapterIntro}`"Hello!"`를 담고 있는 Lean 문자열을 {anchorTerm escapeQuotes}`"\"Hello!\""`로 출력할 수 있다.
다행히 Lean 컴파일러는 이미 JSON 문자열을 이스케이프하는 내부 함수 {anchorName escapeQuotes}`Lean.Json.escape`를 가지고 있다.
이 함수를 사용하려면 파일 맨 앞에 {lit}`import Lean`을 추가하면 된다.

{anchorName JSONasString}`JSON` 값에서 문자열을 만들어 내는 함수는 Lean이 그 종료(termination)를 알아보지 못하기 때문에 {kw}`partial`로 선언된다.
이유는 {anchorName JSONasString}`asString`에 대한 재귀 호출(recursive call)이 {anchorName chapterIntro}`List.map`이 적용되는 함수 안에서 일어나기 때문이다. 이런 재귀 패턴은 충분히 복잡해서 Lean이 재귀 호출이 실제로는 더 작은 값들에 대해 수행된다는 사실을 알아보지 못한다.
JSON 문자열을 생성하기만 하면 되는 응용 프로그램에서는, 이 함수가 {kw}`partial`이라고 해서 문제가 생길 가능성은 크지 않다.

```anchor JSONasString
partial def JSON.asString (val : JSON) : String :=
  match val with
  | true => "true"
  | false => "false"
  | null => "null"
  | string s => "\"" ++ Lean.Json.escape s ++ "\""
  | number n => dropDecimals n.toString
  | object members =>
    let memberToString mem :=
      "\"" ++ Lean.Json.escape mem.fst ++ "\": " ++ asString mem.snd
    "{" ++ ", ".separate (members.map memberToString) ++ "}"
  | array elements =>
    "[" ++ ", ".separate (elements.map asString) ++ "]"
```
이 정의 덕분에 직렬화 출력은 훨씬 읽기 쉬워진다.
```anchor buildResponseStr
#eval (buildResponse "Functional Programming in Lean" Str "Programming is fun!").asString
```
```anchorInfo buildResponseStr
"{\"title\": \"Functional Programming in Lean\", \"status\": 200, \"record\": \"Programming is fun!\"}"
```


# 마주칠 수 있는 메시지(Messages You May Meet)
%%%
tag := "coercion-messages"
%%%

자연수 리터럴은 {anchorName OfNat}`OfNat` 타입 클래스로 오버로드된다.
강제 변환은 인스턴스가 빠진 경우가 아니라 타입이 맞지 않는 경우에 작동하므로, 어떤 타입에 대해 {anchorName OfNat}`OfNat` 인스턴스가 없다고 해서 {moduleName}`Nat`에서의 강제 변환이 적용되지는 않는다.
```anchor ofNatBeforeCoe
def perhapsPerhapsPerhapsNat : Option (Option (Option Nat)) :=
  392
```
```anchorError ofNatBeforeCoe
합성(synthesize)에 실패했습니다
  OfNat (Option (Option (Option Nat))) 392
숫자(numeral)는 Lean에서 다형적(polymorphic)이지만, 숫자 리터럴 `392`은 기대되는 타입이 다음인 문맥(context)에서는 사용할 수 없습니다
  Option (Option (Option Nat))
위의 인스턴스(instance)가 없기 때문입니다

힌트(Hint): `set_option diagnostics true` 명령을 사용하면 추가 진단 정보(additional diagnostic information)를 볼 수 있을 수 있습니다.
```

# 설계 고려사항(Design Considerations)
%%%
tag := "coercion-design-considerations"
%%%

강제 변환은 강력한 도구(powerful tool)이므로 책임 있게 사용해야 한다.
한편으로는, 강제 변환 덕분에 API가 모델링하는 도메인(domain)의 일상적 규칙을 자연스럽게 따르게 할 수 있다.
이는 수동 변환 함수로 가득한 관료적 난장판(bureaucratic mess)과 명료한 프로그램 사이의 차이를 만들 수도 있다.
Abelson과 Sussman이 _Structure and Interpretation of Computer Programs_ (MIT Press, 1996) 서문에서 쓴 다음 문장은 유명하다.

> Programs must be written for people to read, and only incidentally for machines to execute.

강제 변환을 현명하게 사용하면, 읽기 쉬운 코드(readable code)를 만들어 도메인 전문가(domain expert)와의 의사소통 기반으로 삼을 수 있다.
하지만 강제 변환에 크게 의존하는 API에는 여러 중요한 한계(limitations)가 있다.
자신의 라이브러리에서 강제 변환을 사용하기 전에 이 한계들을 신중히 생각해야 한다.

첫째, 강제 변환 타입 클래스에는 출력 매개변수(output parameter)가 없기 때문에, Lean이 관련된 모든 타입을 알 수 있을 만큼 충분한 타입 정보가 있을 때에만 강제 변환이 적용된다.
즉, 함수의 반환 타입 주석(return type annotation)이 타입 오류와 성공적으로 적용된 강제 변환 사이의 차이를 만들 수 있다.
예를 들어 비어 있지 않은 리스트에서 보통 리스트로의 강제 변환 덕분에 다음 프로그램은 잘 동작한다.

```anchor lastSpiderA
def lastSpider : Option String :=
  List.getLast? idahoSpiders
```
반면 타입 주석을 생략하면 결과 타입(result type)이 알려지지 않으므로 Lean은 강제 변환을 찾을 수 없다.
```anchor lastSpiderB
def lastSpider :=
  List.getLast? idahoSpiders
```
```anchorError lastSpiderB
적용(application) 타입이 일치하지 않습니다: 인수(argument)
  idahoSpiders
다음 타입을 가집니다
  NonEmptyList String
하지만 기대되는 타입은 다음과 같습니다
  List ?m.3
다음 적용(application)에서
  List.getLast? idahoSpiders
```
더 일반적으로, 어떤 이유로 강제 변환이 적용되지 않으면 사용자는 원래의 타입 오류 메시지를 받게 되며, 그 결과 강제 변환의 사슬(chain)을 디버깅하기가 어려워질 수 있다.

마지막으로, 강제 변환은 필드 접근자(field accessor) 표기 문맥에서는 적용되지 않는다.
이는 강제 변환이 필요한 식과 그렇지 않은 식 사이에 여전히 중요한 차이가 남아 있고, 이 차이가 API 사용자에게도 보인다는 뜻이다.
