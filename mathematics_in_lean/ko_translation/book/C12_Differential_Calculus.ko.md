# 12. 미분법(Differential Calculus)

이제 *해석학(analysis)* 의 개념들을 형식화(formalization)하는 방법을 살펴보겠습니다.
이 장에서는 미분(differentiation)부터 시작하고,
다음 장에서는 적분(integration)과 측도론(measure theory)으로 넘어갑니다.
[12.1절](#121-초등-미분법elementary-differential-calculus)에서는
실수(real number)에서 실수로 가는 함수(function)를 다루는 익숙한 환경에 머뭅니다.
이는 초급 미적분학(calculus) 수업에서 흔히 접하는 설정입니다.
그 다음 [12.2절](#122-노름-공간에서의-미분법differential-calculus-in-normed-spaces)에서는
훨씬 더 넓은 맥락에서 도함수(derivative)의 개념을 다룹니다.

## 12.1. 초등 미분법(Elementary Differential Calculus)

`f`를 실수에서 실수로 가는 함수라고 합시다.
`f`의 한 점(point)에서의 도함수를 말하는 것과
도함수 함수(derivative function) 전체를 말하는 것은 구별해야 합니다.
Mathlib에서 첫 번째 개념은 다음과 같이 표현됩니다.

```
open Real

/-- 사인 함수(sin function)는 0에서 도함수(derivative)가 1이다. -/
example : HasDerivAt sin 1 0 := by simpa using hasDerivAt_sin 0

```

어떤 점에서 `f`가 미분 가능(differentiable)하다는 사실만 말하고
그 점에서의 도함수 값을 따로 명시하지 않을 수도 있습니다.
그때는 `DifferentiableAt ℝ`를 사용합니다.
여기서 `ℝ`를 명시하는 이유는,
약간 더 일반적인 맥락에서 `ℂ`에서 `ℂ`로 가는 함수를 다룰 때,
실수 의미의 미분 가능성과 복소 도함수(complex derivative) 의미의 미분 가능성을
구별하고 싶기 때문입니다.

```
example (x : ℝ) : DifferentiableAt ℝ sin x :=
 (hasDerivAt_sin x).differentiableAt

```

도함수(derivative)를 언급할 때마다
매번 미분 가능성(differentiability)의 증명을 제공해야 한다면 불편할 것입니다.
그래서 Mathlib은 모든 함수 `f : ℝ → ℝ`에 대해 정의되는
함수 `deriv f : ℝ → ℝ`를 제공합니다.
다만 `f`가 어떤 점에서 미분 가능하지 않으면,
그 점에서 `deriv`의 값은 `0`으로 정해집니다.

```
example {f : ℝ → ℝ} {x a : ℝ} (h : HasDerivAt f a x) : deriv f x = a :=
 h.deriv

example {f : ℝ → ℝ} {x : ℝ} (h : ¬DifferentiableAt ℝ f x) : deriv f x = 0 :=
 deriv_zero_of_not_differentiableAt h

```

물론 `deriv`에 관한 보조정리(lemma) 가운데에는
미분 가능성 가정이 꼭 필요한 것들이 많습니다.
예를 들어 다음 정리는,
미분 가능성 가정을 빼면 반례(counterexample)를 생각해 볼 수 있어야 합니다.

```
example {f g : ℝ → ℝ} {x : ℝ} (hf : DifferentiableAt ℝ f x) (hg : DifferentiableAt ℝ g x) :
 deriv (f + g) x = deriv f x + deriv g x :=
 deriv_add hf hg

```

흥미롭게도,
어떤 명제들은 미분 가능성 가정을 전혀 쓰지 않고도 서술할 수 있습니다.
이는 함수가 미분 가능하지 않을 때
`deriv` 값이 기본적으로 `0`이 되도록 정의되어 있다는 사실을 이용하기 때문입니다.
따라서 다음 명제를 이해하려면
`deriv`의 정확한 정의(definition)를 알고 있어야 합니다.

```
example {f : ℝ → ℝ} {a : ℝ} (h : IsLocalMin f a) : deriv f a = 0 :=
 h.deriv_eq_zero

```

심지어 롤의 정리(Rolle’s theorem)도
어떤 미분 가능성 가정 없이 진술할 수 있습니다.
이 역시 다소 이상하게 느껴질 수 있습니다.

```
open Set

example {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hfc : ContinuousOn f (Icc a b)) (hfI : f a = f b) :
 ∃ c ∈ Ioo a b, deriv f c = 0 :=
 exists_deriv_eq_zero hab hfc hfI

```

물론 이런 방식은 일반적인 평균값 정리(mean value theorem)에는 통하지 않습니다.

```
example (f : ℝ → ℝ) {a b : ℝ} (hab : a < b) (hf : ContinuousOn f (Icc a b))
 (hf' : DifferentiableOn ℝ f (Ioo a b)) : ∃ c ∈ Ioo a b, deriv f c = (f b - f a) / (b - a) :=
 exists_deriv_eq_slope f hab hf hf'

```

Lean은 `simp` 전술(tactic)을 사용해
간단한 도함수들을 자동으로 계산할 수 있습니다.

```
example : deriv (fun x : ℝ ↦ x ^ 5) 6 = 5 * 6 ^ 4 := by simp

example : deriv sin π = -1 := by simp

```

## 12.2. 노름 공간에서의 미분법(Differential Calculus in Normed Spaces)

### 12.2.1. 노름 공간(Normed spaces)

미분(differentiation)은
방향(direction)과 거리(distance)를 모두 담는
*노름 벡터 공간(normed vector space)* 개념을 사용하여
`ℝ` 바깥으로 일반화될 수 있습니다.
우선 *노름 가군(normed group)* 의 개념부터 시작합시다.
이는 실수값 노름 함수(real-valued norm function)가 주어진
가법 가환군(additive commutative group)이며,
그 노름은 다음 조건들을 만족합니다.

```
variable {E : Type*} [NormedAddCommGroup E]

example (x : E) : 0 ≤ ‖x‖ :=
 norm_nonneg x

example {x : E} : ‖x‖ = 0 ↔ x = 0 :=
 norm_eq_zero

example (x y : E) : ‖x + y‖ ≤ ‖x‖ + ‖y‖ :=
 norm_add_le x y

```

모든 노름 공간(normed space)은 거리 함수(distance function)
\(d(x, y) = \| x - y \|\)를 갖는 거리 공간(metric space)이며,
따라서 위상 공간(topological space)이기도 합니다.
Lean과 Mathlib은 이 사실을 알고 있습니다.

```
example : MetricSpace E := by infer_instance

example {X : Type*} [TopologicalSpace X] {f : X → E} (hf : Continuous f) :
 Continuous fun x ↦ ‖f x‖ :=
 hf.norm

```

노름(norm) 개념을 선형대수(linear algebra)의 개념들과 함께 사용하기 위해,
`NormedAddGroup E` 위에 `NormedSpace ℝ E` 가정을 추가합니다.
이는 `E`가 `ℝ` 위의 벡터 공간(vector space)이며,
스칼라 곱(scalar multiplication)이 다음 조건을 만족한다는 뜻입니다.

```
variable [NormedSpace ℝ E]

example (a : ℝ) (x : E) : ‖a • x‖ = |a| * ‖x‖ :=
 norm_smul a x

```

완비(complete)인 노름 공간은 *바나흐 공간(Banach space)* 이라고 합니다.
모든 유한 차원(finite-dimensional) 벡터 공간은 완비입니다.

```
example [FiniteDimensional ℝ E] : CompleteSpace E := by infer_instance

```

앞선 예들에서는 모두 실수(real number)를 바탕 체(base field)로 사용했습니다.
더 일반적으로는,
임의의 *비자명 노름체(nontrivially normed field)* 위의 벡터 공간에 대해서도
미적분학(calculus)을 전개할 수 있습니다.
이런 체(field)는 실수값 노름을 갖고,
그 노름이 곱셈적(multiplicative)이며,
모든 원소의 노름이 `0` 또는 `1`만 되는 퇴화적 경우가 아님을 뜻합니다.
동치적으로 말하면,
노름이 `1`보다 큰 원소가 하나라도 존재합니다.

```
example (𝕜 : Type*) [NontriviallyNormedField 𝕜] (x y : 𝕜) : ‖x * y‖ = ‖x‖ * ‖y‖ :=
 norm_mul x y

example (𝕜 : Type*) [NontriviallyNormedField 𝕜] : ∃ x : 𝕜, 1 < ‖x‖ :=
 NormedField.exists_one_lt_norm 𝕜

```

비자명 노름체 위의 유한 차원 벡터 공간은,
그 체 자체가 완비이기만 하면 완비입니다.

```
example (𝕜 : Type*) [NontriviallyNormedField 𝕜] (E : Type*) [NormedAddCommGroup E]
 [NormedSpace 𝕜 E] [CompleteSpace 𝕜] [FiniteDimensional 𝕜 E] : CompleteSpace E :=
 FiniteDimensional.complete 𝕜 E

```

### 12.2.2. 연속 선형 사상(Continuous linear maps)

이제 노름 공간의 범주(category)에서의 사상(morphism),
즉 연속 선형 사상(continuous linear map)을 봅시다.
Mathlib에서 노름 공간 `E`, `F` 사이의 `𝕜`-선형 연속 사상 타입은
`E →L[𝕜] F`로 씁니다.
이것들은 *번들 사상(bundled map)* 으로 구현되어 있습니다.
즉 이 타입의 원소는 함수 자체뿐 아니라,
선형성(linearity)과 연속성(continuity)이라는 성질까지 함께 담은 구조체(structure)입니다.
Lean은 강제 형변환(coercion)을 삽입하여
연속 선형 사상을 보통 함수처럼 다루게 해 줍니다.

```
variable {𝕜 : Type*} [NontriviallyNormedField 𝕜] {E : Type*} [NormedAddCommGroup E]
 [NormedSpace 𝕜 E] {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]

example : E →L[𝕜] E :=
 ContinuousLinearMap.id 𝕜 E

example (f : E →L[𝕜] F) : E → F :=
 f

example (f : E →L[𝕜] F) : Continuous f :=
 f.cont

example (f : E →L[𝕜] F) (x y : E) : f (x + y) = f x + f y :=
 f.map_add x y

example (f : E →L[𝕜] F) (a : 𝕜) (x : E) : f (a • x) = a • f x :=
 f.map_smul a x

```

연속 선형 사상에는 연산자 노름(operator norm)이 있으며,
다음 성질들로 특징지어집니다.

```
variable (f : E →L[𝕜] F)

example (x : E) : ‖f x‖ ≤ ‖f‖ * ‖x‖ :=
 f.le_opNorm x

example {M : ℝ} (hMp : 0 ≤ M) (hM : ∀ x, ‖f x‖ ≤ M * ‖x‖) : ‖f‖ ≤ M :=
 f.opNorm_le_bound hMp hM

```

또한 번들된 연속 선형 *동형사상(isomorphism)* 의 개념도 있습니다.
그 타입은 `E ≃L[𝕜] F`입니다.

도전적인 연습문제로,
바나흐-슈타인하우스 정리(Banach-Steinhaus theorem),
즉 균등 유계 원리(Uniform Boundedness Principle)를 증명해 볼 수 있습니다.
이 원리는 바나흐 공간에서 노름 공간으로 가는 연속 선형 사상족(family of continuous linear maps)이
점별(pointwise)로 유계이면,
그 선형 사상들의 노름 역시 균등하게 유계(uniformly bounded)라는 것을 말합니다.
주요 재료는 베르(Baire) 정리
`nonempty_interior_of_iUnion_of_closed`입니다.
(위상수학(topology) 장에서 이의 한 버전을 증명했습니다.)
보조 재료로는
`continuous_linear_map.opNorm_le_of_shell`,
`interior_subset`, `interior_iInter_subset`, `isClosed_le`
등이 있습니다.

```
variable {𝕜 : Type*} [NontriviallyNormedField 𝕜] {E : Type*} [NormedAddCommGroup E]
 [NormedSpace 𝕜 E] {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]

open Metric

example {ι : Type*} [CompleteSpace E] {g : ι → E →L[𝕜] F} (h : ∀ x, ∃ C, ∀ i, ‖g i x‖ ≤ C) :
 ∃ C', ∀ i, ‖g i‖ ≤ C' := by
 -- `‖g i x‖`의 노름(norm)이 `n`으로 제한되는 `x : E`들로 이루어진 부분집합들의 수열(sequence)
 let e : ℕ → Set E := fun n ↦ ⋂ i : ι, { x : E | ‖g i x‖ ≤ n }
 -- 이 집합들 각각은 닫힌집합(closed set)이다.
 have hc : ∀ n : ℕ, IsClosed (e n)
 sorry
 -- 이들의 합집합(union)은 전체 공간이다. 여기서 `h`를 사용한다.
 have hU : (⋃ n : ℕ, e n) = univ
 sorry
 /- 베르 범주 정리(Baire category theorem)를 적용하면,
 어떤 `m : ℕ`에 대해 `e m`이 어떤 `x`를 포함함을 얻는다. -/
 obtain ⟨m, x, hx⟩ : ∃ m, ∃ x, x ∈ interior (e m) := sorry
 obtain ⟨ε, ε_pos, hε⟩ : ∃ ε > 0, ball x ε ⊆ interior (e m) := sorry
 obtain ⟨k, hk⟩ : ∃ k : 𝕜, 1 < ‖k‖ := sorry
 -- 임의의 `g i`를 적용한 뒤에도 공(ball) 안의 모든 원소의 노름이 `m`으로 제한됨을 보인다.
 have real_norm_le : ∀ z ∈ ball x ε, ∀ (i : ι), ‖g i z‖ ≤ m
 sorry
 have εk_pos : 0 < ε / ‖k‖ := sorry
 refine ⟨(m + m : ℕ) / (ε / ‖k‖), fun i ↦ ContinuousLinearMap.opNorm_le_of_shell ε_pos ?_ hk ?_⟩
 sorry
 sorry

```

### 12.2.3. 점근 비교(Asymptotic comparisons)

미분 가능성(differentiability)을 정의하려면
점근적 비교(asymptotic comparison)도 필요합니다.
Mathlib에는 big O와 little o 관계를 다루는 방대한 라이브러리가 있으며,
그 정의는 아래와 같습니다.
`asymptotics` 로케일(locale)을 열면
해당 표기법(notation)을 사용할 수 있습니다.
여기서는 미분 가능성을 정의하기 위해 little o만 사용하겠습니다.

```
open Asymptotics

example {α : Type*} {E : Type*} [NormedGroup E] {F : Type*} [NormedGroup F] (c : ℝ)
 (l : Filter α) (f : α → E) (g : α → F) : IsBigOWith c l f g ↔ ∀ᶠ x in l, ‖f x‖ ≤ c * ‖g x‖ :=
 isBigOWith_iff

example {α : Type*} {E : Type*} [NormedGroup E] {F : Type*} [NormedGroup F]
 (l : Filter α) (f : α → E) (g : α → F) : f =O[l] g ↔ ∃ C, IsBigOWith C l f g :=
 isBigO_iff_isBigOWith

example {α : Type*} {E : Type*} [NormedGroup E] {F : Type*} [NormedGroup F]
 (l : Filter α) (f : α → E) (g : α → F) : f =o[l] g ↔ ∀ C > 0, IsBigOWith C l f g :=
 isLittleO_iff_forall_isBigOWith

example {α : Type*} {E : Type*} [NormedAddCommGroup E] (l : Filter α) (f g : α → E) :
 f ~[l] g ↔ (f - g) =o[l] g :=
 Iff.rfl

```

### 12.2.4. 미분 가능성(Differentiability)

이제 노름 공간 사이의 미분 가능 함수(differentiable function)를 논할 준비가 되었습니다.
초등적인 일변수(one-dimensional) 경우와 비슷하게,
Mathlib은 술어(predicate) `HasFDerivAt`와 함수 `fderiv`를 정의합니다.
여기서 글자 “f”는 *프레셰(Fréchet)* 를 뜻합니다.

```
open Topology

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜] {E : Type*} [NormedAddCommGroup E]
 [NormedSpace 𝕜 E] {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]

example (f : E → F) (f' : E →L[𝕜] F) (x₀ : E) :
 HasFDerivAt f f' x₀ ↔ (fun x ↦ f x - f x₀ - f' (x - x₀)) =o[𝓝 x₀] fun x ↦ x - x₀ :=
 hasFDerivAtFilter_iff_isLittleO ..

example (f : E → F) (f' : E →L[𝕜] F) (x₀ : E) (hff' : HasFDerivAt f f' x₀) : fderiv 𝕜 f x₀ = f' :=
 hff'.fderiv

```

또한 다중선형 사상(multilinear map) 타입
`E [×n]→L[𝕜] F` 값을 갖는 반복 도함수(iterated derivative)도 있고,
연속적으로 미분 가능한 함수(continuously differentiable function)도 있습니다.
타입 `ℕ∞`는 `ℕ`에 추가 원소 `∞`를 붙인 것으로,
모든 자연수보다 큰 원소를 갖습니다.
따라서 \(\mathcal{C}^\infty\) 함수는
`ContDiff 𝕜 ⊤ f`를 만족하는 함수 `f`입니다.

```
example (n : ℕ) (f : E → F) : E → E[×n]→L[𝕜] F :=
 iteratedFDeriv 𝕜 n f

example (n : ℕ∞) {f : E → F} :
 ContDiff 𝕜 n f ↔
 (∀ m : ℕ, (m : WithTop ℕ) ≤ n → Continuous fun x ↦ iteratedFDeriv 𝕜 m f x) ∧
 ∀ m : ℕ, (m : WithTop ℕ) < n → Differentiable 𝕜 fun x ↦ iteratedFDeriv 𝕜 m f x :=
 contDiff_iff_continuous_differentiable

```

`ContDiff`의 미분 차수(parameter)는
해석적 함수(analytic function)를 나타내기 위해
`ω : WithTop ℕ∞` 값을 취할 수도 있습니다.

더 강한 미분 가능성 개념으로 `HasStrictFDerivAt`가 있습니다.
이는 역함수 정리(inverse function theorem)와
암시적 함수 정리(implicit function theorem)의 진술에 사용되며,
둘 다 Mathlib에 들어 있습니다.
`ℝ` 또는 `ℂ` 위에서는,
연속적으로 미분 가능한 함수는 엄격 미분 가능(strictly differentiable)합니다.

```
example {𝕂 : Type*} [RCLike 𝕂] {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕂 E] {F : Type*}
 [NormedAddCommGroup F] [NormedSpace 𝕂 F] {f : E → F} {x : E} {n : WithTop ℕ∞}
 (hf : ContDiffAt 𝕂 n f x) (hn : 1 ≤ n) : HasStrictFDerivAt f (fderiv 𝕂 f x) x :=
 hf.hasStrictFDerivAt hn

```

국소 역함수 정리(local inverse theorem)는,
함수(function)가 한 점 `a`에서 엄격 미분 가능하고
그 도함수(derivative)가 동형사상(isomorphism)이라는 가정 아래,
역함수(inverse function)를 만들어 내는 연산으로 서술됩니다.

아래 첫 번째 예제는 이 국소 역함수(local inverse)를 얻습니다.
다음 예제들은 그것이 실제로 좌우에서의 국소 역함수임을 말하고,
또 엄격 미분 가능함도 말해 줍니다.

```
section LocalInverse
variable [CompleteSpace E] {f : E → F} {f' : E ≃L[𝕜] F} {a : E}

example (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) a) : F → E :=
 HasStrictFDerivAt.localInverse f f' a hf

example (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) a) :
 ∀ᶠ x in 𝓝 a, hf.localInverse f f' a (f x) = x :=
 hf.eventually_left_inverse

example (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) a) :
 ∀ᶠ x in 𝓝 (f a), f (hf.localInverse f f' a x) = x :=
 hf.eventually_right_inverse

example {f : E → F} {f' : E ≃L[𝕜] F} {a : E}
 (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) a) :
 HasStrictFDerivAt (HasStrictFDerivAt.localInverse f f' a hf) (f'.symm : F →L[𝕜] E) (f a) :=
 HasStrictFDerivAt.to_localInverse hf

end LocalInverse

```

지금까지는 Mathlib의 미분법(differential calculus)을 아주 짧게 둘러본 것에 불과합니다.
라이브러리에는 여기서 다루지 않은 다양한 변형(variation)이 더 많이 들어 있습니다.
예를 들어 일변수 상황(one-dimensional setting)에서는
편측 도함수(one-sided derivative)를 쓰고 싶을 수 있습니다.
이를 위한 도구는 더 일반적인 맥락에서 Mathlib에 마련되어 있으며,
`HasFDerivWithinAt` 또는 더 일반적인 `HasFDerivAtFilter`를 보면 됩니다.
