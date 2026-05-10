import VersoManual
import TPiL.Examples

open Verso.Genre
open Manual hiding tactic
open TPiL

#doc (Manual) "전술(Tactics)" =>

이 장에서는 _전술(tactic)_을 사용하여 증명(proof)을 구성하는 대안적 접근을 설명합니다. 증명 항(proof term)은 수학적 증명의 표현(representation)이고, 전술은 그러한 증명을 어떻게 구성할지를 서술하는 명령(commands), 또는 지시(instructions)입니다. 비형식적으로 말해 수학적 증명을 시작할 때 “정방향을 증명하려면 정의를 펼치고, 이전 보조정리를 적용하고, 단순화하자”라고 말할 수 있습니다. 이것이 독자에게 관련 증명을 어떻게 찾을지를 알려 주는 지시이듯이, 전술은 Lean에게 증명 항을 어떻게 구성할지를 알려 주는 지시입니다. 전술은 증명을 분해하고 한 번에 하나씩 목표(goal)를 처리해 나가는 점진적(incremental) 증명 스타일을 자연스럽게 지원합니다.

전술들의 열(sequence)로 이루어진 증명을, 지금까지 보아 온 증명 항 중심의 작성 방식과 대비하여 “전술 스타일(tactic-style)” 증명이라고 부르겠습니다. 반대로 지금까지 본 방식은 “항 스타일(term-style)” 증명이라고 부르겠습니다. 두 방식은 각각 장단점이 있습니다. 예를 들어 전술 스타일 증명은 각 지시의 결과를 독자가 예측하거나 짐작해야 하므로 읽기 어려울 수 있습니다. 하지만 더 짧고 쓰기 쉬운 경우도 많습니다. 또한 자동화된 절차들 자체가 전술이기 때문에, 전술은 Lean의 자동화를 활용하는 입구 역할도 합니다.

# 전술 모드에 들어가기(Entering Tactic Mode)
%%%
tag := "entering-tactic-mode"
%%%


개념적으로 보면 정리(theorem)를 진술하거나 `have` 문장을 도입하는 것은 하나의 목표(goal)를 생성합니다. 즉 기대되는 타입(expected type)을 갖는 항을 구성해야 한다는 목표가 생깁니다. 예를 들어 다음 코드는 상수 `p q : Prop`, `hp : p`, `hq : q`가 있는 문맥(context)에서 타입 `p ∧ q ∧ p`의 항을 구성하는 목표를 만듭니다.

```lean
theorem test (p q : Prop) (hp : p) (hq : q) : p ∧ q ∧ p := by
  sorry
```

이 목표는 다음과 같이 적을 수 있습니다.

```text
p : Prop
q : Prop
hp : p
hq : q
⊢ p ∧ q ∧ p
```

실제로 위 예제에서 `sorry`를 밑줄 `_`로 바꾸면, Lean은 바로 이 목표가 풀리지 않은 채 남아 있다고 보고합니다.

보통은 이런 목표를 명시적인 항(explicit term)을 써서 해결합니다. 그러나 항이 와야 하는 곳이면 어디든 Lean은 대신 `by <tactics>` 블록을 넣을 수 있게 해 줍니다. 여기서 `<tactics>`는 세미콜론이나 줄바꿈으로 구분된 명령들의 열입니다. 위 정리는 다음과 같이 증명할 수 있습니다.

```lean
theorem test (p q : Prop) (hp : p) (hq : q) : p ∧ q ∧ p :=
  by apply And.intro
     exact hp
     apply And.intro
     exact hq
     exact hp
```

우리는 흔히 `by` 키워드를 앞줄 끝에 두고, 위 예를 다음처럼 씁니다.

```lean
theorem test (p q : Prop) (hp : p) (hq : q) : p ∧ q ∧ p := by
  apply And.intro
  exact hp
  apply And.intro
  exact hq
  exact hp
```

`apply` 전술은 식(expression)을 0개 이상의 인자를 받는 함수(function)를 나타내는 것으로 보고 적용합니다. 이 전술은 현재 목표의 결론(conclusion)과 그 식을 단일화(unify)하고, 이후의 인자들이 앞선 인자에 의존하지 않는 한 남은 인자들에 대한 새로운 목표를 만듭니다. 위 예에서 `apply And.intro`는 두 개의 하위 목표(subgoals)를 만듭니다.

```text
case left
p : Prop
q : Prop
hp : p
hq : q
⊢ p

case right
p : Prop
q : Prop
hp : p
hq : q
⊢ q ∧ p
```

첫 번째 목표는 `exact hp` 명령으로 해결됩니다. `exact` 명령은 본질적으로 `apply`의 변형으로, 주어진 식이 목표를 정확히 채워야 한다는 뜻을 명시합니다. 전술 증명에서는 실패가 무언가 잘못되었음을 알려 주므로 `exact`를 쓰는 것이 바람직한 습관입니다. 또 `exact`는 적용되는 식을 처리할 때 정교화기(elaborator)가 목표의 대상(target)으로부터 기대되는 타입을 고려하므로 `apply`보다 더 견고합니다. 하지만 이 경우에는 `apply`를 써도 똑같이 작동합니다.

결과로 생성된 증명 항은 `#print` 명령으로 볼 수 있습니다.

```lean
theorem test (p q : Prop) (hp : p) (hq : q) : p ∧ q ∧ p := by
  apply And.intro
  exact hp
  apply And.intro
  exact hq
  exact hp

#print test
```

전술 스크립트(tactic script)는 점진적으로 작성할 수 있습니다. VS Code에서는 `Ctrl` `Shift` `Enter`를 눌러 메시지 창(messages window)을 열 수 있으며, 그러면 커서가 전술 블록 안에 있을 때마다 현재 목표를 보여 줍니다. 증명이 미완성이면 `by` 토큰 아래에 빨간 물결선(red squiggly line)이 표시되고, 오류 메시지에는 남은 목표들이 들어 있습니다.

전술 명령은 단순한 식별자(identifier)뿐 아니라 복합 표현식(compound expression)도 인자로 받을 수 있습니다. 다음은 바로 앞 증명의 더 짧은 버전입니다.

```lean
theorem test (p q : Prop) (hp : p) (hq : q) : p ∧ q ∧ p := by
  apply And.intro hp
  exact And.intro hq hp
```

예상할 수 있듯이, 이것은 정확히 같은 증명 항을 만듭니다.

```lean
theorem test (p q : Prop) (hp : p) (hq : q) : p ∧ q ∧ p := by
 apply And.intro hp
 exact And.intro hq hp

#print test
```

여러 전술 적용을 세미콜론으로 이어서 한 줄에 쓸 수도 있습니다.

```lean
theorem test (p q : Prop) (hp : p) (hq : q) : p ∧ q ∧ p := by
  apply And.intro hp; exact And.intro hq hp
```

여러 하위 목표를 생성할 수 있는 전술은 흔히 그 목표들에 태그(tag)를 붙입니다. 예를 들어 `apply And.intro` 전술은 첫 번째 하위 목표에 `left`, 두 번째에 `right`라는 태그를 붙였습니다. `apply` 전술의 경우 이러한 태그는 `And.intro` 선언에서 사용된 매개변수(parameter) 이름으로부터 유추됩니다. `case <tag> => <tactics>` 표기를 사용하면 전술을 구조화(structure)할 수 있습니다. 다음은 이 장의 첫 번째 전술 증명을 구조화한 버전입니다.

```lean
theorem test (p q : Prop) (hp : p) (hq : q) : p ∧ q ∧ p := by
  apply And.intro
  case left => exact hp
  case right =>
    apply And.intro
    case left => exact hq
    case right => exact hp
```

`case` 표기를 사용하면 하위 목표 `left`보다 `right`를 먼저 해결할 수도 있습니다.

```lean
theorem test (p q : Prop) (hp : p) (hq : q) : p ∧ q ∧ p := by
  apply And.intro
  case right =>
    apply And.intro
    case left => exact hq
    case right => exact hp
  case left => exact hp
```

Lean은 `case` 블록 내부에서 다른 목표들을 숨긴다는 점에 유의하세요. `case left =>` 뒤의 증명 상태는 다음과 같습니다.

```text
p : Prop
q : Prop
hp : p
hq : q
⊢ q
```

