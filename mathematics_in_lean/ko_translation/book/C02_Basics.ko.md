# 2. 기초(Basics)

이 장의 목적은 Lean에서 수학적 추론(mathematical reasoning)의 기본 요소(nuts and bolts),
즉 계산(calculating), 보조정리(lemma)와 정리(theorem)의 적용,
그리고 일반적 구조(generic structure)에 대한 추론을 소개하는 데 있습니다.

## 2.1. 계산(Calculating)

우리는 보통 수학적 계산(mathematical calculation)을 수행할 때
그것을 증명(proof)이라고 생각하지는 않습니다.
하지만 Lean이 요구하듯 계산의 각 단계를 정당화(justify)하면,
그 전체 결과는 계산의 왼쪽 항(left-hand side)이 오른쪽 항(right-hand side)과 같다는 사실의 증명이 됩니다.

Lean에서는 정리(theorem)를 진술하는 것이 곧 목표(goal)를 진술하는 것과 같습니다.
즉, 그 정리를 증명하겠다는 목표를 세우는 것입니다.
Lean은 재작성 전술(rewriting tactic) `rw`를 제공하는데,
이 전술은 목표(goal) 안에서 항등식(identity)의 왼쪽을 오른쪽으로 바꾸어 줍니다.
`a`, `b`, `c`가 실수(real number)라면,
`mul_assoc a b c`는 `a * b * c = a * (b * c)`라는 항등식이고,
`mul_comm a b`는 `a * b = b * a`라는 항등식입니다.
Lean에는 보통 이런 사실을 명시적으로 언급하지 않아도 되는 자동화(automation)가 있지만,
설명을 위해서는 이런 정리들을 직접 보는 것이 유익합니다.
Lean에서는 곱셈(multiplication)이 왼쪽 결합(left-associative)이므로,
`mul_assoc`의 왼쪽 항은 `(a * b) * c`라고 써도 됩니다.
하지만 Lean의 표기 관습(notational convention)을 의식해서,
Lean이 괄호(parenthesis)를 생략하는 곳에서는 우리도 생략하는 것이 대체로 좋은 스타일(style)입니다.

`rw`를 직접 써 봅시다.

```
example (a b c : ℝ) : a * b * c = b * (a * c) := by
 rw [mul_comm a b]
 rw [mul_assoc b a c]

```

연관된 예제 파일의 맨 앞 `import` 줄은
Mathlib에서 실수(real number) 이론과 유용한 자동화(automation)를 가져옵니다(import).
간결함(brevity)을 위해,
교재 본문에서는 이런 정보들을 보통 생략합니다.

무슨 일이 일어나는지 보기 위해 자유롭게 내용을 바꾸어 보세요.
VS Code에서는 `ℝ` 문자를 `\R` 또는 `\real`로 입력할 수 있습니다.
공백(space)이나 탭(tab) 키를 누르기 전까지는 기호(symbol)가 나타나지 않습니다.
Lean 파일을 읽다가 기호 위에 마우스를 올리면,
VS Code가 그 기호를 입력하는 데 사용할 수 있는 문법(syntax)을 보여 줍니다.
사용 가능한 모든 축약(abbreviation)을 보고 싶다면 Ctrl-Shift-P를 누른 뒤
`Lean 4: Show Unicode Input Abbreviations` 명령에 접근하기 위해 `abbreviations`를 입력하면 됩니다.
키보드에서 역슬래시(backslash)를 입력하기 어렵다면,
`lean4.input.leader` 설정을 바꾸어 선행 문자(leading character)를 변경할 수 있습니다.

커서(cursor)가 전술 증명(tactic proof)의 중간에 놓여 있으면,
Lean은 *Lean Infoview* 창에서 현재 *증명 상태(proof state)*를 보여 줍니다.
증명의 각 단계를 지나 커서를 옮길 때마다,
상태(state)가 어떻게 바뀌는지 볼 수 있습니다.
Lean의 전형적인 증명 상태는 다음과 같이 생길 수 있습니다.

```
1 goal
x y : ℕ,
h₁ : Prime x,
h₂ : ¬Even x,
h₃ : y > x
⊢ y ≥ 4

```

`⊢`로 시작하는 줄 이전의 줄들은 *문맥(context)*을 나타냅니다.
즉, 현재 사용 가능한 객체(object)와 가정(assumption)입니다.
이 예제에는 자연수(natural number)인 `x`, `y`라는 두 객체가 있고,
`h₁`, `h₂`, `h₃`라는 이름이 붙은 세 개의 가정도 있습니다.
Lean에서는 문맥(context)에 있는 모든 항목에 식별자(identifier)가 붙습니다.
이 아래첨자(subscript)가 붙은 라벨(label)은 `h\1`, `h\2`, `h\3`처럼 입력할 수 있지만,
합법적인 식별자라면 무엇이든 괜찮습니다.
예를 들어 `h1`, `h2`, `h3`를 써도 되고,
`foo`, `bar`, `baz`를 써도 됩니다.
마지막 줄은 *목표(goal)*, 즉 증명해야 할 사실(fact)을 나타냅니다.
어떤 사람들은 증명해야 할 사실을 *타깃(target)*이라 부르고,
문맥과 타깃을 합친 전체를 *목표(goal)*라고 부르기도 합니다.
실제로는 의도된 의미가 대개 분명합니다.

이제 다음 항등식(identity)들을 증명해 보세요.
각 경우 `sorry`를 전술 증명(tactic proof)으로 바꾸면 됩니다.
`rw` 전술에서는 왼쪽 화살표(left arrow) `\l`을 사용해 항등식(identity)을 뒤집을 수 있습니다.
예를 들어 `rw [← mul_assoc a b c]`는
현재 목표에서 `a * (b * c)`를 `a * b * c`로 바꿉니다.
이때 왼쪽 화살표는 `mul_assoc`가 제공하는 항등식에서 오른쪽에서 왼쪽으로 간다는 뜻일 뿐,
목표(goal)의 왼쪽이나 오른쪽과는 관계가 없다는 점에 유의하세요.

```
example (a b c : ℝ) : c * b * a = b * (a * c) := by
 sorry

example (a b c : ℝ) : a * (b * c) = b * (a * c) := by
 sorry

```

`mul_assoc`, `mul_comm` 같은 항등식(identity)은 인자(argument) 없이도 사용할 수 있습니다.
이 경우 재작성 전술(rewrite tactic)은 목표(goal) 안의 식(expression) 가운데
왼쪽 항과 일치하는 첫 번째 패턴(pattern)을 찾아 바꿉니다.

```
example (a b c : ℝ) : a * b * c = b * c * a := by
 rw [mul_assoc]
 rw [mul_comm]

```

또한 *부분적(partial)* 정보만 줄 수도 있습니다.
예를 들어 `mul_comm a`는 `a * ?` 형태의 아무 패턴이나 찾아서
`? * a`로 바꿉니다.
다음 예제들 중 첫 번째는 인자를 전혀 주지 않고,
두 번째는 인자 하나만 주어 풀어 보세요.

```
example (a b c : ℝ) : a * (b * c) = b * (c * a) := by
 sorry

example (a b c : ℝ) : a * (b * c) = b * (a * c) := by
 sorry

```

`rw`는 지역 문맥(local context)에 있는 사실(fact)에도 사용할 수 있습니다.

```
example (a b c d e f : ℝ) (h : a * b = c * d) (h' : e = f) : a * (b * e) = c * (d * f) := by
 rw [h']
 rw [← mul_assoc]
 rw [h]
 rw [mul_assoc]

```

다음 문제도 풀어 보세요.
두 번째 문제에서는 정리(theorem) `sub_self`를 사용할 수 있습니다.

```
example (a b c d e f : ℝ) (h : b * c = e * f) : a * b * c * d = a * e * f * d := by
 sorry

example (a b c d : ℝ) (hyp : c = b * a - d) (hyp' : d = a * b) : c = 0 := by
 sorry

```

대괄호(square bracket) 안에 관련 항등식(identity)을 쉼표(comma)로 나열하면,
여러 재작성(rewrite)을 한 명령(command)으로 수행할 수도 있습니다.

```
example (a b c d e f : ℝ) (h : a * b = c * d) (h' : e = f) : a * (b * e) = c * (d * f) := by
 rw [h', ← mul_assoc, h, mul_assoc]

```

이 경우에도 재작성 목록(list)에서 쉼표 뒤에 커서를 두면,
점진적 진행 상황(incremental progress)을 계속 확인할 수 있습니다.

또 다른 요령은, 예제(example)나 정리(theorem) 바깥에서
변수(variable)를 한 번에 선언(declare)하는 것입니다.
그러면 Lean이 그것들을 자동으로 포함해 줍니다.

```
variable (a b c d e f : ℝ)

example (h : a * b = c * d) (h' : e = f) : a * (b * e) = c * (d * f) := by
 rw [h', ← mul_assoc, h, mul_assoc]

```

위 증명의 시작 부분에서 전술 상태(tactic state)를 살펴보면,
Lean이 실제로 모든 변수를 포함했다는 것을 확인할 수 있습니다.
`section ... end` 블록(block)에 넣으면
그 선언(declaration)의 범위(scope)를 제한할 수 있습니다.
마지막으로, 서론에서 보았듯 Lean에는
식(expression)의 타입(type)을 확인하는 명령(command)이 있습니다.

