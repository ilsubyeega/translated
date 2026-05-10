import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.ProgramsProofs.Inequalities"

#doc (Manual) "더 많은 부등식(More Inequalities)" =>
%%%
tag := "more-inequalities"
%%%

Lean의 내장 증명 자동화(built-in proof automation)는 {anchorName ArrayMapHelperOk (module:=Examples.ProgramsProofs.Arrays)}`arrayMapHelper`와 {anchorName ArrayFindHelper (module:=Examples.ProgramsProofs.Arrays)}`findHelper`가 종료한다는 사실을 확인하기에 충분하다.
각 재귀 호출마다 값이 감소하는 식(expression) 하나만 제공하면 되었기 때문이다.
하지만 Lean의 내장 자동화는 마법이 아니며, 종종 약간의 도움이 필요하다.

# 병합 정렬(Merge Sort)
%%%
tag := "merge-sort"
%%%

종료성 증명(termination proof)이 자명하지 않은 함수의 한 예는 {moduleName}`List`에 대한 병합 정렬(merge sort)이다.
병합 정렬은 두 단계로 이루어진다. 먼저 리스트를 절반으로 나눈다.
그 다음 각 절반을 병합 정렬로 정렬하고, 마지막으로 두 개의 정렬된 리스트를 더 큰 하나의 정렬된 리스트로 결합하는 함수를 사용해 결과를 병합한다.
기저 사례(base case)는 빈 리스트와 원소가 하나뿐인 리스트이며, 이 둘은 이미 정렬된 것으로 본다.

정렬된 두 리스트를 병합하려면 두 가지 기본 경우를 고려해야 한다.
 1. 입력 리스트 중 하나가 비어 있으면, 결과는 다른 리스트다.
 2. 두 리스트가 모두 비어 있지 않다면, 각 리스트의 머리(head)를 비교해야 한다. 함수의 결과는 두 머리 중 더 작은 값 뒤에, 양쪽 리스트의 남은 원소들을 계속 병합한 결과가 오는 형태다.

이 함수는 어느 한쪽 리스트에 대해서도 구조적 재귀(structural recursion)가 아니다.
재귀가 종료하는 이유는 각 재귀 호출에서 두 리스트 중 하나에서 원소 하나가 제거되기 때문이지만, 제거되는 쪽은 어느 리스트든 될 수 있다.
Lean은 내부적으로 이 사실을 사용해 종료성을 증명한다.

```anchor merge
def merge [Ord α] (xs : List α) (ys : List α) : List α :=
  match xs, ys with
  | [], _ => ys
  | _, [] => xs
  | x'::xs', y'::ys' =>
    match Ord.compare x' y' with
    | .lt | .eq => x' :: merge xs' (y' :: ys')
    | .gt => y' :: merge (x'::xs') ys'
```


리스트를 나누는 단순한 방법은 입력 리스트의 각 원소를 두 개의 출력 리스트에 번갈아 넣는 것이다.

```anchor splitList
def splitList (lst : List α) : (List α × List α) :=
  match lst with
  | [] => ([], [])
  | x :: xs =>
    let (a, b) := splitList xs
    (x :: b, a)
```
이 분할 함수는 구조적 재귀다.

병합 정렬은 먼저 기저 사례에 도달했는지 확인한다.
기저 사례라면 입력 리스트를 그대로 돌려주고, 아니라면 입력을 나눈 뒤 각 절반을 정렬한 결과를 병합한다.
```anchor mergeSortNoTerm
def mergeSort [Ord α] (xs : List α) : List α :=
  if h : xs.length < 2 then
    match xs with
    | [] => []
    | [x] => [x]
  else
    let halves := splitList xs
    merge (mergeSort halves.fst) (mergeSort halves.snd)
```
{anchorTerm mergeSortNoTerm}`xs.length < 2`인지 검사하는 {kw}`if`가 도입한 가정 {anchorName mergeSortNoTerm}`h`는 길이가 1보다 긴 리스트를 배제한다는 사실을 Lean의 패턴 매치 컴파일러가 알아낼 수 있으므로, “빠진 경우(missing cases)” 오류는 발생하지 않는다.
하지만 이 프로그램은 실제로 항상 종료함에도 불구하고 구조적 재귀가 아니므로, Lean은 감소하는 측도(decreasing measure)를 자동으로 찾아내지 못한다.
```anchorError mergeSortNoTerm
다음에 대해 종료성(termination)을 보일 수 없습니다
  mergeSort
오류(error)와 함께
구조적 재귀(structural recursion)를 추론하지 못했습니다:
mergeSort의 매개변수 α은 고려하지 않습니다:
  it is unchanged in the recursive calls
mergeSort의 매개변수 #2은 고려하지 않습니다:
  it is unchanged in the recursive calls
매개변수 xs을 사용할 수 없습니다:
  failed to eliminate recursive application
    mergeSort halves.fst


Could not find a decreasing measure.
The basic measures relate at each recursive call as follows:
(<, ≤, =: relation proved, ? all proofs failed, _: no proof attempted)
            xs #1
1) 70:11-31  ?  ?
2) 70:34-54  _  _

#1: xs.length

Please use `termination_by` to specify a decreasing measure.
```
이 함수가 종료하는 이유는 {anchorName mergeSortNoTerm}`splitList`가, 적어도 길이가 2 이상인 리스트에 적용될 때는 항상 입력보다 짧은 리스트들을 반환하기 때문이다.
따라서 {anchorTerm mergeSortNoTerm}`halves.fst`와 {anchorTerm mergeSortNoTerm}`halves.snd`의 길이는 모두 {anchorName mergeSortNoTerm}`xs`의 길이보다 작다.
이 사실은 {kw}`termination_by` 절로 표현할 수 있다.
```anchor mergeSortGottaProveIt
def mergeSort [Ord α] (xs : List α) : List α :=
  if h : xs.length < 2 then
    match xs with
    | [] => []
    | [x] => [x]
  else
    let halves := splitList xs
    merge (mergeSort halves.fst) (mergeSort halves.snd)
termination_by xs.length
```
이 절을 추가하면 오류 메시지가 바뀐다.
이제 Lean은 함수가 구조적 재귀가 아니라고 불평하는 대신, {lit}`(splitList xs).fst.length < xs.length`를 자동으로 증명하지 못했다고 지적한다.
```anchorError mergeSortGottaProveIt
종료성(termination)을 증명하지 못했습니다. 가능한 해결책은 다음과 같습니다:
  - 남아 있는 목표를 증명하기 위해 `have` 식(expressions)을 사용하세요
  - 다른 잘 기초화된 관계(well-founded relation)를 지정하려면 `termination_by`를 사용하세요
  - 이런 종류의 목표를 처리할 자신만의 전술(tactic)을 지정하려면 `decreasing_by`를 사용하세요
α : Type u_1
xs : List α
h : ¬xs.length < 2
halves : List α × List α := splitList xs
⊢ (splitList xs).fst.length < xs.length
```