이때 `case`가 선택된 목표에 “초점(focus)”을 맞춘다고 말합니다. 더 나아가, 선택된 목표가 `case` 블록의 끝에서 완전히 해결되지 않으면 Lean은 오류를 표시합니다.

간단한 하위 목표라면 태그로 그것을 직접 선택할 만한 가치가 없을 수도 있지만, 그래도 증명을 구조화하고 싶을 수 있습니다. Lean은 증명을 구조화하기 위해 “불릿(bullet)” 표기 `. <tactics>` 또는 `· <tactics>`도 제공합니다.

```lean
theorem test (p q : Prop) (hp : p) (hq : q) : p ∧ q ∧ p := by
  apply And.intro
  . exact hp
  . apply And.intro
    . exact hq
    . exact hp
```

# 기본 전술(Basic Tactics)
%%%
tag := "basic-tactics"
%%%

`apply`와 `exact` 외에도 유용한 전술로 `intro`가 있습니다. 이것은 가정(hypothesis)을 도입합니다. 다음은 이전 장에서 증명했던 명제 논리(propositional logic)의 항등식 하나를, 이제 전술을 사용해 증명한 예입니다.

```lean
example (p q r : Prop) : p ∧ (q ∨ r) ↔ (p ∧ q) ∨ (p ∧ r) := by
  apply Iff.intro
  . intro h
    apply Or.elim (And.right h)
    . intro hq
      apply Or.inl
      apply And.intro
      . exact And.left h
      . exact hq
    . intro hr
      apply Or.inr
      apply And.intro
      . exact And.left h
      . exact hr
  . intro h
    apply Or.elim h
    . intro hpq
      apply And.intro
      . exact And.left hpq
      . apply Or.inl
        exact And.right hpq
    . intro hpr
      apply And.intro
      . exact And.left hpr
      . apply Or.inr
        exact And.right hpr
```

`intro` 명령은 더 일반적으로 임의의 타입(type)의 변수를 도입하는 데도 쓸 수 있습니다.

```lean
example (α : Type) : α → α := by
  intro a
  exact a

example (α : Type) : ∀ x : α, x = x := by
  intro x
  exact Eq.refl x
```

여러 변수를 한꺼번에 도입할 수도 있습니다.

```lean
example : ∀ a b c : Nat, a = b → a = c → c = b := by
  intro a b c h₁ h₂
  exact Eq.trans (Eq.symm h₂) h₁

variable {α : Sort u} {p : Prop} {e : p}
```

`apply` 전술이 함수 적용(function application)을 상호작용적으로 구성하는 명령이라면, `intro` 전술은 함수 추상화(function abstraction), 즉 `fun x => e` 꼴의 항을 상호작용적으로 구성하는 명령입니다. 람다 추상화(lambda abstraction) 표기와 마찬가지로 `intro` 전술은 암시적인 `match`도 사용할 수 있습니다.

```lean
example (p q : α → Prop) : (∃ x, p x ∧ q x) → ∃ x, q x ∧ p x := by
  intro ⟨w, hpw, hqw⟩
  exact ⟨w, hqw, hpw⟩
```

`match` 식에서와 마찬가지로 여러 대안을 함께 제공할 수도 있습니다.

```lean
example (p q : α → Prop) : (∃ x, p x ∨ q x) → ∃ x, q x ∨ p x := by
  intro
  | ⟨w, Or.inl h⟩ => exact ⟨w, Or.inr h⟩
  | ⟨w, Or.inr h⟩ => exact ⟨w, Or.inl h⟩
```

`intros` 전술은 인자 없이 사용할 수도 있는데, 이 경우 Lean이 이름을 선택하여 가능한 한 많은 변수들을 자동으로 도입합니다. 곧 그 예를 보게 될 것입니다.

`assumption` 전술은 현재 목표의 문맥 속 가정들을 훑어보며, 결론(conclusion)과 맞는 것이 있으면 그것을 적용합니다.

```lean
variable (x y z w : Nat)

example (h₁ : x = y) (h₂ : y = z) (h₃ : z = w) : x = w := by
  apply Eq.trans h₁
  apply Eq.trans h₂
  assumption   -- applied h₃
```

필요하다면 결론 안의 메타변수(metavariable)들도 단일화합니다.

```lean
variable (x y z w : Nat)

example (h₁ : x = y) (h₂ : y = z) (h₃ : z = w) : x = w := by
  apply Eq.trans
  assumption      -- solves x = ?b with h₁
  apply Eq.trans
  assumption      -- solves y = ?h₂.b with h₂
  assumption      -- solves z = w with h₃
```

다음 예에서는 `intros` 명령이 세 변수와 두 가정을 자동으로 도입합니다.

```lean
example : ∀ a b c : Nat, a = b → a = c → c = b := by
  intros
  apply Eq.trans
  apply Eq.symm
  assumption
  assumption
```

Lean이 자동으로 생성한 이름들은 기본적으로 접근할 수 없다는 점에 유의하세요. 이는 전술 증명이 자동 생성 이름들에 의존하지 않도록 하여, 그 결과 더 견고하게 만들기 위한 것입니다. 하지만 `unhygienic` 결합자(combinator)를 사용하면 이 제한을 해제할 수 있습니다.

```lean
example : ∀ a b c : Nat, a = b → a = c → c = b := by unhygienic
  intros
  apply Eq.trans
  apply Eq.symm
  exact a_2
  exact a_1
```

또한 `rename_i` 전술을 써서 문맥 안의 가장 최근 접근 불가능한 이름들을 바꿀 수도 있습니다. 다음 예에서 `rename_i h1 _ h2`는 문맥의 마지막 세 가정 가운데 둘의 이름을 바꿉니다.

```lean
example : ∀ a b c d : Nat, a = b → a = d → a = c → c = b := by
  intros
  rename_i h1 _ h2
  apply Eq.trans
  apply Eq.symm
  exact h2
  exact h1
```

`rfl` 전술은 정의상 동등한(definitional equal) 인자들에 적용된 반사적 관계(reflexive relation) 목표를 해결합니다. 동등성은 반사적이므로 다음과 같이 쓸 수 있습니다.

```lean
example (y : Nat) : (fun x : Nat => 0) y = 0 := by
  rfl
```

`repeat` 결합자는 어떤 전술을 여러 번 적용하는 데 쓸 수 있습니다.

```lean
example : ∀ a b c : Nat, a = b → a = c → c = b := by
  intros
  apply Eq.trans
  apply Eq.symm
  repeat assumption
```

가끔 유용한 또 다른 전술은 `revert`입니다. 어떤 의미에서는 `intro`의 역(inverse)에 해당합니다.

```lean
example (x : Nat) : x = x := by
  revert x
  intro y
  rfl
```

`revert x` 뒤의 증명 상태는 다음과 같습니다.

```text
⊢ ∀ (x : Nat), x = x
```

`intro y` 뒤에는 다음과 같습니다.

```text
y : Nat
⊢ y = y
```

가정을 목표로 옮기면 함의(implication)가 됩니다.

```lean
example (x y : Nat) (h : x = y) : y = x := by
  revert h
  intro h₁
  -- goal is x y : Nat, h₁ : x = y ⊢ y = x
  apply Eq.symm
  assumption
```

`revert h` 뒤의 증명 상태는 다음과 같습니다.

```text
x : Nat
y : Nat
⊢ x = y → y = x
```

`intro h₁` 뒤에는 다음과 같습니다.

```text
x : Nat
y : Nat
h₁ : x = y
⊢ y = x
```

하지만 `revert`는 더 영리하게 동작합니다. 문맥(context)의 한 원소뿐 아니라, 그것에 의존하는 뒤의 원소들까지 모두 함께 되돌립니다. 예를 들어 위 예에서 `x`를 `revert`하면 `h`도 함께 올라갑니다.

```lean
example (x y : Nat) (h : x = y) : y = x := by
  revert x
  intros
  apply Eq.symm
  assumption
```

`revert x` 뒤의 목표는 다음과 같습니다.

```text
y : Nat
⊢ ∀ (x : Nat), x = y → y = x
```

문맥의 여러 원소를 한 번에 `revert`할 수도 있습니다.

```lean
example (x y : Nat) (h : x = y) : y = x := by
  revert x y
  intros
  apply Eq.symm
  assumption
```

`revert x y` 뒤의 목표는 다음과 같습니다.