```
section
variable (a b c : ℝ)

#check a
#check a + b
#check (a : ℝ)
#check mul_comm a b
#check (mul_comm a b : a * b = b * a)
#check mul_assoc c a b
#check mul_comm a
#check mul_comm

end

```

`#check` 명령은 객체(object)와 사실(fact) 모두에 대해 작동합니다.
`#check a`에 대해 Lean은 `a`의 타입(type)이 `ℝ`라고 보고합니다.
`#check mul_comm a b`에 대해서는,
`mul_comm a b`가 `a * b = b * a`라는 사실의 증명(proof)이라고 알려 줍니다.
`#check (a : ℝ)` 명령은 `a`의 타입이 `ℝ`라는 우리의 기대를 명시하는 것이고,
그렇지 않으면 Lean이 오류(error)를 발생시킵니다.
마지막 세 개의 `#check` 명령 출력은 나중에 설명하겠지만,
그동안 직접 살펴보고 자신만의 `#check` 명령을 실험해 보아도 좋습니다.

예제를 몇 개 더 해 봅시다.
정리(theorem) `two_mul a`는 `2 * a = a + a`라고 말합니다.
정리 `add_mul`, `mul_add`는 곱셈의 덧셈에 대한 분배법칙(distributivity)을 나타내고,
정리 `add_assoc`는 덧셈의 결합법칙(associativity)을 나타냅니다.
정확한 진술(statement)은 `#check` 명령으로 확인해 보세요.

```
example : (a + b) * (a + b) = a * a + 2 * (a * b) + b * b := by
 rw [mul_add, add_mul, add_mul]
 rw [← add_assoc, add_assoc (a * a)]
 rw [mul_comm b a, ← two_mul]

```

이 증명은 편집기(editor) 안에서 한 단계씩 따라가면 이해할 수 있지만,
그 자체만으로는 읽기 어렵습니다.
Lean은 이런 종류의 증명을 더 구조적으로 작성할 수 있도록
`calc` 키워드(keyword)를 제공합니다.

```
example : (a + b) * (a + b) = a * a + 2 * (a * b) + b * b :=
 calc
 (a + b) * (a + b) = a * a + b * a + (a * b + b * b) := by
 rw [mul_add, add_mul, add_mul]
 _ = a * a + (b * a + a * b) + b * b := by
 rw [← add_assoc, add_assoc (a * a)]
 _ = a * a + 2 * (a * b) + b * b := by
 rw [mul_comm b a, ← two_mul]

```

증명이 `by`로 시작하지 않는다는 점에 주목하세요.
`calc`로 시작하는 식(expression)은 *증명 항(proof term)*입니다.
`calc` 식은 전술 증명(tactic proof) 안에서도 사용할 수 있지만,
그 경우 Lean은 그 결과로 만들어진 증명 항을 사용해 목표(goal)를 해결하라는 지시로 해석합니다.
`calc` 문법(syntax)은 다소 예민합니다.
밑줄(underscore)과 정당화(justification)는 위 형식을 따라야 합니다.
Lean은 들여쓰기(indentation)를 이용해
전술 블록(tactic block)이나 `calc` 블록이 어디서 시작하고 끝나는지 판단하므로,
위 증명에서 들여쓰기를 바꾸어 보며 어떤 일이 일어나는지 확인해 보세요.

`calc` 증명을 작성하는 한 가지 방법은,
먼저 각 단계의 정당화(justification)에 `sorry`를 넣어 개요(outline)를 만들고,
Lean이 그 표현식을 일단 받아들이는지 확인한 뒤,
각 단계를 전술(tactic)로 채워 넣는 것입니다.

```
example : (a + b) * (a + b) = a * a + 2 * (a * b) + b * b :=
 calc
 (a + b) * (a + b) = a * a + b * a + (a * b + b * b) := by
 sorry
 _ = a * a + (b * a + a * b) + b * b := by
 sorry
 _ = a * a + 2 * (a * b) + b * b := by
 sorry

```

다음 항등식(identity)은 순수한 `rw` 증명과,
더 구조화된 `calc` 증명 두 방식으로 모두 증명해 보세요.

```
example : (a + b) * (c + d) = a * c + a * d + b * c + b * d := by
 sorry

```

다음 연습문제(exercise)는 조금 더 어렵습니다.
아래 나열된 정리(theorem)들을 사용할 수 있습니다.

```
example (a b : ℝ) : (a + b) * (a - b) = a ^ 2 - b ^ 2 := by
 sorry

#check pow_two a
#check mul_sub a b c
#check add_mul a b c
#check add_sub a b c
#check sub_sub a b c
#check add_zero a

```

문맥(context)에 있는 가정(assumption) 안에서도 재작성(rewrite)을 수행할 수 있습니다.
예를 들어 `rw [mul_comm a b] at hyp`는
가정 `hyp` 안의 `a * b`를 `b * a`로 바꿉니다.

```
example (a b c d : ℝ) (hyp : c = d * a + b) (hyp' : b = a * d) : c = 2 * a * d := by
 rw [hyp'] at hyp
 rw [mul_comm d a] at hyp
 rw [← two_mul (a * d)] at hyp
 rw [← mul_assoc 2 a d] at hyp
 exact hyp

```

마지막 단계에서 `exact` 전술(tactic)이 `hyp`를 사용해 목표(goal)를 해결할 수 있는 이유는,
그 시점에서 `hyp`가 목표와 정확히 일치하기 때문입니다.

이 절의 마지막으로,
Mathlib은 `ring` 전술(tactic)이라는 유용한 자동화 도구를 제공합니다.
이 전술은 국소 가정(local assumption)을 사용하지 않고,
오직 환 공리(ring axiom)만으로 따라 나오는 임의의 가환환(commutative ring) 항등식(identity)을 증명하도록 설계되었습니다.

```
example : c * b * a = b * (a * c) := by
 ring

example : (a + b) * (a + b) = a * a + 2 * (a * b) + b * b := by
 ring

example : (a + b) * (a - b) = a ^ 2 - b ^ 2 := by
 ring

example (hyp : c = d * a + b) (hyp' : b = a * d) : c = 2 * a * d := by
 rw [hyp, hyp']
 ring

```

`ring` 전술은 `Mathlib.Data.Real.Basic`를 가져올 때 간접적으로 함께 import되지만,
다음 절에서 보겠듯이 실수(real number) 이외의 구조(structure)에 대한 계산에도 사용할 수 있습니다.
원한다면 `import Mathlib.Tactic` 명령으로 명시적으로 가져올 수도 있습니다.
다른 흔한 대수 구조(algebraic structure)를 위한 유사한 전술도 뒤에서 보게 됩니다.

`rw`에는 `nth_rw`라는 변형(variation)도 있는데,
이것을 사용하면 목표(goal) 안의 특정 출현(occurrence)만 선택해 바꿀 수 있습니다.
가능한 일치(match)는 1부터 번호가 매겨지므로,
다음 예제에서 `nth_rw 2 [h]`는 두 번째 `a + b`를 `c`로 바꿉니다.

```
example (a b c : ℕ) (h : a + b = c) : (a + b) * (a + b) = a * c + b * c := by
 nth_rw 2 [h]
 rw [add_mul]

```

## 2.2. 대수 구조에서 항등식 증명하기(Proving Identities in Algebraic Structures)

수학적으로 환(ring)은 객체(object)들의 모임(collection) `R`,
연산(operation) `+`, `×`, 상수(constant) `0`, `1`,
그리고 `x ↦ -x`라는 연산을 갖춘 구조(structure)로서 다음을 만족합니다.

* `R`은 `+`에 대해 *아벨 군(abelian group)*을 이루며,
  `0`은 덧셈 항등원(additive identity)이고 음수화(negation)는 역원(inverse)입니다.

* 곱셈(multiplication)은 항등원(identity) `1`을 갖는 결합적(associative) 연산이며,
  덧셈(addition)에 대해 분배(distribute)됩니다.

Lean에서는 이 객체들의 모임을 *타입(type)* `R`으로 표현합니다.
환 공리(ring axiom)는 다음과 같습니다.

```
variable (R : Type*) [Ring R]

#check (add_assoc : ∀ a b c : R, a + b + c = a + (b + c))
#check (add_comm : ∀ a b : R, a + b = b + a)
#check (zero_add : ∀ a : R, 0 + a = a)
#check (neg_add_cancel : ∀ a : R, -a + a = 0)
#check (mul_assoc : ∀ a b c : R, a * b * c = a * (b * c))
#check (mul_one : ∀ a : R, a * 1 = a)
#check (one_mul : ∀ a : R, 1 * a = a)
#check (mul_add : ∀ a b c : R, a * (b + c) = a * b + a * c)
#check (add_mul : ∀ a b c : R, (a + b) * c = a * c + b * c)

```

