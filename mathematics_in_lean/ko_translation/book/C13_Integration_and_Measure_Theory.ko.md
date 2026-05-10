# 13. 적분과 측도론(Integration and Measure Theory)

## 13.1. 초등 적분(Elementary Integration)

먼저 `ℝ`의 유한 구간(finite interval) 위에서 정의된 함수의 적분(integration)에 집중하겠습니다.
우리는 초등 함수(elementary function)를 적분할 수 있습니다.

```
open MeasureTheory intervalIntegral

open Interval
-- 이는 `min a b`에서 `max a b`까지의 선분(segment)을 나타내는 표기 `[[a, b]]`를 도입한다.

example (a b : ℝ) : (∫ x in a..b, x) = (b ^ 2 - a ^ 2) / 2 :=
 integral_id

example {a b : ℝ} (h : (0 : ℝ) ∉ [[a, b]]) : (∫ x in a..b, 1 / x) = Real.log (b / a) :=
 integral_one_div h

```

미적분학의 기본정리(fundamental theorem of calculus)는
적분(integration)과 미분(differentiation)을 연결합니다.
아래에서는 이 정리의 두 부분을 단순화한 형태로 제시합니다.
첫 번째 부분은 적분이 미분의 역연산(inverse) 역할을 한다는 것을 말하고,
두 번째 부분은 도함수의 적분을 어떻게 계산하는지 알려 줍니다.
(이 두 부분은 서로 매우 밀접하지만,
여기서 제시하지 않은 최적 형태(optimal version)에서는 동치가 아닙니다.)

```
example (f : ℝ → ℝ) (hf : Continuous f) (a b : ℝ) : deriv (fun u ↦ ∫ x : ℝ in a..u, f x) b = f b :=
 (integral_hasStrictDerivAt_right (hf.intervalIntegrable _ _) (hf.stronglyMeasurableAtFilter _ _)
 hf.continuousAt).hasDerivAt.deriv

example {f : ℝ → ℝ} {a b : ℝ} {f' : ℝ → ℝ} (h : ∀ x ∈ [[a, b]], HasDerivAt f (f' x) x)
 (h' : IntervalIntegrable f' volume a b) : (∫ y in a..b, f' y) = f b - f a :=
 integral_eq_sub_of_hasDerivAt h h'

```

합성곱(convolution)도 Mathlib에 정의되어 있으며,
그 기본 성질들이 증명되어 있습니다.

```
open Convolution

example (f : ℝ → ℝ) (g : ℝ → ℝ) : f ⋆ g = fun x ↦ ∫ t, f t * g (x - t) :=
 rfl

```

## 13.2. 측도론(Measure Theory)

Mathlib에서 적분을 다루는 일반적 맥락은 측도론(measure theory)입니다.
사실 앞 절의 초등 적분들조차 보흐너 적분(Bochner integral)입니다.
보흐너 적분은 르베그 적분(Lebesgue integration)의 일반화로,
값이 유한 차원 공간일 필요 없이
임의의 바나흐 공간(Banach space)에 값을 갖는 함수를 적분할 수 있게 합니다.

측도론 전개의 첫 구성 요소는
집합들의 \(\sigma\)-대수(sigma-algebra) 개념이며,
이 집합들을 *가측(measurable)* 집합이라 부릅니다.
타입클래스(type class) `MeasurableSpace`는
어떤 타입(type)에 이런 구조를 부여하는 역할을 합니다.
공집합 `empty`와 전체집합 `univ`는 가측이고,
가측 집합의 여집합(complement)도 가측이며,
가산 합집합(countable union)과 가산 교집합(countable intersection)도 가측입니다.
이 공리(axiom)들 사이에는 중복이 있다는 점에 유의하세요.
`#print MeasurableSpace`를 해 보면
Mathlib이 실제로 채택한 공리들을 볼 수 있습니다.
아래 예제가 보여 주듯이,
가산성(countability) 가정은 `Encodable` 타입클래스로 표현할 수 있습니다.