```text
⊢ ∀ (x y : Nat), x = y → y = x
```

`revert`할 수 있는 것은 지역 문맥(local context)의 원소, 즉 지역 변수(local variable)나 가정뿐입니다. 그러나 `generalize` 전술을 사용하면 목표 안의 임의의 표현식을 새로운 변수(fresh variable)로 바꿀 수 있습니다.

```lean
example : 3 = 3 := by
  generalize 3 = x
  revert x
  intro y
  rfl
```

특히 `generalize` 뒤의 목표는 다음과 같습니다.

```text
x : Nat
⊢ x = x
```

위 표기에서의 기억법(mnemonic)은, `3`을 임의의 변수 `x`로 놓음으로써 목표를 일반화(generalize)한다는 것입니다. 하지만 주의하세요. 모든 일반화가 목표의 타당성(validity)을 보존하는 것은 아닙니다. 여기서는 `rfl`로 증명할 수 있었던 목표를 `generalize`가 증명 불가능한 목표로 바꾸어 버립니다.

```lean
example : 2 + 3 = 5 := by
  generalize 3 = x
  sorry
```

이 예에서 `sorry` 전술은 `sorry` 증명 항에 대응합니다. 그것은 현재 목표를 닫지만, usual하게 `sorry`가 사용되었다는 경고를 발생시킵니다. 앞선 목표의 타당성을 보존하려면 `generalize` 전술로 `3`이 `x`로 대체되었다는 사실을 기록할 수 있습니다. 라벨(label)만 하나 주면, `generalize`가 그 대입(assignement)을 지역 문맥에 저장합니다.

```lean
example : 2 + 3 = 5 := by
  generalize h : 3 = x
  rw ← h
```

`generalize h : 3 = x` 뒤에는 `h`가 `3 = x`의 증명이 됩니다.

```text
x : Nat
h : 3 = x
⊢ 2 + x = 5
```

여기서 재작성 전술 `rw`는 `h`를 사용해 `x`를 다시 `3`으로 바꿉니다. `rw` 전술은 아래에서 다시 설명합니다.

# 더 많은 전술(More Tactics)
%%%
tag := "more-tactics"
%%%

명제(proposition)와 데이터(data)를 구성하고 분해하는 데 유용한 전술들이 더 있습니다. 예를 들어 목표가 `p ∨ q` 형태일 때는 `apply Or.inl`, `apply Or.inr` 같은 전술을 사용합니다. 반대로 `cases` 전술은 논리합(disjunction)을 분해하는 데 쓸 수 있습니다.

```lean
example (p q : Prop) : p ∨ q → q ∨ p := by
  intro h
  cases h with
  | inl hp => apply Or.inr; exact hp
  | inr hq => apply Or.inl; exact hq
```

문법이 `match` 식에서 쓰인 것과 비슷하다는 점에 주목하세요. 새 하위 목표들은 어떤 순서로든 해결할 수 있습니다.

```lean
example (p q : Prop) : p ∨ q → q ∨ p := by
  intro h
  cases h with
  | inr hq => apply Or.inl; exact hq
  | inl hp => apply Or.inr; exact hp
```

`with`와 각 대안별 전술 없이, 비구조적(unstructured) `cases`를 사용할 수도 있습니다.

```lean
example (p q : Prop) : p ∨ q → q ∨ p := by
  intro h
  cases h
  apply Or.inr
  assumption
  apply Or.inl
  assumption
```

이 비구조적 `cases`는 여러 하위 목표를 같은 전술로 닫을 수 있을 때 특히 유용합니다.

```lean
example (p : Prop) : p ∨ p → p := by
  intro h
  cases h
  repeat assumption
```

또한 결합자 `tac1 <;> tac2`를 사용하면, 전술 `tac1`이 만든 각 하위 목표에 `tac2`를 적용할 수 있습니다.

```lean
example (p : Prop) : p ∨ p → p := by
  intro h
  cases h <;> assumption
```

비구조적 `cases`를 `case` 표기나 `.` 표기와 결합할 수도 있습니다.

```lean
example (p q : Prop) : p ∨ q → q ∨ p := by
  intro h
  cases h
  . apply Or.inr
    assumption
  . apply Or.inl
    assumption

example (p q : Prop) : p ∨ q → q ∨ p := by
  intro h
  cases h
  case inr h =>
    apply Or.inl
    assumption
  case inl h =>
    apply Or.inr
    assumption
```

```lean
example (p q : Prop) : p ∨ q → q ∨ p := by
  intro h
  cases h
  case inr h =>
    apply Or.inl
    assumption
  . apply Or.inr
    assumption
```

`cases` 전술은 연언(conjunction)을 분해하는 데도 쓸 수 있습니다.

```lean
example (p q : Prop) : p ∧ q → q ∧ p := by
  intro h
  cases h with
  | intro hp hq => constructor; exact hq; exact hp
```

이 예에서는 `cases` 전술 적용 후 목표가 하나뿐이며, `h : p ∧ q`는 `hp : p`와 `hq : q`라는 가정 쌍으로 바뀝니다.

```text
case intro
p : Prop
q : Prop
hp : p
hq : q
⊢ q ∧ p
```

`constructor` 전술은 연언의 유일한 생성자(unique constructor) `And.intro`를 적용합니다.

이 전술들을 이용하면 앞 절의 예를 다음과 같이 다시 쓸 수 있습니다.

```lean
example (p q r : Prop) : p ∧ (q ∨ r) ↔ (p ∧ q) ∨ (p ∧ r) := by
  apply Iff.intro
  . intro h
    cases h with
    | intro hp hqr =>
      cases hqr
      . apply Or.inl; constructor <;> assumption
      . apply Or.inr; constructor <;> assumption
  . intro h
    cases h with
    | inl hpq =>
      cases hpq with
      | intro hp hq =>
        constructor; exact hp; apply Or.inl; exact hq
    | inr hpr =>
      cases hpr with
      | intro hp hr =>
        constructor; exact hp; apply Or.inr; exact hr
```

귀납적 타입(Inductive Types) 장에서 보게 되겠지만, 이 전술들은 매우 일반적입니다. `cases` 전술은 귀납적으로 정의된 어떤 타입의 원소든 분해하는 데 사용할 수 있고, `constructor`는 귀납적으로 정의된 타입의 적용 가능한 첫 생성자를 항상 적용합니다. 예를 들어 존재 한정자(existential quantifier)에도 `cases`와 `constructor`를 사용할 수 있습니다.

```lean
example (p q : Nat → Prop) : (∃ x, p x) → ∃ x, p x ∨ q x := by
  intro h
  cases h with
  | intro x px => constructor; apply Or.inl; exact px
```

여기서 `constructor` 전술은 존재 명제의 첫 번째 성분(component), 즉 `x`의 값을 암시적(implicit)으로 남겨 둡니다. 그것은 나중에 구체화될 메타변수(metavariable)로 표현됩니다. 위 예에서는 `px`의 타입이 `p x`이므로, `exact px` 전술이 메타변수의 올바른 값을 결정합니다. 존재 한정자의 증인(witness)을 명시적으로 지정하고 싶다면 `exists` 전술을 대신 사용할 수 있습니다.

```lean
example (p q : Nat → Prop) : (∃ x, p x) → ∃ x, p x ∨ q x := by
  intro h
  cases h with
  | intro x px => exists x; apply Or.inl; exact px
```

또 다른 예를 보겠습니다.

```lean
example (p q : Nat → Prop) : (∃ x, p x ∧ q x) → ∃ x, q x ∧ p x := by
  intro h
  cases h with
  | intro x hpq =>
    cases hpq with
    | intro hp hq =>
      exists x
```

이 전술들은 명제뿐 아니라 데이터에도 똑같이 사용할 수 있습니다. 다음 예에서는 곱 타입(product type)과 합 타입(sum type)의 성분을 뒤바꾸는 함수를 정의하는 데 사용합니다.

```lean
def swap_pair : α × β → β × α := by
  intro p
  cases p
  constructor <;> assumption

def swap_sum : Sum α β → Sum β α := by
  intro p
  cases p
  . apply Sum.inr; assumption
  . apply Sum.inl; assumption
```

변수 이름만 제외하면, 이 정의들은 연언과 논리합에 대한 대응 명제의 증명과 사실상 동일하다는 점에 주목하세요. `cases` 전술은 자연수(natural number)에 대해서도 경우 분할(case distinction)을 수행합니다.

