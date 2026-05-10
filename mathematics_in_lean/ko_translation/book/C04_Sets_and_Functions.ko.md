# 4. 집합과 함수(Sets and Functions)

집합(set), 관계(relation), 함수(function)의 어휘는
수학의 모든 분야에서 구성을 수행할 때 사용하는
통일된 언어(uniform language)를 제공합니다.
함수와 관계는 집합으로 정의할 수 있기 때문에,
공리적 집합론(axiomatic set theory)은 수학의 기초(foundation)로 사용될 수 있습니다.

반면 Lean의 기초는 원시적 개념인 *타입(type)* 에 기반합니다.
그리고 타입 사이의 함수를 정의하는 방법을 포함합니다.
Lean의 모든 식(expression)에는 타입이 있습니다.
자연수(natural number), 실수(real number), 실수에서 실수로 가는 함수,
군(group), 벡터 공간(vector space) 등이 모두 타입을 가집니다.
일부 식은 아예 *타입 그 자체* 입니다.
즉 그것들의 타입은 `Type`입니다.
Lean과 Mathlib은 새로운 타입을 정의하는 방법과,
그 타입의 대상을 정의하는 방법을 제공합니다.

개념적으로는 타입을 단순히 어떤 객체들의 집합이라고 생각해도 됩니다.
모든 객체가 타입을 갖게 요구하는 데에는 몇 가지 장점이 있습니다.
예를 들어 `+` 같은 기호를 오버로드(overload)할 수 있고,
어떤 객체의 타입으로부터 Lean이 많은 정보를 추론(infer)할 수 있기 때문에
입력(input)이 덜 장황해지는 경우가 많습니다.
또 타입 시스템(type system)은
함수에 잘못된 개수의 인자를 적용했거나,
잘못된 타입의 인자를 적용했을 때
Lean이 오류(error)를 표시하도록 해 줍니다.

Lean의 라이브러리(library)는 실제로 기본적인 집합론적 개념(elementary set-theoretic notion)도 정의합니다.
다만 집합론과 달리,
Lean에서 집합은 항상 어떤 타입의 원소들로 이루어진 집합입니다.
예를 들어 자연수의 집합이거나,
실수에서 실수로 가는 함수들의 집합일 수 있습니다.
타입과 집합의 구별은 처음에는 익숙해지기 어렵지만,
이 장에서 핵심을 차근차근 살펴보겠습니다.

## 4.1. 집합(Sets)

`α`가 임의의 타입이라면,
타입 `Set α`는 `α`의 원소들로 이루어진 집합들의 타입입니다.
이 타입은 익숙한 집합론적 연산과 관계를 지원합니다.
예를 들어 `s ⊆ t`는 `s`가 `t`의 부분집합(subset)이라는 뜻이고,
`s ∩ t`는 `s`와 `t`의 교집합(intersection),
`s ∪ t`는 합집합(union)을 뜻합니다.
부분집합 관계는 `\ss` 또는 `\sub`로,
교집합은 `\i` 또는 `\cap`으로,
합집합은 `\un` 또는 `\cup`으로 입력할 수 있습니다.
라이브러리에는 타입 `α`의 모든 원소를 포함하는 집합 `univ`와,
공집합(empty set) `∅`도 정의되어 있으며,
이는 `\empty`로 입력할 수 있습니다.
`x : α`와 `s : Set α`가 주어졌을 때,
식 `x ∈ s`는 `x`가 `s`의 원소(member)라는 뜻입니다.
집합 소속(membership)을 언급하는 정리(theorem)의 이름에는
종종 `mem`이 들어갑니다.
식 `x ∉ s`는 `¬ x ∈ s`의 축약형입니다.
`∈`는 `\in` 또는 `\mem`으로,
`∉`는 `\notin`으로 입력할 수 있습니다.

집합에 관한 명제를 증명하는 한 가지 방법은
`rw` 또는 단순화기(simplifier)를 써서 정의(definition)를 전개(expand)하는 것입니다.
아래 두 번째 예제에서는 `simp only`를 사용하여,
단순화기가 자신이 가진 전체 항등식(identity) 데이터베이스를 쓰는 대신
우리가 준 목록만 사용하도록 합니다.
`rw`와 달리 `simp`는
전칭 한정자(universal quantifier)나 존재 한정자(existential quantifier) 안쪽에서도
단순화(simplification)를 수행할 수 있습니다.
증명을 한 단계씩 따라가 보면,
이 명령들이 어떤 효과를 내는지 확인할 수 있습니다.

```
variable {α : Type*}
variable (s t u : Set α)
open Set

example (h : s ⊆ t) : s ∩ u ⊆ t ∩ u := by
 rw [subset_def, inter_def, inter_def]
 rw [subset_def] at h
 simp only [mem_setOf]
 rintro x ⟨xs, xu⟩
 exact ⟨h _ xs, xu⟩

example (h : s ⊆ t) : s ∩ u ⊆ t ∩ u := by
 simp only [subset_def, mem_inter_iff] at *
 rintro x ⟨xs, xu⟩
 exact ⟨h _ xs, xu⟩

```

이 예제에서는 정리 이름을 더 짧게 쓰기 위해
`Set` 네임스페이스(namespace)를 열었습니다.
하지만 사실 `rw`와 `simp`를 전부 지워도 괜찮습니다.

```
example (h : s ⊆ t) : s ∩ u ⊆ t ∩ u := by
 intro x xsu
 exact ⟨h xsu.1, xsu.2⟩

```

여기서 일어나는 일은 *정의적 축약(definitional reduction)* 으로 알려져 있습니다.
`intro` 명령과 익명 생성자(anonymous constructor)를 이해하기 위해
Lean이 강제로 정의를 펼치게 되는 것입니다.
다음 예제도 같은 현상을 보여 줍니다.

```
example (h : s ⊆ t) : s ∩ u ⊆ t ∩ u :=
 fun x ⟨xs, xu⟩ ↦ ⟨h xs, xu⟩

```

합집합(union)을 다루려면 `Set.union_def`와 `Set.mem_union`을 쓸 수 있습니다.
`x ∈ s ∪ t`는 `x ∈ s ∨ x ∈ t`로 전개되므로,
`cases` 전술(tactic)을 사용해 정의적 축약을 강제할 수도 있습니다.

```
example : s ∩ (t ∪ u) ⊆ s ∩ t ∪ s ∩ u := by
 intro x hx
 have xs : x ∈ s := hx.1
 have xtu : x ∈ t ∪ u := hx.2
 rcases xtu with xt | xu
 · left
 show x ∈ s ∩ t
 exact ⟨xs, xt⟩
 · right
 show x ∈ s ∩ u
 exact ⟨xs, xu⟩

```

