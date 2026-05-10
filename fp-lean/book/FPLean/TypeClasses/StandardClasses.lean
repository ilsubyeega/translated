import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Classes"

set_option pp.rawOnError true

#doc (Manual) "표준 클래스(Standard Classes)" =>
%%%
tag := "standard-classes"
%%%


이 절(section)에서는 Lean에서 타입 클래스(type class)를 사용해 오버로드할 수 있는 다양한 연산자(operator)와 함수(function)를 소개한다.
각 연산자나 함수는 어떤 타입 클래스의 메서드(method)에 대응한다.
C++와 달리 Lean의 중위 연산자(infix operator)는 이름 붙은 함수(named function)의 약어(abbreviation)로 정의되어 있다. 즉, 새로운 타입에 대해 연산자를 오버로드할 때는 연산자 자체를 정의하는 것이 아니라, 그 연산자의 바탕이 되는 이름(예: {moduleName}`HAdd.hAdd`)을 대상으로 인스턴스(instance)를 정의한다.

# 산술(Arithmetic)
%%%
tag := "arithmetic-classes"
%%%

대부분의 산술 연산자(arithmetic operator)는 이질적(heterogeneous) 형태로도 제공되며, 이 경우 인수들의 타입이 서로 달라도 되고 출력 매개변수(output parameter)가 결과 식(expression)의 타입을 결정한다.
각 이질적 연산자에는 글자 {lit}`h`를 제거하면 얻을 수 있는 동질적(homogeneous) 버전이 대응된다. 예를 들어 {moduleName}`HAdd.hAdd`는 {moduleName}`Add.add`에 대응한다.
다음 산술 연산자들이 오버로드된다.

:::table +header

*
 -  식(Expression)
 -  디슈가(Desugaring)
 -  클래스 이름(Class Name)
*
 -  {anchorTerm plusDesugar}`x + y`
 -  {anchorTerm plusDesugar}`HAdd.hAdd x y`
 -  {moduleName}`HAdd`
*
 -  {anchorTerm minusDesugar}`x - y`
 -  {anchorTerm minusDesugar}`HSub.hSub x y`
 -  {moduleName}`HSub`
*
 -  {anchorTerm timesDesugar}`x * y`
 -  {anchorTerm timesDesugar}`HMul.hMul x y`
 -  {moduleName}`HMul`
*
 -  {anchorTerm divDesugar}`x / y`
 -  {anchorTerm divDesugar}`HDiv.hDiv x y`
 -  {moduleName}`HDiv`
*
 -  {anchorTerm modDesugar}`x % y`
 -  {anchorTerm modDesugar}`HMod.hMod x y`
 -  {moduleName}`HMod`
*
 -  {anchorTerm powDesugar}`x ^ y`
 -  {anchorTerm powDesugar}`HPow.hPow x y`
 -  {moduleName}`HPow`
*
 -  {anchorTerm negDesugar}`- x`
 -  {anchorTerm negDesugar}`Neg.neg x`
 -  {moduleName}`Neg`


:::

# 비트 연산자(Bitwise Operators)
%%%
tag := "bitwise-classes"
%%%

Lean에는 타입 클래스를 통해 오버로드되는 표준 비트 연산자(bitwise operator)가 다수 들어 있다.
{anchorTerm UInt8}`UInt8`, {anchorTerm UInt16}`UInt16`, {anchorTerm UInt32}`UInt32`, {anchorTerm UInt64}`UInt64`, {anchorTerm USize}`USize`처럼 고정 폭(fixed-width) 정수 타입들에 대한 인스턴스가 제공된다.
마지막의 {anchorTerm USize}`USize`는 현재 플랫폼(platform)에서 워드(word)의 크기를 나타내며, 보통 32비트 혹은 64비트다.
다음 비트 연산자들이 오버로드된다.

:::table +header
*
 -  식(Expression)
 -  디슈가(Desugaring)
 -  클래스 이름(Class Name)

*
 -  {anchorTerm bAndDesugar}`x &&& y`
 -  {anchorTerm bAndDesugar}`HAnd.hAnd x y`
 -  {moduleName}`HAnd`
*
 -  {anchorTerm bOrDesugar}`x ||| y`
 -  {anchorTerm bOrDesugar}`HOr.hOr x y`
 -  {moduleName}`HOr`
*
 -  {anchorTerm bXorDesugar}`x ^^^ y`
 -  {anchorTerm bXorDesugar}`HXor.hXor x y`
 -  {moduleName}`HXor`
*
 -  {anchorTerm complementDesugar}`~~~x`
 -  {anchorTerm complementDesugar}`Complement.complement x`
 -  {moduleName}`Complement`
