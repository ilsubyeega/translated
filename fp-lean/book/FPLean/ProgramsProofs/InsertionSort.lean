import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.ProgramsProofs.InsertionSort"

#doc (Manual) "삽입 정렬(Insertion Sort)과 배열 변경(Array Mutation)" =>
%%%
tag := "insertion-sort-mutation"
%%%

삽입 정렬(insertion sort)은 정렬 알고리즘(sorting algorithm)으로서 최악 경우 시간 복잡도(worst-case time complexity)가 최적은 아니지만, 여전히 유용한 성질을 여러 개 갖고 있다.
 * 구현과 이해가 단순하고 직관적이다.
 * 추가 공간을 요구하지 않는 제자리(in-place) 알고리즘이다.
 * 안정 정렬(stable sort)이다.
 * 입력이 이미 거의 정렬되어 있을 때 빠르다.

제자리 알고리즘은 Lean이 메모리를 관리하는 방식 때문에 특히 유용하다.
어떤 경우에는 보통 배열(array)을 복사할 연산이 변경(mutation)으로 최적화될 수 있다.
배열 원소를 교환(swap)하는 것도 여기에 포함된다.

JavaScript, JVM, .NET을 포함하여 자동 메모리 관리(automatic memory management)를 사용하는 대부분의 언어와 런타임 시스템(run-time system)은 추적 가비지 컬렉션(tracing garbage collection)을 사용한다.
메모리를 회수해야 할 때 시스템은 _루트(root)_ 들(예를 들어 호출 스택(call stack)과 전역 값(global value))에서 시작해서, 포인터(pointer)를 재귀적으로 따라가며 어떤 값들에 도달 가능한지를 판정한다.
도달할 수 없는 값들은 할당 해제(deallocate)되어 메모리를 돌려준다.

참조 계수(reference counting)는 추적 가비지 컬렉션의 대안이며, Python, Swift, Lean을 포함한 여러 언어에서 사용된다.
참조 계수 시스템에서는 메모리의 각 객체(object)가 자신을 가리키는 참조(reference)가 몇 개인지 추적하는 필드를 가진다.
새 참조가 만들어지면 카운터가 증가하고, 참조가 사라지면 카운터가 감소한다.
카운터가 0이 되면 그 객체는 즉시 할당 해제된다.

참조 계수는 추적 가비지 컬렉터와 비교했을 때 한 가지 큰 단점이 있다. 순환 참조(circular reference)가 메모리 누수(memory leak)를 일으킬 수 있다는 점이다.
객체 $`A`가 객체 $`B`를 참조하고, 객체 $`B`가 객체 $`A`를 참조하면, 프로그램의 다른 곳에서 $`A`와 $`B`를 전혀 참조하지 않더라도 둘은 절대 해제되지 않는다.
순환 참조는 제어되지 않은 재귀나 가변 참조(mutable reference)에서 생긴다.
Lean은 둘 다 지원하지 않으므로, 순환 참조를 구성하는 것은 불가능하다.

참조 계수 방식에서는 Lean 런타임 시스템의 자료 구조 할당/해제 원시 연산(primitives)이 어떤 참조 계수가 곧 0이 될지를 검사할 수 있다.
그리고 새 객체를 할당하는 대신 기존 객체를 재사용할 수 있다.
이 점은 큰 배열을 다룰 때 특히 중요하다.


Lean 배열에 대한 삽입 정렬 구현은 다음 기준을 만족해야 한다.
 1. Lean이 {kw}`partial` 주석(annotation) 없이 함수를 받아들여야 한다.
 2. 다른 참조가 없는 배열을 받으면, 새 배열을 할당하는 대신 원래 배열을 제자리에서 수정해야 한다.

첫 번째 기준은 확인하기 쉽다. Lean이 정의를 받아들이면 만족된 것이다.
하지만 두 번째 기준을 확인하려면 이를 시험할 방법이 필요하다.
Lean은 {anchorName dbgTraceIfSharedSig}`dbgTraceIfShared`라는 내장 함수(built-in function)를 제공하며, 시그니처(signature)는 다음과 같다.
```anchor dbgTraceIfSharedSig
#check dbgTraceIfShared
```
```anchorInfo dbgTraceIfSharedSig
dbgTraceIfShared.{u} {α : Type u} (s : String) (a : α) : α
```
이 함수는 문자열과 값을 인수로 받아, 그 값에 참조가 둘 이상이면 문자열을 이용한 메시지를 표준 오류(standard error)에 출력하고, 그 값을 그대로 반환한다.
엄밀히 말해 이것은 순수 함수(pure function)는 아니다.
하지만 이 함수는 개발 중에만 사용하여, 어떤 함수가 실제로 메모리를 재사용하는지 아니면 새로 할당하고 복사하는지 점검하는 용도로 설계되어 있다.

{anchorName dbgTraceIfSharedSig}`dbgTraceIfShared`를 배울 때 중요한 점은 {kw}`#eval`이 컴파일된 코드보다 훨씬 더 많은 값이 공유(shared)된다고 보고할 수 있다는 사실이다.
이 점은 혼란스러울 수 있다.
편집기에서 실험하기보다 {lit}`lake`로 실행 파일(executable)을 만들어 시험하는 것이 중요하다.

