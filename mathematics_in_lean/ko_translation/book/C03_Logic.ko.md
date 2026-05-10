# 3. 논리(Logic)

지난 장에서는 등식(equation), 부등식(inequality),
그리고 “`x`가 `y`를 나눈다” 같은 기본적인 수학 명제(mathematical statement)를 다루었습니다.
복잡한 수학 명제는 이런 단순한 명제들을
“그리고(and)”, “또는(or)”, “아니다(not)”, “만약 … 이면(if … then)”,
“모든(every)”, “어떤(some)” 같은 논리 용어(logical term)로 결합해 만듭니다.
이 장에서는 이렇게 구성된 명제를 다루는 방법을 설명합니다.

## 3.1. 함의와 보편 한정자(Implication and the Universal Quantifier)

다음 `#check` 뒤의 명제를 생각해 봅시다.

```
#check ∀ x : ℝ, 0 ≤ x → |x| = x

```

말로 풀면,
“모든 실수(real number) `x`에 대해, `0 ≤ x`이면 `x`의 절댓값(absolute value)은 `x`와 같다”입니다.
더 복잡한 명제도 만들 수 있습니다.

```
#check ∀ x y ε : ℝ, 0 < ε → ε ≤ 1 → |x| < ε → |y| < ε → |x * y| < ε

```

이것은 말로 하면,
“모든 `x`, `y`, `ε`에 대하여,
`0 < ε ≤ 1`이고,
`x`의 절댓값이 `ε`보다 작고,
`y`의 절댓값이 `ε`보다 작으면,
`x * y`의 절댓값도 `ε`보다 작다”입니다.
Lean에서 함의(implication)가 연속해서 나오면,
암묵적 괄호(implicit parenthesis)는 오른쪽으로 묶입니다.
즉 위 식은
“`0 < ε`이면, 또 `ε ≤ 1`이면, 또 `|x| < ε`이면 …”으로 해석됩니다.
결과적으로 모든 가정(assumption)이 함께 결론(conclusion)을 함의한다는 뜻입니다.

이런 명제에서 보편 한정자(universal quantifier)가 객체(object)들 위를 돌고,
함의 화살표가 가정(hypothesis)을 도입한다는 점에도 불구하고,
Lean은 둘을 매우 비슷하게 다룬다는 것을 이미 보았습니다.
특히 그런 형태의 정리를 증명해 두면,
객체와 가정에 동일한 방식으로 적용할 수 있습니다.
조금 뒤 직접 증명해 볼 다음 정리를 예로 사용하겠습니다.

```
theorem my_lemma : ∀ x y ε : ℝ, 0 < ε → ε ≤ 1 → |x| < ε → |y| < ε → |x * y| < ε :=
 sorry

section
variable (a b δ : ℝ)
variable (h₀ : 0 < δ) (h₁ : δ ≤ 1)
variable (ha : |a| < δ) (hb : |b| < δ)

#check my_lemma a b δ
#check my_lemma a b δ h₀ h₁
#check my_lemma a b δ h₀ h₁ ha hb

end

```

후속 가정(subsequent hypothesis)으로부터 추론될 수 있는 경우,
Lean에서는 중괄호(curly bracket)를 사용해 한정된 변수들을 암묵적(implicit)으로 만드는 일이 흔하다는 것도 이미 보았습니다.
이렇게 하면 객체(object)를 일일이 언급하지 않고,
가정에만 보조정리(lemma)를 적용할 수 있습니다.

```
theorem my_lemma2 : ∀ {x y ε : ℝ}, 0 < ε → ε ≤ 1 → |x| < ε → |y| < ε → |x * y| < ε :=
 sorry

section
variable (a b δ : ℝ)
variable (h₀ : 0 < δ) (h₁ : δ ≤ 1)
variable (ha : |a| < δ) (hb : |b| < δ)

#check my_lemma2 h₀ h₁ ha hb

end

```

이 단계에서는 `apply` 전술을 사용해 `|a * b| < δ` 꼴의 목표(goal)에 `my_lemma`를 적용하면,
각 가정(hypothesis)을 증명하라는 새로운 목표들이 남는다는 것도 알고 있습니다.

이런 명제를 증명하려면 `intro` 전술을 사용합니다.
다음 예제에서 이 전술이 무엇을 하는지 살펴보세요.

```
theorem my_lemma3 :
 ∀ {x y ε : ℝ}, 0 < ε → ε ≤ 1 → |x| < ε → |y| < ε → |x * y| < ε := by
 intro x y ε epos ele1 xlt ylt
 sorry

```

보편 한정된 변수(universally quantified variable)에 어떤 이름이든 붙일 수 있습니다.
반드시 `x`, `y`, `ε`일 필요는 없습니다.
이 변수들이 암묵적(implicit)으로 표시되어 있어도,
여전히 도입(introduce)해야 한다는 점에 주목하세요.
암묵적이라는 것은 `my_lemma`를 *사용*할 때 식(expression)에서 생략된다는 뜻이지,
우리가 증명하고 있는 명제 자체에서 빠진다는 뜻은 아닙니다.
`intro` 명령 뒤의 목표는,
지난 절에서 했듯 콜론(colon) 앞에 모든 변수와 가정을 미리 적어 두고 시작했을 때의 목표와 같습니다.
조금 뒤에는 증명이 시작된 후에야 변수와 가정을 도입해야 하는 이유를 보게 됩니다.

보조정리(lemma) 증명을 돕기 위해,
다음과 같이 출발점을 제시하겠습니다.

```
theorem my_lemma4 :
 ∀ {x y ε : ℝ}, 0 < ε → ε ≤ 1 → |x| < ε → |y| < ε → |x * y| < ε := by
 intro x y ε epos ele1 xlt ylt
 calc
 |x * y| = |x| * |y| := sorry
 _ ≤ |x| * ε := sorry
 _ < 1 * ε := sorry
 _ = ε := sorry

```

정리 `abs_mul`, `mul_le_mul`, `abs_nonneg`,
`mul_lt_mul_right`, `one_mul`을 사용해 증명을 완성해 보세요.
이런 정리들은 Ctrl-space 자동완성(completion)
(Mac에서는 Cmd-space)으로 찾을 수 있다는 점도 기억하세요.
또 필요충분(if-and-only-if) 명제의 양 방향(direction)을 꺼낼 때
`.mp`, `.mpr` 또는 `.1`, `.2`를 사용할 수 있다는 점도 떠올리면 됩니다.

보편 한정자(universal quantifier)는 정의(definition) 속에 숨어 있는 경우도 많고,
Lean은 필요할 때 정의를 펼쳐(unfold) 그것을 드러냅니다.
예를 들어 두 술어(predicate) `FnUb f a`, `FnLb f a`를 정의해 봅시다.
여기서 `f`는 실수에서 실수로 가는 함수(function)이고,
`a`는 실수입니다.
첫 번째는 `a`가 `f`의 값(value)에 대한 상계(upper bound)라는 뜻이고,
두 번째는 `a`가 하계(lower bound)라는 뜻입니다.

```
def FnUb (f : ℝ → ℝ) (a : ℝ) : Prop :=
 ∀ x, f x ≤ a

def FnLb (f : ℝ → ℝ) (a : ℝ) : Prop :=
 ∀ x, a ≤ f x

```

다음 예제에서 `fun x ↦ f x + g x`는
`x`를 `f x + g x`로 보내는 함수입니다.
형식적 타입 이론(type theory)에서는 `f x + g x`라는 식에서
이 함수를 만드는 과정을 람다 추상(lambda abstraction)이라고 부릅니다.

```
example (hfa : FnUb f a) (hgb : FnUb g b) : FnUb (fun x ↦ f x + g x) (a + b) := by
 intro x
 dsimp
 apply add_le_add
 apply hfa
 apply hgb

```

목표 `FnUb (fun x ↦ f x + g x) (a + b)`에 `intro`를 적용하면,
Lean은 `FnUb`의 정의를 펼치고 `x`를 보편 한정자에 대응시켜 도입합니다.
그러면 목표는 `(fun (x : ℝ) ↦ f x + g x) x ≤ a + b`가 됩니다.
하지만 `(fun x ↦ f x + g x)`를 `x`에 적용하면 `f x + g x`가 되어야 하므로,
`dsimp` 명령이 바로 그 단순화(simplification)를 수행합니다.
(`d`는 “definitional”을 뜻합니다.)
사실 이 명령을 지워도 증명은 여전히 작동합니다.
Lean이 다음 `apply`를 이해하려면 어차피 그 수축(contraction)을 수행해야 하기 때문입니다.
`dsimp`는 단지 목표를 더 읽기 쉽게 만들고,
다음에 무엇을 해야 할지 파악하도록 도와줄 뿐입니다.
또 다른 선택지는 `change f x + g x ≤ a + b`처럼 `change` 전술을 사용하는 것입니다.
이 역시 증명을 더 읽기 쉽게 만들어 주고,
목표가 어떻게 변환되는지 더 세밀하게 제어하게 해 줍니다.

나머지 증명은 일상적입니다.
마지막 두 번의 `apply`는 가정 속 `FnUb` 정의를 Lean이 펼치도록 강제합니다.
다음 명제들도 비슷한 방식으로 증명해 보세요.

```
example (hfa : FnLb f a) (hgb : FnLb g b) : FnLb (fun x ↦ f x + g x) (a + b) :=
 sorry

example (nnf : FnLb f 0) (nng : FnLb g 0) : FnLb (fun x ↦ f x * g x) 0 :=
 sorry

example (hfa : FnUb f a) (hgb : FnUb g b) (nng : FnLb g 0) (nna : 0 ≤ a) :
 FnUb (fun x ↦ f x * g x) (a * b) :=
 sorry

```

`FnUb`, `FnLb`를 실수에서 실수로 가는 함수에 대해 정의했지만,
이 정의와 증명은 훨씬 더 일반적이라는 점을 알아볼 수 있어야 합니다.
이 정의들은 공역(codomain)에 순서(order) 개념이 있는 한,
임의의 두 타입(type) 사이의 함수에 대해서도 의미가 있습니다.
정리 `add_le_add`의 타입을 확인해 보면,
그것이 “순서 있는 가법 가환 모노이드(ordered additive commutative monoid)”라는 구조에 대해 성립함을 알 수 있습니다.
지금 당장은 그 세부 사항이 중요하지 않지만,
자연수, 정수, 유리수, 실수가 모두 이런 구조의 인스턴스라는 점은 기억할 만합니다.
따라서 `fnUb_add`를 այդ 정도의 일반성(generality)에서 증명하면,
이 모든 경우에 적용됩니다.

```
variable {α : Type*} {R : Type*} [AddCommMonoid R] [PartialOrder R] [IsOrderedCancelAddMonoid R]

#check add_le_add

def FnUb' (f : α → R) (a : R) : Prop :=
 ∀ x, f x ≤ a

theorem fnUb_add {f g : α → R} {a b : R} (hfa : FnUb' f a) (hgb : FnUb' g b) :
 FnUb' (fun x ↦ f x + g x) (a + b) := fun x ↦ add_le_add (hfa x) (hgb x)

```

