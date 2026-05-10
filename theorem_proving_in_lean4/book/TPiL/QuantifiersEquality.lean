import VersoManual
import TPiL.Examples

open Verso.Genre
open Verso.Genre.Manual hiding tactic
open TPiL

#doc (Manual) "한정자와 동등성(Quantifiers and Equality)" =>
%%%
tag := "quantifiers-and-equality"
%%%

```lean
variable {α : Type u} (p : α → Prop) (x y t : α) (r : α → α → Prop) {β : α → Type v}
```

지난 장에서는 명제 연결사(propositional connectives)가 들어간 문장의 증명(proof)을 구성하는 방법을 살펴보았습니다. 이 장에서는 논리적 구성(logical constructions)의 범위를 넓혀, 전칭 한정자(universal quantifier), 존재 한정자(existential quantifier), 그리고 동등성 관계(equality relation)까지 다루겠습니다.

# 전칭 한정자(The Universal Quantifier)
%%%
tag := "the-universal-quantifier"
%%%

`α`가 임의의 타입(type)이라고 합시다. 그러면 `α` 위의 단항 술어(unary predicate) `p`는 타입 `α → Prop`의 객체(object)로 표현할 수 있습니다. 이 경우 `x : α`가 주어지면, `p x`는 `p`가 `x`에 대해 성립한다는 주장(assertion)을 뜻합니다. 마찬가지로 `r : α → α → Prop`라는 객체는 `α` 위의 이항 관계(binary relation)를 나타냅니다. 즉 `x y : α`가 주어지면 `r x y`는 `x`가 `y`와 관계되어 있다는 주장을 뜻합니다.

전칭 한정자 `∀ x : α, p x`는 “모든 `x : α`에 대해 `p x`가 성립한다”는 주장을 나타냅니다. 명제 연결사의 경우와 마찬가지로, 자연 연역(natural deduction) 체계에서 “forall”은 도입 규칙(introduction rule)과 제거 규칙(elimination rule)으로 다루어집니다. 비형식적으로 도입 규칙은 다음과 같습니다.

> `x : α`가 임의적(arbitrary)인 문맥(context)에서 `p x`의 증명을 얻을 수 있다면, `∀ x : α, p x`의 증명을 얻는다.

제거 규칙은 다음과 같습니다.

> `∀ x : α, p x`의 증명과 임의의 항(term) `t : α`가 주어지면, `p t`의 증명을 얻는다.

함의(implication)의 경우와 마찬가지로, 여기서도 명제는 타입이다(propositions-as-types) 해석이 작동합니다. 의존 화살표 타입(dependent arrow type)의 도입 규칙과 제거 규칙을 떠올려 봅시다.

```lean
variable {α : Type u} (p : α → Prop) (x y : α) (r : α → α → Prop) {β : α → Type v} {t : {x : α} → β x}
```
> `x : α`가 임의적인 문맥에서 타입 `β x`의 항 `t`가 주어지면, `(fun x : α => t) : (x : α) → β x`를 얻는다.

```lean
variable {α : Type u} (p : α → Prop) (x y : α) (r : α → α → Prop) {β : α → Type v} {t : α} {s : (x : α) → β x}
```

제거 규칙은 다음과 같습니다.

> `s : (x : α) → β x`와 임의의 항 `t : α`가 주어지면, `s t : β t`를 얻는다.

`p x`의 타입이 `Prop`인 경우, `(x : α) → β x`를 `∀ x : α, p x`로 바꾸면, 이것이 바로 전칭 한정자가 들어간 증명을 구성하는 올바른 규칙으로 읽힙니다.

```
variable {α : Type u} {β : Type v} {p : {x : α} → Prop} (q : Prop)
```
구성 계산법(Calculus of Constructions)은 이런 방식으로 의존 화살표 타입과 forall 식을 동일시합니다. `p`가 임의의 표현식(expression)이라면 `∀ x : α, p`는 단지 `(x : α) → p`의 다른 표기일 뿐입니다. 다만 `p`가 명제(proposition)인 경우에는 전자가 후자보다 자연스럽게 보입니다. 보통 표현식 `p`는 `x : α`에 의존합니다. 일반적인 함수 공간(function space)의 경우 `α → β`를 `β`가 `x`에 의존하지 않는 특수한 경우 `(x : α) → β`로 이해할 수 있었음을 떠올리세요. 마찬가지로 명제 사이의 함의 `p → q`도 표현식 `q`가 `x`에 의존하지 않는 특수한 경우 `∀ x : p, q`로 생각할 수 있습니다.

다음은 명제는 타입이다 대응(propositions-as-types correspondence)이 실제로 어떻게 쓰이는지를 보여 주는 예입니다.

```lean
example (α : Type) (p q : α → Prop) :
    (∀ x : α, p x ∧ q x) → ∀ y : α, p y :=
  fun h : ∀ x : α, p x ∧ q x =>
  fun y : α =>
  show p y from (h y).left
```

표기 관례(notational convention)상 전칭 한정자는 가능한 한 넓은 범위(scope)를 갖습니다. 따라서 위 예제에서 `x`에 대한 한정 범위를 가정(hypothesis) 안으로만 제한하려면 괄호(parentheses)가 필요합니다. `∀ y : α, p y`를 증명하는 표준적 방법은 임의의 `y`를 잡고 `p y`를 증명하는 것입니다. 이것이 도입 규칙입니다. 이제 `h`의 타입이 `∀ x : α, p x ∧ q x`이므로 식 `h y`의 타입은 `p y ∧ q y`입니다. 이것이 제거 규칙입니다. 여기서 왼쪽 연언(left conjunct)을 취하면 원하는 결론 `p y`를 얻습니다.

```
variable {x z : α}
```

묶인 변수(bound variable)의 이름만 바뀐 표현식들은 서로 동등한 것으로 간주된다는 점을 기억하세요. 따라서 예를 들어 가정과 결론 양쪽에서 같은 변수 `x`를 써도 되었고, 증명에서는 이를 다른 변수 `z`로 구체화(instantiation)할 수 있었습니다.

```lean
example (α : Type) (p q : α → Prop) :
    (∀ x : α, p x ∧ q x) → ∀ x : α, p x :=
  fun h : ∀ x : α, p x ∧ q x =>
  fun z : α =>
  show p z from And.left (h z)
```

또 다른 예로, 관계 `r`이 추이적(transitive)이라는 사실을 다음과 같이 표현할 수 있습니다.

