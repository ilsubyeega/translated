import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.DependentTypes.DB"

#doc (Manual) "작업 예제: 타입이 지정된 질의(typed queries)" =>
%%%
tag := "typed-queries"
%%%

색인된 패밀리(indexed family)는 다른 언어를 닮은 API를 만들 때 매우 유용하다.
예를 들어 잘못된 HTML을 생성하지 못하게 하는 HTML 생성자(constructor) 라이브러리를 작성하거나, 설정 파일 형식(configuration file format)의 구체적 규칙을 부호화(encode)하거나, 복잡한 비즈니스 제약(business constraint)을 모델링(model)하는 데 사용할 수 있다.
이 절에서는 색인된 패밀리를 사용하여 관계 대수(relational algebra)의 일부를 Lean에 부호화하는 방법을 설명한다.
이는 더 강력한 데이터베이스 질의 언어(database query language)를 만드는 데 쓸 수 있는 기법을 좀 더 단순한 형태로 보여 주기 위한 예제다.

이 부분집합은 필드 이름(field name)의 서로소성(disjointness) 같은 요구사항을 타입 시스템(type system)으로 강제하고, 질의가 반환하는 값의 타입에 스키마(schema)를 반영하기 위해 타입 수준 계산(type-level computation)을 사용한다.
하지만 이것은 현실적인 시스템은 아니다.
데이터베이스는 연결 리스트(linked list)의 연결 리스트로 표현되고, 타입 시스템은 SQL의 것보다 훨씬 단순하며, 관계 대수의 연산자(operator)도 SQL의 연산자와 실제로 잘 맞지 않는다.
그럼에도 유용한 원리와 기법을 보여 주기에는 충분히 큰 예제다.

# 데이터의 유니버스
%%%
tag := "typed-query-data-universe"
%%%

이 관계 대수에서 열(column)에 담길 수 있는 기본 데이터(base data)는 타입 {anchorName DBType}`Int`, {anchorName DBType}`String`, {anchorName DBType}`Bool`을 가질 수 있으며, 이는 유니버스 {anchorName DBType}`DBType`로 기술된다.

```anchor DBType
inductive DBType where
  | int | string | bool

abbrev DBType.asType : DBType → Type
  | .int => Int
  | .string => String
  | .bool => Bool
```

{anchorName DBType}`DBType.asType`을 사용하면 이 코드들을 실제 타입으로 쓸 수 있다.
예를 들면 다음과 같다.
```anchor mountHoodEval
#eval ("Mount Hood" : DBType.string.asType)
```
```anchorInfo mountHoodEval
"Mount Hood"
```

세 가지 데이터베이스 타입 중 어느 것으로 기술된 값이든 동등성(equality) 비교는 가능하다.
하지만 이를 Lean에 설명하려면 약간의 작업이 필요하다.
그냥 {anchorName BEqDBType}`BEq`를 직접 쓰면 실패한다.
```anchor dbEqNoSplit
def DBType.beq (t : DBType) (x y : t.asType) : Bool :=
  x == y
```
```anchorError dbEqNoSplit
합성(synthesize)에 실패했습니다
  BEq t.asType

힌트(Hint): `set_option diagnostics true` 명령을 사용하면 추가 진단 정보(additional diagnostic information)를 볼 수 있을 수 있습니다.
```
중첩 쌍(nested pair) 유니버스의 경우와 마찬가지로, 타입 클래스 검색(type class search)은 {anchorName dbEqNoSplit}`t`의 값을 가능한 모든 경우에 대해 자동으로 검사하지 않는다.
해결책은 패턴 매칭을 사용해 {anchorTerm dbEq}`x`와 {anchorName dbEq}`y`의 타입을 정제(refine)하는 것이다.

```anchor dbEq
def DBType.beq (t : DBType) (x y : t.asType) : Bool :=
  match t with
  | .int => x == y
  | .string => x == y
  | .bool => x == y
```
이 버전에서는 세 경우 각각에서 {anchorName dbEq}`x`와 {anchorName dbEq}`y`의 타입이 {anchorName DBType}`Int`, {anchorName DBType}`String`, {anchorName DBType}`Bool`이 되며, 이 타입들은 모두 {anchorName BEqDBType}`BEq` 인스턴스(instance)를 가진다.
{anchorName dbEq}`DBType.beq`의 정의를 사용하면 {anchorName DBType}`DBType`가 코드화하는 타입들에 대한 {anchorName BEqDBType}`BEq` 인스턴스를 정의할 수 있다.

```anchor BEqDBType
instance {t : DBType} : BEq t.asType where
  beq := t.beq
```
이는 코드들 자체에 대한 인스턴스와는 다르다.

```anchor BEqDBTypeCodes
instance : BEq DBType where
  beq
    | .int, .int => true
    | .string, .string => true
    | .bool, .bool => true
    | _, _ => false
```
전자의 인스턴스는 코드가 기술하는 타입에서 꺼낸 값들의 비교를 가능하게 하고, 후자의 인스턴스는 코드 자체의 비교를 가능하게 한다.

{anchorName ReprAsType}`Repr` 인스턴스도 같은 기법으로 작성할 수 있다.
{anchorName ReprAsType}`Repr` 클래스의 메서드(method)는 {anchorName ReprAsType}`reprPrec`라고 불리는데, 이는 값을 표시(display)할 때 연산자 우선순위(operator precedence) 같은 것을 고려하도록 설계되었기 때문이다.
의존적 패턴 매칭을 통해 타입을 정제하면 {anchorName ReprAsType}`Int`, {anchorName ReprAsType}`String`, {anchorName ReprAsType}`Bool`에 대한 {anchorName ReprAsType}`Repr` 인스턴스의 {anchorName ReprAsType}`reprPrec` 메서드를 사용할 수 있다.

```anchor ReprAsType
instance {t : DBType} : Repr t.asType where
  reprPrec :=
    match t with
    | .int => reprPrec
    | .string => reprPrec
    | .bool => reprPrec
```

# 스키마와 테이블
%%%
tag := "schemas"
%%%

스키마(schema)는 데이터베이스의 각 열 이름(name)과 타입(type)을 기술한다.

```anchor Schema
structure Column where
  name : String
  contains : DBType

abbrev Schema := List Column
```
사실 스키마는 테이블의 행(row)을 기술하는 유니버스로 볼 수 있다.
빈 스키마는 단위 타입(unit type)을 기술하고, 단일 열만 있는 스키마는 그 값 자체를 기술하며, 두 개 이상의 열을 가진 스키마는 튜플(tuple)로 표현된다.

```anchor Row
abbrev Row : Schema → Type
  | [] => Unit
  | [col] => col.contains.asType
  | col1 :: col2 :: cols => col1.contains.asType × Row (col2::cols)
```
{ref "prod"}[곱 타입(product type)에 관한 첫 절]에서 설명했듯이, Lean의 곱 타입과 튜플은 오른쪽 결합(right-associative)이다.
즉 중첩된 쌍은 평평한 튜플과 동등하다.