# 리스트를 나누면 더 짧아진다
%%%
tag := "splitting-shortens"
%%%

{lit}`(splitList xs).snd.length < xs.length`도 역시 증명해야 한다.
{anchorName splitList}`splitList`는 원소를 두 리스트 사이에 번갈아 분배하므로, 두 명제를 한꺼번에 증명하는 편이 가장 쉽다. 그래야 증명의 구조가 {anchorName splitList}`splitList`를 구현한 알고리즘을 그대로 따를 수 있기 때문이다.
즉, {anchorTerm splitList_shorter_bad_ty}`∀(lst : List α), (splitList lst).fst.length < lst.length ∧ (splitList lst).snd.length < lst.length`를 증명하는 것이 가장 자연스럽다.

하지만 안타깝게도 이 진술은 거짓이다.
특히 {anchorTerm splitListEmpty}`splitList []`는 {anchorTerm splitListEmpty}`([], [])`이다.
두 출력 리스트의 길이는 모두 {anchorTerm ArrayMap (module:=Examples.ProgramsProofs.Arrays)}`0`인데, 이것은 입력 리스트 길이인 {anchorTerm ArrayMap (module:=Examples.ProgramsProofs.Arrays)}`0`보다 작지 않다.
마찬가지로 {anchorTerm splitListOne}`splitList ["basalt"]`는 {anchorTerm splitListOne}`(["basalt"], [])`로 계산되며, {anchorTerm splitListOne}`["basalt"]`는 자기 자신보다 짧지 않다.
하지만 {anchorTerm splitListTwo}`splitList ["basalt", "granite"]`는 {anchorTerm splitListTwo}`(["basalt"], ["granite"])`로 계산되고, 이 두 출력 리스트는 모두 입력 리스트보다 짧다.

사실 출력 리스트들의 길이는 항상 입력 리스트 길이보다 작거나 같고, 입력 리스트에 원소가 적어도 두 개 있을 때만 엄격하게(strictly) 더 짧다.
먼저 전자의 진술을 증명한 뒤, 이를 바탕으로 후자의 진술로 확장하는 것이 가장 쉽다.
정리 문장부터 시작하자.
```anchor splitList_shorter_le0
theorem splitList_shorter_le (lst : List α) :
    (splitList lst).fst.length ≤ lst.length ∧
      (splitList lst).snd.length ≤ lst.length := by
  skip
```
```anchorError splitList_shorter_le0
해결되지 않은 목표(unsolved goals)
α : Type u_1
lst : List α
⊢ (splitList lst).fst.length ≤ lst.length ∧ (splitList lst).snd.length ≤ lst.length
```
{anchorName splitList}`splitList`는 리스트에 대해 구조적 재귀를 하므로, 이 증명도 귀납법(induction)을 사용해야 한다.
{anchorName splitList}`splitList`의 구조적 재귀는 귀납 증명과 완벽하게 맞아떨어진다. 귀납의 기저 사례는 재귀의 기저 사례와 대응하고, 귀납 단계는 재귀 호출과 대응한다.
{kw}`induction` 전술은 두 목표를 만든다.
```anchor splitList_shorter_le1a
theorem splitList_shorter_le (lst : List α) :
    (splitList lst).fst.length ≤ lst.length ∧
      (splitList lst).snd.length ≤ lst.length := by
  induction lst with
  | nil => skip
  | cons x xs ih => skip
```
```anchorError splitList_shorter_le1a
해결되지 않은 목표(unsolved goals)
case nil
α : Type u_1
⊢ (splitList []).fst.length ≤ [].length ∧ (splitList []).snd.length ≤ [].length
```
```anchorError splitList_shorter_le1b
해결되지 않은 목표(unsolved goals)
case cons
α : Type u_1
x : α
xs : List α
ih : (splitList xs).fst.length ≤ xs.length ∧ (splitList xs).snd.length ≤ xs.length
⊢ (splitList (x :: xs)).fst.length ≤ (x :: xs).length ∧ (splitList (x :: xs)).snd.length ≤ (x :: xs).length
```