```lean
variable (α : Type) (r : α → α → Prop)
variable (trans_r : ∀ x y z, r x y → r y z → r x z)

variable (a b c : α)
variable (hab : r a b) (hbc : r b c)

#check trans_r    -- trans_r : ∀ (x y z : α), r x y → r y z → r x z

#check trans_r a b c -- trans_r a b c : r a b → r b c → r a c

#check trans_r a b c hab -- trans_r a b c hab : r b c → r a c

#check trans_r a b c hab hbc -- trans_r a b c hab hbc : r a c
```

여기서 무슨 일이 일어나는지 생각해 봅시다. `trans_r`에 값 `a b c`를 대입하면 `r a b → r b c → r a c`의 증명을 얻게 됩니다. 이것을 “가정” `hab : r a b`에 적용하면 `r b c → r a c`의 증명을 얻습니다. 마지막으로 이를 가정 `hbc`에 적용하면 결론 `r a c`의 증명을 얻게 됩니다.

이처럼 `hab hbc`로부터 `a b c`를 추론할 수 있는 경우에도 매번 인자(arguments)를 직접 써 주는 것은 번거로울 수 있습니다. 그래서 이런 인자들은 흔히 암시적(implicit)으로 만듭니다.

```lean
variable (α : Type) (r : α → α → Prop)
variable (trans_r : ∀ {x y z}, r x y → r y z → r x z)

variable (a b c : α)
variable (hab : r a b) (hbc : r b c)

#check trans_r

#check trans_r hab

#check trans_r hab hbc
```

이 방식의 장점은 `r a c`의 증명을 그냥 `trans_r hab hbc`라고 쓸 수 있다는 점입니다. 단점은 Lean이 `trans_r`와 `trans_r hab` 같은 식에서 인자들의 타입을 추론하기에 충분한 정보를 갖지 못한다는 데 있습니다. 첫 번째 `#check` 명령의 출력은 `r ?m.1 ?m.2 → r ?m.2 ?m.3 → r ?m.1 ?m.3`인데, 이는 이 경우 암시적 인자들이 아직 지정되지 않았음을 뜻합니다.

다음은 동치 관계(equivalence relation)에 대해 기초적인 추론을 수행하는 예입니다.

```lean
variable (α : Type) (r : α → α → Prop)

variable (refl_r : ∀ x, r x x)
variable (symm_r : ∀ {x y}, r x y → r y x)
variable (trans_r : ∀ {x y z}, r x y → r y z → r x z)

example (a b c d : α) (hab : r a b) (hcb : r c b) (hcd : r c d) : r a d :=
  trans_r (trans_r hab (symm_r hcb)) hcd
```

전칭 한정자를 사용하는 데 익숙해지려면, 이 절 끝의 연습문제 가운데 몇 개를 직접 풀어 보기를 권합니다.

```
universe i j
variable (α : Sort i) (β : {x : α} → Sort j) {x : α}
```

의존 화살표 타입, 특히 전칭 한정자의 타입 규칙(typing rule)은 `Prop`을 다른 타입들과 구별해 줍니다. `α : Sort i`와 `β : Sort j`가 있고, 표현식 `β`가 변수 `x : α`에 의존할 수 있다고 합시다. 그러면 `(x : α) → β`는 `Sort (imax i j)`의 원소(element)입니다. 여기서 `imax i j`는 `j`가 `0`이 아니면 `i`와 `j`의 최댓값(maximum)이고, `j`가 `0`이면 `0`입니다.

아이디어는 다음과 같습니다. `j`가 `0`이 아니면 `(x : α) → β`는 `Sort (max i j)`의 원소입니다. 다시 말해 `α`에서 `β`로 가는 의존 함수(dependent function)의 타입은 지수가 `i`와 `j`의 최댓값인 우주(universe)에 “살고” 있습니다. 그런데 `β`가 `Sort 0`, 즉 `Prop`의 원소라고 합시다. 그러면 `α`가 어느 타입 우주에 있든 `(x : α) → β` 역시 `Sort 0`의 원소가 됩니다. 즉 `β`가 `α`에 의존하는 명제라면 `∀ x : α, β`는 다시 명제입니다. 이는 `Prop`을 데이터(data)가 아니라 명제의 타입으로 해석하는 것에 부합하며, 바로 이 점 때문에 `Prop`은 비술어적(impredicative)입니다.

“술어적(predicative)”이라는 용어는 20세기 초 무렵의 기초론적 전개(foundational developments)에서 나왔습니다. 당시 Poincaré와 Russell 같은 논리학자들은, 어떤 성질(property)을 정의할 때 그 성질 자체를 포함하는 모음(collection)에 대해 다시 양화하는 데서 생기는 “악순환(vicious circles)”을 집합론적 역설(set-theoretic paradoxes)의 원인으로 보았습니다. `α`가 임의의 타입이면 `α` 위의 모든 술어의 타입 `α → Prop`(즉 “`α`의 거듭제곱 타입(power type)”)을 만들 수 있다는 점에 주목하세요. `Prop`의 비술어성은 `α → Prop`에 대해 양화하는 명제들을 만들 수 있음을 뜻합니다. 특히 `α` 위의 모든 술어에 대해 양화함으로써 다시 `α` 위의 술어를 정의할 수 있는데, 이것이 바로 한때 문제가 있다고 여겨졌던 종류의 순환성(circularity)입니다.

# 동등성(Equality)
%%%
tag := "equality"
%%%

이제 Lean 라이브러리에서 정의되는 가장 근본적인 관계 가운데 하나인 동등성 관계(equality relation)로 넘어가겠습니다. 귀납적 타입(inductive types)을 다루는 장에서는 동등성이 Lean의 논리 틀(logical framework)의 기본 요소들로부터 어떻게 정의되는지 설명할 것입니다. 여기서는 그 사용법에 초점을 맞추겠습니다.

물론 동등성의 기본 성질 하나는 그것이 동치 관계라는 점입니다.

```lean
#check Eq.refl    -- Eq.refl.{u_1} {α : Sort u_1} (a : α) : a = a

#check Eq.symm    -- Eq.symm.{u} {α : Sort u} {a b : α} (h : a = b) : b = a

#check Eq.trans   -- Eq.trans.{u} {α : Sort u} {a b c : α} (h₁ : a = b) (h₂ : b = c) : a = c
```