삽입 정렬은 두 개의 루프(loop)로 이루어진다.
바깥 루프(outer loop)는 정렬할 배열을 가로질러 포인터(pointer)를 왼쪽에서 오른쪽으로 이동시킨다.
각 반복(iteration)이 끝나면 포인터 왼쪽의 배열 구간은 정렬되어 있고, 오른쪽 구간은 아직 정렬되지 않았을 수 있다.
안쪽 루프(inner loop)는 포인터가 가리키는 원소를 가져와, 적절한 위치를 찾고 루프 불변식(loop invariant)이 회복될 때까지 왼쪽으로 이동시킨다.
즉, 각 반복은 배열의 다음 원소를 정렬된 구간의 올바른 위치에 삽입한다.

# 안쪽 루프(The Inner Loop)
%%%
tag := "inner-insertion-sort-loop"
%%%

삽입 정렬의 안쪽 루프는 배열과 삽입할 원소의 인덱스를 인수로 받는 꼬리 재귀 함수(tail-recursive function)로 구현할 수 있다.
삽입 중인 원소는, 왼쪽 원소가 더 작아지거나 배열의 시작점에 도달할 때까지, 자신의 왼쪽 원소와 반복해서 교환된다.
안쪽 루프는 배열을 인덱싱하는 데 사용된 {anchorName insertSorted}`Fin` 안의 {anchorName insertionSortLoop}`Nat`에 대해 구조적 재귀를 수행한다.

```anchor insertSorted
def insertSorted [Ord α] (arr : Array α) (i : Fin arr.size) : Array α :=
  match i with
  | ⟨0, _⟩ => arr
  | ⟨i' + 1, _⟩ =>
    have : i' < arr.size := by
      grind
    match Ord.compare arr[i'] arr[i] with
    | .lt | .eq => arr
    | .gt =>
      insertSorted (arr.swap i' i) ⟨i', by simp [*]⟩
```
인덱스 {anchorName insertSorted}`i`가 {anchorTerm insertSorted}`0`이면, 정렬된 구간 안으로 삽입되던 원소는 그 구간의 시작점까지 왔으며 가장 작은 원소다.
인덱스가 {anchorTerm insertSorted}`i' + 1`이면, 위치 {anchorName insertSorted}`i'`의 원소를 위치 {anchorName insertSorted}`i`의 원소와 비교해야 한다.
여기서 {anchorName insertSorted}`i`는 {anchorTerm insertSorted}`Fin arr.size`이지만, {anchorName insertSorted}`i'`는 그냥 {anchorName insertionSortLoop}`Nat`다. 이는 {anchorName insertSorted}`i`의 {anchorName names}`val` 필드에서 나온 값이기 때문이다.
그럼에도 배열 인덱스 표기법의 검증에 사용되는 증명 자동화(proof automation)는 선형 정수 산술(linear integer arithmetic) 해결기를 포함하고 있으므로, {anchorName insertSorted}`i'`도 자동으로 인덱스로 사용할 수 있다.

두 원소를 조회한 뒤 비교한다.
왼쪽 원소가 삽입 중인 원소보다 작거나 같으면 루프는 종료되고 불변식이 회복된다.
왼쪽 원소가 더 크면 두 원소를 교환하고 안쪽 루프를 다시 시작한다.
{anchorName names}`Array.swap`은 두 인덱스를 모두 {anchorName names}`Nat`로 받으며, 배열 인덱싱과 같은 전술을 내부적으로 사용해 범위 안에 있는지 보장한다.

그럼에도 재귀 호출에 사용되는 {anchorName names}`Fin`에는 {anchorName insertSorted}`i'`가 교환 결과 배열의 범위 안에 있다는 증명이 필요하다.
{anchorTerm insertSorted}`simp` 전술의 데이터베이스에는 배열에서 두 원소를 바꾸어도 크기가 변하지 않는다는 사실이 들어 있고, {anchorTerm insertSorted}`[*]` 인수는 {kw}`have`가 도입한 가정도 함께 사용하라고 지시한다.
{anchorTerm insertSorted}`i' < arr.size`의 증명을 담은 {kw}`have` 식을 생략하면 다음 목표가 드러난다.
```anchorError insertSortedNoProof
해결되지 않은 목표(unsolved goals)
α : Type ?u.7
inst✝ : Ord α
arr : Array α
i : Fin arr.size
i' : Nat
isLt✝ : i' + 1 < arr.size
⊢ i' < arr.size
```



# 바깥 루프(The Outer Loop)
%%%
tag := "outer-insertion-sort-loop"
%%%

삽입 정렬의 바깥 루프는 포인터를 왼쪽에서 오른쪽으로 이동시키면서, 각 반복마다 {anchorName insertionSortLoop}`insertSorted`를 호출해 포인터 위치의 원소를 배열 안의 올바른 위치에 삽입한다.
루프의 기본 형태는 {anchorTerm etc}`Array.map` 구현과 닮아 있다.
```anchor insertionSortLoopTermination
def insertionSortLoop [Ord α] (arr : Array α) (i : Nat) : Array α :=
  if h : i < arr.size then
    insertionSortLoop (insertSorted arr ⟨i, h⟩) (i + 1)
  else
    arr
```
모든 재귀 호출마다 감소하는 인수가 없기 때문에 오류가 발생한다.
```anchorError insertionSortLoopTermination
다음에 대해 종료성(termination)을 보일 수 없습니다
  insertionSortLoop
오류(error)와 함께
구조적 재귀(structural recursion)를 추론하지 못했습니다:
insertionSortLoop의 매개변수 α은 고려하지 않습니다:
  it is unchanged in the recursive calls
insertionSortLoop의 매개변수 #2은 고려하지 않습니다:
  it is unchanged in the recursive calls
매개변수 arr을 사용할 수 없습니다:
  the type Array α does not have a `.brecOn` recursor
매개변수 i을 사용할 수 없습니다:
  failed to eliminate recursive application
    insertionSortLoop (insertSorted arr ⟨i, h⟩) (i + 1)


Could not find a decreasing measure.
The basic measures relate at each recursive call as follows:
(<, ≤, =: relation proved, ? all proofs failed, _: no proof attempted)
            arr i #1
1) 569:4-55   ? ?  ?

#1: arr.size - i

Please use `termination_by` to specify a decreasing measure.
```
각 반복에서 일정한 상한(constant bound)을 향해 증가하는 {anchorName insertionSortLoop}`Nat`이 종료 함수(terminating function)를 만든다는 사실은 Lean도 증명할 수 있다.
하지만 이 함수에서는 각 반복마다 배열이 {anchorName insertionSortLoop}`insertSorted` 호출 결과로 교체되므로, 그런 상한이 고정되어 있지 않다.

