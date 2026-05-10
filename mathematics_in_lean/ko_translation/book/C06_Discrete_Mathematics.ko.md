# 6. 이산수학(Discrete Mathematics)

*이산수학(Discrete Mathematics)* 은 유한 집합(finite set), 유한 객체(finite object), 유한 구조(finite structure)를 연구하는 분야입니다.
우리는 유한 집합의 원소 개수를 셀 수 있고,
그 원소들 위에서 유한 합(finite sum)이나 유한 곱(finite product)을 계산할 수 있으며,
최대값(maximum)과 최소값(minimum)도 구할 수 있습니다.
또 특정 생성 함수(generating function)를 유한 번 적용해 생성되는 객체를 연구할 수 있고,
구조적 재귀(structural recursion)로 함수를 정의하며,
구조적 귀납(structural induction)으로 정리를 증명할 수 있습니다.
이 장에서는 이런 작업을 지원하는 Mathlib의 일부를 설명합니다.

## 6.1. 유한 집합과 유한 타입(Finsets and Fintypes)

Mathlib에서 유한 집합과 유한 타입을 다루는 일은,
라이브러리가 이를 처리하는 여러 방식을 제공하기 때문에 다소 혼란스러울 수 있습니다.
이 절에서는 그중 가장 흔한 것들을 살펴봅니다.