첫 줄의 대괄호(square bracket)에 대해서는 뒤에서 더 배우게 되겠지만,
지금은 이 선언(declaration)이 타입(type) `R`과,
`R` 위의 환 구조(ring structure)를 우리에게 제공한다고만 이해해도 충분합니다.
그러면 Lean은 `R`의 원소(element)에 대해 일반적인 환 표기(generic ring notation)를 사용할 수 있게 하고,
환에 관한 정리(theorem) 라이브러리를 활용할 수 있게 합니다.

정리(theorem) 이름들 가운데 일부는 이미 익숙할 것입니다.
지난 절에서 실수(real number)에 대해 계산할 때 사용했던 바로 그 이름들이기 때문입니다.
Lean은 자연수(natural number)나 정수(integer) 같은 구체적 수학 구조(concrete mathematical structure)에 대해서만 아니라,
공리적으로 특징지어진 환(ring) 같은 추상 구조(abstract structure)에 대해서도 강력합니다.
더 나아가 Lean은 추상 구조와 구체 구조 모두에 대해 *일반적 추론(generic reasoning)*을 지원하며,
적절한 인스턴스(instance)를 인식하도록 훈련되어 있습니다.
그래서 환에 대한 어떤 정리든 정수 `ℤ`, 유리수 `ℚ`, 복소수 `ℂ` 같은 구체적 환(concrete ring)에 적용할 수 있습니다.
또한 순서환(ordered ring)이나 체(field)처럼
환을 확장(extend)하는 추상 구조의 임의의 인스턴스에도 적용할 수 있습니다.

하지만 실수(real number)의 중요한 성질이 모두 임의의 환(arbitrary ring)에서 성립하는 것은 아닙니다.
예를 들어 실수에서의 곱셈은 가환적(commutative)이지만,
일반적인 환에서는 그렇지 않습니다.
선형대수학(linear algebra)을 배운 적이 있다면,
각 `n`에 대해 실수 `n × n` 행렬(matrix)들이
보통 가환성이 성립하지 않는 환을 이룬다는 것을 알 것입니다.
반면 `R`을 *가환환(commutative ring)*으로 선언하면,
지난 절의 정리(theorem)들은 `ℝ`를 `R`로 바꾸어도 모두 계속 성립합니다.

```
variable (R : Type*) [CommRing R]
variable (a b c d : R)

example : c * b * a = b * (a * c) := by ring

example : (a + b) * (a + b) = a * a + 2 * (a * b) + b * b := by ring

example : (a + b) * (a - b) = a ^ 2 - b ^ 2 := by ring

example (hyp : c = d * a + b) (hyp' : b = a * d) : c = 2 * a * d := by
 rw [hyp, hyp']
 ring

```

다른 모든 증명도 바뀌지 않은 채 그대로 통과한다는 것은 직접 확인해 보기 바랍니다.
`by ring`, `by linarith`, `by sorry`처럼 증명이 짧을 때는,
`by`와 같은 줄에 써도 흔하고 허용되는 스타일(style)입니다.
좋은 증명 작성 스타일(proof-writing style)은
간결함(concision)과 가독성(readability) 사이의 균형을 잡아야 합니다.

이 절의 목표는 지난 절에서 익힌 기술(skill)을 강화하고,
그것을 환(ring)에 대한 공리적 추론(axiomatic reasoning)에 적용하는 것입니다.
우리는 위에 나열한 공리(axiom)에서 출발하여,
그로부터 다른 사실(fact)을 유도(derive)할 것입니다.
우리가 증명하는 사실들 대부분은 이미 Mathlib에 들어 있습니다.
라이브러리 내용(contents)과 이름 짓기 관례(naming convention)를 익히는 데 도움이 되도록,
여기서는 우리가 증명한 버전에도 같은 이름을 붙이겠습니다.

Lean은 프로그래밍 언어(programming language)와 비슷한 조직 메커니즘(organizational mechanism)을 제공합니다.
정의(definition)나 정리(theorem) `foo`가 *네임스페이스(namespace)* `bar` 안에 도입(introduce)되면,
전체 이름(full name)은 `bar.foo`가 됩니다.
나중에 `open bar` 명령으로 그 네임스페이스를 *연다(open)*면,
짧은 이름 `foo`를 사용할 수 있습니다.
이름 충돌(name clash)로 인한 오류(error)를 피하기 위해,
다음 예제에서는 라이브러리 정리들의 우리 버전을
`MyRing.`이라는 새로운 네임스페이스에 넣겠습니다.

다음 예제는 `add_zero`와 `add_neg_cancel`이
환 공리(ring axiom)로 꼭 필요하지 않음을 보여 줍니다.
나머지 공리들로부터 유도되기 때문입니다.

```
namespace MyRing
variable {R : Type*} [Ring R]

theorem add_zero (a : R) : a + 0 = a := by rw [add_comm, zero_add]

theorem add_neg_cancel (a : R) : a + -a = 0 := by rw [add_comm, neg_add_cancel]

#check MyRing.add_zero
#check add_zero

end MyRing

```

이것의 효과는,
라이브러리 안의 정리(theorem)를 잠시 다시 증명한 뒤,
그다음에는 다시 라이브러리 버전을 계속 사용할 수 있다는 것입니다.
하지만 속임수는 쓰지 마세요.
뒤따르는 연습문제(exercise)에서는,
이 절의 앞부분에서 이미 증명한 환에 관한 일반 사실(general fact)만 사용하도록 주의하세요.

(세심하게 보고 있었다면,
`(R : Type*)`의 둥근 괄호(round bracket)를
`{R : Type*}`의 중괄호(curly bracket)로 바꾸었다는 점을 눈치챘을 것입니다.
이것은 `R`을 *암묵적 인자(implicit argument)*로 선언한 것입니다.
잠시 후 그 의미를 설명하겠지만,
그동안은 너무 걱정하지 않아도 됩니다.)

다음은 유용한 정리(theorem)입니다.

```
theorem neg_add_cancel_left (a b : R) : -a + (a + b) = b := by
 rw [← add_assoc, neg_add_cancel, zero_add]

```

이 정리의 대응 버전(companion version)을 증명해 보세요.

```
theorem add_neg_cancel_right (a b : R) : a + b + -b = a := by
 sorry

```

이것들을 사용하여 다음을 증명하세요.

```
theorem add_left_cancel {a b c : R} (h : a + b = a + c) : b = c := by
 sorry

theorem add_right_cancel {a b c : R} (h : a + b = c + b) : a = c := by
 sorry

```

충분히 계획을 세우면,
각 정리는 세 번의 재작성(rewrite)만으로도 증명할 수 있습니다.

이제 중괄호(curly bracket)의 의미를 설명하겠습니다.
문맥(context)에 `a`, `b`, `c`와 가정 `h : a + b = a + c`가 있고,
거기서 `b = c`를 결론(conclusion)으로 얻고 싶다고 합시다.
Lean에서는 정리(theorem)를 객체(object)에 적용하는 것과 똑같이
가정(hypothesis)과 사실(fact)에도 적용할 수 있으므로,
처음에는 `add_left_cancel a b c h`가 `b = c`의 증명(proof)일 것이라고 생각할 수 있습니다.
하지만 `h` 자체가 우리가 염두에 둔 객체가 `a`, `b`, `c`임을 분명히 말해 주고 있으므로,
이를 모두 명시적으로 쓰는 것은 중복(redundant)입니다.
이 경우에는 몇 글자 더 입력하는 것이 큰 부담은 아니지만,
보다 복잡한 식(expression)에 `add_left_cancel`을 적용하려 한다면
그 식을 매번 쓰는 것은 번거로울 것입니다.
이럴 때 Lean은 어떤 인자를 *암묵적(implicit)*으로 표시하게 해 주는데,
이는 그 인자를 생략하고 나중 인자나 가정으로부터 추론(infer)하라는 뜻입니다.
`{a b c : R}`의 중괄호가 바로 그 역할을 합니다.
따라서 위 정리의 진술 아래에서는,
올바른 식은 단순히 `add_left_cancel h`입니다.

이를 보여 주기 위해,
`a * 0 = 0`이 환 공리(ring axiom)로부터 따라 나옴을 증명해 봅시다.

```
theorem mul_zero (a : R) : a * 0 = 0 := by
 have h : a * 0 + a * 0 = a * 0 + 0 := by
 rw [← mul_add, add_zero, add_zero]
 rw [add_left_cancel h]

```

여기서는 새로운 요령을 사용했습니다.
증명을 한 단계씩 따라가 보면 무슨 일이 일어나는지 볼 수 있습니다.
`have` 전술(tactic)은 새로운 목표(goal)
`a * 0 + a * 0 = a * 0 + 0`를 도입(introduce)하는데,
그 문맥(context)은 원래 목표와 같습니다.
다음 줄이 들여쓰기되어 있다는 사실은,
Lean이 이 새 목표를 증명하기 위한 전술 블록(tactic block)을 기대하고 있음을 뜻합니다.
그래서 들여쓰기(indentation)는 모듈식(modular) 증명 스타일을 촉진합니다.
들여쓰기된 부분증명(subproof)이 `have`가 도입한 목표를 해결하는 것입니다.
그다음에는 다시 원래 목표를 증명하는 상태로 돌아오지만,
이제 새로운 가정 `h`가 추가되어 있습니다.
한번 증명했으므로 이제 자유롭게 사용할 수 있는 것입니다.
이 시점에서 목표(goal)는 정확히 `add_left_cancel h`의 결과와 같습니다.