종료성 증명을 만들기 전에, 먼저 정의를 {kw}`partial` 수식어(modifier)와 함께 시험해 보면서 기대한 결과를 돌려주는지 확인하는 것이 편리할 수 있다.

```anchor partialInsertionSortLoop
partial def insertionSortLoop [Ord α] (arr : Array α) (i : Nat) : Array α :=
  if h : i < arr.size then
    insertionSortLoop (insertSorted arr ⟨i, h⟩) (i + 1)
  else
    arr
```
```anchor insertionSortPartialOne
#eval insertionSortLoop #[5, 17, 3, 8] 0
```
```anchorInfo insertionSortPartialOne
#[3, 5, 8, 17]
```
```anchor insertionSortPartialTwo
#eval insertionSortLoop #["metamorphic", "igneous", "sedimentary"] 0
```
```anchorInfo insertionSortPartialTwo
#["igneous", "metamorphic", "sedimentary"]
```

## 종료성(Termination)
%%%
tag := "insertionSortLoop-termination"
%%%

이번에도 함수가 종료하는 이유는, 처리 중인 배열의 크기(size)와 인덱스(index) 차이가 각 재귀 호출마다 감소하기 때문이다.
하지만 이번에는 Lean이 다음 {kw}`termination_by`를 받아들이지 않는다.
```anchor insertionSortLoopProof1
def insertionSortLoop [Ord α] (arr : Array α) (i : Nat) : Array α :=
  if h : i < arr.size then
    insertionSortLoop (insertSorted arr ⟨i, h⟩) (i + 1)
  else
    arr
termination_by arr.size - i
```
```anchorError insertionSortLoopProof1
종료성(termination)을 증명하지 못했습니다. 가능한 해결책은 다음과 같습니다:
  - 남아 있는 목표를 증명하기 위해 `have` 식(expressions)을 사용하세요
  - 다른 잘 기초화된 관계(well-founded relation)를 지정하려면 `termination_by`를 사용하세요
  - 이런 종류의 목표를 처리할 자신만의 전술(tactic)을 지정하려면 `decreasing_by`를 사용하세요
α : Type u_1
inst✝ : Ord α
arr : Array α
i : Nat
h : i < arr.size
⊢ (insertSorted arr ⟨i, h⟩).size - (i + 1) < arr.size - i
```
문제는 Lean이 {anchorName insertionSortLoop}`insertSorted`가 입력받은 배열과 같은 크기의 배열을 반환한다는 사실을 알 방법이 없다는 점이다.
{anchorName insertionSortLoop}`insertionSortLoop`가 종료한다는 것을 증명하려면, 먼저 {anchorName insertionSortLoop}`insertSorted`가 배열 크기를 바꾸지 않는다는 사실부터 증명해야 한다.
오류 메시지에 나온 미증명 종료 조건을 함수에 그대로 복사해 넣고, {anchorTerm insertionSortLoopSorry}`sorry`로 “증명”하면 임시로 함수를 받아들이게 만들 수 있다.
```anchor insertionSortLoopSorry
def insertionSortLoop [Ord α] (arr : Array α) (i : Nat) : Array α :=
  if h : i < arr.size then
    have : (insertSorted arr ⟨i, h⟩).size - (i + 1) < arr.size - i := by
      sorry
    insertionSortLoop (insertSorted arr ⟨i, h⟩) (i + 1)
  else
    arr
termination_by arr.size - i
```
```anchorWarning insertionSortLoopSorry
선언(declaration)이 'sorry'를 사용합니다
```

{anchorName insertionSortLoop}`insertSorted`는 삽입 중인 원소의 인덱스에 대해 구조적 재귀를 하므로, 증명은 그 인덱스에 대한 귀납법으로 해야 한다.
기저 사례(base case)에서는 배열을 바꾸지 않고 그대로 돌려주므로 길이가 바뀌지 않는 것은 분명하다.
귀납 단계(inductive step)에서는, 다음으로 더 작은 인덱스에 대한 재귀 호출이 배열 길이를 바꾸지 않는다는 것이 귀납 가설(induction hypothesis)이다.
여기에는 두 경우가 있다. 원소가 이미 정렬된 구간에 완전히 삽입되어 배열이 그대로 반환되는 경우에는 길이도 그대로이고, 아니면 원소가 재귀 호출 전에 다음 원소와 교환된다.
하지만 배열에서 두 원소를 교환해도 배열 크기는 바뀌지 않으며, 귀납 가설은 더 작은 인덱스에 대한 재귀 호출이 인수와 같은 크기의 배열을 반환한다고 말한다.
따라서 크기는 변하지 않는다.