*
 -  {anchorTerm shrDesugar}`x >>> y`
 -  {anchorTerm shrDesugar}`HShiftRight.hShiftRight x y`
 -  {moduleName}`HShiftRight`
*
 -  {anchorTerm shlDesugar}`x <<< y`
 -  {anchorTerm shlDesugar}`HShiftLeft.hShiftLeft x y`
 -  {moduleName}`HShiftLeft`

:::

{anchorName chapterIntro}`And`, {anchorName chapterIntro}`Or`라는 이름은 이미 논리 연결사(logical connective)의 이름으로 사용되고 있기 때문에, {anchorName chapterIntro}`HAnd`와 {anchorName chapterIntro}`HOr`의 동질적 버전은 {anchorName chapterIntro}`And`, {anchorName chapterIntro}`Or`가 아니라 {anchorName moreOps}`AndOp`, {anchorName moreOps}`OrOp`라고 불린다.

# 동치와 순서(Equality and Ordering)
%%%
tag := "equality-and-ordering"
%%%

두 값의 동치(equality)를 검사할 때는 보통 “Boolean equality”의 줄임말인 {moduleName}`BEq` 클래스를 사용한다.
Lean은 정리 증명기(theorem prover)로도 쓰이기 때문에, Lean에는 실제로 두 종류의 동치 연산자가 있다.
 * {deftech}_불리언 동치(Boolean equality)_ 는 다른 프로그래밍 언어에서 볼 수 있는 종류의 동치다. 두 값을 받아 {anchorName CoeBoolProp}`Bool`을 반환하는 함수다. 불리언 동치는 Python이나 C#처럼 등호 두 개로 쓴다. Lean은 순수 함수형 언어(pure functional language)이므로 참조(reference) 동치와 값(value) 동치가 따로 나뉘지 않는다. 포인터(pointer)를 직접 관찰할 수 없기 때문이다.
 * {deftech}_명제적 동치(Propositional equality)_ 는 두 것이 같다는 수학적 진술(statement)이다. 명제적 동치는 함수가 아니라, 증명(proof)을 허용하는 수학적 명제다. 등호 하나로 쓴다. 명제적 동치 진술은 그 동치의 증거(evidence)를 분류(classify)하는 타입과 비슷하다.

두 종류의 동치는 모두 중요하며, 서로 다른 목적에 쓰인다.
불리언 동치는 두 값이 같은지 여부에 따라 결정을 내려야 하는 프로그램에서 유용하다.
예를 들어 {anchorTerm boolEqTrue}`"Octopus" ==  "Cuttlefish"`는 {anchorTerm boolEqTrue}`false`로 평가되고, {anchorTerm boolEqFalse}`"Octopodes" ==  "Octo".append "podes"`는 {anchorTerm boolEqFalse}`true`로 평가된다.
함수(function)처럼 동치 검사가 불가능한 값도 있다.
예를 들어 {anchorTerm functionEq}`(fun (x : Nat) => 1 + x) == (Nat.succ ·)`는 다음 오류를 낸다.
```anchorError functionEq
합성(synthesize)에 실패했습니다
  BEq (Nat → Nat)

힌트(Hint): `set_option diagnostics true` 명령을 사용하면 추가 진단 정보(additional diagnostic information)를 볼 수 있을 수 있습니다.
```
이 메시지가 보여 주듯이, {lit}`==`는 타입 클래스를 사용해 오버로드된다.
식 {anchorTerm beqDesugar}`x == y`는 사실 {anchorTerm beqDesugar}`BEq.beq x y`의 약어다.

명제적 동치는 프로그램 호출이 아니라 수학적 진술이다.
명제(proposition)는 어떤 진술의 증거를 기술하는 타입과 비슷하므로, 명제적 동치는 불리언 동치보다 {anchorName readFile}`String`이나 {anchorTerm moreOps}`Nat → List Int` 같은 타입과 더 가깝다.
이는 자동으로 검사될 수 없다는 뜻이다.
하지만 두 식이 같은 타입을 가지기만 하면, 어떤 두 식의 동치든 Lean에서 진술할 수 있다.
명제 {anchorTerm functionEqProp}`(fun (x : Nat) => 1 + x) = (Nat.succ ·)`는 완전히 타당한 진술이다.
수학적 관점에서 두 함수는 같은 입력을 같은 출력으로 보낸다면 동일하므로, 이 명제는 실제로 참이다. 다만 Lean에게 이 사실을 납득시키려면 한 줄짜리 증명이 필요하다.