{anchorName splitList_shorter_le2}`nil` 경우의 목표는, 빈 리스트 길이는 빈 리스트 길이 이하라는 사실 때문에, 단순화기(simplifier)에게 {anchorName splitList}`splitList` 정의를 전개하라고 시키면 증명된다.
마찬가지로 {anchorName splitList}`splitList`를 사용해 {anchorName splitList_shorter_le2}`cons` 경우를 단순화하면, 목표 안의 길이들 둘레에 {anchorName various}`Nat.succ`가 나타난다.
```anchor splitList_shorter_le2
theorem splitList_shorter_le (lst : List α) :
    (splitList lst).fst.length ≤ lst.length ∧
      (splitList lst).snd.length ≤ lst.length := by
  induction lst with
  | nil => simp [splitList]
  | cons x xs ih =>
    simp [splitList]
```
```anchorError splitList_shorter_le2
해결되지 않은 목표(unsolved goals)
case cons
α : Type u_1
x : α
xs : List α
ih : (splitList xs).fst.length ≤ xs.length ∧ (splitList xs).snd.length ≤ xs.length
⊢ (splitList xs).snd.length ≤ xs.length ∧ (splitList xs).fst.length ≤ xs.length + 1
```
이는 {anchorName various}`List.length` 호출이 리스트 {anchorTerm splitList}`x :: xs`의 머리를 소비하여, 입력 리스트 길이와 첫 번째 출력 리스트 길이 둘 모두에서 {anchorName various}`Nat.succ`를 만들어 내기 때문이다.

Lean에서 {anchorTerm various}`A ∧ B`라고 쓰는 것은 {anchorTerm various}`And A B`의 약식 표현이다.
{anchorName And}`And`는 {anchorTerm And}`Prop` 우주(universe)에 속한 구조체(structure) 타입이다.

```anchor And
structure And (a b : Prop) : Prop where
  intro ::
  left : a
  right : b
```
즉, {anchorTerm various}`A ∧ B`의 증명은 {anchorName AndUse}`And.intro` 생성자에 {anchorName AndUse}`A`의 증명을 {anchorName And}`left` 필드로, {anchorName AndUse}`B`의 증명을 {anchorName And}`right` 필드로 넣은 것이다.

{kw}`cases` 전술은 자료형(datatype)의 각 생성자, 혹은 명제의 가능한 각 증거를 차례대로 고려하게 해 준다.
이는 재귀 없는 {kw}`match` 식에 해당한다.
구조체에 {kw}`cases`를 사용하면 구조체가 분해되고, 각 필드에 대한 가정이 하나씩 추가된다. 이는 패턴 매치 표현식이 프로그램에서 구조체의 필드를 꺼내 쓰는 방식과 같다.
구조체는 생성자가 하나뿐이므로, 구조체에 대해 {kw}`cases`를 써도 목표가 더 생기지는 않는다.

{anchorName splitList_shorter_le3}`ih`는 {lit}`List.length (splitList xs).fst ≤ List.length xs ∧ List.length (splitList xs).snd ≤ List.length xs`의 증명이므로, {anchorTerm splitList_shorter_le3}`cases ih`를 사용하면 {lit}`List.length (splitList xs).fst ≤ List.length xs`라는 가정과 {lit}`List.length (splitList xs).snd ≤ List.length xs`라는 가정을 각각 얻게 된다.
```anchor splitList_shorter_le3
theorem splitList_shorter_le (lst : List α) :
    (splitList lst).fst.length ≤ lst.length ∧
      (splitList lst).snd.length ≤ lst.length := by
  induction lst with
  | nil => simp [splitList]
  | cons x xs ih =>
    simp [splitList]
    cases ih
```
```anchorError splitList_shorter_le3
해결되지 않은 목표(unsolved goals)
case cons.intro
α : Type u_1
x : α
xs : List α
left✝ : (splitList xs).fst.length ≤ xs.length
right✝ : (splitList xs).snd.length ≤ xs.length
⊢ (splitList xs).snd.length ≤ xs.length ∧ (splitList xs).fst.length ≤ xs.length + 1
```

증명의 목표 역시 {anchorName AndUse}`And`이므로, {kw}`constructor` 전술을 사용해 {anchorName AndUse}`And.intro`를 적용할 수 있다. 그러면 각 인수에 대한 목표가 하나씩 생긴다.
```anchor splitList_shorter_le4
theorem splitList_shorter_le (lst : List α) :
    (splitList lst).fst.length ≤ lst.length ∧
      (splitList lst).snd.length ≤ lst.length := by
  induction lst with
  | nil => simp [splitList]
  | cons x xs ih =>
    simp [splitList]
    cases ih
    constructor
```
```anchorError splitList_shorter_le4
해결되지 않은 목표(unsolved goals)
case cons.intro.left
α : Type u_1
x : α
xs : List α
left✝ : (splitList xs).fst.length ≤ xs.length
right✝ : (splitList xs).snd.length ≤ xs.length
⊢ (splitList xs).snd.length ≤ xs.length

case cons.intro.right
α : Type u_1
x : α
xs : List α
left✝ : (splitList xs).fst.length ≤ xs.length
right✝ : (splitList xs).snd.length ≤ xs.length
⊢ (splitList xs).fst.length ≤ xs.length + 1
```

{anchorTerm splitList_shorter_le5}`left` 목표는 가정 {lit}`left✝`와 완전히 같으므로, {kw}`assumption` 전술로 처리할 수 있다.
```anchor splitList_shorter_le5
theorem splitList_shorter_le (lst : List α) :
    (splitList lst).fst.length ≤ lst.length ∧
      (splitList lst).snd.length ≤ lst.length := by
  induction lst with
  | nil => simp [splitList]
  | cons x xs ih =>
    simp [splitList]
    cases ih
    constructor
    case left => assumption
```
```anchorError splitList_shorter_le5
해결되지 않은 목표(unsolved goals)
case cons.intro.right
α : Type u_1
x : α
xs : List α
left✝ : (splitList xs).fst.length ≤ xs.length
right✝ : (splitList xs).snd.length ≤ xs.length
⊢ (splitList xs).fst.length ≤ xs.length + 1
```