이 영어 설명의 정리 문장을 Lean으로 옮기고, 이 장에서 소개한 기법을 사용해 진행하면 기저 사례를 증명하고 귀납 단계에서도 진전을 만들 수 있다.
```anchor insert_sorted_size_eq_0
theorem insert_sorted_size_eq [Ord α] (arr : Array α) (i : Fin arr.size) :
    (insertSorted arr i).size = arr.size := by
  match i with
  | ⟨j, isLt⟩ =>
    induction j with
    | zero => simp [insertSorted]
    | succ j' ih =>
      simp [insertSorted]
```
{anchorName insert_sorted_size_eq_0}`insertSorted`로 단순화한 귀납 단계에서는, {anchorName insert_sorted_size_eq_0}`insertSorted` 내부의 패턴 매치가 드러난다.
```anchorError insert_sorted_size_eq_0
해결되지 않은 목표(unsolved goals)
case succ
α : Type u_1
inst✝ : Ord α
arr : Array α
i : Fin arr.size
j' : Nat
ih : ∀ (isLt : j' < arr.size), (insertSorted arr ⟨j', isLt⟩).size = arr.size
isLt : j' + 1 < arr.size
⊢ (match compare arr[j'] arr[j' + 1] with
    | Ordering.lt => arr
    | Ordering.eq => arr
    | Ordering.gt => insertSorted (arr.swap j' (j' + 1) ⋯ ⋯) ⟨j', ⋯⟩).size =
  arr.size
```
목표에 {kw}`if`나 {kw}`match`가 포함되어 있을 때는, {anchorTerm insert_sorted_size_eq_1}`split` 전술(병합 정렬 정의에 쓰였던 {anchorName splitList (module := Examples.ProgramsProofs.Inequalities)}`splitList` 함수와 혼동하지 말 것)이 제어 흐름(control flow)의 각 경로마다 목표를 하나씩 만든다.
```anchor insert_sorted_size_eq_1
theorem insert_sorted_size_eq [Ord α] (arr : Array α) (i : Fin arr.size) :
    (insertSorted arr i).size = arr.size := by
  match i with
  | ⟨j, isLt⟩ =>
    induction j with
    | zero => simp [insertSorted]
    | succ j' ih =>
      simp [insertSorted]
      split
```
대체로 중요한 것은 어떤 명제가 _어떻게_ 증명되었는지가 아니라 _증명되었다는 사실 자체_ 이므로, Lean의 출력에서는 증명이 보통 {lit}`⋯`로 대체된다.
또한 이 경우 각 새 목표에는 어떤 분기가 그 목표를 만들었는지를 나타내는 가정이 하나 추가되며, 여기서는 그 이름이 {lit}`heq✝`다.
```anchorError insert_sorted_size_eq_1
해결되지 않은 목표(unsolved goals)
case h_1
α : Type u_1
inst✝ : Ord α
arr : Array α
i : Fin arr.size
j' : Nat
ih : ∀ (isLt : j' < arr.size), (insertSorted arr ⟨j', isLt⟩).size = arr.size
isLt : j' + 1 < arr.size
x✝ : Ordering
heq✝ : compare arr[j'] arr[j' + 1] = Ordering.lt
⊢ arr.size = arr.size

case h_2
α : Type u_1
inst✝ : Ord α
arr : Array α
i : Fin arr.size
j' : Nat
ih : ∀ (isLt : j' < arr.size), (insertSorted arr ⟨j', isLt⟩).size = arr.size
isLt : j' + 1 < arr.size
x✝ : Ordering
heq✝ : compare arr[j'] arr[j' + 1] = Ordering.eq
⊢ arr.size = arr.size

case h_3
α : Type u_1
inst✝ : Ord α
arr : Array α
i : Fin arr.size
j' : Nat
ih : ∀ (isLt : j' < arr.size), (insertSorted arr ⟨j', isLt⟩).size = arr.size
isLt : j' + 1 < arr.size
x✝ : Ordering
heq✝ : compare arr[j'] arr[j' + 1] = Ordering.gt
⊢ (insertSorted (arr.swap j' (j' + 1) ⋯ ⋯) ⟨j', ⋯⟩).size = arr.size
```
두 간단한 경우에 대한 증명을 각각 쓰는 대신, {anchorTerm insert_sorted_size_eq_2}`split` 뒤에 {anchorTerm insert_sorted_size_eq_2}`<;> try rfl`을 붙이면 자명한 두 경우가 즉시 사라져, 목표가 하나만 남는다.
```anchor insert_sorted_size_eq_2
theorem insert_sorted_size_eq [Ord α] (arr : Array α) (i : Fin arr.size) :
    (insertSorted arr i).size = arr.size := by
  match i with
  | ⟨j, isLt⟩ =>
    induction j with
    | zero => simp [insertSorted]
    | succ j' ih =>
      simp [insertSorted]
      split <;> try rfl
```
```anchorError insert_sorted_size_eq_2
해결되지 않은 목표(unsolved goals)
case h_3
α : Type u_1
inst✝ : Ord α
arr : Array α
i : Fin arr.size
j' : Nat
ih : ∀ (isLt : j' < arr.size), (insertSorted arr ⟨j', isLt⟩).size = arr.size
isLt : j' + 1 < arr.size
x✝ : Ordering
heq✝ : compare arr[j'] arr[j' + 1] = Ordering.gt
⊢ (insertSorted (arr.swap j' (j' + 1) ⋯ ⋯) ⟨j', ⋯⟩).size = arr.size
```