이런 대괄호(square bracket)는
[2.2절](C02_Basics.html#proving-identities-in-algebraic-structures)에서도 이미 보았지만,
아직 그 뜻을 완전히 설명하지는 않았습니다.
구체성을 위해 이 책의 예제 대부분은 실수(real number)에 머물겠지만,
Mathlib에 있는 정의와 정리 중에는 매우 높은 수준의 일반성으로 작동하는 것들이 많다는 점은 알아 두면 좋습니다.

숨어 있는 보편 한정자(hidden universal quantifier)의 또 다른 예로,
Mathlib은 함수가 인수(argument)에 대해 비감소(nondecreasing)한다는 뜻의 술어 `Monotone`을 정의합니다.

```
example (f : ℝ → ℝ) (h : Monotone f) : ∀ {a b}, a ≤ b → f a ≤ f b :=
 @h

```

속성(property) `Monotone f`는 콜론 뒤에 있는 식 그 자체로 정의됩니다.
`h` 앞에 `@` 기호를 붙여야 하는 이유는,
그렇지 않으면 Lean이 `h`의 암묵적 인자를 전개(expand)하고 자리표시자(placeholder)를 삽입하기 때문입니다.

단조성(monotonicity)에 대한 명제를 증명하려면,
보통 두 변수 `a`, `b`와 가정 `a ≤ b`를 `intro`로 도입합니다.
반대로 단조성 가정(monotonicity hypothesis)을 *사용*하려면,
적절한 인자와 가정에 적용한 뒤 생긴 식을 목표에 적용할 수 있습니다.
혹은 그것을 목표에 직접 적용하여,
Lean이 남은 가정을 새로운 부분목표(subgoal)로 보여 주도록 할 수도 있습니다.

```
example (mf : Monotone f) (mg : Monotone g) : Monotone fun x ↦ f x + g x := by
 intro a b aleb
 apply add_le_add
 apply mf aleb
 apply mg aleb

```

증명이 이처럼 짧을 때는,
증명 항(proof term)으로 쓰는 편이 편리할 때가 많습니다.
객체 `a`, `b`와 가정 `aleb`를 잠시 도입하는 증명을 표현하기 위해 Lean은 `fun a b aleb ↦ ...`라는 표기를 사용합니다.
이는 `fun x ↦ x^2`가 객체 `x`를 잠시 이름 붙여 값을 설명하는 함수 표현과 정확히 평행합니다.
그래서 이전 증명에서의 `intro` 명령은,
다음 증명 항에서의 람다 추상(lambda abstraction)에 대응합니다.
그다음 `apply` 명령들은 정리를 그 인자들에 적용하는 식을 구성하는 것에 대응합니다.

```
example (mf : Monotone f) (mg : Monotone g) : Monotone fun x ↦ f x + g x :=
 fun a b aleb ↦ add_le_add (mf aleb) (mg aleb)

```

여기서 유용한 요령 하나를 소개하겠습니다.
`fun a b aleb ↦ _`처럼,
나머지 식이 들어갈 자리에 밑줄(underscore)을 둔 채 증명 항을 쓰기 시작하면,
Lean은 그 식의 값을 추측할 수 없다고 하며 오류(error)를 표시합니다.
이때 VS Code의 Lean Goal 창을 보거나
물결 모양 오류 표시 위에 마우스를 올리면,
남은 식이 해결해야 할 목표(goal)가 무엇인지 Lean이 보여 줍니다.

다음 명제들은 전술(tactic)로 풀어도 좋고,
증명 항(proof term)으로 풀어도 좋습니다.

```
example {c : ℝ} (mf : Monotone f) (nnc : 0 ≤ c) : Monotone fun x ↦ c * f x :=
 sorry

example (mf : Monotone f) (mg : Monotone g) : Monotone fun x ↦ f (g x) :=
 sorry

```

여기 몇 가지 예를 더 보겠습니다.
실수에서 실수로 가는 함수 `f`가 모든 `x`에 대해 `f(-x) = f(x)`이면 *짝함수(even)*,
모든 `x`에 대해 `f(-x) = -f(x)`이면 *홀함수(odd)*라고 합니다.
다음 예제는 이 두 개념을 형식적으로 정의하고,
그들에 관한 한 가지 사실을 증명합니다.
나머지 증명도 완성해 보세요.

```
def FnEven (f : ℝ → ℝ) : Prop :=
 ∀ x, f x = f (-x)

def FnOdd (f : ℝ → ℝ) : Prop :=
 ∀ x, f x = -f (-x)

example (ef : FnEven f) (eg : FnEven g) : FnEven fun x ↦ f x + g x := by
 intro x
 calc
 (fun x ↦ f x + g x) x = f x + g x := rfl
 _ = f (-x) + g (-x) := by rw [ef, eg]

example (of : FnOdd f) (og : FnOdd g) : FnEven fun x ↦ f x * g x := by
 sorry

example (ef : FnEven f) (og : FnOdd g) : FnOdd fun x ↦ f x * g x := by
 sorry

example (ef : FnEven f) (og : FnOdd g) : FnEven fun x ↦ f (g x) := by
 sorry

```

첫 번째 증명은 `dsimp`나 `change`를 사용해 람다 추상(lambda abstraction)을 없애면 더 짧아질 수 있습니다.
하지만 그렇게 명시적으로 제거하지 않으면 뒤의 `rw`는 작동하지 않는다는 점을 확인할 수 있습니다.
그렇지 않으면 식(expression) 안에서 `f x`, `g x` 패턴(pattern)을 찾지 못하기 때문입니다.
다른 전술들과 달리 `rw`는 문법적 수준(syntactic level)에서 작동합니다.
정의를 스스로 펼치거나 축약(reduction)을 적용해 주지 않습니다.
(`erw`라는 변형이 이 방향으로 조금 더 애쓰긴 하지만, 많이 더 애쓰지는 않습니다.)

어디를 보아도 암묵적 보편 한정자(implicit universal quantifier)가 숨어 있습니다.
한번 눈에 익으면 곳곳에서 보이기 시작합니다.

Mathlib에는 집합(set)을 다루는 훌륭한 라이브러리가 있습니다.
Lean은 집합론(set theory)을 기초로 삼지 않으므로,
여기서 “집합(set)”이라는 말은 어떤 주어진 타입 `α`의 수학적 객체 모음이라는 평범한 의미를 가집니다.
`x`의 타입이 `α`이고 `s`의 타입이 `Set α`라면,
`x ∈ s`는 `x`가 `s`의 원소(element)라는 것을 주장하는 명제(proposition)입니다.
반대로 `y`가 다른 타입 `β`를 가진다면 `y ∈ s`라는 식은 말이 되지 않습니다.
여기서 “말이 되지 않는다”는 것은 “타입이 없으므로 Lean이 올바른 형식의 문장으로 받아들이지 않는다”는 뜻입니다.
이는 Zermelo–Fraenkel 집합론처럼,
임의의 수학적 객체 `a`, `b`에 대해 `a ∈ b`가 항상 문법적으로는 잘 형성된(well-formed) 문장인 경우와 대조적입니다.
예를 들어 ZF에서는 `sin ∈ cos`도 형식적으로는 잘 형성된 문장입니다.
이런 점은,
무의미한 식(expression)을 검출해 주어야 하는 증명 보조기(proof assistant)의 기초로 집합론을 사용하지 않는 중요한 이유 중 하나입니다.
Lean에서는 `sin`, `cos`의 타입이 둘 다 `ℝ → ℝ`이고,
이는 정의를 펼친 뒤에도 `Set (ℝ → ℝ)`와 같지 않으므로,
`sin ∈ cos`는 의미가 없습니다.
물론 Lean을 사용해 집합론 자체를 연구할 수도 있습니다.
예를 들어 연속체 가설(continuum hypothesis)의 Zermelo–Fraenkel 공리계로부터의 독립성(independence)은 Lean으로 형식화된 바 있습니다.
하지만 그런 집합론의 메타이론(meta-theory)은 이 책의 범위를 완전히 벗어납니다.

`Set α` 타입의 두 집합 `s`, `t`가 있을 때,
부분집합 관계(subset relation) `s ⊆ t`는
`∀ {x : α}, x ∈ s → x ∈ t`를 뜻하도록 정의됩니다.
한정된 변수는 암묵적(implicit)으로 표시되어 있어서,
`h : s ⊆ t`와 `h' : x ∈ s`가 주어지면
`x ∈ t`의 정당화로 `h h'`를 쓸 수 있습니다.
다음 예제는 부분집합 관계의 반사성(reflexivity)을 정당화하는 전술 증명과 증명 항을 보여 주며,
추이성(transitivity)도 같은 방식으로 해 보라고 요청합니다.

```
variable {α : Type*} (r s t : Set α)

example : s ⊆ s := by
 intro x xs
 exact xs

theorem Subset.refl : s ⊆ s := fun x xs ↦ xs

theorem Subset.trans : r ⊆ s → s ⊆ t → r ⊆ t := by
 sorry

```

우리가 함수에 대해 `FnUb`를 정의했던 것처럼,
`SetUb s a`를 `a`가 집합 `s`의 상계(upper bound)라는 뜻으로 정의할 수도 있습니다.
물론 이는 `s`의 원소가 어떤 순서(order)를 가진 타입에 속한다고 가정합니다.
다음 예제에서는,
`a`가 `s`의 상계이고 `a ≤ b`이면
`b`도 `s`의 상계라는 것을 증명해 보라고 요청합니다.

```
variable {α : Type*} [PartialOrder α]
variable (s : Set α) (a b : α)

def SetUb (s : Set α) (a : α) :=
 ∀ x, x ∈ s → x ≤ a

example (h : SetUb s a) (h' : a ≤ b) : SetUb s b :=
 sorry

```

이 절은 마지막으로 아주 중요한 예 하나를 더 보고 마치겠습니다.
함수 `f`가 모든 `x₁`, `x₂`에 대해
`f(x₁) = f(x₂)`이면 `x₁ = x₂`를 만족할 때,
`f`를 *단사(injective)*라고 합니다.
Mathlib은 `Function.Injective f`를 `x₁`, `x₂`를 암묵적으로 둔 형태로 정의합니다.
다음 예제는 실수에서 상수(constant)를 더하는 모든 함수가 단사임을 보여 줍니다.
그다음에는 0이 아닌 상수배(scalar multiplication by a nonzero constant)도 단사임을 보여 보라고 합니다.
예제에 등장하는 보조정리 이름에서 힌트를 얻을 수 있습니다.
정리 이름의 시작 부분을 추측한 뒤 Ctrl-space 자동완성을 사용하는 것도 잊지 마세요.

```
open Function

example (c : ℝ) : Injective fun x ↦ x + c := by
 intro x₁ x₂ h'
 exact (add_left_inj c).mp h'

example {c : ℝ} (h : c ≠ 0) : Injective fun x ↦ c * x := by
 sorry

```

마지막으로 두 단사 함수의 합성(composition)도 단사라는 것을 보여 보세요.

```
variable {α : Type*} {β : Type*} {γ : Type*}
variable {g : β → γ} {f : α → β}

example (injg : Injective g) (injf : Injective f) : Injective fun x ↦ g (f x) := by
 sorry

```

## 3.2. 존재 한정자(The Existential Quantifier)

VS Code에서 `\ex`로 입력할 수 있는 존재 한정자(existential quantifier)는
“there exists”, 즉 “어떤 것이 존재한다”는 표현을 나타내는 데 사용됩니다.
Lean의 형식식(formal expression) `∃ x : ℝ, 2 < x ∧ x < 3`은
2와 3 사이에 어떤 실수(real number)가 존재한다는 뜻입니다.
(`∧` 기호가 나타내는 논리곱(conjunction)은 [3.4절](#conjunction-and-biimplication)에서 다루겠습니다.)
이런 명제를 증명하는 정석적인 방법(canonical way)은,
실제로 그런 수를 하나 제시(exhibit)하고 그 수가 요구된 성질(property)을 만족함을 보이는 것입니다.
`2.5`는 `5 / 2` 또는,
문맥(context)만으로 실수라는 점이 분명하지 않을 때는 `(5 : ℝ) / 2`로 입력할 수 있는데,
이 수는 필요한 성질을 만족하고,
`norm_num` 전술이 그것을 자동으로 확인해 줍니다.

정보를 조합하는 방법은 몇 가지가 있습니다.
목표가 존재 한정자(existential quantifier)로 시작할 때는,
`use` 전술을 사용해 객체(object)를 제시하고,
그러면 남는 목표는 그 객체가 원하는 성질을 가진다는 것을 보이는 것입니다.

```
example : ∃ x : ℝ, 2 < x ∧ x < 3 := by
 use 5 / 2
 norm_num

```

`use` 전술에는 데이터(data)뿐 아니라 증명(proof)도 함께 줄 수 있습니다.

```
example : ∃ x : ℝ, 2 < x ∧ x < 3 := by
 have h1 : 2 < (5 : ℝ) / 2 := by norm_num
 have h2 : (5 : ℝ) / 2 < 3 := by norm_num
 use 5 / 2, h1, h2

```

사실 `use` 전술은 사용 가능한 가정(assumption)도 자동으로 활용하려고 시도합니다.

```
example : ∃ x : ℝ, 2 < x ∧ x < 3 := by
 have h : 2 < (5 : ℝ) / 2 ∧ (5 : ℝ) / 2 < 3 := by norm_num
 use 5 / 2

```

또는 Lean의 *익명 생성자 표기(anonymous constructor notation)*를 사용해,
존재 한정자(existential quantifier)의 증명을 직접 만들 수도 있습니다.

```
example : ∃ x : ℝ, 2 < x ∧ x < 3 :=
 have h : 2 < (5 : ℝ) / 2 ∧ (5 : ℝ) / 2 < 3 := by norm_num
 ⟨5 / 2, h⟩

```

여기에는 `by`가 없다는 점에 주목하세요.
즉 이것은 명시적 증명 항(explicit proof term)입니다.
왼쪽과 오른쪽 꺾쇠괄호(angle bracket)는 각각 `\<`, `\>`로 입력할 수 있는데,
현재 목표에 맞는 적절한 생성(construction)을 사용하여
주어진 데이터를 조합하라고 Lean에게 지시합니다.
이 표기는 전술 모드(tactic mode)에 들어가지 않고도 사용할 수 있습니다.

```
example : ∃ x : ℝ, 2 < x ∧ x < 3 :=
 ⟨5 / 2, by norm_num⟩

```

이제 존재 명제(exists statement)를 어떻게 *증명*하는지는 알았습니다.
그렇다면 그것을 어떻게 *사용*할까요?
어떤 성질을 가진 객체가 존재한다는 것을 안다면,
그런 객체 하나에 이름을 붙여 그것에 대해 추론할 수 있어야 합니다.
예를 들어 지난 절에서 `FnUb f a`, `FnLb f a`를 보았습니다.
이는 각각 `a`가 `f`의 상계(upper bound), 하계(lower bound)라는 뜻입니다.
존재 한정자를 사용하면,
상계를 구체적으로 적지 않고도 “`f`는 위로 유계(bounded above)이다”라고 말할 수 있습니다.

```
def FnUb (f : ℝ → ℝ) (a : ℝ) : Prop :=
 ∀ x, f x ≤ a

def FnLb (f : ℝ → ℝ) (a : ℝ) : Prop :=
 ∀ x, a ≤ f x

def FnHasUb (f : ℝ → ℝ) :=
 ∃ a, FnUb f a

def FnHasLb (f : ℝ → ℝ) :=
 ∃ a, FnLb f a

```

지난 절의 정리 `FnUb_add`를 사용하면,
`f`, `g`가 각각 상계를 가지면 `fun x ↦ f x + g x`도 상계를 가진다는 것을 증명할 수 있습니다.

```
variable {f g : ℝ → ℝ}

example (ubf : FnHasUb f) (ubg : FnHasUb g) : FnHasUb fun x ↦ f x + g x := by
 rcases ubf with ⟨a, ubfa⟩
 rcases ubg with ⟨b, ubgb⟩
 use a + b
 apply fnUb_add ubfa ubgb

```

`rcases` 전술은 존재 한정자 안의 정보를 꺼내(pack/unpack) 줍니다.
`⟨a, ubfa⟩`처럼 쓰는 주석(annotation)은,
익명 생성자와 같은 꺾쇠괄호를 사용하지만 여기서는 *패턴(pattern)*이라 불립니다.
이는 주된 인자를 풀어낼 때 기대하는 정보의 모양을 나타냅니다.
`f`가 상계를 가진다는 가정 `ubf`가 주어졌을 때,
`rcases ubf with ⟨a, ubfa⟩`는 문맥(context)에 상계 `a`를 새로운 변수로 추가하고,
그것이 실제로 그 성질을 가진다는 가정 `ubfa`도 함께 추가합니다.
목표(goal)는 바뀌지 않습니다.
하지만 이제 우리는 이 새 객체와 새 가정을 사용해 목표를 증명할 수 있습니다.
이는 수학에서 매우 흔한 추론 방식입니다.
가정이 주장하거나 암시하는 객체의 존재를 꺼내어,
그것을 사용해 또 다른 무언가의 존재를 보이는 것입니다.

이 방법으로 다음을 증명해 보세요.
지난 절의 예제 일부를 `fn_ub_add`처럼 이름이 있는 정리(named theorem)로 만들어 두는 것도 도움이 되고,
아니면 그 논증을 직접 증명 안에 넣어도 됩니다.

```
example (lbf : FnHasLb f) (lbg : FnHasLb g) : FnHasLb fun x ↦ f x + g x := by
 sorry

example {c : ℝ} (ubf : FnHasUb f) (h : c ≥ 0) : FnHasUb fun x ↦ c * f x := by
 sorry

```

`rcases`의 `r`은 “recursive”를 뜻합니다.
중첩된 자료(nested data)를 풀어내기 위해 임의로 복잡한 패턴을 사용할 수 있기 때문입니다.
`rintro` 전술은 `intro`와 `rcases`를 결합한 것입니다.

```
example : FnHasUb f → FnHasUb g → FnHasUb fun x ↦ f x + g x := by
 rintro ⟨a, ubfa⟩ ⟨b, ubgb⟩
 exact ⟨a + b, fnUb_add ubfa ubgb⟩

```

실은 Lean은 식(expression)과 증명 항(proof term) 안에서도
패턴 매칭(pattern matching) 방식의 `fun` 표기를 지원합니다.

```
example : FnHasUb f → FnHasUb g → FnHasUb fun x ↦ f x + g x :=
 fun ⟨a, ubfa⟩ ⟨b, ubgb⟩ ↦ ⟨a + b, fnUb_add ubfa ubgb⟩

```

가정(hypothesis)에 들어 있는 정보를 꺼내는 일은 매우 중요하기 때문에,
Lean과 Mathlib은 이를 위한 여러 구문(syntax)을 제공합니다.
예를 들어 `obtain` 전술은 매우 직관적인 문법을 제공합니다.

```
example (ubf : FnHasUb f) (ubg : FnHasUb g) : FnHasUb fun x ↦ f x + g x := by
 obtain ⟨a, ubfa⟩ := ubf
 obtain ⟨b, ubgb⟩ := ubg
 exact ⟨a + b, fnUb_add ubfa ubgb⟩

```

첫 번째 `obtain`은 `ubf`의 “내용(contents)”을 주어진 패턴과 맞춘 뒤,
그 구성 요소(component)를 지정한 변수들에 할당한다고 생각하면 됩니다.
`rcases`와 `obtain`은 인자를 `destruct`한다고 말합니다.

Lean은 다른 함수형 프로그래밍 언어(functional programming language)와 비슷한 구문도 지원합니다.

```
example (ubf : FnHasUb f) (ubg : FnHasUb g) : FnHasUb fun x ↦ f x + g x := by
 cases ubf
 case intro a ubfa =>
 cases ubg
 case intro b ubgb =>
 exact ⟨a + b, fnUb_add ubfa ubgb⟩

example (ubf : FnHasUb f) (ubg : FnHasUb g) : FnHasUb fun x ↦ f x + g x := by
 cases ubf
 next a ubfa =>
 cases ubg
 next b ubgb =>
 exact ⟨a + b, fnUb_add ubfa ubgb⟩

example (ubf : FnHasUb f) (ubg : FnHasUb g) : FnHasUb fun x ↦ f x + g x := by
 match ubf, ubg with
 | ⟨a, ubfa⟩, ⟨b, ubgb⟩ =>
 exact ⟨a + b, fnUb_add ubfa ubgb⟩

example (ubf : FnHasUb f) (ubg : FnHasUb g) : FnHasUb fun x ↦ f x + g x :=
 match ubf, ubg with
 | ⟨a, ubfa⟩, ⟨b, ubgb⟩ =>
 ⟨a + b, fnUb_add ubfa ubgb⟩

```

첫 번째 예제에서 `cases ubf` 뒤에 커서를 놓으면,
이 전술이 Lean이 `intro`라는 태그(tag)를 붙인 하나의 목표를 만든다는 것을 볼 수 있습니다.
(이 이름은 존재 명제의 증명을 만드는 공리적 원시자(axiomatic primitive)의 내부 이름에서 왔습니다.)
그다음 `case` 전술이 각 구성 요소의 이름을 붙입니다.
두 번째 예제는 비슷하지만,
`case` 대신 `next`를 쓰면 `intro`라는 이름을 굳이 언급하지 않아도 됩니다.
마지막 두 예제의 `match`는,
우리가 하고 있는 일이 바로 컴퓨터 과학(computer science)에서 말하는 “패턴 매칭(pattern matching)”임을 강조합니다.
세 번째 증명은 `by`로 시작하므로,
오른쪽 화살표 오른편에는 `match`의 전술 버전(tactic version)이 전술 증명(tactic proof)을 기대합니다.
마지막 예제는 증명 항(proof term)이며,
전술은 전혀 사용되지 않습니다.

이 책의 나머지 부분에서는,
존재 한정자를 다루는 선호되는 방법으로 `rcases`, `rintro`, `obtain`만 사용하겠습니다.
하지만 대안 구문도 한 번쯤 보는 것은 나쁘지 않습니다.
특히 여러분이 컴퓨터 과학자들과 함께 있게 될 가능성이 있다면 더욱 그렇습니다.

`rcases`의 한 가지 쓰임새를 보여 주기 위해,
오래된 수학 명제 하나를 증명해 보겠습니다.
정수 `x`, `y`가 각각 두 제곱의 합(sum of two squares)으로 표현될 수 있다면,
그 곱 `x * y`도 두 제곱의 합으로 표현될 수 있다는 명제입니다.
사실 이 명제는 정수뿐 아니라 임의의 가환환(commutative ring)에 대해서도 참입니다.
다음 예제에서 `rcases`는 두 개의 존재 한정자를 한 번에 풀어냅니다.
그다음 `x * y`를 두 제곱의 합으로 쓰는 데 필요한 “마법 같은 값”들을 `use`에 목록 형태로 제공하고,
`ring`으로 그것들이 실제로 맞는지 확인합니다.

```
variable {α : Type*} [CommRing α]

def SumOfSquares (x : α) :=
 ∃ a b, x = a ^ 2 + b ^ 2

theorem sumOfSquares_mul {x y : α} (sosx : SumOfSquares x) (sosy : SumOfSquares y) :
 SumOfSquares (x * y) := by
 rcases sosx with ⟨a, b, xeq⟩
 rcases sosy with ⟨c, d, yeq⟩
 rw [xeq, yeq]
 use a * c - b * d, a * d + b * c
 ring

```

이 증명은 많은 통찰(insight)을 제공하지는 않지만,
다음과 같이 동기를 부여할 수 있습니다.
*가우스 정수(Gaussian integer)*는 `a + bi` 꼴의 수로,
여기서 `a`, `b`는 정수이고 `i = √-1`입니다.
가우스 정수 `a + bi`의 *노름(norm)*은 정의상 `a^2 + b^2`입니다.
따라서 가우스 정수의 노름은 두 제곱의 합이고,
모든 두 제곱의 합은 이런 식으로 표현될 수 있습니다.
위 정리는 가우스 정수의 곱의 노름이 각 노름의 곱이라는 사실을 반영합니다.
즉 `x`가 `a + bi`의 노름이고,
`y`가 `c + di`의 노름이면,
`xy`는 `(a + bi)(c + di)`의 노름입니다.
이 다소 암호 같은 증명은,
형식화하기 가장 쉬운 증명이 항상 가장 명료한(perspicuous) 증명은 아니라는 사실을 잘 보여 줍니다.
[7.3절](C07_Structures.html#section-building-the-gaussian-integers)에서는
가우스 정수를 직접 정의하고,
이를 사용해 다른 증명을 제시할 수 있도록 필요한 도구를 제공하겠습니다.

존재 한정자 안의 등식(equation)을 꺼낸 뒤,
그것으로 목표 안의 식을 재작성하는 패턴(pattern)은 아주 자주 등장합니다.
그만큼 자주 쓰이기 때문에 `rcases` 전술은 이를 위한 축약(abbreviation)을 제공합니다.
새 식별자(identifier) 대신 `rfl` 키워드를 사용하면,
`rcases`가 재작성을 자동으로 수행합니다.
(이 요령은 패턴 매칭 람다(pattern-matching lambda)에는 작동하지 않습니다.)

```
theorem sumOfSquares_mul' {x y : α} (sosx : SumOfSquares x) (sosy : SumOfSquares y) :
 SumOfSquares (x * y) := by
 rcases sosx with ⟨a, b, rfl⟩
 rcases sosy with ⟨c, d, rfl⟩
 use a * c - b * d, a * d + b * c
 ring

```

보편 한정자(universal quantifier)와 마찬가지로,
존재 한정자도 어디에나 숨어 있습니다.
어디를 봐야 하는지 알면 쉽게 발견할 수 있습니다.
예를 들어 나눗셈 가능성(divisibility)도 암묵적으로는 “존재한다(exists)”는 진술입니다.

```
example (divab : a ∣ b) (divbc : b ∣ c) : a ∣ c := by
 rcases divab with ⟨d, beq⟩
 rcases divbc with ⟨e, ceq⟩
 rw [ceq, beq]
 use d * e; ring

```

여기서도 다시 `rcases`와 `rfl`을 함께 쓰기 좋은 상황이 됩니다.
위 증명에서 직접 시도해 보세요.
상당히 손맛이 좋습니다.

그다음에는 다음을 증명해 보세요.

```
example (divab : a ∣ b) (divac : a ∣ c) : a ∣ b + c := by
 sorry

```

또 다른 중요한 예로,
함수 `f : α → β`가 공역(codomain) `β`의 모든 `y`에 대해,
정의역(domain) `α`의 어떤 `x`가 존재해서 `f(x) = y`가 되면
`f`를 *전사(surjective)*라고 합니다.
이 명제는 보편 한정자와 존재 한정자를 모두 포함하므로,
다음 예제가 `intro`와 `use`를 함께 사용하는 이유가 설명됩니다.

```
example {c : ℝ} : Surjective fun x ↦ x + c := by
 intro x
 use x - c
 dsimp; ring

```

다음 예제도 정리 `mul_div_cancel₀`를 이용해 직접 해 보세요.

```
example {c : ℝ} (h : c ≠ 0) : Surjective fun x ↦ c * x := by
 sorry

```

이쯤에서 `field_simp`라는 전술도 언급할 만합니다.
이 전술은 분모(denominator)를 유용한 방식으로 없애 주는 경우가 많고,
`ring` 전술과 함께 쓰일 수 있습니다.

```
example (x y : ℝ) (h : x - y ≠ 0) : (x ^ 2 - y ^ 2) / (x - y) = x + y := by
 field_simp [h]
 ring

```

다음 예제는 전사성(surjectivity) 가정을 적절한 값에 적용해 사용하는 모습입니다.
`rcases`는 가정뿐 아니라 임의의 식에도 쓸 수 있다는 점을 기억하세요.

```
example {f : ℝ → ℝ} (h : Surjective f) : ∃ x, f x ^ 2 = 4 := by
 rcases h 2 with ⟨x, hx⟩
 use x
 rw [hx]
 norm_num

```

이 방법을 사용해,
전사 함수의 합성(composition)도 전사라는 것을 보여 보세요.

```
variable {α : Type*} {β : Type*} {γ : Type*}
variable {g : β → γ} {f : α → β}

example (surjg : Surjective g) (surjf : Surjective f) : Surjective fun x ↦ g (f x) := by
 sorry

```

## 3.3. 부정(Negation)

기호 `¬`는 부정(negation)을 나타냅니다.
따라서 `¬ x < y`는 `x`가 `y`보다 작지 않다는 뜻이고,
`¬ x = y`(또는 동치인 `x ≠ y`)는 `x`와 `y`가 같지 않다는 뜻이며,
`¬ ∃ z, x < z ∧ z < y`는 `x`와 `y` 사이에 엄밀히(strictly) 놓이는 `z`가 존재하지 않는다는 뜻입니다.
Lean에서 `¬ A` 표기는 `A → False`의 약자입니다.
즉 `A`가 모순(contradiction)을 함의한다고 생각할 수 있습니다.
실질적으로 이것은 여러분이 이미 부정을 다루는 법을 어느 정도 알고 있다는 뜻입니다.
`¬ A`를 증명하려면 가정 `h : A`를 도입한 뒤 `False`를 증명하면 되고,
`h : ¬ A`와 `h' : A`가 있으면 `h h'`를 적용해 `False`를 얻을 수 있습니다.

이를 보여 주기 위해,
엄격한 순서(strict order)에 대한 비반사성(irreflexivity) 원리 `lt_irrefl`을 생각해 봅시다.
이 원리는 모든 `a`에 대해 `¬ a < a`라고 말합니다.
비대칭성(asymmetry) 원리 `lt_asymm`은 `a < b → ¬ b < a`라고 말합니다.
이제 `lt_asymm`이 `lt_irrefl`로부터 따라 나옴을 보여 봅시다.

```
example (h : a < b) : ¬b < a := by
 intro h'
 have : a < a := lt_trans h h'
 apply lt_irrefl a this

```

이 예제는 몇 가지 새로운 요령을 보여 줍니다.
첫째, `have`를 라벨(label) 없이 사용하면,
Lean은 그 이름으로 `this`를 사용합니다.
짧은 증명에서는 이전 결과를 다시 가리키기에 편리합니다.
그리고 이 증명에서 정말 주목해야 할 점은,
`intro` 전술의 결과가 목표 `False`를 남긴다는 사실과,
마침내 `a < a`의 증명을 `lt_irrefl`에 적용해 `False`를 얻는다는 사실입니다.

다음은 또 다른 예제입니다.
여기서는 지난 절에서 정의한,
함수가 상계(upper bound)를 가진다는 뜻의 술어(predicate) `FnHasUb`를 사용합니다.

```
example (h : ∀ a, ∃ x, f x > a) : ¬FnHasUb f := by
 intro fnub
 rcases fnub with ⟨a, fnuba⟩
 rcases h a with ⟨x, hx⟩
 have : f x ≤ a := fnuba x
 linarith

```

문맥(context)에 선형 등식(linear equation)과 부등식(inequality)이 들어 있을 때,
목표가 그것들로부터 따라 나오면 `linarith`를 사용하는 것이 편리하다는 점을 기억하세요.

비슷한 방식으로 다음도 증명해 보세요.

```
example (h : ∀ a, ∃ x, f x < a) : ¬FnHasLb f :=
 sorry

example : ¬FnHasUb fun x ↦ x :=
 sorry

```

Mathlib은 순서(order)와 부정(negation)을 관련짓는 여러 유용한 정리를 제공합니다.

```
#check (not_le_of_gt : a > b → ¬a ≤ b)
#check (not_lt_of_ge : a ≥ b → ¬a < b)
#check (lt_of_not_ge : ¬a ≥ b → a < b)
#check (le_of_not_gt : ¬a > b → a ≤ b)

```

함수 `f`가 비감소(nondecreasing)라는 술어 `Monotone f`를 떠올려 보세요.
방금 나열한 정리들 일부를 이용해 다음을 증명해 보세요.

```
example (h : Monotone f) (h' : f a < f b) : a < b := by
 sorry

example (h : a ≤ b) (h' : f b < f a) : ¬Monotone f := by
 sorry

```

방금 본 첫 번째 예제는,
`<`를 `≤`로 바꾸면 더 이상 증명할 수 없음을 보일 수 있습니다.
보편 한정된 명제(universally quantified statement)의 부정(negation)은
반례(counterexample)를 하나 주면 증명할 수 있다는 점에 주목하세요.
다음 증명을 완성해 보세요.

```
example : ¬∀ {f : ℝ → ℝ}, Monotone f → ∀ {a b}, f a ≤ f b → a ≤ b := by
 intro h
 let f := fun x : ℝ ↦ (0 : ℝ)
 have monof : Monotone f := by sorry
 have h' : f 1 ≤ f 0 := le_refl _
 sorry

```

이 예제는 `let` 전술을 도입합니다.
이 전술은 문맥에 *지역 정의(local definition)*를 추가합니다.
`let` 명령 뒤에 커서를 두면,
목표 창에서 `f : ℝ → ℝ := fun x ↦ 0`라는 정의가 문맥에 추가된 것을 볼 수 있습니다.
Lean은 필요할 때 이 정의를 펼칩니다.
특히 `le_refl`로 `f 1 ≤ f 0`를 증명할 때,
Lean은 `f 1`, `f 0`을 둘 다 `0`으로 줄여 줍니다.

이제 `le_of_not_gt`를 사용해 다음을 증명해 보세요.

```
example (x : ℝ) (h : ∀ ε > 0, x < ε) : x ≤ 0 := by
 sorry

```

방금 수행한 여러 증명에는,
어떤 성질 `P`에 대해
“`P`를 만족하는 것은 아무것도 없다”는 말이
“모든 것이 `P`를 만족하지 않는다”와 같고,
“모든 것이 `P`를 만족하는 것은 아니다”가
“`P`를 만족하지 않는 것이 하나 존재한다”와 같다는 사실이 암묵적으로 들어 있습니다.
즉 다음 네 가지 함의(implication)는 모두 타당합니다.
(다만 그중 하나는 지금까지 설명한 도구만으로는 증명할 수 없습니다.)

```
variable {α : Type*} (P : α → Prop) (Q : Prop)

example (h : ¬∃ x, P x) : ∀ x, ¬P x := by
 sorry

example (h : ∀ x, ¬P x) : ¬∃ x, P x := by
 sorry

example (h : ¬∀ x, P x) : ∃ x, ¬P x := by
 sorry

example (h : ∃ x, ¬P x) : ¬∀ x, P x := by
 sorry

```

첫째, 둘째, 넷째는 이미 본 방법으로 비교적 곧바로 증명할 수 있습니다.
직접 시도해 보기를 권합니다.
셋째는 더 어렵습니다.
어떤 객체의 비존재가 모순된다는 사실에서,
그 객체의 존재를 결론 내리기 때문입니다.
이것은 *고전적(classical)* 수학 추론의 한 예입니다.
모순에 의한 증명(proof by contradiction)을 사용하면 셋째 함의를 다음과 같이 증명할 수 있습니다.

```
example (h : ¬∀ x, P x) : ∃ x, ¬P x := by
 by_contra h'
 apply h
 intro x
 show P x
 by_contra h''
 exact h' ⟨x, h''⟩

```

이 증명이 어떻게 작동하는지 꼭 이해해 보세요.
`by_contra` 전술은 목표 `Q`를 증명할 때,
`¬ Q`를 가정하고 모순을 유도하는 방식으로 작업하게 해 줍니다.
사실 이것은 동치 `not_not : ¬ ¬ Q ↔ Q`를 사용하는 것과 같습니다.
이제 `by_contra`를 사용해 이 동치의 정방향(forward direction)을 증명할 수 있는지 확인해 보세요.
반대 방향(reverse direction)은 보통의 부정 규칙만으로 따라 나옵니다.

```
example (h : ¬¬Q) : Q := by
 sorry

example (h : Q) : ¬¬Q := by
 sorry

```

모순에 의한 증명(proof by contradiction)을 사용해,
위에서 이미 증명한 함의 중 하나의 역(converse)을 다음과 같이 보이세요.
(힌트: 먼저 `intro`를 사용하세요.)

```
example (h : ¬FnHasUb f) : ∀ a, ∃ x, f x > a := by
 sorry

```

앞에 부정이 붙은 복합 명제(compound statement)를 직접 다루는 일은 종종 번거롭습니다.
그래서 수학에서는 부정을 안쪽으로 밀어 넣어(pushing inward)
동치인 더 다루기 쉬운 형태로 바꾸는 패턴이 자주 등장합니다.
이를 돕기 위해 Mathlib은 목표를 그런 식으로 다시 써 주는 `push_neg` 전술을 제공합니다.
`push_neg at h`라고 쓰면 가정 `h`를 그런 식으로 다시 진술해 줍니다.

```
example (h : ¬∀ a, ∃ x, f x > a) : FnHasUb f := by
 push_neg at h
 exact h

example (h : ¬FnHasUb f) : ∀ a, ∃ x, f x > a := by
 dsimp only [FnHasUb, FnUb] at h
 push_neg at h
 exact h

```

두 번째 예제에서는 `FnHasUb`, `FnUb`의 정의를 펼치기 위해 `dsimp`를 사용합니다.
(`FnUb`는 한정자(scope of a quantifier) 안에 나타나므로,
이를 펼칠 때는 `rw`가 아니라 `dsimp`를 써야 합니다.)
위의 `¬∃ x, P x`, `¬∀ x, P x` 예제에서도,
`push_neg` 전술이 기대한 대로 작동함을 확인할 수 있습니다.
논리곱(conjunction) 기호를 아직 본격적으로 설명하지 않았더라도,
`push_neg`를 사용하면 다음을 증명할 수 있어야 합니다.

```
example (h : ¬Monotone f) : ∃ x y, x ≤ y ∧ f y < f x := by
 sorry

```

Mathlib에는 `contrapose`라는 전술도 있습니다.
이 전술은 목표 `A → B`를 `¬B → ¬A`로 바꿉니다.
마찬가지로 `h : A`라는 가정에서 `B`를 증명하려는 상황에서 `contrapose h`를 쓰면,
`¬B` 가정으로부터 `¬A`를 증명하는 목표가 남습니다.
`contrapose` 대신 `contrapose!`를 사용하면,
목표와 관련된 가정에 `push_neg`까지 함께 적용해 줍니다.

```
example (h : ¬FnHasUb f) : ∀ a, ∃ x, f x > a := by
 contrapose! h
 exact h

example (x : ℝ) (h : ∀ ε > 0, x ≤ ε) : x ≤ 0 := by
 contrapose! h
 use x / 2
 constructor <;> linarith

```

`constructor` 명령과,
그 뒤 세미콜론(semicolon)을 사용하는 방식은 아직 설명하지 않았지만,
다음 절에서 다루겠습니다.

이 절의 마지막은 *ex falso* 원리입니다.
이는 모순으로부터는 무엇이든 따라 나온다는 원리입니다.
Lean에서는 이것이 `False.elim`으로 표현되며,
임의의 명제 `P`에 대해 `False → P`를 제공합니다.
다소 이상하게 들릴 수 있지만,
실제로는 매우 자주 등장합니다.
우리는 종종 경우 나누기(case split)로 정리를 증명하는데,
그중 어떤 경우가 모순된다는 것을 보일 수 있을 때가 있습니다.
그 경우 다음 경우로 넘어가기 위해서는,
그 모순이 현재 목표를 성립시킨다고 말해 주어야 합니다.
(경우 나누기 추론의 예는 [3.5절](#disjunction)에서 보게 됩니다.)

Lean은 모순에 도달했을 때 목표를 닫는 여러 방법을 제공합니다.

```
example (h : 0 < 0) : a > 37 := by
 exfalso
 apply lt_irrefl 0 h

example (h : 0 < 0) : a > 37 :=
 absurd h (lt_irrefl 0)

example (h : 0 < 0) : a > 37 := by
 have h' : ¬0 < 0 := lt_irrefl 0
 contradiction

```

`exfalso` 전술은 현재 목표를 `False`를 증명하는 목표로 바꿉니다.
`h : P`, `h' : ¬ P`가 있으면,
항(term) `absurd h h'`는 어떤 명제든 성립시킵니다.
마지막으로 `contradiction` 전술은
`h : P`와 `h' : ¬ P`처럼 가정들 안의 모순을 찾아 목표를 닫으려 시도합니다.
물론 이 예제에서는 `linarith`도 잘 작동합니다.

<a id="conjunction-and-biimplication"></a>
## 3.4. 논리곱과 쌍함의(Conjunction and Iff)

논리곱(conjunction) 기호 `∧`가 “그리고(and)”를 나타낸다는 것은 이미 보았습니다.
`constructor` 전술을 사용하면,
`A ∧ B` 꼴의 명제를 `A`를 증명하고 이어서 `B`를 증명하는 방식으로 보일 수 있습니다.

```
example {x y : ℝ} (h₀ : x ≤ y) (h₁ : ¬y ≤ x) : x ≤ y ∧ x ≠ y := by
 constructor
 · assumption
 intro h
 apply h₁
 rw [h]

```

이 예제에서 `assumption` 전술은
목표를 해결해 줄 가정(assumption)을 Lean이 찾아 쓰도록 합니다.
마지막 `rw`가 `≤`의 반사성(reflexivity)을 적용하여 목표를 끝낸다는 점에 주목하세요.
다음은 같은 예제를 익명 생성자(anonymous constructor) 꺾쇠괄호를 사용해 수행하는 다른 방법들입니다.
첫 번째는 앞의 증명을 세련된 증명 항(proof-term) 버전으로 쓴 것이고,
`by` 키워드에서 잠시 전술 모드(tactic mode)로 들어갑니다.

```
example {x y : ℝ} (h₀ : x ≤ y) (h₁ : ¬y ≤ x) : x ≤ y ∧ x ≠ y :=
 ⟨h₀, fun h ↦ h₁ (by rw [h])⟩

example {x y : ℝ} (h₀ : x ≤ y) (h₁ : ¬y ≤ x) : x ≤ y ∧ x ≠ y :=
 have h : x ≠ y := by
 contrapose! h₁
 rw [h₁]
 ⟨h₀, h⟩

```

논리곱을 *사용*하려면,
두 부분의 증명을 꺼내(unpack) 사용하면 됩니다.
이를 위해 `rcases` 전술을 쓸 수 있고,
`rintro`나 패턴 매칭 `fun`도 사용할 수 있습니다.
사용 방식은 존재 한정자(existential quantifier)와 매우 비슷합니다.

```
example {x y : ℝ} (h : x ≤ y ∧ x ≠ y) : ¬y ≤ x := by
 rcases h with ⟨h₀, h₁⟩
 contrapose! h₁
 exact le_antisymm h₀ h₁

example {x y : ℝ} : x ≤ y ∧ x ≠ y → ¬y ≤ x := by
 rintro ⟨h₀, h₁⟩ h'
 exact h₁ (le_antisymm h₀ h')

example {x y : ℝ} : x ≤ y ∧ x ≠ y → ¬y ≤ x :=
 fun ⟨h₀, h₁⟩ h' ↦ h₁ (le_antisymm h₀ h')

```

`obtain` 전술과 비슷하게,
패턴 매칭 `have`도 있습니다.

```
example {x y : ℝ} (h : x ≤ y ∧ x ≠ y) : ¬y ≤ x := by
 have ⟨h₀, h₁⟩ := h
 contrapose! h₁
 exact le_antisymm h₀ h₁

```

`rcases`와 달리 여기서는 `have`를 써도 원래 가정 `h`가 문맥에 남습니다.
그리고 이 책에서는 쓰지 않겠지만,
다시 한 번 컴퓨터 과학자식 패턴 매칭 구문도 볼 수 있습니다.

```
example {x y : ℝ} (h : x ≤ y ∧ x ≠ y) : ¬y ≤ x := by
 cases h
 case intro h₀ h₁ =>
 contrapose! h₁
 exact le_antisymm h₀ h₁

example {x y : ℝ} (h : x ≤ y ∧ x ≠ y) : ¬y ≤ x := by
 cases h
 next h₀ h₁ =>
 contrapose! h₁
 exact le_antisymm h₀ h₁

example {x y : ℝ} (h : x ≤ y ∧ x ≠ y) : ¬y ≤ x := by
 match h with
 | ⟨h₀, h₁⟩ =>
 contrapose! h₁
 exact le_antisymm h₀ h₁

```

존재 한정자를 사용하는 경우와 달리,
가정 `h : A ∧ B`의 두 성분의 증명은 `h.left`, `h.right` 또는 동등하게 `h.1`, `h.2`로도 꺼낼 수 있습니다.

```
example {x y : ℝ} (h : x ≤ y ∧ x ≠ y) : ¬y ≤ x := by
 intro h'
 apply h.right
 exact le_antisymm h.left h'

example {x y : ℝ} (h : x ≤ y ∧ x ≠ y) : ¬y ≤ x :=
 fun h' ↦ h.right (le_antisymm h.left h')

```

이 기법들을 이용해,
다음 명제를 여러 방식으로 증명해 보세요.

```
example {m n : ℕ} (h : m ∣ n ∧ m ≠ n) : m ∣ n ∧ ¬n ∣ m :=
 sorry

```

익명 생성자, `rintro`, `rcases`와 함께
`∃`와 `∧`를 중첩(nest)해서 사용할 수도 있습니다.

```
example : ∃ x : ℝ, 2 < x ∧ x < 4 :=
 ⟨5 / 2, by norm_num, by norm_num⟩

example (x y : ℝ) : (∃ z : ℝ, x < z ∧ z < y) → x < y := by
 rintro ⟨z, xltz, zlty⟩
 exact lt_trans xltz zlty

example (x y : ℝ) : (∃ z : ℝ, x < z ∧ z < y) → x < y :=
 fun ⟨z, xltz, zlty⟩ ↦ lt_trans xltz zlty

```

`use` 전술을 사용할 수도 있습니다.

```
example : ∃ x : ℝ, 2 < x ∧ x < 4 := by
 use 5 / 2
 constructor <;> norm_num

example : ∃ m n : ℕ, 4 < m ∧ m < n ∧ n < 10 ∧ Nat.Prime m ∧ Nat.Prime n := by
 use 5
 use 7
 norm_num

example {x y : ℝ} : x ≤ y ∧ x ≠ y → x ≤ y ∧ ¬y ≤ x := by
 rintro ⟨h₀, h₁⟩
 use h₀
 exact fun h' ↦ h₁ (le_antisymm h₀ h')

```

첫 번째 예제에서 `constructor` 뒤의 세미콜론(semicolon)은,
그 결과 생기는 두 목표 모두에 `norm_num` 전술을 적용하라는 뜻입니다.

Lean에서 `A ↔ B`는 *정의상* `(A → B) ∧ (B → A)`는 아닙니다.
하지만 그렇게 정의했어도 되었을 만큼,
실제로는 거의 비슷하게 동작합니다.
이미 `h : A ↔ B`에서 두 방향을 꺼낼 때 `h.mp`, `h.mpr` 또는 `h.1`, `h.2`를 쓸 수 있다는 것을 보았습니다.
`cases`와 그 친구들도 사용할 수 있습니다.
필요충분(iff) 명제를 증명할 때는,
논리곱을 증명할 때처럼 `constructor`나 꺾쇠괄호를 사용할 수 있습니다.

```
example {x y : ℝ} (h : x ≤ y) : ¬y ≤ x ↔ x ≠ y := by
 constructor
 · contrapose!
 rintro rfl
 rfl
 contrapose!
 exact le_antisymm h

example {x y : ℝ} (h : x ≤ y) : ¬y ≤ x ↔ x ≠ y :=
 ⟨fun h₀ h₁ ↦ h₀ (by rw [h₁]), fun h₀ h₁ ↦ h₀ (le_antisymm h h₁)⟩

```

마지막 증명 항은 상당히 난해합니다.
이런 식(expression)을 작성할 때는,
중간중간 밑줄(underscore)을 두어 Lean이 무엇을 기대하는지 확인할 수 있다는 점을 기억하세요.

방금 본 여러 기법과 도구를 사용해 다음을 증명해 보세요.

```
example {x y : ℝ} : x ≤ y ∧ ¬y ≤ x ↔ x ≤ y ∧ x ≠ y :=
 sorry

```

조금 더 흥미로운 연습문제로,
임의의 두 실수 `x`, `y`에 대해
`x^2 + y^2 = 0`일 필요충분조건이 `x = 0`이고 `y = 0`인 것임을 보여 보세요.
`linarith`, `pow_two_nonneg`, `pow_eq_zero`를 사용해
보조정리(auxiliary lemma) 하나를 먼저 증명하는 것을 권합니다.

```
theorem aux {x y : ℝ} (h : x ^ 2 + y ^ 2 = 0) : x = 0 :=
 have h' : x ^ 2 = 0 := by sorry
 pow_eq_zero h'

example (x y : ℝ) : x ^ 2 + y ^ 2 = 0 ↔ x = 0 ∧ y = 0 :=
 sorry

```

Lean에서 쌍함의(bi-implication)는 두 가지 얼굴을 가집니다.
한편으로는 논리곱처럼 다루어 두 방향을 따로 쓸 수 있고,
다른 한편으로는 명제들 사이의 반사적(reflexive), 대칭적(symmetric), 추이적(transitive) 관계로 간주됩니다.
그래서 `calc`나 `rw`와 함께 사용할 수도 있습니다.
명제를 동치인 형태로 재작성하는 것은 종종 편리합니다.
다음 예제에서는 `abs_lt`를 이용해 `|x| < y` 꼴을 `-y < x ∧ x < y`라는 동치 명제로 바꾸고,
그 다음 예제에서는 `Nat.dvd_gcd_iff`를 이용해 `m ∣ Nat.gcd n k`를 `m ∣ n ∧ m ∣ k`로 바꿉니다.

```
example (x : ℝ) : |x + 3| < 5 → -8 < x ∧ x < 2 := by
 rw [abs_lt]
 intro h
 constructor <;> linarith

example : 3 ∣ Nat.gcd 6 15 := by
 rw [Nat.dvd_gcd_iff]
 constructor <;> norm_num

```

이제 아래 정리(theorem)로 `rw`를 사용해,
부정(negation) 함수가 비감소(monotone) 함수가 아님을 짧게 증명해 보세요.
(`push_neg`는 정의를 자동으로 펼치지 않으므로,
정리 증명 안의 `rw [Monotone]`가 필요하다는 점에 유의하세요.)

```
theorem not_monotone_iff {f : ℝ → ℝ} : ¬Monotone f ↔ ∃ x y, x ≤ y ∧ f x > f y := by
 rw [Monotone]
 push_neg
 rfl

example : ¬Monotone fun x : ℝ ↦ -x := by
 sorry

```

이 절의 나머지 연습문제들은 논리곱(conjunction)과 쌍함의(bi-implication)를 더 연습하도록 설계되었습니다.
*부분순서(partial order)*는 추이적(transitive), 반사적(reflexive), 반대칭적(antisymmetric)인 이항 관계(binary relation)라는 점을 기억하세요.
그보다 더 약한 개념도 종종 등장합니다.
*전순서(preorder)*는 단지 반사적이고 추이적인 관계일 뿐입니다.
임의의 전순서 `≤`에 대해,
Lean은 대응하는 엄격 전순서(strict preorder)를 `a < b ↔ a ≤ b ∧ ¬ b ≤ a`로 공리화합니다.
`≤`가 부분순서라면 `a < b`가 `a ≤ b ∧ a ≠ b`와 동치임을 보여 보세요.

```
variable {α : Type*} [PartialOrder α]
variable (a b : α)

example : a < b ↔ a ≤ b ∧ a ≠ b := by
 rw [lt_iff_le_not_ge]
 sorry

```

논리 연산 이외에는,
`le_refl`과 `le_trans`만 있으면 충분합니다.
`≤`가 전순서(preorder)라고만 가정해도,
엄격 순서(strict order)가 비반사적(irreflexive)이고 추이적(transitive)임을 증명할 수 있음을 보여 보세요.
둘째 예제에서는 편의를 위해 `<`를 `≤`와 `¬`로 바꾸는 데 `rw` 대신 단순화기(simplifier)를 사용합니다.
단순화기에 대해서는 나중에 다시 돌아오겠지만,
여기서는 주어진 보조정리를 서로 다른 값으로 여러 번 인스턴스화해서 반복적으로 사용할 수 있다는 사실만 이용하고 있습니다.

```
variable {α : Type*} [Preorder α]
variable (a b c : α)

example : ¬a < a := by
 rw [lt_iff_le_not_ge]
 sorry

example : a < b → b < c → a < c := by
 simp only [lt_iff_le_not_ge]
 sorry

```

<a id="disjunction"></a>
## 3.5. 논리합(Disjunction)

논리합(disjunction) `A ∨ B`를 증명하는 정석적인 방법은
`A`를 증명하거나 `B`를 증명하는 것입니다.
`left` 전술은 `A`를 선택하고,
`right` 전술은 `B`를 선택합니다.

```
variable {x y : ℝ}

example (h : y > x ^ 2) : y > 0 ∨ y < -1 := by
 left
 linarith [pow_two_nonneg x]

example (h : -y > x ^ 2 + 1) : y > 0 ∨ y < -1 := by
 right
 linarith [pow_two_nonneg x]

```

“또는(or)”의 증명은 Lean이 어느 쪽 논리합항(disjunct)을 선택해야 하는지 추측해야 하므로,
익명 생성자(anonymous constructor)로는 만들 수 없습니다.
증명 항(proof term)을 쓸 때는,
대신 `Or.inl`과 `Or.inr`를 사용해 선택을 명시적으로 지정합니다.
여기서 `inl`은 “introduction left”,
`inr`는 “introduction right”의 약자입니다.

```
example (h : y > 0) : y > 0 ∨ y < -1 :=
 Or.inl h

example (h : y < -1) : y > 0 ∨ y < -1 :=
 Or.inr h

```

논리합을 한쪽만 증명해서 보인다는 것이 이상하게 느껴질 수도 있습니다.
실제로는 어느 경우가 성립하는지가,
가정과 데이터 안에 암묵적이거나 명시적으로 들어 있는 경우 나누기(case distinction)에 의해 결정되는 일이 많습니다.
`rcases` 전술은 `A ∨ B` 형태의 가정을 사용하는 데 도움이 됩니다.
논리곱이나 존재 한정자에 `rcases`를 사용할 때와 달리,
이 경우 `rcases`는 *두 개의 목표*를 만듭니다.
두 목표는 같은 결론(conclusion)을 가지지만,
첫 번째 분기(branch)에서는 `A`가 참이라고 가정하고,
두 번째 분기에서는 `B`가 참이라고 가정합니다.
즉 이름 그대로 `rcases`는 경우 나누기(proof by cases)를 수행하는 셈입니다.
언제나처럼 각 분기에서 가정에 어떤 이름을 붙일지도 우리가 지정할 수 있습니다.
다음 예제에서는 양쪽 분기 모두에 `h`라는 이름을 쓰라고 Lean에게 지시합니다.

```
example : x < |y| → x < y ∨ x < -y := by
 rcases le_or_gt 0 y with h | h
 · rw [abs_of_nonneg h]
 intro h; left; exact h
 · rw [abs_of_neg h]
 intro h; right; exact h

```

논리곱의 경우 패턴(pattern)이 `⟨h₀, h₁⟩`였는데,
논리합에서는 `h₀ | h₁`로 바뀐다는 점에 주목하세요.
첫 번째 패턴은 `h₀`와 `h₁`를 *둘 다* 담고 있는 데이터를 맞추는 것이고,
막대기(bar)가 들어간 두 번째 패턴은 `h₀` 또는 `h₁` 중 *하나*를 담고 있는 데이터를 맞춘다고 생각하면 됩니다.
이 경우 두 목표가 따로 생기므로,
각 분기에서 같은 이름 `h`를 사용하는 방식을 택했습니다.

절댓값 함수(absolute value function)는 정의상,
`x ≥ 0`이면 `|x| = x`임을 즉시 증명할 수 있도록 되어 있습니다
(`abs_of_nonneg` 정리).
또 `x < 0`이면 `|x| = -x`임도 즉시 증명할 수 있습니다
(`abs_of_neg`).
`le_or_gt 0 x`라는 식(expression)은 `0 ≤ x ∨ x < 0`을 주므로,
이 두 경우로 나눌 수 있게 해 줍니다.

Lean은 논리합에 대해서도 컴퓨터 과학자식 패턴 매칭(pattern matching) 구문을 지원합니다.
여기서는 `cases` 전술이 오히려 더 매력적일 수 있습니다.
각 `case`에 이름을 붙일 수 있고,
각 분기에서 도입되는 가정(hypothesis)의 이름을 그 가정이 실제로 쓰이는 곳 가까이에서 정할 수 있기 때문입니다.

```
example : x < |y| → x < y ∨ x < -y := by
 cases le_or_gt 0 y
 case inl h =>
 rw [abs_of_nonneg h]
 intro h; left; exact h
 case inr h =>
 rw [abs_of_neg h]
 intro h; right; exact h

```

`inl`, `inr`라는 이름은 각각 “intro left”, “intro right”의 약자입니다.
`case`를 사용하면 두 경우를 어느 순서로 증명해도 된다는 장점이 있습니다.
Lean이 태그(tag)를 사용해 관련 목표를 찾아 주기 때문입니다.
그 점이 중요하지 않다면 `next`, `match`, 심지어 패턴 매칭 `have`도 사용할 수 있습니다.

```
example : x < |y| → x < y ∨ x < -y := by
 cases le_or_gt 0 y
 next h =>
 rw [abs_of_nonneg h]
 intro h; left; exact h
 next h =>
 rw [abs_of_neg h]
 intro h; right; exact h

example : x < |y| → x < y ∨ x < -y := by
 match le_or_gt 0 y with
 | Or.inl h =>
 rw [abs_of_nonneg h]
 intro h; left; exact h
 | Or.inr h =>
 rw [abs_of_neg h]
 intro h; right; exact h

```

`match`의 경우에는 논리합을 증명하는 표준 생성자(constructor)의 전체 이름인 `Or.inl`, `Or.inr`를 써야 합니다.
이 교재에서는 논리합에 대한 경우 나누기에는 보통 `rcases`를 사용할 것입니다.

다음 코드 조각의 처음 두 정리를 사용하여,
삼각부등식(triangle inequality)을 증명해 보세요.
이 정리들은 Mathlib에서 쓰는 것과 같은 이름을 갖고 있습니다.

```
namespace MyAbs

theorem le_abs_self (x : ℝ) : x ≤ |x| := by
 sorry

theorem neg_le_abs_self (x : ℝ) : -x ≤ |x| := by
 sorry

theorem abs_add (x y : ℝ) : |x + y| ≤ |x| + |y| := by
 sorry

```

이 연습문제가 재미있었다면(말장난 의도 있습니다),
논리합을 더 연습할 다음 문제도 해 보세요.

```
theorem lt_abs : x < |y| ↔ x < y ∨ x < -y := by
 sorry

theorem abs_lt : |x| < y ↔ -y < x ∧ x < y := by
 sorry

```

중첩된 논리합(nested disjunction)에 대해서도 `rcases`, `rintro`를 사용할 수 있습니다.
이것이 실제로 여러 목표를 만드는 경우 나누기로 이어질 때는,
각 새 목표의 패턴을 세로 막대(vertical bar)로 구분합니다.

```
example {x : ℝ} (h : x ≠ 0) : x < 0 ∨ x > 0 := by
 rcases lt_trichotomy x 0 with xlt | xeq | xgt
 · left
 exact xlt
 · contradiction
 · right; exact xgt

```

패턴을 계속 중첩할 수도 있고,
등식을 대입하기 위해 `rfl` 키워드를 계속 사용할 수도 있습니다.

```
example {m n k : ℕ} (h : m ∣ n ∨ m ∣ k) : m ∣ n * k := by
 rcases h with ⟨a, rfl⟩ | ⟨b, rfl⟩
 · rw [mul_assoc]
 apply dvd_mul_right
 · rw [mul_comm, mul_assoc]
 apply dvd_mul_right

```

다음을 한 줄짜리(길긴 하지만) 증명으로 해낼 수 있는지 보세요.
`rcases`로 가정을 풀고 경우를 나눈 뒤,
세미콜론과 `linarith`를 사용해 각 분기를 마무리하면 됩니다.

```
example {z : ℝ} (h : ∃ x y, z = x ^ 2 + y ^ 2 ∨ z = x ^ 2 + y ^ 2 + 1) : z ≥ 0 := by
 sorry

```

실수(real number)에서는 등식 `x * y = 0`이
`x = 0` 또는 `y = 0`을 뜻합니다.
Mathlib에서 이 사실은 `eq_zero_or_eq_zero_of_mul_eq_zero`라는 이름으로 들어 있으며,
논리합이 자연스럽게 등장하는 또 하나의 좋은 예입니다.
이를 사용해 다음을 증명해 보세요.

```
example {x : ℝ} (h : x ^ 2 = 1) : x = 1 ∨ x = -1 := by
 sorry

example {x y : ℝ} (h : x ^ 2 = y ^ 2) : x = y ∨ x = -y := by
 sorry

```

계산을 도울 때 `ring` 전술을 쓸 수 있다는 점도 기억하세요.

임의의 환 `R`에서,
어떤 0이 아닌 `y`에 대해 `x y = 0`이 되는 원소 `x`를 *왼쪽 영인자(left zero divisor)*라고 하고,
어떤 0이 아닌 `y`에 대해 `y x = 0`이 되는 원소 `x`를 *오른쪽 영인자(right zero divisor)*라고 하며,
이 둘 중 하나인 원소를 그냥 *영인자(zero divisor)*라고 합니다.
정리 `eq_zero_or_eq_zero_of_mul_eq_zero`는
실수가 비자명한(nontrivial) 영인자를 갖지 않는다고 말합니다.
이 성질을 가진 가환환(commutative ring)을 *정역(integral domain)*이라고 합니다.
방금 위의 두 정리에 대한 여러분의 증명은,
임의의 정역에서도 똑같이 작동해야 합니다.

```
variable {R : Type*} [CommRing R] [IsDomain R]
variable (x y : R)

example (h : x ^ 2 = 1) : x = 1 ∨ x = -1 := by
 sorry

example (h : x ^ 2 = y ^ 2) : x = y ∨ x = -y := by
 sorry

```

사실 조심스럽게 하면,
첫 번째 정리는 곱셈의 가환성(commutativity)을 쓰지 않고도 증명할 수 있습니다.
그 경우에는 `CommRing` 대신 `Ring`만 가정하면 충분합니다.

증명 중에는 어떤 명제가 참인지 거짓인지에 따라 경우를 나누고 싶을 때가 있습니다.
임의의 명제 `P`에 대해
`em P : P ∨ ¬ P`를 사용할 수 있습니다.
`em`은 “excluded middle”, 즉 배중률(excluded middle)의 약자입니다.

```
example (P : Prop) : ¬¬P → P := by
 intro h
 cases em P
 · assumption
 · contradiction

```

또는 `by_cases` 전술을 사용할 수도 있습니다.

```
example (P : Prop) : ¬¬P → P := by
 intro h
 by_cases h' : P
 · assumption
 contradiction

```

`by_cases` 전술은 각 분기에서 도입되는 가정에 라벨(label)을 지정할 수 있게 해 줍니다.
이 예제에서는 한 분기에서 `h' : P`,
다른 분기에서 `h' : ¬ P`가 됩니다.
라벨을 생략하면 Lean은 기본적으로 `h`를 사용합니다.
이제 `by_cases`를 사용해 한 방향(direction)을 보이는 방식으로,
다음 동치(equivalence)를 증명해 보세요.

```
example (P Q : Prop) : P → Q ↔ ¬P ∨ Q := by
 sorry

```

## 3.6. 수열과 수렴(Sequences and Convergence)

이제 우리는 제법 실제 수학(real mathematics)을 할 만큼 충분한 기술을 갖추었습니다.
Lean에서는 실수 수열(sequence) `s₀, s₁, s₂, ...`를 함수 `s : ℕ → ℝ`로 표현할 수 있습니다.
이 수열이 어떤 수 `a`로 *수렴(converge)*한다고 말하는 것은,
모든 `ε > 0`에 대해 어떤 시점 이후로 수열이 계속 `a`의 `ε` 이내에 머문다는 뜻입니다.
즉 어떤 수 `N`이 있어서,
모든 `n ≥ N`에 대해 `|s_n - a| < ε`가 성립한다는 것입니다.
Lean에서는 이를 다음과 같이 쓸 수 있습니다.

```
def ConvergesTo (s : ℕ → ℝ) (a : ℝ) :=
 ∀ ε > 0, ∃ N, ∀ n ≥ N, |s n - a| < ε

```

표기 `∀ ε > 0, ...`는 `∀ ε, ε > 0 → ...`의 편리한 축약(abbreviation)이고,
마찬가지로 `∀ n ≥ N, ...`는 `∀ n, n ≥ N → ...`의 축약입니다.
또 `ε > 0`는 `0 < ε`,
`n ≥ N`은 `N ≤ n`으로 정의된다는 점도 기억하세요.

이 절에서는 수렴(convergence)의 몇 가지 성질을 증명할 것입니다.
그에 앞서 등식(equality)을 다루는 데 유용한 세 가지 전술을 소개하겠습니다.
첫째는 `ext` 전술입니다.
이 전술은 두 함수(function)가 같음을 증명하는 방법을 제공합니다.
실수에서 실수로 가는 함수 `f(x) = x + 1`, `g(x) = 1 + x`를 생각해 봅시다.
물론 `f = g`입니다.
모든 `x`에 대해 같은 값을 돌려주기 때문입니다.
`ext` 전술은 각 입력값(argument value)에서 함수값이 같음을 증명함으로써,
함수 사이의 등식을 증명하게 해 줍니다.

```
example : (fun x y : ℝ ↦ (x + y) ^ 2) = fun x y : ℝ ↦ x ^ 2 + 2 * x * y + y ^ 2 := by
 ext
 ring

```

나중에 `ext`가 실제로 더 일반적이라는 것도 보게 될 것이고,
나타나는 변수의 이름을 직접 지정할 수도 있습니다.
예를 들어 위 증명에서 `ext`를 `ext u v`로 바꾸어 보아도 좋습니다.
둘째는 `congr` 전술입니다.
이 전술은 두 식(expression) 사이의 등식을,
서로 다른 부분(part)을 맞추는 방식으로 증명할 수 있게 해 줍니다.

```
example (a b : ℝ) : |a| = |a - b + b| := by
 congr
 ring

```

여기서 `congr` 전술은 양변의 `abs`를 벗겨 내고,
이제 `a = a - b + b`를 증명하라는 목표를 남깁니다.

마지막으로 `convert` 전술은,
어떤 정리의 결론(conclusion)이 현재 목표와 아주 조금 어긋날 때 그 정리를 적용하는 데 사용합니다.
예를 들어 `1 < a`로부터 `a < a * a`를 증명하고 싶다고 합시다.
라이브러리 정리 `mul_lt_mul_right`를 사용하면 `1 * a < a * a`를 증명할 수 있습니다.
한 가지 방법은 목표를 거꾸로 재작성해서 그 형태로 만드는 것입니다.
대신 `convert`를 쓰면,
정리를 있는 그대로 적용한 뒤
목표와 맞추기 위해 필요한 등식들을 따로 증명하게 할 수 있습니다.

```
example {a : ℝ} (h : 1 < a) : a < a * a := by
 convert (mul_lt_mul_right _).2 h
 · rw [one_mul]
 exact lt_trans zero_lt_one h

```

이 예제는 또 하나의 유용한 요령을 보여 줍니다.
밑줄(underscore)이 들어 있는 식을 적용했을 때 Lean이 그것을 자동으로 채울 수 없으면,
그 부분을 그냥 또 하나의 목표(goal)로 남겨 줍니다.

다음은 상수 수열(constant sequence) `a, a, a, ...`가 항상 수렴한다는 것을 보여 줍니다.

```
theorem convergesTo_const (a : ℝ) : ConvergesTo (fun x : ℕ ↦ a) a := by
 intro ε εpos
 use 0
 intro n nge
 rw [sub_self, abs_zero]
 apply εpos

```

Lean에는 `simp`라는 전술도 있는데,
이는 `rw [sub_self, abs_zero]` 같은 단계를 일일이 손으로 수행하는 수고를 종종 줄여 줍니다.
이에 대해서는 곧 더 자세히 설명하겠습니다.

이제 조금 더 흥미로운 정리를 봅시다.
` s`가 `a`로 수렴하고 `t`가 `b`로 수렴하면,
`fun n ↦ s n + t n`은 `a + b`로 수렴한다는 것을 보이겠습니다.
형식 증명(formal proof)을 쓰기 전에,
손으로 쓰는 증명(pen-and-paper proof)을 머릿속에 분명히 그려 두는 것이 도움이 됩니다.
`ε > 0`이 주어지면,
가설(hypothesis)을 사용해 `s`가 어느 시점 이후 `a`의 `ε / 2` 이내에 들어가도록 하는 `Ns`와,
`t`가 어느 시점 이후 `b`의 `ε / 2` 이내에 들어가도록 하는 `Nt`를 얻는 것이 아이디어입니다.
그러면 `n`이 `Ns`, `Nt`의 최댓값(maximum)보다 크거나 같을 때,
수열 `fun n ↦ s n + t n`은 `a + b`의 `ε` 이내에 있어야 합니다.
다음 예제는 이 전략을 구현하기 시작한 것입니다.
어떻게 마무리할지 직접 시도해 보세요.

```
theorem convergesTo_add {s t : ℕ → ℝ} {a b : ℝ}
 (cs : ConvergesTo s a) (ct : ConvergesTo t b) :
 ConvergesTo (fun n ↦ s n + t n) (a + b) := by
 intro ε εpos
 dsimp -- 이 줄은 꼭 필요하지는 않지만 목표(goal)를 조금 정리해 준다.
 have ε2pos : 0 < ε / 2 := by linarith
 rcases cs (ε / 2) ε2pos with ⟨Ns, hs⟩
 rcases ct (ε / 2) ε2pos with ⟨Nt, ht⟩
 use max Ns Nt
 sorry

```

힌트로는 `le_of_max_le_left`, `le_of_max_le_right`를 쓸 수 있고,
`norm_num`은 `ε / 2 + ε / 2 = ε`를 증명해 줄 수 있습니다.
또 `|s n + t n - (a + b)|`가 `|(s n - a) + (t n - b)|`와 같다는 것을 보일 때
`congr` 전술을 사용하는 것이 도움이 됩니다.
그렇게 한 뒤에는 삼각부등식(triangle inequality)을 사용할 수 있습니다.
변수 `s`, `t`, `a`, `b`를 모두 암묵적(implicit)으로 표시한 이유는,
가설들로부터 추론될 수 있기 때문이라는 점도 주목하세요.

덧셈 대신 곱셈으로 같은 정리를 증명하는 일은 까다롭습니다.
그래서 먼저 몇 가지 보조 명제를 증명하며 접근하겠습니다.
다음 증명도 완성해 보세요.
이는 `s`가 `a`로 수렴하면,
`fun n ↦ c * s n`이 `c * a`로 수렴함을 보여 줍니다.
`c`가 0인지 아닌지에 따라 경우를 나누는 것이 유용합니다.
0인 경우는 이미 처리해 두었고,
`c`가 0이 아니라는 추가 가정 아래에서 결과를 증명하는 부분을 여러분에게 남겨 두었습니다.

```
theorem convergesTo_mul_const {s : ℕ → ℝ} {a : ℝ} (c : ℝ) (cs : ConvergesTo s a) :
 ConvergesTo (fun n ↦ c * s n) (c * a) := by
 by_cases h : c = 0
 · convert convergesTo_const 0
 · rw [h]
 ring
 rw [h]
 ring
 have acpos : 0 < |c| := abs_pos.mpr h
 sorry

```

다음 정리도 그 자체로 흥미롭습니다.
수렴하는 수열(convergent sequence)은 결국 절댓값 기준으로 유계(bound)라는 것을 보여 줍니다.
출발점은 이미 적어 두었으니,
마무리해 보세요.

```
theorem exists_abs_le_of_convergesTo {s : ℕ → ℝ} {a : ℝ} (cs : ConvergesTo s a) :
 ∃ N b, ∀ n, N ≤ n → |s n| < b := by
 rcases cs 1 zero_lt_one with ⟨N, h⟩
 use N, |a| + 1
 sorry

```

사실 이 정리는,
모든 `n`에 대해 성립하는 상계 `b`가 존재한다고 더 강하게 말하도록 강화할 수도 있습니다.
하지만 우리의 목적에는 이 버전으로도 충분하며,
이 절 끝에서 더 일반적으로도 같은 현상이 성립함을 보게 됩니다.

다음 보조정리(auxiliary theorem)는,
` s`가 `a`로 수렴하고 `t`가 `0`으로 수렴하면,
`fun n ↦ s n * t n`이 `0`으로 수렴한다는 것입니다.
이를 위해 앞의 정리를 사용해,
어떤 시점 `N₀` 이후에는 `s`를 절댓값으로 제한하는 상계 `B`를 찾습니다.
우리가 개략적으로 적어 둔 전략을 이해해 보고,
증명을 완성해 보세요.

```
theorem aux {s t : ℕ → ℝ} {a : ℝ} (cs : ConvergesTo s a) (ct : ConvergesTo t 0) :
 ConvergesTo (fun n ↦ s n * t n) 0 := by
 intro ε εpos
 dsimp
 rcases exists_abs_le_of_convergesTo cs with ⟨N₀, B, h₀⟩
 have Bpos : 0 < B := lt_of_le_of_lt (abs_nonneg _) (h₀ N₀ (le_refl _))
 have pos₀ : ε / B > 0 := div_pos εpos Bpos
 rcases ct _ pos₀ with ⟨N₁, h₁⟩
 sorry

```

여기까지 왔다면 축하합니다.
이제 우리의 정리까지 거의 다 왔습니다.
다음 증명은 마지막 단계를 완성합니다.

```
theorem convergesTo_mul {s t : ℕ → ℝ} {a b : ℝ}
 (cs : ConvergesTo s a) (ct : ConvergesTo t b) :
 ConvergesTo (fun n ↦ s n * t n) (a * b) := by
 have h₁ : ConvergesTo (fun n ↦ s n * (t n + -b)) 0 := by
 apply aux cs
 convert convergesTo_add ct (convergesTo_const (-b))
 ring
 have := convergesTo_add h₁ (convergesTo_mul_const b cs)
 convert convergesTo_add h₁ (convergesTo_mul_const b cs) using 1
 · ext; ring
 ring

```

또 다른 도전적인 연습문제로,
극한(limit)이 유일하다는 증명의 다음 개요를 채워 보세요.
(용감하다면 개요 자체를 지우고 처음부터 스스로 증명해 보아도 좋습니다.)

```
theorem convergesTo_unique {s : ℕ → ℝ} {a b : ℝ}
 (sa : ConvergesTo s a) (sb : ConvergesTo s b) :
 a = b := by
 by_contra abne
 have : |a - b| > 0 := by sorry
 let ε := |a - b| / 2
 have εpos : ε > 0 := by
 change |a - b| / 2 > 0
 linarith
 rcases sa ε εpos with ⟨Na, hNa⟩
 rcases sb ε εpos with ⟨Nb, hNb⟩
 let N := max Na Nb
 have absa : |s N - a| < ε := by sorry
 have absb : |s N - b| < ε := by sorry
 have : |a - b| < |a - b| := by sorry
 exact lt_irrefl _ this

```

이 절의 마지막으로,
우리의 증명들이 일반화될 수 있다는 점을 지적해 두겠습니다.
예를 들어 자연수(natural number)에 대해 사용한 성질은,
그 구조가 `min`, `max`를 가진 부분순서(partial order)를 이룬다는 점뿐입니다.
따라서 곳곳의 `ℕ`를 임의의 선형순서(linear order) `α`로 바꾸어도 모든 것이 그대로 작동함을 확인할 수 있습니다.

```
variable {α : Type*} [LinearOrder α]

def ConvergesTo' (s : α → ℝ) (a : ℝ) :=
 ∀ ε > 0, ∃ N, ∀ n ≥ N, |s n - a| < ε

```

[11.1절](C11_Topology.html#filters)에서는,
Mathlib이 훨씬 더 일반적인 방식으로 수렴(convergence)을 다루는 장치를 가지고 있음을 보게 됩니다.
이는 정의역(domain)과 공역(codomain)의 구체적 특징을 추상화할 뿐 아니라,
서로 다른 종류의 수렴 자체도 추상화합니다.