같은 방식으로 `apply add_left_cancel h` 또는 `exact add_left_cancel h`로도
증명을 마칠 수 있었습니다.
`exact` 전술은 인자로 현재 목표를 완전히 증명하는 증명 항(proof term)을 받으며,
추가 목표를 만들지 않습니다.
`apply` 전술은 그 변형(variant)으로,
인자가 반드시 완전한 증명일 필요는 없습니다.
부족한 부분은 Lean이 자동으로 추론하거나,
새로운 목표(new goal)로 남깁니다.
기술적으로는 `exact`가 `apply`보다 약하므로 중복처럼 보일 수 있지만,
사람 독자에게 증명 스크립트(proof script)를 조금 더 분명하게 보여 주고,
라이브러리(library)가 변할 때 유지보수(maintain)하기 쉽게 해 줍니다.

곱셈(multiplication)은 가환적(commutative)이라고 가정하지 않았으므로,
다음 정리도 약간의 노력이 필요합니다.

```
theorem zero_mul (a : R) : 0 * a = 0 := by
 sorry

```

이제 다음 연습문제에서 각 `sorry`도
증명(proof)으로 바꿀 수 있어야 합니다.
여전히 이 절에서 확립한 환에 관한 사실만 사용하세요.

```
theorem neg_eq_of_add_eq_zero {a b : R} (h : a + b = 0) : -a = b := by
 sorry

theorem eq_neg_of_add_eq_zero {a b : R} (h : a + b = 0) : a = -b := by
 sorry

theorem neg_zero : (-0 : R) = 0 := by
 apply neg_eq_of_add_eq_zero
 rw [add_zero]

theorem neg_neg (a : R) : - -a = a := by
 sorry

```

세 번째 정리에서 `0` 대신 `(-0 : R)`라는 주석(annotation)을 써야 했던 이유는,
`R`을 지정하지 않으면 Lean이 우리가 어느 `0`을 뜻하는지 추론할 수 없기 때문입니다.
기본값(default)으로는 자연수(natural number)의 `0`로 해석됩니다.

Lean에서는 환(ring)에서의 뺄셈(subtraction)이
가법 역원(additive inverse)을 더하는 것과 같다는 사실을 증명할 수 있습니다.

```
example (a b : R) : a - b = a + -b :=
 sub_eq_add_neg a b

```

실수(real number)에서는 이것이 *정의(definition)* 자체입니다.

```
example (a b : ℝ) : a - b = a + -b :=
 rfl

example (a b : ℝ) : a - b = a + -b := by
 rfl

```

증명 항(proof term) `rfl`은 “reflexivity”의 줄임말입니다.
이를 `a - b = a + -b`의 증명으로 제시하면,
Lean은 정의(definition)를 펼쳐(unfold) 양변이 같은 것임을 인식합니다.
`rfl` 전술도 같은 일을 합니다.
이것은 Lean의 기저 논리(underlying logic)에서 말하는 *정의적 동등성(definitional equality)*의 한 예입니다.
이는 `sub_eq_add_neg`로 재작성(rewrite)하여 `a - b`를 `a + -b`로 바꿀 수 있을 뿐 아니라,
어떤 문맥에서는 실수(real number)를 다루는 동안
양변을 서로 바꾸어 써도 된다는 뜻입니다.
예를 들어 이제 여러분은 지난 절의 정리 `self_sub`를 증명할 만큼 충분한 정보를 가지고 있습니다.

```
theorem self_sub (a : R) : a - a = 0 := by
 sorry

```

이 정리를 `rw`로 증명할 수 있음을 보여 보세요.
또한 임의의 환 `R` 대신 실수(real number)를 넣으면,
`apply` 또는 `exact`만으로도 증명할 수 있습니다.

Lean은 임의의 환에서 `1 + 1 = 2`가 성립한다는 것을 알고 있습니다.
약간의 노력만 더하면,
지난 절의 정리 `two_mul`도 증명할 수 있습니다.

```
theorem one_add_one_eq_two : 1 + 1 = (2 : R) := by
 norm_num

theorem two_mul (a : R) : 2 * a = a + a := by
 sorry

```

이 절의 마지막으로,
위에서 확립한 덧셈(addition)과 음수화(negation)에 관한 사실들 가운데 일부는
환 공리(ring axiom) 전체의 힘을 필요로 하지 않으며,
심지어 덧셈의 가환성(commutativity)도 필요로 하지 않는다는 점을 지적해 두겠습니다.
더 약한 개념인 *군(group)*은 다음과 같이 공리화(axiomatize)할 수 있습니다.

```
variable (A : Type*) [AddGroup A]

#check (add_assoc : ∀ a b c : A, a + b + c = a + (b + c))
#check (zero_add : ∀ a : A, 0 + a = a)
#check (neg_add_cancel : ∀ a : A, -a + a = 0)

```

군 연산(group operation)이 가환적(commutative)일 때는 가법 표기(additive notation)를,
그렇지 않을 때는 승법 표기(multiplicative notation)를 사용하는 것이 관례(convention)입니다.
그래서 Lean은 가법 버전(additive version)뿐 아니라
승법 버전(multiplicative version)도 정의합니다
(그리고 그 아벨 변형(abelian variant)인 `AddCommGroup`, `CommGroup`도 함께 정의합니다).

```
variable {G : Type*} [Group G]

#check (mul_assoc : ∀ a b c : G, a * b * c = a * (b * c))
#check (one_mul : ∀ a : G, 1 * a = a)
#check (inv_mul_cancel : ∀ a : G, a⁻¹ * a = 1)

```

자신감이 있다면,
이 공리들만 사용해 다음 군(group) 관련 사실들을 증명해 보세요.
그 과정에서 여러 보조정리(helper lemma)를 먼저 증명해야 할 것입니다.
이 절에서 다룬 증명들이 힌트가 됩니다.

```
theorem mul_inv_cancel (a : G) : a * a⁻¹ = 1 := by
 sorry

theorem mul_one (a : G) : a * 1 = a := by
 sorry

theorem mul_inv_rev (a b : G) : (a * b)⁻¹ = b⁻¹ * a⁻¹ := by
 sorry

```

이 보조정리들을 매번 직접 호출(explicitly invoke)하는 것은 번거롭기 때문에,
Mathlib은 대부분의 경우를 처리하기 위한 `ring` 유사 전술(tactic)을 제공합니다.
비가환 승법 군(non-commutative multiplicative group)에는 `group`,
아벨 가법 군(abelian additive group)에는 `abel`,
비가환환(non-commutative ring)에는 `noncomm_ring`이 있습니다.
대수 구조(algebraic structure)는 `Ring`, `CommRing`이라 부르는데,
전술 이름은 `noncomm_ring`, `ring`인 것이 이상하게 보일 수 있습니다.
이는 부분적으로는 역사적 이유 때문이지만,
더 자주 쓰이는 가환환용 전술(tactic)에 더 짧은 이름을 주는 편의성 때문이기도 합니다.

## 2.3. 정리와 보조정리 사용하기(Using Theorems and Lemmas)

재작성(rewriting)은 등식(equation)을 증명하는 데는 훌륭하지만,
다른 종류의 정리(theorem)는 어떨까요?
예를 들어 `b ≤ c`일 때 `a + e^b ≤ a + e^c`가 성립한다는 것과 같은 부등식(inequality)은 어떻게 증명할 수 있을까요?
우리는 이미 정리(theorem)를 인자(argument)와 가정(hypothesis)에 적용할 수 있고,
`apply`, `exact` 전술로 목표(goal)를 해결할 수 있다는 것을 보았습니다.
이 절에서는 그 도구들을 본격적으로 활용하겠습니다.

라이브러리 정리 `le_refl`과 `le_trans`를 생각해 봅시다.

```
#check (le_refl : ∀ a : ℝ, a ≤ a)
#check (le_trans : a ≤ b → b ≤ c → a ≤ c)

```