안타깝게도 이 목표를 증명하기에는 귀납 가설이 충분히 강하지 않다.
귀납 가설은 {anchorName insert_sorted_size_eq_3}`arr`에 대해 {anchorName insert_sorted_size_eq_3}`insertSorted`를 호출하면 크기가 변하지 않는다고 말하지만, 실제 목표는 교환(swap)의 결과에 대해 재귀 호출한 결과가 크기를 바꾸지 않는다는 사실을 보이는 것이다.
이 증명을 완성하려면, 더 작은 인덱스와 함께 {anchorName insert_sorted_size_eq_3}`insertSorted`에 전달되는 _어떤_ 배열에 대해서도 성립하는 귀납 가설이 필요하다.

{anchorTerm insert_sorted_size_eq_3}`induction` 전술의 {anchorTerm insert_sorted_size_eq_3}`generalizing` 옵션을 사용하면 더 강한 귀납 가설을 얻을 수 있다.
이 옵션은 문맥 안의 추가 가정들을 기저 사례, 귀납 가설, 그리고 귀납 단계에서 보일 목표를 생성하는 문장(statement) 쪽으로 옮긴다.
{anchorName insert_sorted_size_eq_3}`arr`에 대해 일반화하면 더 강한 가설이 생긴다.
```anchor insert_sorted_size_eq_3
theorem insert_sorted_size_eq [Ord α] (arr : Array α) (i : Fin arr.size) :
    (insertSorted arr i).size = arr.size := by
  match i with
  | ⟨j, isLt⟩ =>
    induction j generalizing arr with
    | zero => simp [insertSorted]
    | succ j' ih =>
      simp [insertSorted]
      split <;> try rfl
```
그 결과 목표에서는 {anchorName insert_sorted_size_eq_3}`arr`가 귀납 가설 안에서 “모든” 진술의 일부가 된다.
```anchorError insert_sorted_size_eq_3
해결되지 않은 목표(unsolved goals)
case h_3
α : Type u_1
inst✝ : Ord α
j' : Nat
ih : ∀ (arr : Array α) (i : Fin arr.size) (isLt : j' < arr.size), (insertSorted arr ⟨j', isLt⟩).size = arr.size
arr : Array α
i : Fin arr.size
isLt : j' + 1 < arr.size
x✝ : Ordering
heq✝ : compare arr[j'] arr[j' + 1] = Ordering.gt
⊢ (insertSorted (arr.swap j' (j' + 1) ⋯ ⋯) ⟨j', ⋯⟩).size = arr.size
```

:::paragraph
하지만 이 전체 증명은 점점 다루기 어려워지고 있다.
다음 단계는 교환 결과의 길이를 나타내는 변수를 하나 도입하고, 그것이 {anchorTerm insert_sorted_size_eq_3}`arr.size`와 같음을 보인 뒤, 재귀 호출 결과 배열의 길이와도 같음을 보여야 할 것이다.
그다음 이 등식들을 이어 붙여 목표를 증명할 수 있다.
하지만 함수적 귀납법(functional induction)을 사용하는 편이 훨씬 쉽다.
```anchor insert_sorted_size_eq_funInd1
theorem insert_sorted_size_eq [Ord α]
    (arr : Array α) (i : Fin arr.size) :
    (insertSorted arr i).size = arr.size := by
  fun_induction insertSorted with
  | case1 arr isLt => skip
  | case2 arr i isLt this isLt => skip
  | case3 arr i isLt this isEq => skip
  | case4 arr i isLt this isGt ih => skip
```
첫 번째 목표는 인덱스가 {anchorTerm insertSorted}`0`인 경우다.
여기서는 배열을 바꾸지 않으므로, 크기가 바뀌지 않는다는 사실을 증명하는 데 복잡한 단계가 필요 없다.
```anchorError insert_sorted_size_eq_funInd1
해결되지 않은 목표(unsolved goals)
case case1
α : Type u_1
inst✝ : Ord α
arr✝ arr : Array α
isLt : 0 < arr.size
⊢ arr.size = arr.size
```
다음 두 목표는 서로 동일하며, 원소 비교의 {anchorName insertSorted}`.lt`와 {anchorName insertSorted}`.eq` 경우를 다룬다.
로컬 가정 {anchorName insert_sorted_size_eq_funInd1}`isLt`, {anchorName insert_sorted_size_eq_funInd1}`isEq` 덕분에 {anchorTerm insertSorted}`match`의 올바른 분기를 선택할 수 있다.
```anchorError insert_sorted_size_eq_funInd1
해결되지 않은 목표(unsolved goals)
case case2
α : Type u_1
inst✝ : Ord α
arr✝ arr : Array α
i : Nat
isLt✝ : i + 1 < arr.size
this : i < arr.size
isLt : compare arr[i] arr[⟨i.succ, isLt✝⟩] = Ordering.lt
⊢ (match compare arr[i] arr[⟨i.succ, isLt✝⟩] with
    | Ordering.lt => arr
    | Ordering.eq => arr
    | Ordering.gt => insertSorted (arr.swap i (↑⟨i.succ, isLt✝⟩) this ⋯) ⟨i, ⋯⟩).size =
  arr.size
```
```anchorError insert_sorted_size_eq_funInd1
해결되지 않은 목표(unsolved goals)
case case3
α : Type u_1
inst✝ : Ord α
arr✝ arr : Array α
i : Nat
isLt : i + 1 < arr.size
this : i < arr.size
isEq : compare arr[i] arr[⟨i.succ, isLt⟩] = Ordering.eq
⊢ (match compare arr[i] arr[⟨i.succ, isLt⟩] with
    | Ordering.lt => arr
    | Ordering.eq => arr
    | Ordering.gt => insertSorted (arr.swap i (↑⟨i.succ, isLt⟩) this ⋯) ⟨i, ⋯⟩).size =
  arr.size
```
마지막 경우에서는 {anchorTerm insertSorted}`match`가 줄어든 뒤에도, 삽입의 다음 단계가 배열 크기를 보존한다는 사실을 증명하는 작업이 남는다.
특히 귀납 가설은 다음 단계의 크기가 교환 결과 배열의 크기와 같다고 말하지만, 우리가 원하는 결론은 그것이 원래 배열의 크기와 같다는 것이다.
```anchorError insert_sorted_size_eq_funInd1
해결되지 않은 목표(unsolved goals)
case case4
α : Type u_1
inst✝ : Ord α
arr✝ arr : Array α
i : Nat
isLt : i + 1 < arr.size
this : i < arr.size
isGt : compare arr[i] arr[⟨i.succ, isLt⟩] = Ordering.gt
ih : (insertSorted (arr.swap i (↑⟨i.succ, isLt⟩) this ⋯) ⟨i, ⋯⟩).size = (arr.swap i (↑⟨i.succ, isLt⟩) this ⋯).size
⊢ (match compare arr[i] arr[⟨i.succ, isLt⟩] with
    | Ordering.lt => arr
    | Ordering.eq => arr
    | Ordering.gt => insertSorted (arr.swap i (↑⟨i.succ, isLt⟩) this ⋯) ⟨i, ⋯⟩).size =
  arr.size
```
:::