```lean
open Nat
example (P : Nat → Prop)
    (h₀ : P 0) (h₁ : ∀ n, P (succ n))
    (m : Nat) : P m := by
  cases m with
  | zero    => exact h₀
  | succ m' => exact h₁ m'
```

`cases` 전술과 그 짝인 `induction` 전술은 뒤의 “귀납적 타입을 위한 전술(Tactics for Inductive Types)” 절에서 더 자세히 논의합니다.

`contradiction` 전술은 현재 목표의 가정들 사이에서 모순(contradiction)을 찾습니다.

```lean
example (p q : Prop) : p ∧ ¬ p → q := by
  intro h
  cases h
  contradiction
```

전술 블록 안에서도 `match`를 사용할 수 있습니다.

```lean
example (p q r : Prop) : p ∧ (q ∨ r) ↔ (p ∧ q) ∨ (p ∧ r) := by
  apply Iff.intro
  . intro h
    match h with
    | ⟨_, Or.inl _⟩ =>
      apply Or.inl; constructor <;> assumption
    | ⟨_, Or.inr _⟩ =>
      apply Or.inr; constructor <;> assumption
  . intro h
    match h with
    | Or.inl ⟨hp, hq⟩ =>
      constructor; exact hp; apply Or.inl; exact hq
    | Or.inr ⟨hp, hr⟩ =>
      constructor; exact hp; apply Or.inr; exact hr
```

`intro`와 `match`를 “결합(combine)”해서 앞선 예들을 다음처럼 쓸 수도 있습니다.

```lean
example (p q r : Prop) : p ∧ (q ∨ r) ↔ (p ∧ q) ∨ (p ∧ r) := by
  apply Iff.intro
  . intro
    | ⟨hp, Or.inl hq⟩ =>
      apply Or.inl; constructor <;> assumption
    | ⟨hp, Or.inr hr⟩ =>
      apply Or.inr; constructor <;> assumption
  . intro
    | Or.inl ⟨hp, hq⟩ =>
      constructor; assumption; apply Or.inl; assumption
    | Or.inr ⟨hp, hr⟩ =>
      constructor; assumption; apply Or.inr; assumption
```

# 전술 증명의 구조화(Structuring Tactic Proofs)
%%%
tag := "structuring-tactic-proofs"
%%%

전술은 종종 효율적인 증명 구성 수단이지만, 지시가 길게 늘어서면 논증(argument)의 구조가 가려질 수 있습니다. 이 절에서는 전술 스타일 증명에 구조를 부여하여, 그런 증명을 더 읽기 쉽고 더 견고하게 만드는 몇 가지 방법을 설명합니다.

Lean의 증명 작성 구문에서 좋은 점 하나는 항 스타일 증명과 전술 스타일 증명을 섞어 쓸 수 있고, 둘 사이를 자유롭게 오갈 수 있다는 것입니다. 예를 들어 `apply`와 `exact` 전술은 임의의 항을 기대하므로, 그 자리에 `have`, `show` 등을 써서 항을 작성할 수 있습니다. 반대로 임의의 Lean 항을 작성하는 중에도 `by` 블록을 넣어 언제든 전술 모드로 들어갈 수 있습니다. 다음은 다소 장난스러운 예입니다.

```lean
example (p q r : Prop) : p ∧ (q ∨ r) → (p ∧ q) ∨ (p ∧ r) := by
  intro h
  exact
    have hp : p := h.left
    have hqr : q ∨ r := h.right
    show (p ∧ q) ∨ (p ∧ r) by
      cases hqr with
      | inl hq => exact Or.inl ⟨hp, hq⟩
      | inr hr => exact Or.inr ⟨hp, hr⟩
```

다음은 좀 더 자연스러운 예입니다.

```lean
example (p q r : Prop) : p ∧ (q ∨ r) ↔ (p ∧ q) ∨ (p ∧ r) := by
  apply Iff.intro
  . intro h
    cases h.right with
    | inl hq => exact Or.inl ⟨h.left, hq⟩
    | inr hr => exact Or.inr ⟨h.left, hr⟩
  . intro h
    cases h with
    | inl hpq => exact ⟨hpq.left, Or.inl hpq.right⟩
    | inr hpr => exact ⟨hpr.left, Or.inr hpr.right⟩
```

실제로는 `show` 전술도 있습니다. 이것은 증명 항 안의 `show` 식과 비슷합니다. 단지 전술 모드를 유지한 채, 이제 막 해결하려는 목표의 타입을 선언해 줍니다.

```lean
example (p q r : Prop) : p ∧ (q ∨ r) ↔ (p ∧ q) ∨ (p ∧ r) := by
  apply Iff.intro
  . intro h
    cases h.right with
    | inl hq =>
      show (p ∧ q) ∨ (p ∧ r)
      exact Or.inl ⟨h.left, hq⟩
    | inr hr =>
      show (p ∧ q) ∨ (p ∧ r)
      exact Or.inr ⟨h.left, hr⟩
  . intro h
    cases h with
    | inl hpq =>
      show p ∧ (q ∨ r)
      exact ⟨hpq.left, Or.inl hpq.right⟩
    | inr hpr =>
      show p ∧ (q ∨ r)
      exact ⟨hpr.left, Or.inr hpr.right⟩
```

`show` 전술은 실제로 정의상 동치인(definitional equivalent) 다른 목표로 바꾸는 데도 사용할 수 있습니다.

```lean
example (n : Nat) : n + 1 = Nat.succ n := by
  show Nat.succ n = Nat.succ n
  rfl
```

또한 증명 항을 쓸 때와 마찬가지로 새 하위 목표(subgoal)를 도입하는 `have` 전술도 있습니다.

```lean
example (p q r : Prop) : p ∧ (q ∨ r) → (p ∧ q) ∨ (p ∧ r) := by
  intro ⟨hp, hqr⟩
  show (p ∧ q) ∨ (p ∧ r)
  cases hqr with
  | inl hq =>
    have hpq : p ∧ q := And.intro hp hq
    apply Or.inl
    exact hpq
  | inr hr =>
    have hpr : p ∧ r := And.intro hp hr
    apply Or.inr
    exact hpr
```

증명 항의 경우처럼 `have` 전술에서도 라벨을 생략할 수 있으며, 그러면 기본 라벨 `this`가 사용됩니다.

```lean
example (p q r : Prop) : p ∧ (q ∨ r) → (p ∧ q) ∨ (p ∧ r) := by
  intro ⟨hp, hqr⟩
  show (p ∧ q) ∨ (p ∧ r)
  cases hqr with
  | inl hq =>
    have : p ∧ q := And.intro hp hq
    apply Or.inl
    exact this
  | inr hr =>
    have : p ∧ r := And.intro hp hr
    apply Or.inr
    exact this
```

`have` 전술의 타입(type)은 생략할 수 있으므로 `have hp := h.left`, `have hqr := h.right`처럼 쓸 수 있습니다. 사실 이 표기에서는 타입과 라벨을 둘 다 생략할 수도 있는데, 그러면 새 사실(fact)은 `this`라는 이름으로 도입됩니다.

```lean
example (p q r : Prop) : p ∧ (q ∨ r) → (p ∧ q) ∨ (p ∧ r) := by
  intro ⟨hp, hqr⟩
  cases hqr with
  | inl hq =>
    have := And.intro hp hq
    apply Or.inl; exact this
  | inr hr =>
    have := And.intro hp hr
    apply Or.inr; exact this
```

Lean에는 `have` 전술과 비슷하지만 보조 사실(auxiliary fact) 대신 지역 정의(local definition)를 도입하는 `let` 전술도 있습니다. 이것은 증명 항 안에서의 `let`에 대응하는 전술 버전입니다.

```lean
example : ∃ x, x + 2 = 8 := by
  let a : Nat := 3 * 2
  exists a
```

`have`와 마찬가지로 `let a := 3 * 2`처럼 타입을 암시적으로 둘 수도 있습니다. `let`과 `have`의 차이는 `let`이 문맥에 지역 정의를 도입하므로, 그 지역 선언(local declaration)의 정의를 증명 중에 펼칠(unfold) 수 있다는 점입니다.