교집합이 합집합보다 더 강하게 결합(bind)하므로,
식 `(s ∩ t) ∪ (s ∩ u)`에서 괄호(parenthesis)는 필수는 아닙니다.
다만 의미를 더 분명하게 해 줍니다.
다음은 같은 사실의 더 짧은 증명입니다.

```
example : s ∩ (t ∪ u) ⊆ s ∩ t ∪ s ∩ u := by
 rintro x ⟨xs, xt | xu⟩
 · left; exact ⟨xs, xt⟩
 · right; exact ⟨xs, xu⟩

```

연습문제로, 반대 포함(other inclusion)을 증명해 보세요.

```
example : s ∩ t ∪ s ∩ u ⊆ s ∩ (t ∪ u) := by
 sorry

```

`rintro`를 사용할 때는,
때로는 논리합(disjunctive) 패턴 `h1 | h2`를 Lean이 올바르게 파싱(parse)하도록
괄호를 둘러야 할 수 있다는 점도 알아두면 좋습니다.

라이브러리는 차집합(set difference) `s \ t`도 정의합니다.
여기서 백슬래시(backslash)는 `\\`로 입력하는 특수 유니코드(unicode) 문자입니다.
식 `x ∈ s \ t`는 `x ∈ s ∧ x ∉ t`로 전개됩니다.
(`∉`는 `\notin`으로 입력할 수 있습니다.)
이를 `Set.diff_eq`와 `dsimp` 또는 `Set.mem_diff`로 수동 재작성(rewrite)할 수 있지만,
아래 두 증명은 그렇게 하지 않고도 같은 포함을 증명하는 방법을 보여 줍니다.

```
example : (s \ t) \ u ⊆ s \ (t ∪ u) := by
 intro x xstu
 have xs : x ∈ s := xstu.1.1
 have xnt : x ∉ t := xstu.1.2
 have xnu : x ∉ u := xstu.2
 constructor
 · exact xs
 intro xtu
 -- 즉 `x ∈ t ∨ x ∈ u`이다.
 rcases xtu with xt | xu
 · show False; exact xnt xt
 · show False; exact xnu xu

example : (s \ t) \ u ⊆ s \ (t ∪ u) := by
 rintro x ⟨⟨xs, xnt⟩, xnu⟩
 use xs
 rintro (xt | xu) <;> contradiction

```

연습문제로 역방향 포함(reverse inclusion)도 증명해 보세요.

```
example : s \ (t ∪ u) ⊆ (s \ t) \ u := by
 sorry

```

두 집합이 서로 같음을 증명하려면,
한쪽의 모든 원소가 다른 쪽의 원소이고 그 반대도 성립함을 보이면 충분합니다.
이 원리는 “외연성(extensionality)”이라고 하며,
당연하게도 `ext` 전술은 이를 처리하도록 설계되어 있습니다.

```
example : s ∩ t = t ∩ s := by
 ext x
 simp only [mem_inter_iff]
 constructor
 · rintro ⟨xs, xt⟩; exact ⟨xt, xs⟩
 · rintro ⟨xt, xs⟩; exact ⟨xs, xt⟩

```

다시 말해,
`mem_inter_iff`를 단순화하는 줄을 지워도 이 증명은 여전히 작동합니다.
사실 해독하기 어려운 증명항(proof term)을 좋아한다면,
다음 한 줄짜리 증명도 가능합니다.

```
example : s ∩ t = t ∩ s :=
 Set.ext fun x ↦ ⟨fun ⟨xs, xt⟩ ↦ ⟨xt, xs⟩, fun ⟨xt, xs⟩ ↦ ⟨xs, xt⟩⟩

```

단순화기(simplifier)를 사용하면 더 짧은 증명도 가능합니다.

```
example : s ∩ t = t ∩ s := by ext x; simp [and_comm]

```

`ext`의 대안으로는
정리 `Subset.antisymm`을 사용하는 방법이 있습니다.
이 정리는 집합 사이의 등식 `s = t`를 증명할 때
`s ⊆ t`와 `t ⊆ s`를 각각 보이면 되게 해 줍니다.

```
example : s ∩ t = t ∩ s := by
 apply Subset.antisymm
 · rintro x ⟨xs, xt⟩; exact ⟨xt, xs⟩
 · rintro x ⟨xt, xs⟩; exact ⟨xs, xt⟩

```

다음 증명항(proof term)을 완성해 보세요.

```
example : s ∩ t = t ∩ s :=
 Subset.antisymm sorry sorry

```

`sorry`를 밑줄(underscore)로 바꾸고,
그 위에 마우스를 올리면 Lean이 그 지점에서 무엇을 기대하는지 보여 준다는 것도 기억하세요.

다음 집합론적 항등식(set-theoretic identity)들도 재미있게 증명해 볼 수 있습니다.

```
example : s ∩ (s ∪ t) = s := by
 sorry

example : s ∪ s ∩ t = s := by
 sorry

example : s \ t ∪ t = s ∪ t := by
 sorry

example : s \ t ∪ t \ s = (s ∪ t) \ (s ∩ t) := by
 sorry

```

집합을 표현(represent)하는 방식의 내부를 들여다보면 다음과 같습니다.
타입 이론(type theory)에서 타입 `α` 위의 *성질(property)* 또는 *술어(predicate)* 는
그저 함수 `P : α → Prop`입니다.
이는 자연스럽습니다.
`a : α`가 주어졌을 때,
`P a`는 곧 “`a`가 `P`를 만족한다”는 명제(proposition)이기 때문입니다.
라이브러리에서 `Set α`는 `α → Prop`로 정의되며,
`x ∈ s`는 `s x`로 정의됩니다.
즉 집합은 사실상 객체(object)로 취급되는 성질입니다.

라이브러리는 조건 제시 표기(set-builder notation)도 정의합니다.
식 `{ y | P y }`는 `(fun y ↦ P y)`로 전개되므로,
`x ∈ { y | P y }`는 `P x`로 축약됩니다.
따라서 짝수(even)라는 성질을 짝수들의 집합으로 바꿀 수 있습니다.

```
def evens : Set ℕ :=
 { n | Even n }

def odds : Set ℕ :=
 { n | ¬Even n }

example : evens ∪ odds = univ := by
 rw [evens, odds]
 ext n
 simp [-Nat.not_even_iff_odd]
 apply Classical.em

```