:::paragraph
Lean 라이브러리에는 {anchorName insert_sorted_size_eq_funInd}`Array.size_swap`이라는 정리가 들어 있으며, 이는 배열에서 두 원소를 교환해도 크기는 바뀌지 않는다고 말한다.
기본적으로 {tactic}`grind`는 이 사실을 사용하지 않지만, 한 번 사용하라고 지시하면 네 경우 모두 처리할 수 있다.
```anchor insert_sorted_size_eq_funInd
theorem insert_sorted_size_eq [Ord α]
    (arr : Array α) (i : Fin arr.size) :
    (insertSorted arr i).size = arr.size := by
  fun_induction insertSorted <;> grind [Array.size_swap]
```
:::

:::paragraph
이제 이 증명을 사용해 {anchorName insertionSortLoopSorry}`insertionSortLoop` 안의 {anchorTerm insertionSortLoopSorry}`sorry`를 대체할 수 있다.
특히 이 정리 덕분에 {anchorTerm insertionSortLoop}`grind`가 성공한다.
```anchor insertionSortLoop
def insertionSortLoop [Ord α] (arr : Array α) (i : Nat) : Array α :=
  if h : i < arr.size then
    have : (insertSorted arr ⟨i, h⟩).size - (i + 1) < arr.size - i := by
      grind [insert_sorted_size_eq]
    insertionSortLoop (insertSorted arr ⟨i, h⟩) (i + 1)
  else
    arr
termination_by arr.size - i
```
:::


# 구동 함수(The Driver Function)
%%%
tag := "insertion-sort-driver-function"
%%%

삽입 정렬 자체는 {anchorName insertionSort}`insertionSortLoop`를 호출하며, 배열의 정렬된 구간과 정렬되지 않은 구간을 가르는 인덱스를 {anchorTerm insertionSort}`0`으로 초기화한다.

```anchor insertionSort
def insertionSort [Ord α] (arr : Array α) : Array α :=
   insertionSortLoop arr 0
```

간단한 시험 몇 개만 해 봐도 이 함수가 적어도 노골적으로 틀리지는 않았음을 알 수 있다.
```anchor insertionSortNums
#eval insertionSort #[3, 1, 7, 4]
```
```anchorInfo insertionSortNums
#[1, 3, 4, 7]
```
```anchor insertionSortStrings
#eval insertionSort #[ "quartz", "marble", "granite", "hematite"]
```
```anchorInfo insertionSortStrings
#["granite", "hematite", "marble", "quartz"]
```

# 이것은 정말 삽입 정렬인가?
%%%
tag := "insertion-sort-in-place"
%%%


삽입 정렬은 _정의상_ 제자리(in-place) 정렬 알고리즘이다.
이 알고리즘이 이차 시간(quadratic) 최악 실행 시간에도 불구하고 유용한 이유는, 안정 정렬(stable sorting algorithm)이고 추가 공간을 할당하지 않으며 거의 정렬된 데이터를 효율적으로 처리하기 때문이다.
안쪽 루프의 각 반복이 새 배열을 하나씩 할당한다면, 그 알고리즘은 더는 _진짜_ 삽입 정렬이라고 부를 수 없다.

Lean의 배열 연산, 예를 들어 {anchorName names}`Array.set`과 {anchorName names}`Array.swap`는 해당 배열의 참조 계수(reference count)가 1보다 큰지 확인한다.
그렇다면 배열은 코드의 여러 부분에서 보이고 있다는 뜻이므로 복사되어야 한다.
그렇지 않으면 Lean은 더 이상 순수 함수형 언어(pure functional language)가 아니게 된다.
하지만 참조 계수가 정확히 1이면 그 값을 관찰할 수 있는 다른 곳은 없다.
이 경우 배열 원시 연산은 배열을 제자리에서 변경한다.
프로그램의 다른 부분이 모르는 것은 그 부분을 해치지 않는다.

Lean의 증명 논리(proof logic)는 밑바탕 구현이 아니라 순수 함수형 프로그램의 수준에서 작동한다.
즉, 어떤 프로그램이 불필요하게 데이터를 복사하는지 알아내는 가장 좋은 방법은 실제로 시험하는 것이다.
변경을 원했던 각 지점에 {anchorName dbgTraceIfSharedSig}`dbgTraceIfShared` 호출을 넣으면, 해당 값의 참조가 둘 이상일 때 주어진 메시지가 {lit}`stderr`에 출력된다.