암시적 인자(implicit arguments)를 삽입하지 않도록 Lean에 지시하면 출력이 더 읽기 쉬워집니다. 여기서 암시적 인자들은 메타변수(metavariables)로 표시됩니다.

```lean
universe u

#check @Eq.refl.{u}   -- @Eq.refl : ∀ {α : Sort u} (a : α), a = a

#check @Eq.symm.{u}   -- @Eq.symm : ∀ {α : Sort u} {a b : α}, a = b → b = a

#check @Eq.trans.{u}  -- @Eq.trans : ∀ {α : Sort u} {a b c : α}, a = b → b = c → a = c
```

표기 `.{u}`는 Lean에게 이 상수들을 우주 `u`에서 구체화하라고 지시합니다.

따라서 예를 들어 앞 절의 예를 동등성 관계에 맞추어 특수화(specialize)할 수 있습니다.

```lean
variable (α : Type) (a b c d : α)
variable (hab : a = b) (hcb : c = b) (hcd : c = d)

example : a = d :=
  Eq.trans (Eq.trans hab (Eq.symm hcb)) hcd
```

투영 표기(projection notation)를 쓸 수도 있습니다.

```lean
variable (α : Type) (a b c d : α)
variable (hab : a = b) (hcb : c = b) (hcd : c = d)

example : a = d := (hab.trans hcb.symm).trans hcd
```

반사성(reflexivity)은 겉보기보다 훨씬 강력합니다. 구성 계산법의 항(term)은 계산적 해석(computational interpretation)을 가지며, 논리 틀은 공통 환원형(common reduct)을 갖는 항들을 같은 것으로 취급한다는 점을 기억하세요. 그 결과, 자명하지 않아 보이는 몇몇 등식들도 반사성만으로 증명할 수 있습니다.

```lean
variable (α β : Type)

example (f : α → β) (a : α) : (fun x => f x) a = f a := Eq.refl _
example (a : α) (b : β) : (a, b).1 = a := Eq.refl _
example : 2 + 3 = 5 := Eq.refl _
```

이 성질이 매우 중요하기 때문에 라이브러리에서는 `Eq.refl _`에 대해 `rfl`이라는 표기(notation)를 정의해 두었습니다.

```lean
variable (α β : Type)

example (f : α → β) (a : α) : (fun x => f x) a = f a := rfl
example (a : α) (b : β) : (a, b).1 = a := rfl
example : 2 + 3 = 5 := rfl

variable {a b : α} {p : α → Prop} {h1 : a = b} {h2 : p a}
```

하지만 동등성은 단순한 동치 관계 이상입니다. 모든 주장(assertion)이 이 동치를 존중(respect)한다는 중요한 성질을 가지며, 다시 말해 진릿값(truth value)을 바꾸지 않고 동등한 표현식들을 치환(substitute)할 수 있습니다. 즉 `h1 : a = b`와 `h2 : p a`가 주어지면, 치환을 사용해 `p b`의 증명을 만들 수 있습니다. 그것이 `Eq.subst h1 h2`입니다.

```lean
example (α : Type) (a b : α) (p : α → Prop)
        (h1 : a = b) (h2 : p a) : p b :=
  Eq.subst h1 h2

example (α : Type) (a b : α) (p : α → Prop)
    (h1 : a = b) (h2 : p a) : p b :=
  h1 ▸ h2
```

두 번째 표현에 등장하는 삼각형 기호는 `Eq.subst`와 `Eq.symm` 위에 구축된 매크로(macro)이며, `\t`를 입력해 사용할 수 있습니다.

규칙 `Eq.subst`를 바탕으로, 보다 명시적인 치환을 수행하는 다음 보조 규칙(auxiliary rules)들이 정의됩니다. 이들은 특히 적용형 항(applicative term), 즉 `s t` 꼴의 항을 다루도록 설계되었습니다. 구체적으로 `congrArg`는 인자(argument)를 바꾸는 데, `congrFun`은 적용되는 함수를 바꾸는 데, `congr`는 둘 다 한꺼번에 바꾸는 데 사용할 수 있습니다.

```lean
variable (α : Type)
variable (a b : α)
variable (f g : α → Nat)
variable (h₁ : a = b)
variable (h₂ : f = g)

example : f a = f b := congrArg f h₁
example : f a = g a := congrFun h₂ a
example : f a = g b := congr h₂ h₁
```

Lean의 라이브러리에는 다음과 같은 흔한 항등식(common identities)들이 많이 들어 있습니다.

```lean
variable (a b c : Nat)

example : a + 0 = a := Nat.add_zero a
example : 0 + a = a := Nat.zero_add a
example : a * 1 = a := Nat.mul_one a
example : 1 * a = a := Nat.one_mul a
example : a + b = b + a := Nat.add_comm a b
example : a + b + c = a + (b + c) := Nat.add_assoc a b c
example : a * b = b * a := Nat.mul_comm a b
example : a * b * c = a * (b * c) := Nat.mul_assoc a b c
example : a * (b + c) = a * b + a * c := Nat.mul_add a b c
example : a * (b + c) = a * b + a * c := Nat.left_distrib a b c
example : (a + b) * c = a * c + b * c := Nat.add_mul a b c
example : (a + b) * c = a * c + b * c := Nat.right_distrib a b c
```

`Nat.mul_add`와 `Nat.add_mul`은 각각 `Nat.left_distrib`와 `Nat.right_distrib`의 다른 이름(alternative name)이라는 점에 주목하세요. 위 성질들은 자연수 타입 `Nat`에 대해 진술되어 있습니다.

다음은 자연수에서의 계산(calculation) 예제로, 치환과 결합법칙(associativity), 분배법칙(distributivity)을 함께 사용합니다.

```lean
example (x y : Nat) :
    (x + y) * (x + y) =
    x * x + y * x + x * y + y * y :=
  have h1 : (x + y) * (x + y) = (x + y) * x + (x + y) * y :=
    Nat.mul_add (x + y) x y
  have h2 : (x + y) * (x + y) = x * x + y * x + (x * y + y * y) :=
    (Nat.add_mul x y x) ▸ (Nat.add_mul x y y) ▸ h1
  h2.trans (Nat.add_assoc (x * x + y * x) (x * y) (y * y)).symm

variable {α : Type u}
` `lean (show := false)
example {α : Type u} {x y : α} {h : x = y} {p : α → Prop} {e : p x} : p y := h ▸ e
```