{anchorTerm splitList_shorter_le}`right` 목표는 가정 {lit}`right✝`와 비슷하지만, 목표 쪽은 입력 리스트 길이에만 {anchorTerm le_succ_of_le}`+ 1`이 붙어 있다는 점이 다르다.
이제 그 부등식을 증명할 차례다.

## 더 큰 쪽에 1 더하기
%%%
tag := "le-succ-of-le"
%%%

{anchorName splitList_shorter_le}`splitList_shorter_le`를 증명하려면 {anchorTerm le_succ_of_le_statement}`∀(n m : Nat), n ≤ m → n ≤ m + 1`이라는 부등식이 필요하다.
들어오는 가정 {anchorTerm le_succ_of_le_statement}`n ≤ m`은 본질적으로 {anchorName le_succ_of_le_statement}`n`과 {anchorName le_succ_of_le_statement}`m` 사이 차이를 {anchorName le_succ_of_le_apply}`Nat.le.step` 생성자 개수로 추적한다.
따라서 증명은 기저 사례(base case)에서 {anchorName le_succ_of_le_apply}`Nat.le.step`을 하나 더 추가해야 한다.

처음 정리 문장은 다음과 같다.
```anchor le_succ_of_le0
theorem Nat.le_succ_of_le : n ≤ m → n ≤ m + 1 := by
  skip
```
```anchorError le_succ_of_le0
해결되지 않은 목표(unsolved goals)
n m : Nat
⊢ n ≤ m → n ≤ m + 1
```

첫 단계는 {anchorTerm le_succ_of_le1}`n ≤ m`이라는 가정에 이름을 붙여 도입하는 것이다.
```anchor le_succ_of_le1
theorem Nat.le_succ_of_le : n ≤ m → n ≤ m + 1 := by
  intro h
```
```anchorError le_succ_of_le1
해결되지 않은 목표(unsolved goals)
n m : Nat
h : n ≤ m
⊢ n ≤ m + 1
```

이 증명은 이 가정 자체에 대한 귀납법으로 진행한다.
```anchor le_succ_of_le2a
theorem Nat.le_succ_of_le : n ≤ m → n ≤ m + 1 := by
  intro h
  induction h with
  | refl => skip
  | step _ ih => skip
```
{anchorName le_succ_of_le2a}`refl` 경우에서는, 즉 {lit}`n = m`인 경우 목표는 {lit}`n ≤ n + 1`을 증명하는 것이다.
```anchorError le_succ_of_le2a
해결되지 않은 목표(unsolved goals)
case refl
n m : Nat
⊢ n ≤ n + 1
```
{anchorName le_succ_of_le2b}`step` 경우에서는, {anchorTerm le_succ_of_le2b}`n ≤ m`이라고 가정하고 {anchorTerm le_succ_of_le2b}`n ≤ m + 1`을 증명해야 한다.
```anchorError le_succ_of_le2b
해결되지 않은 목표(unsolved goals)
case step
n m m✝ : Nat
a✝ : n.le m✝
ih : n ≤ m✝ + 1
⊢ n ≤ m✝.succ + 1
```

{anchorName le_succ_of_le3}`refl` 경우에서는 {anchorName le_succ_of_le3}`step` 생성자를 적용할 수 있다.
```anchor le_succ_of_le3
theorem Nat.le_succ_of_le : n ≤ m → n ≤ m + 1 := by
  intro h
  induction h with
  | refl => constructor
  | step _ ih => skip
```
```anchorError le_succ_of_le3
해결되지 않은 목표(unsolved goals)
case refl.a
n m : Nat
⊢ n.le n
```
{anchorName Nat.le_ctors}`step` 다음에는 {anchorName Nat.le_ctors}`refl`을 사용할 수 있으므로, {anchorName le_succ_of_le4}`step` 경우의 목표만 남는다.
```anchor le_succ_of_le4
theorem Nat.le_succ_of_le : n ≤ m → n ≤ m + 1 := by
  intro h
  induction h with
  | refl => constructor; constructor
  | step _ ih => skip
```
```anchorError le_succ_of_le4
해결되지 않은 목표(unsolved goals)
case step
n m m✝ : Nat
a✝ : n.le m✝
ih : n ≤ m✝ + 1
⊢ n ≤ m✝.succ + 1
```

귀납 단계에서는 {anchorName Nat.le_ctors}`step` 생성자를 적용하면 목표가 귀납 가설로 바뀐다.
```anchor le_succ_of_le5
theorem Nat.le_succ_of_le : n ≤ m → n ≤ m + 1 := by
  intro h
  induction h with
  | refl => constructor; constructor
  | step _ ih => constructor
```
```anchorError le_succ_of_le5
해결되지 않은 목표(unsolved goals)
case step.a
n m m✝ : Nat
a✝ : n.le m✝
ih : n ≤ m✝ + 1
⊢ n.le (m✝ + 1)
```

최종 증명은 다음과 같다.

```anchor le_succ_of_le
theorem Nat.le_succ_of_le : n ≤ m → n ≤ m + 1 := by
  intro h
  induction h with
  | refl => constructor; constructor
  | step => constructor; assumption
```