삽입 정렬에서 복사 대신 변경이 일어나지 않을 위험이 있는 곳은 딱 하나뿐이다. 바로 {anchorName names}`Array.swap` 호출이다.
{anchorTerm insertSorted}`arr.swap i' i`를 {anchorTerm InstrumentedInsertionSort (module := Examples.ProgramsProofs.InstrumentedInsertionSort)}`(dbgTraceIfShared "array to swap" arr).swap i' i`로 바꾸면, 프로그램이 배열을 제자리에서 바꾸지 못할 때마다 {lit}`shared RC array to swap`을 출력한다.
하지만 이런 변화는 프로그램의 증명에도 영향을 준다. 이제 추가 함수 호출이 하나 들어 있기 때문이다.
{anchorName dbgTraceIfSharedSig}`dbgTraceIfShared`가 자신의 인수 길이를 보존한다는 로컬 가정(local assumption)을 추가하고, 몇몇 {anchorTerm InstrumentedInsertionSort (module:=Examples.ProgramsProofs.InstrumentedInsertionSort)}`simp` 호출에 이것을 더해 주면 프로그램과 증명을 모두 복구할 수 있다.

계측(instrumentation)된 삽입 정렬 전체 코드는 다음과 같다.
```anchor InstrumentedInsertionSort (module := Examples.ProgramsProofs.InstrumentedInsertionSort)
def insertSorted [Ord α] (arr : Array α) (i : Fin arr.size) : Array α :=
  match i with
  | ⟨0, _⟩ => arr
  | ⟨i' + 1, _⟩ =>
    have : i' < arr.size := by
      omega
    match Ord.compare arr[i'] arr[i] with
    | .lt | .eq => arr
    | .gt =>
      have : (dbgTraceIfShared "array to swap" arr).size = arr.size := by
        simp [dbgTraceIfShared]
      insertSorted
        ((dbgTraceIfShared "array to swap" arr).swap i' i)
        ⟨i', by simp [*]⟩

theorem insert_sorted_size_eq [Ord α] (len : Nat) (i : Nat) :
    (arr : Array α) → (isLt : i < arr.size) → (arr.size = len) →
    (insertSorted arr ⟨i, isLt⟩).size = len := by
  induction i with
  | zero =>
    intro arr isLt hLen
    simp [insertSorted, *]
  | succ i' ih =>
    intro arr isLt hLen
    simp [insertSorted, dbgTraceIfShared]
    split <;> simp [*]

def insertionSortLoop [Ord α] (arr : Array α) (i : Nat) : Array α :=
  if h : i < arr.size then
    have : (insertSorted arr ⟨i, h⟩).size - (i + 1) < arr.size - i := by
      rw [insert_sorted_size_eq arr.size i arr h rfl]
      omega
    insertionSortLoop (insertSorted arr ⟨i, h⟩) (i + 1)
  else
    arr
termination_by arr.size - i

def insertionSort [Ord α] (arr : Array α) : Array α :=
  insertionSortLoop arr 0
```

이 계측이 실제로 동작하는지 확인하려면 약간의 요령이 필요하다.
첫째, Lean 컴파일러는 모든 인수가 컴파일 시점에 알려져 있으면 함수 호출을 매우 공격적으로 최적화해서 없애 버린다.
단순히 큰 배열 하나에 {anchorName InstrumentedInsertionSort (module:=Examples.ProgramsProofs.InstrumentedInsertionSort)}`insertionSort`를 적용하는 프로그램을 쓰는 것만으로는 충분하지 않다. 컴파일된 코드에 정렬된 배열 상수(constant)만 남아 있을 수도 있기 때문이다.
컴파일러가 정렬 루틴 자체를 제거하지 못하게 하려면, 가장 쉬운 방법은 배열을 {anchorName getLines (module:=Examples.ProgramsProofs.InstrumentedInsertionSort)}`stdin`에서 읽어 오게 하는 것이다.
둘째, 컴파일러는 죽은 코드 제거(dead code elimination)를 수행한다.
프로그램에 {kw}`let`을 추가한다고 해서, 그 {kw}`let`으로 묶인 변수가 전혀 사용되지 않으면 실행 코드에 더 많은 참조가 반드시 남는 것은 아니다.
따라서 추가 참조가 완전히 제거되지 않도록, 그 참조가 실제로 어디엔가 사용되게 해야 한다.

계측을 시험하는 첫 단계는 표준 입력에서 줄들의 배열을 읽는 {anchorName getLines (module := Examples.ProgramsProofs.InstrumentedInsertionSort)}`getLines`를 작성하는 것이다.
```anchor getLines (module := Examples.ProgramsProofs.InstrumentedInsertionSort)
def getLines : IO (Array String) := do
  let stdin ← IO.getStdin
  let mut lines : Array String := #[]
  let mut currLine ← stdin.getLine
  while !currLine.isEmpty do
     -- 끝의 줄바꿈(newline)을 제거:
    lines := lines.push (currLine.dropRight 1)
    currLine ← stdin.getLine
  pure lines
```
{anchorName various (module:=Examples.ProgramsProofs.InstrumentedInsertionSort)}`IO.FS.Stream.getLine`은 줄 끝 개행 문자(trailing newline)를 포함한 완전한 한 줄을 반환한다.
파일 끝(end-of-file) 표식에 도달하면 {anchorTerm mains (module:=Examples.ProgramsProofs.InstrumentedInsertionSort)}`""`를 반환한다.