일반적으로 Lean을 프로그래밍 언어로 사용할 때는 명제보다 불리언 함수(Boolean function)를 쓰는 편이 쉽다.
하지만 {moduleName}`Bool`의 생성자 이름이 {moduleName}`true`, {moduleName}`false`인 것에서 보이듯, 이 둘의 경계는 때때로 흐려진다.
어떤 명제는 _판정 가능(decidable)_ 한데, 이는 불리언 함수처럼 검사할 수 있다는 뜻이다.
명제가 참인지 거짓인지 검사하는 함수를 _판정 절차(decision procedure)_ 라고 하고, 이 함수는 그 명제의 참/거짓에 대한 _증거(evidence)_ 를 반환한다.
자연수의 동치와 부등식, 문자열의 동치, 그리고 그 자체로 판정 가능한 명제들의 논리곱(and)과 논리합(or)은 판정 가능한 명제의 예다.

:::paragraph
Lean에서 {kw}`if`는 판정 가능한 명제(decidable proposition)와 함께 동작한다.
예를 들어 {anchorTerm twoLessFour}`2 < 4`는 명제다.
```anchor twoLessFour
#check 2 < 4
```
```anchorInfo twoLessFour
2 < 4 : Prop
```
그럼에도 이를 {kw}`if`의 조건(condition)으로 쓰는 것은 전혀 문제없다.
예를 들어 {anchorTerm ifProp}`if 2 < 4 then 1 else 2`는 타입이 {moduleName}`Nat`이고 {anchorTerm ifProp}`1`로 평가된다.
:::

모든 명제가 판정 가능한 것은 아니다.
만약 그렇다면 컴퓨터는 판정 절차만 실행해서 모든 참 명제를 증명할 수 있을 것이고, 수학자는 일자리를 잃게 될 것이다.
좀 더 구체적으로 말하면, 판정 가능한 명제는 판정 절차를 담은 {anchorName DecLTLEPos}`Decidable` 타입 클래스의 인스턴스를 가진다.
판정 가능하지 않은 명제를 {anchorName CoeBoolProp}`Bool`처럼 사용하려 하면, {anchorName DecLTLEPos}`Decidable` 인스턴스를 찾지 못하는 오류가 난다.
예를 들어 {anchorTerm funEqDec}`if (fun (x : Nat) => 1 + x) = (Nat.succ ·) then "yes" else "no"`는 다음과 같은 결과를 낸다.
```anchorError funEqDec
합성(synthesize)에 실패했습니다
  Decidable ((fun x => 1 + x) = fun x => x.succ)

힌트(Hint): `set_option diagnostics true` 명령을 사용하면 추가 진단 정보(additional diagnostic information)를 볼 수 있을 수 있습니다.
```

보통 판정 가능한 다음 명제들은 타입 클래스로 오버로드된다.

:::table +header
*
 -  식(Expression)
 -  디슈가(Desugaring)
 -  클래스 이름(Class Name)
*
 -  {anchorTerm ltDesugar}`x < y`
 -  {anchorTerm ltDesugar}`LT.lt x y`
 -  {moduleName}`LT`
*
 -  {anchorTerm leDesugar}`x ≤ y`
 -  {anchorTerm leDesugar}`LE.le x y`
 -  {moduleName}`LE`
*
 -  {anchorTerm gtDesugar}`x > y`
 -  {anchorTerm gtDesugar}`LT.lt y x`
 -  {moduleName}`LT`
*
 -  {anchorTerm geDesugar}`x ≥ y`
 -  {anchorTerm geDesugar}`LE.le y x`
 -  {moduleName}`LE`
:::

새로운 명제 자체를 정의하는 방법은 아직 충분히 소개되지 않았으므로, {moduleName}`LT`와 {moduleName}`LE`의 완전히 새로운 인스턴스를 정의하는 일은 다소 어려울 수 있다.
하지만 기존 인스턴스를 이용해 정의하는 것은 가능하다.
{anchorName LTPos}`Pos`에 대한 {moduleName}`LT`, {moduleName}`LE` 인스턴스는 {moduleName}`Nat`에 대한 기존 인스턴스를 사용할 수 있다.

```anchor LTPos
instance : LT Pos where
  lt x y := LT.lt x.toNat y.toNat
```

```anchor LEPos
instance : LE Pos where
  le x y := LE.le x.toNat y.toNat
```
이 명제들은 기본적으로는 판정 가능하지 않은데, 인스턴스를 합성(synthesize)할 때 Lean이 명제의 정의를 자동으로 전개(unfold)하지 않기 때문이다.
이 간극은, 특정 클래스의 인스턴스가 존재하면 그것을 찾아 주는 연산자 {anchorName DecLTLEPos}`inferInstanceAs`로 메울 수 있다.

