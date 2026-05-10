# 7. 구조체(Structures)

현대 수학(modern mathematics)은 대수적 구조(algebraic structure)를 본질적으로 활용합니다.
대수적 구조는 여러 맥락에서 인스턴스화(instantiated)될 수 있는 패턴(pattern)을 응축해 담습니다.
이 분야는 그러한 구조를 정의하고, 구체적 사례를 구성하는 다양한 방법을 제공합니다.

따라서 Lean 역시 구조를 형식적으로(formally) 정의하고 다루는 대응 수단을 제공합니다.
여러분은 이미 [2장](C02_Basics.html#basics)에서 고리(ring), 격자(lattice) 같은 대수적 구조의 예를 보았습니다.
이 장에서는 그때 등장했던 신비한 대괄호(square bracket) 표기
`[Ring α]`, `[Lattice α]`가 무엇을 뜻하는지 설명합니다.
또한 여러분 스스로 대수적 구조를 정의하고 사용하는 방법도 보여 줍니다.

더 기술적인 세부 내용은 [Theorem Proving in Lean](https://leanprover.github.io/theorem_proving_in_lean/)과,
Anne Baanen의 논문 [Use and abuse of instance parameters in the Lean mathematical library](https://arxiv.org/abs/2202.01629)를 참고할 수 있습니다.

<a id="section-structures"></a>
## 7.1. 구조 정의하기(Defining structures)

가장 넓은 의미에서 *구조체(structure)* 란 어떤 데이터 묶음(collection of data)에 대한 명세(specification)이며,
그 데이터가 만족해야 하는 제약(constraint)을 포함할 수도 있습니다.
구조체의 *인스턴스(instance)* 는 그 제약을 만족하는 구체적인 데이터 묶음입니다.
예를 들어, 점(point)을 세 개의 실수(real number)로 이루어진 튜플(tuple)로 지정할 수 있습니다.

```
@[ext]
structure Point where
 x : ℝ
 y : ℝ
 z : ℝ

```

`@[ext]` 애너테이션(annotation)은 두 구조체 인스턴스의 각 성분(component)이 같으면
그 인스턴스 자체도 같다는 성질, 즉 *외연성(extensionality)* 을 증명하는 데 쓸 수 있는 정리들을
Lean이 자동 생성하도록 지시합니다.

```
#check Point.ext

example (a b : Point) (hx : a.x = b.x) (hy : a.y = b.y) (hz : a.z = b.z) : a = b := by
 ext
 repeat' assumption

```

이제 `Point` 구조체의 구체적 인스턴스들을 정의할 수 있습니다.
Lean은 이를 위한 여러 방법을 제공합니다.

```
def myPoint1 : Point where
 x := 2
 y := -1
 z := 4

def myPoint2 : Point :=
 ⟨2, -1, 4⟩

def myPoint3 :=
 Point.mk 2 (-1) 4

```

첫 번째 예제에서는 구조체의 필드(field)를 이름으로 명시했습니다.
`myPoint3` 정의에 쓰인 `Point.mk` 함수는 `Point` 구조체의 *생성자(constructor)* 라고 부르며,
원소를 만드는 역할을 합니다.
원한다면 `build`처럼 다른 이름을 줄 수도 있습니다.

```
structure Point' where build ::
 x : ℝ
 y : ℝ
 z : ℝ

#check Point'.build 2 (-1) 4

```

다음 두 예제는 구조체 위의 함수를 정의하는 방법을 보여 줍니다.
두 번째 예제는 `Point.mk` 생성자를 드러내 놓고 쓰는 반면,
첫 번째 예제는 더 간결하게 익명 생성자(anonymous constructor)를 사용합니다.
Lean은 `add`의 명시된 타입으로부터 적절한 생성자를 추론할 수 있습니다.
보통 `Point` 같은 구조체와 관련된 정의와 정리는 같은 이름의 네임스페이스(namespace)에 두는 것이 관례입니다.
아래 예제에서는 `Point` 네임스페이스를 열었기 때문에,
`add`의 전체 이름은 `Point.add`입니다.
네임스페이스가 열려 있지 않다면 전체 이름을 써야 합니다.
하지만 익명 투영 표기(anonymous projection notation)를 사용하면
`Point.add a b` 대신 `a.add b`라고 쓸 수 있어 편리합니다.
Lean은 `a`의 타입이 `Point`라는 사실을 이용해 전자를 후자로 해석합니다.

```
namespace Point

def add (a b : Point) : Point :=
 ⟨a.x + b.x, a.y + b.y, a.z + b.z⟩

def add' (a b : Point) : Point where
 x := a.x + b.x
 y := a.y + b.y
 z := a.z + b.z

#check add myPoint1 myPoint2
#check myPoint1.add myPoint2

end Point

#check Point.add myPoint1 myPoint2
#check myPoint1.add myPoint2

```

이후에도 관련 네임스페이스 안에 정의를 계속 두겠지만,
인용하는 코드 조각에서는 네임스페이스 명령 자체는 생략하겠습니다.
덧셈 함수의 성질을 증명하려면,
`rw`로 정의를 펼치고 `ext`로 구조체 원소 사이의 등식을 성분별 등식으로 환원할 수 있습니다.
아래에서는 정리 이름을 `Point.add_comm`로 유지하기 위해 `protected` 키워드를 사용합니다.
네임스페이스가 열려 있어도 일반 정리 `add_comm`와의 모호성을 피할 수 있어 유용합니다.

```
protected theorem add_comm (a b : Point) : add a b = add b a := by
 rw [add, add]
 ext <;> dsimp
 repeat' apply add_comm

example (a b : Point) : add a b = add b a := by simp [add, add_comm]

```

Lean은 내부적으로 정의를 전개(unfold)하고 투영(projection)을 단순화(simplify)할 수 있으므로,
우리가 원하는 등식이 정의상(definitionally) 바로 성립하는 경우도 있습니다.

```
theorem add_x (a b : Point) : (a.add b).x = a.x + b.x :=
 rfl

```

[5.2절](C05_Elementary_Number_Theory.html#section-induction-and-recursion)에서 재귀 함수(recursive function)를 정의했듯이,
구조체 위의 함수도 패턴 매칭(pattern matching)으로 정의할 수 있습니다.
아래 `addAlt`와 `addAlt'`는 본질적으로 같은 정의이며,
차이는 두 번째에서 익명 생성자 표기를 쓴다는 점뿐입니다.
이 방식이 때로는 편리하지만,
구조적 η-축약(structural eta-reduction) 덕분에 정의상 동치라고 해도
후속 증명에서는 오히려 불편할 수 있습니다.
특히 `rw [addAlt]`를 쓰면 목표창(goal view)에 `match` 문이 남아 더 복잡해집니다.

```
def addAlt : Point → Point → Point
 | Point.mk x₁ y₁ z₁, Point.mk x₂ y₂ z₂ => ⟨x₁ + x₂, y₁ + y₂, z₁ + z₂⟩

def addAlt' : Point → Point → Point
 | ⟨x₁, y₁, z₁⟩, ⟨x₂, y₂, z₂⟩ => ⟨x₁ + x₂, y₁ + y₂, z₁ + z₂⟩

theorem addAlt_x (a b : Point) : (a.addAlt b).x = a.x + b.x := by
 rfl

theorem addAlt_comm (a b : Point) : addAlt a b = addAlt b a := by
 rw [addAlt, addAlt]
 -- 같은 증명이 여전히 작동하지만, 여기의 목표창은 더 읽기 어렵다.
 ext <;> dsimp
 repeat' apply add_comm

```

수학적 구성(mathematical construction)은 종종 묶여 있는 정보를 해체하고,
다른 방식으로 다시 조립하는 일을 포함합니다.
Lean과 Mathlib이 이를 효율적으로 수행하는 다양한 방식을 제공하는 것도 자연스럽습니다.
연습문제로 `Point.add`가 결합적(associative)임을 증명해 보세요.
그다음 점(point)에 대한 스칼라 곱(scalar multiplication)을 정의하고,
그것이 덧셈에 대해 분배(distribute)됨을 보여 보세요.

```
protected theorem add_assoc (a b c : Point) : (a.add b).add c = a.add (b.add c) := by
 sorry

def smul (r : ℝ) (a : Point) : Point :=
 sorry

theorem smul_distrib (r : ℝ) (a b : Point) :
 (smul r a).add (smul r b) = smul r (a.add b) := by
 sorry

```

구조체를 사용하는 것은 대수적 추상화(algebraic abstraction)로 가는 첫걸음일 뿐입니다.
아직 `Point.add`를 일반적인 `+` 기호와 연결하는 방법도 없고,
`Point.add_comm`, `Point.add_assoc`를 일반 정리 `add_comm`, `add_assoc`와 연결하는 방법도 없습니다.
이 일들은 구조체 사용의 *대수적(algebraic)* 측면에 속하며,
다음 절에서 그 방법을 설명합니다.
지금은 구조체를 단순히 객체와 정보를 한데 묶는 방식이라고 생각하면 됩니다.

구조체는 데이터 타입(data type)뿐 아니라 데이터가 만족해야 하는 제약도 함께 명시할 수 있다는 점이 특히 유용합니다.
Lean에서는 이런 제약을 `Prop` 타입의 필드로 표현합니다.
예를 들어 *표준 2-단체(standard 2-simplex)* 는
점 
\((x, y, z)\) 가운데 \(x ≥ 0\), \(y ≥ 0\), \(z ≥ 0\),
그리고 \(x + y + z = 1\)을 만족하는 점들의 집합으로 정의됩니다.
이 개념이 익숙하지 않다면 그림을 그려 보고,
이 집합이 꼭짓점(vertices)
\((1, 0, 0)\), \((0, 1, 0)\), \((0, 0, 1)\)을 갖는
3차원 공간(three-space)의 정삼각형(equilateral triangle)과 그 내부(interior)에 해당함을 확인해 보세요.
Lean에서는 이를 다음과 같이 표현할 수 있습니다.

```
structure StandardTwoSimplex where
 x : ℝ
 y : ℝ
 z : ℝ
 x_nonneg : 0 ≤ x
 y_nonneg : 0 ≤ y
 z_nonneg : 0 ≤ z
 sum_eq : x + y + z = 1

```

마지막 네 필드가 `x`, `y`, `z`, 즉 앞의 세 필드를 참조한다는 점에 주목하세요.
이제 `x`와 `y`를 맞바꾸는 2-단체 위의 자기 사상(self-map)을 정의할 수 있습니다.

```
def swapXy (a : StandardTwoSimplex) : StandardTwoSimplex
 where
 x := a.y
 y := a.x
 z := a.z
 x_nonneg := a.y_nonneg
 y_nonneg := a.x_nonneg
 z_nonneg := a.z_nonneg
 sum_eq := by rw [add_comm a.y a.x, a.sum_eq]

```

더 흥미롭게는, 단체(simplex) 위의 두 점의 중점(midpoint)을 계산할 수도 있습니다.
이 파일의 앞부분에 `noncomputable section`을 둔 이유는
실수에서의 나눗셈(division)을 사용하기 위해서입니다.

```
noncomputable section

def midpoint (a b : StandardTwoSimplex) : StandardTwoSimplex
 where
 x := (a.x + b.x) / 2
 y := (a.y + b.y) / 2
 z := (a.z + b.z) / 2
 x_nonneg := div_nonneg (add_nonneg a.x_nonneg b.x_nonneg) (by norm_num)
 y_nonneg := div_nonneg (add_nonneg a.y_nonneg b.y_nonneg) (by norm_num)
 z_nonneg := div_nonneg (add_nonneg a.z_nonneg b.z_nonneg) (by norm_num)
 sum_eq := by field_simp; linarith [a.sum_eq, b.sum_eq]

```

여기서는 `x_nonneg`, `y_nonneg`, `z_nonneg`는 간결한 증명항(proof term)으로 처리했고,
`sum_eq`는 `by`를 써서 전술 모드(tactic mode)로 증명했습니다.

\(0 \le \lambda \le 1\)을 만족하는 매개변수(parameter) \(\lambda\)가 주어지면,
표준 2-단체의 두 점 `a`, `b`의 가중 평균(weighted average)
\(\lambda a + (1 - \lambda) b\)를 취할 수 있습니다.
위의 `midpoint` 함수와 비슷하게 이 함수를 정의해 보세요.

```
def weightedAverage (lambda : Real) (lambda_nonneg : 0 ≤ lambda) (lambda_le : lambda ≤ 1)
 (a b : StandardTwoSimplex) : StandardTwoSimplex :=
 sorry

```

구조체는 매개변수에 의존할 수도 있습니다.
예를 들어 표준 2-단체를 모든 `n`에 대한 표준 \(n\)-단체(standard \(n\)-simplex)로 일반화할 수 있습니다.
현재 단계에서는 `Fin n` 타입에 대해 많이 알 필요는 없습니다.
단지 이 타입이 원소를 `n`개 가지며,
Lean이 그 위에서 합(sum)을 계산할 수 있다는 것만 알면 충분합니다.

```
open BigOperators

structure StandardSimplex (n : ℕ) where
 V : Fin n → ℝ
 NonNeg : ∀ i : Fin n, 0 ≤ V i
 sum_eq_one : (∑ i, V i) = 1

namespace StandardSimplex

def midpoint (n : ℕ) (a b : StandardSimplex n) : StandardSimplex n
 where
 V i := (a.V i + b.V i) / 2
 NonNeg := by
 intro i
 apply div_nonneg
 · linarith [a.NonNeg i, b.NonNeg i]
 norm_num
 sum_eq_one := by
 simp [div_eq_mul_inv, ← Finset.sum_mul, Finset.sum_add_distrib,
 a.sum_eq_one, b.sum_eq_one]
 field_simp

end StandardSimplex

```

연습문제로 표준 \(n\)-단체의 두 점에 대한 가중 평균도 정의해 보세요.
관련 합을 다룰 때는 `Finset.sum_add_distrib`와 `Finset.mul_sum`을 사용할 수 있습니다.

우리는 구조체가 데이터와 성질(property)을 함께 묶는 데 쓰인다는 것을 보았습니다.
흥미롭게도 구조체는 데이터 없이 성질만 묶는 데에도 사용할 수 있습니다.
예를 들어 다음 구조체 `IsLinear`는 선형성(linearity)의 두 성분을 하나로 묶습니다.

```
structure IsLinear (f : ℝ → ℝ) where
 is_additive : ∀ x y, f (x + y) = f x + f y
 preserves_mul : ∀ x c, f (c * x) = c * f x

section
variable (f : ℝ → ℝ) (linf : IsLinear f)

#check linf.is_additive
#check linf.preserves_mul

end

```

구조체만이 데이터를 묶는 유일한 방법은 아니라는 점도 강조할 만합니다.
예를 들어 `Point` 데이터 구조는 일반적인 타입 곱(type product)으로 정의할 수 있고,
`IsLinear`는 단순한 논리곱(`and`)으로 정의할 수 있습니다.

```
def Point'' :=
 ℝ × ℝ × ℝ

def IsLinear' (f : ℝ → ℝ) :=
 (∀ x y, f (x + y) = f x + f y) ∧ ∀ x c, f (c * x) = c * f x

```

이러한 일반 타입 구성(generic type construction)은
성분들 사이에 의존성이 있는 구조체 대신에도 사용할 수 있습니다.
예를 들어 *부분형(subtype)* 구성은 데이터 한 조각과 그 성질을 결합합니다.
아래 예제의 `PReal`은 양의 실수(positive real number)의 타입이라고 생각하면 됩니다.
`x : PReal`는 두 성분을 갖습니다.
값(value)과, 그 값이 양수라는 성질입니다.
각 성분은 `x.val`과 `x.property`로 접근할 수 있으며,
후자는 `0 < x.val`이라는 사실을 표현합니다.

```
def PReal :=
 { y : ℝ // 0 < y }

section
variable (x : PReal)

#check x.val
#check x.property
#check x.1
#check x.2

end

```

우리는 표준 2-단체뿐 아니라 임의의 `n`에 대한 표준 \(n\)-단체도 부분형으로 정의할 수 있었습니다.

```
def StandardTwoSimplex' :=
 { p : ℝ × ℝ × ℝ // 0 ≤ p.1 ∧ 0 ≤ p.2.1 ∧ 0 ≤ p.2.2 ∧ p.1 + p.2.1 + p.2.2 = 1 }

def StandardSimplex' (n : ℕ) :=
 { v : Fin n → ℝ // (∀ i : Fin n, 0 ≤ v i) ∧ (∑ i, v i) = 1 }

```

마찬가지로 *시그마 타입(Sigma type)* 은 순서쌍(ordered pair)의 일반화로,
두 번째 성분의 타입이 첫 번째 성분에 의존할 수 있습니다.

```
def StdSimplex := Σ n : ℕ, StandardSimplex n

section
variable (s : StdSimplex)

#check s.fst
#check s.snd

#check s.1
#check s.2

end

```

`StdSimplex`의 원소 `s`가 주어지면,
첫 번째 성분 `s.fst`는 자연수(natural number)이고,
두 번째 성분은 그에 대응하는 단체 `StandardSimplex s.fst`의 원소입니다.
시그마 타입과 부분형의 차이는
시그마 타입의 두 번째 성분은 명제(proposition)가 아니라 데이터라는 점입니다.

하지만 곱(product), 부분형(subtype), 시그마 타입을 구조체 대신 사용할 수 있다고 해도,
구조체를 사용하는 데에는 여러 장점이 있습니다.
구조체를 정의하면 내부 표현(representation)을 추상화하고,
성분 접근 함수(accessor)에 사용자 지정 이름(custom name)을 줄 수 있습니다.
이 덕분에 증명이 더 견고(robust)해집니다.
구조체의 인터페이스(interface)에만 의존하는 증명은,
정의 자체를 바꾸더라도 옛 접근자(accessor)를 새 정의로 다시 구현해 주기만 하면
대체로 계속 작동합니다.
또 곧 보겠지만 Lean은 구조체들을 풍부하고 상호 연결된 계층(hierarchy)으로 엮고,
그 상호작용을 관리하는 데 필요한 지원을 제공합니다.

## 7.2. 대수적 구조(Algebraic Structures)

*대수적 구조(algebraic structure)* 라는 말이 무엇을 뜻하는지 분명히 하기 위해,
몇 가지 예를 살펴보면 도움이 됩니다.

1. *부분 순서 집합(partially ordered set)* 은 집합 \(P\)와 그 위의 이항 관계(binary relation) \(\le\)로 이루어지며,
   이 관계는 추이적(transitive)이고 반사적(reflexive)입니다.

2. *군(group)* 은 집합 \(G\)와 결합적(associative)인 이항 연산(binary operation),
   항등원(identity element) \(1\),
   그리고 각 \(g \in G\)에 대해 역원(inverse)을 돌려주는 함수 \(g \mapsto g^{-1}\)로 이루어집니다.
   군의 연산이 가환적(commutative)이면 *아벨 군(abelian group)* 또는 가환 군이라고 합니다.

3. *격자(lattice)* 는 만남(meet)과 이음(join)을 갖는 부분 순서 집합입니다.

4. *환(ring)* 은 덧셈 기호로 쓰는 아벨 군
   \((R, +, 0, x \mapsto -x)\)과,
   결합적인 곱셈 \(\cdot\), 항등원 \(1\),
   그리고 곱셈이 덧셈에 대해 분배됨을 말하는 공리로 이루어집니다.
   곱셈이 가환적이면 *가환환(commutative ring)* 입니다.

5. *순서환(ordered ring)* \((R, +, 0, -, \cdot, 1, \le)\)은 환에 더해 부분 순서(partial order)를 갖고,
   \(a \le b\)이면 모든 \(c\)에 대해 \(a + c \le b + c\)가 성립하며,
   \(0 \le a\), \(0 \le b\)이면 \(0 \le ab\)가 성립하는 구조입니다.

6. *거리 공간(metric space)* 은 집합 \(X\)와 함수
   \(d : X \times X \to \mathbb{R}\)로 이루어지며,
   다음을 만족합니다.

	* 모든 \(x, y \in X\)에 대해 \(d(x, y) \ge 0\).
	
	* \(d(x, y) = 0\)은 \(x = y\)와 동치.
	
	* 모든 \(x, y\)에 대해 \(d(x, y) = d(y, x)\).
	
	* 모든 \(x, y, z\)에 대해 \(d(x, z) \le d(x, y) + d(y, z)\).

7. *위상 공간(topological space)* 은 집합 \(X\)와,
   \(X\)의 부분집합들 가운데 *열린집합(open subset)* 들의 모임 \(\mathcal T\)로 이루어지며,
   다음을 만족합니다.

	* 공집합과 \(X\)는 열린집합이다.
	
	* 두 열린집합의 교집합은 열린집합이다.
	
	* 임의 합집합(arbitrary union)은 열린집합이다.

이 모든 예에서 구조의 원소들은 어떤 집합에 속하는데,
이를 *기저 집합(carrier set)* 이라고 합니다.
때로는 이 집합이 구조 전체를 대신하기도 합니다.
예를 들어 “\(G\)를 군이라고 하자”라고 한 뒤
“\(g \in G\)라 하자”라고 말할 때,
우리는 \(G\)를 구조와 그 기저 집합 양쪽 의미로 모두 사용하고 있습니다.
물론 모든 대수적 구조가 이런 식으로 하나의 기저 집합에만 대응되는 것은 아닙니다.
예를 들어 *이분 그래프(bipartite graph)* 는 두 집합 사이의 관계(relation)를 다루고,
*갈루아 연결(Galois connection)* 역시 두 집합이 필요합니다.
*범주(category)* 또한 흔히 *대상(objects)* 과 *사상(morphisms)* 이라 불리는 두 종류의 집합을 포함합니다.

이 예들은 증명 보조기(proof assistant)가 대수적 추론(algebraic reasoning)을 지원하기 위해 해야 할 일을 보여 줍니다.
첫째, 구체적 구조 인스턴스(concrete instance)를 인식해야 합니다.
예를 들어 수 체계(number system) \(\mathbb{Z}\), \(\mathbb{Q}\), \(\mathbb{R}\)은 모두 순서환입니다.
따라서 순서환에 대한 일반 정리(generic theorem)를 이들 각각에 적용할 수 있어야 합니다.
또 하나의 구체적 집합이 둘 이상의 방식으로 하나의 구조를 이룰 수도 있습니다.
예를 들어 실수 \(\mathbb{R}\)에는 보통의 위상(usual topology) 외에도,
모든 집합이 열린집합인 *이산 위상(discrete topology)* 을 줄 수 있습니다.

둘째, 증명 보조기는 구조에 대한 일반 기호(generic notation)를 지원해야 합니다.
Lean에서는 `*` 표기를 모든 일반적인 수 체계뿐 아니라
일반 군과 일반 환의 곱셈에도 사용합니다.
`f x * y` 같은 식을 쓰면,
Lean은 `f`, `x`, `y`의 타입 정보를 보고 어떤 곱셈을 뜻하는지 결정해야 합니다.

셋째, 구조들이 서로 다른 방식으로 다른 구조를 상속(inherit)할 수 있다는 점을 처리해야 합니다.
어떤 구조는 다른 구조에 공리(axiom)를 더해 확장됩니다.
가환환은 여전히 환이므로,
환에서 의미 있는 정의는 가환환에서도 의미 있고,
환에서 성립하는 정리는 가환환에서도 성립합니다.
또 어떤 구조는 데이터를 더해 확장됩니다.
예를 들어 임의의 환의 덧셈 부분은 가법군(additive group)입니다.
환 구조는 여기에 곱셈, 항등원, 그리고 그것들을 지배하는 공리를 더합니다.
또 한 구조를 다른 구조로부터 정의할 수 있는 경우도 있습니다.
모든 거리 공간은 이에 딸린 *거리 위상(metric space topology)* 을 갖고,
선형 순서(linear ordering)로부터도 다양한 위상을 정의할 수 있습니다.

마지막으로,
수학에서는 함수와 연산을 사용해 구조 자체를 정의할 수 있다는 점도 중요합니다.
군의 곱(product)과 거듭제곱(power)은 다시 군입니다.
모든 `n`에 대해 `n`을 법(modulus)으로 하는 정수는 환을 이루고,
모든 `k > 0`에 대해 그 환 계수를 갖는 다항식(polynomial)의 `k × k` 행렬 역시 환이 됩니다.
즉 우리는 구조의 원소뿐 아니라 구조 자체를 대상으로도 계산(calculate)할 수 있습니다.
이 때문에 대수적 구조는 수학에서 이중적 삶(dual lives)을 삽니다.
객체의 모음을 담는 그릇(container)이기도 하고,
그 자체로 하나의 객체(object)이기도 합니다.
증명 보조기는 이러한 이중 역할을 수용해야 합니다.

어떤 타입에 대수적 구조가 주어졌을 때,
증명 보조기는 그 구조를 인식하고 관련 정의, 정리, 표기를 찾아야 합니다.
이 모든 것은 많은 일을 요구하며,
실제로 그렇습니다.
하지만 Lean은 소수의 근본적인 기제(fundamental mechanism)들로 이를 수행합니다.
이 절의 목표는 그 기제들을 설명하고,
여러분이 직접 사용할 수 있게 하는 것입니다.

첫 번째 재료는 거의 너무 당연해서 언급조차 필요 없어 보일 수 있습니다.
형식적으로 말하면 대수적 구조는 [7.1절](#section-structures)의 의미 그대로의 구조체입니다.
대수적 구조는 어떤 공리적 가정(axiomatic hypothesis)을 만족하는 데이터 묶음(bundle of data)의 명세이며,
이는 정확히 `structure` 명령이 다루도록 설계된 대상입니다.
정말 완벽한 결합이라고 할 수 있습니다.

데이터 타입 `α`가 주어졌을 때,
그 위의 군 구조(group structure)를 다음처럼 정의할 수 있습니다.

```
structure Group₁ (α : Type*) where
 mul : α → α → α
 one : α
 inv : α → α
 mul_assoc : ∀ x y z : α, mul (mul x y) z = mul x (mul y z)
 mul_one : ∀ x : α, mul x one = x
 one_mul : ∀ x : α, mul one x = x
 inv_mul_cancel : ∀ x : α, mul (inv x) x = one

```

여기서 타입 `α`는 `Group₁` 정의의 *매개변수(parameter)* 라는 점에 주목하세요.
따라서 `struc : Group₁ α`라는 객체는
`α` 위의 군 구조라고 생각해야 합니다.
[2.2절](C02_Basics.html#proving-identities-in-algebraic-structures)에서 보았듯이,
`inv_mul_cancel`의 반대쪽 버전인 `mul_inv_cancel`은 다른 군 공리들로부터 따라오므로
정의에 넣을 필요가 없습니다.

이 군 정의는 Mathlib의 `Group` 정의와 비슷하며,
우리 버전과 구분하기 위해 이름을 `Group₁`로 붙였습니다.
`#check Group`을 입력하고 정의로 이동해 보면,
Mathlib의 `Group`은 다른 구조를 확장(extend)하도록 정의되어 있습니다.
그 방법은 나중에 설명하겠습니다.
`#print Group`을 해 보면 Mathlib 버전에 여러 추가 필드(extra field)가 있다는 것도 볼 수 있습니다.
이유는 뒤에서 설명하겠지만,
핵심 데이터(core data)로부터 정의될 수 있는 객체나 함수를
추가 필드로 중복 저장(redundant information)하는 것이 유용할 때가 있습니다.
지금은 그것을 신경 쓰지 않아도 됩니다.
우리의 단순화된 `Group₁`이 본질적으로(Mathlib morally) 동일한 군 개념을 담고 있다고 생각하면 충분합니다.

타입과 구조를 한데 묶는 것도 때로 유용합니다.
Mathlib에는 `Grp` 구조가 있으며,
이는 다음과 같은 구조와 사실상 동등합니다.

```
structure Grp₁ where
 α : Type*
 str : Group₁ α

```

Mathlib 버전은 `Mathlib.Algebra.Category.Grp.Basic`에 있으며,
예제 파일의 import에 이를 추가하면 `#check`로 확인할 수 있습니다.

하지만 아래에서 더 분명해지겠지만,
타입 `α`와 구조 `Group α`를 분리해 두는 편이 더 자주 유용합니다.
이 둘을 함께 *부분적으로 번들된 구조(partially bundled structure)* 라고 부릅니다.
구성 요소 중 대부분을 하나의 구조 안에 넣되,
전부를 넣지는 않는 표현 방식이기 때문입니다.
Mathlib에서는 군의 기저 타입(carrier type)으로 쓰이는 타입에 대해
`G` 같은 대문자 로마자(capital roman letter)를 쓰는 것이 흔합니다.

이제 군, 즉 `Group₁` 타입의 원소를 하나 만들어 봅시다.
임의의 두 타입 `α`, `β`에 대해,
Mathlib은 `α`와 `β` 사이의 *동치(equivalence)* 의 타입 `Equiv α β`를 정의합니다.
그리고 이 타입에 대한 보기 좋은 표기 `α ≃ β`도 제공합니다.
`f : α ≃ β`는 `α`와 `β` 사이의 전단사(bijection)이며,
다음 네 성분으로 표현됩니다.
`α → β` 함수 `f.toFun`,
그 역함수(inverse function) `β → α`인 `f.invFun`,
그리고 이 두 함수가 실제로 서로 역함수임을 말하는 두 성질입니다.

```
variable (α β γ : Type*)
variable (f : α ≃ β) (g : β ≃ γ)

#check Equiv α β
#check (f.toFun : α → β)
#check (f.invFun : β → α)
#check (f.right_inv : ∀ x : β, f (f.invFun x) = x)
#check (f.left_inv : ∀ x : α, f.invFun (f x) = x)
#check (Equiv.refl α : α ≃ α)
#check (f.symm : β ≃ α)
#check (f.trans g : α ≃ γ)

```

마지막 세 구성의 이름 짓기가 꽤 재치 있다는 점도 보세요.
항등 함수 `Equiv.refl`, 역연산 `Equiv.symm`, 합성 `Equiv.trans`는
전단사 대응(bijective correspondence)이라는 성질이 동치 관계(equivalence relation)임을 드러내는 명시적 증거라고 볼 수 있습니다.

또 `f.trans g`에서는 정방향 함수(forward function)를 역순으로 합성해야 한다는 점도 유의하세요.
Mathlib은 `Equiv α β`에서 함수 타입 `α → β`로의 *강제 형변환(coercion)* 을 선언해 두었기 때문에,
`.toFun`을 쓰지 않아도 Lean이 알아서 보충합니다.

```
example (x : α) : (f.trans g).toFun x = g.toFun (f.toFun x) :=
 rfl

example (x : α) : (f.trans g) x = g (f x) :=
 rfl

example : (f.trans g : α → γ) = g ∘ f :=
 rfl

```

Mathlib은 또한 자기 자신과의 동치, 즉 순열(permutation)의 타입 `perm α`도 정의합니다.

```
example (α : Type*) : Equiv.Perm α = (α ≃ α) :=
 rfl

```

`Equiv.Perm α`가 동치의 합성(composition) 아래 군을 이룬다는 것은 분명합니다.
우리는 `mul f g`가 `g.trans f`가 되도록 방향을 정하겠습니다.
그 정방향 함수는 `f ∘ g`입니다.
즉, 곱셈은 우리가 평소 생각하는 순열의 합성입니다.
이 군을 다음처럼 정의할 수 있습니다.

```
def permGroup {α : Type*} : Group₁ (Equiv.Perm α)
 where
 mul f g := Equiv.trans g f
 one := Equiv.refl α
 inv := Equiv.symm
 mul_assoc f g h := (Equiv.trans_assoc _ _ _).symm
 one_mul := Equiv.trans_refl
 mul_one := Equiv.refl_trans
 inv_mul_cancel := Equiv.self_trans_symm

```

실제로 Mathlib은 `Algebra.Group.End` 파일에서
`Equiv.Perm α`에 대해 정확히 이 `Group` 구조를 정의합니다.
언제나 그렇듯 `permGroup` 정의에 쓰인 정리 위에 커서를 올리면 그 명제를 볼 수 있고,
원래 파일의 정의로 이동해 구현 세부를 더 살펴볼 수도 있습니다.

보통 수학에서는 표기(notation)를 구조와 독립적으로 생각합니다.
예를 들어 군 \((G₁, \cdot, 1, \cdot^{-1})\),
\((G₂, \circ, e, i(\cdot))\),
\((G₃, +, 0, -)\)를 생각할 수 있습니다.
첫 번째에서는 이항 연산을 \(\cdot\), 항등원을 \(1\), 역함수를 \(x \mapsto x^{-1}\)로 씁니다.
두 번째와 세 번째에서는 각각 다른 표기를 사용합니다.
하지만 Lean에서 군의 개념을 형식화할 때는 표기가 구조와 더 밀접하게 연결됩니다.
Lean에서는 모든 `Group`의 성분 이름이 `mul`, `one`, `inv`이고,
곧 보겠지만 곱셈 표기(multiplicative notation)는 이들을 가리키도록 설정됩니다.
가법 표기(additive notation)를 쓰고 싶다면,
대신 동형적인 구조 `AddGroup`을 사용합니다.
그 성분 이름은 `add`, `zero`, `neg`이고,
관련 표기도 예상하는 그대로입니다.

[7.1절](#section-structures)에서 정의한 `Point` 타입과 그 위의 덧셈 함수를 떠올려 봅시다.
이 정의들은 이 절에 딸린 예제 파일에도 다시 실려 있습니다.
연습문제로,
위에서 정의한 `Group₁`과 비슷하지만 방금 설명한 가법 이름 체계를 쓰는 `AddGroup₁` 구조를 정의해 보세요.
`Point` 데이터 타입에 음수(negation)와 영원소(zero)를 정의하고,
그 위에 `AddGroup₁` 구조를 정의해 보세요.

```
structure AddGroup₁ (α : Type*) where
 (add : α → α → α)
 -- 나머지를 채워라.
@[ext]
structure Point where
 x : ℝ
 y : ℝ
 z : ℝ

namespace Point

def add (a b : Point) : Point :=
 ⟨a.x + b.x, a.y + b.y, a.z + b.z⟩

def neg (a : Point) : Point := sorry

def zero : Point := sorry

def addGroupPoint : AddGroup₁ Point := sorry

end Point

```

이제 조금 진전이 있었습니다.
Lean에서 대수적 구조를 정의하는 법과,
그 구조의 인스턴스를 정의하는 법을 알게 되었습니다.
하지만 구조에 표기를 연결해,
각 인스턴스에서 그 표기를 사용할 수 있기를 원합니다.
또 구조에 대한 연산을 정의하고 이를 각 구체적 인스턴스에 적용하고 싶고,
구조에 대한 정리를 증명해 어떤 인스턴스에서도 쓸 수 있기를 원합니다.

실제로 Mathlib은 이미 `Equiv.Perm α`에 대해 일반 군 표기, 정의, 정리를 모두 사용할 수 있게 준비되어 있습니다.

```
variable {α : Type*} (f g : Equiv.Perm α) (n : ℕ)

#check f * g
#check mul_assoc f g g⁻¹

-- 모든 군에 대해 정의되는 군의 거듭제곱
#check g ^ n

example : f * g * g⁻¹ = f := by rw [mul_assoc, mul_inv_cancel, mul_one]

example : f * g * g⁻¹ = f :=
 mul_inv_cancel_right f g

example {α : Type*} (f g : Equiv.Perm α) : g.symm.trans (g.trans f) = f :=
 mul_inv_cancel_right f g

```

반면, 위에서 여러분에게 정의해 보라고 한 `Point`의 가법군 구조에 대해서는
이런 일이 자동으로 일어나지 않습니다.
이제 우리의 과제는 `Equiv.Perm α` 예제들이 자연스럽게 작동하도록 만드는
그 “마법”이 무엇인지 이해하는 것입니다.

핵심 문제는 Lean이
우리가 쓴 표현식(expression) 안에 들어 있는 정보만으로
적절한 표기와 암묵적 군 구조(implicit group structure)를 *찾아낼(find)* 수 있어야 한다는 점입니다.
예를 들어 `x`, `y`가 `ℝ` 타입일 때 `x + y`를 쓰면,
Lean은 `+`를 실수의 덧셈으로 해석해야 합니다.
또 `ℝ`가 가환환의 인스턴스임을 알아차려,
가환환에 대한 모든 정의와 정리를 사용할 수 있어야 합니다.
다른 예로,
연속성(continuity)은 Lean에서 임의의 두 위상 공간(topological space) 사이에 대해 정의됩니다.
`f : ℝ → ℂ`일 때 `Continuous f`를 쓰면,
Lean은 `ℝ`와 `ℂ`에 들어 있는 위상을 찾아야 합니다.

이 “마법”은 세 가지가 결합되어 이루어집니다.

1. *논리(logic).* 임의의 군에서 해석되어야 하는 정의는
   군의 타입과 군 구조를 인자로 받습니다.
   마찬가지로 임의의 군 원소에 대한 정리는
   군의 타입과 군 구조에 대한 전칭 양화(universal quantifier)로 시작합니다.

2. *암묵적 인수(implicit argument).* 타입과 구조에 대한 인수는 보통 암묵적으로 두어,
   우리가 직접 쓰거나 정보창(info window)에서 볼 필요가 없게 합니다.
   Lean이 이를 조용히 보충합니다.

3. *타입 클래스 추론(type class inference).* 또는 *클래스 추론(class inference).* 
   Lean이 나중에 사용할 정보를 등록(register)해 두었다가,
   정의, 정리, 표기의 암묵적 인수를 채울 때 활용하는 단순하지만 강력한 장치입니다.

주석 `(grp : Group G)`는 그 인수를 명시적으로 주어야 한다는 뜻이고,
`{grp : Group G}`는 표현식 안의 맥락 단서(contextual cue)로부터 Lean이 알아내 보라는 뜻이며,
`[grp : Group G]`는 해당 인수를 타입 클래스 추론으로 합성(synthesize)하라는 뜻입니다.
이런 인수는 대개 우리가 이름으로 직접 부를 필요가 없기 때문에,
Lean은 `[Group G]`처럼 이름 없이 쓰는 것도 허용합니다.
이미 보았듯 Lean은 자동으로 `_inst_1` 같은 이름을 붙이곤 합니다.
`variables` 명령에서 익명 대괄호 표기를 쓰면,
해당 변수들이 범위(scope)에 있는 동안 Lean은
`G`를 언급하는 모든 정의나 정리에 `[Group G]` 인수를 자동으로 추가합니다.

그렇다면 Lean이 검색(search)에 사용할 정보는 어떻게 등록할까요?
군 예제로 돌아가 보면, 두 가지 변화만 주면 됩니다.
첫째, 군 구조를 정의할 때 `structure` 대신 `class` 키워드를 사용하여,
그 구조가 클래스 추론의 후보(candidate)임을 알립니다.
둘째, 구체적 인스턴스를 `def`가 아니라 `instance`로 정의하여,
Lean의 데이터베이스에 등록합니다.
클래스 변수 이름과 마찬가지로,
인스턴스 정의의 이름도 일반적으로는 우리가 직접 다룰 필요가 없으므로 생략할 수 있습니다.

```
class Group₂ (α : Type*) where
 mul : α → α → α
 one : α
 inv : α → α
 mul_assoc : ∀ x y z : α, mul (mul x y) z = mul x (mul y z)
 mul_one : ∀ x : α, mul x one = x
 one_mul : ∀ x : α, mul one x = x
 inv_mul_cancel : ∀ x : α, mul (inv x) x = one

instance {α : Type*} : Group₂ (Equiv.Perm α) where
 mul f g := Equiv.trans g f
 one := Equiv.refl α
 inv := Equiv.symm
 mul_assoc f g h := (Equiv.trans_assoc _ _ _).symm
 one_mul := Equiv.trans_refl
 mul_one := Equiv.refl_trans
 inv_mul_cancel := Equiv.self_trans_symm

```

다음은 이를 사용하는 예입니다.

```
#check Group₂.mul

def mySquare {α : Type*} [Group₂ α] (x : α) :=
 Group₂.mul x x

#check mySquare

section
variable {β : Type*} (f g : Equiv.Perm β)

example : Group₂.mul f g = g.trans f :=
 rfl

example : mySquare f = f.trans f :=
 rfl

end

```

`#check` 결과를 보면 `Group₂.mul`은
타입 `α`에 대한 암묵적 인수 `[Group₂ α]`를 가지며,
이는 클래스 추론으로 찾기를 기대하는 부분입니다.
즉 `{α : Type*}`는 군 원소의 타입에 대한 암묵적 인수이고,
`[Group₂ α]`는 `α` 위의 군 구조에 대한 암묵적 인수입니다.
마찬가지로 `Group₂`에 대한 일반적인 제곱 함수 `mySquare`를 정의할 때도,
원소 타입 `{α : Type*}`와 군 구조 `[Group₂ α]`를 모두 암묵적 인수로 둡니다.

첫 번째 예제에서 `Group₂.mul f g`를 쓰면,
`f`, `g`의 타입으로부터 Lean은 `Group₂.mul`의 인수 `α`가
`Equiv.Perm β`여야 함을 압니다.
그러면 Lean은 `Group₂ (Equiv.Perm β)`의 원소를 찾아야 하고,
바로 앞의 `instance` 선언이 정확히 그 방법을 알려 줍니다.
문제 해결입니다.

필요할 때 Lean이 찾아 쓰도록 정보를 등록해 두는 이 단순한 기제는 놀랍도록 유용합니다.
예를 들어 Lean의 기초 이론(foundation)에서는 데이터 타입 `α`가 비어 있을 수도 있습니다.
하지만 여러 응용에서는 어떤 타입이 적어도 한 원소를 가진다는 사실이 유용합니다.
예를 들어 리스트(list)의 첫 원소를 돌려주는 `List.headI`는,
리스트가 비어 있으면 기본값(default value)을 반환할 수 있습니다.
이를 위해 Lean 라이브러리는 기본값 하나만 저장하는 클래스 `Inhabited α`를 정의해 둡니다.
`Point` 타입이 그 인스턴스임을 다음처럼 보일 수 있습니다.

```
instance : Inhabited Point where default := ⟨0, 0, 0⟩

#check (default : Point)

example : ([] : List Point).headI = default :=
 rfl

```

클래스 추론은 일반 표기(generic notation)에도 사용됩니다.
표현식 `x + y`는 `Add.add x y`의 축약인데,
예상했겠지만 `Add α`는 `α` 위의 이항 함수를 저장하는 클래스입니다.
`x + y`를 쓰면 Lean은 등록된 `[Add.add α]` 인스턴스를 찾아 그 함수를 사용합니다.
아래에서는 `Point`에 대한 덧셈 함수를 등록합니다.

```
instance : Add Point where add := Point.add

section
variable (x y : Point)

#check x + y

example : x + y = Point.add x y :=
 rfl

end

```

이와 같은 방식으로 다른 타입의 이항 연산에도 `+` 표기를 부여할 수 있습니다.

하지만 더 나아갈 수도 있습니다.
우리는 `*`가 임의의 군에서 쓸 수 있고,
`+`는 임의의 가법군(additive group)에서 쓸 수 있으며,
둘 다 임의의 환(ring)에서 쓸 수 있다는 것을 보았습니다.
Lean에서 새 환 인스턴스를 정의할 때,
그 환에 대해 `+`와 `*`를 다시 정의할 필요는 없습니다.
Lean은 이들이 모든 환에 대해 정의된다는 사실을 알고 있기 때문입니다.
이 방식을 `Group₂` 클래스의 표기에도 적용할 수 있습니다.

```
instance {α : Type*} [Group₂ α] : Mul α :=
 ⟨Group₂.mul⟩

instance {α : Type*} [Group₂ α] : One α :=
 ⟨Group₂.one⟩

instance {α : Type*} [Group₂ α] : Inv α :=
 ⟨Group₂.inv⟩

section
variable {α : Type*} (f g : Equiv.Perm α)

#check f * 1 * g⁻¹

def foo : f * 1 * g⁻¹ = g.symm.trans ((Equiv.refl α).trans f) :=
 rfl

end

```

이 방법이 작동하는 이유는 Lean이 재귀적 검색(recursive search)을 하기 때문입니다.
우리가 선언한 인스턴스들에 따르면,
Lean은 `Mul (Equiv.Perm α)` 인스턴스를 찾기 위해
`Group₂ (Equiv.Perm α)` 인스턴스를 찾고,
후자는 우리가 이미 제공해 두었습니다.
Lean은 이 두 사실을 연결해 찾아낼 수 있습니다.

하지만 방금 예제는 위험합니다.
Lean 라이브러리에는 이미 `Group (Equiv.Perm α)` 인스턴스가 있고,
모든 군에는 곱셈이 정의되어 있기 때문입니다.
즉 어느 인스턴스를 써야 하는지가 모호해질 수 있습니다.
실제로 Lean은 별도로 우선순위(priority)를 지정하지 않으면 더 최근 선언을 선호합니다.
또 한 구조가 다른 구조의 인스턴스임을 알려 주는 또 다른 방법으로 `extends` 키워드가 있습니다.
Mathlib은 예를 들어 모든 가환환이 환이라는 사실을 이 방식으로 표현합니다.
자세한 내용은 [8장](C08_Hierarchies.html#hierarchies)과
*Theorem Proving in Lean*의 [class inference 관련 절](https://leanprover.github.io/theorem_proving_in_lean4/type_classes.html#managing-type-class-inference)을 참고하세요.

일반적으로 이미 표기가 정의되어 있는 대수적 구조의 인스턴스에 대해
`*`의 값을 새로 지정하는 것은 좋지 않습니다.
Lean의 `Group` 개념을 다시 정의하는 것은 어디까지나 인위적 예시입니다.
다만 이 경우에는 군 표기의 두 해석이 모두
동일하게 `Equiv.trans`, `Equiv.refl`, `Equiv.symm`으로 전개(unfold)됩니다.

비슷하게 다소 인위적인 연습문제로,
`Group₂`에 대응하여 `AddGroup₂` 클래스를 정의해 보세요.
임의의 `AddGroup₂`에 대해 덧셈, 음수, 영원을 위한 표기를
각각 `Add`, `Neg`, `Zero` 클래스로 정의하세요.
그리고 `Point`가 `AddGroup₂`의 인스턴스임을 보여 보세요.
직접 써 보면서 `Point` 원소들에 대해 가법군 표기가 잘 작동하는지도 확인해 보세요.

```
class AddGroup₂ (α : Type*) where
 add : α → α → α
 -- 나머지를 채워라.

```

위에서 이미 `Point`에 대해 `Add`, `Neg`, `Zero` 인스턴스를 선언했더라도 큰 문제는 아닙니다.
다시 말해 표기를 합성하는 두 방식은 결국 같은 답을 내놓아야 합니다.

클래스 추론은 미묘(subtle)하며,
우리가 입력하는 식의 해석을 보이지 않게 통제하는 자동화(automation)를 설정하는 일이므로
주의해서 사용해야 합니다.
하지만 현명하게 쓰면 대수적 추론을 가능하게 하는 강력한 도구입니다.

## 7.3. 가우스 정수 만들기(Building the Gaussian Integers)

이제 Lean의 대수적 계층(algebraic hierarchy)을 활용하는 예로,
중요한 수학적 대상인 *가우스 정수(Gaussian integers)* 를 구성하고
그것이 유클리드 영역(Euclidean domain)임을 보여 보겠습니다.
즉, 지금까지의 용어로 말하면,
가우스 정수를 정의하고 그것이 유클리드 영역 구조의 인스턴스임을 증명하겠습니다.

보통 수학에서는 가우스 정수 \(\Bbb{Z}[i]\)를
복소수(complex number)들의 집합
\(\{ a + bi \mid a, b \in \Bbb{Z} \}\)로 봅니다.
하지만 여기서는 이를 복소수의 부분집합(subset)으로 정의하기보다,
그 자체의 데이터 타입(data type)으로 정의하는 것이 목표입니다.
이를 위해 가우스 정수를 정수의 순서쌍(pair of integers)으로 나타내고,
이를 각각 *실수부(real part)* 와 *허수부(imaginary part)* 로 생각합니다.

```
@[ext]
structure GaussInt where
 re : ℤ
 im : ℤ

```

먼저 가우스 정수가 환(ring) 구조를 가진다는 것을 보이겠습니다.
`0`은 `⟨0, 0⟩`, `1`은 `⟨1, 0⟩`,
덧셈은 성분별(pointwise) 덧셈으로 정의합니다.
곱셈 정의를 생각하려면,
`⟨0, 1⟩`로 표현되는 원소 \(i\)가 \(-1\)의 제곱근(square root)이어야 한다는 점을 떠올리면 됩니다.
즉,

\[\begin{split}(a + bi) (c + di) & = ac + bci + adi + bd i^2 \\
 & = (ac - bd) + (bc + ad)i.\end{split}\]

가 되어야 하므로,
아래 `Mul` 정의가 자연스럽습니다.

```
instance : Zero GaussInt :=
 ⟨⟨0, 0⟩⟩

instance : One GaussInt :=
 ⟨⟨1, 0⟩⟩

instance : Add GaussInt :=
 ⟨fun x y ↦ ⟨x.re + y.re, x.im + y.im⟩⟩

instance : Neg GaussInt :=
 ⟨fun x ↦ ⟨-x.re, -x.im⟩⟩

instance : Mul GaussInt :=
 ⟨fun x y ↦ ⟨x.re * y.re - x.im * y.im, x.re * y.im + x.im * y.re⟩⟩

```

[7.1절](#section-structures)에서 말했듯,
데이터 타입과 관련된 정의는 같은 이름의 네임스페이스(namespace)에 두는 것이 좋습니다.
따라서 이 장에 딸린 Lean 파일에서는 이 정의들을 `GaussInt` 네임스페이스 안에 둡니다.

여기서는 `0`, `1`, `+`, `-`, `*`의 해석을 직접 정의하고 있으며,
이를 `GaussInt.zero`처럼 별도 이름으로 정의한 뒤 표기를 연결하는 방식을 쓰지 않았습니다.
하지만 `simp`, `rw`에 쓰기 위해서 명시적 이름(explicit name)을 갖는 정리로 기록하는 것도 유용합니다.

```
theorem zero_def : (0 : GaussInt) = ⟨0, 0⟩ :=
 rfl

theorem one_def : (1 : GaussInt) = ⟨1, 0⟩ :=
 rfl

theorem add_def (x y : GaussInt) : x + y = ⟨x.re + y.re, x.im + y.im⟩ :=
 rfl

theorem neg_def (x : GaussInt) : -x = ⟨-x.re, -x.im⟩ :=
 rfl

theorem mul_def (x y : GaussInt) :
 x * y = ⟨x.re * y.re - x.im * y.im, x.re * y.im + x.im * y.re⟩ :=
 rfl

```

실수부와 허수부를 계산하는 규칙(rule)에 이름을 붙이고,
이를 단순화기(simplifier)에 등록하는 것도 유용합니다.

```
@[simp]
theorem zero_re : (0 : GaussInt).re = 0 :=
 rfl

@[simp]
theorem zero_im : (0 : GaussInt).im = 0 :=
 rfl

@[simp]
theorem one_re : (1 : GaussInt).re = 1 :=
 rfl

@[simp]
theorem one_im : (1 : GaussInt).im = 0 :=
 rfl

@[simp]
theorem add_re (x y : GaussInt) : (x + y).re = x.re + y.re :=
 rfl

@[simp]
theorem add_im (x y : GaussInt) : (x + y).im = x.im + y.im :=
 rfl

@[simp]
theorem neg_re (x : GaussInt) : (-x).re = -x.re :=
 rfl

@[simp]
theorem neg_im (x : GaussInt) : (-x).im = -x.im :=
 rfl

@[simp]
theorem mul_re (x y : GaussInt) : (x * y).re = x.re * y.re - x.im * y.im :=
 rfl

@[simp]
theorem mul_im (x y : GaussInt) : (x * y).im = x.re * y.im + x.im * y.re :=
 rfl

```

이제 가우스 정수가 가환환 `CommRing`의 인스턴스임을 보이는 일은 놀라울 정도로 쉽습니다.
우리는 구조 개념을 아주 잘 활용하고 있습니다.
각 개별 가우스 정수는 `GaussInt` 구조의 인스턴스이고,
타입 `GaussInt` 자체는 관련 연산들과 함께 `CommRing` 구조의 인스턴스입니다.
`CommRing` 구조는 다시 `Zero`, `One`, `Add`, `Neg`, `Mul` 같은 표기용 구조를 확장합니다.

`instance : CommRing GaussInt := _`를 입력한 뒤,
VS Code의 전구(light bulb)를 눌러 구조 골격(skeleton)을 자동 생성해 보세요.
꽤 많은 항목이 나와서 겁이 날 수 있습니다.
하지만 정의로 이동해 보면 많은 필드에는 기본 정의(default definition)가 있어
Lean이 자동으로 채워 준다는 것을 알 수 있습니다.
아래 정의에는 핵심적인 것만 들어 있습니다.
`nsmul`, `zsmul`은 지금은 무시해도 되며,
다음 장에서 설명합니다.
각 경우마다 관련 항등식은 정의를 펼치고,
`ext`로 실수부·허수부로 환원하고,
`simp`를 적용한 뒤,
필요하다면 정수에서의 환 계산(ring calculation)을 수행해서 증명합니다.
반복 코드를 줄이는 방법도 물론 있지만,
그것이 지금 논의의 주제는 아닙니다.

```
instance instCommRing : CommRing GaussInt where
 zero := 0
 one := 1
 add := (· + ·)
 neg x := -x
 mul := (· * ·)
 nsmul := nsmulRec
 zsmul := zsmulRec
 add_assoc := by
 intros
 ext <;> simp <;> ring
 zero_add := by
 intro
 ext <;> simp
 add_zero := by
 intro
 ext <;> simp
 neg_add_cancel := by
 intro
 ext <;> simp
 add_comm := by
 intros
 ext <;> simp <;> ring
 mul_assoc := by
 intros
 ext <;> simp <;> ring
 one_mul := by
 intro
 ext <;> simp
 mul_one := by
 intro
 ext <;> simp
 left_distrib := by
 intros
 ext <;> simp <;> ring
 right_distrib := by
 intros
 ext <;> simp <;> ring
 mul_comm := by
 intros
 ext <;> simp <;> ring
 zero_mul := by
 intros
 ext <;> simp
 mul_zero := by
 intros
 ext <;> simp

```

Lean 라이브러리는 적어도 서로 다른 두 원소를 가지는 타입을 *자명하지 않은(nontrivial)* 타입이라고 부릅니다.
환 맥락에서는 이는 `0 ≠ 1`과 동치입니다.
일반적인 정리들 중 일부는 이 사실을 필요로 하므로,
지금 미리 증명해 두는 편이 좋습니다.

```
instance : Nontrivial GaussInt := by
 use 0, 1
 rw [Ne, GaussInt.ext_iff]
 simp

```

이제 가우스 정수가 한 가지 중요한 추가 성질을 가진다는 것을 보이겠습니다.
*유클리드 영역(Euclidean domain)* 은
환 \(R\)과 *노름(norm)* 함수 \(N : R \to \mathbb{N}\)로 이루어지며,
다음을 만족합니다.

* 모든 \(a\)와 \(b \ne 0\)에 대해,
  \(a = bq + r\)이 되도록 하는 \(q\), \(r\)가 존재하고,
  또한 \(r = 0\)이거나 \(N(r) < N(b)\)이다.

* 모든 \(a\)와 \(b \ne 0\)에 대해,
  \(N(a) \le N(ab)\)이다.

정수환 \(\Bbb{Z}\)에서 \(N(a) = |a|\)로 두면,
이는 전형적인(archetypal) 유클리드 영역의 예입니다.
이 경우 \(q\)는 정수 나눗셈(integer division)의 몫(quotient),
\(r\)는 나머지(remainder)로 잡을 수 있습니다.
Lean에서는 이 함수들이 다음 성질을 만족하도록 정의되어 있습니다.

```
example (a b : ℤ) : a = b * (a / b) + a % b :=
 Eq.symm (Int.ediv_add_emod a b)

example (a b : ℤ) : b ≠ 0 → 0 ≤ a % b :=
 Int.emod_nonneg a

example (a b : ℤ) : b ≠ 0 → a % b < |b| :=
 Int.emod_lt_abs a

```

일반적인 환에서 원소 \(a\)가 \(1\)을 나누면 *단원(unit)* 이라고 합니다.
또 0이 아닌 원소 \(a\)가
단원이 아닌 두 원소의 곱 \(a = bc\)로 쓸 수 없으면 *기약(irreducible)* 이라고 합니다.
정수에서는 모든 기약 원소가 *소(prime)* 입니다.
즉 \(a\)가 곱 \(bc\)를 나누면 \(b\)나 \(c\) 중 하나를 나눕니다.
하지만 다른 환에서는 이 성질이 실패할 수 있습니다.
예를 들어 \(\Bbb{Z}[\sqrt{-5}]\)에서는

\[6 = 2 \cdot 3 = (1 + \sqrt{-5})(1 - \sqrt{-5}),\]

이고,
\(2\), \(3\), \(1 + \sqrt{-5}\), \(1 - \sqrt{-5}\)는 모두 기약이지만 소는 아닙니다.
예를 들어 `2`는
\((1 + \sqrt{-5})(1 - \sqrt{-5})\)를 나누지만,
각 인수 하나하나는 나누지 못합니다.
특히 이 경우에는 유일 인수분해(unique factorization)가 깨져,
숫자 `6`을 기약 원소들의 곱으로 여러 방식으로 분해할 수 있습니다.

반면 모든 유클리드 영역은 유일 인수분해 영역(unique factorization domain)이고,
따라서 모든 기약 원소가 소가 됩니다.
유클리드 영역의 공리는 모든 0이 아닌 원소를
유한 개의 기약 원소 곱으로 쓸 수 있음을 함의합니다.
또 유클리드 알고리듬(Euclidean algorithm)을 사용해
임의의 두 0이 아닌 원소 `a`, `b`의 최대공약수(greatest common divisor)를 구할 수 있음을 함의합니다.
즉 다른 모든 공약수(common divisor)가 그것을 나누는 그런 원소를 찾을 수 있습니다.
이로부터 기약 원소 분해는 단원의 곱셈을 제외하면 유일하다는 사실이 따라옵니다.

이제 노름을
\(N(a + bi) = (a + bi)(a - bi) = a^2 + b^2\)로 정의하면,
가우스 정수가 유클리드 영역이 됨을 보이겠습니다.
여기서 \(a - bi\)는 \(a + bi\)의 *켤레(conjugate)* 입니다.
임의의 복소수 \(x\), \(y\)에 대해 \(N(xy) = N(x)N(y)\)라는 것은 쉽게 확인할 수 있습니다.

이 노름이 가우스 정수를 유클리드 영역으로 만든다는 것을 보이려면,
첫 번째 성질만이 까다롭습니다.
적절한 `q`, `r`를 찾아
\(a + bi = (c + di) q + r\)로 쓰고 싶다고 합시다.
`a + bi`, `c + di`를 복소수로 보고 나누면,

\[\frac{a + bi}{c + di} = \frac{(a + bi)(c - di)}{(c + di)(c-di)} =
 \frac{ac + bd}{c^2 + d^2} + \frac{bc -ad}{c^2+d^2} i.\]

실수부와 허수부는 정수가 아닐 수도 있지만,
가장 가까운 정수(nearest integer) \(u\), \(v\)로 반올림(round)할 수 있습니다.
그러면 오른쪽을 \((u + vi) + (u' + v'i)\)라고 쓸 수 있고,
여기서 \(u' + v'i\)는 남는 부분입니다.
이때 \(|u'| \le 1/2\), \(|v'| \le 1/2\)이므로,

\[N(u' + v' i) = (u')^2 + (v')^2 \le 1/4 + 1/4 \le 1/2.\]

여기에 `c + di`를 곱하면,

\[a + bi = (c + di) (u + vi) + (c + di) (u' + v'i).\]

따라서 `q = u + vi`, `r = (c + di)(u' + v'i)`로 두면
\(a + bi = (c + di) q + r\)이고,
남은 일은 \(N(r)\)을 제한하는 것입니다.

\[N(r) = N(c + di)N(u' + v'i) \le N(c + di) \cdot 1/2 < N(c + di).\]

방금 한 논증은 가우스 정수를 복소수의 부분집합으로 보아야 합니다.
따라서 Lean에서 이를 형식화하는 한 가지 방법은
가우스 정수를 복소수에 넣고(embed),
정수를 가우스 정수에 넣고,
실수에서 정수로 가는 반올림 함수를 정의하고,
이 수 체계들 사이를 오갈 때 매우 세심하게 처리하는 것입니다.
실제로 Mathlib은 정확히 이 접근을 택합니다.
가우스 정수는 *이차 정수(quadratic integers)* 환의 특별한 경우로 구성됩니다.
관련 파일은 [GaussianInt.lean](https://github.com/leanprover-community/mathlib4/blob/master/Mathlib/NumberTheory/Zsqrtd/GaussianInt.lean)입니다.

여기서는 대신 정수 안에서 머무르는 논증을 수행하겠습니다.
이는 수학 형식화(formalizing mathematics)에서 자주 맞닥뜨리는 선택을 잘 보여 줍니다.
라이브러리에 아직 없는 개념이나 기계를 요구하는 논증을 형식화할 때는,
그 개념과 기계를 새로 형식화하거나,
이미 있는 개념과 기계를 활용하도록 논증을 바꾸는 두 가지 길이 있습니다.
첫 번째 선택은 결과가 다른 맥락에서도 재사용(reuse)될 수 있다면 대체로 좋은 투자입니다.
하지만 실용적(pragmatic) 관점에서는,
때로 더 초등적인 증명(elementary proof)을 찾는 편이 더 효율적입니다.

정수에 대한 보통의 몫-나머지 정리(quotient-remainder theorem)는,
모든 \(a\)와 0이 아닌 \(b\)에 대해
\(a = bq + r\), \(0 \le r < b\)를 만족하는 \(q\), \(r\)가 존재한다고 말합니다.
여기서는 약간 변형된 버전,
즉 \(a = bq' + r'\)이고 \(|r'| \le b/2\)인 \(q'\), \(r'\)가 존재한다는 명제를 사용하겠습니다.
첫 번째 정리의 `r`이 `r ≤ b/2`를 만족하면 `q' = q`, `r' = r`로 두면 되고,
그렇지 않으면 `q' = q + 1`, `r' = r - b`로 둘 수 있습니다.
Heather Macbeth가 더 우아한 접근을 제안해 주었는데,
경우 나누기(definition by cases)를 피합니다.
그 방법은 나누기 전에 `a`에 `b / 2`를 더하고,
나머지에서 다시 `b / 2`를 빼는 것입니다.

```
def div' (a b : ℤ) :=
 (a + b / 2) / b

def mod' (a b : ℤ) :=
 (a + b / 2) % b - b / 2

theorem div'_add_mod' (a b : ℤ) : b * div' a b + mod' a b = a := by
 rw [div', mod']
 linarith [Int.ediv_add_emod (a + b / 2) b]

theorem abs_mod'_le (a b : ℤ) (h : 0 < b) : |mod' a b| ≤ b / 2 := by
 rw [mod', abs_le]
 constructor
 · linarith [Int.emod_nonneg (a + b / 2) h.ne']
 have := Int.emod_lt_of_pos (a + b / 2) h
 have := Int.ediv_add_emod b 2
 have := Int.emod_lt_of_pos b zero_lt_two
 linarith

```

여기서도 오랜 친구 `linarith`가 등장합니다.
또 `mod'`를 `div'`로 표현하는 정리도 필요합니다.

```
theorem mod'_eq (a b : ℤ) : mod' a b = a - b * div' a b := by linarith [div'_add_mod' a b]

```

또 \(x^2 + y^2 = 0\)이 정확히 \(x = 0\)이고 \(y = 0\)일 때와 동치라는 사실도 사용할 것입니다.
연습문제로, 이것이 임의의 순서환(ordered ring)에서 성립함을 증명해 보세요.

```
theorem sq_add_sq_eq_zero {α : Type*} [Ring α] [LinearOrder α] [IsStrictOrderedRing α]
 (x y : α) : x ^ 2 + y ^ 2 = 0 ↔ x = 0 ∧ y = 0 := by
 sorry

```

이 절의 나머지 정의와 정리는 모두 `GaussInt` 네임스페이스 안에 두겠습니다.
먼저 `norm` 함수를 정의하고,
그 성질 몇 가지를 증명해 보세요.
모든 증명은 짧습니다.

```
def norm (x : GaussInt) :=
 x.re ^ 2 + x.im ^ 2

@[simp]
theorem norm_nonneg (x : GaussInt) : 0 ≤ norm x := by
 sorry
theorem norm_eq_zero (x : GaussInt) : norm x = 0 ↔ x = 0 := by
 sorry
theorem norm_pos (x : GaussInt) : 0 < norm x ↔ x ≠ 0 := by
 sorry
theorem norm_mul (x y : GaussInt) : norm (x * y) = norm x * norm y := by
 sorry

```

다음으로 켤레(conjugate) 함수를 정의합니다.

```
def conj (x : GaussInt) : GaussInt :=
 ⟨x.re, -x.im⟩

@[simp]
theorem conj_re (x : GaussInt) : (conj x).re = x.re :=
 rfl

@[simp]
theorem conj_im (x : GaussInt) : (conj x).im = -x.im :=
 rfl

theorem norm_conj (x : GaussInt) : norm (conj x) = norm x := by simp [norm]

```

마지막으로 가우스 정수의 나눗셈 `x / y`를 정의합니다.
이는 복소수 몫(complex quotient)을 가장 가까운 가우스 정수로 반올림하는 정의입니다.
이를 위해 맞춤형 `Int.div'`를 사용합니다.
위에서 계산했듯,
`x = a + bi`, `y = c + di`이면
`x / y`의 실수부와 허수부는 각각

\[\frac{ac + bd}{c^2 + d^2} \quad \text{and} \quad \frac{bc -ad}{c^2+d^2},\]

에 가장 가까운 정수입니다.
여기서 분자들은 \((a + bi)(c - di)\)의 실수부와 허수부이고,
분모는 모두 `c + di`의 노름과 같습니다.

```
instance : Div GaussInt :=
 ⟨fun x y ↦ ⟨Int.div' (x * conj y).re (norm y), Int.div' (x * conj y).im (norm y)⟩⟩

```

`x / y`를 정의했으니,
나머지 `x % y`는 `x - (x / y) * y`로 정의합니다.
위와 마찬가지로 정의를 `div_def`, `mod_def` 정리에 기록해 두면
`simp`, `rw`에서 유용합니다.

```
instance : Mod GaussInt :=
 ⟨fun x y ↦ x - y * (x / y)⟩

theorem div_def (x y : GaussInt) :
 x / y = ⟨Int.div' (x * conj y).re (norm y), Int.div' (x * conj y).im (norm y)⟩ :=
 rfl

theorem mod_def (x y : GaussInt) : x % y = x - y * (x / y) :=
 rfl

```

이 정의들로부터 모든 `x`, `y`에 대해 `x = y * (x / y) + x % y`가 바로 나오므로,
남은 일은 `y ≠ 0`일 때 `x % y`의 노름이 `y`의 노름보다 작다는 것을 보이는 것입니다.

우리는 방금 `x / y`의 실수부와 허수부를 각각
`div' (x * conj y).re (norm y)`와
`div' (x * conj y).im (norm y)`로 정의했습니다.
계산해 보면,

> 
> `(x % y) * conj y = (x - x / y * y) * conj y = x * conj y - x / y * (y * conj y)`
> 
> 

입니다.
오른쪽의 실수부와 허수부는 정확히
`mod' (x * conj y).re (norm y)`와
`mod' (x * conj y).im (norm y)`입니다.
`div'`, `mod'`의 성질에 의해,
이들은 `norm y / 2` 이하임이 보장됩니다.
따라서

> 
> `norm ((x % y) * conj y) ≤ (norm y / 2)^2 + (norm y / 2)^2 ≤ (norm y / 2) * norm y`.
> 
> 

반면,

> 
> `norm ((x % y) * conj y) = norm (x % y) * norm (conj y) = norm (x % y) * norm y`.
> 
> 

이를 `norm y`로 나누면
`norm (x % y) ≤ (norm y) / 2 < norm y`를 얻어 원하는 바가 됩니다.

다음 증명은 이 다소 복잡한 계산을 그대로 수행합니다.
세부를 따라가 보면서,
더 깔끔한 논증이 가능한지도 생각해 보세요.

```
theorem norm_mod_lt (x : GaussInt) {y : GaussInt} (hy : y ≠ 0) :
 (x % y).norm < y.norm := by
 have norm_y_pos : 0 < norm y := by rwa [norm_pos]
 have H1 : x % y * conj y = ⟨Int.mod' (x * conj y).re (norm y), Int.mod' (x * conj y).im (norm y)⟩
 · ext <;> simp [Int.mod'_eq, mod_def, div_def, norm] <;> ring
 have H2 : norm (x % y) * norm y ≤ norm y / 2 * norm y
 · calc
 norm (x % y) * norm y = norm (x % y * conj y) := by simp only [norm_mul, norm_conj]
 _ = |Int.mod' (x.re * y.re + x.im * y.im) (norm y)| ^ 2
 + |Int.mod' (-(x.re * y.im) + x.im * y.re) (norm y)| ^ 2 := by simp [H1, norm, sq_abs]
 _ ≤ (y.norm / 2) ^ 2 + (y.norm / 2) ^ 2 := by gcongr <;> apply Int.abs_mod'_le _ _ norm_y_pos
 _ = norm y / 2 * (norm y / 2 * 2) := by ring
 _ ≤ norm y / 2 * norm y := by gcongr; apply Int.ediv_mul_le; norm_num
 calc norm (x % y) ≤ norm y / 2 := le_of_mul_le_mul_right H2 norm_y_pos
 _ < norm y := by
 apply Int.ediv_lt_of_lt_mul
 · norm_num
 · linarith

```

이제 거의 다 왔습니다.
`norm` 함수는 가우스 정수를 0 이상인 정수(nonnegative integer)로 보냅니다.
우리가 필요한 것은 가우스 정수를 자연수(natural number)로 보내는 함수이고,
이를 위해 `norm`에 정수를 자연수로 보내는 `Int.natAbs`를 합성합니다.
다음 두 보조정리 중 첫 번째는
노름을 자연수로 갔다가 다시 정수로 올려도 값이 바뀌지 않음을 말하고,
두 번째는 노름이 감소한다는 사실을 자연수 버전으로 다시 표현합니다.

```
theorem coe_natAbs_norm (x : GaussInt) : (x.norm.natAbs : ℤ) = x.norm :=
 Int.natAbs_of_nonneg (norm_nonneg _)

theorem natAbs_norm_mod_lt (x y : GaussInt) (hy : y ≠ 0) :
 (x % y).norm.natAbs < y.norm.natAbs := by
 apply Int.ofNat_lt.1
 simp only [Int.natCast_natAbs, abs_of_nonneg, norm_nonneg]
 exact norm_mod_lt x hy

```

또 유클리드 영역의 노름 함수가 만족해야 하는 두 번째 핵심 성질도 보여야 합니다.

```
theorem not_norm_mul_left_lt_norm (x : GaussInt) {y : GaussInt} (hy : y ≠ 0) :
 ¬(norm (x * y)).natAbs < (norm x).natAbs := by
 apply not_lt_of_ge
 rw [norm_mul, Int.natAbs_mul]
 apply le_mul_of_one_le_right (Nat.zero_le _)
 apply Int.ofNat_le.1
 rw [coe_natAbs_norm]
 exact Int.add_one_le_of_lt ((norm_pos _).mpr hy)

```

이제 모든 것을 합쳐 가우스 정수가 유클리드 영역의 인스턴스임을 보일 수 있습니다.
우리는 앞서 정의한 몫과 나머지 함수를 사용합니다.
Mathlib의 유클리드 영역 정의는 위에서 제시한 것보다 더 일반적이며,
나머지가 어떤 잘기초 측도(well-founded measure)에 대해 감소함을 보일 수 있게 합니다.
자연수 값을 갖는 노름 함수를 비교하는 것은 그 특수한 경우이고,
이 경우 필요한 성질이 바로
`natAbs_norm_mod_lt`와 `not_norm_mul_left_lt_norm`입니다.

```
instance : EuclideanDomain GaussInt :=
 { GaussInt.instCommRing with
 quotient := (· / ·)
 remainder := (· % ·)
 quotient_mul_add_remainder_eq :=
 fun x y ↦ by rw [mod_def, add_comm] ; ring
 quotient_zero := fun x ↦ by
 simp [div_def, norm, Int.div']
 rfl
 r := (measure (Int.natAbs ∘ norm)).1
 r_wellFounded := (measure (Int.natAbs ∘ norm)).2
 remainder_lt := natAbs_norm_mod_lt
 mul_left_not_lt := not_norm_mul_left_lt_norm }

```

즉각적인 결론 하나는,
가우스 정수에서는 소(prime)와 기약(irreducible)의 개념이 일치한다는 것입니다.

```
example (x : GaussInt) : Irreducible x ↔ Prime x :=
 irreducible_iff_prime

```
