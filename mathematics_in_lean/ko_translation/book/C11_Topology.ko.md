# 11. 위상수학(Topology)

미적분학(calculus)은 함수(function) 개념에 바탕을 둡니다.
함수는 서로 의존하는 양(quantity)을 모델링하는 데 쓰입니다.
예를 들어 시간에 따라 변하는 양을 연구하는 일은 매우 흔합니다.
또한 *극한(limit)* 개념도 핵심적입니다.
함수 `f(x)`의 극한이,
`x`가 어떤 값 `a`에 가까워질 때 값 `b`라고 말할 수 있습니다.
또는 `x`가 `a`로 갈 때 `f(x)`가 `b`에 *수렴한다(converges to)* 고 말할 수도 있습니다.
동등하게,
`x`가 `a`에 가까워질 때 `f(x)`가 `b`에 가까워진다거나,
`x`가 `a`로 *간다(tends to)* 고 할 때 `f(x)`가 `b`로 간다고 말할 수도 있습니다.
우리는 이미 [3.6절](C03_Logic.html#sequences-and-convergence)에서
이런 개념들을 다루기 시작했습니다.

*위상수학(topology)* 은 극한과 연속성(continuity)을 추상적으로 연구하는 분야입니다.
[2장](C02_Basics.html#basics)부터 [7장](C07_Structures.html#structures)까지에서
형식화(formalization)의 기본기를 다루었으므로,
이 장에서는 위상적 개념(topological notion)이 Mathlib에서 어떻게 형식화되는지 설명하겠습니다.
위상적 추상화(topological abstraction)는 훨씬 더 일반적인 맥락에 적용될 뿐 아니라,
역설적으로 보일 수도 있지만,
구체적인 경우에 극한과 연속성을 더 쉽게 다루게 해 주기도 합니다.

위상적 개념은 꽤 여러 층의 수학적 구조(mathematical structure) 위에 세워집니다.
첫 번째 층은 [4장](C04_Sets_and_Functions.html#sets-and-functions)에서 다룬
소박한 집합론(naive set theory)입니다.
그 다음 층은 [11.1절](#filters)에서 설명할 *필터(filter)* 이론입니다.
그 위에 *위상 공간(topological space)*,
*거리 공간(metric space)*,
그리고 그 중간쯤 되는 조금 더 낯선 개념인 *균등 공간(uniform space)* 이론이 놓입니다.

앞선 장들은 아마 여러분에게 익숙한 수학 개념들에 기대고 있었겠지만,
필터(filter)라는 개념은 현업 수학자들 가운데에서도 익숙하지 않은 경우가 많습니다.
그럼에도 이 개념은 수학을 효과적으로 형식화하는 데 본질적입니다.
왜 그런지 설명해 봅시다.
임의의 함수 `f : ℝ → ℝ`를 생각합시다.
우리는 `x`가 어떤 값 `x₀`에 가까워질 때 `f x`의 극한을 생각할 수 있습니다.
하지만 `x`가 양의 무한대(positive infinity)나 음의 무한대(negative infinity)로 갈 때의 극한도 생각할 수 있습니다.
또한 `x`가 `x₀`의 오른쪽에서 `x₀⁺`로 가거나,
왼쪽에서 `x₀⁻`로 갈 때의 극한도 생각할 수 있습니다.
더 나아가 `x`가 `x₀`, `x₀⁺`, `x₀⁻`로 가되,
값 `x₀` 자체는 취하지 못하도록 제한할 수도 있습니다.
이렇게만 해도 `x`가 무엇에 “가까워지는지”에 대한 경우가 적어도 여덟 가지나 됩니다.
여기에 `x`를 유리수 값으로 제한하거나,
정의역(domain)에 다른 제약을 더할 수도 있지만,
일단은 이 여덟 가지 경우만 생각합시다.

공역(codomain) 쪽에도 비슷한 선택지가 있습니다.
`f x`가 어떤 값을 왼쪽이나 오른쪽에서 향하는지,
양의 무한대나 음의 무한대로 향하는지 등을 지정할 수 있습니다.
예를 들어 `x`가 `x₀`의 오른쪽에서 `x₀`와 같지 않게 접근할 때,
`f x`가 `+∞`로 간다고 말하고 싶을 수 있습니다.
이렇게만 해도 서로 다른 극한 진술(limit statement)이 64가지가 됩니다.
게다가 아직 [3.6절](C03_Logic.html#sequences-and-convergence)에서 했던 수열(sequence)의 극한조차 다루지 않았습니다.

문제는 이를 뒷받침하는 보조정리(supporting lemma)에서도 더 심해집니다.
예를 들어 극한은 합성(compose)됩니다.
즉, `x`가 `x₀`로 갈 때 `f x`가 `y₀`로 가고,
`y`가 `y₀`로 갈 때 `g y`가 `z₀`로 간다면,
`x`가 `x₀`로 갈 때 `g ∘ f x`는 `z₀`로 갑니다.
여기에는 “간다(tends to)”라는 개념이 세 번 등장하고,
각각은 앞 문단에서 말한 여덟 가지 방식으로 구체화될 수 있습니다.
그러면 무려 512개의 보조정리가 필요합니다.
라이브러리에 넣기에는 너무 많습니다.
비형식적 수학에서는 보통 이런 것 가운데 두세 개만 증명하고,
나머지는 “같은 방식으로 증명된다”고 한마디 하고 넘어갑니다.
형식화된 수학(formalized mathematics)에서는
이 “같다”는 개념을 명시적으로 드러내야 하는데,
바로 그 일을 해 주는 것이 부르바키(Bourbaki)의 필터 이론입니다.

## 11.1. 필터(Filters)

타입 `X` 위의 *필터(filter)* 란
아래에서 설명할 세 조건을 만족하는 `X`의 부분집합들의 모임(collection)입니다.
이 개념은 서로 관련된 두 가지 생각을 뒷받침합니다.

* *극한(limit)*: 앞에서 이야기한 모든 종류의 극한,
  즉 수열의 유한 극한과 무한 극한,
  한 점이나 무한대에서의 함수의 유한 극한과 무한 극한 등을 모두 포괄합니다.

* *충분히 나중에 성립하는 것(things happening eventually)*:
  충분히 큰 `n : ℕ`에 대해 성립하는 성질,
  어떤 점 `x`에 충분히 가까운 점들에서 성립하는 성질,
  서로 충분히 가까운 두 점의 쌍에 대해 성립하는 성질,
  또는 측도론(measure theory)의 의미에서 거의 모든 곳(almost everywhere)에서 성립하는 성질 등을 포함합니다.
  쌍대적으로 필터는 *자주 일어나는 것(things happening often)* 도 표현합니다.
  임의로 큰 `n`에 대해,
  어떤 점의 임의의 근방(neighborhood) 안의 점에 대해,
  같은 식입니다.

이 설명에 해당하는 필터들은 뒤에서 정의하겠지만,
일단 이름만 먼저 적어 두겠습니다.

* `(atTop : Filter ℕ)`: 어떤 `N`에 대해 `{n | n ≥ N}`을 포함하는 `ℕ`의 부분집합들로 이루어진 필터

* `𝓝 x`: 위상 공간(topological space)에서 `x`의 근방(neighborhood)들로 이루어진 필터

* `𝓤 X`: 균등 공간(uniform space)의 entourage들로 이루어진 필터
  (균등 공간은 거리 공간과 위상군(topological group)을 일반화합니다)

* `μ.ae`: 측도 `μ`에 대해 그 여집합(complement)이 측도 0인 집합들로 이루어진 필터

일반적인 정의는 다음과 같습니다.
필터 `F : Filter X`는
다음 조건을 만족하는 집합족 `F.sets : Set (Set X)`입니다.

* `F.univ_sets : univ ∈ F.sets`

* `F.sets_of_superset : ∀ {U V}, U ∈ F.sets → U ⊆ V → V ∈ F.sets`

* `F.inter_sets : ∀ {U V}, U ∈ F.sets → V ∈ F.sets → U ∩ V ∈ F.sets`.

첫 번째 조건은 `X`의 전체 집합이 `F.sets`에 속한다는 말입니다.
두 번째 조건은 `U`가 `F.sets`에 속하면,
`U`를 포함하는 모든 집합도 `F.sets`에 속한다는 말입니다.
세 번째 조건은 `F.sets`가 유한 교집합(finite intersection)에 대해 닫혀 있다는 말입니다.
Mathlib에서는 필터 `F`를 `F.sets`와 그 세 성질을 묶은 구조체(structure)로 정의합니다.
하지만 그 성질들은 추가적인 데이터를 담고 있지 않고,
실제로는 `F`와 `F.sets`를 거의 같은 것으로 생각하는 편이 편리합니다.
그래서 `U ∈ F`를 `U ∈ F.sets`의 뜻으로 정의합니다.
이 때문에 `U ∈ F`를 포함하는 보조정리 이름들에
`sets`라는 말이 들어갑니다.

필터를 “충분히 큰(sufficiently large)” 집합의 개념을 정하는 것으로 생각하면 도움이 될 수 있습니다.
그러면 첫 번째 조건은 `univ`가 충분히 크다는 말이고,
두 번째 조건은 충분히 큰 집합을 포함하는 집합도 충분히 크다는 말이며,
세 번째 조건은 충분히 큰 두 집합의 교집합도 충분히 크다는 말입니다.

어쩌면 타입 `X` 위의 필터를
`Set X`의 일반화된 원소(generalized element)로 생각하는 편이 더 유익할 수도 있습니다.
예를 들어 `atTop`은 “매우 큰 수들의 집합”이고,
`𝓝 x₀`는 “`x₀`에 매우 가까운 점들의 집합”입니다.
이 관점의 한 표현으로,
임의의 `s : Set X`에 대해
`s`를 포함하는 모든 집합으로 이루어진 *주필터(principal filter)* 를 대응시킬 수 있습니다.
이 정의는 이미 Mathlib에 있고,
`Filter` 네임스페이스에 한정된 표기 `𝓟`를 갖습니다.
연습 삼아 이를 직접 정의해 보겠습니다.

```
def principal {α : Type*} (s : Set α) : Filter α
 where
 sets := { t | s ⊆ t }
 univ_sets := sorry
 sets_of_superset := sorry
 inter_sets := sorry

```

두 번째 예제로 `atTop : Filter ℕ`를 정의해 보겠습니다.
(`ℕ` 대신 preorder를 가진 아무 타입을 써도 됩니다.)

```
example : Filter ℕ :=
 { sets := { s | ∃ a, ∀ b, a ≤ b → b ∈ s }
 univ_sets := sorry
 sets_of_superset := sorry
 inter_sets := sorry }

```

실수 `x : ℝ`의 근방 필터 `𝓝 x`도 직접 정의할 수 있습니다.
실수에서 `x`의 근방은
Mathlib에서 `Ioo (x₀ - ε) (x₀ + ε)`로 쓰는 열린구간(open interval)
\((x₀ - \varepsilon, x₀ + \varepsilon)\) 하나를 포함하는 집합입니다.
(물론 Mathlib에서는 이것도 더 일반적인 근방 개념의 특수한 경우일 뿐입니다.)

이제 이 예제들만으로도,
함수 `f : X → Y`가 어떤 필터 `F : Filter X`를 따라
어떤 필터 `G : Filter Y`로 수렴(converge)한다는 것이 무슨 뜻인지 정의할 수 있습니다.

```
def Tendsto₁ {X Y : Type*} (f : X → Y) (F : Filter X) (G : Filter Y) :=
 ∀ V ∈ G, f ⁻¹' V ∈ F

```

`X = ℕ`, `Y = ℝ`이면
`Tendsto₁ u atTop (𝓝 x)`는 수열 `u : ℕ → ℝ`가 실수 `x`로 수렴한다는 말과 같습니다.
`X`, `Y`가 둘 다 `ℝ`이면
`Tendsto f (𝓝 x₀) (𝓝 y₀)`는 익숙한 극한 개념
\(\lim_{x \to x₀} f(x) = y₀\)과 동치입니다.
도입부에서 언급한 다른 모든 형태의 극한도,
원천(source)과 목표(target)에 적절한 필터를 택한 `Tendsto₁`의 인스턴스로 표현할 수 있습니다.

위의 `Tendsto₁`는 Mathlib에 정의되어 있는 `Tendsto`와 정의상 동등(definitionally equivalent)합니다.
하지만 Mathlib의 `Tendsto`는 더 추상적으로 정의됩니다.
`Tendsto₁`의 문제점은
양화사 `∀ V`와 `G`의 원소들을 드러내고 있다는 점입니다.
반면 필터를 일반화된 집합처럼 보는 직관은 숨겨져 버립니다.
필터에 대한 보다 대수적(algebraic)이고 집합론적인 장치를 사용하면,
양화사 `∀ V`를 감추고 이 직관을 더 두드러지게 만들 수 있습니다.
첫 번째 재료는 임의의 함수 `f : X → Y`에 대응하는 *밀어올림(pushforward)* 연산 `f_*`입니다.
Mathlib에서는 `Filter.map f`라고 씁니다.
`X` 위의 필터 `F`가 주어지면,
`Filter.map f F : Filter Y`는
정의상 `V ∈ Filter.map f F ↔ f ⁻¹' V ∈ F`가 성립하도록 정의됩니다.
예제 파일에서는 `Filter` 네임스페이스를 열어 두었기 때문에
`Filter.map`을 그냥 `map`이라고 쓸 수 있습니다.
그러면 `Tendsto`의 정의를 `Filter Y` 위의 순서(order relation)로 다시 쓸 수 있습니다.
이 순서는 멤버 집합들의 역포함(reversed inclusion)입니다.
즉, `G H : Filter Y`에 대해
`G ≤ H ↔ ∀ V : Set Y, V ∈ H → V ∈ G`가 됩니다.

```
def Tendsto₂ {X Y : Type*} (f : X → Y) (F : Filter X) (G : Filter Y) :=
 map f F ≤ G

example {X Y : Type*} (f : X → Y) (F : Filter X) (G : Filter Y) :
 Tendsto₂ f F G ↔ Tendsto₁ f F G :=
 Iff.rfl

```

필터 위의 순서가 뒤집혀 있는 것처럼 느껴질 수 있습니다.
하지만 `𝓟 : Set X → Filter X`가 어떤 집합 `s`를 그에 대응하는 주필터(principal filter)로 보내는 포함으로 작용한다고 보고,
필터를 `Set X`의 일반화된 원소로 생각해 보세요.
이 포함은 순서를 보존하므로,
`Filter`의 순서도 일반화된 집합 사이의 자연스러운 포함 관계로 볼 수 있습니다.
이 비유에서 `map`은 직접상(direct image)에 해당합니다.
실제로 `map f (𝓟 s) = 𝓟 (f '' s)`입니다.

이제 수열 `u : ℕ → ℝ`가 점 `x₀`로 수렴한다는 것이
`map u atTop ≤ 𝓝 x₀`와 동치인 이유를 직관적으로 이해할 수 있습니다.
이 부등식은
“매우 큰 자연수들의 집합”의 `u`에 의한 “직접상”이
“`x₀`에 매우 가까운 점들의 집합” 안에 포함된다는 말입니다.

약속한 대로 `Tendsto₂`의 정의는 양화사나 집합을 전혀 드러내지 않습니다.
또한 `map` 연산의 대수적 성질을 활용합니다.
첫째, 모든 `Filter.map f`는 단조(monotone)입니다.
둘째, `Filter.map`은 합성(composition)과 양립합니다.

```
#check (@Filter.map_mono : ∀ {α β} {m : α → β}, Monotone (map m))

#check
 (@Filter.map_map :
 ∀ {α β γ} {f : Filter α} {m : α → β} {m' : β → γ}, map m' (map m f) = map (m' ∘ m) f)

```

이 두 성질을 합치면,
도입부에서 말한 합성 극한 보조정리의 512개 변형을 한꺼번에,
그리고 그 이상까지 한 방에 얻을 수 있습니다.
아래 명제를 증명하는 연습을 해 보세요.
`Tendsto₁`의 전칭 양화사 정의를 써도 되고,
대수적 정의와 위의 두 보조정리를 함께 써도 됩니다.

```
example {X Y Z : Type*} {F : Filter X} {G : Filter Y} {H : Filter Z} {f : X → Y} {g : Y → Z}
 (hf : Tendsto₁ f F G) (hg : Tendsto₁ g G H) : Tendsto₁ (g ∘ f) F H :=
 sorry

```

밀어올림(pushforward)은 함수의 정의역(source)에서 공역(target)으로 필터를 보냅니다.
반대로 가는 *당겨옴(pullback)* 연산 `Filter.comap`도 있습니다.
이는 집합의 원상(preimage)을 일반화한 것입니다.
임의의 함수 `f`에 대해,
`Filter.map f`와 `Filter.comap f`는 *갈루아 연결(Galois connection)* 을 이룹니다.
즉, 모든 `F`, `G`에 대해 다음을 만족합니다.

> 
> `Filter.map_le_iff_le_comap : Filter.map f F ≤ G ↔ F ≤ Filter.comap f G`
> 
> 

이 연산을 사용하면
Mathlib의 `Tendsto`와 증명 가능(provably)하게는 동치이지만
정의상(definitionally)은 동치가 아닌 또 다른 `Tendsto` 정식을 줄 수도 있습니다.

`comap`은 필터를 부분형(subtype)으로 제한(restrict)하는 데에도 쓸 수 있습니다.
예를 들어 `f : ℝ → ℝ`, `x₀ : ℝ`, `y₀ : ℝ`가 있고,
`x`가 유리수 안에서 `x₀`로 갈 때 `f x`가 `y₀`로 간다고 서술하고 싶다고 합시다.
그러면 포함 사상 `(↑) : ℚ → ℝ`을 사용해
`𝓝 x₀`를 `ℚ`로 당겨온 뒤,
`Tendsto (f ∘ (↑) : ℚ → ℝ) (comap (↑) (𝓝 x₀)) (𝓝 y₀)`라고 쓰면 됩니다.

```
variable (f : ℝ → ℝ) (x₀ y₀ : ℝ)

#check comap ((↑) : ℚ → ℝ) (𝓝 x₀)

#check Tendsto (f ∘ (↑)) (comap ((↑) : ℚ → ℝ) (𝓝 x₀)) (𝓝 y₀)

```

당겨옴 연산도 합성과 양립하지만,
이는 *반공변적(contravariant)* 입니다.
즉, 인자의 순서를 뒤집습니다.

```
section
variable {α β γ : Type*} (F : Filter α) {m : γ → β} {n : β → α}

#check (comap_comap : comap m (comap n F) = comap (n ∘ m) F)

end

```

이제 평면 `ℝ × ℝ`로 시선을 옮겨,
점 `(x₀, y₀)`의 근방(neighborhood)들이 `𝓝 x₀`, `𝓝 y₀`와 어떻게 관련되는지 살펴봅시다.
이에 답하는 연산이 곱(product) 연산
`Filter.prod : Filter X → Filter Y → Filter (X × Y)`이고,
표기는 `×ˢ`입니다.

```
example : 𝓝 (x₀, y₀) = 𝓝 x₀ ×ˢ 𝓝 y₀ :=
 nhds_prod_eq

```

이 곱 연산은 `comap`과 `inf` 연산으로 정의됩니다.

> 
> `F ×ˢ G = (comap Prod.fst F) ⊓ (comap Prod.snd G)`.
> 
> 

여기서 `inf`는 임의의 타입 `X`에 대한 `Filter X`의 격자(lattice) 구조에서의 하한입니다.
즉, `F ⊓ G`는 `F`, `G` 둘보다 작으면서도 가장 큰 필터입니다.
따라서 `inf`는 집합 교집합(intersection)을 일반화합니다.

Mathlib의 많은 증명은
이처럼 `map`, `comap`, `inf`, `sup`, `prod` 구조를 모두 사용하여,
필터의 원소를 직접 언급하지 않고도 수렴(convergence)에 대한 대수적 증명을 전개합니다.
필요하면 `Tendsto`와 `Filter.prod`의 정의를 전개(unfold)하면서,
다음 보조정리를 그런 식으로 증명해 보세요.

```
#check le_inf_iff

example (f : ℕ → ℝ × ℝ) (x₀ y₀ : ℝ) :
 Tendsto f atTop (𝓝 (x₀, y₀)) ↔
 Tendsto (Prod.fst ∘ f) atTop (𝓝 x₀) ∧ Tendsto (Prod.snd ∘ f) atTop (𝓝 y₀) :=
 sorry

```

순서화된 타입 `Filter X`는 사실 *완비 격자(complete lattice)* 입니다.
즉, 바닥 원소(bottom element), 꼭대기 원소(top element)가 있고,
`X` 위의 필터들의 모든 집합에 대해 `Inf`, `Sup`가 존재합니다.

필터 정의의 두 번째 성질
(어떤 집합 `U`가 `F`에 속하면 `U`보다 큰 집합도 모두 `F`에 속한다는 성질)을 생각해 보면,
첫 번째 성질
(`X`의 전체 집합이 `F`에 속한다는 성질)은
`F`가 공집합인 집합족(empty collection of sets)이 아니라는 것과 동치입니다.
하지만 이것은 공집합 `∅`가 `F`의 *원소*인지와는 다른 문제입니다.
필터의 정의는 `∅ ∈ F`를 금지하지 않습니다.
하지만 공집합이 `F`에 들어가면,
모든 집합이 `F`에 들어갑니다.
즉, `∀ U : Set X, U ∈ F`가 됩니다.
이 경우 `F`는 아주 자명한(trivial) 필터인데,
완비 격자 `Filter X`의 바닥 원소가 바로 이것입니다.
이 점은 부르바키의 필터 정의와 다릅니다.
부르바키는 공집합을 포함하는 필터를 허용하지 않습니다.

우리는 정의에 자명한 필터를 포함시키기 때문에,
일부 보조정리에서는 비자명성(nontriviality)을 명시적으로 가정해야 합니다.
그 대가로 전체 이론의 전역적 성질(global property)은 더 좋아집니다.
자명한 필터를 포함시키면 바닥 원소를 갖게 된다는 것은 이미 보았습니다.
또 `principal : Set X → Filter X`를 정의할 수 있게 됩니다.
이 함수는 `∅`를 아무 추가 가정 없이 `⊥`로 보냅니다.
`comap`을 아무 추가 가정 없이 정의할 수 있게 되는 것도 같은 이유입니다.
실제로 `F ≠ ⊥`인데도 `comap f F = ⊥`가 될 수 있습니다.
예를 들어 `x₀ : ℝ`, `s : Set ℝ`가 주어졌을 때,
`𝓝 x₀`를 `s`에 대응하는 부분형(subtype)으로의 포함 사상 아래로 당겨오면,
그 필터가 비자명할 필요충분조건은 `x₀`가 `s`의 폐포(closure)에 속하는 것입니다.

어떤 필터가 비자명하다는 가정이 필요한 보조정리들을 다루기 위해,
Mathlib은 `Filter.NeBot`라는 타입 클래스를 갖고 있습니다.
라이브러리에는 `(F : Filter X) [F.NeBot]`를 가정하는 보조정리들이 있습니다.
예를 들어 인스턴스 데이터베이스(instance database)는 `(atTop : Filter ℕ).NeBot`를 알고 있고,
비자명한 필터를 밀어올리면(push forward) 여전히 비자명하다는 것도 알고 있습니다.
따라서 `[F.NeBot]`를 가정하는 보조정리는
임의의 수열 `u`에 대해 `map u atTop`에도 자동으로 적용됩니다.

필터의 대수적 성질과 극한과의 관계에 대한 설명은 이제 거의 끝났습니다.
하지만 아직 우리가 정말로 익숙한 극한 개념을 되찾았다는 점을 정당화하지는 못했습니다.
겉으로 보면 `Tendsto u atTop (𝓝 x₀)`는
[3.6절](C03_Logic.html#sequences-and-convergence)에서 정의한 수렴보다 더 강해 보일 수 있습니다.
왜냐하면 `x₀`의 *모든* 근방이 `atTop`에 속하는 원상을 가져야 한다고 요구하기 때문입니다.
반면 보통의 정의는 표준 근방(standard neighborhood)
`Ioo (x₀ - ε) (x₀ + ε)`에 대해서만 요구합니다.
핵심은 모든 근방이 정의상 이런 표준 근방 하나를 포함한다는 점입니다.
이 관찰이 *필터 기저(filter basis)* 개념으로 이어집니다.

`F : Filter X`가 주어졌을 때,
집합족 `s : ι → Set X`가 `F`의 기저(basis)라는 것은,
모든 집합 `U`에 대해
`U ∈ F`가 `s i` 중 하나를 포함한다는 것과 동치라는 뜻입니다.
즉, 형식적으로는
`∀ U : Set X, U ∈ F ↔ ∃ i, s i ⊆ U`를 만족해야 합니다.
인덱스 타입 `ι`의 일부 값들만 고르는 술어(predicate)를 함께 두면 더 유연합니다.
`𝓝 x₀`의 경우에는 `ι = ℝ`로 두고,
`i`를 `ε`라고 쓰며,
양의 실수들만 고르는 술어를 사용하면 됩니다.
그래서
집합들 `Ioo  (x₀ - ε) (x₀ + ε)`이
`ℝ`에서의 근방 필터의 기저를 이룬다는 사실은 다음과 같이 서술됩니다.

```
example (x₀ : ℝ) : HasBasis (𝓝 x₀) (fun ε : ℝ ↦ 0 < ε) fun ε ↦ Ioo (x₀ - ε) (x₀ + ε) :=
 nhds_basis_Ioo_pos x₀

```

필터 `atTop`에도 좋은 기저가 있습니다.
보조정리 `Filter.HasBasis.tendsto_iff`를 사용하면,
`F`와 `G`의 기저가 주어졌을 때
`Tendsto f F G`를 그 기저로 다시 표현할 수 있습니다.
이것을 합치면 [3.6절](C03_Logic.html#sequences-and-convergence)에서 쓴 수렴 정의를 사실상 다시 얻습니다.

```
example (u : ℕ → ℝ) (x₀ : ℝ) :
 Tendsto u atTop (𝓝 x₀) ↔ ∀ ε > 0, ∃ N, ∀ n ≥ N, u n ∈ Ioo (x₀ - ε) (x₀ + ε) := by
 have : atTop.HasBasis (fun _ : ℕ ↦ True) Ici := atTop_basis
 rw [this.tendsto_iff (nhds_basis_Ioo_pos x₀)]
 simp

```

이제 필터가 “충분히 큰 수”나 “어떤 점에 충분히 가까운 점”에서 성립하는 성질을
어떻게 편리하게 다루게 해 주는지 보겠습니다.
[3.6절](C03_Logic.html#sequences-and-convergence)에서는 자주 다음과 같은 상황을 만났습니다.
어떤 성질 `P n`이 충분히 큰 `n`에 대해 성립하고,
다른 성질 `Q n`도 충분히 큰 `n`에 대해 성립한다고 합시다.
`cases`를 두 번 쓰면
`∀ n ≥ N_P, P n`과 `∀ n ≥ N_Q, Q n`을 만족하는 `N_P`, `N_Q`를 얻습니다.
그리고 `set N := max N_P N_Q`를 두면,
마침내 `∀ n ≥ N, P n ∧ Q n`을 증명할 수 있습니다.
이 과정을 반복하는 것은 금방 지루해집니다.

이를 더 잘 다루려면,
“`P n`과 `Q n`이 충분히 큰 `n`에 대해 성립한다”는 것이
각각 `{n | P n} ∈ atTop`, `{n | Q n} ∈ atTop`와 같다는 점을 보면 됩니다.
`atTop`이 필터이므로,
`atTop`의 두 원소의 교집합도 다시 `atTop`에 속합니다.
따라서 `{n | P n ∧ Q n} ∈ atTop`입니다.
하지만 `{n | P n} ∈ atTop`라고 쓰는 것은 불편합니다.
보다 암시적인 표기 `∀ᶠ n in atTop, P n`를 쓸 수 있습니다.
여기 위첨자 `f`는 “Filter”를 뜻합니다.
이 표기는 “매우 큰 수들의 집합” 안의 모든 `n`에 대해 `P n`이 성립한다고 생각하면 됩니다.
`∀ᶠ` 표기는 `Filter.Eventually`를 뜻하고,
보조정리 `Filter.Eventually.and`는 필터의 교집합 성질을 이용해 방금 설명한 것을 해 줍니다.

```
example (P Q : ℕ → Prop) (hP : ∀ᶠ n in atTop, P n) (hQ : ∀ᶠ n in atTop, Q n) :
 ∀ᶠ n in atTop, P n ∧ Q n :=
 hP.and hQ

```

이 표기는 너무 직관적이고 편리해서,
`P`가 등식(equality)이나 부등식(inequality)일 때의 특수화(specialization)도 있습니다.
예를 들어 `u`, `v`가 실수 수열이라 하고,
충분히 큰 `n`에 대해 `u n`과 `v n`이 같다면,
`u`가 `x₀`로 수렴할 필요충분조건은 `v`가 `x₀`로 수렴하는 것임을 보이겠습니다.
먼저 일반 `Eventually`를 쓰고,
그다음 등식 술어에 특화된 `EventuallyEq`를 써 보겠습니다.
두 명제는 정의상 동등하므로,
같은 증명이 그대로 작동합니다.

```
example (u v : ℕ → ℝ) (h : ∀ᶠ n in atTop, u n = v n) (x₀ : ℝ) :
 Tendsto u atTop (𝓝 x₀) ↔ Tendsto v atTop (𝓝 x₀) :=
 tendsto_congr' h

example (u v : ℕ → ℝ) (h : u =ᶠ[atTop] v) (x₀ : ℝ) :
 Tendsto u atTop (𝓝 x₀) ↔ Tendsto v atTop (𝓝 x₀) :=
 tendsto_congr' h

```

`Eventually`를 사용해 필터 정의를 다시 바라보는 것도 유익합니다.
`F : Filter X`와 `X` 위의 술어 `P`, `Q`에 대해,

* `univ ∈ F`는 `(∀ x, P x) → ∀ᶠ x in F, P x`를 보장하고,

* `U ∈ F → U ⊆ V → V ∈ F`는 `(∀ᶠ x in F, P x) → (∀ x, P x → Q x) → ∀ᶠ x in F, Q x`를 보장하며,

* `U ∈ F → V ∈ F → U ∩ V ∈ F`는 `(∀ᶠ x in F, P x) → (∀ᶠ x in F, Q x) → ∀ᶠ x in F, P x ∧ Q x`를 보장합니다.

```
#check Eventually.of_forall
#check Eventually.mono
#check Eventually.and

```

이 가운데 두 번째 항목, 즉 `Eventually.mono`는
특히 `Eventually.and`와 결합했을 때 필터를 다루는 아주 좋은 방식을 제공합니다.
`filter_upwards` 전술이 바로 이를 자동으로 처리해 줍니다.
다음을 비교해 보세요.

```
example (P Q R : ℕ → Prop) (hP : ∀ᶠ n in atTop, P n) (hQ : ∀ᶠ n in atTop, Q n)
 (hR : ∀ᶠ n in atTop, P n ∧ Q n → R n) : ∀ᶠ n in atTop, R n := by
 apply (hP.and (hQ.and hR)).mono
 rintro n ⟨h, h', h''⟩
 exact h'' ⟨h, h'⟩

example (P Q R : ℕ → Prop) (hP : ∀ᶠ n in atTop, P n) (hQ : ∀ᶠ n in atTop, Q n)
 (hR : ∀ᶠ n in atTop, P n ∧ Q n → R n) : ∀ᶠ n in atTop, R n := by
 filter_upwards [hP, hQ, hR] with n h h' h''
 exact h'' ⟨h, h'⟩

```

측도론을 아는 독자라면,
여집합이 측도 0인 집합들의 필터 `μ.ae`
(즉 “거의 모든 점들로 이루어진 집합”)은
`Tendsto`의 원천(source)이나 목표(target)로서는 그리 쓸모가 없다는 것을 눈치챌 것입니다.
하지만 `Eventually`와 함께 쓰면 어떤 성질이 거의 모든 점에서 성립한다고 말하기에 아주 편리합니다.

`∀ᶠ x in F, P x`의 쌍대적인 표기 `∃ᶠ x in F, P x`도 가끔 유용합니다.
이는 `{x | ¬P x} ∉ F`를 뜻합니다.
예를 들어 `∃ᶠ n in atTop, P n`은
`P n`이 성립하는 arbitrarily large한 `n`이 있다는 말입니다.
`∃ᶠ` 표기는 `Filter.Frequently`를 뜻합니다.

조금 더 세련된 예제로,
수열 `u`, 집합 `M`, 값 `x`에 대한 다음 명제를 생각해 봅시다.

> 
> `u`가 `x`로 수렴하고,
> 충분히 큰 `n`에 대해 `u n`이 `M`에 속하면,
> `x`는 `M`의 폐포(closure)에 속한다.
> 
> 

이를 형식화하면 다음과 같습니다.

> 
> `Tendsto u atTop (𝓝 x) → (∀ᶠ n in atTop, u n ∈ M) → x ∈ closure M`.
> 
> 

이는 위상 라이브러리의 정리 `mem_closure_of_tendsto`의 특수한 경우입니다.
인용한 보조정리들을 사용해 이를 증명해 보세요.
`ClusterPt x F`가 `(𝓝 x ⊓ F).NeBot`를 뜻한다는 점과,
정의상 `∀ᶠ n in atTop, u n ∈ M`이 `M ∈ map u atTop`를 뜻한다는 점을 이용하면 됩니다.

```
#check mem_closure_iff_clusterPt
#check le_principal_iff
#check neBot_of_le

example (u : ℕ → ℝ) (M : Set ℝ) (x : ℝ) (hux : Tendsto u atTop (𝓝 x))
 (huM : ∀ᶠ n in atTop, u n ∈ M) : x ∈ closure M :=
 sorry

```

## 11.2. 거리 공간(Metric spaces)

앞 절의 예제는 실수 수열(sequence of real numbers)에 초점을 맞추었습니다.
이 절에서는 일반성을 조금 높여
거리 공간(metric space)에 초점을 맞추겠습니다.
거리 공간은 거리 함수(distance function)
`dist : X → X → ℝ`가 주어진 타입 `X`입니다.
이는 `X = ℝ`일 때의 함수 `fun x y ↦ |x - y|`를 일반화한 것입니다.

이런 공간을 도입하는 것은 쉽고,
거리 함수가 만족해야 할 성질들도 모두 확인해 볼 수 있습니다.

```
variable {X : Type*} [MetricSpace X] (a b c : X)

#check (dist a b : ℝ)
#check (dist_nonneg : 0 ≤ dist a b)
#check (dist_eq_zero : dist a b = 0 ↔ a = b)
#check (dist_comm a b : dist a b = dist b a)
#check (dist_triangle a b c : dist a c ≤ dist a b + dist b c)

```

거리값이 무한대가 될 수 있거나,
`dist a b = 0`이더라도 `a = b`일 필요가 없거나,
또는 두 현상이 모두 허용되는 변형들도 있습니다.
각각 `EMetricSpace`, `PseudoMetricSpace`, `PseudoEMetricSpace`라고 부릅니다.
(여기서 “e”는 extended를 뜻합니다.)

또한 `ℝ`에서 거리 공간으로 넘어오면서,
선형대수(linear algebra)를 더 요구하는 노름 공간(normed space)이라는 특수한 경우를 건너뛰었다는 점도 기억하세요.
그 부분은 미분적분(calculus) 장에서 설명합니다.

### 11.2.1. 수렴과 연속성(Convergence and continuity)

거리 함수만 있으면,
수렴하는 수열(convergent sequence)과 거리 공간 사이의 연속 함수(continuous function)를 정의할 수 있습니다.
이들은 실제로 다음 절에서 다룰 더 일반적인 맥락에서 정의되지만,
거리로 다시 서술해 주는 보조정리들이 있습니다.

```
example {u : ℕ → X} {a : X} :
 Tendsto u atTop (𝓝 a) ↔ ∀ ε > 0, ∃ N, ∀ n ≥ N, dist (u n) a < ε :=
 Metric.tendsto_atTop

example {X Y : Type*} [MetricSpace X] [MetricSpace Y] {f : X → Y} :
 Continuous f ↔
 ∀ x : X, ∀ ε > 0, ∃ δ > 0, ∀ x', dist x' x < δ → dist (f x') (f x) < ε :=
 Metric.continuous_iff

```

연속성 가정(continuity assumption)이 들어가는 보조정리는 *매우* 많기 때문에,
연속성을 증명하는 일도 매우 자주 등장합니다.
이를 위한 전용 `continuity` 전술이 있습니다.
아래 연습문제에 필요할 연속성 명제를 하나 먼저 증명해 봅시다.
Lean은 두 거리 공간의 곱(product)을 다시 거리 공간으로 보는 방법을 알고 있으므로,
`X × X`에서 `ℝ`로 가는 연속 함수를 생각하는 것이 자연스럽습니다.
특히 거리 함수의 언커리화된(uncurried) 버전이 바로 그런 함수입니다.

```
example {X Y : Type*} [MetricSpace X] [MetricSpace Y] {f : X → Y} (hf : Continuous f) :
 Continuous fun p : X × X ↦ dist (f p.1) (f p.2) := by continuity

```

이 전술은 조금 느리므로,
이를 손으로 하는 방법도 알아 둘 필요가 있습니다.
먼저 `fun p : X × X ↦ f p.1`이 연속이라는 것을 써야 합니다.
이는 가정 `hf`로부터 연속인 `f`와,
연속성이 `continuous_fst`에 담긴 사영 `prod.fst`의 합성이기 때문입니다.
합성에 해당하는 성질은 `Continuous.comp`인데,
이것은 `Continuous` 네임스페이스에 있으므로
`Continuous.comp hf continuous_fst`를 `hf.comp continuous_fst`로 줄일 수 있습니다.
이 편이 오히려 더 읽기 좋기도 합니다.
같은 식으로 두 번째 성분의 연속성도 얻으면,
`fun p : X × X ↦ (f p.1, f p.2)`의 연속성을 만들기 위해
`Continuous.prod_mk`를 사용할 수 있습니다.
그리고 마지막으로 한 번 더 합성하면 원하는 결론을 얻습니다.

```
example {X Y : Type*} [MetricSpace X] [MetricSpace Y] {f : X → Y} (hf : Continuous f) :
 Continuous fun p : X × X ↦ dist (f p.1) (f p.2) :=
 continuous_dist.comp ((hf.comp continuous_fst).prodMk (hf.comp continuous_snd))

```

이 증명에서 `Continuous.prod_mk`와 `continuous_dist`를 `Continuous.comp`로 연결하는 방식은,
점 표기를 많이 쓴다 해도 다소 번거롭게 느껴집니다.
더 심각한 문제는,
이 깔끔한 증명에는 많은 사전 계획(planning)이 필요하다는 점입니다.
Lean이 위의 증명항(proof term)을 받아들이는 이유는,
그것이 목표와 정의상 같은 문장을 증명하는 완전한 항이기 때문입니다.
여기서 핵심적으로 전개되는 정의는 함수 합성의 정의입니다.
실제로 우리 목표 함수 `fun p : X × X ↦ dist (f p.1) (f p.2)`는
합성으로 제시되어 있지 않습니다.
우리가 준 증명항은
`dist ∘ (fun p : X × X ↦ (f p.1, f p.2))`의 연속성을 증명하고 있는데,
이 함수가 우연히 목표 함수와 정의상 동일합니다.
하지만 전술(tactic)로 점진적으로 증명을 만들면서
처음에 `apply continuous_dist.comp`를 시도하면,
Lean의 정교화기(elaborator)는 이를 합성으로 인식하지 못해서
이 보조정리를 적용하지 못합니다.
특히 타입의 곱(product)이 들어가면 이런 인식이 더 잘 되지 않습니다.

이 경우 더 좋은 보조정리는
`Continuous.dist {f g : X → Y} : Continuous f → Continuous g → Continuous (fun x ↦ dist (f x) (g x))`입니다.
이것은 Lean의 정교화기에도 더 친절하고,
완전한 증명항을 직접 쓸 때도 더 짧은 증명을 제공합니다.
다음 두 가지 새 증명을 보세요.

```
example {X Y : Type*} [MetricSpace X] [MetricSpace Y] {f : X → Y} (hf : Continuous f) :
 Continuous fun p : X × X ↦ dist (f p.1) (f p.2) := by
 apply Continuous.dist
 exact hf.comp continuous_fst
 exact hf.comp continuous_snd

example {X Y : Type*} [MetricSpace X] [MetricSpace Y] {f : X → Y} (hf : Continuous f) :
 Continuous fun p : X × X ↦ dist (f p.1) (f p.2) :=
 (hf.comp continuous_fst).dist (hf.comp continuous_snd)

```

합성 때문에 생기는 정교화 문제만 없다면,
`Continuous.prod_map`을 써서
`continuous_dist.comp (hf.prod_map hf)`라는 더 짧은 증명항도 만들 수 있습니다.
이것도 때로는 유용합니다.

정교화에 더 잘 맞는 버전과 더 짧은 버전 사이에서 선택해야 하는 것이 아쉽기 때문에,
마지막으로 `Continuous.fst'`를 사용한 압축도 보여 드리겠습니다.
이를 사용하면 `hf.comp continuous_fst`를 `hf.fst'`로,
`hf.comp continuous_snd`를 `hf.snd'`로 줄일 수 있습니다.
그러면 다음과 같은, 거의 난독화(obfuscation)에 가까운 최종 버전을 얻습니다.

```
example {X Y : Type*} [MetricSpace X] [MetricSpace Y] {f : X → Y} (hf : Continuous f) :
 Continuous fun p : X × X ↦ dist (f p.1) (f p.2) :=
 hf.fst'.dist hf.snd'

```

이제 여러분 차례입니다.
연속성 정리를 하나 증명해 보세요.
`continuity` 전술을 써 본 뒤,
손으로 하려면 `Continuous.add`, `continuous_pow`, `continuous_id`가 필요합니다.

```
example {f : ℝ → X} (hf : Continuous f) : Continuous fun x : ℝ ↦ f (x ^ 2 + x) :=
 sorry

```

지금까지는 연속성을 전역적(global) 개념으로 보았지만,
한 점에서의 연속성(continuity at a point)도 정의할 수 있습니다.

```
example {X Y : Type*} [MetricSpace X] [MetricSpace Y] (f : X → Y) (a : X) :
 ContinuousAt f a ↔ ∀ ε > 0, ∃ δ > 0, ∀ {x}, dist x a < δ → dist (f x) (f a) < ε :=
 Metric.continuousAt_iff

```

### 11.2.2. 공, 열린 집합, 닫힌 집합(Balls, open sets and closed sets)

거리 함수가 있으면,
가장 중요한 기하학적 정의는 열린공(open ball)과 닫힌공(closed ball)입니다.

```
variable (r : ℝ)

example : Metric.ball a r = { b | dist b a < r } :=
 rfl

example : Metric.closedBall a r = { b | dist b a ≤ r } :=
 rfl

```

여기서 `r`에는 부호(sign) 제한이 전혀 없다는 점에 주의하세요.
물론 어떤 명제들은 반지름(radius)에 대한 가정을 요구합니다.

```
example (hr : 0 < r) : a ∈ Metric.ball a r :=
 Metric.mem_ball_self hr

example (hr : 0 ≤ r) : a ∈ Metric.closedBall a r :=
 Metric.mem_closedBall_self hr

```

공(ball)이 있으면 열린 집합(open set)을 정의할 수 있습니다.
이 역시 다음 절에서 다룰 더 일반적 맥락에서 정의되지만,
공으로 다시 서술하는 보조정리가 있습니다.

```
example (s : Set X) : IsOpen s ↔ ∀ x ∈ s, ∃ ε > 0, Metric.ball x ε ⊆ s :=
 Metric.isOpen_iff

```

그러면 닫힌 집합(closed set)은 여집합(complement)이 열린 집합인 집합으로 정의됩니다.
닫힌 집합의 중요한 성질은 극한(limit)에 대해 닫혀 있다는 것입니다.
집합의 폐포(closure)는 그 집합을 포함하는 가장 작은 닫힌 집합입니다.

```
example {s : Set X} : IsClosed s ↔ IsOpen (sᶜ) :=
 isOpen_compl_iff.symm

example {s : Set X} (hs : IsClosed s) {u : ℕ → X} (hu : Tendsto u atTop (𝓝 a))
 (hus : ∀ n, u n ∈ s) : a ∈ s :=
 hs.mem_of_tendsto hu (Eventually.of_forall hus)

example {s : Set X} : a ∈ closure s ↔ ∀ ε > 0, ∃ b ∈ s, a ∈ Metric.ball b ε :=
 Metric.mem_closure_iff

```

다음 연습문제는 `mem_closure_iff_seq_limit`를 사용하지 않고 풀어 보세요.

```
example {u : ℕ → X} (hu : Tendsto u atTop (𝓝 a)) {s : Set X} (hs : ∀ n, u n ∈ s) :
 a ∈ closure s := by
 sorry

```

필터 절에서 보았듯이,
근방 필터(neighborhood filter)는 Mathlib에서 아주 중요한 역할을 합니다.
거리 공간 맥락에서는 공(ball)이 그 필터의 기저(basis)를 제공한다는 것이 핵심입니다.
여기서 중요한 보조정리는
양의 반지름을 갖는 열린공과 닫힌공에 대해 각각
`Metric.nhds_basis_ball`, `Metric.nhds_basis_closedBall`입니다.
중심점(center point)은 암시적 인자이므로,
다음과 같이 `Filter.HasBasis.mem_iff`를 호출할 수 있습니다.

```
example {x : X} {s : Set X} : s ∈ 𝓝 x ↔ ∃ ε > 0, Metric.ball x ε ⊆ s :=
 Metric.nhds_basis_ball.mem_iff

example {x : X} {s : Set X} : s ∈ 𝓝 x ↔ ∃ ε > 0, Metric.closedBall x ε ⊆ s :=
 Metric.nhds_basis_closedBall.mem_iff

```

### 11.2.3. 콤팩트성(Compactness)

콤팩트성(compactness)은 중요한 위상적 개념입니다.
이는 거리 공간의 부분집합 가운데,
실수에서 선분(segment)이 다른 구간(interval)에 비해 갖는 좋은 성질을 공유하는 것들을 가려냅니다.

* 콤팩트 집합(compact set) 안의 값을 갖는 모든 수열은
  그 집합 안에서 수렴하는 부분수열(subsequence)을 갖습니다.

* 실수값 연속 함수(continuous function)는
  공집합이 아닌 콤팩트 집합 위에서 유계(bounded)이고,
  최대값과 최소값을 실제로 어딘가에서 가집니다.
  (이를 극값 정리(extreme value theorem)라고 합니다.)

* 콤팩트 집합은 닫힌 집합입니다.

먼저 실수에서 단위구간(unit interval)이 정말 콤팩트인지 확인한 뒤,
일반 거리 공간의 콤팩트 집합에 대해 위 성질들을 확인해 보겠습니다.
두 번째 명제에서는 집합 위에서의 연속성만 필요하므로,
전역 연속성 `Continuous` 대신 `ContinuousOn`을 사용합니다.
또 최소값과 최대값에 대해서는 따로 진술하겠습니다.
물론 이 결과들은 더 일반적인 정리들에서 따라오며,
그중 일부는 뒤 절에서 다시 보게 될 것입니다.

```
example : IsCompact (Set.Icc 0 1 : Set ℝ) :=
 isCompact_Icc

example {s : Set X} (hs : IsCompact s) {u : ℕ → X} (hu : ∀ n, u n ∈ s) :
 ∃ a ∈ s, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 a) :=
 hs.tendsto_subseq hu

example {s : Set X} (hs : IsCompact s) (hs' : s.Nonempty) {f : X → ℝ}
 (hfs : ContinuousOn f s) :
 ∃ x ∈ s, ∀ y ∈ s, f x ≤ f y :=
 hs.exists_isMinOn hs' hfs

example {s : Set X} (hs : IsCompact s) (hs' : s.Nonempty) {f : X → ℝ}
 (hfs : ContinuousOn f s) :
 ∃ x ∈ s, ∀ y ∈ s, f y ≤ f x :=
 hs.exists_isMaxOn hs' hfs

example {s : Set X} (hs : IsCompact s) : IsClosed s :=
 hs.isClosed

```

거리 공간이 전역적으로 콤팩트하다고 말하는 것도 가능합니다.
이를 위해 `Prop` 값을 갖는 추가 타입 클래스(type class) `CompactSpace`를 사용합니다.

```
example {X : Type*} [MetricSpace X] [CompactSpace X] : IsCompact (univ : Set X) :=
 isCompact_univ

```

콤팩트 거리 공간(compact metric space)에서는 모든 닫힌 집합이 콤팩트하며,
이것이 `IsClosed.isCompact`입니다.

### 11.2.4. 균등 연속 함수(Uniformly continuous functions)

이제 거리 공간에서의 균등성(uniformity) 개념,
즉 균등 연속 함수(uniformly continuous function), 코시 수열(Cauchy sequence), 완비성(completeness)으로 넘어가겠습니다.
이들도 실제로는 더 일반적인 맥락에서 정의되지만,
`Metric` 네임스페이스 안에는 그 초등적 정의에 접근하는 보조정리들이 있습니다.
먼저 균등 연속성부터 봅시다.

```
example {X : Type*} [MetricSpace X] {Y : Type*} [MetricSpace Y] {f : X → Y} :
 UniformContinuous f ↔
 ∀ ε > 0, ∃ δ > 0, ∀ {a b : X}, dist a b < δ → dist (f a) (f b) < ε :=
 Metric.uniformContinuous_iff

```

이제 이 모든 정의를 다루는 연습으로,
콤팩트 거리 공간에서 거리 공간으로 가는 연속 함수는 균등 연속이라는 것을 증명해 보겠습니다.
(뒤에서 더 일반적인 버전도 보게 됩니다.)

먼저 비형식적인 증명 스케치를 적어 보겠습니다.
`f : X → Y`가 콤팩트 거리 공간에서 거리 공간으로 가는 연속 함수라고 합시다.
`ε > 0`을 하나 고정하고,
그에 맞는 `δ`를 찾기 시작합니다.

`φ : X × X → ℝ := fun p ↦ dist (f p.1) (f p.2)`와
`K := { p : X × X | ε ≤ φ p }`를 둡니다.
`f`와 거리 함수가 연속이므로 `φ`는 연속입니다.
그리고 `K`는 분명 닫힌 집합(closed set)이므로
(`isClosed_le`를 사용하면 됩니다),
`X`가 콤팩트하다는 사실로부터 `K`도 콤팩트입니다.

이제 `eq_empty_or_nonempty`를 사용해 두 경우를 나눕니다.
만약 `K`가 비어 있다면 당연히 끝입니다.
(예를 들어 `δ = 1`이라 두면 됩니다.)
따라서 `K`가 비어 있지 않다고 가정하고,
극값 정리(extreme value theorem)를 사용해 거리 함수가 `K`에서 최소를 취하는 점 `(x₀, x₁)`를 택합니다.
그 다음 `δ = dist x₀ x₁`로 두고,
이 값이 잘 작동함을 확인하면 됩니다.

```
example {X : Type*} [MetricSpace X] [CompactSpace X]
 {Y : Type*} [MetricSpace Y] {f : X → Y}
 (hf : Continuous f) : UniformContinuous f := by
 sorry

```

### 11.2.5. 완비성(Completeness)

거리 공간에서 코시 수열(Cauchy sequence)이란,
그 항(term)들이 서로 점점 가까워지는 수열입니다.
이 아이디어를 표현하는 방법은 여러 가지 동치인 형태가 있습니다.
특히 수렴하는 수열은 코시 수열입니다.
반대로 모든 코시 수열이 수렴하는 것은 *완비(complete)* 공간에서만 참입니다.

```
example (u : ℕ → X) :
 CauchySeq u ↔ ∀ ε > 0, ∃ N : ℕ, ∀ m ≥ N, ∀ n ≥ N, dist (u m) (u n) < ε :=
 Metric.cauchySeq_iff

example (u : ℕ → X) :
 CauchySeq u ↔ ∀ ε > 0, ∃ N : ℕ, ∀ n ≥ N, dist (u n) (u N) < ε :=
 Metric.cauchySeq_iff'

example [CompleteSpace X] (u : ℕ → X) (hu : CauchySeq u) :
 ∃ x, Tendsto u atTop (𝓝 x) :=
 cauchySeq_tendsto_of_complete hu

```

이제 한 가지 편리한 판정 기준을 증명하며 이 정의를 연습해 보겠습니다.
이는 Mathlib에 있는 기준의 특수한 경우입니다.
또한 기하학적 맥락에서 큰 합(big sum)을 다루는 연습도 됩니다.
필터 절에서의 설명 외에,
`tendsto_pow_atTop_nhds_zero_of_lt_one`, `Tendsto.mul`, `dist_le_range_sum_dist`가 아마 필요할 것입니다.

```
theorem cauchySeq_of_le_geometric_two' {u : ℕ → X}
 (hu : ∀ n : ℕ, dist (u n) (u (n + 1)) ≤ (1 / 2) ^ n) : CauchySeq u := by
 rw [Metric.cauchySeq_iff']
 intro ε ε_pos
 obtain ⟨N, hN⟩ : ∃ N : ℕ, 1 / 2 ^ N * 2 < ε := by sorry
 use N
 intro n hn
 obtain ⟨k, rfl : n = N + k⟩ := le_iff_exists_add.mp hn
 calc
 dist (u (N + k)) (u N) = dist (u (N + 0)) (u (N + k)) := sorry
 _ ≤ ∑ i ∈ range k, dist (u (N + i)) (u (N + (i + 1))) := sorry
 _ ≤ ∑ i ∈ range k, (1 / 2 : ℝ) ^ (N + i) := sorry
 _ = 1 / 2 ^ N * ∑ i ∈ range k, (1 / 2 : ℝ) ^ i := sorry
 _ ≤ 1 / 2 ^ N * 2 := sorry
 _ < ε := sorry

```

이제 이 절의 마지막 보스(final boss),
완비 거리 공간에 대한 베르(Baire) 정리를 볼 준비가 되었습니다.
아래 증명 스켈레톤은 여러 흥미로운 기법을 보여 줍니다.
`choose` 전술의 느낌표 버전(`choose!`)을 사용하고,
(느낌표를 지워 보며 차이를 실험해 보세요)
증명 도중에 `Nat.rec_on`을 이용해 귀납적으로 무언가를 정의하는 방법도 보여 줍니다.

```
open Metric

example [CompleteSpace X] (f : ℕ → Set X) (ho : ∀ n, IsOpen (f n)) (hd : ∀ n, Dense (f n)) :
 Dense (⋂ n, f n) := by
 let B : ℕ → ℝ := fun n ↦ (1 / 2) ^ n
 have Bpos : ∀ n, 0 < B n
 sorry
 /- 조밀성(density) 가정을,
 임의의 `n`, `x`, `δ`, `δpos`에 대해 중심 `center`와 양의 반지름 `radius`를 대응시키는
 두 함수로 바꾸자.
 이렇게 하면 `closedBall center radius`가 `f n`과 `closedBall x δ` 둘 다에 포함되도록 할 수 있다.
 나중에 코시 수열(Cauchy sequence)을 얻기 위해 `radius ≤ (1/2)^(n+1)`도 함께 요구할 수 있다. -/
 have :
 ∀ (n : ℕ) (x : X),
 ∀ δ > 0, ∃ y : X, ∃ r > 0, r ≤ B (n + 1) ∧ closedBall y r ⊆ closedBall x δ ∩ f n :=
 by sorry
 choose! center radius Hpos HB Hball using this
 intro x
 rw [mem_closure_iff_nhds_basis nhds_basis_closedBall]
 intro ε εpos
 /- `ε`는 양수이므로, `x`를 중심으로 하고 반지름이 `ε`인 공(ball) 안에 있으면서
 모든 `f n`에 속하는 점을 찾아야 한다.
 이를 위해 귀납적으로 수열 `F n = (c n, r n)`을 구성한다.
 이때 닫힌공 `closedBall (c n) (r n)`은 이전 공 안에 들어가고 `f n`에도 포함되며,
 `r n`은 `c n`이 코시 수열(Cauchy sequence)이 되도록 충분히 작다.
 그러면 `c n`은 모든 `f n`에 속하는 어떤 극한(limit)으로 수렴한다. -/
 let F : ℕ → X × ℝ := fun n ↦
 Nat.recOn n (Prod.mk x (min ε (B 0)))
 fun n p ↦ Prod.mk (center n p.1 p.2) (radius n p.1 p.2)
 let c : ℕ → X := fun n ↦ (F n).1
 let r : ℕ → ℝ := fun n ↦ (F n).2
 have rpos : ∀ n, 0 < r n := by sorry
 have rB : ∀ n, r n ≤ B n := by sorry
 have incl : ∀ n, closedBall (c (n + 1)) (r (n + 1)) ⊆ closedBall (c n) (r n) ∩ f n := by
 sorry
 have cdist : ∀ n, dist (c n) (c (n + 1)) ≤ B n := by sorry
 have : CauchySeq c := cauchySeq_of_le_geometric_two' cdist
 -- 수열 `c n`은 완비 공간(complete space)에서 코시(Cauchy)이므로 어떤 극한 `y`로 수렴한다.
 rcases cauchySeq_tendsto_of_complete this with ⟨y, ylim⟩
 -- 이 점 `y`가 원하는 점이다. 이제 이것이 모든
 -- `f n`과 `ball x ε`에 속함을 확인하자.
 use y
 have I : ∀ n, ∀ m ≥ n, closedBall (c m) (r m) ⊆ closedBall (c n) (r n) := by sorry
 have yball : ∀ n, y ∈ closedBall (c n) (r n) := by sorry
 sorry

```

## 11.3. 위상 공간(Topological spaces)

### 11.3.1. 기본 개념(Fundamentals)

이제 더 일반적인 위상 공간(topological space)으로 올라가겠습니다.
먼저 위상 공간을 정의하는 두 가지 주된 관점을 살펴보고,
그다음 왜 위상 공간의 범주(category of topological spaces)가
거리 공간의 범주보다 훨씬 잘 behaved되는지 설명하겠습니다.
여기서는 Mathlib의 범주론(category theory) 라이브러리를 직접 쓰지는 않지만,
조금은 범주론적인 관점으로 바라보게 될 것입니다.

거리 공간에서 위상 공간으로 넘어가는 것을 이해하는 첫 번째 방법은,
열린 집합(open set)의 개념만 기억한다고 생각하는 것입니다.
(동등하게 말하면 닫힌 집합(closed set)의 개념만 기억해도 됩니다.)
이 관점에서 위상 공간은
열린 집합이라 부르는 집합들의 모임(collection of sets)이 주어진 타입입니다.
이 모임은 아래의 몇 가지 공리를 만족해야 합니다.
(이 공리계는 약간 중복적이지만 여기서는 신경 쓰지 않겠습니다.)

```
section
variable {X : Type*} [TopologicalSpace X]

example : IsOpen (univ : Set X) :=
 isOpen_univ

example : IsOpen (∅ : Set X) :=
 isOpen_empty

example {ι : Type*} {s : ι → Set X} (hs : ∀ i, IsOpen (s i)) : IsOpen (⋃ i, s i) :=
 isOpen_iUnion hs

example {ι : Type*} [Fintype ι] {s : ι → Set X} (hs : ∀ i, IsOpen (s i)) :
 IsOpen (⋂ i, s i) :=
 isOpen_iInter_of_finite hs

```

그러면 닫힌 집합은 여집합이 열린 집합인 집합으로 정의됩니다.
위상 공간 사이의 함수가 (전역적으로) 연속(global continuous)이라는 것은,
모든 열린 집합의 원상(preimage)이 열린 집합이라는 뜻입니다.

```
variable {Y : Type*} [TopologicalSpace Y]

example {f : X → Y} : Continuous f ↔ ∀ s, IsOpen s → IsOpen (f ⁻¹' s) :=
 continuous_def

```

이 정의만 봐도,
위상 공간은 거리 공간에 비해 연속 함수(continuous function)를 말하는 데 필요한 정보만 남긴다는 것을 알 수 있습니다.
어떤 타입 위의 두 위상 구조(topological structure)가 같다는 것은
정확히 같은 연속 함수를 가진다는 것과 동치입니다.
실제로는 항등함수(identity function)가 양방향으로 연속일 필요충분조건이
두 구조가 같은 열린 집합을 갖는 것이라는 말입니다.

하지만 한 점에서의 연속성(continuity at a point)으로 가는 순간,
열린 집합만으로 보는 접근의 한계가 드러납니다.
Mathlib에서는 위상 공간을 자주
각 점 `x`에 근방 필터 `𝓝 x`가 붙은 타입으로 생각합니다.
(해당 함수 `X → Filter X`는 뒤에서 설명할 몇 가지 조건을 만족합니다.)
필터 절에서 보았듯이,
이 객체들은 서로 관련된 두 역할을 합니다.
첫째, `𝓝 x`는 `x`에 가까운 점들의 일반화된 집합으로 보입니다.
둘째, 임의의 술어 `P : X → Prop`에 대해
“`x`에 충분히 가까운 점에서 `P`가 성립한다”는 말을 하게 해 줍니다.
이제 `f : X → Y`가 `x`에서 연속이라고 말해 봅시다.
순전히 필터 관점에서는,
`x`에 가까운 점들의 일반화된 집합을 `f`로 보낸 직접상(direct image)이
`f x`에 가까운 점들의 일반화된 집합 안에 들어간다고 말하면 됩니다.
이는 `map f (𝓝 x) ≤ 𝓝 (f x)` 또는 `Tendsto f (𝓝 x) (𝓝 (f x))`로 씁니다.

```
example {f : X → Y} {x : X} : ContinuousAt f x ↔ map f (𝓝 x) ≤ 𝓝 (f x) :=
 Iff.rfl

```

또 다른 표현으로,
두 근방을 ordinary set처럼 보고,
근방 필터를 generalized set처럼 보아
“`f x`의 임의의 근방 `U`에 대해,
`x`에 충분히 가까운 모든 점이 `U`로 보내진다”고 말할 수도 있습니다.
이 관점도 이전 관점과 정의상 동등하기 때문에,
증명은 다시 `Iff.rfl`입니다.

```
example {f : X → Y} {x : X} : ContinuousAt f x ↔ ∀ U ∈ 𝓝 (f x), ∀ᶠ x in 𝓝 x, f x ∈ U :=
 Iff.rfl

```

이제 두 관점 사이를 어떻게 오가는지 설명하겠습니다.
열린 집합 관점에서 보면,
`𝓝 x`의 원소는 `x`를 포함하는 열린 집합 하나를 포함하는 집합으로 정의할 수 있습니다.

```
example {x : X} {s : Set X} : s ∈ 𝓝 x ↔ ∃ t, t ⊆ s ∧ IsOpen t ∧ x ∈ t :=
 mem_nhds_iff

```

반대로 가려면,
함수 `𝓝 : X → Filter X`가 위상의 근방 함수(neighborhood function)가 되기 위해
어떤 조건을 만족해야 하는지 논의해야 합니다.

첫 번째 제약은,
일반화된 집합으로 본 `𝓝 x`가
점집합 `{x}`를 일반화한 `pure x`를 포함해야 한다는 것입니다.
(왜 이런 이름을 쓰는지 설명하려면 너무 멀리 돌아가야 하므로,
여기서는 그냥 받아들이겠습니다.)
다른 말로 하면,
어떤 술어가 `x`에 충분히 가까운 점에서 성립하면,
그 술어는 `x` 자체에서도 성립해야 합니다.

```
example (x : X) : pure x ≤ 𝓝 x :=
 pure_le_nhds x

example (x : X) (P : X → Prop) (h : ∀ᶠ y in 𝓝 x, P y) : P x :=
 h.self_of_nhds

```

그다음의 더 미묘한 요구는,
임의의 술어 `P : X → Prop`와 점 `x`에 대해,
`P y`가 `x`에 가까운 `y`에서 성립한다면,
`x`에 가까운 `y`에 대해 그리고 `y`에 가까운 `z`에 대해 `P z`가 성립해야 한다는 것입니다.
보다 정확히는 다음과 같습니다.

```
example {P : X → Prop} {x : X} (h : ∀ᶠ y in 𝓝 x, P y) : ∀ᶠ y in 𝓝 x, ∀ᶠ z in 𝓝 y, P z :=
 eventually_eventually_nhds.mpr h

```

이 두 결과는
어떤 함수 `X → Filter X`가 위상 구조의 근방 함수가 되기 위한 특성(characterization)을 줍니다.
물론 `TopologicalSpace.mkOfNhds : (X → Filter X) → TopologicalSpace X`라는 함수도 여전히 있습니다.
하지만 이 함수는 입력으로 준 근방 함수가 위의 두 제약을 만족할 때에만
그 입력을 그대로 근방 함수로 돌려줍니다.
좀 더 정확히는,
`TopologicalSpace.nhds_mkOfNhds`라는 보조정리가 이 사실을 다른 방식으로 말해 주며,
다음 연습문제는 그 다른 진술을 방금의 형태에서 도출하도록 요구합니다.

```
example {α : Type*} (n : α → Filter α) (H₀ : ∀ a, pure a ≤ n a)
 (H : ∀ a : α, ∀ p : α → Prop, (∀ᶠ x in n a, p x) → ∀ᶠ y in n a, ∀ᶠ x in n y, p x) :
 ∀ a, ∀ s ∈ n a, ∃ t ∈ n a, t ⊆ s ∧ ∀ a' ∈ t, s ∈ n a' := by
 sorry
end

```

`TopologicalSpace.mkOfNhds`는 그리 자주 쓰이지는 않지만,
위상 구조에서 근방 필터(neighborhood filter)가 정확히 어떤 의미로 “전부”인지 아는 것은 유익합니다.

Mathlib에서 위상 공간을 효율적으로 사용하기 위해 다음으로 알아야 할 점은,
우리가 `TopologicalSpace : Type u → Type u`의 형식적 성질(formal property)을 매우 많이 활용한다는 것입니다.
순수하게 수학적인 관점에서 보면,
이 형식적 성질들은 왜 위상 공간이 거리 공간의 문제점을 해결하는지 아주 깔끔하게 보여 줍니다.
즉, 거리 공간은 함자성(functoriality)이 거의 없고,
일반적으로 범주론적 성질(categorical property)도 매우 나쁩니다.
이는 이미 말한 대로,
거리 공간이 위상적으로는 중요하지 않은 기하학적 정보를 많이 담고 있다는 사실에 더해지는 문제입니다.

먼저 함자성(functoriality)부터 보겠습니다.
거리 공간 구조는 부분집합(subset)에 유도(induce)하거나,
동치로 말해 단사 함수(injective map)를 따라 당겨올(pull back) 수는 있습니다.
하지만 그게 거의 전부입니다.
일반 함수로는 당겨올 수도 없고,
전사 함수(surjective map)로도 밀어낼(push forward) 수 없습니다.

특히 거리 공간의 몫(quotient)이나 비가산(un-countable) 곱(product)에 넣을 만한 sensible한 거리는 없습니다.
예를 들어 타입 `ℝ → ℝ`를,
`ℝ`로 인덱싱된 `ℝ`들의 곱으로 생각해 봅시다.
함수들의 점별 수렴(pointwise convergence)이 존중할 만한 수렴 개념이라고 말하고 싶습니다.
하지만 이를 주는 거리는 `ℝ → ℝ` 위에 존재하지 않습니다.
마찬가지로,
`f : X → (ℝ → ℝ)`가 연속이라는 것이
모든 `t : ℝ`에 대해 `fun x ↦ f x t`가 연속이라는 것과 동치가 되게 하는 거리도 없습니다.

이제 이런 문제를 해결하는 데 쓰이는 데이터를 살펴봅시다.
먼저 임의의 함수 `f : X → Y`를 따라
한쪽에서 다른 쪽으로 위상(topology)을 밀어내거나 당겨올 수 있습니다.
이 두 연산은 갈루아 연결(Galois connection)을 이룹니다.

```
variable {X Y : Type*}

example (f : X → Y) : TopologicalSpace X → TopologicalSpace Y :=
 TopologicalSpace.coinduced f

example (f : X → Y) : TopologicalSpace Y → TopologicalSpace X :=
 TopologicalSpace.induced f

example (f : X → Y) (T_X : TopologicalSpace X) (T_Y : TopologicalSpace Y) :
 TopologicalSpace.coinduced f T_X ≤ T_Y ↔ T_X ≤ TopologicalSpace.induced f T_Y :=
 coinduced_le_iff_le_induced

```

이 연산들은 함수 합성(composition of functions)과도 양립합니다.
평소처럼 밀어내기는 공변적(covariant)이고,
당겨오기는 반공변적(contravariant)입니다.
`coinduced_compose`, `induced_compose`를 보세요.
종이 위에서는 각각 `TopologicalSpace.coinduced f T`와
`TopologicalSpace.induced f T`를
\(f_*T\), \(f^*T\)로 쓰겠습니다.

다음으로 중요한 조각은,
임의의 타입 `X`에 대해 `TopologicalSpace X`가 완비 격자(complete lattice)를 이룬다는 사실입니다.
위상을 주로 열린 집합(open set)의 정보로 생각한다면,
`TopologicalSpace X`의 순서는 `Set (Set X)`에서 오는 것으로 기대할 수 있습니다.
즉, `u`가 `t'`에 대해 열려 있으면 `t`에 대해서도 열린 것일 때 `t ≤ t'`를 기대하게 됩니다.
하지만 우리는 Mathlib이 열린 집합보다 근방(neighborhood)에 더 초점을 맞춘다는 것을 이미 보았습니다.
따라서 각 `x : X`에 대해
`fun T : TopologicalSpace X ↦ @nhds X T x`가 순서를 보존하길 원합니다.
그리고 `Filter X` 위의 순서는
`principal : Set X → Filter X`가 순서를 보존하도록 설계되어 있습니다.
즉, 필터를 일반화된 집합으로 볼 수 있게 하기 위해서입니다.
따라서 Mathlib이 실제로 사용하는 `TopologicalSpace X`의 순서는
`Set (Set X)`에서 오는 순서와 반대입니다.

```
example {T T' : TopologicalSpace X} : T ≤ T' ↔ ∀ s, T'.IsOpen s → T.IsOpen s :=
 Iff.rfl

```

이제 밀어내기(push-forward)와 순서 관계를 결합하여 연속성(continuity)을 되찾을 수 있습니다.

```
example (T_X : TopologicalSpace X) (T_Y : TopologicalSpace Y) (f : X → Y) :
 Continuous f ↔ TopologicalSpace.coinduced f T_X ≤ T_Y :=
 continuous_iff_coinduced_le

```

이 정의와 밀어내기와 합성의 양립성을 사용하면,
임의의 위상 공간 `Z`에 대해,
함수 `g : Y → Z`가 `f_*T_X`에 대해 연속일 필요충분조건이
`g ∘ f`가 연속이라는 것임을 자동으로 얻습니다.

\[\begin{split}g \text{ continuous } &⇔ g_*(f_*T_X) ≤ T_Z \\
&⇔ (g ∘ f)_* T_X ≤ T_Z \\
&⇔ g ∘ f \text{ continuous}\end{split}\]

```
example {Z : Type*} (f : X → Y) (T_X : TopologicalSpace X) (T_Z : TopologicalSpace Z)
 (g : Y → Z) :
 @Continuous Y Z (TopologicalSpace.coinduced f T_X) T_Z g ↔
 @Continuous X Z T_X T_Z (g ∘ f) := by
 rw [continuous_iff_coinduced_le, coinduced_compose, continuous_iff_coinduced_le]

```

따라서 이미 몫 위상(quotient topology)을 얻습니다.
사영(projection) 함수를 `f`로 쓰면 됩니다.
이 과정에서는 `TopologicalSpace X`가 완비 격자라는 사실은 쓰지 않았습니다.
이제 그 구조를 사용해,
왜 곱 위상(product topology)이 추상적 일반론(abstract nonsense)만으로 존재하는지 보겠습니다.
앞에서는 `ℝ → ℝ`의 경우를 생각했지만,
이제 일반적인 `Π i, X i`를 생각합시다.
여기서 `ι : Type*`, `X : ι → Type*`입니다.
우리는 임의의 위상 공간 `Z`와 함수 `f : Z → Π i, X i`에 대해,
`f`가 연속일 필요충분조건이
모든 `i`에 대해 `(fun x ↦ x i) ∘ f`가 연속이 되도록 하는 위상을 원합니다.
이를 종이 위에서 탐색해 봅시다.
사영 `fun (x : Π i, X i) ↦ x i`를 `p_i`라고 쓰면,

\[\begin{split}(∀ i, p_i ∘ f \text{ continuous}) &⇔ ∀ i, (p_i ∘ f)_* T_Z ≤ T_{X_i} \\
&⇔ ∀ i, (p_i)_* f_* T_Z ≤ T_{X_i}\\
&⇔ ∀ i, f_* T_Z ≤ (p_i)^*T_{X_i}\\
&⇔ f_* T_Z ≤ \inf \left[(p_i)^*T_{X_i}\right]\end{split}\]
즉, 우리가 원하는 위상이 무엇인지 보입니다.

```
example (ι : Type*) (X : ι → Type*) (T_X : ∀ i, TopologicalSpace (X i)) :
 (Pi.topologicalSpace : TopologicalSpace (∀ i, X i)) =
 ⨅ i, TopologicalSpace.induced (fun x ↦ x i) (T_X i) :=
 rfl

```

이로써 위상 공간 이론이
거리 공간 이론의 문제점들을 어떻게 고치는지에 대한 설명을 마칩니다.
즉, 더 함자적(functorial)이고,
각 고정된 타입에 대해 완비 격자 구조를 갖는 이론이라는 점이 핵심입니다.

### 11.3.2. 분리와 가산성(Separation and countability)

위상 공간의 범주(category of topological spaces)가 아주 좋은 성질을 가진다는 것을 보았습니다.
그 대가로 다소 병적인(pathological) 위상 공간도 존재하게 됩니다.
위상 공간이 거리 공간에 더 가깝게 행동하도록 만드는 여러 추가 가정이 있습니다.
가장 중요한 것은 `T2Space`, 즉 *하우스도르프(Hausdorff)* 조건입니다.
이 조건은 극한이 유일(unique)하다는 것을 보장합니다.
더 강한 분리 공리(separation property)로는 `T3Space`가 있는데,
이는 `RegularSpace` 성질까지 보장합니다.
즉, 각 점은 닫힌 근방(closed neighborhood)의 기저를 가집니다.

```
example [TopologicalSpace X] [T2Space X] {u : ℕ → X} {a b : X} (ha : Tendsto u atTop (𝓝 a))
 (hb : Tendsto u atTop (𝓝 b)) : a = b :=
 tendsto_nhds_unique ha hb

example [TopologicalSpace X] [RegularSpace X] (a : X) :
 (𝓝 a).HasBasis (fun s : Set X ↦ s ∈ 𝓝 a ∧ IsClosed s) id :=
 closed_nhds_basis a

```

모든 위상 공간에서 각 점이 열린 근방(open neighborhood)의 기저를 갖는다는 사실도 기억하세요.
이는 정의상 그렇습니다.

```
example [TopologicalSpace X] {x : X} :
 (𝓝 x).HasBasis (fun t : Set X ↦ t ∈ 𝓝 x ∧ IsOpen t) id :=
 nhds_basis_opens' x

```

이제 우리의 주요 목표는
연속성에 의한 확장(extension by continuity)을 가능하게 하는 기본 정리를 증명하는 것입니다.
부르바키의 일반위상 책 I.8.5, 정리 1에서,
비자명한 방향만 가져오면 다음과 같습니다.

`X`를 위상 공간(topological space), `A`를 `X`의 조밀한(dense) 부분집합,
`f : A → Y`를 `A`에서 `T_3` 공간 `Y`로 가는 연속 함수라고 합시다.
만약 `X`의 각 점 `x`에 대해,
`A` 안에 머물면서 `y`가 `x`로 갈 때 `f(y)`가 `Y` 안에서 어떤 극한을 가진다면,
`f`는 `X` 전체로 연속적으로 확장됩니다.

사실 Mathlib에는 이보다 더 일반적인 보조정리
`IsDenseInducing.continuousAt_extend`가 이미 있습니다.
하지만 여기서는 부르바키의 버전에 머물겠습니다.

`A : Set X`가 주어졌을 때,
`↥A`는 그에 대응하는 부분형(subtype)이고,
Lean은 필요할 때 이 특이한 위쪽 화살표를 자동으로 넣어 줍니다.
포함 강제 변환(coercion map)은 `(↑) : A → X`입니다.
“`A` 안에 머물면서 `x`로 간다”는 가정은
끌어온 필터(pullback filter) `comap (↑) (𝓝 x)`에 해당합니다.

먼저 문맥을 단순화하기 위해 보조정리 하나를 증명합시다.
(특히 여기서는 `Y`가 위상 공간일 필요조차 없습니다.)

```
theorem aux {X Y A : Type*} [TopologicalSpace X] {c : A → X}
 {f : A → Y} {x : X} {F : Filter Y}
 (h : Tendsto f (comap c (𝓝 x)) F) {V' : Set Y} (V'_in : V' ∈ F) :
 ∃ V ∈ 𝓝 x, IsOpen V ∧ c ⁻¹' V ⊆ f ⁻¹' V' := by
 sorry

```

이제 연속성에 의한 확장 정리의 본증명으로 갑시다.

Lean이 `↥A` 위의 위상을 필요로 할 때는
유도 위상(induced topology)을 자동으로 사용합니다.
여기서 핵심 보조정리는
`nhds_induced (↑) : ∀ a : ↥A, 𝓝 a = comap (↑) (𝓝 ↑a)`입니다.
(사실 이는 유도 위상에 대한 일반 보조정리입니다.)

증명 개요는 다음과 같습니다.

주된 가정과 선택 공리(axiom of choice)를 사용하면,
`∀ x, Tendsto f (comap (↑) (𝓝 x)) (𝓝 (φ x))`를 만족하는 함수 `φ`를 얻습니다.
(`Y`가 하우스도르프이므로 `φ`는 사실 완전히 결정되지만,
`φ`가 באמת `f`를 확장한다는 것을 보일 때까지는 이 사실이 필요하지 않습니다.)

먼저 `φ`가 연속임을 보입시다.
`x : X`를 하나 고정합니다.
`Y`가 regular이므로,
`φ x`의 *닫힌* 근방(closed neighborhood) `V'`마다
`φ ⁻¹' V' ∈ 𝓝 x`임을 보이면 충분합니다.
극한 가정은 (위의 보조정리를 통해)
`V ∈ 𝓝 x`이면서
`IsOpen V ∧ (↑) ⁻¹' V ⊆ f ⁻¹' V'`를 만족하는 `V`를 줍니다.
`V ∈ 𝓝 x`이므로,
`V ⊆ φ ⁻¹' V'`, 즉 `∀ y ∈ V, φ y ∈ V'`만 보이면 충분합니다.
이제 `V` 안의 `y`를 하나 고정합시다.
`V`가 *열린* 집합이므로 `y`의 근방입니다.
따라서 `(↑) ⁻¹' V ∈ comap (↑) (𝓝 y)`이고,
그러면 `f ⁻¹' V' ∈ comap (↑) (𝓝 y)`도 됩니다.
또한 `A`가 조밀하므로 `comap (↑) (𝓝 y) ≠ ⊥`입니다.
그리고 `Tendsto f (comap (↑) (𝓝 y)) (𝓝 (φ y))`를 알고 있으므로,
`φ y ∈ closure V'`를 얻습니다.
`V'`는 닫혀 있으니 결국 `φ y ∈ V'`입니다.

이제 `φ`가 정말로 `f`를 확장한다는 것만 남았습니다.
여기서 `f`의 연속성과 `Y`가 하우스도르프라는 사실이 사용됩니다.

```
example [TopologicalSpace X] [TopologicalSpace Y] [T3Space Y] {A : Set X}
 (hA : ∀ x, x ∈ closure A) {f : A → Y} (f_cont : Continuous f)
 (hf : ∀ x : X, ∃ c : Y, Tendsto f (comap (↑) (𝓝 x)) (𝓝 c)) :
 ∃ φ : X → Y, Continuous φ ∧ ∀ a : A, φ a = f a := by
 sorry

#check HasBasis.tendsto_right_iff

```

분리 공리(separation property) 외에도,
위상 공간을 거리 공간에 더 가깝게 만드는 또 다른 중요한 가정은 가산성(countability) 조건입니다.
그중 핵심은 제1가산성(first countability)으로,
각 점이 가산 개(countable)의 근방 기저(neighborhood basis)를 갖는다는 뜻입니다.
특히 이 조건이 있으면 집합의 폐포(closure)를 수열(sequence)만으로 이해할 수 있습니다.

```
example [TopologicalSpace X] [FirstCountableTopology X]
 {s : Set X} {a : X} :
 a ∈ closure s ↔ ∃ u : ℕ → X, (∀ n, u n ∈ s) ∧ Tendsto u atTop (𝓝 a) :=
 mem_closure_iff_seq_limit

```

### 11.3.3. 콤팩트성(Compactness)

이제 위상 공간에서 콤팩트성(compactness)이 어떻게 정의되는지 보겠습니다.
평소처럼 이를 이해하는 방식은 여러 가지가 있지만,
Mathlib은 필터(filter) 버전을 택합니다.

먼저 필터의 집적점(cluster point)을 정의해야 합니다.
위상 공간 `X` 위의 필터 `F`가 주어졌을 때,
점 `x : X`가 `F`의 집적점이라는 것은,
일반화된 집합으로 본 `F`가
`x`에 가까운 점들의 일반화된 집합과 공집합이 아닌 교집합을 가진다는 뜻입니다.

그러면 집합 `s`가 콤팩트라는 것은,
`s` 안에 포함된 모든 비공(empty가 아닌) generalized set `F`,
즉 `F ≤ 𝓟 s`를 만족하는 모든 비자명한 필터 `F`가
`s` 안에 집적점을 하나 가진다는 뜻입니다.

```
variable [TopologicalSpace X]

example {F : Filter X} {x : X} : ClusterPt x F ↔ NeBot (𝓝 x ⊓ F) :=
 Iff.rfl

example {s : Set X} :
 IsCompact s ↔ ∀ (F : Filter X) [NeBot F], F ≤ 𝓟 s → ∃ a ∈ s, ClusterPt a F :=
 Iff.rfl

```

예를 들어 `F = map u atTop`라고 합시다.
즉, 수열 `u : ℕ → X`에 의해 “매우 큰 자연수들의 일반화된 집합”을 `X`로 옮긴 것입니다.
그때 `F ≤ 𝓟 s`라는 가정은
충분히 큰 `n`에 대해 `u n`이 `s`에 속한다는 말입니다.
또 `x`가 `map u atTop`의 집적점이라는 것은,
매우 큰 수들의 상(image)이 `x`에 가까운 점들의 집합과 만난다는 뜻입니다.
`𝓝 x`가 가산 기저를 가지는 경우,
이는 `u`가 `x`로 수렴하는 부분수열(subsequence)을 가진다는 말로 해석할 수 있습니다.
따라서 거리 공간에서 보았던 콤팩트성의 모습을 다시 얻게 됩니다.

```
example [FirstCountableTopology X] {s : Set X} {u : ℕ → X} (hs : IsCompact s)
 (hu : ∀ n, u n ∈ s) : ∃ a ∈ s, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 a) :=
 hs.tendsto_subseq hu

```

집적점(cluster point)은 연속 함수 아래에서 잘 행동합니다.

```
variable [TopologicalSpace Y]

example {x : X} {F : Filter X} {G : Filter Y} (H : ClusterPt x F) {f : X → Y}
 (hfx : ContinuousAt f x) (hf : Tendsto f F G) : ClusterPt (f x) G :=
 ClusterPt.map H hfx hf

```

연습문제로,
연속 함수 아래에서 콤팩트 집합의 상(image)이 콤팩트임을 증명해 봅시다.
지금까지 본 것 외에 `Filter.push_pull`, `NeBot.of_map`을 사용해야 합니다.

```
example [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) {s : Set X} (hs : IsCompact s) :
 IsCompact (f '' s) := by
 intro F F_ne F_le
 have map_eq : map f (𝓟 s ⊓ comap f F) = 𝓟 (f '' s) ⊓ F := by sorry
 have Hne : (𝓟 s ⊓ comap f F).NeBot := by sorry
 have Hle : 𝓟 s ⊓ comap f F ≤ 𝓟 s := inf_le_left
 sorry

```

콤팩트성은 열린 덮개(open cover)로도 표현할 수 있습니다.
즉, `s`가 콤팩트라는 것은 `s`를 덮는 임의의 열린 집합족이
유한 부분덮개(finite subcover)를 가진다는 뜻입니다.

```
example {ι : Type*} {s : Set X} (hs : IsCompact s) (U : ι → Set X) (hUo : ∀ i, IsOpen (U i))
 (hsU : s ⊆ ⋃ i, U i) : ∃ t : Finset ι, s ⊆ ⋃ i ∈ t, U i :=
 hs.elim_finite_subcover U hUo hsU

```