우리는 이미 [5.2절](C05_Elementary_Number_Theory.html#section-induction-and-recursion)과
[5.3절](C05_Elementary_Number_Theory.html#section-infinitely-many-primes)에서 `Finset` 타입을 보았습니다.
이름이 말해 주듯,
`Finset α` 타입의 원소는 `α` 타입의 원소들로 이루어진 유한 집합입니다.
이들을 “finset”이라고 부르겠습니다.
`Finset` 데이터 타입(data type)은 계산적 해석(computational interpretation)을 갖도록 설계되어 있어서,
`Finset α`의 많은 기본 연산은 `α`에 대해 결정 가능한 동등성(decidable equality)을 가정합니다.
이는 `a : α`가 finset `s`의 원소인지 검사하는 알고리즘이 있음을 보장합니다.

```
section
variable {α : Type*} [DecidableEq α] (a : α) (s t : Finset α)

#check a ∈ s
#check s ∩ t

end

```

`[DecidableEq α]` 선언을 지우면,
Lean은 `#check s ∩ t` 줄에서 불평할 것입니다.
교집합(intersection)을 계산할 수 없기 때문입니다.
하지만 실제로 계산 가능한 데이터 타입은 대부분 결정 가능한 동등성을 갖습니다.
또 `Classical` 네임스페이스(namespace)를 열고 `noncomputable section`을 선언하여
고전적으로(classically) 작업하면,
아무 타입의 원소로 이루어진 finset에 대해서도 추론할 수 있습니다.

Finset은 집합(set)이 지원하는 대부분의 집합론적 연산을 지원합니다.

```
open Finset

variable (a b c : Finset ℕ)
variable (n : ℕ)

#check a ∩ b
#check a ∪ b
#check a \ b
#check (∅ : Finset ℕ)

example : a ∩ (b ∪ c) = (a ∩ b) ∪ (a ∩ c) := by
 ext x; simp only [mem_inter, mem_union]; tauto

example : a ∩ (b ∪ c) = (a ∩ b) ∪ (a ∩ c) := by rw [inter_union_distrib_left]

```

여기서는 `Finset` 네임스페이스를 열었는데,
finset에 특화된 정리들이 그 안에 들어 있기 때문입니다.
마지막 예제를 한 단계씩 따라가 보면,
`ext` 다음에 `simp`를 적용했을 때 항등식(identity)이 명제 논리(propositional logic)의 문제로 환원되는 것을 볼 수 있습니다.
연습문제로 [4장](C04_Sets_and_Functions.html#sets-and-functions)의 집합 항등식 몇 가지를
finset으로 옮겨서 증명해 보아도 좋습니다.

우리는 이미 `Finset.range n`이라는 표기법을 보았습니다.
이는 유한 집합 \(\{ 0, 1, \ldots, n-1 \}\)을 뜻합니다.
`Finset`은 원소를 나열(enumerate)하여 유한 집합을 정의하는 것도 허용합니다.

```
#check ({0, 2, 5} : Finset Nat)

def example1 : Finset ℕ := {0, 1, 2}

```

이렇게 제시된 집합에서 원소의 순서(order)와 중복(duplicate)이 중요하지 않다는 것을
Lean에게 인식시키는 방법은 여러 가지가 있습니다.

```
example : ({0, 1, 2} : Finset ℕ) = {1, 2, 0} := by decide

example : ({0, 1, 2} : Finset ℕ) = {0, 1, 1, 2} := by decide

example : ({0, 1} : Finset ℕ) = {1, 0} := by rw [Finset.pair_comm]

example (x : Nat) : ({x, x} : Finset ℕ) = {x} := by simp

example (x y z : Nat) : ({x, y, z, y, z, x} : Finset ℕ) = {x, y, z} := by
 ext i; simp [or_comm, or_assoc, or_left_comm]

example (x y z : Nat) : ({x, y, z, y, z, x} : Finset ℕ) = {x, y, z} := by
 ext i; simp; tauto

```

`insert`를 사용해 `Finset`에 원소 하나를 추가할 수 있고,
`Finset.erase`로 원소 하나를 삭제할 수 있습니다.
`erase`는 `Finset` 네임스페이스 안에 있지만,
`insert`는 루트(root) 네임스페이스에 있다는 점에 주의하세요.

```
example (s : Finset ℕ) (a : ℕ) (h : a ∉ s) : (insert a s |>.erase a) = s :=
 Finset.erase_insert h

example (s : Finset ℕ) (a : ℕ) (h : a ∈ s) : insert a (s.erase a) = s :=
 Finset.insert_erase h

```

사실 `{0, 1, 2}`는 `insert 0 (insert 1 (singleton 2))`에 대한 표기법(notation)일 뿐입니다.

```
set_option pp.notation false in
#check ({0, 1, 2} : Finset ℕ)

```

finset `s`와 술어(predicate) `P`가 주어지면,
조건 제시 표기(set-builder notation) `{x ∈ s | P x}`를 사용해
`P`를 만족하는 `s`의 원소들로 이루어진 집합을 정의할 수 있습니다.
이는 `Finset.filter P s`의 표기이며,
`s.filter P`로도 쓸 수 있습니다.

```
example : {m ∈ range n | Even m} = (range n).filter Even := rfl
example : {m ∈ range n | Even m ∧ m ≠ 3} = (range n).filter (fun m ↦ Even m ∧ m ≠ 3) := rfl

example : {m ∈ range 10 | Even m} = {0, 2, 4, 6, 8} := by decide

```

Mathlib은 함수 아래의 finset의 상(image)도 다시 finset이라는 것을 알고 있습니다.

```
#check (range 5).image (fun x ↦ x * 2)

example : (range 5).image (fun x ↦ x * 2) = {x ∈ range 10 | Even x} := by decide

```

Lean은 두 finset의 데카르트 곱(cartesian product) `s ×ˢ t`도 finset이고,
finset의 멱집합(powerset)도 finset이라는 것을 알고 있습니다.
(`s ×ˢ t` 표기법은 집합(set)에도 사용할 수 있습니다.)

```
#check s ×ˢ t
#check s.powerset

```

finset의 원소들에 대한 연산을 정의하는 것은 까다롭습니다.
그런 정의는 원소를 나열한 순서(order)에 의존하지 않아야 하기 때문입니다.
물론 기존 연산을 조합(composition)해서 함수를 정의할 수는 있습니다.
또 다른 방법은 `Finset.fold`를 사용해 원소들에 이항 연산(binary operation)을 접는(fold) 것입니다.
단, 그 연산이 결합적(associative)이고 가환적(commutative)이어야 합니다.
그래야 결과가 연산 적용 순서와 무관해집니다.
유한 합, 유한 곱, 유한 합집합은 모두 이런 식으로 정의됩니다.
마지막 예제에서 `biUnion`은 “유계 색인 합집합(bounded indexed union)”을 뜻합니다.
일반적인 수학 표기법으로는 \(\bigcup_{i ∈ s} g(i)\)라고 씁니다.

```
#check Finset.fold

def f (n : ℕ) : Int := (↑n)^2

#check (range 5).fold (fun x y : Int ↦ x + y) 0 f
#eval (range 5).fold (fun x y : Int ↦ x + y) 0 f

#check ∑ i ∈ range 5, i^2
#check ∏ i ∈ range 5, i + 1

variable (g : Nat → Finset Int)

#check (range 5).biUnion g

```

finset에 대한 자연스러운 귀납 원리(induction principle)도 있습니다.
모든 finset이 어떤 성질(property)을 가진다는 것을 보이려면,
공집합이 그 성질을 갖고,
finset에 새 원소 하나를 추가할 때도 성질이 보존됨을 보이면 됩니다.
(다음 예제의 귀납 단계에서 `@insert`의 `@` 기호가 필요한 이유는,
암묵적(implicit)으로 표시된 매개변수 `a`, `s`에 이름을 붙이기 위해서입니다.)

```
#check Finset.induction

example {α : Type*} [DecidableEq α] (f : α → ℕ) (s : Finset α) (h : ∀ x ∈ s, f x ≠ 0) :
 ∏ x ∈ s, f x ≠ 0 := by
 induction s using Finset.induction_on with
 | empty => simp
 | @insert a s anins ih =>
 rw [prod_insert anins]
 apply mul_ne_zero
 · apply h; apply mem_insert_self
 apply ih
 intros x xs
 exact h x (mem_insert_of_mem xs)

```

finset `s`에 대해 `Finset.Nonempty s`는 `∃ x, x ∈ s`로 정의됩니다.
고전적 선택(classical choice)을 사용하면 비어 있지 않은 finset에서 원소 하나를 고를 수 있습니다.
비슷하게,
라이브러리는 `Finset.toList s`를 정의해 두었는데,
이는 선택 공리를 사용해 `s`의 원소들을 어떤 순서로든 뽑아 리스트(list)로 만듭니다.

```
noncomputable example (s : Finset ℕ) (h : s.Nonempty) : ℕ := Classical.choose h

example (s : Finset ℕ) (h : s.Nonempty) : Classical.choose h ∈ s := Classical.choose_spec h

noncomputable example (s : Finset ℕ) : List ℕ := s.toList

example (s : Finset ℕ) (a : ℕ) : a ∈ s.toList ↔ a ∈ s := mem_toList

```

선형 순서(linear order)의 원소들로 이루어진 finset에 대해서는
`Finset.min`, `Finset.max`를 사용해 최소 원소(minimum element)와 최대 원소(maximum element)를 고를 수 있고,
격자(lattice)의 원소들로 이루어진 finset에 대해서는 `Finset.inf`, `Finset.sup`를 사용할 수 있습니다.
하지만 한 가지 문제가 있습니다.
공집합 finset의 최소 원소는 무엇이어야 할까요?
아래 함수들의 프라임 버전(primed version)은 finset이 비어 있지 않다는 전제(precondition)를 추가한다는 것을 확인할 수 있습니다.
프라임이 없는 `Finset.min`, `Finset.max`는
공집합인 경우를 처리하기 위해 출력 타입(output type)에 각각 위원소(top element) 또는 아래원소(bottom element)를 추가합니다.
마찬가지로 `Finset.inf`, `Finset.sup`의 프라임 없는 버전은
격자가 각각 위원소 또는 아래원소를 갖는다고 가정합니다.

```
#check Finset.min
#check Finset.min'
#check Finset.max
#check Finset.max'
#check Finset.inf
#check Finset.inf'
#check Finset.sup
#check Finset.sup'

example : Finset.Nonempty {2, 6, 7} := ⟨6, by trivial⟩
example : Finset.min' {2, 6, 7} ⟨6, by trivial⟩ = 2 := by trivial

```

모든 finset `s`는 유한 기수(cardinality) `Finset.card s`를 가지며,
`Finset` 네임스페이스가 열려 있을 때는 `#s`라고 쓸 수 있습니다.

```
#check Finset.card

#eval (range 5).card

example (s : Finset ℕ) : s.card = #s := by rfl

example (s : Finset ℕ) : s.card = ∑ i ∈ s, 1 := by rw [card_eq_sum_ones]

example (s : Finset ℕ) : s.card = ∑ i ∈ s, 1 := by simp

```

다음 절은 바로 이 기수(cardinality)에 대한 추론을 다룹니다.

수학을 형식화할 때는,
정의와 정리를 집합(set)으로 표현할지 타입(type)으로 표현할지 선택해야 하는 경우가 많습니다.
타입을 쓰면 표기와 증명이 단순해지는 경우가 많지만,
타입의 부분집합(subset)을 쓰는 편이 더 유연할 때도 있습니다.
finset의 타입 기반 대응물(type-based analogue)은 *유한 타입(fintype)* 입니다.
즉 어떤 `α`에 대해 `Fintype α`인 구조를 말합니다.
정의상 fintype은 단순히 모든 원소를 포함하는 finset `univ`를 함께 가진 데이터 타입입니다.

```
variable {α : Type*} [Fintype α]

example : ∀ x : α, x ∈ Finset.univ := by
 intro x; exact mem_univ x

```

`Fintype.card α`는 대응하는 finset의 기수와 같습니다.

```
example : Fintype.card α = (Finset.univ : Finset α).card := rfl

```

우리는 이미 fintype의 전형적인 예를 하나 보았습니다.
각 `n`에 대한 타입 `Fin n`입니다.
Lean은 fintype이 곱(product) 같은 연산 아래 닫혀 있다는 것도 인식합니다.

```
example : Fintype.card (Fin 5) = 5 := by simp
example : Fintype.card ((Fin 5) × (Fin 3)) = 15 := by simp

```

`Finset α`의 원소 `s`는 타입 `(↑s : Finset α)`로 강제 형변환(coerce)될 수 있습니다.
이는 `α`의 원소 가운데 `s`에 속하는 것들로 이루어진 부분타입(subtype)입니다.

```
variable (s : Finset ℕ)

example : (↑s : Type) = {x : ℕ // x ∈ s} := rfl
example : Fintype.card ↑s = s.card := by simp

```

Lean과 Mathlib은 *타입클래스 추론(type class inference)* 을 사용해
fintype에 추가된 구조,
즉 모든 원소를 담는 보편 유한집합(universal finset)을 추적합니다.
다시 말해,
fintype은 그 추가 데이터를 갖춘 대수적 구조(algebraic structure)라고 생각할 수 있습니다.
[7장](C07_Structures.html#structures)에서 이것이 어떻게 작동하는지 설명합니다.

## 6.2. 계수 논법(Counting Arguments)

무언가를 세는 기술은 조합론(combinatorics)의 핵심입니다.
Mathlib에는 finset의 원소 개수를 세는 여러 기본 항등식이 들어 있습니다.

```
open Finset

variable {α β : Type*} [DecidableEq α] [DecidableEq β] (s t : Finset α) (f : α → β)

example : #(s ×ˢ t) = #s * #t := by rw [card_product]
example : #(s ×ˢ t) = #s * #t := by simp

example : #(s ∪ t) = #s + #t - #(s ∩ t) := by rw [card_union]

example (h : Disjoint s t) : #(s ∪ t) = #s + #t := by rw [card_union_of_disjoint h]
example (h : Disjoint s t) : #(s ∪ t) = #s + #t := by simp [h]

example (h : Function.Injective f) : #(s.image f) = #s := by rw [card_image_of_injective _ h]

example (h : Set.InjOn f s) : #(s.image f) = #s := by rw [card_image_of_injOn h]

```

`Finset` 네임스페이스를 열면 `s.card` 대신 `#s` 표기법을 쓸 수 있고,
`card_union` 같은 이름도 짧게 사용할 수 있습니다.

Mathlib은 fintype의 원소 개수도 셀 수 있습니다.

```
open Fintype

variable {α β : Type*} [Fintype α] [Fintype β]

example : card (α × β) = card α * card β := by simp

example : card (α ⊕ β) = card α + card β := by simp

example (n : ℕ) : card (Fin n → α) = (card α)^n := by simp

variable {n : ℕ} {γ : Fin n → Type*} [∀ i, Fintype (γ i)]

example : card ((i : Fin n) → γ i) = ∏ i, card (γ i) := by simp

example : card (Σ i, γ i) = ∑ i, card (γ i) := by simp

```

`Fintype` 네임스페이스를 열지 않으면,
`card` 대신 `Fintype.card`를 써야 합니다.

다음은 finset의 기수를 계산하는 예입니다.
`range n`과,
`n`보다 큰 양만큼 평행이동한 `range n`의 사본의 합집합(union)을 생각해 봅시다.
계산을 위해서는 두 집합이 서로소(disjoint)라는 것을 보여야 합니다.
증명의 첫 줄은
`Disjoint (range n) (image (fun i ↦ m + i) (range n))`
이라는 부가 조건(side condition)을 만들고,
그것은 증명 끝에서 해결됩니다.
`Disjoint` 술어는 너무 일반적이라 바로 쓰기 어렵지만,
정리 `disjoint_iff_ne`가 이를 쓸 만한 형태로 바꾸어 줍니다.

```
#check Disjoint

example (m n : ℕ) (h : m ≥ n) :
 card (range n ∪ (range n).image (fun i ↦ m + i)) = 2 * n := by
 rw [card_union_of_disjoint, card_range, card_image_of_injective, card_range]; omega
 . apply add_right_injective
 . simp [disjoint_iff_ne]; omega

```

이 절 내내 `omega`는 산술 계산(arithmetic calculation)과 부등식(inequality)을 처리하는 데 핵심 도구(workhorse)가 됩니다.

조금 더 흥미로운 예를 봅시다.
\(\{0, \ldots, n\} × \{0, \ldots, n\}\)의 부분집합 가운데,
\(i < j\)를 만족하는 쌍 \((i, j)\)들만 모아 놓은 것을 생각합시다.
이를 좌표평면(coordinate plane)의 격자점(lattice point)으로 생각하면,
이들은 꼭짓점이 \((0,0)\), \((n,n)\)인 정사각형(square)의 위쪽 삼각형(upper triangle)을 이루되,
대각선(diagonal)은 제외한 것입니다.
전체 정사각형의 기수는 \((n + 1)^2\)이고,
대각선의 크기를 빼서 반으로 나누면
삼각형의 기수가 \(n (n + 1) / 2\)임을 알 수 있습니다.

또 다른 방법으로는,
삼각형의 각 행(row)의 크기가 `0, 1, ..., n`이라는 점을 이용할 수도 있습니다.
그러면 기수는 처음 `n`개의 자연수의 합이 됩니다.
아래 증명의 첫 번째 `have`는 삼각형을 행들의 합집합으로 기술합니다.
여기서 `j`번째 행은 `0, 1, ..., j - 1`을 `j`와 짝지은 것입니다.
증명에서 `(., j)` 표기법은 함수 `fun i ↦ (i, j)`를 뜻합니다.
나머지는 finset 기수에 대한 계산일 뿐입니다.

```
def triangle (n : ℕ) : Finset (ℕ × ℕ) := {p ∈ range (n+1) ×ˢ range (n+1) | p.1 < p.2}

example (n : ℕ) : #(triangle n) = (n + 1) * n / 2 := by
 have : triangle n = (range (n+1)).biUnion (fun j ↦ (range j).image (., j)) := by
 ext p
 simp only [triangle, mem_filter, mem_product, mem_range, mem_biUnion, mem_image]
 constructor
 . rintro ⟨⟨hp1, hp2⟩, hp3⟩
 use p.2, hp2, p.1, hp3
 . rintro ⟨p1, hp1, p2, hp2, rfl⟩
 omega
 rw [this, card_biUnion]; swap
 · -- 먼저 서로소(disjointness) 조건을 처리한다.
 intro x _ y _ xney
 simp [disjoint_iff_ne, xney]
 -- 계산을 계속한다.
 transitivity (∑ i ∈ range (n + 1), i)
 · congr; ext i
 rw [card_image_of_injective, card_range]
 intros i1 i2; simp
 rw [sum_range_id]; rfl

```

다음 변형은 finset 대신 fintype으로 같은 계산을 합니다.
타입 `α ≃ β`는 `α`와 `β` 사이의 동치(equivalence) 타입으로,
정방향 사상(forward map), 역방향 사상(backward map),
그리고 둘이 서로 역함수(inverse)임을 보이는 증명들로 이루어집니다.
아래 증명의 첫 번째 `have`는
`triangle n`이 `i : Fin (n + 1)`에 대해 `Fin i`들의 분리합(disjoint union)과 동치임을 보여 줍니다.
흥미롭게도 정방향 함수와 역방향 함수는 명시적으로 쓰지 않고,
전술(tactic)을 사용해 구성됩니다.
이 함수들은 단지 데이터와 정보를 옮기기만 하므로,
`rfl`이 서로 역이라는 것을 증명해 줍니다.

그 다음 `rw [←Fintype.card_coe]`는 `#(triangle n)`을
부분타입(subtype) `{ x // x ∈ triangle n }`의 기수로 바꾸고,
나머지는 계산입니다.

```
example (n : ℕ) : #(triangle n) = (n + 1) * n / 2 := by
 have : triangle n ≃ Σ i : Fin (n + 1), Fin i.val :=
 { toFun := by
 rintro ⟨⟨i, j⟩, hp⟩
 simp [triangle] at hp
 exact ⟨⟨j, hp.1.2⟩, ⟨i, hp.2⟩⟩
 invFun := by
 rintro ⟨i, j⟩
 use ⟨j, i⟩
 simp [triangle]
 exact j.isLt.trans i.isLt
 left_inv := by intro i; rfl
 right_inv := by intro i; rfl }
 rw [←Fintype.card_coe]
 trans; apply (Fintype.card_congr this)
 rw [Fintype.card_sigma, sum_fin_eq_sum_range]
 convert Finset.sum_range_id (n + 1)
 simp_all

```

또 다른 접근도 있습니다.
아래 증명의 첫 줄은 문제를
`2 * #(triangle n) = (n + 1) * n`을 보이는 것으로 바꿉니다.
이는 삼각형 두 개가 정확히 직사각형(rectangle) `range n ×ˢ range (n + 1)`을 채운다는 것을 보이면 됩니다.
연습으로 계산의 각 단계를 채워 보세요.
풀이에서는 마지막 전 단계에서 `omega`를 광범위하게 사용하지만,
아쉽게도 상당 부분은 손으로 처리해야 합니다.

```
example (n : ℕ) : #(triangle n) = (n + 1) * n / 2 := by
 apply Nat.eq_div_of_mul_eq_right (by norm_num)
 let turn (p : ℕ × ℕ) : ℕ × ℕ := (n - 1 - p.1, n - p.2)
 calc 2 * #(triangle n)
 = #(triangle n) + #(triangle n) := by
 sorry
 _ = #(triangle n) + #(triangle n |>.image turn) := by
 sorry
 _ = #(range n ×ˢ range (n + 1)) := by
 sorry
 _ = (n + 1) * n := by
 sorry

```

`triangle`의 정의에서 `n`을 `n + 1`로 바꾸고 `<`를 `≤`로 바꾸면,
아래로 평행이동한 같은 삼각형이 된다는 것을 확인할 수 있습니다.
다음 연습문제는 이 사실을 사용해 두 삼각형의 크기가 같음을 보이도록 묻습니다.

```
def triangle' (n : ℕ) : Finset (ℕ × ℕ) := {p ∈ range n ×ˢ range n | p.1 ≤ p.2}

example (n : ℕ) : #(triangle' n) = #(triangle n) := by sorry

```

이 절의 마지막으로,
2023년 *Lean for the Curious Mathematician*에서 Bhavik Mehta가 진행한
조합론 튜토리얼의 예제와 연습문제를 하나씩 보겠습니다.
정점 집합(vertex set) `s`, `t`를 갖는 이분 그래프(bipartite graph)가 있다고 합시다.
각 `a ∈ s`에서 나가는 간선(edge)이 적어도 세 개 있고,
각 `b ∈ t`로 들어오는 간선은 많아야 한 개라고 가정합니다.
그러면 전체 간선 수는 `s`의 기수의 세 배 이상이고,
동시에 `t`의 기수 이하입니다.
따라서 `s`의 기수의 세 배는 `t`의 기수 이하라는 결론이 나옵니다.
다음 정리는 이 논증을 구현한 것입니다.
여기서는 관계(relation) `r`이 그래프의 간선을 나타냅니다.
증명은 우아한 계산입니다.

```
open Classical
variable (s t : Finset Nat) (a b : Nat)

theorem doubleCounting {α β : Type*} (s : Finset α) (t : Finset β)
 (r : α → β → Prop)
 (h_left : ∀ a ∈ s, 3 ≤ #{b ∈ t | r a b})
 (h_right : ∀ b ∈ t, #{a ∈ s | r a b} ≤ 1) :
 3 * #(s) ≤ #(t) := by
 calc 3 * #(s)
 = ∑ a ∈ s, 3 := by simp [sum_const_nat, mul_comm]
 _ ≤ ∑ a ∈ s, #({b ∈ t | r a b}) := sum_le_sum h_left
 _ = ∑ a ∈ s, ∑ b ∈ t, if r a b then 1 else 0 := by simp
 _ = ∑ b ∈ t, ∑ a ∈ s, if r a b then 1 else 0 := sum_comm
 _ = ∑ b ∈ t, #({a ∈ s | r a b}) := by simp
 _ ≤ ∑ b ∈ t, 1 := sum_le_sum h_right
 _ ≤ #(t) := by simp

```

다음 연습문제도 Mehta의 튜토리얼에서 가져왔습니다.
`A`를 `range (2 * n)`의 부분집합이라고 하고,
그 원소 수가 `n + 1`개라고 합시다.
그러면 `A`는 연속한 정수(consecutive integer) 두 개를 포함할 수밖에 없고,
따라서 서로소인 두 원소도 포함합니다.
튜토리얼을 보면,
아래 사실을 증명하는 데 상당한 노력이 들어갔음을 볼 수 있습니다.
하지만 이제는 `omega`가 이를 자동으로 증명해 줍니다.

```
example (m k : ℕ) (h : m ≠ k) (h' : m / 2 = k / 2) : m = k + 1 ∨ k = m + 1 := by omega

```

Mehta의 연습문제 풀이에서는 비둘기집 원리(pigeonhole principle)를
`exists_lt_card_fiber_of_mul_lt_card_of_maps_to` 형태로 사용하여,
`A` 안에 서로 다른 두 원소 `m`, `k`가 있어서 `m / 2 = k / 2`임을 보입니다.
이 사실의 정당화를 완성한 뒤,
그것을 사용해 증명을 끝내 보세요.

```
example {n : ℕ} (A : Finset ℕ)
 (hA : #(A) = n + 1)
 (hA' : A ⊆ range (2 * n)) :
 ∃ m ∈ A, ∃ k ∈ A, Nat.Coprime m k := by
 have : ∃ t ∈ range n, 1 < #({u ∈ A | u / 2 = t}) := by
 apply exists_lt_card_fiber_of_mul_lt_card_of_maps_to
 · sorry
 · sorry
 rcases this with ⟨t, ht, ht'⟩
 simp only [one_lt_card, mem_filter] at ht'
 sorry

```

## 6.3. 귀납적으로 정의된 타입(Inductively Defined Types)

Lean의 기초는 귀납적 타입(inductive type)을 정의할 수 있게 해 줍니다.
즉 아래에서 위로(bottom up) 생성되는 인스턴스(instance)를 가진 데이터 타입입니다.
예를 들어 `α`의 원소들로 이루어진 리스트의 데이터 타입 `List α`는,
빈 리스트 `nil`에서 시작해
원소를 리스트의 앞(front)에 차례대로 붙여 생성됩니다.
아래에서는 빈 트리(empty tree)에서 시작하여,
기존 두 트리에 새 노드(node) 하나를 붙이는 방식으로 생성되는
이진 트리(binary tree) 타입 `BinTree`를 정의할 것입니다.

Lean에서는 가산 가지치기(countably branching)를 하는 well-founded tree처럼,
무한 객체(infinite object)를 가진 귀납적 타입도 정의할 수 있습니다.
그러나 유한한 귀납적 정의(finite inductive definition)는 이산수학에서 흔히 사용되며,
특히 컴퓨터 과학과 관련된 분야에서 중요합니다.
Lean은 이런 타입을 정의할 수단뿐 아니라,
귀납에 의한 증명(induction)과 재귀에 의한 정의(recursion)의 원리도 제공합니다.
예를 들어 데이터 타입 `List α`는 다음처럼 귀납적으로 정의됩니다.

```
namespace MyListSpace

inductive List (α : Type*) where
 | nil : List α
 | cons : α → List α → List α

end MyListSpace

```

이 귀납 정의는 `List α`의 모든 원소가
빈 리스트 `nil`이거나,
`a`가 `α`의 원소이고 `as`가 `α`의 원소들로 이루어진 리스트일 때
`cons a as` 꼴이라는 것을 말합니다.
생성자의 정식 이름은 `List.nil`, `List.cons`이지만,
`List` 네임스페이스를 열면 더 짧은 표기를 쓸 수 있습니다.
`List` 네임스페이스를 열지 않았더라도,
Lean이 리스트를 기대하는 곳에서는 `.nil`, `.cons a as`라고 쓰면
Lean이 자동으로 `List` 수식자(qualifier)를 붙여 줍니다.
이 절에서는 표준 라이브러리와의 충돌(conflict)을 피하기 위해,
`MyListSpace` 같은 별도 네임스페이스에 임시 정의(temporary definition)를 둡니다.
임시 네임스페이스 바깥에서는 다시 표준 라이브러리 정의를 사용합니다.

Lean은 `nil`에 대해 `[]`, `cons`에 대해 `::` 표기법을 정의해 두었고,
`[a, b, c]`를 `a :: b :: c :: []`로 쓸 수 있게 해 줍니다.
`append`와 `map` 함수는 다음처럼 재귀적으로 정의됩니다.

```
def append {α : Type*} : List α → List α → List α
 | [], bs => bs
 | a :: as, bs => a :: (append as bs)

def map {α β : Type*} (f : α → β) : List α → List β
 | [] => []
 | a :: as => f a :: map f as

#eval append [1, 2, 3] [4, 5, 6]
#eval map (fun n => n^2) [1, 2, 3, 4, 5]

```

기저(base) 경우와 재귀(recursive) 경우가 각각 하나씩 있다는 점에 주목하세요.
각 경우에서 두 정의 절(defining clause)은 정의적으로 성립합니다.

```
theorem nil_append {α : Type*} (as : List α) : append [] as = as := rfl

theorem cons_append {α : Type*} (a : α) (as : List α) (bs : List α) :
 append (a :: as) bs = a :: (append as bs) := rfl

theorem map_nil {α β : Type*} (f : α → β) : map f [] = [] := rfl

theorem map_cons {α β : Type*} (f : α → β) (a : α) (as : List α) :
 map f (a :: as) = f a :: map f as := rfl

```

함수 `append`, `map`은 사실 표준 라이브러리에 이미 정의되어 있으며,
`append as bs`는 `as ++ bs`라고 쓸 수 있습니다.

Lean은 정의의 구조를 따라 귀납 증명을 쓰는 것도 허용합니다.

```
variable {α β γ : Type*}
variable (as bs cs : List α)
variable (a b c : α)

open List

theorem append_nil : ∀ as : List α, as ++ [] = as
 | [] => rfl
 | a :: as => by rw [cons_append, append_nil as]

theorem map_map (f : α → β) (g : β → γ) :
 ∀ as : List α, map g (map f as) = map (g ∘ f) as
 | [] => rfl
 | a :: as => by rw [map_cons, map_cons, map_cons, map_map f g as]; rfl

```

물론 `induction'` 전술을 써도 됩니다.

이 정리들은 물론 표준 라이브러리에도 이미 있습니다.
연습문제로,
표준 `List.reverse`와 충돌하지 않도록 `MyListSpace3` 네임스페이스 안에
리스트를 뒤집는 함수 `reverse`를 정의해 보세요.
`#eval reverse [1, 2, 3, 4, 5]`로 테스트할 수 있습니다.
가장 직접적인 `reverse` 정의는 이차 시간(quadratic time)이 걸리지만,
지금은 괜찮습니다.
표준 라이브러리의 `List.reverse` 정의로 이동해 보면 선형 시간(linear-time) 구현을 볼 수 있습니다.
또 `reverse (as ++ bs) = reverse bs ++ reverse as`와
`reverse (reverse as) = as`를 증명해 보세요.
`cons_append`, `append_assoc`를 사용할 수 있지만,
보조 보조정리(auxiliary lemma)를 스스로 찾아 증명해야 할 수도 있습니다.

```
def reverse : List α → List α := sorry

theorem reverse_append (as bs : List α) : reverse (as ++ bs) = reverse bs ++ reverse as := by
 sorry

theorem reverse_reverse (as : List α) : reverse (reverse as) = as := by sorry

```

또 다른 예로,
다음 이진 트리(binary tree)의 귀납적 정의와,
이진 트리의 크기(size)와 깊이(depth)를 계산하는 함수를 생각해 봅시다.

```
inductive BinTree where
 | empty : BinTree
 | node : BinTree → BinTree → BinTree

namespace BinTree

def size : BinTree → ℕ
 | empty => 0
 | node l r => size l + size r + 1

def depth : BinTree → ℕ
 | empty => 0
 | node l r => max (depth l) (depth r) + 1

```

빈 이진 트리(empty binary tree)를 크기 `0`, 깊이 `0`의 이진 트리로 세는 것이 편리합니다.
문헌에서는 이 데이터 타입을 *확장 이진 트리(extended binary tree)* 라고 부르기도 합니다.
빈 트리를 포함시키면,
예를 들어 `node empty (node empty empty)`처럼,
루트(root) 노드 하나에 왼쪽은 빈 부분트리(empty subtree), 오른쪽은 단일 노드 부분트리를 갖는 트리를 정의할 수 있습니다.

다음은 크기와 깊이를 연결하는 중요한 부등식(inequality)입니다.

```
theorem size_le : ∀ t : BinTree, size t ≤ 2^depth t - 1
 | empty => Nat.zero_le _
 | node l r => by
 simp only [depth, size]
 calc l.size + r.size + 1
 ≤ (2^l.depth - 1) + (2^r.depth - 1) + 1 := by
 gcongr <;> apply size_le
 _ ≤ (2 ^ max l.depth r.depth - 1) + (2 ^ max l.depth r.depth - 1) + 1 := by
 gcongr <;> simp
 _ ≤ 2 ^ (max l.depth r.depth + 1) - 1 := by
 have : 0 < 2 ^ max l.depth r.depth := by simp
 omega

```

다음 부등식은 이것보다 다소 쉽습니다.
증명을 앞 정리처럼 귀납적으로 한다면,
`:= by`를 지워야 한다는 점을 기억하세요.

```
theorem depth_le_size : ∀ t : BinTree, depth t ≤ size t := by sorry

```

또한 이진 트리의 왼쪽 부분트리와 오른쪽 부분트리를 재귀적으로 뒤바꾸는
`flip` 연산도 정의해 보세요.

```
def flip : BinTree → BinTree := sorry

```

올바르게 정의했다면,
다음 증명은 `rfl`이어야 합니다.

```
example: flip (node (node empty (node empty empty)) (node empty empty)) =
 node (node empty empty) (node (node empty empty) empty) := sorry

```

다음도 증명해 보세요.

```
theorem size_flip : ∀ t, size (flip t) = size t := by sorry

```

이 절의 마지막으로 형식 논리(formal logic)를 보겠습니다.
다음은 명제 공식(propositional formula)의 귀납적 정의입니다.

```
inductive PropForm : Type where
 | var (n : ℕ) : PropForm
 | fls : PropForm
 | conj (A B : PropForm) : PropForm
 | disj (A B : PropForm) : PropForm
 | impl (A B : PropForm) : PropForm

```

모든 명제 공식은 변수 `var n`,
상수 거짓 `fls`,
또는 `conj A B`, `disj A B`, `impl A B` 꼴의 복합 공식(compound formula)입니다.
보통 수학 표기법으로는 각각
\(p_n\), \(\bot\), \(A \wedge B\), \(A \vee B\), \(A \to B\)라고 씁니다.
다른 논리 연결사(propositional connective)도 이것들로 정의할 수 있습니다.
예를 들어 \(\neg A\)는 \(A \to \bot\),
\(A \leftrightarrow B\)는 \((A \to B) \wedge (B \to A)\)로 정의할 수 있습니다.

이제 명제 공식의 데이터 타입을 정의했으니,
변수들에 부울 진릿값(Boolean truth value)을 할당하는 함수 `v`에 대해
공식을 평가(evaluate)한다는 것이 무엇인지도 정의할 수 있습니다.

```
def eval : PropForm → (ℕ → Bool) → Bool
 | var n, v => v n
 | fls, _ => false
 | conj A B, v => A.eval v && B.eval v
 | disj A B, v => A.eval v || B.eval v
 | impl A B, v => ! A.eval v || B.eval v

```

다음 정의는 공식 안에 등장하는 변수들의 집합을 지정하고,
이어서 나오는 정리는 그 변수들에 대해 값이 일치하는 두 진리값 할당(truth assignment)에서
공식을 평가하면 같은 값을 얻는다는 것을 보여 줍니다.

```
def vars : PropForm → Finset ℕ
 | var n => {n}
 | fls => ∅
 | conj A B => A.vars ∪ B.vars
 | disj A B => A.vars ∪ B.vars
 | impl A B => A.vars ∪ B.vars

theorem eval_eq_eval : ∀ (A : PropForm) (v1 v2 : ℕ → Bool),
 (∀ n ∈ A.vars, v1 n = v2 n) → A.eval v1 = A.eval v2
 | var n, v1, v2, h => by simp_all [vars, eval, h]
 | fls, v1, v2, h => by simp_all [eval]
 | conj A B, v1, v2, h => by
 simp_all [vars, eval, eval_eq_eval A v1 v2, eval_eq_eval B v1 v2]
 | disj A B, v1, v2, h => by
 simp_all [vars, eval, eval_eq_eval A v1 v2, eval_eq_eval B v1 v2]
 | impl A B, v1, v2, h => by
 simp_all [vars, eval, eval_eq_eval A v1 v2, eval_eq_eval B v1 v2]

```

같은 패턴이 반복되는 것을 보고,
자동화(automation)를 조금 더 똑똑하게 사용할 수 있습니다.

```
theorem eval_eq_eval' (A : PropForm) (v1 v2 : ℕ → Bool) (h : ∀ n ∈ A.vars, v1 n = v2 n) :
 A.eval v1 = A.eval v2 := by
 cases A <;> simp_all [eval, vars, fun A => eval_eq_eval' A v1 v2]

```

함수 `subst A m C`는
공식 `A` 안의 변수 `var m`이 등장하는 모든 곳에 공식 `C`를 대입(substitute)한 결과를 나타냅니다.

```
def subst : PropForm → ℕ → PropForm → PropForm
 | var n, m, C => if n = m then C else var n
 | fls, _, _ => fls
 | conj A B, m, C => conj (A.subst m C) (B.subst m C)
 | disj A B, m, C => disj (A.subst m C) (B.subst m C)
 | impl A B, m, C => impl (A.subst m C) (B.subst m C)

```

예제로,
공식에 등장하지 않는 변수에 대해 치환해도 아무 변화가 없다는 것을 보여 보세요.

```
theorem subst_eq_of_not_mem_vars :
 ∀ (A : PropForm) (n : ℕ) (C : PropForm), n ∉ A.vars → A.subst n C = A := sorry

```

다음 정리는 더 미묘하고 흥미로운 사실을 말합니다.
진리값 할당 `v`에서 `A.subst n C`를 평가하는 것은,
`var n`에 `C`의 값을 할당하도록 바꾼 진리값 할당에서 `A`를 평가하는 것과 같습니다.
증명해 보세요.

```
theorem subst_eval_eq : ∀ (A : PropForm) (n : ℕ) (C : PropForm) (v : ℕ → Bool),
 (A.subst n C).eval v = A.eval (fun m => if m = n then C.eval v else v m) := sorry

```