이 증명을 한 단계씩 따라가면서,
무슨 일이 일어나는지 확인해 보세요.
여기서는 목표(goal)에 `¬ Even n`을 남겨 두고 싶기 때문에,
단순화기에게 보조정리 `Nat.not_even_iff`를 *쓰지 말라* 고 지시한 점에 주목하세요.
`rw [evens, odds]` 줄을 지워도 증명이 계속 작동하는지 확인해 보세요.

사실 조건 제시 표기는 다음 정의들에도 사용됩니다.

* `s ∩ t`는 `{x | x ∈ s ∧ x ∈ t}`,
* `s ∪ t`는 `{x | x ∈ s ∨ x ∈ t}`,
* `∅`는 `{x | False}`,
* `univ`는 `{x | True}`.

`∅`와 `univ`의 타입을 종종 명시적으로 써야 한다는 점에도 유의하세요.
Lean이 우리가 어떤 공집합과 전체집합을 뜻하는지 추론하는 데 어려움을 겪기 때문입니다.
다음 예제는 Lean이 필요할 때 마지막 두 정의를 어떻게 전개하는지 보여 줍니다.
두 번째 예제에서 `trivial`은 라이브러리에 있는 `True`의 표준적(canonical) 증명입니다.

```
example (x : ℕ) (h : x ∈ (∅ : Set ℕ)) : False :=
 h

example (x : ℕ) : x ∈ (univ : Set ℕ) :=
 trivial

```

연습문제로 다음 포함을 증명해 보세요.
`intro n`을 사용해 부분집합 정의를 펼치고,
단순화기(simplifier)를 사용해 집합론적 구성을 논리(logic)로 환원하는 것이 좋습니다.
또 `Nat.Prime.eq_two_or_odd`와 `Nat.odd_iff`를 쓰는 것도 권합니다.

```
example : { n | Nat.Prime n } ∩ { n | n > 2 } ⊆ { n | ¬Even n } := by
 sorry

```

주의할 점이 하나 있습니다.
라이브러리에는 `Prime` 술어(predicate)의 여러 버전이 있어서 다소 혼란스러울 수 있습니다.
가장 일반적인 것은 영원(zero element)을 가진 임의의 가환 모노이드(commutative monoid)에서 의미가 있습니다.
반면 `Nat.Prime`은 자연수에 특화되어 있습니다.
다행히 이 특정한 경우 두 개념이 일치한다는 정리가 있어서,
언제든 한쪽을 다른 쪽으로 바꿔 쓸 수 있습니다.

```
#print Prime

#print Nat.Prime

example (n : ℕ) : Prime n ↔ Nat.Prime n :=
 Nat.prime_iff.symm

example (n : ℕ) (h : Prime n) : Nat.Prime n := by
 rw [Nat.prime_iff]
 exact h

```

전술 `rwa`는 재작성(rewrite) 뒤에 `assumption` 전술을 수행합니다.

```
example (n : ℕ) (h : Prime n) : Nat.Prime n := by
 rwa [Nat.prime_iff]

```

Lean은 표기 `∀ x ∈ s, ...`, 즉 “집합 `s` 안의 모든 `x`에 대해 …”를
`∀ x, x ∈ s → ...`의 축약형으로 도입합니다.
또 `∃ x ∈ s, ...`, 즉 “집합 `s` 안의 어떤 `x`가 있어서 …”라는 표기도 제공합니다.
이들은 종종 *유계 한정자(bounded quantifier)* 라고 불립니다.
이 구문이 한정자의 의미를 집합 `s`로 제한하기 때문입니다.
그 결과,
라이브러리에서 이를 사용하는 정리 이름에는
종종 `ball` 또는 `bex`가 들어갑니다.
정리 `bex_def`는 `∃ x ∈ s, ...`가 `∃ x, x ∈ s ∧ ...`와 동치임을 말합니다.
하지만 `rintro`, `use`, 익명 생성자를 함께 쓰면
이 두 식은 거의 같은 방식으로 동작합니다.
그래서 보통은 `bex_def`를 명시적으로 써서 변환할 필요가 없습니다.
다음 예제를 보세요.

```
variable (s t : Set ℕ)

example (h₀ : ∀ x ∈ s, ¬Even x) (h₁ : ∀ x ∈ s, Prime x) : ∀ x ∈ s, ¬Even x ∧ Prime x := by
 intro x xs
 constructor
 · apply h₀ x xs
 apply h₁ x xs

example (h : ∃ x ∈ s, ¬Even x ∧ Prime x) : ∃ x ∈ s, Prime x := by
 rcases h with ⟨x, xs, _, prime_x⟩
 use x, xs

```

다음과 같은 약간의 변형도 증명해 보세요.

```
section
variable (ssubt : s ⊆ t)

example (h₀ : ∀ x ∈ t, ¬Even x) (h₁ : ∀ x ∈ t, Prime x) : ∀ x ∈ s, ¬Even x ∧ Prime x := by
 sorry

example (h : ∃ x ∈ s, ¬Even x ∧ Prime x) : ∃ x ∈ t, Prime x := by
 sorry

end

```

색인된 합집합(indexed union)과 색인된 교집합(indexed intersection)도
중요한 집합론적 구성입니다.
`α`의 원소들로 이루어진 집합들의 열(sequence)
\(A_0, A_1, A_2, \ldots\)를
함수 `A : ℕ → Set α`로 모델링할 수 있습니다.
이때 `⋃ i, A i`는 그 합집합을,
`⋂ i, A i`는 그 교집합을 뜻합니다.
여기서 자연수 `ℕ`가 특별한 것은 아니므로,
집합들을 색인(index)하는 타입 `I`로 대체할 수 있습니다.
다음 예제가 이를 보여 줍니다.

```
variable {α I : Type*}
variable (A B : I → Set α)
variable (s : Set α)

open Set

example : (s ∩ ⋃ i, A i) = ⋃ i, A i ∩ s := by
 ext x
 simp only [mem_inter_iff, mem_iUnion]
 constructor
 · rintro ⟨xs, ⟨i, xAi⟩⟩
 exact ⟨i, xAi, xs⟩
 rintro ⟨i, xAi, xs⟩
 exact ⟨xs, ⟨i, xAi⟩⟩

example : (⋂ i, A i ∩ B i) = (⋂ i, A i) ∩ ⋂ i, B i := by
 ext x
 simp only [mem_inter_iff, mem_iInter]
 constructor
 · intro h
 constructor
 · intro i
 exact (h i).1
 intro i
 exact (h i).2
 rintro ⟨h1, h2⟩ i
 constructor
 · exact h1 i
 exact h2 i

```

