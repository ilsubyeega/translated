# 9. 군과 환(Groups and Rings)

우리는 [2.2절](C02_Basics.html#proving-identities-in-algebraic-structures)에서
군(group)과 환(ring)의 연산에 대해 어떻게 추론하는지 보았습니다.
이후 [7.2절](C07_Structures.html#section-algebraic-structures)에서는
군 구조(group structure) 같은 추상적 대수 구조(abstract algebraic structure)를 정의하는 법과,
가우스 정수(Gaussian integers) 위의 환 구조처럼 구체적인 인스턴스(instance)를 만드는 법을 보았습니다.
[8장](C08_Hierarchies.html#hierarchies)은
이러한 추상 구조들의 계층(hierarchy)을 Mathlib에서 어떻게 다루는지 설명했습니다.

이 장에서는 군과 환을 조금 더 자세히 다룹니다.
물론 Mathlib이 계속 성장하고 있기 때문에,
이 주제들에 대한 Mathlib의 처리를 모두 다 살펴볼 수는 없습니다.
하지만 라이브러리에 들어가는 입구(entry point)를 제시하고,
핵심 개념이 실제로 어떻게 쓰이는지 보여 주겠습니다.
[8장](C08_Hierarchies.html#hierarchies)의 설명과 일부 겹치는 부분도 있지만,
여기서는 이 주제들이 왜 그렇게 설계되었는지보다
Mathlib을 어떻게 사용하는지에 초점을 맞출 것입니다.
따라서 몇몇 예제를 제대로 이해하려면
[8장](C08_Hierarchies.html#hierarchies)의 배경을 다시 훑어보아야 할 수도 있습니다.

## 9.1. 모노이드와 군(Monoids and Groups)

### 9.1.1. 모노이드와 그 준동형사상(Monoids and their morphisms)

추상대수학(abstract algebra) 강의는 보통 군(group)에서 시작한 뒤
환(ring), 체(field), 벡터 공간(vector space)으로 나아갑니다.
그런데 환에서의 곱셈(multiplication)을 논할 때는 다소 비틀린 설명이 필요합니다.
곱셈 연산은 군 구조에서 오지 않지만,
군론(group theory)에서 하던 많은 증명이 거의 그대로 새로운 맥락으로 옮겨지기 때문입니다.
종이와 펜으로 수학을 할 때 가장 흔한 해결책은 그런 증명을 연습문제로 남기는 것입니다.
하지만 더 비효율적일 수는 있어도 더 안전하고,
형식화(formalization)에도 더 잘 맞는 방법은 모노이드(monoid)를 사용하는 것입니다.
타입 `M` 위의 *모노이드(monoid)* 구조는
결합법칙(associativity)을 만족하고 항등원(neutral element)을 갖는 내부 합성법칙(internal composition law)입니다.
모노이드는 주로 군과 환의 곱셈 구조를 모두 수용하기 위해 사용됩니다.
하지만 자연스러운 예도 많습니다.
예를 들어 자연수에 덧셈을 준 구조는 모노이드입니다.

실용적인 관점에서 보면,
Mathlib을 사용할 때 모노이드를 대부분 의식하지 않아도 됩니다.
하지만 Mathlib 파일을 훑어보며 보조정리(lemma)를 찾을 때는
모노이드가 존재한다는 사실을 알고 있어야 합니다.
그렇지 않으면 어떤 명제를 군 이론 파일에서 찾다가,
실제로는 원소의 역원(inverse)을 전혀 요구하지 않기 때문에
모노이드 쪽에서 정의되어 있는 것을 놓칠 수 있습니다.

타입 `M` 위의 모노이드 구조들의 타입은 `Monoid M`입니다.
함수 `Monoid`는 타입 클래스(type class)이므로,
거의 항상 인스턴스 암시적 인자(instance implicit argument),
즉 대괄호(square bracket) 안에 나타납니다.
기본적으로 `Monoid`는 연산에 곱셈 표기(multiplicative notation)를 사용합니다.
덧셈 표기(additive notation)를 쓰려면 `AddMonoid`를 사용하면 됩니다.
이 구조들의 가환(commutative) 버전은 앞에 `Comm` 접두사를 붙입니다.

```
example {M : Type*} [Monoid M] (x : M) : x * 1 = x := mul_one x

example {M : Type*} [AddCommMonoid M] (x y : M) : x + y = y + x := add_comm x y

```

비록 `AddMonoid`도 라이브러리에 있기는 하지만,
비가환(non-commutative) 연산에 덧셈 표기를 쓰는 것은 대체로 혼란스럽다는 점에 유의하세요.

모노이드 `M`, `N` 사이의 준동형사상(morphism) 타입은 `MonoidHom M N`이고,
`M →* N`으로 씁니다.
Lean은 이런 준동형사상을 `M`에서 `N`으로 가는 함수(function)로 자동 인식하므로,
`M`의 원소에 그대로 적용할 수 있습니다.
가법 버전(additive version)은 `AddMonoidHom`이며 `M →+ N`으로 씁니다.

```
example {M N : Type*} [Monoid M] [Monoid N] (x y : M) (f : M →* N) : f (x * y) = f x * f y :=
 f.map_mul x y

example {M N : Type*} [AddMonoid M] [AddMonoid N] (f : M →+ N) : f 0 = 0 :=
 f.map_zero

```

이러한 준동형사상은 번들된 사상(bundled map)입니다.
즉, 함수와 그 함수가 만족하는 성질 일부를 한데 묶어 둔 것입니다.
[8.2절](C08_Hierarchies.html#section-hierarchies-morphisms)에서 번들된 사상을 설명했는데,
여기서는 다만 그에 따른 약간 아쉬운 결과 하나만 짚고 넘어가겠습니다.
사상을 합성(compose)할 때 보통의 함수 합성(function composition)을 바로 쓸 수는 없습니다.
대신 `MonoidHom.comp`와 `AddMonoidHom.comp`를 사용해야 합니다.

```
example {M N P : Type*} [AddMonoid M] [AddMonoid N] [AddMonoid P]
 (f : M →+ N) (g : N →+ P) : M →+ P := g.comp f

```

### 9.1.2. 군과 그 준동형사상(Groups and their morphisms)

이제 모든 원소가 역원(inverse)을 가진다는 추가 성질을 더한 모노이드인 군(group)에 대해
더 많은 이야기를 하겠습니다.

```
example {G : Type*} [Group G] (x : G) : x * x⁻¹ = 1 := mul_inv_cancel x

```

앞서 본 `ring` 전술(tactic)과 비슷하게,
군에서 성립하는 항등식(identity)을 증명해 주는 `group` 전술도 있습니다.
(동등하게 말하면 자유군(free group)에서 성립하는 항등식을 증명합니다.)

```
example {G : Type*} [Group G] (x y z : G) : x * (y * z) * (x * z)⁻¹ * (x * y * x⁻¹)⁻¹ = 1 := by
 group

```

가환 가법군(commutative additive group)에서의 항등식을 위한 `abel` 전술도 있습니다.

```
example {G : Type*} [AddCommGroup G] (x y z : G) : z + x + (y - z - x) = y := by
 abel

```

흥미롭게도 군 준동형사상(group morphism)은
군 사이의 모노이드 준동형사상(monoid morphism)에 지나지 않습니다.
따라서 앞의 예제를 그대로 복사해서 `Monoid`만 `Group`으로 바꾸면 됩니다.

```
example {G H : Type*} [Group G] [Group H] (x y : G) (f : G →* H) : f (x * y) = f x * f y :=
 f.map_mul x y

```

물론 다음과 같은 새 성질도 얻습니다.

```
example {G H : Type*} [Group G] [Group H] (x : G) (f : G →* H) : f (x⁻¹) = (f x)⁻¹ :=
 f.map_inv x

```

군 준동형사상을 구성할 때,
모노이드 준동형사상의 정의가 항등원을 항등원으로 보내는 조건까지 요구하므로
불필요한 일을 더 해야 하는 것은 아닌지 걱정할 수도 있습니다.
군 준동형의 경우 이 성질은 자동으로 따라오기 때문입니다.
실제로는 그 추가 작업이 그리 어렵지 않지만,
그마저 피하려면 합성법칙과 양립하는 함수로부터
군 준동형사상을 만들어 주는 함수가 있습니다.

```
example {G H : Type*} [Group G] [Group H] (f : G → H) (h : ∀ x y, f (x * y) = f x * f y) :
 G →* H :=
 MonoidHom.mk' f h

```

군(또는 모노이드) 동형(isomorphism)의 타입 `MulEquiv`도 있습니다.
표기는 `≃*`이고,
가법 버전은 `AddEquiv`이며 `≃+`로 씁니다.
`f : G ≃* H`의 역은 `MulEquiv.symm f : H ≃* G`,
`f`와 `g`의 합성은 `MulEquiv.trans f g`,
`G`의 항등 동형(identity isomorphism)은 `MulEquiv.refl G`입니다.
익명 투영 표기(anonymous projector notation)를 쓰면 앞의 둘은 각각
`f.symm`, `f.trans g`라고 쓸 수 있습니다.
이 타입의 원소는 필요할 때 자동으로 준동형사상이나 함수로 강제 변환(coerce)됩니다.

```
example {G H : Type*} [Group G] [Group H] (f : G ≃* H) :
 f.trans f.symm = MulEquiv.refl G :=
 f.self_trans_symm

```

`MulEquiv.ofBijective`를 사용하면 전단사(bijective) 준동형사상에서 동형을 만들 수 있습니다.
이 경우 역함수는 비계산적(noncomputable)이 됩니다.

```
noncomputable example {G H : Type*} [Group G] [Group H]
 (f : G →* H) (h : Function.Bijective f) :
 G ≃* H :=
 MulEquiv.ofBijective f h

```

### 9.1.3. 부분군(Subgroups)

군 준동형사상이 번들된 구조인 것과 마찬가지로,
`G`의 부분군(subgroup)도 적절한 닫힘 성질(closure property)을 갖는
`G`의 부분집합을 함께 묶어 놓은 번들 구조입니다.

```
example {G : Type*} [Group G] (H : Subgroup G) {x y : G} (hx : x ∈ H) (hy : y ∈ H) :
 x * y ∈ H :=
 H.mul_mem hx hy

example {G : Type*} [Group G] (H : Subgroup G) {x : G} (hx : x ∈ H) :
 x⁻¹ ∈ H :=
 H.inv_mem hx

```

위 예제에서 중요한 점은
`Subgroup G`가 `G`의 부분군들의 타입(type)이라는 것이지,
`H`가 `Set G`의 원소일 때의 술어(predicate) `IsSubgroup H`가 아니라는 것입니다.
`Subgroup G`에는 `Set G`로의 강제 변환(coercion)과
`G` 위의 멤버십 술어(membership predicate)가 주어져 있습니다.
왜 이런 방식을 쓰는지는 [8.3절](C08_Hierarchies.html#section-hierarchies-subobjects)을 참고하세요.

물론 두 부분군이 같다는 것은 정확히 같은 원소를 가진다는 것과 동치입니다.
이 사실은 `ext` 전술과 함께 사용할 수 있도록 등록되어 있어서,
두 집합이 같음을 보일 때와 같은 방식으로 두 부분군의 같음을 증명할 수 있습니다.

예를 들어 `ℤ`가 `ℚ`의 가법 부분군(additive subgroup)이라는 것을 서술하고 증명하려면,
실제로는 `AddSubgroup ℚ` 타입의 항(term) 하나를 만들어야 합니다.
그 항을 `Set ℚ`로 투영(projection)하면 `ℤ`,
더 정확히는 `ℚ` 안에 들어간 `ℤ`의 상(image)이 되어야 합니다.

```
example : AddSubgroup ℚ where
 carrier := Set.range ((↑) : ℤ → ℚ)
 add_mem' := by
 rintro _ _ ⟨n, rfl⟩ ⟨m, rfl⟩
 use n + m
 simp
 zero_mem' := by
 use 0
 simp
 neg_mem' := by
 rintro _ ⟨n, rfl⟩
 use -n
 simp

```

타입 클래스(type class)를 통해,
Mathlib은 군의 부분군이 다시 군 구조를 물려받는다는 것을 알고 있습니다.

```
example {G : Type*} [Group G] (H : Subgroup G) : Group H := inferInstance

```

이 예제는 약간 미묘합니다.
객체 `H`는 타입이 아니지만,
Lean은 이를 `G`의 부분형(subtype)으로 해석하여 자동으로 타입으로 강제 변환합니다.
따라서 위 예제는 다음과 같이 더 명시적으로 다시 쓸 수 있습니다.

```
example {G : Type*} [Group G] (H : Subgroup G) : Group {x : G // x ∈ H} := inferInstance

```

`Set G → Prop` 형태의 술어 `IsSubgroup` 대신
`Subgroup G`라는 타입을 갖는 중요한 장점은,
`Subgroup G`에 추가 구조를 쉽게 줄 수 있다는 점입니다.
특히 포함관계(inclusion)에 관해 완비 격자(complete lattice) 구조를 갖습니다.
예를 들어 `G`의 두 부분군의 교집합이 다시 부분군이라는 보조정리를 두는 대신,
우리는 격자 연산 `⊓`로 그 교집합을 구성합니다.
그리고 나서 격자에 대한 임의의 보조정리를 이 구성에 적용할 수 있습니다.

두 부분군의 하한(infimum)을 받치는 집합이 정의상 실제 교집합과 같다는 것을 확인해 봅시다.

```
example {G : Type*} [Group G] (H H' : Subgroup G) :
 ((H ⊓ H' : Subgroup G) : Set G) = (H : Set G) ∩ (H' : Set G) := rfl

```

기저 집합의 교집합에 불과해 보이는 것에 다른 표기를 쓰는 것이 이상해 보일 수 있습니다.
하지만 상한(supremum) 연산과 집합 합집합(union) 사이에는 이런 대응이 일반적으로 성립하지 않습니다.
부분군의 합집합은 보통 부분군이 아니기 때문입니다.
대신 합집합이 생성하는 부분군을 써야 하며,
이것은 `Subgroup.closure`로 표현합니다.

```
example {G : Type*} [Group G] (H H' : Subgroup G) :
 ((H ⊔ H' : Subgroup G) : Set G) = Subgroup.closure ((H : Set G) ∪ (H' : Set G)) := by
 rw [Subgroup.sup_eq_closure]

```

또 다른 미묘한 점은 `G` 자체는 `Subgroup G` 타입이 아니라는 것입니다.
따라서 `G`를 `G`의 부분군으로 본 대상을 가리킬 수 있는 방법이 필요합니다.
이 역시 격자 구조가 제공합니다.
전체 부분군(full subgroup)은 이 격자의 꼭대기 원소(top element)입니다.

```
example {G : Type*} [Group G] (x : G) : x ∈ (⊤ : Subgroup G) := trivial

```

마찬가지로 이 격자의 바닥 원소(bottom element)는
항등원(neutral element) 하나만을 원소로 갖는 부분군입니다.

```
example {G : Type*} [Group G] (x : G) : x ∈ (⊥ : Subgroup G) ↔ x = 1 := Subgroup.mem_bot

```

군과 부분군을 다루는 연습으로,
주어진 군의 원소 하나로 부분군의 켤레(conjugate)를 정의해 보세요.

```
def conjugate {G : Type*} [Group G] (x : G) (H : Subgroup G) : Subgroup G where
 carrier := {a : G | ∃ h, h ∈ H ∧ a = x * h * x⁻¹}
 one_mem' := by
 dsimp
 sorry
 inv_mem' := by
 dsimp
 sorry
 mul_mem' := by
 dsimp
 sorry

```

앞의 두 주제를 연결하면,
군 준동형사상을 통해 부분군을 전방향으로 보내거나(push forward)
역방향으로 당겨올(pull back) 수 있습니다.
Mathlib의 명명 규칙(naming convention)에서는 이를 각각 `map`과 `comap`이라 부릅니다.
수학에서 가장 흔한 말은 아니지만,
“pushforward”나 “direct image”보다 짧다는 장점이 있습니다.

```
example {G H : Type*} [Group G] [Group H] (G' : Subgroup G) (f : G →* H) : Subgroup H :=
 Subgroup.map f G'

example {G H : Type*} [Group G] [Group H] (H' : Subgroup H) (f : G →* H) : Subgroup G :=
 Subgroup.comap f H'

#check Subgroup.mem_map
#check Subgroup.mem_comap

```

특히 준동형사상 `f` 아래에서 바닥 부분군(bottom subgroup)의 원상(preimage)은
`f`의 *핵(kernel)* 이라 불리는 부분군이고,
`f`의 상(range) 역시 부분군입니다.

```
example {G H : Type*} [Group G] [Group H] (f : G →* H) (g : G) :
 g ∈ MonoidHom.ker f ↔ f g = 1 :=
 f.mem_ker

example {G H : Type*} [Group G] [Group H] (f : G →* H) (h : H) :
 h ∈ MonoidHom.range f ↔ ∃ g : G, f g = h :=
 f.mem_range

```

군 준동형사상과 부분군을 다루는 연습으로,
몇 가지 기초적인 성질을 증명해 봅시다.
이들은 이미 Mathlib에 증명되어 있으므로,
이 연습에서 얻을 것이 있다면 `exact?`를 너무 빨리 쓰지 않는 편이 좋습니다.

```
section exercises
variable {G H : Type*} [Group G] [Group H]

open Subgroup

example (φ : G →* H) (S T : Subgroup H) (hST : S ≤ T) : comap φ S ≤ comap φ T := by
 sorry

example (φ : G →* H) (S T : Subgroup G) (hST : S ≤ T) : map φ S ≤ map φ T := by
 sorry

variable {K : Type*} [Group K]

-- 부분군(subgroup)의 등식을 증명할 때 `ext` 전술(tactic)을 사용할 수 있음을 기억하자.
example (φ : G →* H) (ψ : H →* K) (U : Subgroup K) :
 comap (ψ.comp φ) U = comap φ (comap ψ U) := by
 sorry

-- 부분군을 한 준동형사상(homomorphism)을 따라 보낸 다음 다시 다른 준동형사상을 따라 보내는 것은
-- 그 준동형사상들의 합성(composite)을 따라 한 번에 보내는 것과 같다.
example (φ : G →* H) (ψ : H →* K) (S : Subgroup G) :
 map (ψ.comp φ) S = map ψ (S.map φ) := by
 sorry

end exercises

```

Mathlib에서 부분군을 소개하는 이 단락을
두 개의 아주 고전적인 결과로 마무리합시다.
라그랑주 정리(Lagrange theorem)는 유한군(finite group)의 부분군의 기수(cardinality)가
전체 군의 기수를 나눈다고 말합니다.
실로우의 제1정리(Sylow’s first theorem)는 라그랑주 정리의 유명한 부분적 역(converse)입니다.

Mathlib의 이 부분은 일부 계산(computation)이 가능하도록 구성되어 있지만,
다음 `open scoped` 명령을 사용하면
Lean에게 비구성적 논리(nonconstructive logic)를 사용하라고 지시할 수 있습니다.

```
open scoped Classical

example {G : Type*} [Group G] (G' : Subgroup G) : Nat.card G' ∣ Nat.card G :=
 ⟨G'.index, mul_comm G'.index _ ▸ G'.index_mul_card.symm⟩

open Subgroup

example {G : Type*} [Group G] [Finite G] (p : ℕ) {n : ℕ} [Fact p.Prime]
 (hdvd : p ^ n ∣ Nat.card G) : ∃ K : Subgroup G, Nat.card K = p ^ n :=
 Sylow.exists_subgroup_card_pow_prime p hdvd

```

다음 두 연습문제는 라그랑주 정리의 한 귀결(corollary)을 도출합니다.
(이 역시 이미 Mathlib에 있으므로 `exact?`를 너무 빨리 쓰지 마세요.)

```
lemma eq_bot_iff_card {G : Type*} [Group G] {H : Subgroup G} :
 H = ⊥ ↔ Nat.card H = 1 := by
 suffices (∀ x ∈ H, x = 1) ↔ ∃ x ∈ H, ∀ a ∈ H, a = x by
 simpa [eq_bot_iff_forall, Nat.card_eq_one_iff_exists]
 sorry

#check card_dvd_of_le

lemma inf_bot_of_coprime {G : Type*} [Group G] (H K : Subgroup G)
 (h : (Nat.card H).Coprime (Nat.card K)) : H ⊓ K = ⊥ := by
 sorry

```

### 9.1.4. 구체적인 군(Concrete groups)

Mathlib에서는 구체적인 군(concrete group)도 다룰 수 있지만,
보통 추상 이론을 다루는 것보다 조금 더 복잡합니다.
예를 들어 임의의 타입 `X`에 대해,
`X`의 순열(permutation) 군은 `Equiv.Perm X`입니다.
특히 대칭군(symmetric group) \(\mathfrak{S}_n\)은 `Equiv.Perm (Fin n)`입니다.
이 군에 대해 추상적인 결과를 서술할 수 있습니다.
예를 들어 `X`가 유한이면 `Equiv.Perm X`가 순환(cycle)들로 생성된다고 말할 수 있습니다.

```
open Equiv

example {X : Type*} [Finite X] : Subgroup.closure {σ : Perm X | Perm.IsCycle σ} = ⊤ :=
 Perm.closure_isCycle

```

한편 완전히 구체적으로 내려가 실제 순환들의 곱을 계산할 수도 있습니다.
아래에서는 주어진 식에 `simp` 전술을 적용하는 `#simp` 명령을 씁니다.
표기 `c[]`는 순환 치환(cyclic permutation)을 정의하는 데 사용됩니다.
이 예제의 결과는 `ℕ`의 순열입니다.
첫 번째 숫자에 `(1 : Fin 5)` 같은 타입 표기를 붙이면
`Perm (Fin 5)`에서의 계산으로 바꿀 수 있습니다.

```
#simp [mul_assoc] c[1, 2, 3] * c[2, 3, 4]

```

구체적인 군을 다루는 또 다른 방법은 자유군(free group)과 군 표현(group presentation)을 사용하는 것입니다.
타입 `α` 위의 자유군은 `FreeGroup α`이고,
포함 사상(inclusion map)은 `FreeGroup.of : α → FreeGroup α`입니다.
예를 들어 `a`, `b`, `c`라는 세 원소를 가진 타입 `S`를 정의하고,
그에 대응하는 자유군의 원소 `ab⁻¹`을 정의해 봅시다.

```
section FreeGroup

inductive S | a | b | c

open S

def myElement : FreeGroup S := (.of a) * (.of b)⁻¹

```

여기서는 정의의 기대 타입(expected type)을 명시해 두었기 때문에,
Lean은 `.of`가 `FreeGroup.of`를 뜻한다는 것을 압니다.

자유군의 보편성(universal property)은 `FreeGroup.lift` 동치(equivalence)로 구현되어 있습니다.
예를 들어 `FreeGroup S`에서 `Perm (Fin 5)`로 가는 군 준동형사상을 정의해 봅시다.
이 준동형사상은
`a`를 `c[1, 2, 3]`으로,
`b`를 `c[2, 3, 1]`으로,
`c`를 `c[2, 3]`으로 보냅니다.

```
def myMorphism : FreeGroup S →* Perm (Fin 5) :=
 FreeGroup.lift fun | .a => c[1, 2, 3]
 | .b => c[2, 3, 1]
 | .c => c[2, 3]

```

마지막 구체적 예제로,
세제곱이 1인 단일 생성원(generator) 하나로 생성되는 군을 정의해 봅시다.
(따라서 이 군은 \(\mathbb{Z}/3\)과 동형일 것입니다.)
그리고 그 군에서 `Perm (Fin 5)`로 가는 준동형사상을 만들어 봅시다.

원소가 정확히 하나뿐인 타입으로는 `Unit`를 사용하겠습니다.
유일한 원소는 `()`로 씁니다.
함수 `PresentedGroup`은 관계식(relations)의 집합,
즉 어떤 자유군의 원소들의 집합을 받아,
그 관계식들이 생성하는 정규 부분군(normal subgroup)으로 나눈 몫군(quotient group)을 돌려줍니다.
(더 일반적인 몫은 [9.1.6절](#quotient-groups)에서 다루겠습니다.)
어떤 정의 뒤에 이 과정을 감추고 있으므로,
`myGroup` 위에 군 인스턴스가 생성되도록 `deriving Group`을 사용합니다.

```
def myGroup := PresentedGroup {.of () ^ 3} deriving Group

```

제시군(presented group)의 보편성은
관계식들을 목표 군의 항등원으로 보내는 함수로부터
그 군에서 나가는 준동형사상을 만들 수 있게 해 줍니다.
따라서 그런 함수 하나와,
그 조건이 실제로 성립한다는 증명이 필요합니다.
그 뒤 `PresentedGroup.toGroup`에 이 증명을 넣으면
원하는 군 준동형사상을 얻을 수 있습니다.

```
def myMap : Unit → Perm (Fin 5)
| () => c[1, 2, 3]

lemma compat_myMap :
 ∀ r ∈ ({.of () ^ 3} : Set (FreeGroup Unit)), FreeGroup.lift myMap r = 1 := by
 rintro _ rfl
 simp
 decide

def myNewMorphism : myGroup →* Perm (Fin 5) := PresentedGroup.toGroup compat_myMap

end FreeGroup

```

### 9.1.5. 군 작용(Group actions)

군론(group theory)이 수학의 다른 분야와 만나는 중요한 방식 가운데 하나는
군 작용(group action)을 통해서입니다.
군 `G`가 어떤 타입 `X`에 작용한다는 것은
사실상 `G`에서 `Equiv.Perm X`로 가는 준동형사상 하나에 지나지 않습니다.
그런 의미에서 군 작용은 이미 앞에서 다룬 셈입니다.
하지만 우리는 그 준동형사상을 매번 들고 다니고 싶지는 않습니다.
가능한 한 Lean이 자동으로 추론해 주기를 원합니다.
그래서 이를 위한 타입 클래스가 있으며,
그것이 바로 `MulAction G X`입니다.
이 설정의 단점은 같은 군이 같은 타입에 여러 방식으로 작용할 때,
서로 다른 타입 동의어(type synonym)를 만들어 각각 다른
타입 클래스 인스턴스를 달아야 하는 등 약간의 우회가 필요하다는 점입니다.

이 덕분에 군 원소 `g`가 점 `x`에 작용하는 것을 `g • x`로 쓸 수 있습니다.

```
noncomputable section GroupActions

example {G X : Type*} [Group G] [MulAction G X] (g g': G) (x : X) :
 g • (g' • x) = (g * g') • x :=
 (mul_smul g g' x).symm

```

가법군(additive group)에 대한 버전인 `AddAction`도 있으며,
이 경우 작용 표기는 `+ᵥ`입니다.
이는 예를 들어 아핀 공간(affine space)의 정의에 쓰입니다.

```
example {G X : Type*} [AddGroup G] [AddAction G X] (g g' : G) (x : X) :
 g +ᵥ (g' +ᵥ x) = (g + g') +ᵥ x :=
 (add_vadd g g' x).symm

```

기저가 되는 군 준동형사상은 `MulAction.toPermHom`이라 불립니다.

```
open MulAction

example {G X : Type*} [Group G] [MulAction G X] : G →* Equiv.Perm X :=
 toPermHom G X

```

예시로 임의의 군 `G`를 순열군(permutation group) `Perm G` 안에 넣는
케일리 동형 삽입(Cayley isomorphism embedding)을 정의해 봅시다.

```
def CayleyIsoMorphism (G : Type*) [Group G] : G ≃* (toPermHom G G).range :=
 Equiv.Perm.subgroupOfMulAction G G

```

위 정의 이전까지는 사실 군이 아니라 모노이드(monoid)만 있어도 충분했습니다.
(정말로는 곱셈 연산만 있는 타입이어도 상당 부분 가능합니다.)

군이라는 조건이 본격적으로 중요해지는 곳은
`X`를 궤도(orbit)들로 분할하려 할 때입니다.
그에 해당하는 `X` 위의 동치관계(equivalence relation)는 `MulAction.orbitRel`이라 불립니다.
이는 전역 인스턴스(global instance)로 선언되어 있지는 않습니다.

```
example {G X : Type*} [Group G] [MulAction G X] : Setoid X := orbitRel G X

```

이를 이용하면 `X`가 `G`의 작용 아래에서 궤도들로 분할된다고 서술할 수 있습니다.
정확히는 `X`와 의존 곱(dependent product)
`(ω : orbitRel.Quotient G X) × (orbit G (Quotient.out' ω))`
사이에 전단사(bijection)가 주어집니다.
여기서 `Quotient.out' ω`는 `ω`로 사영(projection)되는 원소 하나를 택할 뿐입니다.
이 의존 곱의 원소는 `⟨ω, x⟩` 꼴의 쌍인데,
`x`의 타입 `orbit G (Quotient.out' ω)`가 `ω`에 의존한다는 점을 기억하세요.

```
example {G X : Type*} [Group G] [MulAction G X] :
 X ≃ (ω : orbitRel.Quotient G X) × (orbit G (Quotient.out ω)) :=
 MulAction.selfEquivSigmaOrbits G X

```

특히 `X`가 유한이면,
이를 `Fintype.card_congr`, `Fintype.card_sigma`와 결합하여
`X`의 기수가 각 궤도의 기수의 합(sum)이라는 것을 얻을 수 있습니다.
더 나아가 각 궤도는 안정자(stabilizer)가 왼쪽 번역(left translation)으로 작용한 몫과 동형입니다.
부분군이 왼쪽 번역으로 작용하는 이 구조는
부분군에 의한 군의 몫을 `/` 표기로 정의하는 데 쓰입니다.
따라서 다음과 같이 간결하게 말할 수 있습니다.

```
example {G X : Type*} [Group G] [MulAction G X] (x : X) :
 orbit G x ≃ G ⧸ stabilizer G x :=
 MulAction.orbitEquivQuotientStabilizer G x

```

위 두 결과를 조합한 중요한 특수한 경우는,
`X`가 군 `G` 자체이고 부분군 `H`가 번역(translation)으로 작용하는 경우입니다.
이때 모든 안정자는 자명(trivial)하므로 모든 궤도는 `H`와 동형이고,
다음을 얻습니다.

```
example {G : Type*} [Group G] (H : Subgroup G) : G ≃ (G ⧸ H) × H :=
 groupEquivQuotientProdSubgroup

```

이는 앞에서 본 라그랑주 정리의 개념적(conceptual) 변형이라 할 수 있습니다.
이 버전에는 유한성 가정(finiteness assumption)이 전혀 없다는 점에 주의하세요.

이 절의 연습문제로,
앞에서 정의한 `conjugate`를 사용해 군이 자신의 부분군들에 켤레작용(conjugation)하는 구조를 만들어 봅시다.

```
variable {G : Type*} [Group G]

lemma conjugate_one (H : Subgroup G) : conjugate 1 H = H := by
 sorry

instance : MulAction G (Subgroup G) where
 smul := conjugate
 one_smul := by
 sorry
 mul_smul := by
 sorry

end GroupActions

```

### 9.1.6. 몫군(Quotient groups)

위에서 부분군이 군에 작용하는 논의에서 `G ⧸ H`라는 몫이 등장했습니다.
일반적으로 이것은 그저 하나의 타입(type)일 뿐입니다.
그러나 `H`가 정규 부분군(normal subgroup)일 때,
몫 사상(quotient map)이 군 준동형사상이 되도록 `G ⧸ H`에 군 구조를 줄 수 있으며,
그런 군 구조는 유일합니다.

정규성(normality) 가정은 타입 클래스 `Subgroup.Normal`로 표현되어 있어서,
타입 클래스 추론(type class inference)이 이 정보를 이용해
몫 위의 군 구조를 이끌어낼 수 있습니다.

```
noncomputable section QuotientGroup

example {G : Type*} [Group G] (H : Subgroup G) [H.Normal] : Group (G ⧸ H) := inferInstance

example {G : Type*} [Group G] (H : Subgroup G) [H.Normal] : G →* G ⧸ H :=
 QuotientGroup.mk' H

```

몫군의 보편성(universal property)은 `QuotientGroup.lift`로 접근합니다.
즉, 군 준동형사상 `φ`의 핵(kernel)이 `N`을 포함하기만 하면,
`φ`는 `G ⧸ N`으로 내려갑니다(descend).

```
example {G : Type*} [Group G] (N : Subgroup G) [N.Normal] {M : Type*}
 [Group M] (φ : G →* M) (h : N ≤ MonoidHom.ker φ) : G ⧸ N →* M :=
 QuotientGroup.lift N φ h

```

위 코드 조각에서 목표 군을 `M`이라 쓴 것은,
사실 `M`에는 모노이드 구조(monoid structure)만 있어도 충분하다는 힌트입니다.

중요한 특수한 경우는 `N = ker φ`일 때입니다.
이때 내려간 준동형사상은 단사(injective)이고,
따라서 상(image)으로의 군 동형(group isomorphism)을 얻습니다.
이 결과는 흔히 제1동형정리(first isomorphism theorem)라고 불립니다.

```
example {G : Type*} [Group G] {M : Type*} [Group M] (φ : G →* M) :
 G ⧸ MonoidHom.ker φ →* MonoidHom.range φ :=
 QuotientGroup.quotientKerEquivRange φ

```

또한 준동형사상 `φ : G →* G'`와
몫군 사영 `Quotient.mk' N'`의 합성을 보며,
`G ⧸ N`에서 `G' ⧸ N'`으로 가는 준동형사상을 원할 수도 있습니다.
이를 위해 필요한 조건은 보통
“`φ`가 `N`을 `N'` 안으로 보낸다”라고 서술합니다.
하지만 이는 `φ`가 `N'`을 `N` 위로 당겨온다(pull back)는 조건과 동치이고,
후자의 형태는 존재 양화사(existential quantifier)를 포함하지 않기 때문에 다루기 더 좋습니다.

```
example {G G': Type*} [Group G] [Group G']
 {N : Subgroup G} [N.Normal] {N' : Subgroup G'} [N'.Normal]
 {φ : G →* G'} (h : N ≤ Subgroup.comap φ N') : G ⧸ N →* G' ⧸ N':=
 QuotientGroup.map N N' φ h

```

한 가지 미묘한 점은
타입 `G ⧸ N`이 정말로 `N`에 의존한다는 것입니다.
(정의적 동등성(definitional equality)까지 포함해서 말하면 그렇습니다.)
따라서 두 정규 부분군 `N`, `M`이 같다는 증명만으로는
해당 몫들을 같은 타입으로 만들 수 없습니다.
하지만 보편성(universal properties)을 사용하면 이 경우 동형(isomorphism)은 얻을 수 있습니다.

```
example {G : Type*} [Group G] {M N : Subgroup G} [M.Normal]
 [N.Normal] (h : M = N) : G ⧸ M ≃* G ⧸ N := QuotientGroup.quotientMulEquivOfEq h

```

이 절의 마지막 연습문제들에서는,
유한군 `G`의 서로소(disjoint)인 정규 부분군 `H`, `K`에 대해,
그 기수(cardinality)의 곱이 `G`의 기수와 같다면
`G`가 `H × K`와 동형임을 증명하겠습니다.
여기서 서로소라는 것은 `H ⊓ K = ⊥`를 뜻합니다.

먼저 부분군이 정규이거나 서로소라는 가정 없이,
라그랑주 정리를 조금 가지고 놀아 봅시다.

```
section
variable {G : Type*} [Group G] {H K : Subgroup G}

open MonoidHom

#check Nat.card_pos -- 부분군(subgroup)의 경우 공집합이 아님(nonempty) 가정은 자동으로 추론된다.
#check Subgroup.index_eq_card
#check Subgroup.index_mul_card
#check Nat.eq_of_mul_eq_mul_right

lemma aux_card_eq [Finite G] (h' : Nat.card G = Nat.card H * Nat.card K) :
 Nat.card (G ⧸ H) = Nat.card K := by
 sorry

```

이제부터는 부분군들이 정규이고 서로소이며,
기수 조건도 성립한다고 가정합니다.
이제 원하는 동형의 첫 번째 구성 블록(building block)을 만듭니다.

```
variable [H.Normal] [K.Normal] [Fintype G] (h : Disjoint H K)
 (h' : Nat.card G = Nat.card H * Nat.card K)

#check Nat.bijective_iff_injective_and_card
#check ker_eq_bot_iff
#check restrict
#check ker_restrict

def iso₁ : K ≃* G ⧸ H := by
 sorry

```

이제 두 번째 구성 블록을 정의할 수 있습니다.
이를 위해 `G₀`에서 `G₁ × G₂`로 가는 준동형사상을,
`G₀`에서 `G₁`, `G₂`로 가는 준동형사상들로부터 만들어 주는
`MonoidHom.prod`가 필요합니다.

```
def iso₂ : G ≃* (G ⧸ K) × (G ⧸ H) := by
 sorry

```

이제 모든 조각을 합칠 준비가 되었습니다.

```
#check MulEquiv.prodCongr

def finalIso : G ≃* H × K :=
 sorry

```

## 9.2. 환(Rings)

### 9.2.1. 환, 단원, 준동형사상, 부분환(Rings, their units, morphisms and subrings)

타입 `R` 위의 환 구조들의 타입은 `Ring R`입니다.
곱셈이 가환(commutative)이라고 가정한 버전은 `CommRing R`입니다.
우리는 이미 `ring` 전술이 가환환(commutative ring)의 공리로부터 따라오는 임의의 등식(equality)을
증명한다는 것을 보았습니다.

```
example {R : Type*} [CommRing R] (x y : R) : (x + y) ^ 2 = x ^ 2 + y ^ 2 + 2 * x * y := by ring

```

보다 일반적인 버전에서는 `R`의 덧셈이 군(group)을 이루는 대신
가법 모노이드(additive monoid)만 이루도록 가정합니다.
이에 해당하는 타입 클래스는 `Semiring R`과 `CommSemiring R`입니다.
자연수 타입은 `CommSemiring R`의 중요한 인스턴스이고,
자연수 값을 갖는 함수들의 타입도 마찬가지입니다.
또 다른 중요한 예는 환의 아이디얼(ideal)들의 타입인데,
이는 아래에서 논의합니다.
`ring` 전술이라는 이름은 두 겹으로 오해의 소지가 있습니다.
가환성을 가정하지만,
실제로는 세미링(semiring)에서도 작동하기 때문입니다.
즉, 아무 `CommSemiring`에서나 사용할 수 있습니다.

```
example (x y : ℕ) : (x + y) ^ 2 = x ^ 2 + y ^ 2 + 2 * x * y := by ring

```

곱셈 단위원(multiplicative unit)의 존재나
곱셈의 결합법칙(associativity)조차 가정하지 않는 버전도 있습니다.
하지만 여기서는 다루지 않겠습니다.

환론 입문에서 전통적으로 배우는 개념 가운데 일부는
사실 그 바탕에 있는 곱셈 모노이드(multiplicative monoid)에 관한 것입니다.
대표적인 예가 환의 단원(unit) 정의입니다.
모든 (곱셈) 모노이드 `M`에는
양쪽 역원(two-sided inverse)의 존재를 나타내는 술어(predicate) `IsUnit : M → Prop`,
단원들의 타입 `Units M` (표기 `Mˣ`),
그리고 `M`으로의 강제 변환(coercion)이 있습니다.
타입 `Units M`은 가역 원소(invertible element)와 그 역원,
그리고 둘이 실제로 서로의 역원이라는 성질들을 함께 번들합니다.
이 구현 세부 사항은 주로 계산 가능한 함수를 정의할 때 중요합니다.
대부분의 상황에서는
`IsUnit.unit {x : M} : IsUnit x → Mˣ`를 사용해 단원을 만들면 됩니다.
가환 경우(commutative case)에는
`Units.mkOfMulEqOne (x y : M) : x * y = 1 → Mˣ`도 있어서,
`x`를 단원으로 볼 수 있게 해 줍니다.

```
example (x : ℤˣ) : x = 1 ∨ x = -1 := Int.units_eq_one_or x

example {M : Type*} [Monoid M] (x : Mˣ) : (x : M) * x⁻¹ = 1 := Units.mul_inv x

example {M : Type*} [Monoid M] : Group Mˣ := inferInstance

```

두 (세미)환 `(semi)ring` `R`, `S` 사이의 환 준동형사상(ring morphism) 타입은 `RingHom R S`이고,
표기는 `R →+* S`입니다.

```
example {R S : Type*} [Ring R] [Ring S] (f : R →+* S) (x y : R) :
 f (x + y) = f x + f y := f.map_add x y

example {R S : Type*} [Ring R] [Ring S] (f : R →+* S) : Rˣ →* Sˣ :=
 Units.map f

```

그 동형(isomorphism) 버전은 `RingEquiv`이며,
표기는 `≃+*`입니다.

부분모노이드(submonoid)와 부분군(subgroup)에서와 마찬가지로,
환 `R`의 부분환(subring) 타입 `Subring R`도 있습니다.
하지만 이 타입은 부분군 타입만큼 유용하지는 않습니다.
환을 부분환으로 나누는 몫을 만들 수 없기 때문입니다.

```
example {R : Type*} [Ring R] (S : Subring R) : Ring S := inferInstance

```

또한 `RingHom.range`가 부분환을 만든다는 점도 알아 두세요.

### 9.2.2. 아이디얼과 몫(Ideals and quotients)

역사적 이유로,
Mathlib에는 가환환(commutative ring)에 대해서만 아이디얼(ideal) 이론이 있습니다.
(환 라이브러리는 원래 현대 대수기하학(modern algebraic geometry)의 기초로
빨리 나아가기 위해 개발되었습니다.)
따라서 이 절에서는 가환 (세미)환(commutative (semi)ring)을 다루겠습니다.
`R`의 아이디얼은 `R`을 `R`-모듈(module)로 본 것의 부분모듈(submodule)로 정의됩니다.
모듈은 뒤의 선형대수(linear algebra) 장에서 다루겠지만,
이 구현 세부 사항은 대부분 무시해도 괜찮습니다.
관련 보조정리 대부분(전부는 아니지만)이 아이디얼의 특수한 맥락으로 다시 서술되어 있기 때문입니다.
다만 익명 투영 표기(anonymous projection notation)는 늘 기대한 대로 작동하지는 않습니다.
예를 들어 아래 코드에서
`Ideal.Quotient.mk I`를 `I.Quotient.mk`로 바꿀 수는 없습니다.
점(`.`)이 두 개라서 `(Ideal.Quotient I).mk`로 해석되기 때문인데,
`Ideal.Quotient` 자체는 그렇게 존재하지 않습니다.

```
example {R : Type*} [CommRing R] (I : Ideal R) : R →+* R ⧸ I :=
 Ideal.Quotient.mk I

example {R : Type*} [CommRing R] {a : R} {I : Ideal R} :
 Ideal.Quotient.mk I a = 0 ↔ a ∈ I :=
 Ideal.Quotient.eq_zero_iff_mem

```

몫환(quotient ring)의 보편성(universal property)은 `Ideal.Quotient.lift`입니다.

```
example {R S : Type*} [CommRing R] [CommRing S] (I : Ideal R) (f : R →+* S)
 (H : I ≤ RingHom.ker f) : R ⧸ I →+* S :=
 Ideal.Quotient.lift I f H

```

특히 이로부터 환의 제1동형정리(first isomorphism theorem)를 얻습니다.

```
example {R S : Type*} [CommRing R] [CommRing S](f : R →+* S) :
 R ⧸ RingHom.ker f ≃+* f.range :=
 RingHom.quotientKerEquivRange f

```

아이디얼은 포함관계(inclusion)에 대한 완비 격자(complete lattice) 구조를 이루며,
동시에 세미링(semiring) 구조도 이룹니다.
이 두 구조는 서로 잘 어울립니다.

```
variable {R : Type*} [CommRing R] {I J : Ideal R}

example : I + J = I ⊔ J := rfl

example {x : R} : x ∈ I + J ↔ ∃ a ∈ I, ∃ b ∈ J, a + b = x := by
 simp [Submodule.mem_sup]

example : I * J ≤ J := Ideal.mul_le_left

example : I * J ≤ I := Ideal.mul_le_right

example : I * J ≤ I ⊓ J := Ideal.mul_le_inf

```

환 준동형사상을 사용하여 아이디얼을 전방향으로 보내거나 뒤로 당겨올 수 있습니다.
각각 `Ideal.map`, `Ideal.comap`입니다.
평소와 마찬가지로,
후자는 존재 양화사(existential quantifier)를 포함하지 않기 때문에 쓰기 더 편합니다.
그래서 몫환 사이의 준동형사상을 만들 수 있는 조건도 이 형식으로 표현됩니다.

```
example {R S : Type*} [CommRing R] [CommRing S] (I : Ideal R) (J : Ideal S) (f : R →+* S)
 (H : I ≤ Ideal.comap f J) : R ⧸ I →+* S ⧸ J :=
 Ideal.quotientMap J f H

```

한 가지 미묘한 점은 `R ⧸ I`라는 타입이 정말로 `I`에 의존한다는 것입니다.
(정의적 동등성까지 고려하면 그렇습니다.)
따라서 두 아이디얼 `I`, `J`가 같다는 증명만으로는
해당 몫들을 같은 타입으로 만들 수 없습니다.
하지만 보편성(universal properties)은 이 경우 동형을 제공합니다.

```
example {R : Type*} [CommRing R] {I J : Ideal R} (h : I = J) : R ⧸ I ≃+* R ⧸ J :=
 Ideal.quotEquivOfEq h

```

이제 중국인의 나머지 정리(Chinese remainder theorem)를 예제로 제시할 수 있습니다.
인덱스된 하한 기호 `⨅`와 타입의 큰 곱 기호 `Π`의 차이에 주의하세요.
글꼴에 따라 둘이 꽤 비슷하게 보일 수 있습니다.

```
example {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] (f : ι → Ideal R)
 (hf : ∀ i j, i ≠ j → IsCoprime (f i) (f j)) : (R ⧸ ⨅ i, f i) ≃+* Π i, R ⧸ f i :=
 Ideal.quotientInfRingEquivPiQuotient f hf

```

중국인의 나머지 정리의 초등적인 버전,
즉 `ZMod`에 관한 명제는 위 결과에서 쉽게 따라옵니다.

```
open BigOperators PiNotation

example {ι : Type*} [Fintype ι] (a : ι → ℕ) (coprime : ∀ i j, i ≠ j → (a i).Coprime (a j)) :
 ZMod (∏ i, a i) ≃+* Π i, ZMod (a i) :=
 ZMod.prodEquivPi a coprime

```

이제 연습문제 시리즈로,
중국인의 나머지 정리를 일반적인 경우에 다시 증명해 보겠습니다.

먼저 정리에 등장하는 사상을
몫환의 보편성(universal property)을 사용해 환 준동형사상으로 정의해야 합니다.

```
variable {ι R : Type*} [CommRing R]
open Ideal Quotient Function

#check Pi.ringHom
#check ker_Pi_Quotient_mk

/-- 중국인의 나머지 정리(Chinese Remainder Theorem)에 등장하는 ``R ⧸ ⨅ i, I i``에서 ``Π i, R ⧸ I i``로 가는 준동형사상(homomorphism).
 -/
def chineseMap (I : ι → Ideal R) : (R ⧸ ⨅ i, I i) →+* Π i, R ⧸ I i :=
 sorry

```

다음 두 보조정리가 `rfl`로 증명되는지 확인해 보세요.

```
lemma chineseMap_mk (I : ι → Ideal R) (x : R) :
 chineseMap I (Quotient.mk _ x) = fun i : ι ↦ Ideal.Quotient.mk (I i) x :=
 sorry

lemma chineseMap_mk' (I : ι → Ideal R) (x : R) (i : ι) :
 chineseMap I (mk _ x) i = mk (I i) x :=
 sorry

```

다음 보조정리는 아이디얼 족(family)에 아무 가정도 두지 않고,
중국인의 나머지 정리의 쉬운 방향을 증명합니다.
증명은 한 줄도 채 되지 않습니다.

```
#check injective_lift_iff

lemma chineseMap_inj (I : ι → Ideal R) : Injective (chineseMap I) := by
 sorry

```

이제 정리의 핵심부인,
`chineseMap`의 전사성(surjectivity)을 보일 준비가 되었습니다.
먼저 서로소(coprimality)
(또는 코맥시멀(co-maximality) 가정이라고도 부르는 것)을 표현하는 여러 방법을 알아야 합니다.
아래에서는 처음 두 개만 사용하면 됩니다.

```
#check IsCoprime
#check isCoprime_iff_add
#check isCoprime_iff_exists
#check isCoprime_iff_sup_eq
#check isCoprime_iff_codisjoint

```

이 기회에 `Finset`에 대한 귀납(induction on `Finset`)도 사용해 봅시다.
관련 보조정리들은 아래와 같습니다.
`ring` 전술은 세미링(semiring)에서도 작동하며,
환의 아이디얼이 세미링을 이룬다는 점을 기억하세요.

```
#check Finset.mem_insert_of_mem
#check Finset.mem_insert_self

theorem isCoprime_Inf {I : Ideal R} {J : ι → Ideal R} {s : Finset ι}
 (hf : ∀ j ∈ s, IsCoprime I (J j)) : IsCoprime I (⨅ j ∈ s, J j) := by
 classical
 simp_rw [isCoprime_iff_add] at *
 induction s using Finset.induction with
 | empty =>
 simp
 | @insert i s _ hs =>
 rw [Finset.iInf_insert, inf_comm, one_eq_top, eq_top_iff, ← one_eq_top]
 set K := ⨅ j ∈ s, J j
 calc
 1 = I + K := sorry
 _ = I + K * (I + J i) := sorry
 _ = (1 + K) * I + K * J i := sorry
 _ ≤ I + K ⊓ J i := sorry

```

이제 중국인의 나머지 정리에 등장하는 사상의 전사성을 증명할 수 있습니다.

```
lemma chineseMap_surj [Fintype ι] {I : ι → Ideal R}
 (hI : ∀ i j, i ≠ j → IsCoprime (I i) (I j)) : Surjective (chineseMap I) := by
 classical
 intro g
 choose f hf using fun i ↦ Ideal.Quotient.mk_surjective (g i)
 have key : ∀ i, ∃ e : R, mk (I i) e = 1 ∧ ∀ j, j ≠ i → mk (I j) e = 0 := by
 intro i
 have hI' : ∀ j ∈ ({i} : Finset ι)ᶜ, IsCoprime (I i) (I j) := by
 sorry
 sorry
 choose e he using key
 use mk _ (∑ i, f i * e i)
 sorry

```

이제 모든 조각이 다음 결과로 합쳐집니다.

```
noncomputable def chineseIso [Fintype ι] (f : ι → Ideal R)
 (hf : ∀ i j, i ≠ j → IsCoprime (f i) (f j)) : (R ⧸ ⨅ i, f i) ≃+* Π i, R ⧸ f i :=
 { Equiv.ofBijective _ ⟨chineseMap_inj f, chineseMap_surj hf⟩,
 chineseMap f with }

```

### 9.2.3. 대수와 다항식(Algebras and polynomials)

가환 (세미)환(commutative (semi)ring) `R`가 주어졌을 때,
`R` *위의 대수(algebra over `R`)* 란
세미링 `A`와,
그 상(image)이 `A`의 모든 원소와 가환하는 환 준동형사상(ring morphism)으로 이루어진 구조입니다.
이는 타입 클래스 `Algebra R A`로 표현됩니다.
`R`에서 `A`로 가는 이 준동형사상은 구조 사상(structure map)이라 불리며,
Lean에서는 `algebraMap R A : R →+* A`로 씁니다.
`a : A`와 `r : R`에 대해 `algebraMap R A r`로 `a`를 곱하는 것을
`r`에 의한 `a`의 스칼라 곱(scalar multiplication)이라 하고,
`r • a`로 씁니다.
이 대수 개념이 때때로
*결합적 단위원 대수(associative unital algebra)* 라고도 불린다는 점에 유의하세요.
이는 보다 일반적인 대수 개념들이 존재하기 때문입니다.

`algebraMap R A`가 환 준동형사상이라는 사실은
스칼라 곱의 여러 성질을 한꺼번에 담고 있습니다.
예를 들면 다음과 같습니다.

```
example {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (r r' : R) (a : A) :
 (r + r') • a = r • a + r' • a :=
 add_smul r r' a

example {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (r r' : R) (a : A) :
 (r * r') • a = r • r' • a :=
 mul_smul r r' a

```

두 `R`-대수 `A`, `B` 사이의 사상은
`R`의 원소에 대한 스칼라 곱과 가환하는 환 준동형사상입니다.
이들은 번들된 준동형사상(bundled morphism)이며,
타입은 `AlgHom R A B`, 표기는 `A →ₐ[R] B`입니다.

비가환 대수(non-commutative algebra)의 중요한 예로는
자기준동형(endomorphism) 대수와 정사각 행렬(square matrix) 대수가 있습니다.
이 둘은 선형대수 장에서 다룰 것입니다.
이 장에서는 가환 대수(commutative algebra)의 가장 중요한 예 중 하나인
다항식 대수(polynomial algebra)를 다루겠습니다.

계수(coefficients)가 `R`에 있는 일변수 다항식(univariate polynomial) 대수는 `Polynomial R`이고,
`Polynomial` 네임스페이스(namespace)를 열면 `R[X]`라고 쓸 수 있습니다.
`R`에서 `R[X]`로 가는 대수 구조 사상은 `C`로 쓰는데,
이는 대응하는 다항식 함수(polynomial function)가 언제나 상수(constant)이기 때문입니다.
미정원(indeterminate)은 `X`로 씁니다.

```
open Polynomial

example {R : Type*} [CommRing R] : R[X] := X

example {R : Type*} [CommRing R] (r : R) := X - C r

```

첫 번째 예제에서는 기대 타입(expected type)을 명시하는 것이 중요합니다.
정의 본문만으로는 Lean이 타입을 결정할 수 없기 때문입니다.
둘째 예제에서는 `C r`를 사용했기 때문에,
`r`의 타입을 통해 목표 다항식 대수(target polynomial algebra)를 추론할 수 있습니다.

`C`가 `R`에서 `R[X]`로 가는 환 준동형사상이므로,
`R[X]` 안에서 계산하기 전에
`map_zero`, `map_one`, `map_mul`, `map_pow` 같은
모든 환 준동형사상 보조정리를 사용할 수 있습니다.
예를 들어:

```
example {R : Type*} [CommRing R] (r : R) : (X + C r) * (X - C r) = X ^ 2 - C (r ^ 2) := by
 rw [C.map_pow]
 ring

```

계수는 `Polynomial.coeff`로 꺼낼 수 있습니다.

```
example {R : Type*} [CommRing R] (r:R) : (C r).coeff 0 = r := by simp

example {R : Type*} [CommRing R] : (X ^ 2 + 2 * X + C 3 : R[X]).coeff 1 = 2 := by simp

```

다항식의 차수(degree)를 정의하는 일은
영다항식(zero polynomial)이라는 특수한 경우 때문에 늘 까다롭습니다.
Mathlib에는 두 가지 버전이 있습니다.
`Polynomial.natDegree : R[X] → ℕ`는 영다항식에 차수 `0`을 주고,
`Polynomial.degree : R[X] → WithBot ℕ`는 `⊥`를 줍니다.
후자의 `WithBot ℕ`는 `ℕ ∪ {-∞}`처럼 생각할 수 있는데,
여기서 `-∞`는 `⊥`로 표기합니다.
이는 완비 격자(complete lattice)의 바닥 원소(bottom element)와 같은 기호입니다.
이 특별한 값은 영다항식의 차수로 사용되며,
덧셈에 대해 흡수적(absorbent)입니다.
(곱셈에 대해서는 거의 흡수적이지만 `⊥ * 0 = 0`이라는 예외가 있습니다.)

개념적으로는 `degree` 버전이 더 올바른 버전입니다.
예를 들어 기저 환(base ring)에 영인자(zero divisor)가 없다고 가정하면,
곱의 차수에 대한 기대되는 공식을 바로 말할 수 있습니다.

```
example {R : Type*} [Semiring R] [NoZeroDivisors R] {p q : R[X]} :
 degree (p * q) = degree p + degree q :=
 Polynomial.degree_mul

```

반면 `natDegree` 버전에서는 다항식이 0이 아님을 따로 가정해야 합니다.

```
example {R : Type*} [Semiring R] [NoZeroDivisors R] {p q : R[X]} (hp : p ≠ 0) (hq : q ≠ 0) :
 natDegree (p * q) = natDegree p + natDegree q :=
 Polynomial.natDegree_mul hp hq

```

하지만 `WithBot ℕ`보다 `ℕ`가 훨씬 다루기 쉽기 때문에,
Mathlib은 두 버전을 모두 제공하고 서로 변환하는 보조정리도 갖추고 있습니다.
또한 합성(composition)의 차수를 계산할 때는 `natDegree`가 더 편리합니다.
다항식의 합성은 `Polynomial.comp`이고,
다음을 갖습니다.

```
example {R : Type*} [Semiring R] [NoZeroDivisors R] {p q : R[X]} :
 natDegree (comp p q) = natDegree p * natDegree q :=
 Polynomial.natDegree_comp

```

다항식은 다항식 함수(polynomial function)를 정의합니다.
임의의 다항식은 `Polynomial.eval`로 `R` 위에서 평가할 수 있습니다.

```
example {R : Type*} [CommRing R] (P: R[X]) (x : R) := P.eval x

example {R : Type*} [CommRing R] (r : R) : (X - C r).eval r = 0 := by simp

```

특히 다항식이 사라지는(vanish) `R`의 원소 `r`을 나타내는 술어(predicate)
`IsRoot`가 있습니다.

```
example {R : Type*} [CommRing R] (P : R[X]) (r : R) : IsRoot P r ↔ P.eval r = 0 := Iff.rfl

```

`R`에 영인자가 없다고 가정하면,
다항식의 근(root)을 중복도(multiplicity)를 포함해 셀 때
그 개수는 차수보다 많지 않다고 말하고 싶습니다.
하지만 שוב 영다항식 경우가 문제가 됩니다.
그래서 Mathlib은 `Polynomial.roots`를 정의해
다항식 `P`를 멀티집합(multiset)으로 보냅니다.
즉, `P = 0`이면 빈 멀티집합(empty multiset)을,
그렇지 않으면 중복도를 포함한 근들의 멀티집합을 줍니다.
이 정의는 기저 환이 정역(domain)일 때만 주어집니다.
그렇지 않으면 좋은 성질을 갖지 못하기 때문입니다.

```
example {R : Type*} [CommRing R] [IsDomain R] (r : R) : (X - C r).roots = {r} :=
 roots_X_sub_C r

example {R : Type*} [CommRing R] [IsDomain R] (r : R) (n : ℕ):
 ((X - C r) ^ n).roots = n • {r} :=
 by simp

```

`Polynomial.eval`과 `Polynomial.roots`는
둘 다 계수환(coefficient ring)만을 봅니다.
따라서 `X ^ 2 - 2 : ℚ[X]`가 `ℝ`에서 근을 갖는다거나,
`X ^ 2 + 1 : ℝ[X]`가 `ℂ`에서 근을 갖는다고 말할 수는 없습니다.
이를 위해 `Polynomial.aeval`이 필요합니다.
이는 `P : R[X]`를 임의의 `R`-대수에서 평가합니다.
더 정확히는 세미링 `A`와 `Algebra R A` 인스턴스가 주어지면,
`Polynomial.aeval`은 `a`에서의 평가에 해당하는 `R`-대수 준동형사상을 만듭니다.
`AlgHom`에는 함수로의 강제 변환(coercion)이 있으므로,
그 결과를 다항식에 적용할 수 있습니다.
하지만 `aeval`은 다항식을 인자로 받지 않으므로,
위의 `P.eval`처럼 점 표기(dot notation)는 사용할 수 없습니다.

```
example : aeval Complex.I (X ^ 2 + 1 : ℝ[X]) = 0 := by simp

```

이 맥락에서 `roots`에 해당하는 함수는 `aroots`입니다.
이는 다항식과 대수(algebra)를 받아 멀티집합을 돌려줍니다.
(영다항식에 관해서는 `roots`와 같은 주의점이 있습니다.)

```
open Complex Polynomial

example : aroots (X ^ 2 + 1 : ℝ[X]) ℂ = {Complex.I, -I} := by
 suffices roots (X ^ 2 + 1 : ℂ[X]) = {I, -I} by simpa [aroots_def]
 have factored : (X ^ 2 + 1 : ℂ[X]) = (X - C I) * (X - C (-I)) := by
 have key : (C I * C I : ℂ[X]) = -1 := by simp [← C_mul]
 rw [C_neg]
 linear_combination key
 have p_ne_zero : (X - C I) * (X - C (-I)) ≠ 0 := by
 intro H
 apply_fun eval 0 at H
 simp [eval] at H
 simp only [factored, roots_mul p_ne_zero, roots_X_sub_C]
 rfl

-- Mathlib은 달랑베르-가우스 정리(D'Alembert-Gauss theorem)를 알고 있다: ``ℂ``는 대수적으로 닫혀 있다.
example : IsAlgClosed ℂ := inferInstance

```

더 일반적으로,
환 준동형사상 `f : R →+* S`가 주어지면
`Polynomial.eval₂`를 사용해 `R[X]`의 다항식을 `S`의 점에서 평가할 수 있습니다.
이는 `Algebra R S` 인스턴스의 존재를 가정하지 않으므로,
실제로 `R[X]`에서 `S`로 가는 함수를 만들어 줍니다.
따라서 점 표기(dot notation)도 예상대로 쓸 수 있습니다.

```
#check (Complex.ofRealHom : ℝ →+* ℂ)

example : (X ^ 2 + 1 : ℝ[X]).eval₂ Complex.ofRealHom Complex.I = 0 := by simp

```

마지막으로 다변수 다항식(multivariate polynomial)을 짧게 언급하겠습니다.
가환 세미링 `R`와 타입 `σ`가 주어지면,
계수가 `R`이고 미정원이 `σ`로 인덱싱되는 다항식들의 `R`-대수는 `MVPolynomial σ R`입니다.
`i : σ`에 대응하는 다항식은 `MvPolynomial.X i`입니다.
(평소처럼 `MVPolynomial` 네임스페이스를 열면 간단히 `X i`라고 쓸 수 있습니다.)
예를 들어 미정원 두 개가 필요하면
`σ`로 `Fin 2`를 사용해서,
\(\mathbb{R}^2\)의 단위원(unit circle)을 정의하는 다항식을 다음과 같이 쓸 수 있습니다.

```
open MvPolynomial

def circleEquation : MvPolynomial (Fin 2) ℝ := X 0 ^ 2 + X 1 ^ 2 - 1

```

함수 적용(function application)의 우선순위가 매우 높다는 점을 기억하세요.
따라서 위 식은
`(X 0) ^ 2 + (X 1) ^ 2 - 1`로 읽힙니다.
이를 평가해서 좌표가 \(1, 0\)인 점이 실제로 원 위에 있음을 확인할 수 있습니다.
`![...]` 표기는 어떤 자연수 `n`에 대해 `Fin n → X`의 원소를 뜻한다는 점도 기억하세요.
여기서 `n`은 인자의 개수로,
`X`는 인자들의 타입으로 결정됩니다.

```
example : MvPolynomial.eval ![1, 0] circleEquation = 0 := by simp [circleEquation]

```