```anchor DecLTLEPos
instance {x : Pos} {y : Pos} : Decidable (x < y) :=
  inferInstanceAs (Decidable (x.toNat < y.toNat))

instance {x : Pos} {y : Pos} : Decidable (x ≤ y) :=
  inferInstanceAs (Decidable (x.toNat ≤ y.toNat))
```
타입 검사기(type checker)는 이 명제들의 정의가 실제로 서로 일치하는지 확인한다.
이들을 혼동하면 오류가 난다.
```anchor LTLEMismatch
instance {x : Pos} {y : Pos} : Decidable (x ≤ y) :=
  inferInstanceAs (Decidable (x.toNat < y.toNat))
```
```anchorError LTLEMismatch
타입 불일치(Type mismatch)
  inferInstanceAs (Decidable (x.toNat < y.toNat))
다음 타입을 가집니다
  Decidable (x.toNat < y.toNat)
하지만 기대되는 타입은 다음과 같습니다
  Decidable (x ≤ y)
```

:::paragraph
{lit}`<`, {lit}`==`, {lit}`>`를 각각 사용해 값을 비교하는 방식은 비효율적일 수 있다.
한 값이 다른 값보다 작은지 먼저 검사하고, 그다음 같은지 검사하면 큰 자료구조(data structure)를 두 번 순회해야 할 수도 있다.
이 문제를 해결하기 위해 Java와 C#에는 각각 표준 {java}`compareTo`, {CSharp}`CompareTo` 메서드가 있으며, 이를 오버로드하면 세 연산을 한 번에 구현할 수 있다.
이 메서드들은 수신자(receiver)가 인수보다 작으면 음수, 같으면 0, 크면 양수를 반환한다.
Lean은 정수(integer)에 의미를 과적재하는 대신, 이 세 가능성을 기술하는 내장 귀납적 타입(inductive type)을 제공한다.
```anchor Ordering
inductive Ordering where
  | lt
  | eq
  | gt
```
{anchorName OrdPos}`Ord` 타입 클래스는 이런 비교(comparison)를 생성하도록 오버로드할 수 있다.
{anchorName OrdPos}`Pos`에 대한 구현은 다음처럼 쓸 수 있다.
```anchor OrdPos
def Pos.comp : Pos → Pos → Ordering
  | Pos.one, Pos.one => Ordering.eq
  | Pos.one, Pos.succ _ => Ordering.lt
  | Pos.succ _, Pos.one => Ordering.gt
  | Pos.succ n, Pos.succ k => comp n k

instance : Ord Pos where
  compare := Pos.comp
```
Java에서 {java}`compareTo`가 적절한 접근일 상황이라면, Lean에서는 {moduleName}`Ord.compare`를 사용하면 된다.
:::

# 해싱(Hashing)
%%%
tag := "hashing"
%%%

Java와 C#에는 각각 {java}`hashCode`, {CSharp}`GetHashCode` 메서드가 있어 해시 테이블(hash table) 같은 자료구조에서 사용할 값의 해시(hash)를 계산한다.
Lean에서 이에 대응하는 것은 {anchorName Hashable}`Hashable`이라는 타입 클래스다.

```anchor Hashable
class Hashable (α : Type) where
  hash : α → UInt64
```
어떤 타입의 {moduleName}`BEq` 인스턴스에 따라 두 값이 같다고 여겨진다면, 그 둘은 같은 해시를 가져야 한다.
즉, {anchorTerm HashableSpec}`x == y`라면 {anchorTerm HashableSpec}`hash x == hash y`여야 한다.
{anchorTerm HashableSpec}`x ≠ y`라고 해서 {anchorTerm HashableSpec}`hash x`와 {anchorTerm HashableSpec}`hash y`가 반드시 달라지는 것은 아니다. ({moduleName}`UInt64` 값보다 {moduleName}`Nat` 값이 훨씬 많기 때문이다.) 하지만 해싱을 기반으로 한 자료구조는 서로 다른 값이 서로 다른 해시를 가질 가능성이 높을수록 성능이 좋아진다.
이는 Java와 C#에서 기대하는 바와 동일하다.

표준 라이브러리에는 생성자(constructor)의 여러 필드(field)에 대한 해시를 조합하는 데 사용할 수 있는 함수 {anchorTerm mixHash}`mixHash`가 들어 있다. 타입은 {anchorTerm mixHash}`UInt64 → UInt64 → UInt64`이다.
귀납적 데이터형(inductive datatype)에 대한 적절한 해시 함수는, 각 생성자에 고유한 숫자를 하나 배정하고 그것을 각 필드의 해시와 섞는 방식으로 작성할 수 있다.
예를 들어 {anchorName HashablePos}`Pos`에 대한 {anchorName HashablePos}`Hashable` 인스턴스는 다음처럼 쓸 수 있다.

