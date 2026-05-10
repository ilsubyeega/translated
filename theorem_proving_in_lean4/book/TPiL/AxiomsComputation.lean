import VersoManual
import TPiL.Examples

open Verso.Genre Manual
open TPiL

#doc (Manual) "공리와 계산(Axioms and Computation)" =>
%%%
tag := "axioms-and-computation"
%%%

우리는 Lean에 구현된 구성 계산법(Calculus of Constructions, CIC)의 버전이 의존 함수 타입(dependent function types), 귀납적 타입(inductive types), 그리고 맨 아래에 비술어적(impredicative)이며 증명 무관적인(proof-irrelevant) `Prop`을 두는 우주(universe)의 계층을 포함한다는 것을 보았습니다. 이 장에서는 추가 공리(axioms)와 규칙(rules)로 CIC를 확장하는 방법을 살펴봅니다. 이런 식으로 기초 체계(foundational system)를 확장하는 것은 종종 편리합니다. 더 많은 정리(theorems)를 증명할 수 있게 해 줄 뿐 아니라, 원래도 증명할 수 있었던 정리들을 더 쉽게 증명하게 해 주기도 합니다. 하지만 추가 공리를 넣는 데에는 그 타당성(correctness)에 대한 우려를 넘어서는 부정적 결과가 있을 수 있습니다. 특히 공리의 사용은 정의(definitions)와 정리(theorems)의 계산적 내용(computational content)에 영향을 미치는데, 이 장에서는 바로 그 점을 살펴봅니다.

Lean은 계산적 추론(computational reasoning)과 고전적 추론(classical reasoning)을 모두 지원하도록 설계되었습니다. 원한다면 사용자는 “계산적으로 순수한(computationally pure)” 단편(fragment)에 머물 수 있으며, 이 경우 시스템의 닫힌 표현식(closed expressions)이 표준 정규형(canonical normal forms)으로 계산된다는 보장을 얻습니다. 예를 들어 타입 `Nat`의 닫힌 계산적 순수 표현식은 모두 숫자 표기(numeral)로 환원(reduce)됩니다.

Lean의 표준 라이브러리는 추가 공리인 명제 외연성(propositional extensionality)과, 다시 함수 외연성(function extensionality)을 함의하는 몫 구성(quotient construction)을 정의합니다. 이러한 확장들은 예를 들어 집합(set)과 유한 집합(finite sets)의 이론을 전개할 때 사용됩니다. 아래에서 보겠지만, 이 정리들을 사용하면 Lean 커널(kernel) 내부의 계산(evaluation)이 막혀서, 타입 `Nat`의 닫힌 항(closed terms)이 더 이상 숫자 표기로 계산되지 않을 수 있습니다. 하지만 Lean은 정의를 실행 코드(executable code)로 컴파일할 때 타입과 명제 정보를 지워 버리고, 이 공리들은 새로운 명제만 추가할 뿐이므로 그러한 계산적 해석(computational interpretation)과 양립 가능합니다. 계산 지향적인 사용자도 계산에 대해 추론할 때 고전 논리의 배중률(law of the excluded middle)을 사용하고 싶어 할 수 있습니다. 이것 역시 커널 내부의 계산을 막지만, 컴파일된 코드(compiled code)와는 양립 가능합니다.

표준 라이브러리는 또한 계산적 해석과는 전적으로 상충하는 선택 원리(choice principle)도 정의합니다. 이는 존재를 주장하는 명제로부터 마치 마법처럼 “데이터(data)”를 만들어 내기 때문입니다. 이 원리는 어떤 고전적 구성(classical constructions)에는 필수적이며, 필요할 때 import해서 사용할 수 있습니다. 하지만 이 구성을 사용해 데이터를 만들어 내는 표현식은 계산적 내용을 갖지 않으며, Lean에서는 그러한 사실을 표시하기 위해 그런 정의에 `noncomputable`을 붙여야 합니다.