내부에서 실제로 무엇이 일어나는지 더 분명히 보이게 하려면, 어떤 생성자를 적용하는지 명시적으로 보여 주는 {kw}`apply`와 {kw}`exact` 전술을 사용할 수 있다.
{kw}`apply` 전술은 반환 타입(return type)이 현재 목표와 맞는 함수나 생성자를 적용해 목표를 해결하려 시도하며, 제공되지 않은 각 인수에 대해 새 목표를 만든다.
반면 {kw}`exact`는 새 목표가 하나라도 필요하면 실패한다.

```anchor le_succ_of_le_apply
theorem Nat.le_succ_of_le : n ≤ m → n ≤ m + 1 := by
  intro h
  induction h with
  | refl => apply Nat.le.step; exact Nat.le.refl
  | step _ ih => apply Nat.le.step; exact ih
```

이 증명은 더 짧게 골프칠 수도 있다.

```anchor le_succ_of_le_golf
theorem Nat.le_succ_of_le (h : n ≤ m) : n ≤ m + 1:= by
  induction h <;> repeat (first | constructor | assumption)
```
이 짧은 전술 스크립트에서는 {kw}`induction`이 만든 두 목표를 모두 {anchorTerm le_succ_of_le_golf}`repeat (first | constructor | assumption)`으로 처리한다.
전술 {lit}`first | T1 | T2 | ... | Tn`은 {lit}`T1`부터 {lit}`Tn`까지 차례대로 시도해, 가장 먼저 성공하는 전술을 사용하라는 뜻이다.
즉, {anchorTerm le_succ_of_le_golf}`repeat (first | constructor | assumption)`은 가능한 한 생성자를 계속 적용한 뒤, 마지막으로 가정으로 목표를 해결하려 시도한다.

선형 산술(linear arithmetic) 해결기를 포함하는 {tactic}`grind`를 사용하면 증명을 더 짧게 만들 수 있다.

```anchor le_succ_of_le_grind
theorem Nat.le_succ_of_le (h : n ≤ m) : n ≤ m + 1:= by
  grind
```

마지막으로 이 증명은 재귀 함수(recursive function)로도 쓸 수 있다.

```anchor le_succ_of_le_recursive
theorem Nat.le_succ_of_le : n ≤ m → n ≤ m + 1
  | .refl => .step .refl
  | .step h => .step (Nat.le_succ_of_le h)
```

각 증명 스타일은 서로 다른 상황에서 적절할 수 있다.
상세한 증명 스크립트는 초보자가 코드를 읽을 가능성이 있거나, 증명의 각 단계가 어떤 통찰(insight)을 제공하는 경우에 유용하다.
짧고 자동화가 많은 증명 스크립트는 정의나 자료형이 조금 바뀌더라도 자동화가 유연하고 강건한 경우가 많기 때문에, 대체로 유지보수가 더 쉽다.

재귀 함수 버전은 보통 수학적 증명의 관점에서 이해하기도 더 어렵고 유지보수도 더 어렵지만, 상호작용 정리 증명(interactive theorem proving)을 처음 배우는 프로그래머에게는 유용한 다리 역할을 할 수 있다.

## 증명 마무리하기
%%%
tag := "finishing-splitList-shorter-proof"
%%%

이제 두 보조 정리(helper theorem)를 모두 증명했으니, {anchorName splitList_shorter_le5}`splitList_shorter_le`의 나머지는 빠르게 끝낼 수 있다.
현재 증명 상태에는 목표가 하나만 남아 있다.
```anchorError splitList_shorter_le5
해결되지 않은 목표(unsolved goals)
case cons.intro.right
α : Type u_1
x : α
xs : List α
left✝ : (splitList xs).fst.length ≤ xs.length
right✝ : (splitList xs).snd.length ≤ xs.length
⊢ (splitList xs).fst.length ≤ xs.length + 1
```

{anchorName splitList_shorter_le}`Nat.le_succ_of_le`와 가정 {lit}`right✝`를 함께 사용하면 증명이 끝난다.

```anchor splitList_shorter_le
theorem splitList_shorter_le (lst : List α) :
    (splitList lst).fst.length ≤ lst.length ∧
      (splitList lst).snd.length ≤ lst.length := by
  induction lst with
  | nil => simp [splitList]
  | cons x xs ih =>
    simp [splitList]
    cases ih
    constructor
    case left => assumption
    case right =>
      apply Nat.le_succ_of_le
      assumption
```