```anchor HashablePos
def hashPos : Pos → UInt64
  | Pos.one => 0
  | Pos.succ n => mixHash 1 (hashPos n)

instance : Hashable Pos where
  hash := hashPos
```

:::paragraph
다형 타입(polymorphic type)에 대한 {anchorTerm HashableNonEmptyList}`Hashable` 인스턴스는 재귀적 인스턴스 검색(recursive instance search)을 활용할 수 있다.
{anchorTerm HashableNonEmptyList}`NonEmptyList α`를 해싱할 수 있으려면 {anchorName HashableNonEmptyList}`α`가 해싱 가능해야 한다.
```anchor HashableNonEmptyList
instance [Hashable α] : Hashable (NonEmptyList α) where
  hash xs := mixHash (hash xs.head) (hash xs.tail)
```
:::
:::paragraph
이진 트리(binary tree)는 {anchorName TreeHash}`BEq`와 {anchorName TreeHash}`Hashable` 구현 모두에서 재귀와 재귀적 인스턴스 검색을 사용한다.

```anchor TreeHash
inductive BinTree (α : Type) where
  | leaf : BinTree α
  | branch : BinTree α → α → BinTree α → BinTree α

def eqBinTree [BEq α] : BinTree α → BinTree α → Bool
  | BinTree.leaf, BinTree.leaf =>
    true
  | BinTree.branch l x r, BinTree.branch l2 x2 r2 =>
    x == x2 && eqBinTree l l2 && eqBinTree r r2
  | _, _ =>
    false

instance [BEq α] : BEq (BinTree α) where
  beq := eqBinTree

def hashBinTree [Hashable α] : BinTree α → UInt64
  | BinTree.leaf =>
    0
  | BinTree.branch left x right =>
    mixHash 1
      (mixHash (hashBinTree left)
        (mixHash (hash x)
          (hashBinTree right)))

instance [Hashable α] : Hashable (BinTree α) where
  hash := hashBinTree
```
:::

# 표준 클래스 인스턴스 자동 유도(Deriving Standard Classes)
%%%
tag := "deriving-standard-classes"
%%%

{moduleName}`BEq`, {moduleName}`Hashable` 같은 클래스의 인스턴스는 손으로 구현하려 하면 꽤 번거로운 경우가 많다.
Lean에는 _인스턴스 자동 유도(instance deriving)_ 라는 기능이 있어, 컴파일러가 여러 타입 클래스에 대해 올바르게 동작하는 인스턴스를 자동으로 구성할 수 있다.
실제로 {ref "polymorphism"}[다형성 첫 절]에서 {anchorName Firewood (module:=Examples.Intro)}`Firewood`를 정의할 때 사용한 {anchorTerm Firewood (module := Examples.Intro)}`deriving Repr` 구문이 바로 인스턴스 자동 유도의 예다.

인스턴스는 두 가지 방식으로 자동 유도할 수 있다.
첫 번째 방식은 구조체(structure)나 귀납적 타입(inductive type)을 정의할 때 쓰인다.
이 경우 타입 선언 끝에 {kw}`deriving`을 적고, 그 뒤에 자동 유도할 클래스 이름들을 나열하면 된다.
이미 정의된 타입에 대해서는 독립적인 {kw}`deriving` 명령을 사용할 수 있다.
즉, {kw}`deriving instance`{lit}` C1, C2, ... `{kw}`for`{lit}` T`라고 쓰면, 나중에 타입 {lit}`T`에 대해 {lit}`C1, C2, ...` 인스턴스를 생성할 수 있다.

{anchorName BEqHashableDerive}`Pos`와 {anchorName BEqHashableDerive}`NonEmptyList`에 대한 {moduleName}`BEq`, {moduleName}`Hashable` 인스턴스는 매우 적은 코드로 자동 유도할 수 있다.

```anchor BEqHashableDerive
deriving instance BEq, Hashable for Pos
deriving instance BEq, Hashable for NonEmptyList
```

적어도 다음 클래스들에 대해서는 인스턴스를 자동 유도할 수 있다.

 * {moduleName}`Inhabited`
 * {moduleName}`BEq`
 * {moduleName}`Repr`
 * {moduleName}`Hashable`
 * {moduleName}`Ord`

하지만 어떤 경우에는 자동 유도된 {moduleName}`Ord` 인스턴스가 응용 프로그램이 원하는 정확한 순서를 제공하지 않을 수도 있다.
이럴 때는 {moduleName}`Ord` 인스턴스를 손으로 작성해도 전혀 문제없다.
인스턴스를 자동 유도할 수 있는 클래스의 집합은 Lean 고급 사용자(advanced user)가 확장할 수도 있다.

