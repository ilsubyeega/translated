import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Classes"

set_option pp.rawOnError true

#doc (Manual) "배열과 인덱싱(Arrays and Indexing)" =>


{ref "props-proofs-indexing"}[막간(Interlude)]에서는 위치(position)를 사용해 리스트의 원소를 조회하기 위한 인덱싱 표기(indexing notation) 사용법을 설명했다.
이 문법도 타입 클래스(type class)에 의해 제어되며, 다양한 타입에 대해 사용할 수 있다.

# 배열(Arrays)
%%%
tag := "array-indexing"
%%%

예를 들어 Lean의 배열(array)은 대부분의 용도에서 연결 리스트(linked list)보다 훨씬 효율적이다.
Lean에서 타입 {anchorTerm arrVsList}`Array α`는 타입 {anchorName arrVsList}`α`의 값을 담는 동적 크기 배열(dynamically-sized array)이며, Java의 {java}`ArrayList`, C++의 {cpp}`std::vector`, Rust의 {rust}`Vec`와 비슷하다.
{anchorTerm arrVsList}`List`는 {anchorName arrVsList}`cons` 생성자(constructor)를 사용할 때마다 포인터 간접 참조(pointer indirection)가 생기지만, 배열은 메모리(memory)의 연속된 구역(contiguous region)을 차지하므로 프로세서 캐시(processor cache)에 훨씬 유리하다.
또한 배열에서 값을 찾는 일은 상수 시간(constant time)에 가능하지만, 연결 리스트에서는 접근하는 인덱스(index)에 비례하는 시간이 든다.

Lean 같은 순수 함수형 언어(pure functional language)에서는 자료구조의 특정 위치를 직접 변경(mutate)할 수 없다.
대신 원하는 수정(modification)이 반영된 복사본(copy)을 만들어야 한다.
하지만 항상 복사가 필요한 것은 아니다. Lean 컴파일러와 런타임(runtime)에는, 배열에 대한 참조(reference)가 하나뿐일 때 내부적으로 수정이 실제 변경처럼 구현되도록 해 주는 최적화(optimization)가 들어 있다.

배열은 리스트와 비슷하게 쓰되, 앞에 {lit}`#`를 붙인다.

```anchor northernTrees
def northernTrees : Array String :=
  #["sloe", "birch", "elm", "oak"]
```
배열 안의 값 개수는 {anchorName arrVsList}`Array.size`를 사용해 구할 수 있다.
예를 들어 {anchorTerm northernTreesSize}`northernTrees.size`는 {anchorTerm northernTreesSize}`4`로 평가된다.
인덱스가 배열 크기보다 작으면, 리스트와 마찬가지로 인덱싱 표기를 써서 해당 값을 찾을 수 있다.
즉, {anchorTerm northernTreesTwo}`northernTrees[2]`는 {anchorTerm northernTreesTwo}`"elm"`로 평가된다.
마찬가지로 컴파일러는 인덱스가 범위 안(in bounds)이라는 증명(proof)을 요구하며, 배열 범위를 벗어난 값을 조회하려 하면 리스트와 마찬가지로 컴파일 시점 오류(compile-time error)가 난다.
예를 들어 {anchorTerm northernTreesEight}`northernTrees[8]`는 다음 결과를 낸다.
```anchorError northernTreesEight
인덱스(index)가 유효함을 증명하지 못했습니다. 가능한 해결책은 다음과 같습니다:
  - 인덱스가 유효함을 증명하기 위해 `have` 식(expressions)을 사용하세요
  - 대신 `a[i]!` 표기를 사용하세요. 그러면 실행 시 검사(runtime check)가 수행되고, 인덱스가 유효하지 않으면 'Panic' 오류 메시지가 생성됩니다
  - 대신 `a[i]?` 표기를 사용하세요. 그러면 결과는 `Option` 타입이 됩니다
  - Use `a[i]'h` notation instead, where `h` is a proof that index is valid
⊢ 8 < northernTrees.size
```

# 비어 있지 않은 리스트(Non-Empty Lists)
%%%
tag := "non-empty-list-indexing"
%%%

비어 있지 않은 리스트(non-empty list)를 표현하는 데이터형(datatype)은, 리스트의 머리(head)를 위한 필드(field)와 꼬리(tail)를 위한 필드 하나를 가진 구조체(structure)로 정의할 수 있다. 꼬리는 평범한, 비어 있을 수도 있는 리스트다.

```anchor NonEmptyList
structure NonEmptyList (α : Type) : Type where
  head : α
  tail : List α