색인된 합집합이나 교집합은,
한정자(quantifier)와 마찬가지로 묶인 변수(bound variable)의 범위(scope)가 가능한 한 멀리 뻗기 때문에,
괄호가 자주 필요합니다.

다음 항등식도 증명해 보세요.
한 방향(direction)에서는 고전 논리(classical logic)가 필요합니다.
증명의 적절한 지점에서 `by_cases xs : x ∈ s`를 사용하는 것을 권합니다.

```
example : (s ∪ ⋂ i, A i) = ⋂ i, A i ∪ s := by
 sorry

```

Mathlib에는 유계 합집합(bounded union)과 유계 교집합(bounded intersection)도 있으며,
이는 유계 한정자와 유사합니다.
그 의미는 `mem_iUnion₂`와 `mem_iInter₂`로 풀어낼 수 있습니다.
아래 예제가 보여 주듯이,
Lean의 단순화기 역시 이런 대체를 수행합니다.

```
def primes : Set ℕ :=
 { x | Nat.Prime x }

example : (⋃ p ∈ primes, { x | p ^ 2 ∣ x }) = { x | ∃ p ∈ primes, p ^ 2 ∣ x } :=by
 ext
 rw [mem_iUnion₂]
 simp

example : (⋃ p ∈ primes, { x | p ^ 2 ∣ x }) = { x | ∃ p ∈ primes, p ^ 2 ∣ x } := by
 ext
 simp

example : (⋂ p ∈ primes, { x | ¬p ∣ x }) ⊆ { x | x = 1 } := by
 intro x
 contrapose!
 simp
 apply Nat.exists_prime_and_dvd

```

다음 예제도 비슷하니 풀어 보세요.
`eq_univ`를 입력하기 시작하면,
탭 자동완성(tab completion)이 `apply eq_univ_of_forall`로 시작하는 것이 좋다고 알려 줄 것입니다.
또 정리 `Nat.exists_infinite_primes`를 사용하는 것도 권합니다.

```
example : (⋃ p ∈ primes, { x | x ≤ p }) = univ := by
 sorry

```

집합들의 모음 `s : Set (Set α)`가 주어졌을 때,
그 합집합 `⋃₀ s`는 타입 `Set α`를 가지며,
`{x | ∃ t ∈ s, x ∈ t}`로 정의됩니다.
마찬가지로 그 교집합 `⋂₀ s`는
`{x | ∀ t ∈ s, x ∈ t}`로 정의됩니다.
이 연산들은 각각 `sUnion`과 `sInter`라고 불립니다.
다음 예제는 이들이 유계 합집합과 유계 교집합과 어떤 관계를 가지는지 보여 줍니다.

```
variable {α : Type*} (s : Set (Set α))

example : ⋃₀ s = ⋃ t ∈ s, t := by
 ext x
 rw [mem_iUnion₂]
 simp

example : ⋂₀ s = ⋂ t ∈ s, t := by
 ext x
 rw [mem_iInter₂]
 rfl

```

라이브러리에서 이 항등식들은 각각
`sUnion_eq_biUnion`, `sInter_eq_biInter`라고 불립니다.

## 4.2. 함수(Functions)

`f : α → β`가 함수이고 `p`가 타입 `β`의 원소들로 이루어진 집합이라면,
라이브러리는 `preimage f p`를 정의하며,
이는 `f ⁻¹' p`로 씁니다.
그 의미는 `{x | f x ∈ p}`입니다.
식 `x ∈ f ⁻¹' p`는 `f x ∈ p`로 축약됩니다.
이는 다음 예제처럼 매우 편리합니다.

```
variable {α β : Type*}
variable (f : α → β)
variable (s t : Set α)
variable (u v : Set β)

open Function
open Set

example : f ⁻¹' (u ∩ v) = f ⁻¹' u ∩ f ⁻¹' v := by
 ext
 rfl

```