테이블(table)은 같은 스키마를 공유하는 행들의 리스트다.

```anchor Table
abbrev Table (s : Schema) := List (Row s)
```
예를 들어 산봉우리 방문 일지(diary of visits)는 스키마 {anchorName peak}`peak`로 표현할 수 있다.

```anchor peak
abbrev peak : Schema := [
  ⟨"name", .string⟩,
  ⟨"location", .string⟩,
  ⟨"elevation", .int⟩,
  ⟨"lastVisited", .int⟩
]
```
이 책의 저자가 방문한 산봉우리 일부는 보통의 튜플 리스트로 나타난다.

```anchor mountainDiary
def mountainDiary : Table peak := [
  ("Mount Nebo",       "USA",     3637, 2013),
  ("Moscow Mountain",  "USA",     1519, 2015),
  ("Himmelbjerget",    "Denmark",  147, 2004),
  ("Mount St. Helens", "USA",     2549, 2010)
]
```
다른 예로는 폭포와 그 방문 일지가 있다.

```anchor waterfall
abbrev waterfall : Schema := [
  ⟨"name", .string⟩,
  ⟨"location", .string⟩,
  ⟨"lastVisited", .int⟩
]
```

```anchor waterfallDiary
def waterfallDiary : Table waterfall := [
  ("Multnomah Falls", "USA", 2018),
  ("Shoshone Falls",  "USA", 2014)
]
```

## 재귀와 유니버스, 다시 보기
%%%
tag := "recursion-universes-revisited"
%%%

행을 튜플로 편리하게 구조화(structure)하는 데에는 대가가 따른다.
{anchorName Row}`Row`가 두 가지 기저 경우(base case)를 따로 취급한다는 사실 때문에, {anchorName Row}`Row`를 타입 안에서 사용하고 코드(즉 스키마) 위로 재귀적으로 정의되는 함수들 역시 같은 구분을 해야 한다.
이 점이 문제가 되는 한 예는, 스키마에 대한 재귀를 사용해 두 행의 동등성 검사를 정의하려는 경우다.
다음 예시는 Lean의 타입 검사기를 통과하지 못한다.
```anchor RowBEqRecursion
def Row.bEq (r1 r2 : Row s) : Bool :=
  match s with
  | [] => true
  | col::cols =>
    match r1, r2 with
    | (v1, r1'), (v2, r2') =>
      v1 == v2 && bEq r1' r2'
```
```anchorError RowBEqRecursion
타입 불일치(Type mismatch)
  (v1, r1')
다음 타입을 가집니다
  ?m.10 × ?m.11
하지만 기대되는 타입은 다음과 같습니다
  Row (col :: cols)
```
문제는 패턴 {anchorTerm RowBEqRecursion}`col :: cols`가 행의 타입을 충분히 정제하지 못한다는 데 있다.
Lean은 아직 {anchorName Row}`Row`의 정의에서 단일 원소 패턴 {anchorTerm Row}`[col]`이 맞았는지, 아니면 {anchorTerm Row}`col1 :: col2 :: cols` 패턴이 맞았는지 알 수 없기 때문이다.
그래서 {anchorName Row}`Row` 호출이 쌍 타입(pair type)까지 계산되지 않는다.
해결책은 {anchorName RowBEq}`Row.bEq`의 정의에서도 {anchorName Row}`Row`의 구조를 그대로 반영하는 것이다.

```anchor RowBEq
def Row.bEq (r1 r2 : Row s) : Bool :=
  match s with
  | [] => true
  | [_] => r1 == r2
  | _::_::_ =>
    match r1, r2 with
    | (v1, r1'), (v2, r2') =>
      v1 == v2 && bEq r1' r2'

instance : BEq (Row s) where
  beq := Row.bEq
```

다른 맥락과 달리, 타입 안에 나타나는 함수는 입력/출력 동작만으로는 생각할 수 없다.
이 타입을 사용하는 프로그램은, 그 구조가 타입의 패턴 매칭과 재귀 동작에 맞도록, 타입 수준 함수(type-level function)가 사용하는 알고리즘을 그대로 따라야 하는 경우가 생긴다.
의존 타입으로 프로그래밍하는 기술의 큰 부분은 올바른 계산 동작(computational behavior)을 가진 적절한 타입 수준 함수를 고르는 데 있다.

## 열 포인터
%%%
tag := "column-pointers"
%%%

어떤 질의(query)는 특정 열이 스키마 안에 있을 때만 의미가 있다.
예를 들어 고도가 1000미터보다 큰 산을 반환하는 질의는, 정수(integer)를 담는 {anchorTerm peak}`"elevation"` 열이 있는 스키마에서만 의미가 있다.
열이 스키마에 포함되어 있음을 나타내는 한 방법은 그 열을 직접 가리키는 포인터(pointer)를 제공하는 것이며, 이 포인터를 색인된 패밀리로 정의하면 잘못된 포인터를 배제할 수 있다.

한 열이 스키마에 존재하는 방식은 두 가지다.
스키마의 맨 앞에 있거나, 아니면 더 뒤에 있거나.
그리고 어떤 열이 스키마 뒤쪽에 있다면, 결국 그 열은 스키마의 어떤 꼬리(tail)의 맨 앞에 있게 된다.

색인된 패밀리 {anchorName HasCol}`HasCol`은 이 명세(specification)를 Lean 코드로 옮긴 것이다.

```anchor HasCol
inductive HasCol : Schema → String → DBType → Type where
  | here : HasCol (⟨name, t⟩ :: _) name t
  | there : HasCol s name t → HasCol (_ :: s) name t
```
이 패밀리의 세 인수는 스키마, 열 이름, 열 타입이다.
셋 다 인덱스지만, 인수 순서를 바꿔 스키마를 열 이름과 타입 뒤에 두면 이름과 타입은 매개변수(parameter)로 만들 수 있다.
생성자 {anchorName HasCol}`here`는 스키마가 열 {anchorTerm HasCol}`⟨name, t⟩`로 시작할 때 사용할 수 있다.
즉 이는 원하는 이름과 타입을 가진 열이 첫 번째 열일 때만 사용할 수 있는 첫 열에 대한 포인터다.
생성자 {anchorName HasCol}`there`는 더 작은 스키마를 가리키는 포인터를, 열 하나가 더 붙은 스키마를 가리키는 포인터로 바꾼다.

{anchorName peak}`peak`에서 {anchorTerm peak}`"elevation"`은 세 번째 열이므로, {anchorName HasCol}`there`를 두 번 사용해 앞의 두 열을 지나가면 그다음에는 첫 번째 열이 된다.
즉 타입 {anchorTerm peakElevationInt}`HasCol peak "elevation" .int`를 만족하려면 식(expression) {anchorTerm peakElevationInt}`.there (.there .here)`를 쓰면 된다.
{anchorName HasCol}`HasCol`을 이해하는 한 가지 방법은, 이것을 장식된(decorated) {anchorName Naturals}`Nat`의 일종으로 보는 것이다.
{anchorName Naturals}`zero`는 {anchorName HasCol}`here`에 대응하고, {anchorName Naturals}`succ`는 {anchorName HasCol}`there`에 대응한다.
추가된 타입 정보 덕분에 off-by-one 오류는 불가능하다.