`Eq.subst`의 두 번째 암시적 매개변수(implicit parameter)는 치환이 일어날 문맥(context)을 제공하며, 그 타입은 `α → Prop`입니다. 따라서 이 술어(predicate)를 추론하려면 고차 단일화(higher-order unification)의 한 사례가 필요합니다. 완전한 일반성에서 고차 단일자가 존재하는지 판단하는 문제는 결정 불가능(undecidable)하므로, Lean은 이 문제에 대해 완전하지 않고 근사적인 해결책만 제공할 수 있습니다. 그 결과 `Eq.subst`는 항상 사용자가 원하는 대로 동작하지는 않습니다. 매크로 `h ▸ e`는 이 암시적 매개변수를 계산하기 위해 더 효과적인 휴리스틱(heuristics)을 사용하므로, `Eq.subst`를 직접 적용하면 실패하는 상황에서도 성공하는 경우가 많습니다.

등식 추론(equational reasoning)은 매우 흔하고 중요하기 때문에 Lean은 이를 더 효과적으로 수행할 여러 장치를 제공합니다. 다음 절에서는 계산식 증명(calculational proof)을 더 자연스럽고 명료하게 쓸 수 있는 구문(syntax)을 소개합니다. 하지만 더 중요한 것은, 항 재작성(term rewriting), 단순화기(simplifier), 그 밖의 자동화(automation)가 등식 추론을 지원한다는 점입니다. 항 재작성기와 단순화기는 다음 절에서 간단히 설명하고, 다음 장에서 더 자세히 다룹니다.

# 계산식 증명(Calculational Proofs)
%%%
tag := "calculational-proofs"
%%%

계산식 증명(calculational proof)은 기본적으로 동등성의 추이성(transitivity) 같은 원리로 합성(composition)될 중간 결과들의 사슬(chain)입니다. Lean에서 계산식 증명은 키워드 `calc`로 시작하며, 구문은 다음과 같습니다.

```
calc
  <expr>_0  'op_1'  <expr>_1  ':='  <proof>_1
  '_'       'op_2'  <expr>_2  ':='  <proof>_2
  ...
  '_'       'op_n'  <expr>_n  ':='  <proof>_n
```

`calc` 안의 관계(relations)는 모두 같은 들여쓰기(indentation)를 가진다는 점에 유의하세요. 각 `<proof>_i`는 `<expr>_{i-1} op_i <expr>_i`에 대한 증명입니다.

첫 번째 관계(즉 `<expr>_0` 바로 뒤)에서도 `_`를 사용할 수 있습니다. 이렇게 하면 관계/증명 쌍의 열을 나란히 맞추기 편합니다.

```
calc <expr>_0
    '_' 'op_1' <expr>_1 ':=' <proof>_1
    '_' 'op_2' <expr>_2 ':=' <proof>_2
    ...
    '_' 'op_n' <expr>_n ':=' <proof>_n
```

다음은 예시입니다.

```lean
variable (a b c d e : Nat)

theorem T
    (h1 : a = b)
    (h2 : b = c + 1)
    (h3 : c = d)
    (h4 : e = 1 + d) :
    a = e :=
  calc
    a = b      := h1
    _ = c + 1  := h2
    _ = d + 1  := congrArg Nat.succ h3
    _ = 1 + d  := Nat.add_comm d 1
    _ = e      := Eq.symm h4
```

이 증명 스타일은 `simp` 전술(tactic)과 `rw` 전술을 함께 사용할 때 특히 효과적입니다. 이 둘은 다음 장에서 더 자세히 다룹니다. 예를 들어 위 증명은 재작성(rewrite)을 뜻하는 `rw`를 사용해 다음과 같이 쓸 수 있습니다.

```lean
variable (a b c d e : Nat)

theorem T
    (h1 : a = b)
    (h2 : b = c + 1)
    (h3 : c = d)
    (h4 : e = 1 + d) :
    a = e :=
  calc
    a = b      := by rw h1
    _ = c + 1  := by rw h2
    _ = d + 1  := by rw h3
    _ = 1 + d  := by rw Nat.add_comm
    _ = e      := by rw h4
```

본질적으로 `rw` 전술은 주어진 등식(가정, 정리 이름, 또는 복합 항일 수 있음)을 사용하여 목표(goal)를 “재작성”합니다. 그 결과 목표가 `t = t` 형태의 항등식으로 줄어들면, 전술은 반사성(reflexivity)을 적용해 이를 증명합니다.

재작성은 순차적으로 적용할 수 있으므로 위 증명은 더 짧게 다음처럼 쓸 수 있습니다.

```lean
variable (a b c d e : Nat)

theorem T
    (h1 : a = b)
    (h2 : b = c + 1)
    (h3 : c = d)
    (h4 : e = 1 + d) :
    a = e :=
  calc
    a = d + 1  := by rw h1, h2, h3
    _ = 1 + d  := by rw Nat.add_comm
    _ = e      := by rw h4
```

더 나아가 다음처럼도 쓸 수 있습니다.

```lean
variable (a b c d e : Nat)

theorem T
    (h1 : a = b)
    (h2 : b = c + 1)
    (h3 : c = d)
    (h4 : e = 1 + d) :
    a = e :=
  by rw h1, h2, h3, Nat.add_comm, h4
```

반면 `simp` 전술은 주어진 항등식들을 목표 전체에 걸쳐, 적용 가능한 곳이면 어디서든, 어떤 순서로든 반복 적용하여 재작성합니다. 또한 시스템에 미리 선언된 다른 규칙들도 사용하며, 순환(loop)을 피하기 위해 교환법칙(commutativity)도 영리하게 적용합니다. 따라서 다음과 같이도 정리를 증명할 수 있습니다.

```lean
variable (a b c d e : Nat)

theorem T
    (h1 : a = b)
    (h2 : b = c + 1)
    (h3 : c = d)
    (h4 : e = 1 + d) :
    a = e :=
  by simp h1, h2, h3, Nat.add_comm, h4
```

`rw`와 `simp`의 변형(variations)에 대해서는 다음 장에서 논의하겠습니다.

`calc` 명령은 어떤 형태로든 추이성(transitivity)을 지원하는 임의의 관계에 맞게 설정할 수 있습니다. 심지어 서로 다른 관계들을 결합해서 쓸 수도 있습니다.