다음으로는 서로 다른 두 개의 {anchorName main (module:=Examples.ProgramsProofs.InstrumentedInsertionSort)}`main` 루틴이 필요하다.
둘 다 정렬할 배열을 표준 입력에서 읽으므로, {anchorName mains (module:=Examples.ProgramsProofs.InstrumentedInsertionSort)}`insertionSort` 호출이 컴파일 시점에 그 반환값으로 치환되지 않는다.
또 둘 다 콘솔에 출력을 하므로, {anchorName insertionSort}`insertionSort` 호출 자체가 완전히 제거되지도 않는다.
하나는 정렬된 배열만 출력하고, 다른 하나는 정렬된 배열과 원래 배열을 모두 출력한다.
두 번째 함수는 {anchorName names}`Array.swap`이 새 배열을 할당해야 했다는 경고를 발생시켜야 한다.
```anchor mains (module := Examples.ProgramsProofs.InstrumentedInsertionSort)
def mainUnique : IO Unit := do
  let lines ← getLines
  for line in insertionSort lines do
    IO.println line

def mainShared : IO Unit := do
  let lines ← getLines
  IO.println "--- 정렬된 줄(Sorted lines): ---"
  for line in insertionSort lines do
    IO.println line

  IO.println ""
  IO.println "--- 원본 데이터(Original data): ---"
  for line in lines do
    IO.println line
```

실제 {anchorName main (module:=Examples.ProgramsProofs.InstrumentedInsertionSort)}`main`은 제공된 명령행 인수(command-line argument)에 따라 이 둘 중 하나를 선택하기만 하면 된다.
```anchor main (module := Examples.ProgramsProofs.InstrumentedInsertionSort)
def main (args : List String) : IO UInt32 := do
  match args with
  | ["--shared"] => mainShared; pure 0
  | ["--unique"] => mainUnique; pure 0
  | _ =>
    IO.println "단일 인수(argument) 하나가 필요합니다. \"--shared\" 또는 \"--unique\" 중 하나를 사용하세요"
    pure 1
```

인수 없이 실행하면 예상한 사용법 정보가 출력된다.
```commands «sort-sharing» "sort-demo"
$ expect -f ./run-usage # sort
단일 인수(argument) 하나가 필요합니다. "--shared" 또는 "--unique" 중 하나를 사용하세요
```

파일 {lit}`test-data`에는 다음 암석들이 들어 있다.
```file «sort-sharing» "sort-demo/test-data"
schist
feldspar
diorite
pumice
obsidian
shale
gneiss
marble
flint
```

계측된 삽입 정렬을 이 암석들에 적용하면, 그것들은 알파벳순으로 출력된다.
```commands «sort-sharing» "sort-demo"
$ sort --unique < test-data
diorite
feldspar
flint
gneiss
marble
obsidian
pumice
schist
shale
```

하지만 원래 배열에 대한 참조를 하나 더 유지하는 버전은 첫 번째 {anchorName names}`Array.swap` 호출에서 {lit}`stderr`로 {lit}`shared RC array to swap` 알림을 출력한다.
```commands «sort-sharing» "sort-demo"
$ sort --shared < test-data
--- 정렬된 줄(Sorted lines): ---
diorite
feldspar
flint
gneiss
marble
obsidian
pumice
schist
shale

--- 원본 데이터(Original data): ---
schist
feldspar
diorite
pumice
obsidian
shale
gneiss
marble
flint
shared RC array to swap
```
{lit}`shared RC` 알림이 한 번만 나타난다는 사실은 배열이 딱 한 번만 복사된다는 뜻이다.
{anchorName names}`Array.swap` 호출로 생긴 복사본 자체는 이미 유일(unique)하므로, 이후에는 더 이상 추가 복사가 필요 없기 때문이다.
명령형 언어(imperative language)에서는 배열을 참조로 넘기기 전에 명시적으로 복사하는 일을 잊어서 미묘한 버그가 생길 수 있다.
{lit}`sort --shared`를 실행할 때 Lean은 프로그램의 순수 함수형 의미를 보존하기 위해 필요한 만큼만 배열을 복사하고, 그 이상은 하지 않는다.


# 변경을 활용할 다른 기회들
%%%
tag := none
%%%

참조가 유일할 때 복사 대신 변경을 사용하는 일은 배열 업데이트 연산자(array update operator)에만 국한되지 않는다.
Lean은 참조 계수가 곧 0이 될 생성자(constructor)도 “재활용(recycle)”하려 시도하며, 새 데이터를 할당하는 대신 그것을 재사용한다.
이는 예를 들어 {anchorName names}`List.map`이, 적어도 아무도 눈치챌 수 없는 경우에는 연결 리스트(linked list)를 제자리에서 바꾼다는 뜻이다.
Lean 코드의 뜨거운 루프(hot loop)를 최적화하는 가장 중요한 단계 중 하나는, 수정되는 데이터가 여러 위치에서 동시에 참조되지 않도록 보장하는 것이다.

# 연습문제
%%%
tag := "insertion-sort-exercises"
%%%


 * 배열을 뒤집는 함수를 작성하라. 입력 배열의 참조 계수가 1일 때 이 함수가 새 배열을 할당하지 않는다는 점을 시험하라.

 * 배열에 대해 병합 정렬 또는 퀵정렬(quicksort) 중 하나를 구현하라. 구현이 종료한다는 것을 증명하고, 예상보다 많은 배열을 할당하지 않는다는 점도 시험하라. 꽤 도전적인 연습문제다.