스키마의 특정 열을 가리키는 포인터는 행에서 그 열의 값을 꺼내는 데 사용할 수 있다.

```anchor Rowget
def Row.get (row : Row s) (col : HasCol s n t) : t.asType :=
  match s, col, row with
  | [_], .here, v => v
  | _::_::_, .here, (v, _) => v
  | _::_::_, .there next, (_, r) => get r next
```
첫 단계는 스키마에 대해 패턴 매칭하는 것인데, 이것이 행이 튜플인지 단일 값인지 결정하기 때문이다.
빈 스키마에 대한 경우는 필요 없다.
{anchorName HasCol}`HasCol` 값이 존재한다면, 그 두 생성자 모두 비어 있지 않은 스키마를 전제하기 때문이다.
스키마가 열 하나만 가진다면 포인터는 반드시 그 열을 가리켜야 하므로 {anchorName HasCol}`HasCol`의 생성자 {anchorName HasCol}`here`만 매칭하면 된다.
스키마가 둘 이상의 열을 가지면 {anchorName HasCol}`here` 경우가 필요하며, 이때 값은 행의 첫 번째 값이다.
또한 {anchorName HasCol}`there` 경우도 필요하며, 이때는 재귀 호출을 사용한다.
{anchorName HasCol}`HasCol` 타입이 그 열이 행 안에 실제로 존재함을 보장하므로, {anchorName Rowget}`Row.get`은 {anchorName nullable}`Option`을 반환할 필요가 없다.

{anchorName HasCol}`HasCol`은 두 가지 역할을 한다.
 1. 특정 이름과 타입을 가진 열이 스키마에 존재한다는 _증거(evidence)_ 역할을 한다.

 2. 그 열과 연관된 값을 행에서 찾는 데 사용할 수 있는 _데이터(data)_ 역할을 한다.

첫 번째 역할인 증거는 명제(proposition)가 사용되는 방식과 비슷하다.
색인된 패밀리 {anchorName HasCol}`HasCol`의 정의는 주어진 열이 존재한다는 증거가 무엇인지에 대한 명세로 읽을 수 있다.
하지만 명제와 달리, {anchorName HasCol}`HasCol`의 어떤 생성자가 사용되었는지가 중요하다.
두 번째 역할에서는 생성자를 {anchorName Naturals}`Nat`처럼 사용해 자료 구조 안의 데이터를 찾아간다.
색인된 패밀리로 프로그래밍할 때는 이 두 관점을 능숙하게 오갈 수 있어야 하는 경우가 많다.

## 부분 스키마
%%%
tag := "subschemas"
%%%

관계 대수의 중요한 연산 하나는 테이블이나 행을 더 작은 스키마로 _사영(project)_ 하는 것이다.
더 작은 스키마에 없는 모든 열은 잊힌다.
사영이 의미를 가지려면 작은 스키마는 큰 스키마의 부분 스키마(subschema)여야 한다.
즉 작은 스키마의 모든 열이 큰 스키마 안에 존재해야 한다.
{anchorName HasCol}`HasCol`이 실패할 수 없는 단일 열 조회(single-column lookup)를 가능하게 했던 것처럼, 부분 스키마 관계(subschema relation)를 색인된 패밀리로 표현하면 실패할 수 없는 사영 함수를 작성할 수 있다.

하나의 스키마가 다른 스키마의 부분 스키마가 되는 방식은 색인된 패밀리로 정의할 수 있다.
기본 아이디어는 이렇다.
작은 스키마의 모든 열이 큰 스키마에 나타난다면, 작은 스키마는 큰 스키마의 부분 스키마다.
작은 스키마가 비어 있다면, 그것은 확실히 큰 스키마의 부분 스키마이며, 이는 생성자 {anchorName Subschema}`nil`로 표현된다.
작은 스키마에 어떤 열이 있다면, 그 열이 큰 스키마에 있어야 하고, 부분 스키마의 나머지 열들도 역시 큰 스키마의 부분 스키마여야 한다.
이는 생성자 {anchorName Subschema}`cons`로 표현된다.

```anchor Subschema
inductive Subschema : Schema → Schema → Type where
  | nil : Subschema [] bigger
  | cons :
      HasCol bigger n t →
      Subschema smaller bigger →
      Subschema (⟨n, t⟩ :: smaller) bigger
```
즉 {anchorName Subschema}`Subschema`는 작은 스키마의 각 열에 대해, 그 열이 큰 스키마의 어디에 있는지를 가리키는 {anchorName HasCol}`HasCol`을 하나씩 대응시킨다.

스키마 {anchorName travelDiary}`travelDiary`는 {anchorName peak}`peak`와 {anchorName waterfall}`waterfall`에 공통으로 있는 필드(field)를 나타낸다.

```anchor travelDiary
abbrev travelDiary : Schema :=
  [⟨"name", .string⟩, ⟨"location", .string⟩, ⟨"lastVisited", .int⟩]
```
다음 예시가 보여 주듯, 이것은 분명히 {anchorName peak}`peak`의 부분 스키마다.

```anchor peakDiarySub
example : Subschema travelDiary peak :=
  .cons .here
    (.cons (.there .here)
      (.cons (.there (.there (.there .here))) .nil))
```
하지만 이런 코드는 읽기 어렵고 유지보수(maintain)도 어렵다.
이를 개선하는 한 가지 방법은 Lean에게 {anchorName Subschema}`Subschema`와 {anchorName HasCol}`HasCol` 생성자를 자동으로 작성하게 하는 것이다.
이는 {ref "props-proofs-indexing"}[명제와 증명에 관한 막간(interlude)]에서 소개된 전술(tactic) 기능을 사용해 할 수 있다.
그 막간에서는 여러 명제의 증거를 제공하기 위해 {kw}`by decide`와 {kw}`by simp`를 사용했다.

이 맥락에서는 두 전술이 유용하다.
 * {kw}`constructor` 전술은 데이터형의 생성자를 사용해 문제를 풀라고 Lean에게 지시한다.
 * {kw}`repeat` 전술은 전술 하나를 실패하거나 증명이 끝날 때까지 계속 반복하라고 Lean에게 지시한다.

다음 예시에서 {kw}`by constructor`는 {anchorName peakDiarySub}`.nil`을 그냥 쓰는 것과 같은 효과를 낸다.