```lean
variable (a b c d : Nat)
example (h1 : a = b) (h2 : b ≤ c) (h3 : c + 1 < d) : a < d :=
  calc
    a = b     := h1
    _ < b + 1 := Nat.lt_succ_self b
    _ ≤ c + 1 := Nat.succ_le_succ h2
    _ < d     := h3
```

새로운 `Trans` 타입 클래스(type class) 인스턴스(instance)를 추가해 `calc`에 새 추이 정리를 “가르칠” 수도 있습니다. 타입 클래스는 뒤에서 소개하지만, 다음의 작은 예는 새로운 `Trans` 인스턴스를 사용해 `calc` 표기를 어떻게 확장하는지 보여 줍니다.

```lean
def divides (x y : Nat) : Prop :=
  ∃ k, k*x = y

def divides_trans (h₁ : divides x y) (h₂ : divides y z) : divides x z :=
  let ⟨k₁, d₁⟩ := h₁
  let ⟨k₂, d₂⟩ := h₂
  ⟨k₁ * k₂, by rw Nat.mul_comm k₁ k₂, Nat.mul_assoc, d₁, d₂⟩

def divides_mul (x : Nat) (k : Nat) : divides x (k*x) :=
  ⟨k, rfl⟩

instance : Trans divides divides divides where
  trans := divides_trans

example (h₁ : divides x y) (h₂ : y = z) : divides x (2*z) :=
  calc
    divides x y     := h₁
    _ = z           := h₂
    divides _ (2*z) := divides_mul ..

infix:50 " | " => divides

example (h₁ : divides x y) (h₂ : y = z) : divides x (2*z) :=
  calc
    x | y   := h₁
    _ = z   := h₂
    _ | 2*z := divides_mul ..
```

위 예는, 관계에 대한 중위 표기(infix notation)가 없어도 `calc`를 쓸 수 있다는 점도 분명히 보여 줍니다. Lean에는 이미 나눗셈 가능성(divisibility)에 대한 표준 유니코드 표기 `∣`가 들어 있는데(`\dvd` 또는 `\mid`로 입력 가능), 위 예에서는 충돌을 피하기 위해 평범한 세로 막대(vertical bar)를 사용했습니다. 하지만 실제로는 이것은 좋은 생각이 아닙니다. `match ... with` 식에서 쓰이는 ASCII `|`와 혼동될 위험이 있기 때문입니다.

`calc`를 사용하면 앞 절의 증명을 더 자연스럽고 명료하게 쓸 수 있습니다.

```lean
variable (x y : Nat)

example : (x + y) * (x + y) = x * x + y * x + x * y + y * y :=
  calc
    (x + y) * (x + y) = (x + y) * x + (x + y) * y  :=
      by rw Nat.mul_add
    _ = x * x + y * x + (x + y) * y                :=
      by rw Nat.add_mul
    _ = x * x + y * x + (x * y + y * y)            :=
      by rw Nat.add_mul
    _ = x * x + y * x + x * y + y * y              :=
      by rw ←Nat.add_assoc
```

여기서는 대안적인 `calc` 표기도 고려할 만합니다. 첫 번째 식이 이처럼 길 때는, 첫 번째 관계에도 `_`를 쓰는 편이 모든 관계를 자연스럽게 맞춰 줍니다.

```lean
variable (x y : Nat)

example : (x + y) * (x + y) = x * x + y * x + x * y + y * y :=
  calc (x + y) * (x + y)
    _ = (x + y) * x + (x + y) * y       :=
      by rw Nat.mul_add
    _ = x * x + y * x + (x + y) * y     :=
      by rw Nat.add_mul
    _ = x * x + y * x + (x * y + y * y) :=
      by rw Nat.add_mul
    _ = x * x + y * x + x * y + y * y   :=
      by rw ←Nat.add_assoc
```

여기서 `Nat.add_assoc` 앞의 왼쪽 화살표(left arrow)는 재작성 시 그 항등식을 반대 방향(opposite direction)으로 사용하라는 뜻입니다. (`\l`로 입력하거나 ASCII 대응물 `<-`를 쓸 수도 있습니다.) 간결함(brevity)을 원한다면 `rw`와 `simp`만으로도 충분합니다.

```lean
variable (x y : Nat)
example : (x + y) * (x + y) = x * x + y * x + x * y + y * y := by
  rw Nat.mul_add, Nat.add_mul, Nat.add_mul, ←Nat.add_assoc

example : (x + y) * (x + y) = x * x + y * x + x * y + y * y := by
  simp Nat.mul_add, Nat.add_mul, Nat.add_assoc
```

# 존재 한정자(The Existential Quantifier)
%%%
tag := "the-existential-quantifier"
%%%

마지막으로 존재 한정자(existential quantifier)를 생각해 봅시다. 이것은 `exists x : α, p x` 또는 `∃ x : α, p x`로 쓸 수 있습니다. 두 표현 모두 실제로는 Lean 라이브러리에 정의된 좀 더 장황한 식 `Exists (fun x : α => p x)`의 편리한 축약 표기(abbreviation)입니다.

이제는 예상할 수 있듯이, 라이브러리에는 도입 규칙과 제거 규칙이 모두 들어 있습니다. 도입 규칙은 간단합니다. `∃ x : α, p x`를 증명하려면 적절한 항 `t`와 `p t`의 증명을 제시하면 충분합니다. 다음은 몇 가지 예입니다.

```lean
example : ∃ x : Nat, x > 0 :=
  have h : 1 > 0 := Nat.zero_lt_succ 0
  Exists.intro 1 h

example (x : Nat) (h : x > 0) : ∃ y, y < x :=
  Exists.intro 0 h

example (x y z : Nat) (hxy : x < y) (hyz : y < z) : ∃ w, x < w ∧ w < z :=
  Exists.intro y (And.intro hxy hyz)

#check @Exists.intro -- @Exists.intro : ∀ {α : Sort u_1} {p : α → Prop} (w : α), p w → Exists p

variable {t : α} {p : α → Prop} (h : p t)
```
존재 명제의 타입이 문맥에서 분명할 때는 `Exists.intro t h` 대신 익명 생성자 표기(anonymous constructor notation) `⟨t, h⟩`를 사용할 수 있습니다.

```lean
example : ∃ x : Nat, x > 0 :=
  have h : 1 > 0 := Nat.zero_lt_succ 0
  ⟨1, h⟩

example (x : Nat) (h : x > 0) : ∃ y, y < x :=
  ⟨0, h⟩

example (x y z : Nat) (hxy : x < y) (hyz : y < z) : ∃ w, x < w ∧ w < z :=
  ⟨y, hxy, hyz⟩

variable (p : α → Prop) (g : Nat → Nat → Nat) (hg : g 0 0 = 0)
```