```
variable {α : Type*} [MeasurableSpace α]

example : MeasurableSet (∅ : Set α) :=
 MeasurableSet.empty

example : MeasurableSet (univ : Set α) :=
 MeasurableSet.univ

example {s : Set α} (hs : MeasurableSet s) : MeasurableSet (sᶜ) :=
 hs.compl

example : Encodable ℕ := by infer_instance

example (n : ℕ) : Encodable (Fin n) := by infer_instance

variable {ι : Type*} [Encodable ι]

example {f : ι → Set α} (h : ∀ b, MeasurableSet (f b)) : MeasurableSet (⋃ b, f b) :=
 MeasurableSet.iUnion h

example {f : ι → Set α} (h : ∀ b, MeasurableSet (f b)) : MeasurableSet (⋂ b, f b) :=
 MeasurableSet.iInter h

```

어떤 타입이 가측 공간(measurable space)이 되면,
이제 그 위에 측도(measure)를 줄 수 있습니다.
종이 위 수학에서는,
\(\sigma\)-대수가 주어진 집합(또는 타입) 위의 측도는
가측 집합에서 확장 비음수 실수(extended nonnegative real)로 가는 함수로서,
가산 개의 서로소(disjoint) 합집합에 대해 가법적(additive)입니다.
Mathlib에서는 매번 측도를 집합에 적용할 때마다
가측성(measurability) 가정을 함께 들고 다니고 싶지 않습니다.
그래서 측도를 임의의 집합 `s`에 대해,
` s `를 포함하는 가측 집합들의 측도 하한(infimum)으로 확장합니다.
물론 여전히 많은 보조정리(lemma)는
가측성 가정을 필요로 하지만,
항상 그런 것은 아닙니다.

```
open MeasureTheory Function
variable {μ : Measure α}

example (s : Set α) : μ s = ⨅ (t : Set α) (_ : s ⊆ t) (_ : MeasurableSet t), μ t :=
 measure_eq_iInf s

example (s : ι → Set α) : μ (⋃ i, s i) ≤ ∑' i, μ (s i) :=
 measure_iUnion_le s

example {f : ℕ → Set α} (hmeas : ∀ i, MeasurableSet (f i)) (hdis : Pairwise (Disjoint on f)) :
 μ (⋃ i, f i) = ∑' i, μ (f i) :=
 μ.m_iUnion hmeas hdis

```

어떤 타입에 측도(measure)가 주어지면,
성질(property) `P`가 *거의 어디서나(almost everywhere)* 성립한다고 말할 수 있습니다.
이는 `P`가 실패하는 원소들의 집합이 측도 `0`을 가진다는 뜻입니다.
거의 어디서나 성립하는 성질들의 모임은 필터(filter)를 이루지만,
Mathlib은 이를 표현하기 위한 특수 표기법을 도입합니다.

```
example {P : α → Prop} : (∀ᵐ x ∂μ, P x) ↔ ∀ᶠ x in ae μ, P x :=
 Iff.rfl

```

## 13.3. 적분(Integration)

이제 가측 공간(measurable space)과 측도(measure)를 갖추었으니 적분을 논할 수 있습니다.
앞서 설명했듯이,
Mathlib은 적분(integration)에 대해 매우 일반적인 개념을 사용하며,
이는 임의의 바나흐 공간(Banach space)을 공역(target)으로 허용합니다.
언제나 그렇듯이,
표기법(notation)에 지나치게 많은 가정을 싣고 싶지 않으므로,
Mathlib은 함수가 적분 가능(integrable)하지 않으면
그 적분값을 `0`으로 정의합니다.
그래서 적분에 관한 보조정리 대부분은
적분 가능성(integrability) 가정을 동반합니다.

```
section
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] {f : α → E}

example {f g : α → E} (hf : Integrable f μ) (hg : Integrable g μ) :
 ∫ a, f a + g a ∂μ = ∫ a, f a ∂μ + ∫ a, g a ∂μ :=
 integral_add hf hg

```

여러 규약(convention)이 어떻게 복합적으로 상호작용하는지 보여 주는 예로,
상수 함수(constant function)의 적분을 생각해 봅시다.
측도 `μ`는 확장 비음수 실수 타입 `ℝ≥0∞` 값을 가진다는 점을 기억하세요.
여기에는 `ENNReal.toReal : ℝ≥0∞ → ℝ`라는 함수가 있어서,
무한대 점 `⊤`를 `0`으로 보냅니다.
임의의 `s : Set α`에 대해,
만약 `μ s = ⊤`이면 `s` 위의 영이 아닌 상수 함수는 적분 가능하지 않습니다.
그 경우 그 적분은 정의에 의해 `0`이 되며,
`(μ s).toReal`도 역시 `0`입니다.
따라서 모든 경우에 대해 다음 보조정리가 성립합니다.