```
예를 들어 비어 있지 않은 리스트 {moduleName}`idahoSpiders`는 미국 아이다호주에 서식하는 몇몇 거미 종(species)을 담고 있으며, {anchorTerm firstSpider}`"Banded Garden Spider"` 다음에 네 마리의 거미가 더 와서 전체 다섯 마리가 된다.

```anchor idahoSpiders
def idahoSpiders : NonEmptyList String := {
  head := "Banded Garden Spider",
  tail := [
    "Long-legged Sac Spider",
    "Wolf Spider",
    "Hobo Spider",
    "Cat-faced Spider"
  ]
}
```

재귀 함수로 이 리스트의 특정 인덱스에 있는 값을 조회하려면 세 가지 가능성을 고려해야 한다.
 1. 인덱스가 {anchorTerm NEListGetHuh}`0`이면 리스트의 머리를 반환해야 한다.
 2. 인덱스가 {anchorTerm NEListGetHuh}`n + 1`이고 꼬리가 비어 있으면 인덱스가 범위를 벗어난 것이다.
 3. 인덱스가 {anchorTerm NEListGetHuh}`n + 1`이고 꼬리가 비어 있지 않으면, 꼬리와 {anchorTerm NEListGetHuh}`n`에 대해 함수를 재귀적으로 호출할 수 있다.

예를 들어 {moduleName}`Option`을 반환하는 조회 함수는 다음처럼 쓸 수 있다.

```anchor NEListGetHuh
def NonEmptyList.get? : NonEmptyList α → Nat → Option α
  | xs, 0 => some xs.head
  | {head := _, tail := []}, _ + 1 => none
  | {head := _, tail := h :: t}, n + 1 => get? {head := h, tail := t} n
```
패턴 매치(pattern match)의 각 경우(case)는 위 세 가능성 중 하나에 해당한다.
{anchorName NEListGetHuh}`get?`에 대한 재귀 호출에는 {moduleName}`NonEmptyList` 네임스페이스 한정자(namespace qualifier)가 필요하지 않은데, 정의 본문(body)이 암묵적으로 그 정의의 네임스페이스 안에 있기 때문이다.
이 함수를 쓰는 다른 방법으로는 인덱스가 0보다 큰 경우 리스트 조회 {anchorTerm NEListGetHuhList}`xs.tail[n]?`를 사용하는 것이 있다.

```anchor NEListGetHuhList
def NonEmptyList.get? : NonEmptyList α → Nat → Option α
  | xs, 0 => some xs.head
  | xs, n + 1 => xs.tail[n]?
```

리스트에 원소가 하나 있으면 {anchorTerm nats}`0`만 유효한 인덱스(index)다.
원소가 둘이면 {anchorTerm nats}`0`과 {anchorTerm nats}`1`이 모두 유효하다.
원소가 셋이면 {anchorTerm nats}`0`, {anchorTerm nats}`1`, {anchorTerm nats}`2`가 유효하다.
즉, 비어 있지 않은 리스트에 대한 유효한 인덱스는 리스트 길이(length)보다 엄격하게 작은 자연수이며, 이는 꼬리 길이보다 작거나 같은 수와 같다.

인덱스가 범위 안이라는 것이 무엇을 뜻하는지에 대한 정의(definition)는 {kw}`abbrev`로 작성해야 한다.
왜냐하면 인덱스가 적절한지에 대한 증거(evidence)를 찾는 전술(tactic)은 수의 부등식(inequality)은 풀 수 있지만, {moduleName}`NonEmptyList.inBounds`라는 이름 자체에 대해서는 아무것도 모르기 때문이다.

```anchor inBoundsNEList
abbrev NonEmptyList.inBounds (xs : NonEmptyList α) (i : Nat) : Prop :=
  i ≤ xs.tail.length
```
이 함수는 참일 수도 거짓일 수도 있는 명제(proposition)를 반환한다.
예를 들어 {moduleName}`idahoSpiders`에서는 {anchorTerm spiderBoundsChecks}`2`가 범위 안이지만, {anchorTerm spiderBoundsChecks}`5`는 그렇지 않다.

```anchor spiderBoundsChecks
theorem atLeastThreeSpiders : idahoSpiders.inBounds 2 := by decide

theorem notSixSpiders : ¬idahoSpiders.inBounds 5 := by decide
```
논리적 부정(logical negation) 연산자는 우선순위(precedence)가 매우 낮으므로, {anchorTerm spiderBoundsChecks}`¬idahoSpiders.inBounds 5`는 {anchorTerm spiderBoundsChecks'}`¬(idahoSpiders.inBounds 5)`와 동등하다.


이 사실을 이용하면, 인덱스가 유효하다는 증거를 요구하므로 {moduleName}`Option`을 반환할 필요가 없는 조회 함수를 작성할 수 있다. 이 함수는 컴파일 시점에 증거를 검사하는 리스트용 버전에 작업을 위임(delegate)한다.

```anchor NEListGet
def NonEmptyList.get (xs : NonEmptyList α)
    (i : Nat) (ok : xs.inBounds i) : α :=
  match i with
  | 0 => xs.head
  | n + 1 => xs.tail[n]