`Exists.intro`에는 암시적 인자들이 있다는 점에 주목하세요. Lean은 결론 `∃ x, p x` 안의 술어 `p : α → Prop`를 추론해야 합니다. 이것은 자명한 일이 아닙니다. 예를 들어 `hg : g 0 0 = 0`가 있고 `Exists.intro 0 hg`라고 쓰면, 술어 `p`의 가능한 값은 여러 가지입니다. 예컨대 `∃ x, g x x = x`, `∃ x, g x x = 0`, `∃ x, g x 0 = x` 등에 해당할 수 있습니다. Lean은 문맥을 사용해 그중 어떤 것이 적절한지 추론합니다. 다음 예에서는 옵션 `pp.explicit`를 `true`로 설정하여 pretty-printer(출력 정리기)가 암시적 인자도 보여 주도록 해서 이 점을 확인합니다.

```lean
variable (g : Nat → Nat → Nat)

theorem gex1 (hg : g 0 0 = 0) : ∃ x, g x x = x := ⟨0, hg⟩
theorem gex2 (hg : g 0 0 = 0) : ∃ x, g x 0 = x := ⟨0, hg⟩
theorem gex3 (hg : g 0 0 = 0) : ∃ x, g 0 0 = x := ⟨0, hg⟩
theorem gex4 (hg : g 0 0 = 0) : ∃ x, g x x = 0 := ⟨0, hg⟩

set_option pp.explicit true  -- display implicit arguments

#print gex1

#print gex2

#print gex3

#print gex4

variable (q : Prop) (α : Type u) (p : α → Prop) (w : α) (x : α)
```

`Exists.intro`는 진술의 본문(body)으로부터 증인(witness)을 숨기기 때문에 정보 은닉(information-hiding) 연산으로 볼 수 있습니다. 반대로 존재 제거 규칙(existential elimination rule) `Exists.elim`은 그 반대 일을 합니다. `∃ x : α, p x`로부터 명제 `q`를 증명하도록 허용하는데, 그 방법은 임의의 값 `w`에 대해 `p w`가 성립한다고 가정했을 때 `q`가 따라옴을 보이는 것입니다. 대략적으로 말하면 `p x`를 만족하는 어떤 `x`가 있다는 것을 알고 있으므로, 그 원소에 `w`라는 이름을 붙일 수 있습니다. 만약 `q`가 `w`를 언급하지 않는다면, `p w`로부터 `q`가 따라옴을 보이는 것은 곧 그런 `x`의 존재로부터 `q`가 따라옴을 보이는 것과 같습니다. 다음은 예시입니다.

```lean
variable (α : Type) (p q : α → Prop)

example (h : ∃ x, p x ∧ q x) : ∃ x, q x ∧ p x :=
  Exists.elim h
    (fun w =>
     fun hw : p w ∧ q w =>
     show ∃ x, q x ∧ p x from ⟨w, hw.right, hw.left⟩)

variable {α : Type u} (p : α → Prop) {β : α → Type} (a : α) (h : p a) (h' : β a)
```

존재 제거 규칙을 논리합(or) 제거 규칙과 비교해 보는 것도 도움이 됩니다. `∃ x : α, p x`라는 주장은, `a`가 `α`의 모든 원소를 훑어 나갈 때 명제 `p a`들의 큰 논리합(big disjunction)으로 생각할 수 있습니다. 익명 생성자 표기 `⟨w, hw.right, hw.left⟩`는 중첩된 생성자 적용(nested constructor application)을 축약한 것이라는 점도 보세요. 즉 `⟨w, ⟨hw.right, hw.left⟩⟩`라고 써도 됩니다.

존재 명제(existential proposition)는 의존형 절에서 설명한 시그마 타입(sigma type)과 매우 비슷합니다. 차이는 존재 명제는 _명제_이고, 시그마 타입은 _타입_이라는 점입니다. 그 밖에는 매우 유사합니다. 술어 `p : α → Prop`와 타입 족(family of types) `β : α → Type`가 있고, `a : α`, `h : p a`, `h' : β a`가 있을 때, 항 `Exists.intro a h`는 `(∃ x : α, p x) : Prop` 타입을 가지는 반면 `Sigma.mk a h'`는 `(Σ x : α, β x)` 타입을 가집니다. `∃`와 `Σ`의 유사성 역시 커리-하워드 동형(Curry-Howard isomorphism)의 또 다른 사례입니다.

Lean은 `match` 식(expression)을 사용해 존재 한정자를 더 편리하게 제거하는 방법도 제공합니다.

```lean
variable (α : Type) (p q : α → Prop)

example (h : ∃ x, p x ∧ q x) : ∃ x, q x ∧ p x :=
  match h with
  | ⟨w, hw⟩ => ⟨w, hw.right, hw.left⟩
```

`match` 식은 Lean의 함수 정의(function definition) 체계의 일부로서, 복잡한 함수를 정의하기 위한 편리하고 표현력 있는 방법을 제공합니다. 다시 한 번, 이 메커니즘을 증명 작성에도 전용할 수 있게 해 주는 것은 커리-하워드 동형입니다. `match` 문장은 존재 명제를 성분 `w`와 `hw`로 “분해(destruct)”하고, 그다음 이들을 문장 본문에서 사용하여 명제를 증명할 수 있게 합니다. 더 명확하게 하려면 `match`에서 사용하는 타입을 명시적으로 적어 줄 수도 있습니다.

```lean
variable (α : Type) (p q : α → Prop)

example (h : ∃ x, p x ∧ q x) : ∃ x, q x ∧ p x :=
  match h with
  | ⟨(w : α), (hw : p w ∧ q w)⟩ => ⟨w, hw.right, hw.left⟩
```

심지어 `match` 문장을 사용해 연언(conjunction)도 동시에 분해할 수 있습니다.

```lean
variable (α : Type) (p q : α → Prop)

example (h : ∃ x, p x ∧ q x) : ∃ x, q x ∧ p x :=
  match h with
  | ⟨w, hpw, hqw⟩ => ⟨w, hqw, hpw⟩
```

Lean은 패턴 매칭(pattern-matching) `let` 식도 제공합니다.