인스턴스 자동 유도는 프로그래머 생산성(productivity)과 코드 가독성(readability)을 높여 준다는 명백한 장점 외에도, 타입 정의가 진화할 때 인스턴스도 함께 갱신되므로 유지보수(maintenance)를 쉽게 해 준다.
코드 변경을 검토할 때도, 데이터형(datatype)의 변경과 함께 동치 검사와 해시 계산을 기계적으로 고치는 줄들이 길게 이어지지 않으므로 훨씬 읽기 쉬워진다.

# 이어 붙이기(Appending)
%%%
tag := "append-class"
%%%

많은 데이터형(datatype)은 어떤 식으로든 이어 붙이기(append) 연산을 가진다.
Lean에서는 두 값을 이어 붙이는 연산이 산술 연산과 마찬가지로 이질적 연산(heterogeneous operation)인 타입 클래스 {anchorName HAppend}`HAppend`로 오버로드된다.

```anchor HAppend
class HAppend (α : Type) (β : Type) (γ : outParam Type) where
  hAppend : α → β → γ
```
문법 {anchorTerm desugarHAppend}`xs ++ ys`는 {anchorTerm desugarHAppend}`HAppend.hAppend xs ys`로 디슈가된다.
동질적(homogeneous) 경우에는 usual pattern대로 {moduleName}`Append` 인스턴스만 구현하면 충분하다.

```anchor AppendNEList
instance : Append (NonEmptyList α) where
  append xs ys :=
    { head := xs.head, tail := xs.tail ++ ys.head :: ys.tail }
```

위 인스턴스를 정의하고 나면,
```anchor appendSpiders
#eval idahoSpiders ++ idahoSpiders
```
은 다음 출력을 낸다.
```anchorInfo appendSpiders
{ head := "Banded Garden Spider",
  tail := ["Long-legged Sac Spider",
           "Wolf Spider",
           "Hobo Spider",
           "Cat-faced Spider",
           "Banded Garden Spider",
           "Long-legged Sac Spider",
           "Wolf Spider",
           "Hobo Spider",
           "Cat-faced Spider"] }
```

비슷하게 {moduleName}`HAppend`를 정의하면 비어 있지 않은 리스트와 보통 리스트를 이어 붙일 수도 있다.

```anchor AppendNEListList
instance : HAppend (NonEmptyList α) (List α) (NonEmptyList α) where
  hAppend xs ys :=
    { head := xs.head, tail := xs.tail ++ ys }
```
이 인스턴스가 있으면,
```anchor appendSpidersList
#eval idahoSpiders ++ ["Trapdoor Spider"]
```
은 다음 결과를 낸다.
```anchorInfo appendSpidersList
{ head := "Banded Garden Spider",
  tail := ["Long-legged Sac Spider", "Wolf Spider", "Hobo Spider", "Cat-faced Spider", "Trapdoor Spider"] }
```

# 함자(Functors)
%%%
tag := "Functor"
%%%

다형 타입(polymorphic type)이 함수(function)를 통해 자신이 담고 있는 모든 원소를 변환하는 {anchorName FunctorDef}`map`에 대한 오버로드를 가지고 있으면, 그 타입은 {deftech}_함자(functor)_ 다.
대부분의 언어가 이 용어를 쓰지만, C#에서 {anchorName FunctorDef}`map`에 해당하는 것은 {CSharp}`System.Linq.Enumerable.Select`라고 불린다.
예를 들어 리스트에 함수를 매핑하면 원래 리스트의 각 원소가 그 함수의 결과로 바뀐 새 리스트가 만들어진다.
함수 {anchorName optionFMeta}`f`를 {anchorName optionFMeta}`Option` 위에 매핑하면 {anchorName optionFMeta}`none`은 그대로 두고, {anchorTerm optionFMeta}`some x`는 {anchorTerm optionFMeta}`some (f x)`로 바뀐다.

다음은 몇 가지 함자와, 그 {anchorName FunctorDef}`Functor` 인스턴스가 {anchorName FunctorDef}`map`을 어떻게 오버로드하는지 보여 주는 예다.
 * {anchorTerm mapList}`Functor.map (· + 5) [1, 2, 3]`는 {anchorTerm mapList}`[6, 7, 8]`로 평가된다.
 * {anchorTerm mapOption}`Functor.map toString (some (List.cons 5 List.nil))`는 {anchorTerm mapOption}`some "[5]"`로 평가된다.
 * {anchorTerm mapListList}`Functor.map List.reverse [[1, 2, 3], [4, 5, 6]]`는 {anchorTerm mapListList}`[[3, 2, 1], [6, 5, 4]]`로 평가된다.