우리는 중첩된 전술 블록을 만들기 위해 `.`를 사용해 왔습니다. 중첩 블록에서는 Lean이 첫 번째 목표에 초점을 맞추고, 블록이 끝났을 때 그것이 완전히 해결되지 않았으면 오류를 발생시킵니다. 이는 어떤 전술이 만든 여러 하위 목표의 개별 증명을 드러내는 데 도움이 됩니다. `.` 표기는 공백(whitespace)에 민감하며, 들여쓰기(indentation)를 사용해 전술 블록이 어디서 끝나는지를 감지합니다. 대안으로 중괄호와 세미콜론을 사용해 전술 블록을 정의할 수도 있습니다.

```lean
example (p q r : Prop) : p ∧ (q ∨ r) ↔ (p ∧ q) ∨ (p ∧ r) := by
  apply Iff.intro
  { intro h;
    cases h.right;
    { show (p ∧ q) ∨ (p ∧ r);
      exact Or.inl ⟨h.left, ‹q›⟩ }
    { show (p ∧ q) ∨ (p ∧ r);
      exact Or.inr ⟨h.left, ‹r›⟩ } }
  { intro h;
    cases h;
    { show p ∧ (q ∨ r);
      rename_i hpq;
      exact ⟨hpq.left, Or.inl hpq.right⟩ }
    { show p ∧ (q ∨ r);
      rename_i hpr;
      exact ⟨hpr.left, Or.inr hpr.right⟩ } }
```

들여쓰기를 사용해 증명을 구조화하는 것은 매우 유용합니다. 어떤 전술이 둘 이상의 하위 목표를 남길 때마다, 우리는 나머지 목표들을 블록으로 감싸고 들여써서 분리합니다. 따라서 정리 `foo`를 하나의 목표에 적용했더니 네 개의 하위 목표가 생긴다면, 증명은 대체로 다음과 같은 모습일 것입니다.

```
  apply foo
  . <proof of first goal>
  . <proof of second goal>
  . <proof of third goal>
  . <proof of final goal>
```

또는

```
  apply foo
  case <tag of first goal>  => <proof of first goal>
  case <tag of second goal> => <proof of second goal>
  case <tag of third goal>  => <proof of third goal>
  case <tag of final goal>  => <proof of final goal>
```

또는

```
  apply foo
  { <proof of first goal>  }
  { <proof of second goal> }
  { <proof of third goal>  }
  { <proof of final goal>  }
```

# 전술 결합자(Tactic Combinators)
%%%
tag := "tactic-combinators"
%%%

_전술 결합자(tactic combinator)_는 기존 전술들로부터 새 전술을 만드는 연산입니다. 순차 결합(sequencing) 결합자는 이미 `by` 블록에 암묵적으로 들어 있습니다.

```lean
example (p q : Prop) (hp : p) : p ∨ q :=
  by apply Or.inl; assumption
```

여기서 `apply Or.inl; assumption`은 먼저 `apply Or.inl`을 적용하고 그 다음 `assumption`을 적용하는 단일 전술 하나와 기능적으로 동등합니다.

`t₁ <;> t₂`에서 `<;>` 연산자는 순차 결합의 _병렬(parallel)_ 버전을 제공합니다. `t₁`을 현재 목표에 적용한 뒤, 생성된 _모든_ 하위 목표들에 `t₂`를 적용합니다.

```lean
example (p q : Prop) (hp : p) (hq : q) : p ∧ q :=
  by constructor <;> assumption
```

이것은 결과로 생긴 목표들을 같은 방식으로 마무리할 수 있거나, 적어도 같은 방식으로 진전을 만들 수 있을 때 특히 유용합니다.

`first | t₁ | t₂ | ... | tₙ`은 각 `tᵢ`를 차례로 적용하여 하나가 성공하면 멈추고, 모두 실패하면 전체가 실패합니다.

```lean
example (p q : Prop) (hp : p) : p ∨ q := by
  first | apply Or.inl; assumption | apply Or.inr; assumption

example (p q : Prop) (hq : q) : p ∨ q := by
  first | apply Or.inl; assumption | apply Or.inr; assumption
```

첫 번째 예에서는 왼쪽 가지(branch)가 성공하고, 두 번째에서는 오른쪽 가지가 성공합니다. 다음 세 예에서는 같은 복합 전술(compound tactic)이 각각 성공합니다.

```lean
example (p q r : Prop) (hp : p) : p ∨ q ∨ r := by
  repeat (first | apply Or.inl; assumption | apply Or.inr | assumption)

example (p q r : Prop) (hq : q) : p ∨ q ∨ r := by
  repeat (first | apply Or.inl; assumption | apply Or.inr | assumption)

example (p q r : Prop) (hr : r) : p ∨ q ∨ r := by
  repeat (first | apply Or.inl; assumption | apply Or.inr | assumption)
```

이 전술은 먼저 왼쪽 논리합(left disjunct)을 `assumption`으로 곧바로 해결해 보려고 합니다. 그것이 실패하면 오른쪽 논리합에 초점을 맞추고, 그것도 잘 안 되면 다시 `assumption` 전술을 호출합니다.

여기까지 오면 전술이 실패(fail)할 수 있다는 사실을 눈치챘을 것입니다. 실제로 바로 이 “실패” 상태 때문에 `first` 결합자가 되돌아가(backtrack) 다음 전술을 시도할 수 있습니다. `try` 결합자는 언제나 성공하는 전술을 만듭니다. 물론 아무 일도 하지 않은 사소한 방식으로 성공할 수도 있습니다. 즉 `try t`는 `t`를 실행한 뒤, `t`가 실패하더라도 성공으로 보고합니다. 이것은 `first | t | skip`과 동등합니다. 여기서 `skip`은 아무것도 하지 않지만 성공하는 전술입니다. 다음 예에서 두 번째 `constructor`는 오른쪽 연언 `q ∧ r`에는 성공하지만 첫 번째에는 실패합니다. `try` 전술은 전체 순차 합성이 성공하도록 보장합니다.

```lean
example (p q r : Prop) (hp : p) (hq : q) (hr : r) : p ∧ q ∧ r := by
  constructor <;> (try constructor) <;> assumption
```

주의하세요. `repeat (try t)`는 무한 루프(loop)에 빠집니다. 안쪽 전술이 결코 실패하지 않기 때문입니다.

증명에는 종종 여러 목표가 동시에 열려 있습니다. 병렬 순차화는 하나의 전술을 여러 목표에 적용하는 한 가지 방법이지만, 다른 방법들도 있습니다. 예를 들어 `all_goals t`는 `t`를 모든 열린 목표(open goals)에 적용합니다.

```lean
example (p q r : Prop) (hp : p) (hq : q) (hr : r) : p ∧ q ∧ r := by
  constructor
  all_goals (try constructor)
  all_goals assumption
```

이 경우에는 `any_goals` 전술이 더 견고한 해결책을 제공합니다. 이것은 `all_goals`와 비슷하지만, 인자로 준 전술이 적어도 하나의 목표에서 성공하면 전체가 성공합니다.

```lean
example (p q r : Prop) (hp : p) (hq : q) (hr : r) : p ∧ q ∧ r := by
  constructor
  any_goals constructor
  any_goals assumption
```

아래 `by` 블록의 첫 번째 전술은 연언들을 반복해서 분할합니다.

```lean
example (p q r : Prop) (hp : p) (hq : q) (hr : r) :
      p ∧ ((p ∧ q) ∧ r) ∧ (q ∧ r ∧ p) := by
  repeat (any_goals constructor)
  all_goals assumption
```

사실 전체 전술을 한 줄로 더 압축할 수 있습니다.

```lean
example (p q r : Prop) (hp : p) (hq : q) (hr : r) :
      p ∧ ((p ∧ q) ∧ r) ∧ (q ∧ r ∧ p) := by
  repeat (any_goals (first | constructor | assumption))
```

결합자 `focus t`는 `t`가 오직 현재 목표에만 영향을 미치도록 보장하며, 다른 목표들은 일시적으로 범위(scope) 밖으로 숨깁니다. 그래서 `t`가 원래도 현재 목표만 바꾼다면 `focus (all_goals t)`의 효과는 그냥 `t`와 같습니다.

# 재작성(Rewriting)
%%%
tag := "rewriting"
%%%