[3.1절](C03_Logic.html#implication-and-the-universal-quantifier)에서 더 자세히 설명하겠지만,
`le_trans`의 진술에 있는 암묵적 괄호(implicit parenthesis)는 오른쪽으로 결합하므로,
이는 `a ≤ b → (b ≤ c → a ≤ c)`로 해석해야 합니다.
라이브러리 설계자들은 `le_trans`의 인자 `a`, `b`, `c`를 암묵적(implicit)으로 설정했기 때문에,
Lean은 여러분이 그것들을 명시적으로 제공하는 것을 허용하지 않습니다
(정말로 고집한다면 예외가 있지만 그것도 나중에 이야기하겠습니다).
대신 사용되는 문맥(context)에서 그것들을 추론(infer)하기를 기대합니다.
예를 들어 문맥에 `h : a ≤ b`, `h' : b ≤ c`가 있으면,
다음은 모두 올바르게 작동합니다.

```
variable (h : a ≤ b) (h' : b ≤ c)

#check (le_refl : ∀ a : Real, a ≤ a)
#check (le_refl a : a ≤ a)
#check (le_trans : a ≤ b → b ≤ c → a ≤ c)
#check (le_trans h : b ≤ c → a ≤ c)
#check (le_trans h h' : a ≤ c)

```

`apply` 전술은 일반 명제(general statement)나 함의(implication)의 증명을 받아,
그 결론(conclusion)을 현재 목표와 맞추려 하고,
필요한 가정(hypothesis)이 있으면 그것들을 새로운 목표로 남깁니다.
주어진 증명이 목표와 정확히 일치한다면
(*정의적(definitional) 동등성까지 고려해서*),
`apply` 대신 `exact`를 사용할 수 있습니다.
따라서 다음 예제는 모두 작동합니다.

```
example (x y z : ℝ) (h₀ : x ≤ y) (h₁ : y ≤ z) : x ≤ z := by
 apply le_trans
 · apply h₀
 · apply h₁

example (x y z : ℝ) (h₀ : x ≤ y) (h₁ : y ≤ z) : x ≤ z := by
 apply le_trans h₀
 apply h₁

example (x y z : ℝ) (h₀ : x ≤ y) (h₁ : y ≤ z) : x ≤ z :=
 le_trans h₀ h₁

example (x : ℝ) : x ≤ x := by
 apply le_refl

example (x : ℝ) : x ≤ x :=
 le_refl x

```

첫 번째 예제에서 `le_trans`를 적용하면 목표가 두 개 생기고,
점(dot)을 사용해 각 증명이 어디서 시작되는지 표시합니다.
점은 선택 사항이지만,
목표(goal)에 *초점(focus)*을 맞추는 역할을 합니다.
점으로 시작된 블록 안에서는 오직 하나의 목표만 보이고,
블록이 끝나기 전에 그것을 완료해야 합니다.
여기서는 새 점을 시작함으로써 첫 번째 블록을 끝냈습니다.
들여쓰기를 줄이는 방식으로도 할 수 있습니다.
세 번째 예제와 마지막 예제에서는 아예 전술 모드(tactic mode)에 들어가지 않았습니다.
`le_trans h₀ h₁`와 `le_refl x`가 바로 필요한 증명 항(proof term)입니다.

다음은 라이브러리의 몇 가지 정리입니다.

```
#check (le_refl : ∀ a, a ≤ a)
#check (le_trans : a ≤ b → b ≤ c → a ≤ c)
#check (lt_of_le_of_lt : a ≤ b → b < c → a < c)
#check (lt_of_lt_of_le : a < b → b ≤ c → a < c)
#check (lt_trans : a < b → b < c → a < c)

```

이 정리들과 `apply`, `exact`를 사용해 다음을 증명해 보세요.

```
example (h₀ : a ≤ b) (h₁ : b < c) (h₂ : c ≤ d) (h₃ : d < e) : a < e := by
 sorry

```

사실 Lean에는 이런 종류의 일을 자동으로 처리해 주는 전술도 있습니다.

```
example (h₀ : a ≤ b) (h₁ : b < c) (h₂ : c ≤ d) (h₃ : d < e) : a < e := by
 linarith

```

`linarith` 전술은 *선형 산술(linear arithmetic)*을 다루도록 설계되었습니다.

```
example (h : 2 * a ≤ 3 * b) (h' : 1 ≤ a) (h'' : d = 2) : d + a ≤ 5 * b := by
 linarith

```

`linarith`는 문맥(context)에 있는 등식(equation)과 부등식(inequality)뿐 아니라,
인자(argument)로 넘겨 준 추가 부등식도 사용합니다.
다음 예제의 `exp_le_exp.mpr h'`는
`exp b ≤ exp c`의 증명(proof)인데,
그 이유는 곧 설명하겠습니다.
Lean에서는 함수(function) `f`를 인자 `x`에 적용할 때 `f x`라고 쓰는데,
정리나 사실 `h`를 인자에 적용할 때도 똑같이 `h x`라고 씁니다.
괄호(parenthesis)는 `f (x + y)`처럼 인자가 복합적(compound)일 때만 필요합니다.
괄호가 없으면 `f x + y`는 `(f x) + y`로 해석됩니다.

```
example (h : 1 ≤ a) (h' : b ≤ c) : 2 + a + exp b ≤ 3 * a + exp c := by
 linarith [exp_le_exp.mpr h']

```

다음은 실수(real number)의 부등식을 증명하는 데 사용할 수 있는
라이브러리 정리들입니다.

```
#check (exp_le_exp : exp a ≤ exp b ↔ a ≤ b)
#check (exp_lt_exp : exp a < exp b ↔ a < b)
#check (log_le_log : 0 < a → a ≤ b → log a ≤ log b)
#check (log_lt_log : 0 < a → a < b → log a < log b)
#check (add_le_add : a ≤ b → c ≤ d → a + c ≤ b + d)
#check (add_le_add_left : a ≤ b → ∀ c, c + a ≤ c + b)
#check (add_le_add_right : a ≤ b → ∀ c, a + c ≤ b + c)
#check (add_lt_add_of_le_of_lt : a ≤ b → c < d → a + c < b + d)
#check (add_lt_add_of_lt_of_le : a < b → c ≤ d → a + c < b + d)
#check (add_lt_add_left : a < b → ∀ c, c + a < c + b)
#check (add_lt_add_right : a < b → ∀ c, a + c < b + c)
#check (add_nonneg : 0 ≤ a → 0 ≤ b → 0 ≤ a + b)
#check (add_pos : 0 < a → 0 < b → 0 < a + b)
#check (add_pos_of_pos_of_nonneg : 0 < a → 0 ≤ b → 0 < a + b)
#check (exp_pos : ∀ a, 0 < exp a)
#check add_le_add_left

```

`exp_le_exp`, `exp_lt_exp` 같은 정리 중 일부는 *쌍함의(bi-implication)*를 사용합니다.
이는 “if and only if”, 즉 “필요충분하다”를 뜻합니다.
(VS Code에서는 `\lr` 또는 `\iff`로 입력할 수 있습니다.)
이 논리 연결자(connective)는 다음 장에서 더 자세히 다루겠습니다.
이런 정리는 `rw`와 함께 사용해 목표(goal)를 동치(equivalent)인 다른 목표로 바꿀 수 있습니다.

```
example (h : a ≤ b) : exp a ≤ exp b := by
 rw [exp_le_exp]
 exact h

```

하지만 이 절에서는,
`h : A ↔ B`라는 동치(equivalence)가 주어졌을 때
`h.mp`가 정방향(forward direction) `A → B`를,
`h.mpr`가 역방향(reverse direction) `B → A`를 준다는 사실을 사용하겠습니다.
여기서 `mp`는 “modus ponens”,
`mpr`는 “modus ponens reverse”를 뜻합니다.
원한다면 `h.mp`, `h.mpr` 대신 `h.1`, `h.2`를 써도 됩니다.
따라서 다음 증명은 올바르게 작동합니다.

```
example (h₀ : a ≤ b) (h₁ : c < d) : a + exp c + e < b + exp d + e := by
 apply add_lt_add_of_lt_of_le
 · apply add_lt_add_of_le_of_lt h₀
 apply exp_lt_exp.mpr h₁
 apply le_refl

```

첫 줄 `apply add_lt_add_of_lt_of_le`는 목표를 두 개 만들고,
점(dot)을 사용해 첫 번째 목표의 증명과 두 번째 목표의 증명을 구분합니다.

이제 다음 예제들을 스스로 풀어 보세요.
가운데 예제는 `norm_num` 전술이 구체적 수치 목표(concrete numeric goal)를 해결할 수 있음을 보여 줍니다.

```
example (h₀ : d ≤ e) : c + exp (a + d) ≤ c + exp (a + e) := by sorry

example : (0 : ℝ) < 1 := by norm_num

example (h : a ≤ b) : log (1 + exp a) ≤ log (1 + exp b) := by
 have h₀ : 0 < 1 + exp a := by sorry
 apply log_le_log h₀
 sorry

```

이 예제들에서 알 수 있듯,
필요한 라이브러리 정리(library theorem)를 찾아내는 능력은
형식화(formalization)의 중요한 부분입니다.
이를 위해 사용할 수 있는 전략(strategy)은 여러 가지가 있습니다.

* Mathlib의 [GitHub 저장소(repository)](https://github.com/leanprover-community/mathlib4)를 직접 둘러볼 수 있습니다.

* Mathlib [웹페이지](https://leanprover-community.github.io/mathlib4_docs/)의 API 문서(documentation)를 사용할 수 있습니다.

* 패턴(pattern)으로 Lean과 Mathlib의 정의(definition), 정리(theorem)를 검색하기 위해 Loogle <https://loogle.lean-lang.org>를 사용할 수 있습니다.

* Mathlib의 이름 짓기 관례(naming convention)와 편집기의 Ctrl-space 자동완성(completion)
  (Mac에서는 Cmd-space)을 활용해 정리 이름을 추측할 수 있습니다.
  Lean에서 `A_of_B_of_C`라는 이름의 정리는,
  대체로 `B`, `C` 형태의 가정으로부터 `A` 형태의 결론을 끌어낸다는 뜻입니다.
  여기서 `A`, `B`, `C`는 우리가 목표를 소리 내어 읽을 때의 방식에 가까운 이름입니다.
  따라서 `x + y ≤ ...` 꼴을 증명하는 정리는 아마도 `add_le`로 시작할 가능성이 큽니다.
  `add_le`를 입력하고 Ctrl-space를 누르면 도움이 되는 선택지를 볼 수 있습니다.
  Ctrl-space를 두 번 누르면 사용 가능한 자동완성에 대한 더 많은 정보를 볼 수 있다는 점도 기억하세요.

* VS Code에서 기존 정리 이름을 마우스 오른쪽 버튼으로 클릭하면,
  편집기(editor)가 그 정리가 정의된 파일로 이동할 수 있는 메뉴(menu)를 보여 줍니다.
  그 주변에서 비슷한 정리들을 찾을 수 있습니다.

* 관련 정리를 라이브러리에서 찾아 보려는 `apply?` 전술을 사용할 수 있습니다.

```
example : 0 ≤ a ^ 2 := by
 -- `apply?`가 적절한 보조정리(lemma)를 제안한다.
 exact sq_nonneg a

```

이 예제에서 `apply?`를 시험해 보려면,
`exact` 명령을 지우고 그 위 줄의 주석을 해제(uncomment)하면 됩니다.
이런 요령들을 사용해서,
다음 예제에 필요한 것이 무엇인지 찾아 보세요.

```
example (h : a ≤ b) : c - exp b ≤ c - exp a := by
 sorry

```

같은 요령으로 `apply?` 대신 `linarith`를 사용해도
문제가 해결된다는 것도 확인해 보세요.

다음은 또 다른 부등식(inequality)의 예입니다.

```
example : 2*a*b ≤ a^2 + b^2 := by
 have h : 0 ≤ a^2 - 2*a*b + b^2
 calc
 a^2 - 2*a*b + b^2 = (a - b)^2 := by ring
 _ ≥ 0 := by apply pow_two_nonneg

 calc
 2*a*b = 2*a*b + 0 := by ring
 _ ≤ 2*a*b + (a^2 - 2*a*b + b^2) := add_le_add (le_refl _) h
 _ = a^2 + b^2 := by ring

```

Mathlib은 보통 `*`, `^` 같은 이항 연산(binary operation) 주위에 공백(space)을 두지만,
이 예제에서는 좀 더 압축된 형식이 오히려 가독성을 높입니다.
여기서 눈여겨볼 점이 몇 가지 있습니다.
첫째, `s ≥ t`라는 식(expression)은 정의적으로 `t ≤ s`와 동등합니다.
원칙적으로는 둘을 서로 바꾸어 쓸 수 있어야 합니다.
하지만 Lean의 자동화 중 일부는 이 동등성을 인식하지 못하므로,
Mathlib은 대체로 `≥`보다 `≤`를 선호합니다.
둘째, 여기서는 `ring` 전술을 아주 많이 사용했습니다.
정말 시간을 절약해 줍니다.
마지막으로 두 번째 `calc` 증명의 둘째 줄에서,
`by exact add_le_add (le_refl _) h`라고 쓰는 대신
증명 항 `add_le_add (le_refl _) h`를 직접 쓸 수도 있습니다.

사실 위 증명에서 유일하게 영리한 부분은
가정 `h`를 떠올리는 것입니다.
그 가정만 있으면 두 번째 계산은 선형 산술(linear arithmetic)만 포함하므로,
`linarith`가 처리할 수 있습니다.

```
example : 2*a*b ≤ a^2 + b^2 := by
 have h : 0 ≤ a^2 - 2*a*b + b^2
 calc
 a^2 - 2*a*b + b^2 = (a - b)^2 := by ring
 _ ≥ 0 := by apply pow_two_nonneg
 linarith

```

아주 좋습니다.
이 아이디어를 사용해 다음 정리(theorem)를 증명해 보세요.
`abs_le'.mpr` 정리를 사용할 수 있습니다.
또한 논리곱(conjunction)을 두 목표로 분리하기 위해 `constructor` 전술이 필요할 것입니다.
이는 [3.4절](C03_Logic.html#conjunction-and-biimplication)에서 보게 됩니다.

```
example : |a*b| ≤ (a^2 + b^2)/2 := by
 sorry

#check abs_le'.mpr

```

이 문제를 해결했다면 축하합니다.
여러분은 훌륭한 형식화 전문가(formalizer)가 되는 길에 잘 들어섰습니다.

## 2.4. `apply`와 `rw`를 사용하는 추가 예제(More examples using apply and rw)

실수(real number)에서 `min` 함수는 다음 세 가지 사실에 의해 유일하게 특징지어집니다.

```
#check (min_le_left a b : min a b ≤ a)
#check (min_le_right a b : min a b ≤ b)
#check (le_min : c ≤ a → c ≤ b → c ≤ min a b)

```

비슷한 방식으로 `max`를 특징짓는 정리(theorem)들의 이름도 추측할 수 있겠습니까?

`min`은 `min (a, b)`가 아니라 `min a b`처럼
두 인자(argument) `a`, `b`에 적용해야 한다는 점에 주목하세요.
형식적으로 `min`은 `ℝ → ℝ → ℝ` 타입을 가진 함수(function)입니다.
이처럼 여러 화살표(arrow)를 가진 타입(type)을 쓰면,
암묵적 괄호(implicit parenthesis)가 오른쪽으로 결합하므로
이는 `ℝ → (ℝ → ℝ)`로 해석됩니다.
결과적으로 `a`, `b`가 `ℝ` 타입이면
`min a`는 `ℝ → ℝ` 타입을 가지고,
`min a b`는 `ℝ` 타입을 가집니다.
즉 `min`은 우리가 기대하듯 두 인자를 받는 함수처럼 작동합니다.
이런 식으로 여러 인자를 다루는 방식을
논리학자 Haskell Curry의 이름을 따 *커링(currying)*이라고 합니다.

Lean의 연산자 우선순위(order of operations)도 처음에는 익숙하지 않을 수 있습니다.
함수 적용(function application)은 중위 연산(infix operation)보다 더 강하게 결합하므로,
`min a b + c`는 `(min a b) + c`로 해석됩니다.
시간이 지나면 이런 관습(convention)은 자연스러워질 것입니다.

정리 `le_antisymm`를 사용하면,
서로가 서로보다 작거나 같음을 보여서 두 실수가 같다는 것을 증명할 수 있습니다.
이를 위의 사실들과 함께 사용하면,
`min`의 가환성(commutativity)을 보일 수 있습니다.

```
example : min a b = min b a := by
 apply le_antisymm
 · show min a b ≤ min b a
 apply le_min
 · apply min_le_right
 apply min_le_left
 · show min b a ≤ min a b
 apply le_min
 · apply min_le_right
 apply min_le_left

```

여기서는 점(dot)을 사용해 서로 다른 목표(goal)의 증명을 구분했습니다.
사용 방식이 완전히 일관되지는 않습니다.
바깥 수준에서는 두 목표 모두에 대해 점과 들여쓰기를 사용했지만,
중첩된 증명(nested proof)에서는 목표가 하나만 남을 때까지 점을 사용했습니다.
두 관습 모두 타당하고 유용합니다.
또한 `show` 전술을 사용해 증명 구조를 분명히 하고,
각 블록(block)에서 무엇을 증명하는지 드러냈습니다.
`show`가 없어도 증명은 작동하지만,
이를 사용하면 증명을 읽고 유지보수하기가 더 쉬워집니다.

이 증명이 반복적(repetitive)이라는 점이 마음에 걸릴 수도 있습니다.
나중에 배우게 될 기술을 미리 맛보는 차원에서 말하자면,
반복을 피하는 한 방법은 지역 보조정리(local lemma)를 세우고 그것을 사용하는 것입니다.

```
example : min a b = min b a := by
 have h : ∀ x y : ℝ, min x y ≤ min y x := by
 intro x y
 apply le_min
 apply min_le_right
 apply min_le_left
 apply le_antisymm
 apply h
 apply h

```

보편 한정자(universal quantifier)에 대해서는
[3.1절](C03_Logic.html#implication-and-the-universal-quantifier)에서 더 이야기하겠지만,
여기서는 가정 `h`가 임의의 `x`, `y`에 대해 원하는 부등식이 성립한다고 말한다는 점만 이해하면 충분합니다.
그리고 `intro` 전술은 결론(conclusion)을 보이기 위해
임의의 `x`, `y`를 도입(introduce)합니다.
`le_antisymm` 뒤의 첫 번째 `apply`는 암묵적으로 `h a b`를 사용하고,
두 번째 `apply`는 `h b a`를 사용합니다.

또 다른 해법은 `repeat` 전술을 사용하는 것입니다.
이 전술은 어떤 전술(tactic) 또는 전술 블록을 더 이상 적용할 수 없을 때까지 반복합니다.

```
example : min a b = min b a := by
 apply le_antisymm
 repeat
 apply le_min
 apply min_le_right
 apply min_le_left

```

다음 문제들도 연습문제로 풀어 보세요.
첫 번째는 방금 설명한 요령 중 하나를 사용하면 더 짧게 쓸 수 있습니다.

```
example : max a b = max b a := by
 sorry
example : min (min a b) c = min a (min b c) := by
 sorry

```

물론 `max`의 결합법칙(associativity)도 직접 증명해 보아도 좋습니다.

흥미롭게도 `min`은 `max`에 대해,
곱셈이 덧셈에 대해 분배하듯 분배(distribute)합니다.
그리고 그 역도 성립합니다.
즉 실수(real number)에서는
`min a (max b c) = max (min a b) (min a c)`라는 항등식(identity)과,
`max`, `min`을 뒤바꾼 대응 버전도 성립합니다.
하지만 다음 절에서 보겠듯,
이 사실은 `≤`의 추이성(transitivity), 반사성(reflexivity),
그리고 위에 열거한 `min`, `max`의 특징화만으로는 *따라 나오지 않습니다*.
우리는 실수 위의 `≤`가 *전순서(total order)*라는 사실,
즉 `∀ x y, x ≤ y ∨ y ≤ x`를 만족한다는 사실을 사용해야 합니다.
여기서 `∨`는 “또는(or)”을 뜻하는 논리합(disjunction) 기호입니다.
첫 번째 경우에는 `min x y = x`이고,
두 번째 경우에는 `min x y = y`입니다.
경우 나누기(case split)에 의한 추론은 [3.5절](C03_Logic.html#disjunction)에서 배우겠지만,
지금은 그런 분기를 요구하지 않는 예제에 집중하겠습니다.

그런 예 중 하나가 다음입니다.

```
theorem aux : min a b + c ≤ min (a + c) (b + c) := by
 sorry
example : min a b + c = min (a + c) (b + c) := by
 sorry

```

`aux`는 등식(equality)을 증명하는 데 필요한 두 부등식 중 하나를 제공함이 분명합니다.
하지만 적절한 값에 적용하면 반대 방향(other direction)도 얻을 수 있습니다.
힌트로 `add_neg_cancel_right` 정리와 `linarith` 전술을 사용할 수 있습니다.

Lean의 이름 짓기 관례(naming convention)는
삼각부등식(triangle inequality)의 라이브러리 이름에서도 잘 드러납니다.

```
#check (abs_add : ∀ a b : ℝ, |a + b| ≤ |a| + |b|)

```

또한 `add_sub_cancel_right`를 함께 사용해,
다음 변형(variant)을 증명해 보세요.

```
example : |a| - |b| ≤ |a - b| :=
 sorry
end

```

세 줄 이하로 해낼 수 있는지 보세요.
`sub_add_cancel` 정리를 사용할 수 있습니다.

앞으로의 절들에서 또 하나 중요하게 사용할 관계(relation)는
자연수(natural number) 위의 나눗셈 가능성(divisibility) `x ∣ y`입니다.
주의할 점은 이 나눗셈 기호가 키보드의 일반 막대기(bar) 문자가 아니라는 것입니다.
VS Code에서 `\|`를 입력해야 얻는 유니코드(unicode) 문자입니다.
Mathlib은 관례적으로 정리 이름에서 이를 `dvd`로 표기합니다.

```
example (h₀ : x ∣ y) (h₁ : y ∣ z) : x ∣ z :=
 dvd_trans h₀ h₁

example : x ∣ y * x * z := by
 apply dvd_mul_of_dvd_left
 apply dvd_mul_left

example : x ∣ x ^ 2 := by
 apply dvd_mul_left

```

마지막 예제에서 지수(exponent)는 자연수이고,
`dvd_mul_left`를 적용하면 Lean이 `x^2`의 정의(definition)를
`x^1 * x`로 펼치도록 강제합니다.
다음 문제를 증명하는 데 필요한 정리 이름을 추측해 보세요.

```
example (h : x ∣ w) : x ∣ y * (x * z) + x ^ 2 + w ^ 2 := by
 sorry
end

```

나눗셈 가능성(divisibility)이라는 관점에서 보면,
최대공약수(greatest common divisor) `gcd`와 최소공배수(least common multiple) `lcm`는
각각 `min`, `max`와 비슷한 역할을 합니다.
모든 수가 `0`을 나누므로,
나눗셈 가능성의 관점에서는 `0`이 사실상 가장 큰 원소(greatest element)입니다.

```
variable (m n : ℕ)

#check (Nat.gcd_zero_right n : Nat.gcd n 0 = n)
#check (Nat.gcd_zero_left n : Nat.gcd 0 n = n)
#check (Nat.lcm_zero_right n : Nat.lcm n 0 = 0)
#check (Nat.lcm_zero_left n : Nat.lcm 0 n = 0)

```

다음 문제를 증명하는 데 필요한 정리 이름도 추측해 보세요.

```
example : Nat.gcd m n = Nat.gcd n m := by
 sorry

```

힌트: `dvd_antisymm`를 사용할 수 있습니다.
하지만 그렇게 하면 Lean은 이 식이 일반 정리(generic theorem)와
자연수 전용 버전 `Nat.dvd_antisymm` 사이에서 모호(ambiguous)하다고 불평할 것입니다.
일반 버전을 지정하려면 `_root_.dvd_antisymm`를 쓰면 됩니다.
어느 쪽을 사용해도 괜찮습니다.

## 2.5. 대수 구조에 관한 사실 증명하기(Proving Facts about Algebraic Structures)

[2.2절](#proving-identities-in-algebraic-structures)에서 우리는
실수(real number)를 지배하는 많은 항등식(identity)이
가환환(commutative ring) 같은 더 일반적인 대수 구조(algebraic structure)에서도 성립함을 보았습니다.
대수 구조를 기술할 때는 등식(equation)만이 아니라,
원하는 어떤 공리(axiom)도 사용할 수 있습니다.
예를 들어 *부분순서(partial order)*는
반사적(reflexive), 추이적(transitive), 반대칭적(antisymmetric)인
이항 관계(binary relation)를 갖춘 집합(set)입니다.
실수 위의 `≤`가 그 예입니다.
Lean은 부분순서에 대해 알고 있습니다.

```
variable {α : Type*} [PartialOrder α]
variable (x y z : α)

#check x ≤ y
#check (le_refl x : x ≤ x)
#check (le_trans : x ≤ y → y ≤ z → x ≤ z)
#check (le_antisymm : x ≤ y → y ≤ x → x = y)

```

여기서는 Mathlib의 관례에 따라,
임의의 타입(type)에는 `α`, `β`, `γ` 같은 그리스 문자(Greek letter)
(`\a`, `\b`, `\g`로 입력) 를 사용하고 있습니다.
라이브러리는 환(ring), 군(group) 같은 대수 구조의 운반자(carrier)에 대해
`R`, `G` 같은 문자를 자주 사용하지만,
일반적으로 구조가 거의 없거나 전혀 없는 타입에는 그리스 문자를 사용합니다.

모든 부분순서 `≤`에는 이에 대응하는 *엄격 부분순서(strict partial order)* `<`도 있습니다.
이는 실수 위의 `<`와 어느 정도 비슷하게 작동합니다.
이 순서에서 `x`가 `y`보다 작다는 것은,
`x ≤ y`이면서 동시에 `x ≠ y`라는 것과 동치(equivalent)입니다.

```
#check x < y
#check (lt_irrefl x : ¬ (x < x))
#check (lt_trans : x < y → y < z → x < z)
#check (lt_of_le_of_lt : x ≤ y → y < z → x < z)
#check (lt_of_lt_of_le : x < y → y ≤ z → x < z)

example : x < y ↔ x ≤ y ∧ x ≠ y :=
 lt_iff_le_and_ne

```

이 예제에서 `∧`는 “그리고(and)”를,
`¬`는 “아니다(not)”를 뜻하며,
`x ≠ y`는 `¬ (x = y)`의 약자입니다.
[3장](C03_Logic.html#logic)에서는
이 논리 연결자(logical connective)를 사용해
`<`가 위에서 말한 성질들을 *증명*하는 방법을 배우게 됩니다.

*격자(lattice)*는 부분순서(partial order)를 확장해,
실수 위의 `min`, `max`와 비슷한 연산 `⊓`, `⊔`를 추가한 구조입니다.

```
variable {α : Type*} [Lattice α]
variable (x y z : α)

#check x ⊓ y
#check (inf_le_left : x ⊓ y ≤ x)
#check (inf_le_right : x ⊓ y ≤ y)
#check (le_inf : z ≤ x → z ≤ y → z ≤ x ⊓ y)
#check x ⊔ y
#check (le_sup_left : x ≤ x ⊔ y)
#check (le_sup_right : y ≤ x ⊔ y)
#check (sup_le : x ≤ z → y ≤ z → x ⊔ y ≤ z)

```

`⊓`, `⊔`의 특징화(characterization)는
각각을 *최대 하계(greatest lower bound)*와 *최소 상계(least upper bound)*라고 부르는 이유를 설명해 줍니다.


VS Code에서는 `\glb`와 `\lub`를 입력해 이 기호들을 넣을 수 있습니다.
이 기호들은 각각 *하한(infimum)*과 *상한(supremum)*이라고도 자주 불리며,
Mathlib의 정리 이름에서는 `inf`와 `sup`로 나타납니다.
여기에 더해 이들은 *미트(meet)*와 *조인(join)*이라고 불리기도 합니다.
따라서 격자(lattice)를 다룰 때는 다음 대응을 기억해 두어야 합니다.

* `⊓`는 *최대 하계(greatest lower bound)*, *하한(infimum)*, 또는 *미트(meet)*입니다.

* `⊔`는 *최소 상계(least upper bound)*, *상한(supremum)*, 또는 *조인(join)*입니다.

격자의 예로는 다음과 같습니다.

* 정수(integer)나 실수(real number)처럼 전순서(total order) 위의 `min`과 `max`

* 어떤 영역(domain)의 부분집합(subset)들 전체에 대해, 순서를 `⊆`로 둘 때의 `∩`와 `∪`

* 불린 진릿값(boolean truth value) 위에서, `x`가 거짓(false)이거나 `y`가 참(true)일 때 `x ≤ y`로 두는 순서에 대한 `∧`와 `∨`

* 자연수(natural number) (또는 양의 자연수) 위에서, 나눗셈 가능성(divisibility) 순서 `∣`에 대한 `gcd`와 `lcm`

* 벡터 공간(vector space)의 선형 부분공간(linear subspace)들의 모임.
  여기서 최대 하계는 교집합(intersection)이고,
  최소 상계는 두 부분공간의 합(sum)이며,
  순서는 포함(inclusion)입니다.

* 집합(set) (Lean에서는 타입(type)) 위의 위상(topology)들의 모임.
  여기서 두 위상의 최대 하계는 그 합집합(union)이 생성하는 위상이고,
  최소 상계는 그 교집합이며,
  순서는 역포함(reverse inclusion)입니다.

`min` / `max`, `gcd` / `lcm`의 경우와 마찬가지로,
하한과 상한의 가환성(commutativity)과 결합성(associativity)도
그 특징화 공리(characterizing axioms)와
`le_refl`, `le_trans`만으로 증명할 수 있습니다.

목표가 `x ≤ z`일 때 `apply le_trans`를 쓰는 것은 썩 좋은 생각이 아닙니다.
Lean은 우리가 어떤 중간 원소(intermediate element) `y`를 쓰려는지 알 수 없기 때문입니다.
그래서 `apply le_trans`를 실행하면
`x ≤ ?a`, `?a ≤ z`, 그리고 `α` 같은 세 개의 목표가 생깁니다.
여기서 `?a`는 아마 더 복잡한 자동 생성 이름으로 나타나겠지만,
신비한 `y`를 가리키는 메타변수(metavariable)입니다.
마지막 목표 `α`는 바로 그 `y`의 값을 제공하라는 뜻입니다.
이 목표가 맨 마지막에 오는 이유는
Lean이 첫 번째 목표 `x ≤ ?a`의 증명으로부터
그 값을 자동 추론해 보기를 기대하기 때문입니다.
이 난처한 상황을 피하려면
`calc` 전술(tactic)을 사용해 `y`를 명시적으로 적어 줄 수 있습니다.
또는 `y`를 인자로 받아 예상한 두 목표 `x ≤ y`와 `y ≤ z`를 만드는
`trans` 전술을 쓸 수도 있습니다.
물론 `exact le_trans inf_le_left inf_le_right`처럼
완전한 증명(full proof)을 한 번에 주어도 되지만,
그 경우는 미리 훨씬 더 많은 계획이 필요합니다.

```
example : x ⊓ y = y ⊓ x := by
 sorry

example : x ⊓ y ⊓ z = x ⊓ (y ⊓ z) := by
 sorry

example : x ⊔ y = y ⊔ x := by
 sorry

example : x ⊔ y ⊔ z = x ⊔ (y ⊔ z) := by
 sorry

```

이 정리들은 Mathlib에서 각각
`inf_comm`, `inf_assoc`, `sup_comm`, `sup_assoc`라는 이름으로 찾을 수 있습니다.

또 하나의 좋은 연습문제는
이 공리들만으로 *흡수 법칙(absorption laws)*을 증명하는 것입니다.

```
theorem absorb1 : x ⊓ (x ⊔ y) = x := by
 sorry

theorem absorb2 : x ⊔ x ⊓ y = x := by
 sorry

```

이 정리들은 Mathlib에서
`inf_sup_self`와 `sup_inf_self`라는 이름으로 찾을 수 있습니다.

추가 항등식(identity)
`x ⊓ (y ⊔ z) = (x ⊓ y) ⊔ (x ⊓ z)`와
`x ⊔ (y ⊓ z) = (x ⊔ y) ⊓ (x ⊔ z)`를 만족하는 격자를
*분배 격자(distributive lattice)*라고 합니다.
Lean은 이런 구조도 알고 있습니다.

```
variable {α : Type*} [DistribLattice α]
variable (x y z : α)

#check (inf_sup_left x y z : x ⊓ (y ⊔ z) = x ⊓ y ⊔ x ⊓ z)
#check (inf_sup_right x y z : (x ⊔ y) ⊓ z = x ⊓ z ⊔ y ⊓ z)
#check (sup_inf_left x y z : x ⊔ y ⊓ z = (x ⊔ y) ⊓ (x ⊔ z))
#check (sup_inf_right x y z : x ⊓ y ⊔ z = (x ⊔ z) ⊓ (y ⊔ z))

```

왼쪽 버전(left version)과 오른쪽 버전(right version)은
`⊓`, `⊔`의 가환성을 이용하면 서로 쉽게 동치(equivalent)임을 보일 수 있습니다.
유한 개의 원소만 가진 비분배 격자(nondistributive lattice)를
하나 명시적으로 기술하여,
모든 격자가 분배적(distributive)인 것은 아님을 보이는 것도 좋은 연습입니다.
또 임의의 격자에서
분배 법칙(distributive law) 둘 중 하나만 가정해도
다른 하나가 따라나온다는 사실을 보여 보는 것도 좋은 연습입니다.

```
variable {α : Type*} [Lattice α]
variable (a b c : α)

example (h : ∀ x y z : α, x ⊓ (y ⊔ z) = x ⊓ y ⊔ x ⊓ z) : a ⊔ b ⊓ c = (a ⊔ b) ⊓ (a ⊔ c) := by
 sorry

example (h : ∀ x y z : α, x ⊔ y ⊓ z = (x ⊔ y) ⊓ (x ⊔ z)) : a ⊓ (b ⊔ c) = a ⊓ b ⊔ a ⊓ c := by
 sorry

```

공리적 구조(axiomatic structure)들을 더 큰 구조로 결합할 수도 있습니다.
예를 들어 *엄격 순서환(strict ordered ring)*은
운반자(carrier) 위의 부분순서(partial order)와 함께,
환 연산(ring operation)이 그 순서와 양립한다는 추가 공리(additional axiom)를 갖춘 환(ring)입니다.

```
variable {R : Type*} [Ring R] [PartialOrder R] [IsStrictOrderedRing R]
variable (a b c : R)

#check (add_le_add_left : a ≤ b → ∀ c, c + a ≤ c + b)
#check (mul_pos : 0 < a → 0 < b → 0 < a * b)

```

[3장](C03_Logic.html#logic)에서는
`mul_pos`와 `<`의 정의(definition)로부터
다음 사실을 이끌어 내는 방법을 배우게 됩니다.

```
#check (mul_nonneg : 0 ≤ a → 0 ≤ b → 0 ≤ a * b)

```

그 다음에는
실수의 산술(arithmetic)과 순서(order)를 다룰 때 자주 쓰는 많은 사실들이
임의의 순서환(ordered ring)에 대해서도 일반적으로 성립함을 보이는 연장 연습문제(extended exercise)를 해 볼 수 있습니다.
아래 예제에서는 마지막 두 코드 블록에 열거한 사실들과
환, 부분순서의 성질만을 사용해 보세요.
이 환들은 가환(commutative)이라고 가정하지 않으므로
`ring` 전술은 사용할 수 없다는 점에 주의해야 합니다.

```
example (h : a ≤ b) : 0 ≤ b - a := by
 sorry

example (h: 0 ≤ b - a) : a ≤ b := by
 sorry

example (h : a ≤ b) (h' : 0 ≤ c) : a * c ≤ b * c := by
 sorry

```

마지막으로 예제 하나를 더 보겠습니다.
*거리 공간(metric space)*은
거리(distance) `dist x y` 개념을 갖춘 집합(set)이며,
임의의 두 원소를 하나의 실수(real number)로 대응시킵니다.
거리 함수(distance function)는 다음 공리(axiom)들을 만족한다고 가정합니다.

```
variable {X : Type*} [MetricSpace X]
variable (x y z : X)

#check (dist_self x : dist x x = 0)
#check (dist_comm x y : dist x y = dist y x)
#check (dist_triangle x y z : dist x z ≤ dist x y + dist y z)

```

이 절을 충분히 익혔다면,
이 공리들로부터 거리는 언제나 음이 아님(nonnegative)을 보일 수 있습니다.

```
example (x y : X) : 0 ≤ dist x y := by
 sorry

```

이때 정리 `nonneg_of_mul_nonneg_left`를 활용해 보기를 권합니다.
짐작했겠지만, Mathlib에서 이 정리는 `dist_nonneg`라는 이름으로 제공됩니다.