```anchor emptySub
example : Subschema [] peak := by constructor
```
하지만 같은 전술을 조금 더 복잡한 타입에 적용하면 실패한다.
```anchor notDone
example : Subschema [⟨"location", .string⟩] peak := by constructor
```
```anchorError notDone
해결되지 않은 목표(unsolved goals)
case a
⊢ HasCol peak "location" DBType.string

case a
⊢ Subschema [] peak
```
{lit}`unsolved goals`로 시작하는 오류는, 전술이 만들어야 할 식을 끝까지 다 구성하지 못했음을 뜻한다.
Lean의 전술 언어(tactic language)에서 _목표(goal)_ 란 전술이 뒤에서 적절한 식을 구성하여 충족시켜야 하는 타입이다.
이 경우 {kw}`constructor`는 {anchorName SubschemaNames}`Subschema.cons`를 적용하게 만들었고, 두 목표는 {anchorName Subschema}`cons`가 기대하는 두 인수를 나타낸다.
{kw}`constructor`를 한 번 더 쓰면 첫 번째 목표({anchorTerm SubschemaNames}`HasCol peak "location" DBType.string`)는 {anchorName SubschemaNames}`HasCol.there`로 처리된다.
{anchorName peak}`peak`의 첫 번째 열이 {anchorTerm SubschemaNames}`"location"`이 아니기 때문이다.
```anchor notDone2
example : Subschema [⟨"location", .string⟩] peak := by
  constructor
  constructor
```
```anchorError notDone2
해결되지 않은 목표(unsolved goals)
case a.a
⊢ HasCol
  [{ name := "location", contains := DBType.string }, { name := "elevation", contains := DBType.int },
    { name := "lastVisited", contains := DBType.int }]
  "location" DBType.string

case a
⊢ Subschema [] peak
```
하지만 {kw}`constructor`를 세 번째로 추가하면 첫 번째 목표는 해결된다. 이번에는 {anchorName SubschemaNames}`HasCol.here`를 적용할 수 있기 때문이다.
```anchor notDone3
example : Subschema [⟨"location", .string⟩] peak := by
  constructor
  constructor
  constructor
```
```anchorError notDone3
해결되지 않은 목표(unsolved goals)
case a
⊢ Subschema [] peak
```
네 번째 {kw}`constructor`는 {anchorTerm SubschemaNames}`Subschema peak []` 목표를 해결한다.

```anchor notDone4
example : Subschema [⟨"location", .string⟩] peak := by
  constructor
  constructor
  constructor
  constructor
```
실제로 전술 없이 쓴 버전은 생성자 네 개를 가진다.

```anchor notDone5
example : Subschema [⟨"location", .string⟩] peak :=
  .cons (.there .here) .nil
```

{kw}`constructor`를 몇 번 써야 하는지 실험으로 찾아내는 대신, {kw}`repeat` 전술을 사용해 Lean에게 {kw}`constructor`가 계속 진전을 이루는 한 그저 계속 시도하라고 할 수 있다.

```anchor notDone6
example : Subschema [⟨"location", .string⟩] peak := by repeat constructor
```
이 더 유연한 버전은 더 흥미로운 {anchorName Subschema}`Subschema` 문제에도 잘 동작한다.

```anchor subschemata
example : Subschema travelDiary peak := by repeat constructor

example : Subschema travelDiary waterfall := by repeat constructor
```

무턱대고 생성자를 시도하다가 맞는 것이 나올 때까지 반복하는 방식은 {anchorName Naturals}`Nat`이나 {anchorTerm misc}`List Bool` 같은 타입에는 별로 쓸모가 없다.
어떤 식이 {anchorName Naturals}`Nat` 타입을 가진다고 해서 그것이 _올바른_ {anchorName Naturals}`Nat`인 것은 아니기 때문이다.
하지만 {anchorName HasCol}`HasCol`과 {anchorName Subschema}`Subschema` 같은 타입은 인덱스에 의해 충분히 강하게 제약되므로, 적용 가능한 생성자가 언제나 하나뿐이다.
즉 프로그램 자체의 내용은 상대적으로 덜 흥미롭고, 컴퓨터가 올바른 것을 고를 수 있다.

어떤 스키마가 다른 스키마의 부분 스키마라면, 열 하나가 더 추가된 더 큰 스키마의 부분 스키마이기도 하다.
이 사실은 함수 정의(function definition)로 포착할 수 있다.
{anchorName SubschemaAdd}`Subschema.addColumn`은 {anchorName SubschemaAdd}`smaller`가 {anchorName SubschemaAdd}`bigger`의 부분 스키마라는 증거를 받아, {anchorName SubschemaAdd}`smaller`가 {anchorTerm SubschemaAdd}`c :: bigger`, 즉 열 하나가 더 붙은 {anchorName SubschemaAdd}`bigger`의 부분 스키마라는 증거를 돌려준다.

```anchor SubschemaAdd
def Subschema.addColumn :
    Subschema smaller bigger →
    Subschema smaller (c :: bigger)
  | .nil  => .nil
  | .cons col sub' => .cons (.there col) sub'.addColumn
```
부분 스키마는 작은 스키마의 각 열을 큰 스키마 어디에서 찾을 수 있는지 기술한다.
{anchorName SubschemaAdd}`Subschema.addColumn`은 이 기술을 원래의 큰 스키마에서 확장된 큰 스키마로 옮겨야 한다.
{anchorName Subschema}`nil` 경우에는 작은 스키마가 {lit}`[]`이며, {anchorName Subschema}`nil`은 또한 {lit}`[]`이 {anchorTerm SubschemaAdd}`c :: bigger`의 부분 스키마라는 증거이기도 하다.
{anchorName Subschema}`cons` 경우에는 {anchorName SubschemaAdd}`smaller`의 열 하나를 {anchorName SubschemaAdd}`bigger` 안에 배치하는 방법을 설명하고 있으므로, 새 열 {anchorName SubschemaAdd}`c`를 감안해 그 배치를 {anchorName HasCol}`there`로 조정해야 하고, 나머지 열들은 재귀 호출로 조정한다.

{anchorName Subschema}`Subschema`를 바라보는 또 다른 방법은, 이것이 두 스키마 사이의 _관계(relation)_ 를 정의한다는 것이다.
타입이 {anchorTerm misc}`Subschema smaller bigger`인 식이 존재한다는 것은, 쌍 {anchorTerm misc}`(smaller, bigger)`가 그 관계에 속한다는 뜻이다.
이 관계는 반사적(reflexive)이다. 즉 모든 스키마는 자기 자신의 부분 스키마다.

```anchor SubschemaSame
def Subschema.reflexive : (s : Schema) → Subschema s s
  | [] => .nil
  | _ :: cs => .cons .here (reflexive cs).addColumn
```

## 행 사영하기
%%%
tag := "projecting-rows"
%%%

{anchorName RowProj}`s'`가 {anchorName RowProj}`s`의 부분 스키마라는 증거가 주어지면, {anchorName RowProj}`s`의 행을 {anchorName RowProj}`s'`의 행으로 사영할 수 있다.
이는 {anchorName RowProj}`s'`가 {anchorName RowProj}`s`의 부분 스키마라는 증거를 사용해 수행되는데, 그 증거는 {anchorName RowProj}`s'`의 각 열이 {anchorName RowProj}`s`의 어디에 있는지 설명해 준다.
새로운 {anchorName RowProj}`s'` 행은, 옛 행의 적절한 위치에서 값을 꺼내어 한 열씩 쌓아 올려 만들어진다.

