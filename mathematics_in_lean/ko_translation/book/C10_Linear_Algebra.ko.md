# 10. 선형대수(Linear algebra)

## 10.1. 벡터 공간과 선형사상(Vector spaces and linear maps)

### 10.1.1. 벡터 공간(Vector spaces)

바로 추상적 선형대수(abstract linear algebra)부터 시작하겠습니다.
즉, 임의의 체(field) 위의 벡터 공간(vector space)에서 전개되는 이론입니다.
하지만 행렬(matrix)에 대한 정보는
[10.4.1절](#matrices)에서도 찾을 수 있고,
그 부분은 논리적으로 이 추상 이론에 의존하지 않습니다.
사실 Mathlib은 “벡터 공간”보다 더 일반적인 “모듈(module)”이라는 말을 사용하는
보다 일반적인 선형대수 이론을 다루지만,
당장은 그것을 단지 조금 괴상한 철자 습관 정도로 여기고 넘어가겠습니다.

“`K`를 체라 하고 `V`를 `K` 위의 벡터 공간이라 하자”를
(그리고 이것들을 이후 결과들의 암시적 인자(implicit argument)로 삼는 것을)
Lean에서 표현하는 방법은 다음과 같습니다.

```
variable {K : Type*} [Field K] {V : Type*} [AddCommGroup V] [Module K V]

```

왜 `[AddCommGroup V] [Module K V]`라는 두 개의 타입 클래스(type class)가 따로 필요한지는
[8장](C08_Hierarchies.html#hierarchies)에서 설명했습니다.
짧게 요약하면 다음과 같습니다.
수학적으로는 `K`-벡터 공간 구조가 있으면
자동으로 가환 가법군(additive commutative group) 구조도 있다고 말하고 싶습니다.
Lean에게도 그렇게 말해 줄 수는 있습니다.
하지만 그러면 Lean이 어떤 타입 `V` 위의 그런 군 구조를 찾을 때마다,
`V`만 보고는 전혀 추론할 수 없는 *미지의* 체 `K`를 두고
벡터 공간 구조를 사방으로 뒤지게 됩니다.
이것은 타입 클래스 합성(type class synthesis) 시스템에 매우 좋지 않습니다.

벡터 `v`에 스칼라 `a`를 곱하는 연산은 `a • v`로 표기합니다.
다음 예제에서는 이 연산이 덧셈(addition)과 어떻게 상호작용하는지 보여 주는
몇 가지 대수 규칙(algebraic rule)을 나열합니다.
물론 `simp`나 `apply?`도 이런 증명을 찾아낼 수 있습니다.
또한 벡터 공간과 체의 공리로부터 따라오는 목표를 해결하는
`module` 전술(tactic)도 있습니다.
이는 가환환에서의 `ring`, 군에서의 `group` 전술과 비슷합니다.
하지만 보조정리 이름에서 스칼라 곱(scalar multiplication)이
`smul`로 축약된다는 사실은 기억해 둘 만합니다.

```
example (a : K) (u v : V) : a • (u + v) = a • u + a • v :=
 smul_add a u v

example (a b : K) (u : V) : (a + b) • u = a • u + b • u :=
 add_smul a b u

example (a b : K) (u : V) : a • b • u = b • a • u :=
 smul_comm a b u

```

조금 더 익숙한 독자를 위해 덧붙이면,
용어가 암시하듯 Mathlib의 선형대수(linear algebra)는
(반드시 가환일 필요는 없는) 환(ring) 위의 모듈(module)도 다룹니다.
사실 세미링(semi-ring) 위의 세미모듈(semi-module)까지 포괄합니다.
이 정도 일반성(generality)이 필요 없다고 생각한다면,
다음 예제가 어떻게 아이디얼(ideal)이 부분모듈(submodule)에 작용할 때의
여러 대수 규칙을 한꺼번에 담아내는지 천천히 생각해 보세요.

```
example {R M : Type*} [CommSemiring R] [AddCommMonoid M] [Module R M] :
 Module (Ideal R) (Submodule R M) :=
 inferInstance

```

### 10.1.2. 선형사상(Linear maps)

이제 선형사상(linear map)이 필요합니다.
군 준동형사상(group morphism)과 마찬가지로,
Mathlib의 선형사상은 번들된 사상(bundled map)입니다.
즉, 함수와 선형성(linearity)을 나타내는 증명들을 함께 담은 패키지(package)입니다.
이 번들된 사상은 적용될 때 보통 함수로 자동 강제 변환(coercion)됩니다.
이 설계에 대한 자세한 내용은 [8장](C08_Hierarchies.html#hierarchies)을 참고하세요.

두 `K`-벡터 공간 `V`, `W` 사이의 선형사상 타입은
`V →ₗ[K] W`로 표기합니다.
아래첨자 `l`은 linear를 뜻합니다.
처음에는 이 표기에서 `K`를 명시하는 것이 이상하게 느껴질 수 있습니다.
하지만 여러 체(field)가 동시에 등장할 때는 이것이 매우 중요합니다.
예를 들어 `ℂ`에서 `ℂ`로 가는 실수-선형(real-linear) 사상은
모든 꼴의 `z ↦ az + b\bar{z}`이고,
복소수-선형(complex-linear)인 것은 `z ↦ az`뿐입니다.
이 차이는 복소해석(complex analysis)에서 핵심적입니다.

```
variable {W : Type*} [AddCommGroup W] [Module K W]

variable (φ : V →ₗ[K] W)

example (a : K) (v : V) : φ (a • v) = a • φ v :=
 map_smul φ a v

example (v w : V) : φ (v + w) = φ v + φ w :=
 map_add φ v w

```

`V →ₗ[K] W` 자체가 흥미로운 대수 구조(algebraic structure)를 갖는다는 점도 중요합니다.
(사상을 번들로 만드는 동기 중 하나가 바로 이것입니다.)
이 타입은 `K`-벡터 공간이므로,
선형사상을 더할 수도 있고 스칼라를 곱할 수도 있습니다.

```
variable (ψ : V →ₗ[K] W)

#check (2 • φ + ψ : V →ₗ[K] W)

```

번들된 사상을 쓰는 단점 중 하나는
보통의 함수 합성(function composition)을 그대로 쓸 수 없다는 점입니다.
대신 `LinearMap.comp`나 표기 `∘ₗ`를 사용해야 합니다.

```
variable (θ : W →ₗ[K] V)

#check (φ.comp θ : W →ₗ[K] W)
#check (φ ∘ₗ θ : W →ₗ[K] W)

```

선형사상을 만드는 방법은 크게 두 가지입니다.
첫째는 함수와 선형성 증명을 직접 제공하여 구조(structure)를 만드는 것입니다.
여느 때처럼 구조 코드 액션(structure code action)이 이를 도와줍니다.
예를 들어 `example : V →ₗ[K] V := _`라고 쓴 뒤,
밑줄에 붙는 “Generate a skeleton” 코드 액션을 사용하면 됩니다.

```
example : V →ₗ[K] V where
 toFun v := 3 • v
 map_add' _ _ := smul_add ..
 map_smul' _ _ := smul_comm ..

```

`LinearMap`의 증명 필드 이름이 왜 끝에 프라임(prime)을 붙이는지 궁금할 수 있습니다.
이는 함수로의 강제 변환이 정의되기 전에 이 필드들이 먼저 정의되기 때문입니다.
따라서 이 필드들은 `LinearMap.toFun`을 기준으로 서술됩니다.
그 뒤 함수 강제 변환을 기준으로 한 `LinearMap.map_add`, `LinearMap.map_smul`이 따로 제공됩니다.
하지만 이야기는 여기서 끝이 아닙니다.
덧셈을 보존하는 모든 번들된 사상,
예를 들어 가법군 준동형사상(additive group morphism), 선형사상,
연속 선형사상(continuous linear map), `K`-대수 준동형사상 등에도 적용되는
`map_add` 버전이 또 필요합니다.
이것이 루트 네임스페이스(root namespace)의 `map_add`입니다.
중간 버전인 `LinearMap.map_add`는 조금 중복적으로 보이지만,
점 표기(dot notation)를 쓸 수 있게 해 주므로 때로는 꽤 편합니다.
`map_smul`도 마찬가지이고,
이 일반적 틀(general framework)은 [8장](C08_Hierarchies.html#hierarchies)에서 설명했습니다.

```
#check (φ.map_add' : ∀ x y : V, φ.toFun (x + y) = φ.toFun x + φ.toFun y)
#check (φ.map_add : ∀ x y : V, φ (x + y) = φ x + φ y)
#check (map_add φ : ∀ x y : V, φ (x + y) = φ x + φ y)

```

이미 Mathlib에 정의되어 있는 사상들로부터
여러 조합기(combinator)를 이용해 선형사상을 만들 수도 있습니다.
예를 들어 위 예제는 이미 `LinearMap.lsmul K V 3`으로 알려져 있습니다.
여기서 `K`와 `V`가 명시적 인자(explicit argument)라는 데에는 몇 가지 이유가 있습니다.
가장 직접적인 이유는 `LinearMap.lsmul 3`만으로는
Lean이 `V`, 심지어 `K`조차 추론할 수 없기 때문입니다.
그뿐 아니라 `LinearMap.lsmul K V` 자체도 흥미로운 객체입니다.
이는 `K →ₗ[K] V →ₗ[K] V` 타입을 가지는데,
즉 `K`를 자기 자신 위의 벡터 공간으로 본 것에서
`V`의 자기 선형사상 공간으로 가는 `K`-선형사상입니다.

```
#check (LinearMap.lsmul K V 3 : V →ₗ[K] V)
#check (LinearMap.lsmul K V : K →ₗ[K] V →ₗ[K] V)

```

선형 동형(linear isomorphism)의 타입 `LinearEquiv`도 있으며,
표기는 `V ≃ₗ[K] W`입니다.
`f : V ≃ₗ[K] W`의 역은 `f.symm : W ≃ₗ[K] V`,
`f`와 `g`의 합성은 `f.trans g` 또는 `f ≪≫ₗ g`,
`V`의 항등 동형(identity isomorphism)은 `LinearEquiv.refl K V`입니다.
이 타입의 원소는 필요할 때 자동으로 준동형사상이나 함수로 강제 변환됩니다.

```
example (f : V ≃ₗ[K] W) : f ≪≫ₗ f.symm = LinearEquiv.refl K V :=
 f.self_trans_symm

```

`LinearEquiv.ofBijective`를 사용하면
전단사 선형사상(bijective linear map)에서 선형 동형을 만들 수 있습니다.
이 경우 역함수는 비계산적(noncomputable)입니다.

```
noncomputable example (f : V →ₗ[K] W) (h : Function.Bijective f) : V ≃ₗ[K] W :=
 .ofBijective f h

```

위 예제에서 Lean은 선언된 타입을 보고
`.ofBijective`가 `LinearEquiv.ofBijective`를 뜻한다고 이해합니다.
따라서 어떤 네임스페이스도 열 필요가 없습니다.

### 10.1.3. 벡터 공간의 합과 곱(Sums and products of vector spaces)

직합(direct sum)과 직곱(direct product)을 사용하면
기존 벡터 공간으로부터 새로운 벡터 공간을 만들 수 있습니다.
먼저 두 벡터 공간의 경우부터 시작합시다.
이 경우에는 합(sum)과 곱(product)이 구별되지 않으므로,
그냥 곱 타입(product type)을 쓰면 됩니다.
아래 코드 조각에서는 모든 구조 사상(structure map),
즉 포함(inclusion)과 사영(projection)을 선형사상으로 얻는 방법과,
곱으로 들어가는 사상과 합에서 나오는 사상의 보편성(universal property)을 보여 줍니다.
(범주론(category theory)에서 말하는 sum과 product의 차이에 익숙하지 않다면,
보편성이라는 말은 잠시 무시하고 아래 예제들의 타입에 집중해도 괜찮습니다.)

```
section binary_product

variable {W : Type*} [AddCommGroup W] [Module K W]
variable {U : Type*} [AddCommGroup U] [Module K U]
variable {T : Type*} [AddCommGroup T] [Module K T]

-- 첫 번째 사영사상(projection map)
example : V × W →ₗ[K] V := LinearMap.fst K V W

-- 두 번째 사영사상(projection map)
example : V × W →ₗ[K] W := LinearMap.snd K V W

-- 곱(product)의 보편 성질(universal property)
example (φ : U →ₗ[K] V) (ψ : U →ₗ[K] W) : U →ₗ[K] V × W := LinearMap.prod φ ψ

-- 곱 사상(product map)은 예상한 대로 작동한다. 먼저 첫 번째 성분(component)
example (φ : U →ₗ[K] V) (ψ : U →ₗ[K] W) : LinearMap.fst K V W ∘ₗ LinearMap.prod φ ψ = φ := rfl

-- 곱 사상(product map)은 예상한 대로 작동한다. 이제 두 번째 성분(component)
example (φ : U →ₗ[K] V) (ψ : U →ₗ[K] W) : LinearMap.snd K V W ∘ₗ LinearMap.prod φ ψ = ψ := rfl

-- 사상(map)들을 병렬(parallel)로 결합할 수도 있다.
example (φ : V →ₗ[K] U) (ψ : W →ₗ[K] T) : (V × W) →ₗ[K] (U × T) := φ.prodMap ψ

-- 이는 사영사상(projection)과 보편 성질(universal property)을 결합해 간단히 얻어진다.
example (φ : V →ₗ[K] U) (ψ : W →ₗ[K] T) :
 φ.prodMap ψ = (φ ∘ₗ .fst K V W).prod (ψ ∘ₗ .snd K V W) := rfl

-- 첫 번째 포함사상(inclusion map)
example : V →ₗ[K] V × W := LinearMap.inl K V W

-- 두 번째 포함사상(inclusion map)
example : W →ₗ[K] V × W := LinearMap.inr K V W

-- 합(sum), 즉 쌍대곱(coproduct)의 보편 성질(universal property)
example (φ : V →ₗ[K] U) (ψ : W →ₗ[K] U) : V × W →ₗ[K] U := φ.coprod ψ

-- 쌍대곱 사상(coproduct map)은 예상한 대로 작동한다. 먼저 첫 번째 성분(component)
example (φ : V →ₗ[K] U) (ψ : W →ₗ[K] U) : φ.coprod ψ ∘ₗ LinearMap.inl K V W = φ :=
 LinearMap.coprod_inl φ ψ

-- 쌍대곱 사상(coproduct map)은 예상한 대로 작동한다. 이제 두 번째 성분(component)
example (φ : V →ₗ[K] U) (ψ : W →ₗ[K] U) : φ.coprod ψ ∘ₗ LinearMap.inr K V W = ψ :=
 LinearMap.coprod_inr φ ψ

-- 쌍대곱 사상(coproduct map)은 예상한 방식으로 정의된다.
example (φ : V →ₗ[K] U) (ψ : W →ₗ[K] U) (v : V) (w : W) :
 φ.coprod ψ (v, w) = φ v + ψ w :=
 rfl

end binary_product

```

이제 임의의 벡터 공간 족(family of vector spaces)의 합과 곱으로 넘어갑시다.
여기서는 벡터 공간 족을 정의하는 방법과,
직합(direct sum)과 직곱(direct product)의 보편성을 어떻게 꺼내 쓰는지만 살펴보겠습니다.
직합 표기법은 `DirectSum` 네임스페이스에 한정되어 있다는 점,
그리고 직합의 보편성에는 인덱스 타입(indexing type)에 대한 결정 가능한 동등성(decidable equality)이 필요하다는 점을 주의하세요.
(이것은 구현상 우연에 가까운 요구입니다.)

```
section families
open DirectSum

variable {ι : Type*} [DecidableEq ι]
 (V : ι → Type*) [∀ i, AddCommGroup (V i)] [∀ i, Module K (V i)]

-- 직접합(direct sum)의 보편 성질은 각 가산항(summand)에서 오는 사상들을 조합해
-- 직접합에서 나가는 사상을 만든다.
example (φ : Π i, (V i →ₗ[K] W)) : (⨁ i, V i) →ₗ[K] W :=
 DirectSum.toModule K ι W φ

-- 직접곱(direct product)의 보편 성질은 각 인자(factor)로 들어가는 사상들을 조합해
-- 직접곱으로 들어가는 사상을 만든다.
example (φ : Π i, (W →ₗ[K] V i)) : W →ₗ[K] (Π i, V i) :=
 LinearMap.pi φ

-- 곱(product)에서 나오는 사영사상(projection map)들
example (i : ι) : (Π j, V j) →ₗ[K] V i := LinearMap.proj i

-- 합(sum)으로 들어가는 포함사상(inclusion map)들
example (i : ι) : V i →ₗ[K] (⨁ i, V i) := DirectSum.lof K ι V i

-- 곱(product)으로 들어가는 포함사상(inclusion map)들
example (i : ι) : V i →ₗ[K] (Π i, V i) := LinearMap.single K V i

-- `ι`가 유한형(finite type)인 경우 합(sum)과 곱(product) 사이에 동형사상(isomorphism)이 있다.
example [Fintype ι] : (⨁ i, V i) ≃ₗ[K] (Π i, V i) :=
 linearEquivFunOnFintype K ι V

end families

```

## 10.2. 부분공간과 몫(Subspaces and quotients)

### 10.2.1. 부분공간(Subspaces)

선형사상이 번들된 구조인 것과 마찬가지로,
`V`의 선형 부분공간(linear subspace)도
적절한 닫힘 성질(closure property)을 만족하는 `V`의 부분집합을 담은 번들 구조입니다.
Mathlib이 실제로는 더 일반적인 맥락의 선형대수를 사용하기 때문에,
여기서도 “벡터 공간” 대신 “모듈(module)”이라는 말이 등장합니다.

```
variable {K : Type*} [Field K] {V : Type*} [AddCommGroup V] [Module K V]

example (U : Submodule K V) {x y : V} (hx : x ∈ U) (hy : y ∈ U) :
 x + y ∈ U :=
 U.add_mem hx hy

example (U : Submodule K V) {x : V} (hx : x ∈ U) (a : K) :
 a • x ∈ U :=
 U.smul_mem a hx

```

위 예제에서 중요한 점은
`Submodule K V`가 `V`의 `K`-선형 부분공간들의 타입이라는 것이지,
`U`가 `Set V`의 원소일 때의 술어(predicate) `IsSubmodule U`가 아니라는 것입니다.
`Submodule K V`에는 `Set V`로의 강제 변환(coercion)과
`V` 위의 멤버십 술어(membership predicate)가 주어져 있습니다.
왜 이렇게 하는지는 [8.3절](C08_Hierarchies.html#section-hierarchies-subobjects)을 참고하세요.

물론 두 부분공간이 같다는 것은 정확히 같은 원소를 가진다는 것과 동치입니다.
이 사실은 `ext` 전술과 함께 사용할 수 있도록 등록되어 있어서,
두 집합의 같음을 증명할 때와 같은 방식으로 두 부분공간의 같음을 증명할 수 있습니다.

예를 들어 `ℝ`이 `ℂ`의 `ℝ`-선형 부분공간이라는 것을 말하고 증명하려면,
실제로는 `Submodule ℝ ℂ` 타입의 항(term) 하나를 구성해야 합니다.
그 항을 `Set ℂ`로 투영하면 `ℝ`,
더 정확히는 `ℂ` 안으로 들어간 `ℝ`의 상(image)이 되어야 합니다.

```
noncomputable example : Submodule ℝ ℂ where
 carrier := Set.range ((↑) : ℝ → ℂ)
 add_mem' := by
 rintro _ _ ⟨n, rfl⟩ ⟨m, rfl⟩
 use n + m
 simp
 zero_mem' := by
 use 0
 simp
 smul_mem' := by
 rintro c - ⟨a, rfl⟩
 use c*a
 simp

```

`Submodule`의 증명 필드 이름 끝에 붙은 프라임(prime)은
`LinearMap`에서의 경우와 같은 이유입니다.
이 필드들은 `Membership` 인스턴스가 정의되기 전에 먼저 정의되므로,
`carrier` 필드를 기준으로 서술됩니다.
그 뒤 위에서 본 `Submodule.add_mem`, `Submodule.zero_mem`, `Submodule.smul_mem`이
이를 대체합니다.

부분공간과 선형사상을 다루는 연습으로,
선형사상에 의한 부분공간의 원상(pre-image)을 정의해 보겠습니다.
(물론 아래에서 보겠지만 Mathlib은 이미 이를 알고 있습니다.)
멤버십과 원상(preimage)이 들어간 명제를 다시 쓸 때
`Set.mem_preimage`를 사용할 수 있다는 점을 기억하세요.
이 문제에서는 그 보조정리와,
위에서 본 `LinearMap`과 `Submodule`에 대한 보조정리만 있으면 충분합니다.

```
def preimage {W : Type*} [AddCommGroup W] [Module K W] (φ : V →ₗ[K] W) (H : Submodule K W) :
 Submodule K V where
 carrier := φ ⁻¹' H
 zero_mem' := by
 sorry
 add_mem' := by
 sorry
 smul_mem' := by
 sorry

```

타입 클래스(type class)를 사용하면,
Mathlib은 벡터 공간의 부분공간이 다시 벡터 공간 구조를 물려받는다는 것을 알고 있습니다.

```
example (U : Submodule K V) : Module K U := inferInstance

```

이 예제도 약간 미묘합니다.
객체 `U`는 타입이 아니지만,
Lean은 이를 `V`의 부분형(subtype)으로 해석하여 자동으로 타입으로 강제 변환합니다.
따라서 위 예제는 좀 더 명시적으로 다음과 같이 다시 쓸 수 있습니다.

```
example (U : Submodule K V) : Module K {x : V // x ∈ U} := inferInstance

```

### 10.2.2. 완비 격자 구조와 내부 직합(Complete lattice structure and internal direct sums)

`Set V → Prop` 형태의 술어 `IsSubmodule` 대신
`Submodule K V`라는 타입을 두는 중요한 장점은,
`Submodule K V`에 추가 구조를 쉽게 줄 수 있다는 점입니다.
특히 포함관계(inclusion)에 대한 완비 격자(complete lattice) 구조를 갖습니다.
예를 들어 `V`의 두 부분공간의 교집합이 다시 부분공간이라는 보조정리를 두는 대신,
우리는 격자 연산 `⊓`로 그 교집합을 구성합니다.
그리고 나서 격자에 대한 임의의 보조정리를 적용할 수 있습니다.

두 부분공간의 하한(infimum)을 받치는 집합이
정의상 실제 교집합과 같다는 것을 확인해 봅시다.

```
example (H H' : Submodule K V) :
 ((H ⊓ H' : Submodule K V) : Set V) = (H : Set V) ∩ (H' : Set V) := rfl

```

기저 집합들의 교집합과 같은 것에 다른 기호를 쓰는 것이 이상해 보일 수 있습니다.
하지만 상한(supremum) 연산과 집합 합집합(union) 사이에는 그런 대응이 일반적으로 성립하지 않습니다.
부분공간의 합집합은 보통 부분공간이 아니기 때문입니다.
대신 합집합이 생성하는 부분공간을 써야 하며,
이는 `Submodule.span`으로 표현합니다.

```
example (H H' : Submodule K V) :
 ((H ⊔ H' : Submodule K V) : Set V) = Submodule.span K ((H : Set V) ∪ (H' : Set V)) := by
 simp [Submodule.span_union]

```

또 다른 미묘한 점은 `V` 자체는 `Submodule K V` 타입이 아니라는 것입니다.
따라서 `V`를 `V`의 부분공간으로 본 대상을 가리킬 방법이 필요합니다.
이 역시 격자 구조가 제공합니다.
전체 부분공간(full subspace)은 이 격자의 꼭대기 원소(top element)입니다.

```
example (x : V) : x ∈ (⊤ : Submodule K V) := trivial

```

마찬가지로 바닥 원소(bottom element)는
영벡터(zero vector) 하나만을 원소로 갖는 부분공간입니다.

```
example (x : V) : x ∈ (⊥ : Submodule K V) ↔ x = 0 := Submodule.mem_bot K

```

특히 이제 부분공간들이 (내부) 직합((internal) direct sum)에 있는 경우를 논할 수 있습니다.
두 부분공간의 경우에는
임의의 bounded partially ordered type에 대해 의미를 갖는 일반 술어 `IsCompl`를 사용합니다.
일반적인 부분공간 족에 대해서는 `DirectSum.IsInternal`을 사용합니다.

```
-- 두 부분공간(subspace)이 직접합(direct sum)이면 전체 공간을 생성(span)한다.
example (U V : Submodule K V) (h : IsCompl U V) :
 U ⊔ V = ⊤ := h.sup_eq_top

-- 두 부분공간이 직접합이면 교집합(intersection)은 영벡터(zero vector)만 가진다.
example (U V : Submodule K V) (h : IsCompl U V) :
 U ⊓ V = ⊥ := h.inf_eq_bot

section
open DirectSum
variable {ι : Type*} [DecidableEq ι]

-- 부분공간들이 직접합이면 전체 공간을 생성(span)한다.
example (U : ι → Submodule K V) (h : DirectSum.IsInternal U) :
 ⨆ i, U i = ⊤ := h.submodule_iSup_eq_top

-- 부분공간들이 직접합이면 서로 다른 두 부분공간의 교집합은 영벡터만 가진다.
example {ι : Type*} [DecidableEq ι] (U : ι → Submodule K V) (h : DirectSum.IsInternal U)
 {i j : ι} (hij : i ≠ j) : U i ⊓ U j = ⊥ :=
 (h.submodule_iSupIndep.pairwiseDisjoint hij).eq_bot

-- 이러한 조건들이 직접합(direct sum)을 특징짓는다.
#check DirectSum.isInternal_submodule_iff_independent_and_iSup_eq_top

-- 외적 직접합(external direct sum)과의 관계: 부분공간 족(family of subspaces)이
-- 내적 직접합(internal direct sum)을 이루면, 그 외적 직접합에서 `V`로 가는 사상은
-- 선형 동형(linear isomorphism)이다.
noncomputable example {ι : Type*} [DecidableEq ι] (U : ι → Submodule K V)
 (h : DirectSum.IsInternal U) : (⨁ i, U i) ≃ₗ[K] V :=
 LinearEquiv.ofBijective (coeLinearMap U) h
end

```

### 10.2.3. 집합이 생성하는 부분공간(Subspace spanned by a set)

기존 부분공간들로부터 새 부분공간을 만드는 것 말고도,
임의의 집합 `s`로부터 `Submodule.span K s`를 사용해 부분공간을 만들 수 있습니다.
이는 `s`를 포함하는 가장 작은 부분공간(smallest subspace)입니다.
종이 위의 수학에서는 이것이 `s`의 원소들의 모든 선형 결합(linear combination)으로 이루어진 공간이라고 말하는 것이 흔합니다.
하지만 실제로는 `Submodule.span_le`로 표현되는 보편성(universal property)과,
갈루아 연결(Galois connection) 이론 전체를 직접 쓰는 편이 더 효율적일 때가 많습니다.

```
example {s : Set V} (E : Submodule K V) : Submodule.span K s ≤ E ↔ s ⊆ E :=
 Submodule.span_le

example : GaloisInsertion (Submodule.span K) ((↑) : Submodule K V → Set V) :=
 Submodule.gi K V

```

이것만으로 부족할 때는
관련 귀납 원리(induction principle) `Submodule.span_induction`을 사용할 수 있습니다.
이 원리는 `s`의 생성공간(span)의 모든 원소에 대해 어떤 성질이 성립함을 보이려면,
그 성질이 `zero`와 `s`의 원소들에 대해 성립하고,
덧셈(sum)과 스칼라 곱(scalar multiplication)에 대해 안정적이면 된다고 말해 줍니다.

연습문제로,
`Submodule.mem_sup`의 한 방향을 다시 증명해 봅시다.
`V` 위의 여러 대수 연산들이 만족하는 공리로부터 따라오는 목표는
`module` 전술로 닫을 수 있다는 점을 기억하세요.

```
example {S T : Submodule K V} {x : V} (h : x ∈ S ⊔ T) :
 ∃ s ∈ S, ∃ t ∈ T, x = s + t := by
 rw [← S.span_eq, ← T.span_eq, ← Submodule.span_union] at h
 induction h using Submodule.span_induction with
 | mem y h =>
 sorry
 | zero =>
 sorry
 | add x y hx hy hx' hy' =>
 sorry
 | smul a x hx hx' =>
 sorry

```

### 10.2.4. 부분공간의 밀어올림과 당겨옴(Pushing and pulling subspaces)

앞서 예고했듯이,
이제 선형사상을 따라 부분공간을 전방향으로 보내고(push) 역방향으로 당겨오는(pull)
방법을 설명하겠습니다.
Mathlib에서는 평소처럼 이를 `map`과 `comap`이라 부릅니다.

```
section

variable {W : Type*} [AddCommGroup W] [Module K W] (φ : V →ₗ[K] W)

variable (E : Submodule K V) in
#check (Submodule.map φ E : Submodule K W)

variable (F : Submodule K W) in
#check (Submodule.comap φ F : Submodule K V)

```

이들은 `Submodule` 네임스페이스에 있으므로,
점 표기(dot notation)를 써서 `Submodule.map φ E` 대신 `E.map φ`라고 쓸 수도 있습니다.
하지만 읽기에는 다소 어색합니다.
(그래도 일부 Mathlib 기여자들은 이 표기를 선호합니다.)

특히 선형사상의 상(range)과 핵(kernel)은 부분공간입니다.
이 특수한 경우들은 중요하므로 별도 선언이 있습니다.

```
example : LinearMap.range φ = .map φ ⊤ := LinearMap.range_eq_map φ

example : LinearMap.ker φ = .comap φ ⊥ := Submodule.comap_bot φ -- 또는 `rfl`

```

여기서 `LinearMap.ker`는 더 많은 구조를 보존하는 사상들에도 적용되므로,
`φ.ker`처럼 점 표기로 쓸 수 없다는 점에 유의하세요.
즉, `LinearMap.ker`는 타입이 `LinearMap`으로 시작하는 인자를 기대하는 것이 아니므로
점 표기가 작동하지 않습니다.
반면 오른쪽에서는 다른 의미의 점 표기를 쓸 수 있었습니다.
왼쪽을 전개하고 나면 Lean이 `Submodule K V` 타입의 항을 기대하기 때문에,
`.comap`을 `Submodule.comap`으로 해석하는 것입니다.

다음 보조정리들은 이러한 부분공간들과 `φ`의 성질 사이의 핵심 관계를 제공합니다.

```
open Function LinearMap

example : Injective φ ↔ ker φ = ⊥ := ker_eq_bot.symm

example : Surjective φ ↔ range φ = ⊤ := range_eq_top.symm

```

연습문제로,
`map`과 `comap`의 갈루아 연결(Galois connection) 성질을 증명해 봅시다.
아래 보조정리들을 써도 되지만,
정의상 참이기 때문에 꼭 필요하지는 않습니다.

```
#check Submodule.mem_map_of_mem
#check Submodule.mem_map
#check Submodule.mem_comap

example (E : Submodule K V) (F : Submodule K W) :
 Submodule.map φ E ≤ F ↔ E ≤ Submodule.comap φ F := by
 sorry

```

### 10.2.5. 몫공간(Quotient spaces)

몫 벡터 공간(quotient vector space)은 일반 몫 표기 `⧸`을 사용합니다.
(보통의 `/`가 아니라 `\quot`로 입력하는 그 기호입니다.)
몫공간으로의 사영(projection)은 `Submodule.mkQ`,
보편성(universal property)은 `Submodule.liftQ`입니다.

```
variable (E : Submodule K V)

example : Module K (V ⧸ E) := inferInstance

example : V →ₗ[K] V ⧸ E := E.mkQ

example : ker E.mkQ = E := E.ker_mkQ

example : range E.mkQ = ⊤ := E.range_mkQ

example (hφ : E ≤ ker φ) : V ⧸ E →ₗ[K] W := E.liftQ φ hφ

example (F : Submodule K W) (hφ : E ≤ .comap φ F) : V ⧸ E →ₗ[K] W ⧸ F := E.mapQ F φ hφ

noncomputable example : (V ⧸ LinearMap.ker φ) ≃ₗ[K] range φ := φ.quotKerEquivRange

```

연습문제로,
몫공간의 부분공간들에 대한 대응 정리(correspondence theorem)를 증명해 봅시다.
Mathlib에는 이보다 조금 더 정밀한 버전 `Submodule.comapMkQRelIso`가 이미 있습니다.

```
open Submodule

#check Submodule.map_comap_eq
#check Submodule.comap_map_eq

example : Submodule K (V ⧸ E) ≃ { F : Submodule K V // E ≤ F } where
 toFun := sorry
 invFun := sorry
 left_inv := sorry
 right_inv := sorry

```

## 10.3. 자기준동형(Endomorphisms)

선형사상의 중요한 특수한 경우가 자기준동형(endomorphism),
즉 벡터 공간에서 자기 자신으로 가는 선형사상입니다.
이들은 `K`-대수(`K`-algebra)를 이루기 때문에 중요합니다.
특히 계수가 `K`인 다항식을 이들 위에서 평가할 수 있고,
고유값(eigenvalue)과 고유벡터(eigenvector)도 논할 수 있습니다.

Mathlib은 `Module.End K V := V →ₗ[K] V`라는 축약을 사용합니다.
이것은 이런 사상을 많이 다룰 때 특히 편리합니다.
(`Module` 네임스페이스를 열어 두면 더 그렇습니다.)

```
variable {K : Type*} [Field K] {V : Type*} [AddCommGroup V] [Module K V]

variable {W : Type*} [AddCommGroup W] [Module K W]

open Polynomial Module LinearMap End

example (φ ψ : End K V) : φ * ψ = φ ∘ₗ ψ :=
 End.mul_eq_comp φ ψ -- 여기서도 `rfl`이 작동한다.

-- `φ`에서 다항식 `P`를 평가(evaluate)한다.
example (P : K[X]) (φ : End K V) : V →ₗ[K] V :=
 aeval φ P

-- `φ`에서 `X`를 평가하면 다시 `φ`가 나온다.
example (φ : End K V) : aeval φ (X : K[X]) = φ :=
 aeval_X φ

```

자기준동형, 부분공간, 다항식을 함께 다루는 연습문제로,
이항 커널 보조정리(binary kernels lemma)를 증명해 봅시다.
즉, 임의의 자기준동형 `φ`와 서로소(relatively prime)인 두 다항식 `P`, `Q`에 대해
\(\ker P(φ) ⊕ \ker Q(φ) = \ker \big(PQ(φ)\big)\)가 성립함을 보이겠습니다.

`IsCoprime x y`가 `∃ a b, a * x + b * y = 1`로 정의된다는 점을 기억하세요.

```
#check Submodule.eq_bot_iff
#check Submodule.mem_inf
#check LinearMap.mem_ker

example (P Q : K[X]) (h : IsCoprime P Q) (φ : End K V) : ker (aeval φ P) ⊓ ker (aeval φ Q) = ⊥ := by
 sorry

#check Submodule.add_mem_sup
#check map_mul
#check End.mul_apply
#check LinearMap.ker_le_ker_comp

example (P Q : K[X]) (h : IsCoprime P Q) (φ : End K V) :
 ker (aeval φ P) ⊔ ker (aeval φ Q) = ker (aeval φ (P*Q)) := by
 sorry

```

이제 고유공간(eigenspace)과 고유값(eigenvalue)으로 넘어가겠습니다.
자기준동형 `φ`와 스칼라 `a`에 대응하는 고유공간은 `φ - aId`의 커널(kernel)입니다.
고유공간은 모든 `a`에 대해 정의되지만,
0이 아닌 경우에만 흥미롭습니다.
반면 고유벡터(eigenvector)는 정의상
0이 아닌 고유공간의 원소입니다.
이에 대응하는 술어는 `End.HasEigenvector`입니다.

```
example (φ : End K V) (a : K) : φ.eigenspace a = LinearMap.ker (φ - a • 1) :=
 End.eigenspace_def

```

이어 `End.HasEigenvalue`라는 술어와,
그에 대응하는 부분형(subtype) `End.Eigenvalues`도 있습니다.

```
example (φ : End K V) (a : K) : φ.HasEigenvalue a ↔ φ.eigenspace a ≠ ⊥ :=
 Iff.rfl

example (φ : End K V) (a : K) : φ.HasEigenvalue a ↔ ∃ v, φ.HasEigenvector a v :=
 ⟨End.HasEigenvalue.exists_hasEigenvector, fun ⟨_, hv⟩ ↦ φ.hasEigenvalue_of_hasEigenvector hv⟩

example (φ : End K V) : φ.Eigenvalues = {a // φ.HasEigenvalue a} :=
 rfl

-- 고유값(eigenvalue)은 최소다항식(minimal polynomial)의 근(root)이다.
example (φ : End K V) (a : K) : φ.HasEigenvalue a → (minpoly K φ).IsRoot a :=
 φ.isRoot_of_hasEigenvalue

-- 유한 차원(finite dimension)에서는 역도 성립한다. 차원(dimension)은 아래에서 다룬다.
example [FiniteDimensional K V] (φ : End K V) (a : K) :
 φ.HasEigenvalue a ↔ (minpoly K φ).IsRoot a :=
 φ.hasEigenvalue_iff_isRoot

-- 케일리-해밀턴 정리(Cayley-Hamilton theorem)
example [FiniteDimensional K V] (φ : End K V) : aeval φ φ.charpoly = 0 :=
 φ.aeval_self_charpoly

```

## 10.4. 행렬, 기저, 차원(Matrices, bases and dimension)

<a id="matrices"></a>
### 10.4.1. 행렬(Matrices)

추상 벡터 공간의 기저(basis)를 도입하기 전에,
어떤 체 `K`에 대한 \(K^n\)에서의 훨씬 초등적인 선형대수로 돌아가 봅시다.
여기서 중심 대상은 벡터(vector)와 행렬(matrix)입니다.
구체적인 벡터는 성분(component)을 쉼표로 나눈 `![…]` 표기를 사용할 수 있습니다.
구체적인 행렬은 `!![…]` 표기를 사용할 수 있는데,
행(row)은 세미콜론으로,
한 행 안의 성분은 콜론으로 구분합니다.
성분(entry)이 `ℕ`이나 `ℚ`처럼 계산 가능한 타입(computable type)일 때는
기본 연산을 시험해 보기 위해 `#eval` 명령을 사용할 수 있습니다.

```
section matrices

-- 벡터(vector) 더하기
#eval ![1, 2] + ![3, 4] -- ![4, 6]

-- 행렬(matrix) 더하기
#eval !![1, 2; 3, 4] + !![3, 4; 5, 6] -- !![4, 6; 8, 10]

-- 행렬(matrix) 곱하기
#eval !![1, 2; 3, 4] * !![3, 4; 5, 6] -- !![13, 16; 29, 36]

```

여기서 `#eval`을 쓰는 것은 탐색(exploration)을 위한 것일 뿐이라는 점을 이해하는 것이 중요합니다.
Sage 같은 컴퓨터 대수 시스템(computer algebra system)을 대신하려는 것이 아닙니다.
여기서 사용되는 행렬의 데이터 표현(data representation)은
계산 효율(computational efficiency)을 전혀 고려하지 않습니다.
배열(array) 대신 함수를 사용하며,
계산이 아니라 증명(proving)에 최적화되어 있습니다.
`#eval`이 사용하는 가상 머신(virtual machine) 역시 이런 용도에 최적화되어 있지 않습니다.

행렬 표기는 행을 나열하지만,
벡터 표기는 행벡터(row vector)도 열벡터(column vector)도 아니라는 점을 주의하세요.
왼쪽(또는 오른쪽)에서 행렬을 벡터에 곱할 때,
벡터를 각각 열벡터(또는 행벡터)로 해석합니다.
이는 `Matrix.mulVec`과 `Matrix.vecMul` 연산에 해당하며,
표기는 각각 `*ᵥ`, `ᵥ*`입니다.
이 표기들은 `Matrix` 네임스페이스 안에 있으므로,
우리는 그 네임스페이스를 열어야 합니다.

```
open Matrix

-- 행렬(matrix)이 왼쪽에서 벡터(vector)에 작용하는 경우
#eval !![1, 2; 3, 4] *ᵥ ![1, 1] -- ![3, 7]

-- 행렬이 왼쪽에서 벡터에 작용해 크기 1의 행렬이 되는 경우
#eval !![1, 2] *ᵥ ![1, 1] -- ![3]

-- 행렬이 오른쪽에서 벡터에 작용하는 경우
#eval ![1, 1, 1] ᵥ* !![1, 2; 3, 4; 5, 6] -- ![9, 12]

```

어떤 벡터로 모든 행(row) 또는 모든 열(column)이 같은 행렬을 만들려면,
행이나 열의 인덱스 타입(indexing type)과 벡터를 인자로 받는
`Matrix.replicateRow`, `Matrix.replicateCol`을 사용합니다.
예를 들어 행 또는 열이 `Fin 1`로 인덱싱되는 단일 행렬(single row/column matrix)을 얻을 수 있습니다.

```
#eval replicateRow (Fin 1) ![1, 2] -- !![1, 2]

#eval replicateCol (Fin 1) ![1, 2] -- !![1; 2]

```

그 밖에도 익숙한 연산으로
벡터 내적(dot product), 전치(transpose),
그리고 정사각 행렬(square matrix)에 대해서는 행렬식(determinant)과 자취(trace)가 있습니다.

```
-- 벡터 내적(dot product)
#eval ![1, 2] ⬝ᵥ ![3, 4] -- `11`

-- 행렬 전치(transpose)
#eval !![1, 2; 3, 4]ᵀ -- `!![1, 3; 2, 4]`

-- 행렬식(determinant)
#eval !![(1 : ℤ), 2; 3, 4].det -- `-2`

-- 대각합(trace)
#eval !![(1 : ℤ), 2; 3, 4].trace -- `5`

```

성분이 계산 가능한 타입이 아닐 때,
예를 들어 실수(real number)일 때는 `#eval`에 기대할 수 없습니다.
또한 이런 종류의 평가는 증명에서 그대로 사용할 수 없습니다.
그렇게 하려면 신뢰해야 하는 Lean의 코드 기반(trusted code base),
즉 증명 검사를 위해 신뢰해야 하는 핵심 부분이 크게 늘어나기 때문입니다.

따라서 증명에서는 `simp`, `norm_num` 전술이나,
빠른 실험을 위한 그 명령 버전(command counterpart)을 함께 쓰는 것이 좋습니다.

```
#simp !![(1 : ℝ), 2; 3, 4].det -- `4 - 2*3`

#norm_num !![(1 : ℝ), 2; 3, 4].det -- `-2`

#norm_num !![(1 : ℝ), 2; 3, 4].trace -- `5`

variable (a b c d : ℝ) in
#simp !![a, b; c, d].det -- `a * d – b * c`

```

정사각 행렬(square matrix)에서 다음으로 중요한 연산은 역행렬(inversion)입니다.
수의 나눗셈이 항상 정의되고 0으로 나누면 인위적인 값 0을 돌려주는 것처럼,
행렬의 역연산도 모든 행렬에 대해 정의되며,
가역(invertible)하지 않은 행렬에 대해서는 영행렬(zero matrix)을 돌려줍니다.

더 정확히는,
임의의 환(ring)에 대해 `Ring.inverse`라는 일반 함수가 있고,
임의의 행렬 `A`에 대해 `A⁻¹`은 `Ring.inverse A.det • A.adjugate`로 정의됩니다.
크래머 공식(Cramer’s rule)에 따르면,
행렬식(determinant)이 0이 아닐 때 이것은 באמת `A`의 역입니다.

```
#norm_num [Matrix.inv_def] !![(1 : ℝ), 2; 3, 4]⁻¹ -- !![-2, 1; 3 / 2, -(1 / 2)]

```

물론 이 정의는 가역 행렬(invertible matrix)에 대해서만 진짜로 유용합니다.
이를 기록하는 일반 타입 클래스 `Invertible`가 있습니다.
예를 들어 다음 예제에서 `simp`는
`Invertible` 타입 클래스 가정을 갖는 `inv_mul_of_invertible` 보조정리를 사용할 것입니다.
따라서 타입 클래스 합성(type class synthesis) 시스템이 이 사실을 찾을 수 있을 때만 작동합니다.
여기서는 `have` 문으로 그 사실을 제공하고 있습니다.

```
example : !![(1 : ℝ), 2; 3, 4]⁻¹ * !![(1 : ℝ), 2; 3, 4] = 1 := by
 have : Invertible !![(1 : ℝ), 2; 3, 4] := by
 apply Matrix.invertibleOfIsUnitDet
 norm_num
 simp

```

완전히 구체적인 경우에는 `norm_num` 기계도 사용할 수 있고,
마지막 줄은 `apply?`가 찾아줍니다.

```
example : !![(1 : ℝ), 2; 3, 4]⁻¹ * !![(1 : ℝ), 2; 3, 4] = 1 := by
 norm_num [Matrix.inv_def]
 exact one_fin_two.symm

```

위의 구체적 행렬들은 모두 어떤 `n`에 대해 `Fin n`으로 행과 열이 인덱싱됩니다.
(행과 열의 `n`이 같을 필요는 없습니다.)
하지만 때로는 임의의 유한 타입(finite type)으로 행렬을 인덱싱하는 편이 더 자연스럽습니다.
예를 들어 유한 그래프(finite graph)의 인접 행렬(adjacency matrix)은
행과 열을 그래프의 꼭짓점(vertices)으로 인덱싱하는 것이 자연스럽습니다.

사실 행렬에 연산을 정의하지 않고 그저 행렬 자체만 정의하려 한다면,
인덱스 타입의 유한성도 필요 없고,
성분 타입에도 어떤 대수 구조(algebraic structure)도 필요 없습니다.
그래서 Mathlib은 단순히 `Matrix m n α`를 `m → n → α`로 정의합니다.
따라서 지금까지 사용한 행렬들은 사실
`Matrix (Fin 2) (Fin 2) ℝ` 같은 타입이었습니다.
물론 대수 연산을 하려면 `m`, `n`, `α`에 대해 더 많은 가정이 필요합니다.

우리가 `m → n → α`를 직접 쓰지 않는 주된 이유는,
타입 클래스 시스템(type class system)이 우리가 무엇을 원하는지 이해하게 하려는 데 있습니다.
예를 들어 환 `R`에 대해 타입 `n → R`에는 점별 곱셈(point-wise multiplication)이 주어져 있고,
마찬가지로 `m → n → R`에도 그런 점별 곱셈이 주어집니다.
하지만 이것은 우리가 행렬에서 원하는 곱셈이 아닙니다.

아래 첫 번째 예제에서는
Lean이 `Matrix`의 정의를 꿰뚫어 보고 문장을 의미 있는 것으로 받아들이게 한 뒤,
모든 성분을 검사해서 증명합니다.

그 다음 두 예제는 Lean이 `Fin 2 → Fin 2 → ℤ`에는 점별 곱셈을,
`Matrix (Fin 2) (Fin 2) ℤ`에는 행렬 곱셈을 쓴다는 사실을 보여 줍니다.

```
section

example : (fun _ ↦ 1 : Fin 2 → Fin 2 → ℤ) = !![1, 1; 1, 1] := by
 ext i j
 fin_cases i <;> fin_cases j <;> rfl

example : (fun _ ↦ 1 : Fin 2 → Fin 2 → ℤ) * (fun _ ↦ 1 : Fin 2 → Fin 2 → ℤ) = !![1, 1; 1, 1] := by
 ext i j
 fin_cases i <;> fin_cases j <;> rfl

example : !![1, 1; 1, 1] * !![1, 1; 1, 1] = !![2, 2; 2, 2] := by
 norm_num

```

함수로서 행렬을 정의하면서도,
타입 클래스 합성에 대한 `Matrix`의 장점을 잃지 않으려면,
함수와 행렬 사이의 동치 `Matrix.of`를 사용할 수 있습니다.
이 동치는 내부적으로 `Equiv.refl`을 이용해 정의되어 있습니다.

예를 들어 벡터 `v`에 대응하는 반데르몽드 행렬(Vandermonde matrix)을 정의할 수 있습니다.

```
example {n : ℕ} (v : Fin n → ℝ) :
 Matrix.vandermonde v = Matrix.of (fun i j : Fin n ↦ v i ^ (j : ℕ)) :=
 rfl
end
end matrices

```

### 10.4.2. 기저(Bases)

이제 벡터 공간의 기저(basis)를 논하고자 합니다.
비형식적으로는 이 개념을 정의하는 방식이 여럿 있습니다.
보편성(universal property)으로 정의할 수도 있고,
선형 독립(linearly independent)이면서 생성(span)하는 벡터들의 족이라고 말할 수도 있습니다.
또는 이 성질들을 합쳐,
모든 벡터가 기저 벡터들의 선형 결합(linear combination)으로
유일하게 표현된다고 직접 말할 수도 있습니다.
또 다른 방식으로는,
기저가 기저체(base field) `K`의 어떤 거듭제곱(power)과의 선형 동형(linear isomorphism)을 제공한다고 말할 수 있습니다.

실제로 Mathlib이 내부적으로 사용하는 정의는 이 동형(isomorphism) 버전이며,
다른 특징짓기(characterization)들은 거기서 증명됩니다.
단, 기저가 무한할 수 있다는 점에서
“`K`의 거듭제곱”이라는 말을 조금 조심해서 써야 합니다.
이 대수적 맥락에서는 유한 선형 결합(finite linear combination)만 의미가 있기 때문입니다.
따라서 기준이 되는 모형 벡터 공간(reference vector space)으로는
`K`의 복사본들의 직곱(product)이 아니라 직합(sum)을 써야 합니다.
어떤 인덱스 타입 `ι`에 대해 `⨁ i : ι, K`를 사용할 수도 있지만,
대신 더 특화된 표기 `ι →₀ K`를 사용합니다.
이는 *유한 지지(finite support)를 가진 함수*를 뜻합니다.
즉, `ι`에서 `K`로 가는 함수들 가운데,
0이 아닌 값을 갖는 곳이 유한한 함수입니다.
(그 유한 집합은 함수마다 달라집니다.)
기저 `B`에서 벡터 `v`의 표현을 나타내는 함수를 `i : ι`에서 평가하면,
`i`번째 기저 벡터에 대한 `v`의 성분(component), 즉 좌표(coordinate)를 얻습니다.

인덱스 타입 `ι`로 주어진 `K`-벡터 공간 `V`의 기저 타입은 `Basis ι K V`입니다.
이 선형 동형은 `Basis.repr`이라 불립니다.

```
variable {K : Type*} [Field K] {V : Type*} [AddCommGroup V] [Module K V]

section

variable {ι : Type*} (B : Basis ι K V) (v : V) (i : ι)

-- 인덱스 ``i``에 대응하는 기저 벡터(basis vector)
#check (B i : V)

-- ``B``가 주는 모형 공간(model space)과의 선형 동형(linear isomorphism)
#check (B.repr : V ≃ₗ[K] ι →₀ K)

-- ``v``의 성분 함수(component function)
#check (B.repr v : ι →₀ K)

-- 인덱스 ``i``에 대응하는 ``v``의 성분(component)
#check (B.repr v i : K)

```

이런 동형에서 출발하는 대신,
벡터 족 `b`가 선형 독립(linearly independent)이고 생성(span)한다는 가정으로부터
기저를 만들 수도 있습니다.
이를 위해 `Basis.mk`를 사용합니다.

여기서 족이 생성한다는 가정은
`⊤ ≤ Submodule.span K (Set.range b)`로 표현됩니다.
`⊤`는 `V`를 자기 자신의 부분공간으로 본 꼭대기 부분공간(top submodule)입니다.
이 표기는 약간 우회적으로 보이지만,
아래 코드 조각에서 밑줄들이 나타내듯
더 읽기 쉬운 `∀ v, v ∈ Submodule.span K (Set.range b)`와 정의상 거의 같은 말입니다.

```
noncomputable example (b : ι → V) (b_indep : LinearIndependent K b)
 (b_spans : ∀ v, v ∈ Submodule.span K (Set.range b)) : Basis ι K V :=
 Basis.mk b_indep (fun v _ ↦ b_spans v)

-- 위 기저(basis)의 바탕이 되는 벡터 족(family of vectors)은 실제로 ``b``이다.
example (b : ι → V) (b_indep : LinearIndependent K b)
 (b_spans : ∀ v, v ∈ Submodule.span K (Set.range b)) (i : ι) :
 Basis.mk b_indep (fun v _ ↦ b_spans v) i = b i :=
 Basis.mk_apply b_indep (fun v _ ↦ b_spans v) i

```

특히 모형 벡터 공간 `ι →₀ K`에는 이른바 표준 기저(canonical basis)가 있습니다.
이 기저의 `repr` 함수를 어떤 벡터에 적용하면 항등 동형(identity isomorphism)이 됩니다.
이 기저는 `Finsupp.basisSingleOne`이라 부르는데,
`Finsupp`는 유한 지지 함수(function with finite support)를 뜻하고,
`basisSingleOne`은 기저 벡터가 입력 한 곳을 제외하면 모두 0이 되는 함수임을 뜻합니다.
더 정확히는 `i : ι`에 대응하는 기저 벡터는 `Finsupp.single i 1`입니다.
이는 `i`에서만 값 `1`을 갖고 나머지에서는 `0`인 유한 지지 함수입니다.

```
variable [DecidableEq ι]

```

```
example : Finsupp.basisSingleOne.repr = LinearEquiv.refl K (ι →₀ K) :=
 rfl

example (i : ι) : Finsupp.basisSingleOne i = Finsupp.single i 1 :=
 rfl

```

인덱스 타입이 유한할 때는 이런 유한 지지 함수 이야기가 필요 없습니다.
이 경우 훨씬 단순한 `Pi.basisFun`을 쓸 수 있으며,
이는 전체 함수공간 `ι → K`의 기저를 줍니다.

```
example [Finite ι] (x : ι → K) (i : ι) : (Pi.basisFun K ι).repr x i = x i := by
 simp

```

이제 일반적인 추상 벡터 공간의 기저 이야기로 돌아가 봅시다.
모든 벡터는 기저 벡터들의 선형 결합으로 표현됩니다.
먼저 기저가 유한한 쉬운 경우를 봅시다.

```
example [Fintype ι] : ∑ i : ι, B.repr v i • (B i) = v :=
 B.sum_repr v

```

`ι`가 유한하지 않으면 위 문장은 애초에 뜻이 없습니다.
`ι` 전체에 대해 합(sum)을 취할 수 없기 때문입니다.
하지만 실제로 합해지는 함수의 지지집합(support)은 유한합니다.
즉, 그것은 `B.repr v`의 지지집합입니다.
따라서 이 정보를 고려하는 별도의 구성이 필요합니다.
여기서 Mathlib은 적응하는 데 시간이 좀 걸리는 특수 목적 함수
`Finsupp.linearCombination`을 사용합니다.
(이는 더 일반적인 `Finsupp.sum` 위에 세워져 있습니다.)
타입 `ι`에서 기저체 `K`로 가는 유한 지지 함수 `c`와
임의의 함수 `f : ι → V`가 주어지면,
`Finsupp.linearCombination K f c`는
`c`의 지지집합 위에서 `c i • f i`를 더한 값입니다.
따라서 `c`의 지지집합을 포함하는 아무 유한 집합 위의 합으로 바꿔 쓸 수도 있습니다.

```
example (c : ι →₀ K) (f : ι → V) (s : Finset ι) (h : c.support ⊆ s) :
 Finsupp.linearCombination K f c = ∑ i ∈ s, c i • f i :=
 Finsupp.linearCombination_apply_of_mem_supported K h

```

`f` 자체가 유한 지지라고 가정해도 역시 잘 정의된 합을 얻을 수 있습니다.
하지만 `Finsupp.linearCombination`이 택한 방식은
기저 논의에 특히 적합합니다.
`Basis.sum_repr`의 일반화를 바로 서술할 수 있기 때문입니다.

```
example : Finsupp.linearCombination K B (B.repr v) = v :=
 B.linearCombination_repr v

```

`K`가 명시적 인자(explicit argument)라는 점이 의아할 수 있습니다.
`c`의 타입에서 추론할 수 있기 때문입니다.
하지만 부분적으로 적용한 `Finsupp.linearCombination K f` 자체가 흥미로운 객체라는 점이 중요합니다.
이는 단순한 함수 `ι →₀ K → V`가 아니라,
`K`-선형사상입니다.

```
variable (f : ι → V) in
#check (Finsupp.linearCombination K f : (ι →₀ K) →ₗ[K] V)

```

수학적인 이야기로 돌아가면,
형식화된 수학(formalized mathematics)에서는
기저에 대한 좌표표현(representation)이 생각보다 덜 유용하다는 점을 이해하는 것이 중요합니다.
대개는 기저의 더 추상적인 성질을 직접 쓰는 편이 효율적입니다.
특히 기저와 대수학의 다른 자유 대상(free object)을 이어 주는 보편성은,
기저 벡터들의 상(image)을 지정하여 선형사상을 구성하게 해 줍니다.
이것이 `Basis.constr`입니다.
임의의 `K`-벡터 공간 `W`에 대해,
기저 `B`는 `ι → W`에서 `V →ₗ[K] W`로 가는 선형 동형
`Basis.constr B K`를 줍니다.
이 동형은 임의의 함수 `u : ι → W`를,
각 `i : ι`에 대해 기저 벡터 `B i`를 `u i`로 보내는 선형사상으로 보낸다는 사실로 특징지어집니다.

```
section

variable {W : Type*} [AddCommGroup W] [Module K W]
 (φ : V →ₗ[K] W) (u : ι → W)

#check (B.constr K : (ι → W) ≃ₗ[K] (V →ₗ[K] W))

#check (B.constr K u : V →ₗ[K] W)

example (i : ι) : B.constr K u (B i) = u i :=
 B.constr_basis K u i

```

이 성질은 실제로도 특징적입니다.
선형사상은 기저 위의 값으로 결정되기 때문입니다.

```
example (φ ψ : V →ₗ[K] W) (h : ∀ i, φ (B i) = ψ (B i)) : φ = ψ :=
 B.ext h

```

목표 공간에도 기저 `B'`가 있다면,
선형사상을 행렬(matrix)과 동일시할 수 있습니다.
이 동일시는 `K`-선형 동형입니다.

```
variable {ι' : Type*} (B' : Basis ι' K W) [Fintype ι] [DecidableEq ι] [Fintype ι'] [DecidableEq ι']

open LinearMap

#check (toMatrix B B' : (V →ₗ[K] W) ≃ₗ[K] Matrix ι' ι K)

open Matrix -- 행렬(matrix)과 벡터(vector) 사이의 곱셈을 나타내는 ``*ᵥ`` 표기를 사용하기 위함이다.

example (φ : V →ₗ[K] W) (v : V) : (toMatrix B B' φ) *ᵥ (B.repr v) = B'.repr (φ v) :=
 toMatrix_mulVec_repr B B' φ v

variable {ι'' : Type*} (B'' : Basis ι'' K W) [Fintype ι''] [DecidableEq ι'']

example (φ : V →ₗ[K] W) : (toMatrix B B'' φ) = (toMatrix B' B'' .id) * (toMatrix B B' φ) := by
 simp

end

```

이 주제에 대한 연습문제로,
자기준동형(endomorphism)의 행렬식(determinant)이 잘 정의된다는 정리의 일부를 증명해 보겠습니다.
즉, 두 기저가 같은 타입으로 인덱싱될 때,
어떤 자기준동형에 대응하는 두 행렬의 행렬식이 같음을 보이려는 것입니다.
전체 정리를 얻으려면 모든 기저의 인덱스 타입들이 서로 동형이라는 사실을 더 결합해야 합니다.

물론 Mathlib은 이 결과를 이미 알고 있고,
`simp`만으로도 목표를 바로 닫을 수 있습니다.
하지만 너무 빨리 그렇게 하지 말고,
아래에 제시된 보조정리들을 활용해 보세요.

```
open Module LinearMap Matrix

-- `LinearMap.toMatrix`가 대수 준동형사상(algebra morphism)이라는 사실에서 오는 보조정리들
#check toMatrix_comp
#check id_comp
#check comp_id
#check toMatrix_id

-- ``Matrix.det``가 곱셈 모노이드 준동형사상(multiplicative monoid morphism)이라는 사실에서 오는 보조정리들
#check Matrix.det_mul
#check Matrix.det_one

example [Fintype ι] (B' : Basis ι K V) (φ : End K V) :
 (toMatrix B B φ).det = (toMatrix B' B' φ).det := by
 set M := toMatrix B B φ
 set M' := toMatrix B' B' φ
 set P := (toMatrix B B') LinearMap.id
 set P' := (toMatrix B' B) LinearMap.id
 sorry
end

```

### 10.4.3. 차원(Dimension)

다시 하나의 벡터 공간으로 돌아와 보면,
기저는 차원(dimension) 개념을 정의하는 데도 유용합니다.
여기서도 먼저 유한 차원(finite-dimensional)인 벡터 공간의 초등적인 경우가 있습니다.
이 경우 우리가 기대하는 차원은 자연수(natural number)이며,
Mathlib에서는 `Module.finrank`입니다.
이 함수는 기저체(base field)를 명시적 인자로 받습니다.
같은 아벨 군(abelian group)도 서로 다른 체 위의 벡터 공간이 될 수 있기 때문입니다.

```
section
#check (Module.finrank K V : ℕ)

-- `Fin n → K`는 `K` 위에서 차원 `n`을 갖는 전형적인 공간(archetypical space)이다.
example (n : ℕ) : Module.finrank K (Fin n → K) = n :=
 Module.finrank_fin_fun K

-- `ℂ`를 자기 자신 위의 벡터 공간(vector space)으로 보면 차원은 1이다.
example : Module.finrank ℂ ℂ = 1 :=
 Module.finrank_self ℂ

-- 그러나 실수 벡터 공간(real vector space)으로 보면 차원은 2이다.
example : Module.finrank ℝ ℂ = 2 :=
 Complex.finrank_real_complex

```

`Module.finrank`는 모든 벡터 공간에 대해 정의된다는 점에 유의하세요.
무한 차원(infinite-dimensional) 공간에 대해서는 0을 돌려줍니다.
이는 0으로 나누는 경우에 0을 돌려주는 것과 비슷합니다.

물론 많은 보조정리는 유한 차원 가정(finite dimensionality assumption)을 요구합니다.
이를 담당하는 것이 `FiniteDimensional` 타입 클래스입니다.
예를 들어 다음 명제가 왜 이 가정 없이 실패하는지 생각해 보세요.

```
example [FiniteDimensional K V] : 0 < Module.finrank K V ↔ Nontrivial V :=
 Module.finrank_pos_iff

```

위 명제에서 `Nontrivial V`는 `V`가 서로 다른 두 원소를 적어도 가진다는 뜻입니다.
또한 `Module.finrank_pos_iff`에는 명시적 인자가 없다는 점에도 주의하세요.
왼쪽에서 오른쪽으로 사용할 때는 괜찮지만,
오른쪽에서 왼쪽으로 사용할 때는 `Nontrivial V`라는 문장만 보고
Lean이 `K`를 추측할 방법이 없습니다.
그럴 때는 보조정리가 `R`이라는 이름의 환 위에서 서술되었는지 확인한 뒤,
이름 있는 인자(name argument) 문법을 사용하는 것이 유용합니다.
그래서 다음과 같이 쓸 수 있습니다.

```
example [FiniteDimensional K V] (h : 0 < Module.finrank K V) : Nontrivial V := by
 apply (Module.finrank_pos_iff (R := K)).1
 exact h

```

이미 `h`를 가정으로 가지고 있으니 이런 표기는 다소 이상해 보일 수 있습니다.
실제로는 `Module.finrank_pos_iff.1 h`라고 해도 됩니다.
하지만 더 복잡한 경우를 위해 이런 문법도 알아 둘 만합니다.

정의상 `FiniteDimensional K V`는 임의의 기저로부터 읽어낼 수 있습니다.

```
variable {ι : Type*} (B : Basis ι K V)

example [Finite ι] : FiniteDimensional K V := FiniteDimensional.of_fintype_basis B

example [FiniteDimensional K V] : Finite ι :=
 (FiniteDimensional.fintypeBasisIndex B).finite
end

```

부분공간(subspace)에 대응하는 부분형(subtype)이 벡터 공간 구조를 갖기 때문에,
부분공간의 차원도 말할 수 있습니다.

```
section
variable (E F : Submodule K V) [FiniteDimensional K V]

open Module

example : finrank K (E ⊔ F : Submodule K V) + finrank K (E ⊓ F : Submodule K V) =
 finrank K E + finrank K F :=
 Submodule.finrank_sup_add_finrank_inf_eq E F

example : finrank K E ≤ finrank K V := Submodule.finrank_le E

```

첫 번째 명제에서의 타입 표기(type ascription)는,
`Type*`로의 강제 변환이 너무 이르게 일어나지 않도록 하려는 것입니다.

이제 `finrank`와 부분공간에 관한 연습문제를 풀 준비가 되었습니다.

```
example (h : finrank K V < finrank K E + finrank K F) :
 Nontrivial (E ⊓ F : Submodule K V) := by
 sorry
end

```

이제 차원 이론(dimension theory)의 일반적인 경우로 넘어갑시다.
이 경우 `finrank`는 쓸모가 없지만,
같은 벡터 공간의 임의의 두 기저에 대해
그 인덱스 타입들 사이에 전단사(bijection)가 있다는 사실은 여전히 성립합니다.
따라서 차원을 기수(cardinal),
즉 “전단사의 존재라는 동치관계 아래에서 타입들의 모임을 몫으로 나눈 것”의 원소로
정의할 수 있을 것 같습니다.

기수를 논할 때는,
이 책의 다른 곳에서는 거의 무시했던 러셀의 역설(Russell’s paradox) 같은
기초론적 문제(foundational issue)를 더 이상 완전히 무시하기 어렵습니다.
모든 타입의 타입(type of all types)은 존재할 수 없습니다.
그렇게 하면 논리적 모순(logical inconsistency)이 생기기 때문입니다.
이 문제는 우주(universe)의 계층(hierarchy)으로 해결합니다.
우리는 보통 이를 무시하려고 하지만 말입니다.

각 타입은 어떤 우주 수준(universe level)을 갖고,
이 수준들은 자연수처럼 동작합니다.
특히 0번째 수준이 있고,
이에 대응하는 우주 `Type 0`은 그냥 `Type`이라고 씁니다.
이 우주는 고전 수학(classical mathematics)의 거의 모든 대상을 담기에 충분합니다.
예를 들어 `ℕ`, `ℝ`는 `Type`입니다.
각 수준 `u`에는 후속자(successor) `u + 1`이 있고,
`Type u`의 타입은 `Type (u+1)`입니다.

하지만 우주 수준은 자연수가 아닙니다.
성격이 전혀 다르며 타입조차 없습니다.
따라서 Lean 안에서 `u ≠ u + 1` 같은 문장을 쓸 수 없습니다.
그런 명제가 살아갈 타입이 애초에 없기 때문입니다.
심지어 `Type u ≠ Type (u+1)`도 말이 되지 않습니다.
`Type u`와 `Type (u+1)`는 서로 다른 타입을 갖기 때문입니다.

우리가 `Type*`라고 쓸 때마다,
Lean은 `u_n`이라는 이름의 우주 수준 변수를 자동으로 넣습니다.
이를 통해 정의와 명제가 모든 우주에서 살아갈 수 있습니다.

어떤 우주 수준 `u`가 주어지면,
`Type u` 위에 두 타입 `α`, `β` 사이에 전단사가 존재할 때 동치라고 보는
동치관계(equivalence relation)를 정의할 수 있습니다.
이 몫 타입은 `Cardinal.{u}`라고 하며 `Type (u+1)`에 놓입니다.
중괄호는 우주 변수를 뜻합니다.
`α : Type u`의 상(image)은 `Cardinal.mk α : Cardinal.{u}`입니다.

하지만 서로 다른 우주의 기수(cardinal)를 직접 비교할 수는 없습니다.
그래서 기술적으로는
벡터 공간 `V`의 차원을 “`V`의 기저를 인덱싱하는 모든 타입의 기수”로 바로 정의할 수 없습니다.
대신 `V` 안의 모든 선형 독립 집합(linearly independent set)의 기수들의 상한(supremum)으로
`Module.rank K V`를 정의합니다.
`V`의 우주 수준이 `u`이면,
그 랭크(rank)는 `Cardinal.{u}` 타입을 가집니다.

```
#check V -- Type u_2
#check Module.rank K V -- Cardinal.{u_2}

```

이 정의를 기저와 다시 연결할 수는 있습니다.
우주 수준에는 가환적인 `max` 연산도 있고,
두 우주 수준 `u`, `v`에 대해
`Cardinal.lift.{u, v} : Cardinal.{v} → Cardinal.{max v u}`라는 연산이 있습니다.
이것을 이용해 기수를 공통 우주로 올려 보낸 뒤,
차원 정리(dimension theorem)를 서술할 수 있습니다.

```
universe u v -- `u`와 `v`는 우주 수준(universe level)을 나타낸다.

variable {ι : Type u} (B : Basis ι K V)
 {ι' : Type v} (B' : Basis ι' K V)

example : Cardinal.lift.{v, u} (.mk ι) = Cardinal.lift.{u, v} (.mk ι') :=
 mk_eq_mk_of_basis B B'

```

마지막으로,
유한 차원인 경우를 이 논의와 연결하려면
자연수에서 유한 기수(finite cardinal)로의 강제 변환을 사용하면 됩니다.
(더 정확히는 `V`의 우주 수준에 놓인 `Cardinal.{v}` 안의 유한 기수입니다.)

```
example [FiniteDimensional K V] :
 (Module.finrank K V : Cardinal) = Module.rank K V :=
 Module.finrank_eq_rank K V

```