```lean
variable (α : Type) (p q : α → Prop)

example (h : ∃ x, p x ∧ q x) : ∃ x, q x ∧ p x :=
  let ⟨w, hpw, hqw⟩ := h
  ⟨w, hqw, hpw⟩
```

이것은 본질적으로 위의 `match` 구문의 다른 표기일 뿐입니다. Lean은 `fun` 식 안에서도 암시적인 `match`를 허용합니다.

```lean
variable (α : Type) (p q : α → Prop)

example : (∃ x, p x ∧ q x) → ∃ x, q x ∧ p x :=
  fun ⟨w, hpw, hqw⟩ => ⟨w, hqw, hpw⟩
```

이 모든 변형이 더 일반적인 패턴 매칭 구문의 사례라는 점은 귀납과 재귀(Induction and Recursion) 장에서 다시 보게 될 것입니다.

```
def IsEven (a : Nat) := ∃ b, a = 2 * b
variable (a : Nat)
```

다음 예에서는 `IsEven a`를 `∃ b, a = 2 * b`로 정의하고, 두 짝수(even number)의 합이 짝수임을 보입니다.

```lean
def IsEven (a : Nat) := ∃ b, a = 2 * b

theorem even_plus_even (h1 : IsEven a) (h2 : IsEven b) :
    IsEven (a + b) :=
  Exists.elim h1 (fun w1 (hw1 : a = 2 * w1) =>
  Exists.elim h2 (fun w2 (hw2 : b = 2 * w2) =>
    Exists.intro (w1 + w2)
      (calc a + b
        _ = 2 * w1 + 2 * w2 := by rw hw1, hw2
        _ = 2 * (w1 + w2)   := by rw Nat.mul_add)))
```

이 장에서 설명한 여러 장치들, 즉 `match` 문, 익명 생성자, 그리고 `rewrite` 전술을 사용하면 이 증명을 다음처럼 간결하게 쓸 수 있습니다.

```lean
def IsEven (a : Nat) := ∃ b, a = 2 * b

theorem even_plus_even (h1 : IsEven a) (h2 : IsEven b) :
    IsEven (a + b) :=
  match h1, h2 with
  | ⟨w1, hw1⟩, ⟨w2, hw2⟩ =>
    ⟨w1 + w2, by rw hw1, hw2, Nat.mul_add⟩
```

구성적(constructive) `or`가 고전적(classical) `or`보다 더 강한 것처럼, 구성적 `exists` 역시 고전적 `exists`보다 더 강합니다. 예를 들어 다음 함의는 고전적 추론(classical reasoning)을 필요로 합니다. 구성적 관점에서는 모든 `x`가 `¬ p`를 만족하는 것은 아니라는 사실을 아는 것과, `p`를 만족하는 특정한 `x` 하나를 실제로 가지고 있는 것은 같지 않기 때문입니다.

```lean
open Classical
variable (p : α → Prop)

example (h : ¬ ∀ x, ¬ p x) : ∃ x, p x :=
  byContradiction
    (fun h1 : ¬ ∃ x, p x =>
      have h2 : ∀ x, ¬ p x :=
        fun x =>
        fun h3 : p x =>
        have h4 : ∃ x, p x := ⟨x, h3⟩
        show False from h1 h4
      show False from h h2)
```

아래에는 존재 한정자와 관련된 자주 쓰이는 항등식들이 몇 가지 나옵니다. 아래 연습에서는 가능한 한 많이 직접 증명해 보기를 권합니다. 또한 어느 것들이 비구성적(nonconstructive)인지, 따라서 어떤 형태로든 고전적 추론을 필요로 하는지도 스스로 판별해 보세요.

```lean
open Classical

variable (α : Type) (p q : α → Prop)
variable (r : Prop)

example : (∃ x : α, r) → r := sorry
example (a : α) : r → (∃ x : α, r) := sorry
example : (∃ x, p x ∧ r) ↔ (∃ x, p x) ∧ r := sorry
example : (∃ x, p x ∨ q x) ↔ (∃ x, p x) ∨ (∃ x, q x) := sorry

example : (∀ x, p x) ↔ ¬ (∃ x, ¬ p x) := sorry
example : (∃ x, p x) ↔ ¬ (∀ x, ¬ p x) := sorry
example : (¬ ∃ x, p x) ↔ (∀ x, ¬ p x) := sorry
example : (¬ ∀ x, p x) ↔ (∃ x, ¬ p x) := sorry

example : (∀ x, p x → r) ↔ (∃ x, p x) → r := sorry
example (a : α) : (∃ x, p x → r) ↔ (∀ x, p x) → r := sorry
example (a : α) : (∃ x, r → p x) ↔ (r → ∃ x, p x) := sorry
```

두 번째 예와 마지막 두 예는, 타입 `α`의 원소가 적어도 하나 `a`는 존재한다는 가정을 필요로 한다는 점에 주목하세요.

다음은 그중 비교적 어려운 두 문제의 해답입니다.

```lean
open Classical

variable (α : Type) (p q : α → Prop)
variable (a : α)
variable (r : Prop)

example : (∃ x, p x ∨ q x) ↔ (∃ x, p x) ∨ (∃ x, q x) :=
  Iff.intro
    (fun ⟨a, (h1 : p a ∨ q a)⟩ =>
      Or.elim h1
        (fun hpa : p a => Or.inl ⟨a, hpa⟩)
        (fun hqa : q a => Or.inr ⟨a, hqa⟩))
    (fun h : (∃ x, p x) ∨ (∃ x, q x) =>
      Or.elim h
        (fun ⟨a, hpa⟩ => ⟨a, (Or.inl hpa)⟩)
        (fun ⟨a, hqa⟩ => ⟨a, (Or.inr hqa)⟩))

example : (∃ x, p x → r) ↔ (∀ x, p x) → r :=
  Iff.intro
    (fun ⟨b, (hb : p b → r)⟩ =>
     fun h2 : ∀ x, p x =>
     show r from hb (h2 b))
    (fun h1 : (∀ x, p x) → r =>
     show ∃ x, p x → r from
       byCases
         (fun hap : ∀ x, p x => ⟨a, λ h' => h1 hap⟩)
         (fun hnap : ¬ ∀ x, p x =>
          byContradiction
            (fun hnex : ¬ ∃ x, p x → r =>
              have hap : ∀ x, p x :=
                fun x =>
                byContradiction
                  (fun hnp : ¬ p x =>
                    have hex : ∃ x, p x → r := ⟨x, (fun hp => absurd hp hnp)⟩
                    show False from hnex hex)
              show False from hnap hap)))
```