{anchorName mapList}`Functor.map`은 이 흔한 연산에 비해 이름이 조금 길기 때문에, Lean은 함수 매핑을 위한 중위 연산자(infix operator) {lit}`<$>`도 제공한다.
앞선 예들은 다음처럼 다시 쓸 수 있다.
 * {anchorTerm mapInfixList}`(· + 5) <$> [1, 2, 3]`는 {anchorTerm mapInfixList}`[6, 7, 8]`로 평가된다.
 * {anchorTerm mapInfixOption}`toString <$> (some (List.cons 5 List.nil))`는 {anchorTerm mapInfixOption}`some "[5]"`로 평가된다.
 * {anchorTerm mapInfixListList}`List.reverse <$> [[1, 2, 3], [4, 5, 6]]`는 {anchorTerm mapInfixListList}`[[3, 2, 1], [6, 5, 4]]`로 평가된다.

{anchorTerm FunctorNonEmptyList}`NonEmptyList`에 대한 {anchorTerm FunctorNonEmptyList}`Functor` 인스턴스는 {anchorName FunctorNonEmptyList}`map` 함수를 지정하면 된다.

```anchor FunctorNonEmptyList
instance : Functor NonEmptyList where
  map f xs := { head := f xs.head, tail := f <$> xs.tail }
```
여기서 {anchorTerm FunctorNonEmptyList}`map`은 꼬리(tail)에 함수를 매핑하기 위해 {moduleName}`List`의 {anchorTerm FunctorNonEmptyList}`Functor` 인스턴스를 사용한다.
이 인스턴스가 {anchorTerm FunctorNonEmptyListA}`NonEmptyList α`가 아니라 {anchorTerm FunctorNonEmptyList}`NonEmptyList`에 대해 정의되는 이유는, 타입 인수 {anchorTerm FunctorNonEmptyListA}`α`가 타입 클래스 해결(resolution)에 아무 역할도 하지 않기 때문이다.
{anchorTerm FunctorNonEmptyList}`NonEmptyList`에는 _원소 타입이 무엇이든_ 함수를 매핑할 수 있어야 한다.
만약 {anchorTerm FunctorNonEmptyListA}`α`를 클래스의 매개변수로 두면 {anchorTerm FunctorNonEmptyList}`Functor`를 {anchorTerm FunctorNonEmptyListA}`NonEmptyList Nat`에만 동작하게 만드는 식도 가능해지겠지만, 함자라는 개념의 일부는 {anchorName FunctorNonEmptyList}`map`이 모든 원소 타입에 대해 동작해야 한다는 점이다.

:::paragraph
다음은 {anchorTerm FunctorPPoint}`PPoint`에 대한 {anchorTerm FunctorPPoint}`Functor` 인스턴스다.

```anchor FunctorPPoint
instance : Functor PPoint where
  map f p := { x := f p.x, y := f p.y }
```
이 경우 {anchorName FunctorPPoint}`f`는 {anchorName FunctorPPoint}`x`와 {anchorName FunctorPPoint}`y` 모두에 적용되었다.
:::

함자가 담고 있는 타입 자체가 또 다른 함자라 하더라도, 함수를 매핑하면 한 층(layer)만 내려간다.
즉, {anchorTerm NEPP}`NonEmptyList (PPoint Nat)`에 {anchorName FunctorPPoint}`map`을 사용할 때 매핑되는 함수는 {moduleName}`Nat`가 아니라 {anchorTerm NEPP}`PPoint Nat`를 인수로 받아야 한다.

{anchorName FunctorLaws}`Functor` 클래스의 정의에는 아직 다루지 않은 언어 기능(language feature)이 하나 더 등장하는데, 바로 기본 메서드 정의(default method definition)다.
보통 클래스는 함께 묶는 것이 자연스러운 최소한의 오버로드 연산 집합을 지정하고, 그 위에 인스턴스 암시 인수(instance implicit argument)를 받는 다형 함수를 쌓아 더 큰 기능 라이브러리(feature library)를 제공한다.
예를 들어 함수 {anchorName concat}`concat`은 원소가 이어 붙일 수 있는(appendable) 비어 있지 않은 리스트라면 어떤 것이든 이어 붙일 수 있다.

```anchor concat
def concat [Append α] (xs : NonEmptyList α) : α :=
  let rec catList (start : α) : List α → α
    | [] => start
    | (z :: zs) => catList (start ++ z) zs
  catList xs.head xs.tail
```
하지만 어떤 클래스에서는 자료형(datatype)의 내부 구조를 알 때 훨씬 더 효율적으로 구현할 수 있는 연산도 있다.