`rw` 전술과 `simp` 전술은 앞의 “계산식 증명(Calculational Proofs)” 절에서 간단히 소개했습니다. 이 절과 다음 절에서는 이를 더 자세히 살펴봅니다.

```
variable (x y : α) (h : x = y)
theorem add_comm : ∀ (x y : Nat), x + y = y + x := by omega
```

`rw` 전술은 목표(goal)와 가정(hypothesis)에 치환(substitution)을 적용하는 기본 메커니즘을 제공하여, 동등성(equality)을 다루는 편리하고 효율적인 방법을 줍니다. 전술의 가장 기본적인 형태는 `rw t`이며, 여기서 `t`는 어떤 등식을 주장하는 타입을 가진 항입니다. 예를 들어 `t`는 문맥 안의 가정 `h : x = y`일 수 있고, `add_comm : ∀ x y, x + y = y + x`처럼 일반적인 보조정리(lemma)일 수도 있습니다. 이 경우 재작성 전술은 적절한 `x`, `y`의 구체화(instantiation)를 찾으려 합니다. 또는 구체적이거나 일반적인 방정식(equation)을 주장하는 임의의 복합 항일 수도 있습니다. 다음 예에서는 가장 기본적인 형태를 사용해 가정으로 목표를 재작성합니다.

```lean
variable (k : Nat) (f : Nat → Nat)

example (h₁ : f 0 = 0) (h₂ : k = 0) : f k = 0 := by
  rw h₂ -- replace k with 0
  rw h₁ -- replace f 0 with 0

variable (t : α)
```

위 예에서 첫 번째 `rw`는 목표 `f k = 0`에서 `k`를 `0`으로 바꿉니다. 이어서 두 번째 `rw`는 `f 0`을 `0`으로 바꿉니다. 전술은 자동으로 `t = t` 형태의 목표를 닫습니다. 다음은 복합 식(compound expression)을 사용해 재작성하는 예입니다.

```lean
example (x y : Nat) (p : Nat → Prop) (q : Prop) (h : q → x = y)
        (h' : p y) (hq : q) : p x := by
  rw h hq; assumption
```

여기서 `h hq`는 등식 `x = y`를 확립합니다.

여러 재작성을 `rw t_1, ..., t_n` 표기로 묶을 수 있습니다. 이것은 단지 `rw t_1; ...; rw t_n`의 축약형입니다. 앞의 예는 다음처럼 쓸 수 있습니다.

```lean
variable (k : Nat) (f : Nat → Nat)

example (h₁ : f 0 = 0) (h₂ : k = 0) : f k = 0 := by
  rw h₂, h₁
```

기본적으로 `rw`는 등식을 정방향(forward direction)으로 사용하여 왼쪽(lhs)이 식과 맞으면 그것을 오른쪽(rhs)으로 바꿉니다. `←t` 표기를 사용하면 전술에게 그 등식을 역방향(reverse direction)으로 사용하라고 지시할 수 있습니다.

```lean
variable (a b : Nat) (f : Nat → Nat)

example (h₁ : a = b) (h₂ : f a = 0) : f b = 0 := by
  rw ←h₁, h₂
```

이 예에서 `←h₁`은 재작성기(rewriter)에게 `b`를 `a`로 바꾸라고 지시합니다. 편집기에서는 역화살표(backwards arrow)를 `\l`로 입력할 수 있고, ASCII 대응물 `<-`를 써도 됩니다.

때로는 항등식(identity)의 왼쪽이 식 안의 여러 부분식(subterm)과 맞을 수 있습니다. 이 경우 `rw` 전술은 항을 순회(traverse)하면서 처음 찾은 일치를 택합니다. 만약 그것이 원하는 부분식이 아니라면, 추가 인자를 써서 적절한 부분식을 지정할 수 있습니다.

```lean
example (a b c : Nat) : a + b + c = a + c + b := by
  rw Nat.add_assoc, Nat.add_comm b, ← Nat.add_assoc

example (a b c : Nat) : a + b + c = a + c + b := by
  rw Nat.add_assoc, Nat.add_assoc, Nat.add_comm b

example (a b c : Nat) : a + b + c = a + c + b := by
  rw Nat.add_assoc, Nat.add_assoc, Nat.add_comm _ b
```

첫 번째 예에서는 첫 단계가 `a + b + c`를 `a + (b + c)`로 바꿉니다. 다음 단계는 교환법칙(commutativity)을 `b + c`에 적용합니다. 인자를 따로 지정하지 않으면 전술은 대신 `a + (b + c)`를 `(b + c) + a`로 바꾸게 됩니다. 마지막 단계는 결합법칙(associativity)을 역방향으로 적용하여 `a + (c + b)`를 `a + c + b`로 재작성합니다. 다음 두 예에서는 양쪽 모두 괄호를 오른쪽으로 이동시키도록 결합법칙을 적용한 뒤, `b`와 `c`를 바꿉니다. 마지막 예가 `Nat.add_comm`의 두 번째 인자를 지정해 오른쪽 부분에서 재작성이 일어나도록 한 점에 주목하세요.

기본적으로 `rw` 전술은 목표에만 영향을 줍니다. `rw t at h` 표기는 가정 `h`에 재작용을 적용합니다.

```lean
example (f : Nat → Nat) (a : Nat) (h : a + 0 = 0) : f a = f 0 := by
  rw Nat.add_zero at h
  rw h
```

첫 단계 `rw Nat.add_zero at h`는 가정 `a + 0 = 0`을 `a = 0`으로 바꿉니다. 이어서 새 가정 `a = 0`을 사용해 목표를 `f 0 = f 0`으로 재작성합니다.

`rw` 전술은 명제에만 국한되지 않습니다. 다음 예에서는 `rw h at t`를 사용해 가정 `t : Tuple α n`을 `t : Tuple α 0`으로 재작성합니다.

```lean
def Tuple (α : Type) (n : Nat) :=
  { as : List α // as.length = n }

example (n : Nat) (h : n = 0) (t : Tuple α n) : Tuple α 0 := by
  rw h at t
  exact t
```

# 단순화기 사용하기(Using the Simplifier)
%%%
tag := "using-the-simplifier"
%%%

`rw`가 목표를 외과적(surgical)으로 조작하는 도구라면, 단순화기(simplifier)는 더 강력한 자동화(automation)를 제공합니다. Lean 라이브러리의 많은 항등식은 `simp` 속성(attribute)으로 태그되어 있으며, `simp` 전술은 이들을 사용해 식 안의 부분식을 반복적으로 재작성합니다.

```lean
example (x y z : Nat) : (x + 0) * (0 + y * 1 + z * 0) = x * y := by
  simp

example (x y z : Nat) (p : Nat → Prop) (h : p (x * y))
        : p ((x + 0) * (0 + y * 1 + z * 0)) := by
  simp; assumption
```

첫 번째 예에서는 목표의 등식 왼쪽이 0과 1에 관한 표준 항등식들로 단순화되어, 목표가 `x * y = x * y`로 줄어듭니다. 그 시점에 `simp`는 반사성을 적용해 마무리합니다. 두 번째 예에서는 `simp`가 목표를 `p (x * y)`로 줄여 주고, 이어서 가정 `h`가 이를 해결합니다. 리스트(list)에 대한 예도 몇 가지 보겠습니다.

```lean
open List

example (xs : List Nat)
        : reverse (xs ++ 1, 2, 3) = 3, 2, 1 ++ reverse xs := by
  simp

example (xs ys : List α)
        : length (reverse (xs ++ ys)) = length xs + length ys := by
  simp Nat.add_comm
```

`rw`와 마찬가지로, 키워드 `at`를 사용해 가정을 단순화할 수도 있습니다.

```lean
example (x y z : Nat) (p : Nat → Prop)
        (h : p ((x + 0) * (0 + y * 1 + z * 0))) : p (x * y) := by
  simp at h; assumption
```

더 나아가 와일드카드(wildcard) 별표 `*`를 사용하면 모든 가정과 목표를 한꺼번에 단순화할 수 있습니다.

```lean
attribute local simp Nat.mul_comm Nat.mul_assoc Nat.mul_left_comm
attribute local simp Nat.add_assoc Nat.add_comm Nat.add_left_comm

example (w x y z : Nat) (p : Nat → Prop)
        (h : p (x * y + z * w * x)) : p (x * w * z + y * x) := by
  simp at *; assumption

example (x y z : Nat) (p : Nat → Prop)
        (h₁ : p (1 * x + y)) (h₂ : p (x * z * 1))
        : p (y + 0 + x) ∧ p (z * x) := by
  simp at * <;> constructor <;> assumption

variable (x y z : Nat)
```