# 증명 언어에 대한 추가 설명(More on the Proof Language)
%%%
tag := "more-on-the-proof-language"
%%%

지금까지 `fun`, `have`, `show` 같은 키워드가 비형식적인 수학적 증명의 구조를 닮은 형식적 증명 항(formal proof term)을 작성하게 해 준다는 것을 보았습니다. 이 절에서는 실전에서 자주 유용한 증명 언어(proof language)의 몇 가지 추가 기능을 살펴봅니다.

먼저 익명 `have` 식(anonymous `have` expression)을 사용하면 별도의 이름(label)을 붙이지 않고 보조 목표(auxiliary goal)를 도입할 수 있습니다. 이렇게 마지막으로 도입된 식은 키워드 `this`로 참조할 수 있습니다.

```lean
variable (f : Nat → Nat)
variable (h : ∀ x : Nat, f x ≤ f (x + 1))

example : f 0 ≤ f 3 :=
  have : f 0 ≤ f 1 := h 0
  have : f 0 ≤ f 2 := Nat.le_trans this (h 1)
  show f 0 ≤ f 3 from Nat.le_trans this (h 2)
```

증명은 한 사실에서 다음 사실로 이어지는 흐름을 갖는 경우가 많기 때문에, 이런 방식은 많은 이름이 만드는 군더더기(clutter)를 줄이는 데 효과적일 수 있습니다.

목표를 추론할 수 있는 경우에는 `by assumption`을 써서 Lean에게 증명을 채우게 할 수도 있습니다.

```lean
variable (f : Nat → Nat)
variable (h : ∀ x : Nat, f x ≤ f (x + 1))

example : f 0 ≤ f 3 :=
  have : f 0 ≤ f 1 := h 0
  have : f 0 ≤ f 2 := Nat.le_trans (by assumption) (h 1)
  show f 0 ≤ f 3 from Nat.le_trans (by assumption) (h 2)
```

이 표기는 Lean에게 `assumption` 전술을 사용하라고 지시합니다. 그러면 그 전술은 지역 문맥(local context)에서 적절한 가정(hypothesis)을 찾아 목표를 증명합니다. `assumption` 전술은 다음 장에서 더 자세히 다룹니다.

```
variable {p : Prop} (prf : p)
```
또한 `‹p›`라고 써서 Lean에게 문맥 속에서 `p`의 증명을 찾아 넣게 할 수도 있습니다. 여기서 `p`는 찾고 싶은 증명의 대상 명제입니다. 이 모서리 인용부호(corner quotes)는 각각 `\f<`와 `\f>`로 입력할 수 있습니다. 문자 “f”는 프랑스어(French)를 뜻하는데, 이 유니코드 기호들이 프랑스식 따옴표(French quotation marks)로도 쓰이기 때문입니다. 실제로 이 표기는 Lean에서 다음과 같이 정의되어 있습니다.

```lean
notation "‹" p "›" => show p by assumption
```

이 방식은 `by assumption`을 쓰는 것보다 더 견고합니다. 필요한 가정의 타입이 명시적으로 주어지기 때문입니다. 또한 증명을 더 읽기 쉽게 만들어 줍니다. 다음은 조금 더 정교한 예입니다.

```lean
variable (f : Nat → Nat)
variable (h : ∀ x : Nat, f x ≤ f (x + 1))

example : f 0 ≥ f 1 → f 1 ≥ f 2 → f 0 = f 2 :=
  fun _ : f 0 ≥ f 1 =>
  fun _ : f 1 ≥ f 2 =>
  have : f 0 ≥ f 2 := Nat.le_trans ‹f 1 ≥ f 2› ‹f 0 ≥ f 1›
  have : f 0 ≤ f 2 := Nat.le_trans (h 0) (h 1)
  show f 0 = f 2 from Nat.le_antisymm this ‹f 0 ≥ f 2›
```

이 프랑스식 인용부호는 단지 익명으로 도입된 것만이 아니라, 문맥 안의 _무엇이든(anything)_ 참조하는 데 쓸 수 있다는 점을 기억하세요. 그리고 그 용도는 명제에만 한정되지 않습니다. 다만 데이터를 가리키는 데 쓰는 것은 다소 어색합니다.

```lean
example (n : Nat) : Nat := ‹Nat›
```

뒤에서는 Lean 매크로 시스템을 이용해 증명 언어를 확장하는 방법도 보게 될 것입니다.

# 연습문제(Exercises)
%%%
tag := none
%%%

1. 다음 동치(equivalence)들을 증명해 보세요.

    ```lean
    variable (α : Type) (p q : α → Prop)

    example : (∀ x, p x ∧ q x) ↔ (∀ x, p x) ∧ (∀ x, q x) := sorry
    example : (∀ x, p x → q x) → (∀ x, p x) → (∀ x, q x) := sorry
    example : (∀ x, p x) ∨ (∀ x, q x) → ∀ x, p x ∨ q x := sorry
    ```

   마지막 예에서 역방향 함의(reverse implication)가 왜 도출되지 않는지도 이해해 보세요.

2. 어떤 공식(formula)의 한 성분(component)이 양화된 변수에 의존하지 않을 때는, 그 성분을 전칭 한정자 밖으로 꺼낼 수 있는 경우가 많습니다. 다음을 증명해 보세요. (이 중 두 번째 명제의 한 방향은 고전 논리를 필요로 합니다.)

    ```lean
    variable (α : Type) (p q : α → Prop)
    variable (r : Prop)

    example : α → ((∀ x : α, r) ↔ r) := sorry
    example : (∀ x, p x ∨ r) ↔ (∀ x, p x) ∨ r := sorry
    example : (∀ x, r → p x) ↔ (r → ∀ x, p x) := sorry
    ```

3. 이른바 “이발사 역설(barber paradox)”을 생각해 봅시다. 어떤 마을에 스스로 면도하지 않는 남자들만, 그리고 오직 그런 남자들만 면도해 주는 (남자) 이발사가 있다는 주장입니다. 이것이 모순(contradiction)임을 증명해 보세요.

    ```lean
    variable (men : Type) (barber : men)
    variable (shaves : men → men → Prop)

    example (h : ∀ x : men, shaves barber x ↔ ¬ shaves x x) : False :=
      sorry
    ```