이런 경우 기본 메서드 정의를 제공할 수 있다.
기본 메서드 정의는 다른 메서드들을 이용해 한 메서드의 기본 구현(default implementation)을 제공한다.
그러나 인스턴스 구현자는 더 효율적인 버전이 있다면 이 기본 구현을 재정의(override)할 수 있다.
기본 메서드 정의는 {kw}`class` 정의 안에 {lit}`:=`를 포함한다.

{anchorName FunctorDef}`Functor`의 경우, 어떤 타입들은 매핑되는 함수가 자기 인수(argument)를 무시할 때 {anchorName FunctorDef}`map`을 더 효율적으로 구현할 수 있다.
인수를 무시하는 함수는 언제나 같은 값을 반환하므로 _상수 함수(constant function)_ 라고 부른다.
기본 구현을 포함한 {anchorName FunctorDef}`Functor`의 정의는 다음과 같다.

```anchor FunctorDef
class Functor (f : Type → Type) where
  map : {α β : Type} → (α → β) → f α → f β

  mapConst {α β : Type} (x : α) (coll : f β) : f α :=
    map (fun _ => x) coll
```
{moduleName}`BEq`를 존중하지 않는 {anchorName HashableSpec}`Hashable` 인스턴스가 버그(buggy)인 것처럼, 데이터를 매핑하면서 그 데이터를 이동시키는 {moduleName}`Functor` 인스턴스 역시 버그가 있다.
예를 들어 {moduleName}`List`에 대한 잘못된 {moduleName}`Functor` 인스턴스는 인수를 버리고 항상 빈 리스트를 반환하거나, 리스트를 뒤집을 수도 있다.
{moduleName}`PPoint`에 대한 나쁜 {moduleName}`Functor` 인스턴스는 {anchorTerm FunctorPPointBad}`f x`를 {anchorName FunctorPPointBad}`x`, {anchorName FunctorPPointBad}`y` 두 필드 모두에 넣거나, 두 값을 서로 바꿔 넣을 수도 있다.
구체적으로 {anchorName FunctorDef}`Functor` 인스턴스는 다음 두 규칙을 따라야 한다.
 1. 항등 함수(identity function)를 매핑하면 원래 인수가 나와야 한다.
 2. 합성된 두 함수를 매핑하는 효과는 각 함수를 차례대로 매핑한 것과 같아야 한다.

좀 더 형식적으로 말하면, 첫 번째 규칙은 {anchorTerm FunctorLaws}`id <$> x`가 {anchorTerm FunctorLaws}`x`와 같아야 한다는 뜻이다.
두 번째 규칙은 {anchorTerm FunctorLaws}`map (fun y => f (g y)) x`가 {anchorTerm FunctorLaws}`map f (map g x)`와 같아야 한다는 뜻이다.
합성 {anchorTerm compDef}`f ∘ g`는 {anchorTerm compDef}`fun y => f (g y)`라고도 쓸 수 있다.
이 규칙들은 {anchorName FunctorDef}`map` 구현이 데이터를 여기저기 옮기거나 일부를 지워 버리는 일을 막아 준다.

# 마주칠 수 있는 메시지(Messages You May Meet)
%%%
tag := "standard-classes-messages"
%%%

Lean은 모든 클래스에 대해 인스턴스를 자동 유도할 수 있는 것은 아니다.
예를 들어 다음 코드
```anchor derivingNotFound
deriving instance ToString for NonEmptyList
```
는 다음 오류를 낸다.
```anchorError derivingNotFound
클래스 `ToString`에 대해 구현된 deriving 핸들러(handler)가 없습니다
```
{anchorTerm derivingNotFound}`deriving instance`를 호출하면 Lean은 타입 클래스 인스턴스를 생성하는 코드 생성기(code generator)의 내부 표(internal table)를 조회한다.
적절한 생성기가 있으면, 제공된 타입에 대해 그것을 실행해 인스턴스를 만든다.
하지만 이 메시지는 {anchorName derivingNotFound}`ToString`에 대해서는 그런 코드 생성기가 없다는 뜻이다.

# 연습문제(Exercises)
%%%
tag := "standard-classes-exercises"
%%%

 * {anchorTerm moreOps}`HAppend (List α) (NonEmptyList α) (NonEmptyList α)` 인스턴스를 작성하고 시험해 보라.
 * 이진 트리(binary tree) 데이터형에 대한 {anchorTerm FunctorLaws}`Functor` 인스턴스를 구현하라.