영리한 기교(디아코네스쿠 정리, Diaconescu's theorem)를 사용하면, 명제 외연성, 함수 외연성, 선택을 이용해 배중률을 유도할 수 있습니다. 하지만 위에서 언급했듯이, 배중률의 사용 자체는 컴파일과 여전히 양립 가능하며, 다른 고전적 원리들도 마찬가지입니다. 단, 데이터를 만들어 내는 데 사용되지 않는 한 그렇습니다.

따라서 요약하면, 우주, 의존 함수 타입, 귀납적 타입이라는 바탕 틀 위에 표준 라이브러리는 다음 세 요소를 추가합니다.

- 명제 외연성의 공리(axiom of propositional extensionality)
- 함수 외연성을 함의하는 몫 구성(quotient construction)
- 존재 명제로부터 데이터를 만들어 내는 선택 원리(choice principle)

이들 가운데 처음 두 개는 Lean 내부의 정규화(normalization)를 막지만 코드 생성(code generation)과는 양립 가능하고, 세 번째는 계산적 해석에 적합하지 않습니다. 아래에서 이 세부 사항을 더 정확하게 설명하겠습니다.

# 역사적·철학적 맥락(Historical and Philosophical Context)
%%%
tag := "historical-and-philosophical-context"
%%%

```
variable (x : α) (y : β)
```

역사 대부분 동안 수학(mathematics)은 본질적으로 계산적이었습니다. 기하학(geometry)은 기하학적 대상의 작도(constructions)를 다루었고, 대수학(algebra)은 연립방정식(systems of equations)의 알고리즘적 해법(algorithmic solutions)에 관심을 두었으며, 해석학(analysis)은 시간에 따라 진화하는 시스템의 미래 거동을 계산하는 수단을 제공했습니다. “모든 `x`에 대해 어떤 `y`가 있어서 ...”라는 형태의 정리 증명으로부터, 주어진 `x`에 대해 그런 `y`를 계산하는 알고리즘을 추출하는 일은 대체로 어렵지 않았습니다.

하지만 19세기에 수학적 논증의 복잡성이 커지면서, 수학자들은 알고리즘적 정보(algorithmic information)를 억누르고, 수학적 대상이 어떻게 표현되는지의 세부를 추상화해 버리는 새로운 추론 방식(styles of reasoning)을 발전시켰습니다. 목표는 계산의 세부에 빠져들지 않으면서도 강력한 “개념적(conceptual)” 이해를 얻는 것이었지만, 그 결과 수학적 정리 가운데 직접적인 계산 해석(direct computational reading)으로는 그저 _거짓(false)_ 인 것들까지 허용하게 되었습니다.

오늘날에도 계산(computation)이 수학에 중요하다는 점에는 꽤 넓은 합의가 있습니다. 다만 계산 문제를 어떻게 다루는 것이 최선인가에 대해서는 견해가 갈립니다. _구성적(constructive)_ 관점에서는 수학을 계산적 뿌리로부터 분리하는 것은 실수이며, 의미 있는 모든 수학 정리는 직접적인 계산 해석을 가져야 합니다. _고전적(classical)_ 관점에서는 관심사의 분리(separation of concerns)를 유지하는 편이 더 생산적입니다. 컴퓨터 프로그램을 작성할 때는 한 언어와 방법론을 쓰되, 그것들에 대해 추론할 때는 비구성적(nonconstructive) 이론과 방법을 자유롭게 사용할 수 있다는 것입니다. Lean은 이 두 접근을 모두 지원하도록 설계되었습니다. 라이브러리의 핵심 부분은 구성적으로 전개되지만, 시스템은 고전적 수학 추론을 수행할 수 있는 지원도 제공합니다.

```
open Nat
notation "… " e "…" => e
```

계산적으로 보았을 때, 의존형 이론의 가장 순수한 부분은 `Prop`을 전혀 사용하지 않습니다. 귀납적 타입과 의존 함수 타입은 데이터 타입(data types)으로 볼 수 있고, 이들 타입의 항(term)은 더 이상 적용할 규칙이 없을 때까지 환원 규칙(reduction rules)을 적용해 “계산”할 수 있습니다. 원칙적으로 어떤 닫힌 항(closed term), 즉 자유 변수(free variables)가 없는 타입 `Nat`의 항은 모두 숫자 표기 `succ (… (succ zero)…)`로 계산되어야 합니다.

```
variable (p : Prop) (s t : α) (prf : p)
notation x " = " y " : " α => @Eq α x y
```

증명 무관적인(proof-irrelevant) `Prop`을 도입하고 정리들을 기약 불가능(irreducible)으로 표시하는 것은 관심사의 분리를 향한 첫걸음입니다. 의도는 `p : Prop` 타입의 원소들이 계산(computation)에서는 아무 역할도 하지 않도록 하는 것입니다. 따라서 `prf : p`라는 항이 구체적으로 어떻게 구성되었는지는 그런 의미에서 “무관(irrelevant)”합니다. 물론 타입 `Prop`의 원소를 포함하는 계산 객체(computational objects)를 정의하는 것은 여전히 가능합니다. 핵심은 이런 원소들이 계산의 효과(effects)에 대해 추론하는 데는 도움이 되지만, 항(term)에서 “코드(code)”를 추출할 때는 무시할 수 있다는 점입니다. 하지만 `Prop`의 원소들이 완전히 무해한 것은 아닙니다. 임의의 타입 `α`에 대한 등식(equations) `s = t : α`도 여기에 포함되며, 이런 등식은 형변환(casts)으로 사용되어 항의 타입 검사를 통과시키는 데 쓰일 수 있습니다. 아래에서 이러한 형변환이 시스템 내부의 계산을 어떻게 막을 수 있는지 예를 보겠습니다. 그럼에도 불구하고 명제 내용(propositional content)을 지우고, 중간의 타이핑 제약(intermediate typing constraints)을 무시하며, 항이 정규형(normal form)에 도달할 때까지 환원하는 계산 방식 아래에서는 계산이 여전히 가능합니다. 이것이 바로 Lean의 가상 머신(virtual machine)이 하는 일입니다.

증명 무관적인 `Prop`을 받아들인 이상, 예를 들어 임의의 명제 `p`에 대한 배중률 `p ∨ ¬p`를 사용하는 것을 정당하다고 볼 수도 있습니다. 물론 이것 역시 CIC의 규칙에 따른 계산을 막을 수는 있지만, 위에서 설명한 방식의 실행 코드 생성은 가로막지 않습니다. 증명 무관한 부분(proof-irrelevant part)과 데이터 관련 부분(data-relevant part)의 구분을 완전히 지워 버리는 것은 선택(choice)에 관한 절에서 다룰 선택 원리들뿐입니다.

# 명제 외연성(Propositional Extensionality)
%%%
tag := "propositional-extensionality"
%%%

명제 외연성은 다음 공리입니다.

```lean
namespace Hidden

axiom propext {a b : Prop} : (a ↔ b) → a = b

end Hidden
```

```
variable (a : Prop)
```

이 공리는 두 명제가 서로를 함의(imply)하면 실제로 서로 같다고 주장합니다. 이는 어떤 `a : Prop`의 원소가 항상 공집합(empty)이거나, 어떤 특별한 원소 `*`에 대한 싱글턴(singleton) 집합 `\{*\}`라는 집합론적(set-theoretic) 해석과 양립 가능합니다. 이 공리는 동치인 명제들을 어떤 문맥에서든 서로 대체(substitute)할 수 있게 해 줍니다.

```lean
variable (a b c d e : Prop)

theorem thm₁ (h : a ↔ b) : (c ∧ a ∧ d → e) ↔ (c ∧ b ∧ d → e) :=
  propext h ▸ Iff.refl _

theorem thm₂ (p : Prop → Prop) (h : a ↔ b) (h₁ : p a) : p b :=
  propext h ▸ h₁
```

# 함수 외연성(Function Extensionality)
%%%
tag := "function-extensionality"
%%%

명제 외연성과 비슷하게, 함수 외연성(function extensionality)은 타입 `(x : α) → β x`의 임의의 두 함수가 모든 입력에 대해 같은 값을 주면 서로 같다고 주장합니다.

```lean
funext.{u, v}
  {α : Sort u} {β : α → Sort v}
  {f g : (x : α) → β x}
  (h : ∀ (x : α), f x = g x) :
  f = g
```

고전적이고 집합론적인(classical, set-theoretic) 관점에서, 이것은 두 함수가 같다는 것이 정확히 무엇을 뜻하는지에 해당합니다. 이를 함수의 “외연적(extensional)” 관점이라고 합니다. 하지만 구성적 관점에서는 함수를 어떤 명시적(explicit) 방식으로 제시된 알고리즘(algorithms)이나 컴퓨터 프로그램으로 생각하는 편이 더 자연스러울 때가 있습니다. 실제로 모든 입력에 대해 같은 답을 계산하는 두 프로그램이, 구문적으로는 상당히 다를 수 있음은 분명합니다. 이와 비슷하게, 같은 입출력 동작(input/output behavior)을 갖는 두 함수를 반드시 동일시하지 않는 함수관, 즉 “내포적(intensional)” 관점을 유지하고 싶을 수도 있습니다.

실제로 함수 외연성은 다음 절에서 설명할 몫(quotients)의 존재로부터 따라 나옵니다. 그래서 Lean 표준 라이브러리에서 `funext`는 [몫 구성으로부터 증명됩니다](https://github.com/leanprover/lean4/blob/master/src/Init/Core.lean).

`α : Type u`에 대해 `Set α := α → Prop`를 `α`의 부분집합(subsets)의 타입으로 정의한다고 합시다. 이것은 본질적으로 부분집합을 술어(predicates)와 동일시하는 것입니다. `funext`와 `propext`를 결합하면 이러한 집합에 대한 외연적 이론(extensional theory)을 얻을 수 있습니다.

```lean
def Set (α : Type u) := α → Prop

namespace Set

def mem (x : α) (a : Set α) := a x

infix:50 (priority := high) "∈" => mem

theorem setext {a b : Set α} (h : ∀ x, x ∈ a ↔ x ∈ b) : a = b :=
  funext (fun x => propext (h x))

end Set
```

이제 예를 들어 공집합(empty set)과 교집합(intersection)을 정의하고, 집합 항등식(set identities)을 증명할 수 있습니다.

```lean
def Set (α : Type u) := α → Prop
namespace Set
def mem (x : α) (a : Set α) := a x
infix:50 (priority := high) "∈" => mem
theorem setext {a b : Set α} (h : ∀ x, x ∈ a ↔ x ∈ b) : a = b :=
  funext (fun x => propext (h x))

def empty : Set α := fun _ => False

notation (priority := high) "∅" => empty

def inter (a b : Set α) : Set α :=
  fun x => x ∈ a ∧ x ∈ b

infix:70 " ∩ " => inter

theorem inter_self (a : Set α) : a ∩ a = a :=
  setext fun x => Iff.intro
    (fun ⟨h, _⟩ => h)
    (fun h => ⟨h, h⟩)

theorem inter_empty (a : Set α) : a ∩ ∅ = ∅ :=
  setext fun _ => Iff.intro
    (fun ⟨_, h⟩ => h)
    (fun h => False.elim h)

theorem empty_inter (a : Set α) : ∅ ∩ a = ∅ :=
  setext fun _ => Iff.intro
    (fun ⟨h, _⟩ => h)
    (fun h => False.elim h)

theorem inter.comm (a b : Set α) : a ∩ b = b ∩ a :=
  setext fun _ => Iff.intro
    (fun ⟨h₁, h₂⟩ => ⟨h₂, h₁⟩)
    (fun ⟨h₁, h₂⟩ => ⟨h₂, h₁⟩)
-----
end Set
```

다음 예는 함수 외연성이 Lean 커널 내부의 계산을 어떻게 막는지 보여 줍니다.

```lean
def f (x : Nat) := x
def g (x : Nat) := 0 + x

theorem f_eq_g : f = g :=
  funext fun x => (Nat.zero_add x).symm

def val : Nat :=
  Eq.recOn (motive := fun _ _ => Nat) f_eq_g 0

-- does not reduce to 0
#reduce val

-- evaluates to 0
#eval val
```

먼저 우리는 함수 외연성을 사용해 두 함수 `f`, `g`가 같음을 보인 뒤, 그 등식을 이용해 타입 안에서 `f`를 `g`로 치환함으로써 타입 `Nat`의 `0`을 형변환합니다. 물론 이 형변환은 실질적으로 아무 일도 하지 않습니다. 왜냐하면 `Nat`는 `f`에 의존하지 않기 때문입니다. 하지만 그 정도만으로도 문제가 생기기에 충분합니다. 시스템의 계산 규칙 아래에서는 이제 숫자 표기로 환원되지 않는 `Nat`의 닫힌 항을 얻게 됩니다. 이 경우에는 표현식을 `0`으로 환원하고 싶은 유혹을 느낄 수 있습니다. 하지만 비자명한 예에서는 형변환을 제거하면 항의 타입이 바뀌어 주변 표현식의 타입이 맞지 않게 될 수도 있습니다. 반면 가상 머신은 이 표현식을 `0`으로 계산하는 데 아무 문제가 없습니다. `propext`가 계산을 방해하는 비슷하게 인위적인 예도 다음과 같습니다.

```lean
theorem tteq : (True ∧ True) = True :=
  propext (Iff.intro (fun ⟨h, _⟩ => h) (fun h => ⟨h, h⟩))

def val : Nat :=
  Eq.recOn (motive := fun _ _ => Nat) tteq 0

-- does not reduce to 0
#reduce val

-- evaluates to 0
#eval val
```

관찰형 타입 이론(observational type theory), 큐비컬 타입 이론(cubical type theory)을 포함한 현재의 연구 프로그램(research programs)은 함수 외연성, 몫, 그 밖의 것들과 관련된 형변환(casts)에 대해서도 환원(reductions)이 가능하도록 타입 이론을 확장하려고 시도합니다. 하지만 해법이 그렇게 간단명료한 것은 아니며, Lean의 기저 계산법(underlying calculus)의 규칙은 그런 환원을 허용하지 않습니다.

그러나 어떤 의미에서는 형변환(cast)이 표현식의 뜻(meanings)을 바꾸는 것은 아닙니다. 오히려 그것은 그 표현식의 타입에 대해 추론하는 메커니즘일 뿐입니다. 적절한 의미론(semantics)이 주어지면, 환원이 타입을 맞추기 위해 필요한 중간의 bookkeeping을 무시하더라도 표현식의 의미를 보존하는 한 정당하다고 볼 수 있습니다. 그런 경우 `Prop` 안에 새로운 공리를 추가해도 상관없습니다. 증명 무관성(proof irrelevance)에 의해 `Prop` 안의 표현식은 아무 정보도 담지 않으며, 환원 절차(reduction procedures)에서 안전하게 무시할 수 있기 때문입니다.

# 몫(Quotients)
%%%
tag := "quotients"
%%%

```
variable (α : Sort u) (r : α → α → Prop) (f : α → β) (x y : α) (f' : Quot r → β)
notation α " / " r:max => Quot (α := α) r
notation "⟦" x "⟧" => Quot.mk _ x

```

임의의 타입 `α`와 `α` 위의 동치 관계(equivalence relation) `r`를 생각합시다. 수학에서는 흔히 “몫(quotient)” `α / r`, 즉 `r`을 법(modulo)으로 한 `α`의 원소들의 타입을 만듭니다. 집합론적으로는 `α / r`를 `r`에 대한 `α`의 동치류(equivalence classes)의 집합으로 볼 수 있습니다. 함수 `f : α → β`가 관계 `r`를 존중(respect)하여, 모든 `x y : α`에 대해 `r x y`이면 `f x = f y`를 만족한다고 합시다. 그러면 `f`는 몫 위의 함수 `f' : α / r → β`로 “올라갑니다(lifts)”. 그리고 각 동치류 `⟦x⟧`에 대해 `f' ⟦x⟧ = f x`로 정의됩니다. Lean의 표준 라이브러리는 구성 계산법을 정확히 이러한 구성을 수행하는 추가 상수(constants)들로 확장하고, 마지막 등식을 정의적 환원 규칙(definitional reduction rule)으로 채택합니다.

가장 기본적인 형태의 몫 구성은 `r`이 동치 관계일 것조차 요구하지 않습니다. Lean에는 다음 상수들이 내장되어 있습니다.

```lean
namespace Hidden

universe u v

axiom Quot : {α : Sort u} → (α → α → Prop) → Sort u

axiom Quot.mk : {α : Sort u} → (r : α → α → Prop) → α → Quot r

axiom Quot.ind :
    ∀ {α : Sort u} {r : α → α → Prop} {β : Quot r → Prop},
      (∀ a, β (Quot.mk r a)) → (q : Quot r) → β q

axiom Quot.lift :
    {α : Sort u} → {r : α → α → Prop} → {β : Sort u} → (f : α → β)
    → (∀ a b, r a b → f a = f b) → Quot r → β

end Hidden
```

```
variable (α : Type u) (r : α → α → Prop) (a : α) (f : α → β) (h : ∀ a b, r a b → f a = f b)
```

첫 번째는 타입 `α`와 그 위의 이항 관계(binary relation) `r`로부터 타입 `Quot r`을 만듭니다. 두 번째는 `α`를 `Quot r`로 보내며, `r : α → α → Prop`이고 `a : α`이면 `Quot.mk r a`는 `Quot r`의 원소입니다. 세 번째 원리 `Quot.ind`는 `Quot r`의 모든 원소가 이런 형태라는 것을 말합니다. `Quot.lift`의 경우, 함수 `f : α → β`와 `f`가 관계 `r`를 존중한다는 증명 `h`가 주어지면, `Quot.lift f h`는 `Quot r` 위의 대응 함수가 됩니다. 즉 각 `a : α`에 대해 `Quot.lift f h`는 `Quot.mk r a`(곧 `a`를 포함하는 `r`-동치류)를 `f a`로 보냅니다. 그리고 `h`는 이 함수가 잘 정의되었다(well defined)는 것을 보장합니다. 사실 계산 원리(computation principle)는 환원 규칙으로 선언되며, 아래 증명이 그것을 분명히 보여 줍니다.

```lean
def mod7Rel (x y : Nat) : Prop :=
  x % 7 = y % 7

-- the quotient type
#check (Quot mod7Rel : Type)

-- the class of numbers equivalent to 4
#check (Quot.mk mod7Rel 4 : Quot mod7Rel)

def f (x : Nat) : Bool :=
  x % 7 = 0

theorem f_respects (a b : Nat) (h : mod7Rel a b) : f a = f b := by
  simp [mod7Rel, f] at *
  rw [h]

#check (Quot.lift f f_respects : Quot mod7Rel → Bool)

-- the computation principle
example (a : Nat) : Quot.lift f f_respects (Quot.mk mod7Rel a) = f a :=
  rfl
```

이 네 상수 `Quot`, `Quot.mk`, `Quot.ind`, `Quot.lift` 자체만으로는 그리 강력하지 않습니다. 실제로 `Quot r`을 단순히 `α`로 두고, `Quot.lift`를 `h`를 무시하는 항등 함수(identity function)로 취하면 `Quot.ind`를 만족시킬 수 있습니다. 그래서 이 네 상수는 추가 공리(additional axioms)로 간주되지 않습니다.

이들은 귀납적으로 정의된 타입들과 그에 대응하는 생성자 및 재귀자(constructors and recursors)처럼 논리적 틀(logical framework)의 일부로 여겨집니다.

`Quot` 구성을 진정한 의미의 몫으로 만드는 것은 다음의 추가 공리입니다.

```lean
namespace Hidden
universe u v

axiom Quot.sound :
      ∀ {α : Type u} {r : α → α → Prop} {a b : α},
        r a b → Quot.mk r a = Quot.mk r b
```

이 공리는 `r`로 관련된 `α`의 임의의 두 원소가 몫에서 동일시(identified)된다고 주장합니다. 어떤 정리나 정의가 `Quot.sound`를 사용하면 `#print axioms` 명령에 나타납니다.

```
variable (α : Type u) (r : α → α → Prop)  (r' r'': α → α → Prop) (a b : α)
```

물론 몫 구성은 보통 `r`이 동치 관계일 때 사용됩니다. 위와 같은 `r`이 주어졌을 때, `r' a b`를 `Quot.mk r a = Quot.mk r b`일 때 성립하는 관계로 정의하면, `r'`이 동치 관계라는 것은 명확합니다. 실제로 `r'`은 함수 `fun a => Quot.mk r a`의 _커널(kernel)_ 입니다. 공리 `Quot.sound`는 `r a b`이면 `r' a b`임을 말합니다. `Quot.lift`와 `Quot.ind`를 이용하면, `r'`이 `r`을 포함하는 가장 작은 동치 관계(smallest equivalence relation)임을 보일 수 있습니다. 즉 `r''`이 `r`을 포함하는 임의의 동치 관계이면 `r' a b`는 `r'' a b`를 함의합니다. 특히 처음부터 `r`이 동치 관계였다면, 모든 `a`, `b`에 대해 `r a b`와 `r' a b`는 동치입니다.

이 흔한 사용 사례(use case)를 지원하기 위해 표준 라이브러리는 _세토이드(setoid)_ 개념을 정의합니다. 이는 단순히 어떤 타입과 그 위의 동치 관계를 함께 묶은 것입니다.

```lean
namespace Hidden

class Setoid (α : Sort u) where
  r : α → α → Prop
  iseqv : Equivalence r
...
end Hidden
```

주어진 타입 `α`, 그 위의 관계 `r`, 그리고 `r`이 동치 관계임을 보여 주는 증명 `iseqv`가 있으면, `Setoid` 클래스의 인스턴스를 정의할 수 있습니다.

```lean
namespace Hidden

def Quotient {α : Sort u} (s : Setoid α) :=
  @Quot α Setoid.r

end Hidden
```

```
variable (α : Type u) [Setoid α] (a b : α)
```

상수 `Quotient.mk`, `Quotient.ind`, `Quotient.lift`, `Quotient.sound`는 `Quot`의 대응 요소들을 특수화(specialization)한 것에 불과합니다. 타입 클래스 추론(type class inference)이 타입 `α`에 결부된 세토이드를 찾아낼 수 있다는 사실은 여러 이점을 줍니다. 첫째, `Setoid.r a b`를 `a ≈ b` (`\approx`로 입력)로 쓸 수 있으며, 여기서 `Setoid` 인스턴스는 암묵적입니다. 또한 관계에 대해 추론할 때 일반 정리 `Setoid.refl`, `Setoid.symm`, `Setoid.trans`를 사용할 수 있습니다. 몫에 특화된 정리로는 `Quotient.exact`가 있습니다.

```lean
Quotient.exact {α : Sort u} {s : Setoid α} {a b : α} :
  Quotient.mk s a = Quotient.mk s b →
  a ≈ b
```

이 정리를 `Quotient.sound`와 함께 쓰면, 몫의 원소들이 정확히 `α`의 원소들의 동치류(equivalence classes)에 대응한다는 사실을 얻습니다.

```
variable (α : Type u) (β : Type v)
```

표준 라이브러리에서 `α × β`는 타입 `α`, `β`의 데카르트 곱(Cartesian product)을 나타낸다는 점을 기억합시다. 몫의 사용을 예시하기 위해, 타입 `α`의 원소들로 이루어진 _무순서 쌍(unordered pairs)_의 타입을 `α × α`의 몫으로 정의해 봅시다. 먼저 관련된 동치 관계를 정의합니다.

```lean
private def eqv (p₁ p₂ : α × α) : Prop :=
  (p₁.1 = p₂.1 ∧ p₁.2 = p₂.2) ∨ (p₁.1 = p₂.2 ∧ p₁.2 = p₂.1)

infix:50 " ~ " => eqv
```

다음 단계는 `eqv`가 실제로 동치 관계(equivalence relation)임을 보이는 것입니다. 즉 반사적(reflexive), 대칭적(symmetric), 추이적(transitive)임을 보여야 합니다. 이 세 사실은 의존적 패턴 매칭(dependent pattern matching)을 사용해 경우 분석(case-analysis)으로 가설을 조각내고, 이를 다시 조립해 결론을 얻는 방식으로 편리하고 읽기 쉽게 증명할 수 있습니다.

```lean
private def eqv (p₁ p₂ : α × α) : Prop :=
  (p₁.1 = p₂.1 ∧ p₁.2 = p₂.2) ∨ (p₁.1 = p₂.2 ∧ p₁.2 = p₂.1)
infix:50 " ~ " => eqv

private theorem eqv.refl (p : α × α) : p ~ p :=
  Or.inl ⟨rfl, rfl⟩

private theorem eqv.symm : ∀ {p₁ p₂ : α × α}, p₁ ~ p₂ → p₂ ~ p₁
  | (a₁, a₂), (b₁, b₂), (Or.inl ⟨a₁b₁, a₂b₂⟩) =>
    Or.inl (by simp_all)
  | (a₁, a₂), (b₁, b₂), (Or.inr ⟨a₁b₂, a₂b₁⟩) =>
    Or.inr (by simp_all)

private theorem eqv.trans : ∀ {p₁ p₂ p₃ : α × α}, p₁ ~ p₂ → p₂ ~ p₃ → p₁ ~ p₃
  | (a₁, a₂), (b₁, b₂), (c₁, c₂), Or.inl ⟨a₁b₁, a₂b₂⟩, Or.inl ⟨b₁c₁, b₂c₂⟩ =>
    Or.inl (by simp_all)
  | (a₁, a₂), (b₁, b₂), (c₁, c₂), Or.inl ⟨a₁b₁, a₂b₂⟩, Or.inr ⟨b₁c₂, b₂c₁⟩ =>
    Or.inr (by simp_all)
  | (a₁, a₂), (b₁, b₂), (c₁, c₂), Or.inr ⟨a₁b₂, a₂b₁⟩, Or.inl ⟨b₁c₁, b₂c₂⟩ =>
    Or.inr (by simp_all)
  | (a₁, a₂), (b₁, b₂), (c₁, c₂), Or.inr ⟨a₁b₂, a₂b₁⟩, Or.inr ⟨b₁c₂, b₂c₁⟩ =>
    Or.inl (by simp_all)

private theorem is_equivalence : Equivalence (@eqv α) :=
  { refl := eqv.refl, symm := eqv.symm, trans := eqv.trans }
```

이제 `eqv`가 동치 관계임을 증명했으므로, `Setoid (α × α)`를 구성하고 이를 사용해 무순서 쌍의 타입 `UProd α`를 정의할 수 있습니다.

```lean
private def eqv (p₁ p₂ : α × α) : Prop :=
  (p₁.1 = p₂.1 ∧ p₁.2 = p₂.2) ∨ (p₁.1 = p₂.2 ∧ p₁.2 = p₂.1)
infix:50 " ~ " => eqv
private theorem eqv.refl (p : α × α) : p ~ p :=
  Or.inl ⟨rfl, rfl⟩
private theorem eqv.symm : ∀ {p₁ p₂ : α × α}, p₁ ~ p₂ → p₂ ~ p₁
  | (a₁, a₂), (b₁, b₂), (Or.inl ⟨a₁b₁, a₂b₂⟩) =>
    Or.inl (by simp_all)
  | (a₁, a₂), (b₁, b₂), (Or.inr ⟨a₁b₂, a₂b₁⟩) =>
    Or.inr (by simp_all)
private theorem eqv.trans : ∀ {p₁ p₂ p₃ : α × α}, p₁ ~ p₂ → p₂ ~ p₃ → p₁ ~ p₃
  | (a₁, a₂), (b₁, b₂), (c₁, c₂), Or.inl ⟨a₁b₁, a₂b₂⟩, Or.inl ⟨b₁c₁, b₂c₂⟩ =>
    Or.inl (by simp_all)
  | (a₁, a₂), (b₁, b₂), (c₁, c₂), Or.inl ⟨a₁b₁, a₂b₂⟩, Or.inr ⟨b₁c₂, b₂c₁⟩ =>
    Or.inr (by simp_all)
  | (a₁, a₂), (b₁, b₂), (c₁, c₂), Or.inr ⟨a₁b₂, a₂b₁⟩, Or.inl ⟨b₁c₁, b₂c₂⟩ =>
    Or.inr (by simp_all)
  | (a₁, a₂), (b₁, b₂), (c₁, c₂), Or.inr ⟨a₁b₂, a₂b₁⟩, Or.inr ⟨b₁c₂, b₂c₁⟩ =>
    Or.inl (by simp_all)
private theorem is_equivalence : Equivalence (@eqv α) :=
  { refl := eqv.refl, symm := eqv.symm, trans := eqv.trans }

instance uprodSetoid (α : Type u) : Setoid (α × α) where
  r     := eqv
  iseqv := is_equivalence

def UProd (α : Type u) : Type u :=
  Quotient (uprodSetoid α)

namespace UProd

def mk {α : Type} (a₁ a₂ : α) : UProd α :=
  Quotient.mk' (a₁, a₂)

notation "{ " a₁ ", " a₂ " }" => mk a₁ a₂

end UProd
```

```
...
variable (a₁ a₂ : α)
```

여기서는 무순서 쌍에 대한 표기로 `{a₁, a₂}`를 `Quotient.mk' (a₁, a₂)`의 지역 표기(local notation)로 정의했다는 점에 주목하세요. 설명용으로는 유용하지만, 일반적으로는 좋은 생각이 아닙니다. 이 표기가 레코드(records)나 집합(sets)에 쓰이는 중괄호의 다른 용례들을 가려 버릴 수 있기 때문입니다.

`Quot.sound`를 사용하면 `{a₁, a₂} = {a₂, a₁}`를 쉽게 증명할 수 있습니다. 왜냐하면 `(a₁, a₂) ~ (a₂, a₁)`이기 때문입니다.

```lean
...
theorem mk_eq_mk (a₁ a₂ : α) : {a₁, a₂} = {a₂, a₁} :=
  Quot.sound (Or.inr ⟨rfl, rfl⟩)

end UProd
```

예제를 마무리하기 위해, `a : α`와 `u : UProd α`가 주어졌을 때 `a ∈ u`라는 명제를 정의합시다. 이것은 `a`가 무순서 쌍 `u`의 원소 가운데 하나일 때 성립해야 합니다. 먼저 정렬된 쌍(ordered pairs)에 대해 비슷한 명제 `mem_fn a u`를 정의한 다음, `mem_respects` 보조정리(lemma)로 `mem_fn`이 동치 관계 `eqv`를 존중한다는 것을 보입니다. 이것은 Lean 표준 라이브러리에서 광범위하게 사용되는 관용구(idiom)입니다.

```lean
...
private def mem_fn (a : α) : α × α → Prop
  | (a₁, a₂) => a = a₁ ∨ a = a₂

-- auxiliary lemma for proving mem_respects
private theorem mem_swap {a : α} :
      ∀ {p : α × α}, mem_fn a p = mem_fn a (⟨p.2, p.1⟩)
  | (a₁, a₂) => by
    apply propext
    apply Iff.intro
    . intro
      | Or.inl h => exact Or.inr h
      | Or.inr h => exact Or.inl h
    . intro
      | Or.inl h => exact Or.inr h
      | Or.inr h => exact Or.inl h

private theorem mem_respects : {p₁ p₂ : α × α} → (a : α) → p₁ ~ p₂ → mem_fn a p₁ = mem_fn a p₂
  | (a₁, a₂), (b₁, b₂), a, Or.inl ⟨a₁b₁, a₂b₂⟩ => by
    simp_all
  | (a₁, a₂), (b₁, b₂), a, Or.inr ⟨a₁b₂, a₂b₁⟩ => by
    simp_all only
    apply mem_swap

def mem (a : α) (u : UProd α) : Prop :=
  Quot.liftOn u (fun p => mem_fn a p) (fun p₁ p₂ e => mem_respects a e)

infix:50 (priority := high) " ∈ " => mem

theorem mem_mk_left (a b : α) : a ∈ {a, b} :=
  Or.inl rfl

theorem mem_mk_right (a b : α) : b ∈ {a, b} :=
  Or.inr rfl

theorem mem_or_mem_of_mem_mk {a b c : α} : c ∈ {a, b} → c = a ∨ c = b :=
  fun h => h
---------
end UProd
```

편의를 위해 표준 라이브러리는 이항 함수(binary functions)를 올리기 위한 `Quotient.lift₂`와 두 변수에 대한 귀납(induction)을 위한 `Quotient.ind₂`도 정의합니다.

```
variable (α : Sort u) (β : α → Sort v) (f₁ f₂ f : (x : α) → β x) (a : α)

def extfun (α : Sort u) (β : α → Sort v) := Quot (fun (f g : (x : α) → β x) => ∀ x, f x = g x)

def extfun_app {α β} : extfun α β → (x : α) → β x := fun f x =>
  Quot.lift (· x) (by intros; simp [*]) f

```

이 절을 마무리하면서, 왜 몫 구성이 함수 외연성을 함의하는지에 대한 단서를 몇 가지 제시하겠습니다. `(x : α) → β x` 위의 외연적 동등성(extensional equality)이 동치 관계임을 보이는 것은 어렵지 않으므로, 동치까지 고려한 함수들의 타입 `extfun α β`를 생각할 수 있습니다. 물론 적용(application)은 이 동치를 존중합니다. 즉 `f₁`과 `f₂`가 동치이면 `f₁ a`와 `f₂ a`는 같습니다. 따라서 적용은 함수 `extfun_app : extfun α β → (x : α) → β x`를 낳습니다. 그런데 모든 `f`에 대해 `extfun_app (.mk _ f)`는 정의상 `fun x => f x`와 같고, 이것은 다시 정의상 `f`와 같습니다. 따라서 `f₁`, `f₂`가 외연적으로 같다면 다음과 같은 등식 사슬(chain of equalities)을 얻습니다.

```lean
variable {α : Sort u} {β : α → Sort v}

def extfun (α : Sort u) (β : α → Sort v) := Quot (fun (f g : (x : α) → β x) => ∀ x, f x = g x)

def extfun_app {α β} (f : extfun α β) (x : α) : β x :=
  Quot.lift (· x) (by intros; simp [*]) f
----------
example (f₁ f₂ : (x : α) → β x) (h : ∀ x, f₁ x = f₂ x) :=
  calc f₁
    _ = extfun_app (.mk _ f₁) := rfl
    _ = extfun_app (.mk _ f₂) := by rw [Quot.sound]; trivial
    _ = f₂ := rfl

```

그 결과 `f₁ = f₂`가 됩니다.

# 선택(Choice)
%%%
tag := "choice"
%%%

표준 라이브러리에 정의된 마지막 공리를 진술하려면, 다음과 같이 정의된 `Nonempty` 타입이 필요합니다.

```lean
namespace Hidden

class inductive Nonempty (α : Sort u) : Prop where
  | intro (val : α) : Nonempty α

end Hidden
```

```
variable {α : Sort u}
```

`Nonempty α`는 타입이 `Prop`이고 생성자에 데이터가 들어 있으므로 `Prop`으로만 소거(eliminate)할 수 있습니다. 사실 `Nonempty α`는 `∃ x : α, True`와 동치입니다.

```lean
example (α : Type u) : Nonempty α ↔ ∃ x : α, True :=
  Iff.intro (fun ⟨a⟩ => ⟨a, trivial⟩) (fun ⟨a, h⟩ => ⟨a⟩)
```

이제 선택 공리(axiom of choice)는 다음과 같이 간단히 표현됩니다.

```lean
namespace Hidden
universe u

axiom choice {α : Sort u} : Nonempty α → α

end Hidden
```

```
variable {α : Sort u} {h : Nonempty α}
open Classical
```

`α`가 비어 있지 않다는 주장 `h`만으로도, `choice h`는 마치 마법처럼 `α`의 원소를 하나 만들어 냅니다. 물론 이것은 어떤 의미 있는 계산도 가로막습니다. `Prop`의 해석에 따르면 `h`는 그런 원소를 어떻게 찾는지에 대한 정보를 전혀 담고 있지 않기 때문입니다.

이 원리는 `Classical`이름공간에 있으므로 정리의 전체 이름은 `Classical.choice`입니다. 선택 원리는 *비정정 기술(indefinite description)* 원리와 동치이며, 이는 다음과 같이 부분 타입(subtypes)을 사용해 표현할 수 있습니다.

```lean
namespace Hidden
universe u
axiom choice {α : Sort u} : Nonempty α → α

noncomputable def indefiniteDescription {α : Sort u}
    (p : α → Prop) (h : ∃ x, p x) : {x // p x} :=
  choice <| let ⟨x, px⟩ := h; ⟨⟨x, px⟩⟩

end Hidden
```

```
variable {α : Sort u} {h : Nonempty α}
open Classical
```

`indefiniteDescription`는 `choice`에 의존하므로 Lean은 이에 대해 실행 코드(executable code)를 생성할 수 없고, 따라서 정의에 `noncomputable`을 표시하도록 요구합니다. 마찬가지로 `Classical`이름공간에 있는 함수 `choose`와 성질 `choose_spec`는 `indefiniteDescription`의 출력의 두 부분을 분해합니다.

```lean
open Classical
namespace Hidden

variable {α : Sort u} {p : α → Prop}

noncomputable def choose (h : ∃ x, p x) : α :=
  (indefiniteDescription p h).val

theorem choose_spec (h : ∃ x, p x) : p (choose h) :=
  (indefiniteDescription p h).property

end Hidden
```

`choice` 원리는 또한 `Nonempty`라는 성질과 좀 더 구성적인 성질인 `Inhabited` 사이의 구분도 지워 버립니다.

```lean
open Classical

noncomputable def inhabited_of_nonempty (h : Nonempty α) : Inhabited α :=
  choice (let ⟨a⟩ := h; ⟨⟨a⟩⟩)
```

다음 절에서는 `propext`, `funext`, `choice`를 함께 취하면 배중률과 모든 명제의 결정가능성(decidability)을 함의한다는 것을 보게 됩니다. 이를 사용하면 비정정 기술 원리를 다음과 같이 더 강화할 수 있습니다.

```
open Classical
```

```lean
strongIndefiniteDescription {α : Sort u} (p : α → Prop)
  (h : Nonempty α) :
  {x // (∃ (y : α), p y) → p x}
```

주변 타입(ambient type) `α`가 비어 있지 않다고 가정하면, `strongIndefiniteDescription p`는 그런 원소가 존재할 경우 `p`를 만족하는 `α`의 원소를 하나 생성합니다. 이 정의의 데이터 부분(data component)은 관례적으로 *힐베르트의 엡실론 함수(Hilbert's epsilon function)* 라고 알려져 있습니다.

```lean
epsilon {α : Sort u} [h : Nonempty α] (p : α → Prop) : α
```

```lean
epsilon_spec {α : Sort u} {p : α → Prop}
  (hex : ∃ (y : α), p y) :
  p (@epsilon _ (nonempty_of_exists hex) p)
```

# 배중률(The Law of the Excluded Middle)
%%%
tag := "the-law-of-the-excluded-middle"
%%%

배중률은 다음과 같습니다.

```lean
Classical.em : ∀ (p : Prop), p ∨ ¬p
```

[디아코네스쿠 정리(Diaconescu's theorem)](https://en.wikipedia.org/wiki/Diaconescu%27s_theorem)는 선택 공리만으로도 배중률을 유도할 수 있음을 말합니다. 더 정확히는 `Classical.choice`, `propext`, `funext`로부터 배중률이 따른다는 것을 보여 줍니다. 여기서는 표준 라이브러리에서 찾을 수 있는 증명의 개요를 살펴봅니다.

```lean
open Classical
theorem em (p : Prop) : p ∨ ¬p := by
  let U (x : Prop) : Prop := x = True ∨ p
  let V (x : Prop) : Prop := x = False ∨ p
  have exU : ∃ x, U x := ⟨True, Or.inl rfl⟩
  have exV : ∃ x, V x := ⟨False, Or.inl rfl⟩
  let u : Prop := choose exU
  let v : Prop := choose exV
  have u_def : U u := choose_spec exU
  have v_def : V v := choose_spec exV
  have not_uv_or_p : u ≠ v ∨ p := by
    match u_def, v_def with
    | Or.inr h, _ => exact Or.inr h
    | _, Or.inr h => exact Or.inr h
    | Or.inl hut, Or.inl hvf =>
      apply Or.inl
      simp [hvf, hut, true_ne_false]
  have p_implies_uv : p → u = v :=
    fun hp =>
    have hpred : U = V :=
      funext fun x =>
        have hl : (x = True ∨ p) → (x = False ∨ p) :=
          fun _ => Or.inr hp
        have hr : (x = False ∨ p) → (x = True ∨ p) :=
          fun _ => Or.inr hp
        show (x = True ∨ p) = (x = False ∨ p) from
          propext (Iff.intro hl hr)
    have h₀ : ∀ exU exV, @choose _ U exU = @choose _ V exV := by
      rw [hpred]; intros; rfl
    show u = v from h₀ _ _
  match not_uv_or_p with
  | Or.inl hne =>
    exact Or.inr (mt p_implies_uv hne)
  | Or.inr h   =>
    exact Or.inl h
```

먼저 필요한 공리들을 import하고 두 술어(predicates) `U`, `V`를 정의합니다.

```lean
open Classical
theorem em (p : Prop) : p ∨ ¬p := by
  let U (x : Prop) : Prop := x = True ∨ p
  let V (x : Prop) : Prop := x = False ∨ p
  have exU : ∃ x, U x := ⟨True, Or.inl rfl⟩
  have exV : ∃ x, V x := ⟨False, Or.inl rfl⟩
```

`p`가 참이면 `Prop`의 모든 원소가 `U`, `V` 양쪽 모두에 속합니다. 반면 `p`가 거짓이면 `U`는 `True` 하나만 갖는 싱글턴이고, `V`는 `False` 하나만 갖는 싱글턴입니다.

다음으로 `choose`를 사용해 `U`와 `V`에서 각각 원소 하나를 고릅니다.

```lean
  let u : Prop := choose exU
  let v : Prop := choose exV
  have u_def : U u := choose_spec exU
  have v_def : V v := choose_spec exV
```

`U`, `V` 각각은 논리합(disjunction)이므로 `u_def`, `v_def`는 네 가지 경우를 나타냅니다. 이들 가운데 한 경우에서는 `u = True`이고 `v = False`이며, 나머지 모든 경우에서는 `p`가 참입니다. 따라서 다음을 얻습니다.

```lean
  have not_uv_or_p : u ≠ v ∨ p := by
    match u_def, v_def with
    | Or.inr h, _ => exact Or.inr h
    | _, Or.inr h => exact Or.inr h
    | Or.inl hut, Or.inl hvf =>
      apply Or.inl
      simp [hvf, hut, true_ne_false]
```

반대로 `p`가 참이면, 함수 외연성과 명제 외연성에 의해 `U`와 `V`는 서로 같습니다. `u`, `v`의 정의에 의해, 이로부터 `u = v`도 따릅니다.

```lean
  have p_implies_uv : p → u = v :=
    fun hp =>
    have hpred : U = V :=
      funext fun x =>
        have hl : (x = True ∨ p) → (x = False ∨ p) :=
          fun _ => Or.inr hp
        have hr : (x = False ∨ p) → (x = True ∨ p) :=
          fun _ => Or.inr hp
        show (x = True ∨ p) = (x = False ∨ p) from
          propext (Iff.intro hl hr)
    have h₀ : ∀ exU exV, @choose _ U exU = @choose _ V exV := by
      rw [hpred]; intros; rfl
    show u = v from h₀ _ _
```

이 마지막 두 사실을 합치면 원하는 결론을 얻습니다.

```lean
  match not_uv_or_p with
  | Or.inl hne =>
    exact Or.inr (mt p_implies_uv hne)
  | Or.inr h   =>
    exact Or.inl h
```

배중률의 결과(consequences)로는 이중 부정 제거(double-negation elimination), 경우 나누기 증명(proof by cases), 귀류법(proof by contradiction) 등이 있으며, 이는 고전 논리 절에서 설명했습니다. 또한 배중률과 명제 외연성은 명제적 완전성(propositional completeness)을 함의합니다.

```lean
open Classical
theorem propComplete (a : Prop) : a = True ∨ a = False :=
  match em a with
  | Or.inl ha =>
    Or.inl (propext (Iff.intro (fun _ => True.intro) (fun _ => ha)))
  | Or.inr hn =>
    Or.inr (propext (Iff.intro (fun h => hn h) (fun h => False.elim h)))
```

여기에 선택(choice)까지 더하면, 모든 명제가 결정 가능(decidable)하다는 더 강한 원리도 얻게 됩니다. `Decidable` 명제들의 클래스(class)는 다음과 같이 정의된다는 점을 떠올려 보세요.

```lean
namespace Hidden

class inductive Decidable (p : Prop) where
  | isFalse (h : ¬p) : Decidable p
  | isTrue  (h : p)  : Decidable p

end Hidden
```

```
variable {p : Prop} {f : α → β} {c : Prop} [Decidable c] {t e : α}
open Classical (choose propDecidable)
```

`Prop`으로만 소거할 수 있는 `p ∨ ¬p`와 달리, 타입 `Decidable p`는 어떤 타입으로도 소거할 수 있는 합 타입(sum type) `Sum p (¬ p)`와 동등합니다. 바로 이런 데이터가 있어야 `if-then-else` 식을 쓸 수 있습니다.

고전적 추론의 예로, `f : α → β`가 단사(injective)이고 `α`가 거주 가능(inhabited)하다면 `f`가 왼쪽 역함수(left inverse)를 갖는다는 것을 `choose`를 사용해 보이겠습니다. 왼쪽 역함수 `linv`를 정의할 때는 의존적 `if-then-else` 표현식(dependent if-then-else expression)을 사용합니다. `if h : c then t else e`가 `dite c (fun h : c => t) (fun h : ¬ c => e)`의 표기라는 점을 떠올리세요. `linv`의 정의에서는 `choice`가 두 번 쓰입니다. 먼저 `(∃ a : α, f a = b)`가 “결정 가능(decidable)”함을 보이기 위해서, 그리고 그런 `a`를 하나 고르기 위해서입니다. `propDecidable`은 범위 지정 인스턴스(scoped instance)이며 `open Classical` 명령으로 활성화된다는 점에 주목하세요. 우리는 이 인스턴스를 `if-then-else` 식을 정당화하는 데 사용합니다. (`Decidable Propositions`에 대한 논의도 참조하세요.)

```lean
open Classical

noncomputable def linv [Inhabited α] (f : α → β) : β → α :=
  fun b : β => if ex : (∃ a : α, f a = b) then choose ex else default

theorem linv_comp_self {f : α → β} [Inhabited α]
                       (inj : ∀ {a b}, f a = f b → a = b)
                       : linv f ∘ f = id :=
  funext fun a =>
    have ex  : ∃ a₁ : α, f a₁ = f a := ⟨a, rfl⟩
    have feq : f (choose ex) = f a  := choose_spec ex
    calc linv f (f a)
      _ = choose ex := rfl
      _ = a         := inj feq
```

고전적 관점에서는 `linv`는 하나의 함수입니다. 반면 구성적 관점에서는 받아들이기 어렵습니다. 일반적으로 그런 함수를 구현할 방법이 없기 때문에, 이 구성은 정보적(informative)이지 않습니다.