이 사영을 수행하는 함수 {anchorName RowProj}`Row.project`는 {anchorName RowProj}`Row` 자체의 경우에 맞춘 세 가지 경우를 가진다.
그리고 {anchorName RowProj}`Subschema` 인수 안의 각 {anchorName HasCol}`HasCol`과 함께 {anchorName Rowget}`Row.get`을 사용해 사영된 행을 구성한다.

```anchor RowProj
def Row.project (row : Row s) : (s' : Schema) → Subschema s' s → Row s'
  | [], .nil => ()
  | [_], .cons c .nil => row.get c
  | _::_::_, .cons c cs => (row.get c, row.project _ cs)
```

# 조건과 선택
%%%
tag := "conditions-and-selection"
%%%

사영은 테이블에서 원하지 않는 열을 제거하지만, 질의는 원하지 않는 행도 제거할 수 있어야 한다.
이 연산을 _선택(selection)_ 이라고 한다.
선택은 어떤 행이 원하는 행인지 표현하는 수단에 의존한다.

이 예제 질의 언어에는 식(expression)이 있으며, 이는 SQL의 {lit}`WHERE` 절(clause)에 쓸 수 있는 것과 비슷하다.
식은 색인된 패밀리 {anchorName DBExpr}`DBExpr`로 표현된다.
식은 데이터베이스의 열을 참조할 수 있지만 서로 다른 부분 식(sub-expression)은 모두 같은 스키마를 가지므로, {anchorName DBExpr}`DBExpr`는 데이터베이스 스키마를 매개변수(parameter)로 받는다.
또한 각 식은 타입을 가지며, 이 타입은 달라질 수 있으므로 인덱스(index)가 된다.

```anchor DBExpr
inductive DBExpr (s : Schema) : DBType → Type where
  | col (n : String) (loc : HasCol s n t) : DBExpr s t
  | eq (e1 e2 : DBExpr s t) : DBExpr s .bool
  | lt (e1 e2 : DBExpr s .int) : DBExpr s .bool
  | and (e1 e2 : DBExpr s .bool) : DBExpr s .bool
  | const : t.asType → DBExpr s t
```
생성자 {anchorName DBExpr}`col`은 데이터베이스의 열 참조(column reference)를 나타낸다.
{anchorName DBExpr}`eq`는 두 식의 동등성을 비교하고, {anchorName DBExpr}`lt`는 한 식이 다른 식보다 작은지 검사하며, {anchorName DBExpr}`and`는 불리언 conjunction이고, {anchorName DBExpr}`const`는 어떤 타입의 상수(constant) 값이다.

예를 들어 {anchorName peak}`peak`에서 {lit}`elevation` 열이 1000보다 크고, 위치가 {anchorTerm mountainDiary}`"Denmark"`인지 검사하는 식은 다음과 같이 쓸 수 있다.

```anchor tallDk
def tallInDenmark : DBExpr peak .bool :=
  .and (.lt (.const 1000) (.col "elevation" (by repeat constructor)))
       (.eq (.col "location" (by repeat constructor)) (.const "Denmark"))
```
이는 다소 장황하다.
특히 열 참조에는 {anchorTerm tallDk}`by repeat constructor` 같은 상용구(boilerplate) 호출이 들어 있다.
Lean의 _매크로(macro)_ 기능은 이 상용구를 제거하여 식을 더 읽기 쉽게 만드는 데 도움을 준다.

```anchor cBang
macro "c!" n:term : term => `(DBExpr.col $n (by repeat constructor))
```
이 선언은 Lean에 {kw}`c!` 키워드를 추가하고, {kw}`c!` 뒤에 식이 오는 모든 경우를 대응하는 {anchorTerm cBang}`DBExpr.col` 구성으로 바꾸라고 지시한다.
여기서 {anchorName cBang}`term`은 명령(command), 전술, 그 밖의 언어 요소가 아니라 Lean 식(expression)을 뜻한다.
Lean 매크로는 C 전처리기(C preprocessor) 매크로와 조금 비슷하지만, 언어와 더 잘 통합되어 있으며 CPP의 함정 중 일부를 자동으로 피한다.
사실 이들은 Scheme이나 Racket의 매크로와 매우 가깝다.

이 매크로를 사용하면 식이 훨씬 읽기 쉬워진다.

```anchor tallDkBetter
def tallInDenmark : DBExpr peak .bool :=
  .and (.lt (.const 1000) (c! "elevation"))
       (.eq (c! "location") (.const "Denmark"))
```

주어진 행(row)에 대해 식의 값을 구하는 일은 열 참조를 꺼낼 때 {anchorName Rowget}`Row.get`을 사용하고, 그 밖의 모든 식에 대해서는 값에 대한 Lean의 연산에 일을 맡긴다.

```anchor DBExprEval
def DBExpr.evaluate (row : Row s) : DBExpr s t → t.asType
  | .col _ loc => row.get loc
  | .eq e1 e2  => evaluate row e1 == evaluate row e2
  | .lt e1 e2  => evaluate row e1 < evaluate row e2
  | .and e1 e2 => evaluate row e1 && evaluate row e2
  | .const v => v