다음 단계는 병합 정렬이 종료한다는 사실을 증명하는 데 실제로 필요한 정리, 즉 리스트 길이가 적어도 2이면 그것을 나눈 두 결과가 모두 엄격히 더 짧다는 명제로 돌아가는 것이다.
```anchor splitList_shorter_start
theorem splitList_shorter (lst : List α) (_ : lst.length ≥ 2) :
    (splitList lst).fst.length < lst.length ∧
      (splitList lst).snd.length < lst.length := by
  skip
```
```anchorError splitList_shorter_start
해결되지 않은 목표(unsolved goals)
α : Type u_1
lst : List α
x✝ : lst.length ≥ 2
⊢ (splitList lst).fst.length < lst.length ∧ (splitList lst).snd.length < lst.length
```
패턴 매칭(pattern matching)은 프로그램에서와 마찬가지로 전술 스크립트 안에서도 잘 작동한다.
{anchorName splitList_shorter_1}`lst`에는 적어도 두 개의 원소가 있으므로, {kw}`match`를 사용해 이를 드러낼 수 있으며, 이 과정은 의존적 패턴 매칭을 통해 타입도 함께 정제(refine)한다.
```anchor splitList_shorter_1
theorem splitList_shorter (lst : List α) (_ : lst.length ≥ 2) :
    (splitList lst).fst.length < lst.length ∧
      (splitList lst).snd.length < lst.length := by
  match lst with
  | x :: y :: xs =>
    skip
```
```anchorError splitList_shorter_1
해결되지 않은 목표(unsolved goals)
α : Type u_1
lst : List α
x y : α
xs : List α
x✝ : (x :: y :: xs).length ≥ 2
⊢ (splitList (x :: y :: xs)).fst.length < (x :: y :: xs).length ∧
  (splitList (x :: y :: xs)).snd.length < (x :: y :: xs).length
```
{anchorName splitList}`splitList`를 사용해 단순화하면 {anchorName splitList_shorter_2}`x`, {anchorName splitList_shorter_2}`y`가 사라지고, 계산된 리스트 길이들에는 각각 {anchorTerm le_succ_of_le}`+ 1`이 붙는다.
```anchor splitList_shorter_2
theorem splitList_shorter (lst : List α) (_ : lst.length ≥ 2) :
    (splitList lst).fst.length < lst.length ∧
      (splitList lst).snd.length < lst.length := by
  match lst with
  | x :: y :: xs =>
    simp [splitList]
```
```anchorError splitList_shorter_2
해결되지 않은 목표(unsolved goals)
α : Type u_1
lst : List α
x y : α
xs : List α
x✝ : (x :: y :: xs).length ≥ 2
⊢ (splitList xs).fst.length < xs.length + 1 ∧ (splitList xs).snd.length < xs.length + 1
```
{anchorTerm splitList_shorter_2b}`simp` 대신 {anchorTerm splitList_shorter_2b}`simp +arith`를 사용하면 이 {anchorTerm le_succ_of_le}`+ 1`들이 사라진다. {anchorTerm splitList_shorter_2b}`simp +arith`는 {anchorTerm Nat.lt_imp}`n + 1 < m + 1`이면 {anchorTerm Nat.lt_imp}`n < m`이라는 사실을 활용하기 때문이다.
```anchor splitList_shorter_2b
theorem splitList_shorter (lst : List α) (_ : lst.length ≥ 2) :
    (splitList lst).fst.length < lst.length ∧
      (splitList lst).snd.length < lst.length := by
  match lst with
  | x :: y :: xs =>
    simp +arith [splitList]
```
```anchorError splitList_shorter_2b
해결되지 않은 목표(unsolved goals)
α : Type u_1
lst : List α
x y : α
xs : List α
x✝ : (x :: y :: xs).length ≥ 2
⊢ (splitList xs).fst.length ≤ xs.length ∧ (splitList xs).snd.length ≤ xs.length
```
이제 목표는 {anchorName splitList_shorter}`splitList_shorter_le`와 정확히 맞으므로, 이를 사용해 증명을 마무리할 수 있다.

```anchor splitList_shorter
theorem splitList_shorter (lst : List α) (_ : lst.length ≥ 2) :
    (splitList lst).fst.length < lst.length ∧
      (splitList lst).snd.length < lst.length := by
  match lst with
  | x :: y :: xs =>
    simp +arith [splitList]
    apply splitList_shorter_le
```

{anchorName mergeSort}`mergeSort`의 종료성을 증명하는 데 필요한 사실들은 이렇게 얻은 {anchorName AndUse}`And` 값에서 꺼낼 수 있다.

```anchor splitList_shorter_sides
theorem splitList_shorter_fst (lst : List α) (h : lst.length ≥ 2) :
    (splitList lst).fst.length < lst.length :=
  splitList_shorter lst h |>.left

theorem splitList_shorter_snd (lst : List α) (h : lst.length ≥ 2) :
    (splitList lst).snd.length < lst.length :=
  splitList_shorter lst h |>.right
```

## 더 간단한 증명
%%%
tag := "splitList-shorter-le-simpler-proof"
%%%


:::paragraph
보통의 귀납법 대신 함수적 귀납법(functional induction)을 사용하면 {anchorName splitList_shorter_le_funInd1}`splitList_shorter_le`를 증명할 수 있다. 그러면 {anchorName splitList}`splitList`의 각 분기(branch)에 대해 경우(case)가 하나씩 생긴다.
```anchor splitList_shorter_le_funInd1
theorem splitList_shorter_le (lst : List α) :
    (splitList lst).fst.length ≤ lst.length ∧
      (splitList lst).snd.length ≤ lst.length := by
  fun_induction splitList with
  | case1 => skip
  | case2 x xs a b splitEq ih => skip
```
첫 번째 경우는 {anchorName splitList}`splitList`의 기저 사례와 대응한다.
{anchorName splitList}`splitList`의 _두_ 적용이 모두 이 첫 번째 분기의 결과로 치환되어 있다.
```anchorError splitList_shorter_le_funInd1
해결되지 않은 목표(unsolved goals)
case case1
α : Type u_1
⊢ ([], []).fst.length ≤ [].length ∧ ([], []).snd.length ≤ [].length
```
두 번째 경우는 {anchorName splitList}`splitList`의 재귀 분기와 대응한다.
귀납 가설 외에도, {anchorName splitList}`splitList` 안의 {anchorTerm splitList}`let` 값이 하나의 가정으로 추적된다.
```anchorError splitList_shorter_le_funInd1
해결되지 않은 목표(unsolved goals)
case case2
α : Type u_1
x : α
xs a b : List α
splitEq : splitList xs = (a, b)
ih : (splitList xs).fst.length ≤ xs.length ∧ (splitList xs).snd.length ≤ xs.length
⊢ (x :: b, a).fst.length ≤ (x :: xs).length ∧ (x :: b, a).snd.length ≤ (x :: xs).length
```
:::