자연수의 곱셈처럼 교환적(commutative)이고 결합적인(associative) 연산에 대해, 단순화기는 이 두 사실과 함께 _좌교환성(left commutativity)_도 사용해 식을 재작성합니다. 곱셈의 경우 좌교환성은 `x * (y * z) = y * (x * z)`로 표현됩니다. `local` 한정자(modifier)는 단순화기에게 현재 파일(또는 절, 네임스페이스) 안에서만 이 규칙들을 사용하라고 지시합니다. 교환법칙과 좌교환법칙은 반복 적용하면 루프를 일으킬 수 있어 문제가 있어 보일 수도 있습니다. 하지만 단순화기는 인자들을 순열(permutation)시키는 항등식들을 감지하고, _정렬 재작성(ordered rewriting)_이라는 기법을 사용합니다. 이는 시스템이 항들에 대한 내부 순서(ordering)를 유지하고, 그 순서를 감소시키는 경우에만 항등식을 적용한다는 뜻입니다. 위에서 언급한 세 항등식 덕분에 식의 괄호는 모두 오른쪽 결합(right-associated) 형태로 정리되고, 식들은 어떤 표준형(canonical form)으로 정렬됩니다. 그러면 결합법칙과 교환법칙을 제외하면 동치인 두 식은 같은 표준형으로 재작성됩니다.

```lean
attribute local simp Nat.mul_comm Nat.mul_assoc Nat.mul_left_comm
attribute local simp Nat.add_assoc Nat.add_comm Nat.add_left_comm

example (w x y z : Nat) (p : Nat → Prop)
        : x * y + z * w * x = x * w * z + y * x := by
  simp

example (w x y z : Nat) (p : Nat → Prop)
        (h : p (x * y + z * w * x)) : p (x * w * z + y * x) := by
  simp; simp at h; assumption
```

`rw`와 마찬가지로, `simp`에도 사용할 사실(fact)들의 목록을 줄 수 있습니다. 여기에 일반 보조정리, 지역 가정, 펼칠 정의(definition), 복합 표현식들이 모두 포함될 수 있습니다. `simp` 전술은 또한 `rewrite`와 같은 `←t` 구문도 인식합니다. 어떤 경우든 이러한 추가 규칙들은 항을 단순화하는 데 사용하는 항등식들의 모음에 더해집니다.

```lean
def f (m n : Nat) : Nat :=
  m + n + m

example {m n : Nat} (h : n = 1) (h' : 0 = m) : (f m n) = n := by
  simp h, ←h', f
```

지역 가정들(local hypotheses)을 이용해 목표를 단순화하는 것은 흔한 관용구(idiom)입니다.

```lean
variable (k : Nat) (f : Nat → Nat)

example (h₁ : f 0 = 0) (h₂ : k = 0) : f k = 0 := by
  simp h₁, h₂
```

단순화할 때 지역 문맥의 모든 가정을 사용하려면, 와일드카드 기호 `*`를 쓸 수 있습니다.

```lean
variable (k : Nat) (f : Nat → Nat)

example (h₁ : f 0 = 0) (h₂ : k = 0) : f k = 0 := by
  simp *
```

또 다른 예를 보겠습니다.

```lean
example (u w x y z : Nat) (h₁ : x = y + z) (h₂ : w = u + x)
        : w = z + y + u := by
  simp *, Nat.add_comm
```

단순화기는 명제적 재작성(propositional rewriting)도 수행합니다. 예를 들어 가정 `p`를 사용하면, `p ∧ q`를 `q`로, `p ∨ q`를 `True`로 재작성하고, 이어서 그것을 자명하게 증명합니다. 이러한 재작성을 반복하면 상당한 명제 추론이 가능합니다.

```lean
example (p q : Prop) (hp : p) : p ∧ q ↔ q := by
  simp *

example (p q : Prop) (hp : p) : p ∨ q := by
  simp *

example (p q r : Prop) (hp : p) (hq : q) : p ∧ (q ∨ r) := by
  simp *
```

다음 예는 모든 가정을 단순화한 뒤, 그렇게 얻은 결과를 이용해 목표를 증명합니다.

```lean
set_option linter.unusedVariables false

example (u w x x' y y' z : Nat) (p : Nat → Prop)
        (h₁ : x + 0 = x') (h₂ : y + 0 = y')
        : x + y + 0 = x' + y' := by
  simp at *
  simp *
```

단순화기가 특히 유용한 이유 중 하나는 라이브러리가 발전함에 따라 그 능력도 함께 커질 수 있다는 점입니다. 예를 들어 어떤 리스트 연산을 정의하여, 입력 리스트 뒤에 그 역순(reverse)을 붙여 대칭화(symmetrize)한다고 해 봅시다.

```lean
def mk_symm (xs : List α) :=
  xs ++ xs.reverse
```

그러면 임의의 리스트 `xs`에 대해 `(mk_symm xs).reverse`는 `mk_symm xs`와 같습니다. 이것은 정의를 펼쳐 간단히 증명할 수 있습니다.

```lean
def mk_symm (xs : List α) :=
 xs ++ xs.reverse

theorem reverse_mk_symm (xs : List α)
        : (mk_symm xs).reverse = mk_symm xs := by
  simp mk_symm
```

이제 이 정리를 사용해 새로운 결과들을 증명할 수 있습니다.

```lean
def mk_symm (xs : List α) :=
 xs ++ xs.reverse
theorem reverse_mk_symm (xs : List α)
       : (mk_symm xs).reverse = mk_symm xs := by
 simp mk_symm

example (xs ys : List Nat)
        : (xs ++ mk_symm ys).reverse = mk_symm ys ++ xs.reverse := by
  simp reverse_mk_symm

example (xs ys : List Nat) (p : List Nat → Prop)
        (h : p (xs ++ mk_symm ys).reverse)
        : p (mk_symm ys ++ xs.reverse) := by
  simp reverse_mk_symm at h; assumption
```

하지만 `reverse_mk_symm`을 쓰는 것이 일반적으로 올바른 선택이라면, 사용자가 매번 그것을 명시적으로 호출할 필요가 없도록 하는 편이 좋습니다. 그 방법은 정리를 정의할 때 그것을 단순화 규칙(simplification rule)으로 표시해 두는 것입니다.

```lean
def mk_symm (xs : List α) :=
 xs ++ xs.reverse

@simp theorem reverse_mk_symm (xs : List α)
        : (mk_symm xs).reverse = mk_symm xs := by
  simp mk_symm

example (xs ys : List Nat)
        : (xs ++ mk_symm ys).reverse = mk_symm ys ++ xs.reverse := by
  simp

example (xs ys : List Nat) (p : List Nat → Prop)
        (h : p (xs ++ mk_symm ys).reverse)
        : p (mk_symm ys ++ xs.reverse) := by
  simp at h; assumption
```

표기 `@simp`는 `reverse_mk_symm`에 `simp` 속성을 부여한다는 뜻이며, 이를 더 명시적으로 쓸 수도 있습니다.

```lean
def mk_symm (xs : List α) :=
 xs ++ xs.reverse

theorem reverse_mk_symm (xs : List α)
        : (mk_symm xs).reverse = mk_symm xs := by
  simp mk_symm

attribute simp reverse_mk_symm

example (xs ys : List Nat)
        : (xs ++ mk_symm ys).reverse = mk_symm ys ++ xs.reverse := by
  simp

example (xs ys : List Nat) (p : List Nat → Prop)
        (h : p (xs ++ mk_symm ys).reverse)
        : p (mk_symm ys ++ xs.reverse) := by
  simp at h; assumption
```

이 속성은 정리가 선언된 뒤 아무 때나 적용할 수도 있습니다.

```lean
def mk_symm (xs : List α) :=
 xs ++ xs.reverse

theorem reverse_mk_symm (xs : List α)
        : (mk_symm xs).reverse = mk_symm xs := by
  simp mk_symm

example (xs ys : List Nat)
        : (xs ++ mk_symm ys).reverse = mk_symm ys ++ xs.reverse := by
  simp reverse_mk_symm

attribute simp reverse_mk_symm

example (xs ys : List Nat) (p : List Nat → Prop)
        (h : p (xs ++ mk_symm ys).reverse)
        : p (mk_symm ys ++ xs.reverse) := by
  simp at h; assumption
```