```
코펜하겐 지역에서 가장 높은 언덕인 Valby Bakke에 대해 이 식을 평가하면, 해발 1km보다 훨씬 낮기 때문에 {anchorName misc}`false`가 나온다.
```anchor valbybakke
#eval tallInDenmark.evaluate ("Valby Bakke", "Denmark", 31, 2023)
```
```anchorInfo valbybakke
false
```
고도 1230m의 가상 산에 대해 평가하면 {anchorName misc}`true`가 나온다.
```anchor fakeDkBjerg
#eval tallInDenmark.evaluate ("Fictional mountain", "Denmark", 1230, 2023)
```
```anchorInfo fakeDkBjerg
true
```
미국 아이다호주(Idaho)의 가장 높은 봉우리에 대해 평가하면, 아이다호는 덴마크가 아니므로 {anchorName misc}`false`가 나온다.
```anchor borah
#eval tallInDenmark.evaluate ("Mount Borah", "USA", 3859, 1996)
```
```anchorInfo borah
false
```

# 질의
%%%
tag := "typed-query-language"
%%%

이 질의 언어는 관계 대수에 기반한다.
테이블 외에도 다음 연산자를 포함한다.
 1. 같은 스키마를 가진 두 식(expression)의 합집합(union)은 두 질의의 결과 행을 결합한다.
 2. 같은 스키마를 가진 두 식의 차집합(difference)은 첫 번째 결과의 행들 중 두 번째 결과에 있는 행을 제거한다.
 3. 어떤 기준에 따른 선택(selection)은 식에 따라 질의 결과를 필터링(filter)한다.
 4. 부분 스키마로의 사영(projection)은 질의 결과에서 열을 제거한다.
 5. 데카르트 곱(Cartesian product)은 한 질의의 모든 행과 다른 질의의 모든 행을 결합한다.
 6. 질의 결과에서 열 이름 바꾸기(renaming)는 그 스키마를 수정한다.
 7. 질의의 모든 열 이름에 접두사(prefix)를 붙인다.

마지막 연산자는 엄밀히 말해 꼭 필요하지는 않지만, 언어를 더 편리하게 만들어 준다.

다시 한 번, 질의는 색인된 패밀리로 표현된다.

```anchor Query
inductive Query : Schema → Type where
  | table : Table s → Query s
  | union : Query s → Query s → Query s
  | diff : Query s → Query s → Query s
  | select : Query s → DBExpr s .bool → Query s
  | project :
    Query s → (s' : Schema) →
    Subschema s' s →
    Query s'
  | product :
    Query s1 → Query s2 →
    disjoint (s1.map Column.name) (s2.map Column.name) →
    Query (s1 ++ s2)
  | renameColumn :
    Query s → (c : HasCol s n t) → (n' : String) →
    !((s.map Column.name).contains n') →
    Query (s.renameColumn c n')
  | prefixWith :
    (n : String) → Query s →
    Query (s.map fun c => {c with name := n ++ "." ++ c.name})
```
생성자 {anchorName Query}`select`는 선택에 사용되는 식이 불리언(Boolean)을 반환해야 한다고 요구한다.
생성자 {anchorName Query}`product`의 타입에는 {anchorName Query}`disjoint` 호출이 들어 있는데, 이는 두 스키마가 어떤 이름도 공유하지 않도록 보장한다.

```anchor disjoint
def disjoint [BEq α] (xs ys : List α) : Bool :=
  not (xs.any ys.contains || ys.any xs.contains)
```
타입이 기대되는 자리에서 {anchorName misc}`Bool` 타입의 식을 사용하면, {anchorName misc}`Bool`에서 {anchorTerm misc}`Prop`으로의 강제 형변환(coercion)이 일어난다.
결정 가능한 명제(decidable proposition)가 불리언으로 여겨질 수 있는 것처럼, 즉 그 명제의 증거(evidence)는 {anchorName misc}`true`로, 반박(refutation)은 {anchorName misc}`false`로 강제되는 것처럼, 불리언도 그 식이 {anchorName misc}`true`와 같다고 말하는 명제로 강제된다.
이 라이브러리의 모든 사용은 스키마가 미리 알려진 문맥에서 일어날 것으로 기대되므로, 이 명제는 {kw}`by simp`로 증명할 수 있다.
마찬가지로 생성자 {anchorName renameColumn}`renameColumn`은 새 이름이 스키마에 이미 존재하지 않는지도 검사한다.
그리고 {anchorName HasCol}`HasCol`이 가리키는 열의 이름을 바꾸기 위해 도우미 {anchorName renameColumn}`Schema.renameColumn`을 사용한다.

```anchor renameColumn
def Schema.renameColumn : (s : Schema) → HasCol s n t → String → Schema
  | c :: cs, .here, n' => {c with name := n'} :: cs
  | c :: cs, .there next, n' => c :: renameColumn cs next n'
```

# 질의 실행하기
%%%
tag := "executing-queries"
%%%

질의를 실행하려면 여러 도우미 함수(helper function)가 필요하다.
질의의 결과는 테이블이므로, 질의 언어의 각 연산에는 테이블에서 동작하는 대응 구현이 필요하다.

## 데카르트 곱
%%%
tag := "executing-cartesian-product"
%%%

두 테이블의 데카르트 곱을 구하는 일은 첫 번째 테이블의 각 행을 두 번째 테이블의 각 행에 이어 붙이는 것으로 수행된다.
먼저 {anchorName Row}`Row`의 구조 때문에, 행에 열 하나를 추가하려면 결과가 단일 값이 될지 튜플이 될지를 결정하기 위해 그 스키마에 대해 패턴 매칭해야 한다.
이것은 흔한 연산이므로, 이 패턴 매칭을 도우미 함수로 빼내는 것이 편리하다.

```anchor addVal
def addVal (v : c.contains.asType) (row : Row s) : Row (c :: s) :=
  match s, row with
  | [], () => v
  | c' :: cs, v' => (v, v')
```
두 행을 이어 붙이는 일은 첫 번째 스키마와 첫 번째 행의 구조 모두에 대해 재귀적이다.
행의 구조가 스키마의 구조와 보조를 맞추어(lock-step) 진행하기 때문이다.
첫 번째 행이 비어 있으면, append는 두 번째 행을 반환한다.
첫 번째 행이 단일 원소라면 그 값을 두 번째 행에 추가한다.
첫 번째 행에 여러 열이 있으면, 첫 번째 열의 값을 나머지 행에 대한 재귀 결과 앞에 붙인다.

```anchor RowAppend
def Row.append (r1 : Row s1) (r2 : Row s2) : Row (s1 ++ s2) :=
  match s1, r1 with
  | [], () => r2
  | [_], v => addVal v r2
  | _::_::_, (v, r') => (v, r'.append r2)
```

표준 라이브러리에 있는 {anchorName ListFlatMap}`List.flatMap`은, 리스트를 반환하는 함수를 입력 리스트의 각 항목에 적용하고, 그렇게 생긴 리스트들을 순서대로 이어 붙인 결과를 반환한다.

```anchor ListFlatMap
def List.flatMap (f : α → List β) : (xs : List α) → List β
  | [] => []
  | x :: xs => f x ++ xs.flatMap f
```
타입 시그니처(type signature)를 보면 {anchorName ListFlatMap}`List.flatMap`으로 {anchorTerm ListMonad}`Monad List` 인스턴스를 구현할 수도 있을 것처럼 보인다.
실제로 {anchorTerm ListMonad}`pure x := [x]`와 함께라면 {anchorName ListFlatMap}`List.flatMap`은 모나드(monad)를 구현한다.
하지만 이것은 그다지 쓸모 있는 {anchorName ListMonad}`Monad` 인스턴스가 아니다.
{anchorName ListMonad}`List` 모나드는 기본적으로 {anchorName Many (module:=Examples.Monads.Many)}`Many`의 한 버전인데, 사용자가 몇 개의 값을 원하는지 요청할 기회를 갖기도 전에 탐색 공간(search space)의 _모든_ 경로를 미리 탐색해 버린다.
이 성능 함정(performance trap) 때문에 보통은 {anchorName ListMonad}`List`에 대한 {anchorName ListMonad}`Monad` 인스턴스를 정의하는 것이 좋은 생각이 아니다.
하지만 여기서는 질의 언어에 반환할 결과 개수를 제한하는 연산자가 없으므로, 모든 가능성을 결합하는 것이 정확히 원하는 동작이다.

```anchor TableCartProd
def Table.cartesianProduct (table1 : Table s1) (table2 : Table s2) :
    Table (s1 ++ s2) :=
  table1.flatMap fun r1 => table2.map r1.append
```

{anchorName ListProduct (module:=Examples.DependentTypes.Finite)}`List.product`와 마찬가지로, 항등 모나드(identity monad)에서 가변 갱신(mutation)을 사용하는 반복문(loop)도 대안 구현 기법으로 쓸 수 있다.

```anchor TableCartProdOther
def Table.cartesianProduct (table1 : Table s1) (table2 : Table s2) :
    Table (s1 ++ s2) := Id.run do
  let mut out : Table (s1 ++ s2) := []
  for r1 in table1 do
    for r2 in table2 do
      out := (r1.append r2) :: out
  pure out.reverse
```

## 차집합
%%%
tag := "executing-difference"
%%%

테이블에서 원하지 않는 행을 제거하는 일은 {anchorName misc}`List.filter`를 사용해 할 수 있다.
이 함수는 리스트와 {anchorName misc}`Bool`을 반환하는 함수를 받는다.
그러면 그 함수가 {anchorName misc}`true`를 반환하는 항목만 담은 새 리스트가 반환된다.
예를 들어
```anchorTerm filterA
["Willamette", "Columbia", "Sandy", "Deschutes"].filter (·.length > 8)
```
을 평가하면
```anchorTerm filterA
["Willamette", "Deschutes"]
```
가 된다.
{anchorTerm filterA}`"Columbia"`와 {anchorTerm filterA}`"Sandy"`의 길이는 {anchorTerm filterA}`8` 이하이기 때문이다.
테이블의 항목을 제거하는 일은 도우미 {anchorName ListWithout}`List.without`으로 할 수 있다.

```anchor ListWithout
def List.without [BEq α] (source banned : List α) : List α :=
  source.filter fun r => !(banned.contains r)
```
이것은 질의를 해석할 때 {anchorName Row}`Row`에 대한 {anchorName BEqDBType}`BEq` 인스턴스와 함께 사용된다.

## 열 이름 바꾸기
%%%
tag := "executing-renaming-columns"
%%%
열 이름 바꾸기는 재귀 함수로 수행되는데, 바꾸려는 열을 찾을 때까지 행을 따라 내려가다가, 그 열을 발견하면 새 이름을 가진 열에 옛 이름 열과 같은 값을 부여한다.

```anchor renameRow
def Row.rename (c : HasCol s n t) (row : Row s) :
    Row (s.renameColumn c n') :=
  match s, row, c with
  | [_], v, .here => v
  | _::_::_, (v, r), .here => (v, r)
  | _::_::_, (v, r), .there next => addVal v (r.rename next)
```
이 함수는 인수의 _타입_ 을 바꾸지만, 실제 반환값은 원래 인수와 정확히 같은 데이터를 담고 있다.
실행 시점(run-time) 관점에서 보면 {anchorName renameRow}`Row.rename`은 느린 항등 함수(identity function)에 불과하다.
성능이 중요할 때, 이런 종류의 연산이 방해가 될 수 있다는 점이 색인된 패밀리 프로그래밍의 한 어려움이다.
이런 “재색인(re-indexing)” 함수를 없애려면 매우 신중하고 때로는 깨지기 쉬운 설계가 필요하다.

## 열 이름에 접두사 붙이기
%%%
tag := "executing-prefixing-column-names"
%%%

열 이름에 접두사를 붙이는 일은 열 이름을 바꾸는 것과 매우 비슷하다.
원하는 열까지 가서 멈추는 대신, {anchorName prefixRow}`prefixRow`는 모든 열을 처리해야 한다.

```anchor prefixRow
def prefixRow (row : Row s) :
    Row (s.map fun c => {c with name := n ++ "." ++ c.name}) :=
  match s, row with
  | [], _ => ()
  | [_], v => v
  | _::_::_, (v, r) => (v, prefixRow r)
```
이것을 {anchorName misc}`List.map`과 함께 사용하면 테이블의 모든 행에 접두사를 붙일 수 있다.
다시 한 번 말하지만, 이 함수는 오직 값의 타입을 바꾸기 위해서만 존재한다.

## 조각들을 합치기
%%%
tag := "query-exec-runner"
%%%

이 모든 도우미가 정의되고 나면, 질의를 실행하는 일은 짧은 재귀 함수 하나면 충분하다.

```anchor QueryExec
def Query.exec : Query s → Table s
  | .table t => t
  | .union q1 q2 => exec q1 ++ exec q2
  | .diff q1 q2 => exec q1 |>.without (exec q2)
  | .select q e => exec q |>.filter e.evaluate
  | .project q _ sub => exec q |>.map (·.project _ sub)
  | .product q1 q2 _ => exec q1 |>.cartesianProduct (exec q2)
  | .renameColumn q c _ _ => exec q |>.map (·.rename c)
  | .prefixWith _ q => exec q |>.map prefixRow
```
생성자들의 인수 중 일부는 실행 시에는 사용되지 않는다.
특히 생성자 {anchorName Query}`project`와 함수 {anchorName RowProj}`Row.project`는 둘 다 더 작은 스키마를 명시적 인수로 받지만, 이 스키마가 더 큰 스키마의 부분 스키마라는 _증거_ 의 타입 안에 Lean이 그 인수를 자동으로 채워 넣을 만큼 충분한 정보가 들어 있다.
마찬가지로 생성자 {anchorName Query}`product`가 요구하는 “두 테이블의 열 이름이 서로 겹치지 않는다”는 사실은 {anchorName TableCartProd}`Table.cartesianProduct`에는 필요하지 않다.
일반적으로 의존 타입은 Lean이 프로그래머 대신 인수를 채워 넣게 할 수 있는 기회를 많이 제공한다.

질의 결과에 대해 점 표기법(dot notation)을 사용하여 {lit}`Table` 네임스페이스와 {lit}`List` 네임스페이스 모두에 정의된 함수, 예컨대 {anchorName misc}`List.map`, {anchorName misc}`List.filter`, {anchorName TableCartProd}`Table.cartesianProduct`를 호출한다.
이는 {anchorName Table}`Table`이 {kw}`abbrev`로 정의되어 있기 때문에 가능하다.
타입 클래스 검색(type class search)과 마찬가지로, 점 표기법도 {kw}`abbrev`로 만든 정의를 꿰뚫어 볼 수 있다.

{anchorName Query}`select`의 구현도 매우 간결하다.
질의 {anchorName selectCase}`q`를 실행한 뒤, 식을 만족하지 않는 행을 제거하기 위해 {anchorName misc}`List.filter`를 사용한다.
{anchorName misc}`List.filter`는 {anchorTerm Table}`Row s`에서 {anchorName misc}`Bool`로 가는 함수를 기대하지만, {anchorName DBExprEval}`DBExpr.evaluate`의 타입은 {anchorTerm DBExprEvalType}`Row s → DBExpr s t → t.asType`이다.
생성자 {anchorName Query}`select`의 타입이 식의 타입을 {anchorTerm Query}`DBExpr s .bool`로 제한하므로, 이 맥락에서 {anchorTerm DBExprEvalType}`t.asType`은 실제로 {anchorName misc}`Bool`이다.

고도가 500미터보다 큰 산봉우리의 높이만 찾는 질의는 다음과 같이 쓸 수 있다.

```anchor Query1
open Query in
def example1 :=
  table mountainDiary |>.select
  (.lt (.const 500) (c! "elevation")) |>.project
  [⟨"elevation", .int⟩] (by repeat constructor)
```
실행하면 예상한 정수 리스트가 반환된다.
```anchor Query1Exec
#eval example1.exec
```
```anchorInfo Query1Exec
[3637, 1519, 2549]
```

관광 계획(sightseeing tour)을 세우려면 같은 위치에 있는 산과 폭포의 모든 쌍을 대응시키는 것이 유용할 수 있다.
이는 두 테이블의 데카르트 곱을 구한 뒤, 그 위치가 같은 행만 선택하고, 마지막으로 이름만 사영하면 된다.

```anchor Query2
open Query in
def example2 :=
  let mountain := table mountainDiary |>.prefixWith "mountain"
  let waterfall := table waterfallDiary |>.prefixWith "waterfall"
  mountain.product waterfall (by decide)
    |>.select (.eq (c! "mountain.location") (c! "waterfall.location"))
    |>.project [⟨"mountain.name", .string⟩, ⟨"waterfall.name", .string⟩]
      (by repeat constructor)
```
예제 데이터에는 미국(USA)에 있는 폭포만 들어 있으므로, 이 질의를 실행하면 미국의 산과 폭포 쌍이 반환된다.
```anchor Query2Exec
#eval example2.exec
```
```anchorInfo Query2Exec
[("Mount Nebo", "Multnomah Falls"), ("Mount Nebo", "Shoshone Falls"), ("Moscow Mountain", "Multnomah Falls"),
  ("Moscow Mountain", "Shoshone Falls"), ("Mount St. Helens", "Multnomah Falls"),
  ("Mount St. Helens", "Shoshone Falls")]
```

## 마주칠 수 있는 오류
%%%
tag := "typed-queries-error-messages"
%%%

많은 잠재적 오류는 {anchorName Query}`Query`의 정의 자체에 의해 배제된다.
예를 들어 {anchorTerm Query2}`"mountain.location"`에 추가된 한정자(qualifier)를 빼먹으면, 컴파일 시점(compile time)에 열 참조 {anchorTerm QueryOops1}`c! "location"`가 강조되는 오류가 발생한다.
```anchor QueryOops1
open Query in
def example2 :=
  let mountains := table mountainDiary |>.prefixWith "mountain"
  let waterfalls := table waterfallDiary |>.prefixWith "waterfall"
  mountains.product waterfalls (by simp)
    |>.select (.eq (c! "location") (c! "waterfall.location"))
    |>.project [⟨"mountain.name", .string⟩, ⟨"waterfall.name", .string⟩]
      (by repeat constructor)
```
이것은 훌륭한 피드백(feedback)이다.
반면 오류 메시지의 텍스트 자체는 실제로 조치하기가 꽤 어렵다.
```anchorError QueryOops1
해결되지 않은 목표(unsolved goals)
case a.a.a.a.a.a.a
mountains : Query (List.map (fun c => { name := "mountain" ++ "." ++ c.name, contains := c.contains }) peak) := ⋯
waterfalls : Query (List.map (fun c => { name := "waterfall" ++ "." ++ c.name, contains := c.contains }) waterfall) := ⋯
⊢ HasCol (List.map (fun c => { name := "waterfall" ++ "." ++ c.name, contains := c.contains }) []) "location" ?m.62066
```

마찬가지로 두 테이블 이름에 접두사를 붙이는 일을 잊으면, 스키마가 실제로 서로소(disjoint)임을 증명해야 하는 {kw}`by decide`에서 오류가 난다.
```anchor QueryOops2
open Query in
def example2 :=
  let mountains := table mountainDiary
  let waterfalls := table waterfallDiary
  mountains.product waterfalls (by decide)
    |>.select (.eq (c! "mountain.location") (c! "waterfall.location"))
    |>.project [⟨"mountain.name", .string⟩, ⟨"waterfall.name", .string⟩]
      (by repeat constructor)
```
이 오류 메시지는 더 도움이 된다.
```anchorError QueryOops2
전술(tactic) `decide`가 다음 명제를 증명했습니다
  disjoint (List.map Column.name peak) (List.map Column.name waterfall) = true
거짓(false)입니다
```

Lean의 매크로 시스템에는 질의를 위한 편리한 문법(syntax)을 제공할 뿐 아니라, 오류 메시지까지 유용하게 만들 수 있는 모든 요소가 들어 있다.
하지만 Lean 매크로로 언어를 구현하는 방법을 설명하는 것은 이 책의 범위를 벗어난다.
{anchorName Query}`Query` 같은 색인된 패밀리는, 사용자 인터페이스(user interface) 그 자체라기보다 타입이 지정된 데이터베이스 상호작용 라이브러리의 핵심(core)으로 두는 편이 더 적절할 것이다.

# 연습문제
%%%
tag := "typed-query-exercises"
%%%

## 날짜
%%%
tag := none
%%%

날짜(date)를 표현하는 구조체(structure)를 정의하라.
그것을 {anchorName DBExpr}`DBType` 유니버스에 추가하고, 나머지 코드도 그에 맞게 갱신하라.
필요해 보이는 추가 {anchorName DBExpr}`DBExpr` 생성자도 제공하라.

## 널 가능 타입
%%%
tag := none
%%%

다음 구조체로 데이터베이스 타입을 표현하여, 질의 언어에 널 가능(nullable) 열 지원을 추가하라.
```anchor nullable
structure NDBType where
  underlying : DBType
  nullable : Bool

abbrev NDBType.asType (t : NDBType) : Type :=
  if t.nullable then
    Option t.underlying.asType
  else
    t.underlying.asType
```

{anchorName Schema}`Column`과 {anchorName DBExpr}`DBExpr`에서 {anchorName DBExpr}`DBType` 대신 이 타입을 사용하라.
그리고 SQL의 {lit}`NULL` 및 비교 연산자(comparison operator)에 대한 규칙을 찾아, {anchorName DBExpr}`DBExpr` 생성자의 타입을 어떻게 정해야 하는지 결정하라.

## 전술 실험하기
%%%
tag := none
%%%

다음 타입의 값을 {kw}`by repeat constructor`로 Lean에게 찾게 하면 어떤 결과가 나오는가?
각 경우에 왜 그런 결과가 나오는지 설명하라.
 * {anchorName Naturals}`Nat`
 * {anchorTerm misc}`List Nat`
 * {anchorTerm misc}`Vect Nat 4`

 * {anchorTerm misc}`Row []`
 * {anchorTerm misc}`Row [⟨"price", .int⟩]`
 * {anchorTerm misc}`Row peak`
 * {anchorTerm misc}`HasCol [⟨"price", .int⟩, ⟨"price", .int⟩] "price" .int`