두 번째 경우는 약간 복잡해 보이지만, 증명을 끝내는 데 필요한 모든 것이 이미 들어 있다.
실제로 {tactic}`grind`는 두 목표를 모두 즉시 증명할 수 있다.
```anchor splitList_shorter_le_funInd2
theorem splitList_shorter_le (lst : List α) :
    (splitList lst).fst.length ≤ lst.length ∧
      (splitList lst).snd.length ≤ lst.length := by
  fun_induction splitList <;> grind
```

# 병합 정렬은 종료한다
%%%
tag := "merge-sort-terminates"
%%%

병합 정렬에는 재귀 호출이 두 개 있는데, 각각 {anchorName splitList}`splitList`가 반환한 두 부분 리스트(sub-list)에 대한 것이다.
각 재귀 호출에서는, 전달되는 리스트 길이가 입력 리스트 길이보다 더 짧다는 증명이 필요하다.
보통 종료성 증명은 두 단계로 쓰는 것이 편리하다. 먼저 Lean이 종료성을 확인하는 데 필요한 명제(proposition)들을 적어 두고, 그 다음 그것들을 증명하는 것이다.
그렇지 않으면, 많은 노력을 들여 명제들을 증명해 놓고도 그것이 실제로는 재귀 호출이 더 작은 입력에 대해 일어난다는 사실을 보이기에 정확히 맞지 않는다는 걸 나중에 알게 될 수 있다.

{lit}`sorry` 전술은 거짓 목표라도 포함해 어떤 목표든 증명할 수 있다.
실전 코드(production code)나 최종 증명(final proof)에 쓰라고 있는 것은 아니지만, 증명이나 프로그램의 윤곽을 미리 “스케치”하는 데는 편리하다.
{lit}`sorry`를 사용한 정의나 정리에는 모두 경고(warning)가 붙는다.

{lit}`sorry`를 사용한 {anchorName mergeSortSorry}`mergeSort` 종료성 논증의 초기 스케치는, Lean이 증명하지 못한 목표를 {kw}`have` 식(expression)으로 옮겨 적는 방식으로 작성할 수 있다.
Lean에서 {kw}`have`는 {kw}`let`과 비슷하다.
{kw}`have`를 사용할 때 이름은 선택 사항이다.
보통 {kw}`let`은 흥미로운 값을 가리키는 이름을 정의할 때 사용하고, {kw}`have`는 배열 조회가 범위 안에 있는지, 혹은 함수가 종료하는지에 대한 증거를 Lean이 탐색할 때 사용할 수 있는 명제를 로컬하게 증명할 때 사용한다.
```anchor mergeSortSorry
def mergeSort [Ord α] (xs : List α) : List α :=
  if h : xs.length < 2 then
    match xs with
    | [] => []
    | [x] => [x]
  else
    let halves := splitList xs
    have : halves.fst.length < xs.length := by
      sorry
    have : halves.snd.length < xs.length := by
      sorry
    merge (mergeSort halves.fst) (mergeSort halves.snd)
termination_by xs.length
```
경고는 이름 {anchorName mergeSortSorry}`mergeSort`에 붙는다.
```anchorWarning mergeSortSorry
선언(declaration)이 'sorry'를 사용합니다
```
오류가 없다는 사실은, 제안한 명제들만으로 종료성을 확립하기에 충분하다는 뜻이다.

이제 보조 정리(helper theorem)를 적용해 실제 증명을 시작할 수 있다.
```anchor mergeSortNeedsGte
def mergeSort [Ord α] (xs : List α) : List α :=
  if h : xs.length < 2 then
    match xs with
    | [] => []
    | [x] => [x]
  else
    let halves := splitList xs
    have : halves.fst.length < xs.length := by
      apply splitList_shorter_fst
    have : halves.snd.length < xs.length := by
      apply splitList_shorter_snd
    merge (mergeSort halves.fst) (mergeSort halves.snd)
termination_by xs.length
```
하지만 두 증명은 모두 실패한다. {anchorName mergeSortNeedsGte}`splitList_shorter_fst`와 {anchorName mergeSortNeedsGte}`splitList_shorter_snd`가 둘 다 {anchorTerm mergeSortGteStarted}`xs.length ≥ 2`의 증명을 요구하기 때문이다.
```anchorError mergeSortNeedsGte
해결되지 않은 목표(unsolved goals)
case h
α : Type ?u.80367
inst✝ : Ord α
xs : List α
h : ¬xs.length < 2
halves : List α × List α := ⋯
⊢ xs.length ≥ 2
```
이것만 추가하면 충분한지 확인하려면, {lit}`sorry`를 넣은 뒤 오류가 있는지 살펴보면 된다.
```anchor mergeSortGteStarted
def mergeSort [Ord α] (xs : List α) : List α :=
  if h : xs.length < 2 then
    match xs with
    | [] => []
    | [x] => [x]
  else
    let halves := splitList xs
    have : xs.length ≥ 2 := by sorry
    have : halves.fst.length < xs.length := by
      apply splitList_shorter_fst
      assumption
    have : halves.snd.length < xs.length := by
      apply splitList_shorter_snd
      assumption
    merge (mergeSort halves.fst) (mergeSort halves.snd)
termination_by xs.length
```
이번에도 경고만 있고 오류는 없다.
```anchorWarning mergeSortGteStarted
선언(declaration)이 'sorry'를 사용합니다
```