```
물론 이 함수를 같은 증거를 사용할 수 있는 표준 라이브러리 함수에 위임하지 않고, 증거를 직접 사용하도록 작성하는 것도 가능하다.
이를 위해서는 이 책 뒤에서 설명할 증명(proof)과 명제(proposition)를 다루는 기법이 필요하다.


# 인덱싱 오버로딩(Overloading Indexing)
%%%
tag := "overloading-indexing"
%%%

컬렉션 타입(collection type)에 대한 인덱싱 표기는 {anchorName GetElem}`GetElem` 타입 클래스의 인스턴스(instance)를 정의함으로써 오버로드할 수 있다.
유연성(flexibility)을 위해 {anchorName GetElem}`GetElem`은 네 개의 매개변수(parameter)를 가진다.
 * 컬렉션의 타입
 * 인덱스의 타입
 * 컬렉션에서 추출되는 원소(element)의 타입
 * 인덱스가 범위 안이라는 증거로 무엇을 인정할지 결정하는 함수(function)

원소 타입과 증거 함수는 모두 출력 매개변수(output parameter)다.
{anchorName GetElem}`GetElem`에는 하나의 메서드(method) {anchorName GetElem}`getElem`만 있으며, 이 메서드는 컬렉션 값, 인덱스 값, 그리고 인덱스가 범위 안이라는 증거를 인수로 받아 원소를 반환한다.

```anchor GetElem
class GetElem
    (coll : Type)
    (idx : Type)
    (item : outParam Type)
    (inBounds : outParam (coll → idx → Prop)) where
  getElem : (c : coll) → (i : idx) → inBounds c i → item
```

{anchorTerm GetElemNEList}`NonEmptyList α`의 경우 이 매개변수들은 다음과 같다.
 * 컬렉션은 {anchorTerm GetElemNEList}`NonEmptyList α`
 * 인덱스는 타입 {anchorName GetElemNEList}`Nat`
 * 원소의 타입은 {anchorName GetElemNEList}`α`
 * 인덱스가 꼬리의 길이보다 작거나 같으면 범위 안이다

실제로 {anchorTerm GetElemNEList}`GetElem` 인스턴스는 곧바로 {anchorTerm GetElemNEList}`NonEmptyList.get`에 위임할 수 있다.

```anchor GetElemNEList
instance : GetElem (NonEmptyList α) Nat α NonEmptyList.inBounds where
  getElem := NonEmptyList.get
```
이 인스턴스 덕분에 {anchorTerm GetElemNEList}`NonEmptyList`는 {moduleName}`List`만큼이나 편리하게 사용할 수 있다.
{anchorTerm firstSpider}`idahoSpiders.head`는 {anchorTerm firstSpider}`"Banded Garden Spider"`를 내지만, {anchorTerm tenthSpider}`idahoSpiders[9]`는 다음과 같은 컴파일 시점 오류를 낸다.
```anchorError tenthSpider
인덱스(index)가 유효함을 증명하지 못했습니다. 가능한 해결책은 다음과 같습니다:
  - 인덱스가 유효함을 증명하기 위해 `have` 식(expressions)을 사용하세요
  - 대신 `a[i]!` 표기를 사용하세요. 그러면 실행 시 검사(runtime check)가 수행되고, 인덱스가 유효하지 않으면 'Panic' 오류 메시지가 생성됩니다
  - 대신 `a[i]?` 표기를 사용하세요. 그러면 결과는 `Option` 타입이 됩니다
  - Use `a[i]'h` notation instead, where `h` is a proof that index is valid
⊢ idahoSpiders.inBounds 9
```

컬렉션 타입과 인덱스 타입이 모두 {anchorTerm ListPosElem}`GetElem` 타입 클래스의 입력 매개변수(input parameter)이므로, 기존 컬렉션을 인덱싱하는 데 새 타입을 사용할 수도 있다.
양수 타입 {anchorTerm ListPosElem}`Pos`는 {anchorTerm ListPosElem}`List`의 꽤 그럴듯한 인덱스인데, 첫 번째 원소를 가리킬 수 없다는 점만 주의하면 된다.
다음 {anchorTerm ListPosElem}`GetElem` 인스턴스는 {moduleName}`Nat`과 마찬가지로 {anchorTerm ListPosElem}`Pos`를 편리하게 사용해 리스트 원소를 찾게 해 준다.

```anchor ListPosElem
instance : GetElem (List α) Pos α
    (fun list n => list.length > n.toNat) where
  getElem (xs : List α) (i : Pos) ok := xs[i.toNat]
```

인덱싱은 숫자가 아닌 인덱스(non-numeric index)에도 의미가 있을 수 있다.
예를 들어 {moduleName}`Bool`을 사용하면 점(point)의 필드들 사이에서 선택할 수 있는데, {moduleName}`false`는 {anchorTerm PPointBoolGetElem}`x`에, {moduleName}`true`는 {anchorTerm PPointBoolGetElem}`y`에 대응한다.

```anchor PPointBoolGetElem
instance : GetElem (PPoint α) Bool α (fun _ _ => True) where
  getElem (p : PPoint α) (i : Bool) _ :=
    if not i then p.x else p.y
```
이 경우 두 불리언(Boolean) 값 모두 유효한 인덱스다.
가능한 모든 {moduleName}`Bool` 값이 범위 안에 있으므로, 필요한 증거는 단순히 참 명제(true proposition) {moduleName}`True`이다.