하지만 일단 속성이 적용되면 그것을 영구적으로 제거할 방법은 없습니다. 그 속성은 해당 속성이 지정된 파일을 import하는 모든 파일에 지속됩니다. 속성(attributes)에 관해서는 뒤에서 더 논의하겠지만, `local` 한정자를 사용하면 속성의 범위를 현재 파일이나 현재 절(section)로 제한할 수 있습니다.

```lean
def mk_symm (xs : List α) :=
 xs ++ xs.reverse

theorem reverse_mk_symm (xs : List α)
        : (mk_symm xs).reverse = mk_symm xs := by
  simp mk_symm

section
attribute local simp reverse_mk_symm

example (xs ys : List Nat)
        : (xs ++ mk_symm ys).reverse = mk_symm ys ++ xs.reverse := by
  simp

example (xs ys : List Nat) (p : List Nat → Prop)
        (h : p (xs ++ mk_symm ys).reverse)
        : p (mk_symm ys ++ xs.reverse) := by
  simp at h; assumption
end
```

절 밖으로 나가면 단순화기는 더 이상 기본적으로 `reverse_mk_symm`을 사용하지 않습니다.

지금까지 살펴본 여러 `simp` 옵션들, 즉 명시적 규칙 목록을 주는 것과 `at`으로 위치를 지정하는 것은 서로 결합할 수 있습니다. 다만 나열 순서는 고정되어 있습니다. 편집기에서 `simp` 식별자 위에 커서를 올리면 연결된 문서 문자열(documentation string)을 볼 수 있는데, 거기에서 올바른 순서를 확인할 수 있습니다.

추가로 유용한 한정자 두 가지가 더 있습니다. 기본적으로 `simp`는 `simp` 속성으로 표시된 모든 정리를 포함합니다. `simp only`라고 쓰면 이런 기본값을 제외하고, 더 명시적으로 구성한 규칙 목록만 사용하게 됩니다. 아래 예들에서는 마이너스 기호와 `only`를 사용해 `reverse_mk_symm`의 적용을 막습니다.

```lean
def mk_symm (xs : List α) :=
  xs ++ xs.reverse
@simp theorem reverse_mk_symm (xs : List α)
        : (mk_symm xs).reverse = mk_symm xs := by
  simp mk_symm

example (xs ys : List Nat) (p : List Nat → Prop)
        (h : p (xs ++ mk_symm ys).reverse)
        : p (mk_symm ys ++ xs.reverse) := by
  simp at h; assumption

example (xs ys : List Nat) (p : List Nat → Prop)
        (h : p (xs ++ mk_symm ys).reverse)
        : p ((mk_symm ys).reverse ++ xs.reverse) := by
  simp -reverse_mk_symm at h; assumption

example (xs ys : List Nat) (p : List Nat → Prop)
        (h : p (xs ++ mk_symm ys).reverse)
        : p ((mk_symm ys).reverse ++ xs.reverse) := by
  simp only List.reverse_append at h; assumption
```

`simp` 전술에는 많은 설정 옵션(configuration options)이 있습니다. 예를 들어 문맥적 단순화(contextual simplification)는 다음과 같이 켤 수 있습니다.

```lean
example : if x = 0 then y + x = y else x ≠ 0 := by
  simp +contextual
```

`+contextual`을 켜면 `simp` 전술은 `y + x = y`를 단순화할 때 `x = 0`이라는 사실을, 다른 가지(branch)를 단순화할 때는 `x ≠ 0`이라는 사실을 사용합니다. 또 다른 예는 다음과 같습니다.

```lean
example : ∀ (x : Nat) (h : x = 0), y + x = y := by
  simp +contextual
```

또 다른 유용한 옵션으로 `+arith`가 있는데, 이것은 산술적 단순화(arithmetical simplifications)를 활성화합니다.

```lean
example : 0 < 1 + x ∧ x + y + 2 ≥ y + 1 := by
  simp +arith
```

# `split` 전술(Split Tactic)
%%%
tag := "split-tactic"
%%%

`split` 전술은 중첩된 `if-then-else` 식과 `match` 식을 경우(case)별로 분해하는 데 유용합니다. `n`개의 경우를 갖는 `match` 식에 대해 `split` 전술은 많아야 `n`개의 하위 목표를 생성합니다. 예를 들면 다음과 같습니다.

```lean
def f (x y z : Nat) : Nat :=
  match x, y, z with
  | 5, _, _ => y
  | _, 5, _ => y
  | _, _, 5 => y
  | _, _, _ => 1

example (x y z : Nat) : x ≠ 5 → y ≠ 5 → z ≠ 5 → z = w → f x y w = 1 := by
  intros
  simp f
  split
  . contradiction
  . contradiction
  . contradiction
  . rfl
```

위 전술 증명은 다음처럼 더 압축할 수 있습니다.

```lean
def f (x y z : Nat) : Nat :=
 match x, y, z with
 | 5, _, _ => y
 | _, 5, _ => y
 | _, _, 5 => y
 | _, _, _ => 1

example (x y z : Nat) :
  x ≠ 5 → y ≠ 5 → z ≠ 5 → z = w →
  f x y w = 1 := by
  intros; simp f; split <;> first | contradiction | rfl
```

전술 `split <;> first | contradiction | rfl`은 먼저 `split` 전술을 적용한 뒤, 생성된 각 목표에 대해 `contradiction`을 시도하고, 그것이 실패하면 `rfl`을 시도합니다. `simp`처럼 `split`도 특정 가정에 적용할 수 있습니다.

```lean
def g (xs ys : List Nat) : Nat :=
  match xs, ys with
  | a, b, _ => a+b+1
  | _, b, _ => b+1
  | _, _      => 1

example (xs ys : List Nat) (h : g xs ys = 0) : False := by
  simp g at h; split at h <;> simp +arith at h
```

# 확장 가능한 전술(Extensible Tactics)
%%%
tag := "extensible-tactics"
%%%

다음 예에서는 `syntax` 명령을 사용해 `triv`라는 표기를 정의합니다. 그런 다음 `macro_rules` 명령을 사용해 `triv`가 사용되었을 때 무엇을 해야 하는지 지정합니다. 여러 확장(expansion)을 제공할 수 있으며, 전술 해석기(tactic interpreter)는 그중 하나가 성공할 때까지 차례로 시도합니다.

```lean
-- 새 전술 표기(tactic notation)를 정의합니다
syntax "triv" : tactic

macro_rules
  | `(tactic| triv) => `(tactic| assumption)

example (h : p) : p := by
  triv

-- `triv`만으로는 다음 정리를 증명할 수 없습니다
-- example (x : α) : x = x := by
--  triv

-- `triv`를 확장해 봅시다. 전술 해석기(tactic interpreter)는
-- `triv`에 가능한 모든 매크로 확장(macro extension)을 시도하다가 하나가 성공할 때 멈춥니다
macro_rules
  | `(tactic| triv) => `(tactic| rfl)

example (x : α) : x = x := by
  triv

example (x : α) (h : p) : x = x ∧ p := by
  apply And.intro <;> triv

-- 이제 (재귀적) 확장을 추가합니다
macro_rules | `(tactic| triv) => `(tactic| apply And.intro <;> triv)

example (x : α) (h : p) : x = x ∧ p := by
  triv
```

# 연습문제(Exercises)
%%%
tag := none
%%%

1. 앞의 “명제와 증명(Propositions and Proofs)”과 “한정자와 동등성(Quantifiers and Equality)” 장의 연습문제로 돌아가서, 이제는 전술 증명(tactic proof), 그리고 적절한 곳에서는 `rw`와 `simp`도 사용하여 가능한 한 많이 다시 풀어 보세요.

2. 전술 결합자를 사용하여 다음 명제를 한 줄짜리 증명(one-line proof)으로 만들어 보세요.

```lean
example (p q r : Prop) (hp : p)
        : (p ∨ q ∨ r) ∧ (q ∨ p ∨ r) ∧ (q ∨ r ∨ p) := by
  sorry
```