```
example {s : Set α} (c : E) : ∫ x in s, c ∂μ = (μ s).toReal • c :=
 setIntegral_const c

```

이제 적분 이론(integration theory)의 중요한 정리들에 접근하는 방법을 간단히 설명하겠습니다.
먼저 지배 수렴 정리(dominated convergence theorem)부터 시작합니다.
Mathlib에는 이 정리의 여러 버전이 있으며,
여기서는 가장 기본적인 것만 보여 줍니다.

```
open Filter

example {F : ℕ → α → E} {f : α → E} (bound : α → ℝ) (hmeas : ∀ n, AEStronglyMeasurable (F n) μ)
 (hint : Integrable bound μ) (hbound : ∀ n, ∀ᵐ a ∂μ, ‖F n a‖ ≤ bound a)
 (hlim : ∀ᵐ a ∂μ, Tendsto (fun n : ℕ ↦ F n a) atTop (𝓝 (f a))) :
 Tendsto (fun n ↦ ∫ a, F n a ∂μ) atTop (𝓝 (∫ a, f a ∂μ)) :=
 tendsto_integral_of_dominated_convergence bound hmeas hint hbound hlim

```

그다음에는 곱 타입(product type) 위 적분에 대한 푸비니 정리(Fubini’s theorem)가 있습니다.

```
example {α : Type*} [MeasurableSpace α] {μ : Measure α} [SigmaFinite μ] {β : Type*}
 [MeasurableSpace β] {ν : Measure β} [SigmaFinite ν] (f : α × β → E)
 (hf : Integrable f (μ.prod ν)) : ∫ z, f z ∂ μ.prod ν = ∫ x, ∫ y, f (x, y) ∂ν ∂μ :=
 integral_prod f hf

```

합성곱(convolution)에 대해서도,
임의의 연속 쌍선형 형식(continuous bilinear form)에 적용되는 매우 일반적인 버전이 있습니다.

```
open Convolution

variable {𝕜 : Type*} {G : Type*} {E : Type*} {E' : Type*} {F : Type*} [NormedAddCommGroup E]
 [NormedAddCommGroup E'] [NormedAddCommGroup F] [NontriviallyNormedField 𝕜] [NormedSpace 𝕜 E]
 [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [MeasurableSpace G] [NormedSpace ℝ F] [CompleteSpace F]
 [Sub G]

example (f : G → E) (g : G → E') (L : E →L[𝕜] E' →L[𝕜] F) (μ : Measure G) :
 f ⋆[L, μ] g = fun x ↦ ∫ t, L (f t) (g (x - t)) ∂μ :=
 rfl

```

마지막으로 Mathlib에는 변수변환 공식(change-of-variables formula)의 매우 일반적인 버전도 있습니다.
아래 진술에서 `BorelSpace E`는
`E` 위의 \(\sigma\)-대수가 `E`의 열린집합(open set)들로 생성된다는 뜻이고,
`IsAddHaarMeasure μ`는 측도 `μ`가 좌불변(left-invariant)이고,
콤팩트 집합(compact set)에 유한한 질량(mass)을 부여하며,
열린집합에는 양의 질량을 준다는 뜻입니다.

```
example {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
 [MeasurableSpace E] [BorelSpace E] (μ : Measure E) [μ.IsAddHaarMeasure] {F : Type*}
 [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {s : Set E} {f : E → E}
 {f' : E → E →L[ℝ] E} (hs : MeasurableSet s)
 (hf : ∀ x : E, x ∈ s → HasFDerivWithinAt f (f' x) s x) (h_inj : InjOn f s) (g : E → F) :
 ∫ x in f '' s, g x ∂μ = ∫ x in s, |(f' x).det| • g (f x) ∂μ :=
 integral_image_eq_integral_abs_det_fderiv_smul μ hs hf h_inj g

```