사용할 만한 가정이 하나 있다. 바로 {kw}`if`에서 온 {lit}`h : ¬List.length xs < 2`다.
분명히 {anchorTerm mergeSort}`xs.length < 2`가 성립하지 않는다면, {anchorTerm mergeSort}`xs.length ≥ 2`다.
{anchorTerm mergeSort}`grind` 전술이 이 목표를 해결하며, 프로그램은 이제 완성된다.

```anchor mergeSort
def mergeSort [Ord α] (xs : List α) : List α :=
  if h : xs.length < 2 then
    match xs with
    | [] => []
    | [x] => [x]
  else
    let halves := splitList xs
    have : xs.length ≥ 2 := by
      grind
    have : halves.fst.length < xs.length := by
      apply splitList_shorter_fst
      assumption
    have : halves.snd.length < xs.length := by
      apply splitList_shorter_snd
      assumption
    merge (mergeSort halves.fst) (mergeSort halves.snd)
termination_by xs.length
```

이 함수는 예제로 시험해 볼 수 있다.
```anchor mergeSortRocks
#eval mergeSort ["soapstone", "geode", "mica", "limestone"]
```
```anchorInfo mergeSortRocks
["geode", "limestone", "mica", "soapstone"]
```
```anchor mergeSortNumbers
#eval mergeSort [5, 3, 22, 15]
```
```anchorInfo mergeSortNumbers
[3, 5, 15, 22]
```

# 반복적 뺄셈으로서의 나눗셈
%%%
tag := "division-as-iterated-subtraction"
%%%

곱셈이 반복 덧셈(iterated addition)이고 거듭제곱이 반복 곱셈(iterated multiplication)인 것처럼, 나눗셈도 반복 뺄셈(iterated subtraction)으로 이해할 수 있다.
{ref "recursive-functions"}[이 책에서 재귀 함수를 처음 소개한 부분]에는 제수가 0이 아닐 때 종료하는 나눗셈 버전이 나오지만, Lean은 그 정의를 받아들이지 않는다.
나눗셈이 종료한다는 것을 증명하려면 부등식에 관한 한 가지 사실이 필요하다.

Lean은 다음 나눗셈 정의가 종료한다는 것을 증명할 수 없다.
```anchor divTermination (module := Examples.ProgramsProofs.Div)
def div (n k : Nat) : Nat :=
  if n < k then
    0
  else
    1 + div (n - k) k
```

```anchorError divTermination (module := Examples.ProgramsProofs.Div)
다음에 대해 종료성(termination)을 보일 수 없습니다
  div
오류(error)와 함께
구조적 재귀(structural recursion)를 추론하지 못했습니다:
div의 매개변수 k은 고려하지 않습니다:
  it is unchanged in the recursive calls
매개변수 k을 사용할 수 없습니다:
  failed to eliminate recursive application
    div (n - k) k


종료성(termination)을 증명하지 못했습니다. 가능한 해결책은 다음과 같습니다:
  - 남아 있는 목표를 증명하기 위해 `have` 식(expressions)을 사용하세요
  - 다른 잘 기초화된 관계(well-founded relation)를 지정하려면 `termination_by`를 사용하세요
  - 이런 종류의 목표를 처리할 자신만의 전술(tactic)을 지정하려면 `decreasing_by`를 사용하세요
k n : Nat
h✝ : ¬n < k
⊢ n - k < n
```

이건 오히려 좋은 일이다. 실제로 이 함수는 종료하지 않기 때문이다.
{anchorName divTermination (module:=Examples.ProgramsProofs.Div)}`k`가 {anchorTerm divTermination (module:=Examples.ProgramsProofs.Div)}`0`이면 {anchorName divTermination (module:=Examples.ProgramsProofs.Div)}`n`의 값은 줄어들지 않으므로, 프로그램은 무한 루프(infinite loop)에 빠진다.

:::paragraph
함수를 다시 써서 {anchorName divRecursiveWithProof (module:=Examples.ProgramsProofs.Div)}`k`가 {anchorTerm divRecursiveNeedsProof (module:=Examples.ProgramsProofs.Div)}`0`이 아니라는 증거를 인수로 받게 하면, Lean이 종료성을 자동으로 증명할 수 있다.

```anchor divRecursiveNeedsProof (module := Examples.ProgramsProofs.Div)
def div (n k : Nat) (ok : k ≠ 0) : Nat :=
  if h : n < k then
    0
  else
    1 + div (n - k) k ok
```
:::

이 버전의 {anchorName divRecursiveWithProof (module:=Examples.ProgramsProofs.Div)}`div`가 종료하는 이유는, 첫 번째 인수 {anchorName divRecursiveWithProof (module:=Examples.ProgramsProofs.Div)}`n`이 각 재귀 호출마다 더 작아지기 때문이다.
이 사실은 {kw}`termination_by` 절로 표현할 수 있다.


```anchor divRecursiveWithProof (module := Examples.ProgramsProofs.Div)
def div (n k : Nat) (ok : k ≠ 0) : Nat :=
  if h : n < k then
    0
  else
    1 + div (n - k) k ok
termination_by n
```


# 연습문제
%%%
tag := "inequalities-exercises"
%%%

{tactic}`grind`를 사용하지 말고 다음 정리들을 증명하라.

 * 모든 자연수 $`n`에 대해, $`0 < n + 1`.
 * 모든 자연수 $`n`에 대해, $`0 \leq n`.
 * 모든 자연수 $`n`과 $`k`에 대해, $`(n + 1) - (k + 1) = n - k`
 * 모든 자연수 $`n`과 $`k`에 대해, $`k < n`이면 $`n \neq 0`
 * 모든 자연수 $`n`에 대해, $`n - n = 0`
 * 모든 자연수 $`n`과 $`k`에 대해, $`n + 1 < k`이면 $`n < k`