`α`의 원소들로 이루어진 집합 `s`가 주어지면,
라이브러리는 `image f s`도 정의하며,
이는 `f '' s`로 씁니다.
의미는 `{y | ∃ x, x ∈ s ∧ f x = y}`입니다.
따라서 가정 `y ∈ f '' s`는
`x : α`와 가정 `xs : x ∈ s`, `xeq : f x = y`를 만족하는
삼중항(triple) `⟨x, xs, xeq⟩`로 분해됩니다.
`rintro` 전술의 `rfl` 태그(tag)
([3.2절](C03_Logic.html#the-existential-quantifier) 참고)는
바로 이런 상황을 위해 만들어졌습니다.

```
example : f '' (s ∪ t) = f '' s ∪ f '' t := by
 ext y; constructor
 · rintro ⟨x, xs | xt, rfl⟩
 · left
 use x, xs
 right
 use x, xt
 rintro (⟨x, xs, rfl⟩ | ⟨x, xt, rfl⟩)
 · use x, Or.inl xs
 use x, Or.inr xt

```

`use` 전술이 가능할 때 목표를 닫기 위해
`rfl`도 함께 적용한다는 점에도 주목하세요.

다음은 또 다른 예제입니다.

```
example : s ⊆ f ⁻¹' (f '' s) := by
 intro x xs
 show f x ∈ f '' s
 use x, xs

```

`use x, xs` 줄을
`apply mem_image_of_mem f xs`로 바꿔도 됩니다.
이 목적에 맞게 설계된 정리를 사용하는 것입니다.
하지만 상(image)이 존재 한정자(existential quantifier)로 정의된다는 사실을 알고 있으면,
여러 경우에 편리합니다.

다음 동치(equivalence)는 좋은 연습문제입니다.

```
example : f '' s ⊆ v ↔ s ⊆ f ⁻¹' v := by
 sorry

```

이는 `image f`와 `preimage f`가
`Set α`와 `Set β` 사이의 *갈루아 연결(Galois connection)* 의 한 예라는 것을 보여 줍니다.
여기서 각 집합 타입은 부분집합 관계로 부분순서(partial order)를 이룹니다.
라이브러리에서 이 동치는 `image_subset_iff`라는 이름을 갖습니다.
실전에서는 오른쪽 표현이 더 유용한 경우가 많습니다.
`y ∈ f ⁻¹' t`는 `f y ∈ t`로 곧바로 전개되지만,
`x ∈ f '' s`를 다루려면 존재 한정자를 분해해야 하기 때문입니다.

아래에는 즐길 만한 집합론적 항등식이 길게 나열되어 있습니다.
한 번에 전부 할 필요는 없습니다.
몇 개만 먼저 풀고,
나머지는 나중으로 미뤄 두어도 좋습니다.

```
example (h : Injective f) : f ⁻¹' (f '' s) ⊆ s := by
 sorry

example : f '' (f ⁻¹' u) ⊆ u := by
 sorry

example (h : Surjective f) : u ⊆ f '' (f ⁻¹' u) := by
 sorry

example (h : s ⊆ t) : f '' s ⊆ f '' t := by
 sorry

example (h : u ⊆ v) : f ⁻¹' u ⊆ f ⁻¹' v := by
 sorry

example : f ⁻¹' (u ∪ v) = f ⁻¹' u ∪ f ⁻¹' v := by
 sorry

example : f '' (s ∩ t) ⊆ f '' s ∩ f '' t := by
 sorry

example (h : Injective f) : f '' s ∩ f '' t ⊆ f '' (s ∩ t) := by
 sorry

example : f '' s \ f '' t ⊆ f '' (s \ t) := by
 sorry

example : f ⁻¹' u \ f ⁻¹' v ⊆ f ⁻¹' (u \ v) := by
 sorry

example : f '' s ∩ v = f '' (s ∩ f ⁻¹' v) := by
 sorry

example : f '' (s ∩ f ⁻¹' u) ⊆ f '' s ∩ u := by
 sorry

example : s ∩ f ⁻¹' u ⊆ f ⁻¹' (f '' s ∩ u) := by
 sorry

example : s ∪ f ⁻¹' u ⊆ f ⁻¹' (f '' s ∪ u) := by
 sorry

```

다음 연습문제 묶음도 시도해 보세요.
이들은 색인된 합집합과 교집합에 대해
상(image)과 원상(preimage)이 어떻게 행동하는지 특징짓습니다.
세 번째 연습문제에서는 색인 집합(index set)이 공집합이 아님을 보장하기 위해
인자(argument) `i : I`가 필요합니다.
어떤 문제든 증명할 때,
`ext`나 `intro`를 사용해 집합 사이의 등식이나 포함의 의미를 펼친 뒤,
`simp`를 호출해 원소 소속 조건을 풀어내는 방법을 권합니다.

```
variable {I : Type*} (A : I → Set α) (B : I → Set β)

example : (f '' ⋃ i, A i) = ⋃ i, f '' A i := by
 sorry

example : (f '' ⋂ i, A i) ⊆ ⋂ i, f '' A i := by
 sorry

example (i : I) (injf : Injective f) : (⋂ i, f '' A i) ⊆ f '' ⋂ i, A i := by
 sorry

example : (f ⁻¹' ⋃ i, B i) = ⋃ i, f ⁻¹' B i := by
 sorry

example : (f ⁻¹' ⋂ i, B i) = ⋂ i, f ⁻¹' B i := by
 sorry

```

라이브러리는 `f`가 `s` 위에서 단사(injective)라는 뜻의 술어
`InjOn f s`도 정의합니다.
정의는 다음과 같습니다.

```
example : InjOn f s ↔ ∀ x₁ ∈ s, ∀ x₂ ∈ s, f x₁ = f x₂ → x₁ = x₂ :=
 Iff.refl _

```

명제 `Injective f`는 증명 가능하게 `InjOn f univ`와 동치입니다.
비슷하게,
라이브러리는 `range f`를 `{x | ∃ y, f y = x}`로 정의하므로,
`range f`는 증명 가능하게 `f '' univ`와 같습니다.
이것은 Mathlib의 흔한 패턴입니다.
함수의 많은 성질이 전체 정의역(full domain)에 대해 정의되지만,
도메인 타입의 부분집합(subset)으로 제한한 상대화(relativized) 버전도 자주 제공됩니다.

다음은 `InjOn`과 `range`의 사용 예입니다.

```
open Set Real

example : InjOn log { x | x > 0 } := by
 intro x xpos y ypos
 intro e
 -- 즉 `log x = log y`이다.
 calc
 x = exp (log x) := by rw [exp_log xpos]
 _ = exp (log y) := by rw [e]
 _ = y := by rw [exp_log ypos]

example : range exp = { y | y > 0 } := by
 ext y; constructor
 · rintro ⟨x, rfl⟩
 apply exp_pos
 intro ypos
 use log y
 rw [exp_log ypos]

```

다음도 증명해 보세요.

```
example : InjOn sqrt { x | x ≥ 0 } := by
 sorry

example : InjOn (fun x ↦ x ^ 2) { x : ℝ | x ≥ 0 } := by
 sorry

example : sqrt '' { x | x ≥ 0 } = { y | y ≥ 0 } := by
 sorry

example : (range fun x ↦ x ^ 2) = { y : ℝ | y ≥ 0 } := by
 sorry

```

함수 `f : α → β`의 역함수(inverse function)를 정의하려면,
두 가지 새로운 재료가 필요합니다.
첫째,
Lean에서 임의의 타입이 공타입(empty type)일 수 있다는 점을 처리해야 합니다.
어떤 `y`에 대해 `f x = y`를 만족하는 `x`가 전혀 없을 때에도,
역함수 값으로 `α`의 기본값(default value)을 지정하고 싶습니다.
변수로 `[Inhabited α]`라는 표기를 추가하는 것은
`α`에 `default`라고 쓰는 선호 원소(preferred element)가 있다고 가정하는 것과 같습니다.
둘째,
`f x = y`를 만족하는 `x`가 둘 이상 있을 경우에는,
역함수가 그중 하나를 *선택(choice)* 해야 합니다.
이를 위해서는 *선택 공리(axiom of choice)* 를 사용해야 합니다.
Lean은 여기에 접근하는 여러 방법을 제공하며,
그중 편리한 한 가지가 아래에 나온 고전적(classical) `choose` 연산자(operator)입니다.

```
variable {α β : Type*} [Inhabited α]

#check (default : α)

variable (P : α → Prop) (h : ∃ x, P x)

#check Classical.choose h

example : P (Classical.choose h) :=
 Classical.choose_spec h

```

`h : ∃ x, P x`가 주어지면,
`Classical.choose h`의 값은 `P x`를 만족하는 어떤 `x`입니다.
정리 `Classical.choose_spec h`는
`Classical.choose h`가 실제로 이 명세(specification)를 만족한다고 말합니다.

이제 이를 바탕으로 역함수(inverse function)를 다음처럼 정의할 수 있습니다.

```
noncomputable section

open Classical

def inverse (f : α → β) : β → α := fun y : β ↦
 if h : ∃ x, f x = y then Classical.choose h else default

theorem inverse_spec {f : α → β} (y : β) (h : ∃ x, f x = y) : f (inverse f y) = y := by
 rw [inverse, dif_pos h]
 exact Classical.choose_spec h

```

`noncomputable section`과 `open Classical` 줄이 필요한 이유는,
우리가 본질적으로 고전 논리(classical logic)를 사용하고 있기 때문입니다.
입력 `y`에 대해 함수 `inverse f`는
그러한 `x`가 존재하면 `f x = y`를 만족하는 어떤 `x`를 돌려주고,
그렇지 않으면 `α`의 기본 원소(default element)를 돌려줍니다.
이것은 *종속 if(dependent if)* 구성의 한 예입니다.
양의 경우(positive case)에 반환값 `Classical.choose h`가
가정 `h`에 의존하기 때문입니다.
항등식 `dif_pos h`는 `h : e`가 주어졌을 때
`if h : e then a else b`를 `a`로 바꾸어 줍니다.
비슷하게 `dif_neg h`는 `h : ¬ e`가 주어졌을 때 `b`로 바꿉니다.
또 비종속 if(non-dependent if)에 대해서는
`if_pos`, `if_neg` 버전도 있으며,
이는 다음 절에서 사용됩니다.
정리 `inverse_spec`는 `inverse f`가 이 명세의 첫 부분을 만족한다는 것을 말합니다.

여기서 모든 것이 완전히 이해되지 않아도 괜찮습니다.
정리 `inverse_spec` 하나만으로도,
`inverse f`가 `f`가 단사일 때이자 그때에만 좌역(left inverse)이고,
`f`가 전사(surjective)일 때이자 그때에만 우역(right inverse)임을 보이기에 충분합니다.
VS Code에서 `LeftInverse`와 `RightInverse`를 더블클릭하거나 오른쪽 클릭하여 정의(definition)를 살펴보거나,
`#print LeftInverse`, `#print RightInverse`를 사용할 수도 있습니다.
그다음 두 정리를 증명해 보세요.
꽤 까다롭습니다.
세부 사항에 매달리기 전에 종이 위에서 먼저 증명해 보는 것이 도움이 됩니다.
각 정리는 짧은 몇 줄 정도로 증명할 수 있을 것입니다.
추가 도전을 원한다면,
각 증명을 한 줄짜리 증명항으로 압축해 보세요.

```
variable (f : α → β)

open Function

example : Injective f ↔ LeftInverse (inverse f) f :=
 sorry

example : Surjective f ↔ RightInverse (inverse f) f :=
 sorry

```

이 절의 마지막으로,
집합에서 멱집합(power set)으로 가는 전사 함수는 존재하지 않는다는
칸토어(Cantor)의 유명한 정리를 타입 이론(type-theoretic) 방식으로 진술합니다.
증명을 이해해 보고,
그다음 비어 있는 두 줄을 채워 보세요.

```
theorem Cantor : ∀ f : α → Set α, ¬Surjective f := by
 intro f surjf
 let S := { i | i ∉ f i }
 rcases surjf S with ⟨j, h⟩
 have h₁ : j ∉ f j := by
 intro h'
 have : j ∉ f j := by rwa [h] at h'
 contradiction
 have h₂ : j ∈ S
 sorry
 have h₃ : j ∉ S
 sorry
 contradiction

```

## 4.3. 슈뢰더-베른슈타인 정리(The Schröder-Bernstein Theorem)

이 장은 집합론(set theory)의 기본적이지만 결코 자명하지 않은 정리 하나로 마무리하겠습니다.
`α`와 `β`를 집합이라고 합시다.
(형식화(formalization)에서는 실제로 타입이 됩니다.)
`f : α → β`와 `g : β → α`가 둘 다 단사(injective)라고 가정합시다.
직관적으로 말하면 이는 `α`가 `β`보다 크지 않고,
반대로 `β`도 `α`보다 크지 않다는 뜻입니다.
`α`와 `β`가 유한(finite)하다면,
이로부터 두 집합의 기수(cardinality)가 같음을 알 수 있고,
이는 곧 둘 사이에 전단사(bijection)가 존재한다는 것과 동치입니다.
19세기에 칸토어(Cantor)는
이 결과가 `α`와 `β`가 무한(infinite)일 때에도 성립한다고 주장했습니다.
이 사실은 이후 데데킨트(Dedekind), 슈뢰더(Schröder), 베른슈타인(Bernstein)에 의해
각각 독립적으로 확립되었습니다.

이 형식화에서는 앞으로 몇 장에 걸쳐 더 자세히 설명할 몇 가지 새로운 방법을 도입합니다.
지금 여기서 너무 빨리 지나간다고 느껴져도 걱정할 필요는 없습니다.
우리가 보여 주고 싶은 것은,
여러분이 이미 실제 수학 정리(real mathematical result)의 형식적 증명(formal proof)에 기여할 수 있는 기술을 갖추고 있다는 점입니다.

증명의 아이디어를 이해하려면,
`α` 안에서 사상 `g`의 상(image)을 생각해 봅시다.
그 상 위에서는 `g`의 역함수(inverse)가 정의되고,
그것은 `β`와 전단사 대응을 이룹니다.

[![슈뢰더-베른슈타인 정리(the Schröder Bernstein theorem)](_images/schroeder_bernstein1.png)](_images/schroeder_bernstein1.png)
문제는,
이 전단사가 그림에서 음영 처리된 영역(shaded region)을 포함하지 않는다는 점입니다.
`g`가 전사가 아니면 이 영역은 공집합이 아닙니다.
반대로 `f`를 사용해 `α` 전체를 `β`로 보낼 수도 있지만,
그 경우에는 `f`가 전사가 아니면 `β`의 일부 원소를 놓치게 됩니다.

[![슈뢰더-베른슈타인 정리(the Schröder Bernstein theorem)](_images/schroeder_bernstein2.png)](_images/schroeder_bernstein2.png)
이제 `α`에서 자기 자신으로 가는 합성(composition) `g ∘ f`를 생각해 봅시다.
이 합성은 단사이므로,
`α`와 그 상(image) 사이의 전단사를 이루어
자기 내부에 축소된 `α`의 사본(copy)을 만듭니다.

[![슈뢰더-베른슈타인 정리(the Schröder Bernstein theorem)](_images/schroeder_bernstein3.png)](_images/schroeder_bernstein3.png)
이 합성은 안쪽 음영 띠(inner shaded ring)를 또 하나의 같은 종류의 집합으로 보냅니다.
이를 더 작은 동심원(concentric) 모양의 음영 띠로 생각할 수 있고,
이 과정을 계속할 수 있습니다.
그 결과 각 띠가 다음 띠와 전단사 대응을 이루는
동심 음영 띠의 열(sequence)을 얻게 됩니다.
각 띠를 다음 띠로 보내고,
`α`의 음영이 없는 부분(unshaded part)은 그대로 두면,
우리는 `α`와 `g`의 상(image) 사이의 전단사를 얻게 됩니다.
여기에 `g^{-1}`을 합성하면,
원하는 `α`와 `β` 사이의 전단사가 얻어집니다.

이 전단사를 더 간단히 기술할 수 있습니다.
음영 영역들의 합집합을 `A`라고 하고,
다음과 같이 `h : α → β`를 정의합니다.

\[\begin{split}h(x) = \begin{cases}
 f(x) & \text{if $x \in A$} \\
 g^{-1}(x) & \text{otherwise.}
\end{cases}\end{split}\]

즉 음영 처리된 부분에서는 `f`를 사용하고,
그 외의 모든 곳에서는 `g`의 역함수를 사용합니다.
이렇게 얻은 사상 `h`는 각 부분이 단사이고
두 부분의 상이 서로소(disjoint)이므로 단사입니다.
또 `h`가 전사라는 것을 보이려면,
`β`의 원소 `y`가 주어졌을 때 `g(y)`를 생각하면 됩니다.
만약 `g(y)`가 음영 영역 안에 있다면,
그것은 가장 바깥 띠(first ring)에는 있을 수 없으므로,
이전 띠(previous ring)에 있는 어떤 `x`에 대해 `g(y) = g(f(x))`여야 합니다.
`g`의 단사성에 의해 `h(x) = f(x) = y`가 됩니다.
반대로 `g(y)`가 음영 영역에 없다면,
`h`의 정의에 의해 `h(g(y)) = y`입니다.
어느 경우이든 `y`는 `h`의 상에 들어갑니다.

이 논증은 그럴듯하게 들리지만,
세부 사항은 섬세합니다.
증명을 형식화하면 결과에 대한 신뢰가 높아질 뿐 아니라,
그 내용을 더 깊이 이해하는 데도 도움이 됩니다.
증명은 고전 논리(classical logic)를 사용하므로,
Lean에게 우리의 정의들이 일반적으로 계산 가능(computable)하지 않을 것임을 알려 줍니다.

```
noncomputable section
open Classical
variable {α β : Type*} [Nonempty β]

```

주석 `[Nonempty β]`는 `β`가 공타입이 아님을 뜻합니다.
이는 우리가 `g^{-1}`을 구성하는 데 사용할 Mathlib 원시 도구(primitive)가
이 가정을 필요로 하기 때문입니다.
`β`가 공집합인 경우의 정리는 자명(trivial)하며,
그 경우까지 형식화를 일반화하는 것도 어렵지 않겠지만,
여기서는 굳이 하지 않겠습니다.
구체적으로 말하면,
Mathlib에 정의된 연산 `invFun`을 사용하려면 `[Nonempty β]`가 필요합니다.
`x : α`가 주어졌을 때,
`invFun g x`는 `β` 안에 `x`의 원상(preimage)이 있으면 그중 하나를 선택하고,
없으면 `β`의 임의 원소를 반환합니다.
함수 `invFun g`는 `g`가 단사일 때 항상 좌역(left inverse)이고,
`g`가 전사일 때 항상 우역(right inverse)입니다.

```
#check (invFun g : α → β)
#check (leftInverse_invFun : Injective g → LeftInverse (invFun g) g)
#check (leftInverse_invFun : Injective g → ∀ y, invFun g (g y) = y)
#check (invFun_eq : (∃ y, g y = x) → g (invFun g x) = x)

```

이제 음영 영역들의 합집합에 해당하는 집합을 다음과 같이 정의합니다.

```
variable (f : α → β) (g : β → α)

def sbAux : ℕ → Set α
 | 0 => univ \ g '' univ
 | n + 1 => g '' (f '' sbAux n)

def sbSet :=
 ⋃ n, sbAux f g n

```

정의 `sbAux`는 *재귀적 정의(recursive definition)* 의 한 예로,
다음 장에서 설명합니다.
이 정의는 다음과 같은 집합 열(sequence of sets)을 정의합니다.

\[\begin{split}S_0 &= \alpha ∖ g(\beta) \\
S_{n+1} &= g(f(S_n)).\end{split}\]

정의 `sbSet`은 우리의 증명 개요에서
집합 \(A = \bigcup_{n \in \mathbb{N}} S_n\)에 해당합니다.
위에서 설명한 함수 `h`는 이제 다음과 같이 정의됩니다.

```
def sbFun (x : α) : β :=
 if x ∈ sbSet f g then f x else invFun g x

```

우리는 `g^{-1}`의 이 정의가
`A`의 여집합(complement), 즉 `α`의 음영이 없는 부분에서
우역(right inverse)이라는 사실이 필요합니다.
이유는 가장 바깥 띠 `S_0`가 정확히 `α \setminus g(β)`이기 때문입니다.
따라서 `A`의 여집합은 `g(β)` 안에 포함됩니다.
결과적으로 `A`의 여집합에 있는 모든 `x`에 대해,
`g(y) = x`인 `y`가 존재합니다.
(`g`의 단사성 때문에 그 `y`는 유일하지만,
다음 정리는 단지 `invFun g x`가 그런 `y` 하나를 돌려준다는 것만 말합니다.)

아래 증명을 한 단계씩 따라가면서 무엇이 일어나는지 이해해 보고,
남은 부분을 채워 보세요.
마지막에는 `invFun_eq`를 써야 합니다.
여기서 `sbAux`로 재작성하면 `sbAux f g 0`이
대응하는 정의 방정식(defining equation)의 오른쪽으로 치환된다는 점에도 주목하세요.

```
theorem sb_right_inv {x : α} (hx : x ∉ sbSet f g) : g (invFun g x) = x := by
 have : x ∈ g '' univ := by
 contrapose! hx
 rw [sbSet, mem_iUnion]
 use 0
 rw [sbAux, mem_diff]
 sorry
 have : ∃ y, g y = x := by
 sorry
 sorry

```

이제 `h`가 단사임을 증명하겠습니다.
비형식적으로는 논증이 다음과 같습니다.
먼저 `h(x₁) = h(x₂)`라고 가정합니다.
`x₁`이 `A` 안에 있다면 `h(x₁) = f(x₁)`입니다.
그리고 다음과 같이 `x₂`도 `A` 안에 있음을 보일 수 있습니다.
만약 그렇지 않다면 `h(x₂) = g^{-1}(x₂)`입니다.
`f(x₁) = h(x₁) = h(x₂)`로부터 `g(f(x₁)) = x₂`를 얻습니다.
`x₁`이 `A` 안에 있으므로 `A`의 정의에 따라 `x₂`도 `A` 안에 있어야 하며,
이는 모순입니다.
따라서 `x₁`이 `A` 안에 있으면 `x₂`도 `A` 안에 있습니다.
그러면 `f(x₁) = h(x₁) = h(x₂) = f(x₂)`이고,
`f`의 단사성에 의해 `x₁ = x₂`입니다.
대칭적인 논증으로,
`x₂`가 `A` 안에 있으면 `x₁`도 `A` 안에 있으며,
다시 `x₁ = x₂`를 얻습니다.

남는 유일한 경우는 `x₁`, `x₂`가 모두 `A`에 속하지 않는 경우입니다.
이때는
`g^{-1}(x₁) = h(x₁) = h(x₂) = g^{-1}(x₂)`입니다.
양변에 `g`를 적용하면 `x₁ = x₂`가 됩니다.

다시 한 번,
아래 증명을 한 단계씩 따라가면서 이 논증이 Lean에서 어떻게 구현되는지 살펴보길 권합니다.
`sb_right_inv`를 사용해 증명을 마무리해 보세요.

```
theorem sb_injective (hf : Injective f) : Injective (sbFun f g) := by
 set A := sbSet f g with A_def
 set h := sbFun f g with h_def
 intro x₁ x₂
 intro (hxeq : h x₁ = h x₂)
 show x₁ = x₂
 simp only [h_def, sbFun, ← A_def] at hxeq
 by_cases xA : x₁ ∈ A ∨ x₂ ∈ A
 · wlog x₁A : x₁ ∈ A generalizing x₁ x₂ hxeq xA
 · symm
 apply this hxeq.symm xA.symm (xA.resolve_left x₁A)
 have x₂A : x₂ ∈ A := by
 apply _root_.not_imp_self.mp
 intro (x₂nA : x₂ ∉ A)
 rw [if_pos x₁A, if_neg x₂nA] at hxeq
 rw [A_def, sbSet, mem_iUnion] at x₁A
 have x₂eq : x₂ = g (f x₁) := by
 sorry
 rcases x₁A with ⟨n, hn⟩
 rw [A_def, sbSet, mem_iUnion]
 use n + 1
 simp [sbAux]
 exact ⟨x₁, hn, x₂eq.symm⟩
 sorry
 push_neg at xA
 sorry

```

이 증명은 몇 가지 새로운 전술(tactic)을 도입합니다.
먼저 `set` 전술에 주목하세요.
이는 `sbSet f g`와 `sbFun f g`에 대해 각각 약어(abbreviation) `A`, `h`를 도입합니다.
그리고 대응하는 정의 방정식에 `A_def`, `h_def`라는 이름을 붙입니다.
이 약어들은 정의적(definitional)이므로,
Lean은 필요할 때 자동으로 펼치기도 합니다.
하지만 항상 그런 것은 아닙니다.
예를 들어 `rw`를 사용할 때는 보통 `A_def`, `h_def`를 명시해야 합니다.
따라서 이런 정의는 절충(tradeoff)을 가져옵니다.
식을 더 짧고 읽기 쉽게 만들지만,
때로는 우리가 더 많은 수고를 해야 합니다.

좀 더 흥미로운 전술은 `wlog`입니다.
이는 위의 비형식적 증명에서 쓰인 대칭성 논증(symmetry argument)을 캡슐화(encapsulate)합니다.
지금 여기서 자세히 다루지는 않겠지만,
우리가 원하는 것을 정확히 해 준다는 점에 주목하세요.
전술 위에 마우스를 올리면 문서(documentation)를 볼 수 있습니다.

전사성(surjectivity)에 대한 논증은 더 쉽습니다.
`β`의 원소 `y`가 주어지면,
`g(y)`가 `A`에 속하는지에 따라 두 경우로 나눕니다.
만약 속한다면,
그것은 가장 바깥 띠 `S_0`에는 속할 수 없습니다.
정의상 `S_0`는 `g`의 상과 서로소이기 때문입니다.
따라서 `g(y)`는 어떤 `n`에 대해 `S_{n+1}`의 원소입니다.
이는 `S_n` 안의 어떤 `x`에 대해
`g(y) = g(f(x))` 꼴이라는 뜻입니다.
`g`의 단사성에 의해 `f(x) = y`를 얻습니다.
반대로 `g(y)`가 `A`의 여집합에 있다면,
즉시 `h(g(y)) = y`가 되므로 끝입니다.

다시 한 번,
증명을 따라가며 남은 부분을 채워 보세요.
전술 `rcases n with _ | n`은
`g y ∈ sbAux f g 0`인 경우와
`g y ∈ sbAux f g (n + 1)`인 경우로 분할합니다.
두 경우 모두에서 `simp [sbAux]`를 호출하면
`sbAux`의 대응하는 정의 방정식이 적용됩니다.

```
theorem sb_surjective (hg : Injective g) : Surjective (sbFun f g) := by
 set A := sbSet f g with A_def
 set h := sbFun f g with h_def
 intro y
 by_cases gyA : g y ∈ A
 · rw [A_def, sbSet, mem_iUnion] at gyA
 rcases gyA with ⟨n, hn⟩
 rcases n with _ | n
 · simp [sbAux] at hn
 simp [sbAux] at hn
 rcases hn with ⟨x, xmem, hx⟩
 use x
 have : x ∈ A := by
 rw [A_def, sbSet, mem_iUnion]
 exact ⟨n, xmem⟩
 rw [h_def, sbFun, if_pos this]
 apply hg hx

 sorry

```

이제 모든 조각을 합칠 수 있습니다.
최종 진술은 짧고 깔끔하며,
증명은 `Bijective h`가 `Injective h ∧ Surjective h`로 전개된다는 사실을 사용합니다.

```
theorem schroeder_bernstein {f : α → β} {g : β → α} (hf : Injective f) (hg : Injective g) :
 ∃ h : α → β, Bijective h := by
 use sbFun f g
 constructor
 · apply sb_injective hf
 apply sb_surjective hg

```
