# 8. 계층(Hierarchies)

우리는 [7장](C07_Structures.html#structures)에서 군(group)의 클래스를 정의하고 그 인스턴스(instance)를 만드는 방법,
그리고 이어서 가환환(commutative ring) 클래스의 인스턴스를 만드는 방법을 보았습니다.
하지만 그 사이에는 당연히 계층(hierarchy)이 있습니다.
가환환은 특히 가법군(additive group)이기도 합니다.
이 장에서는 이런 계층을 구축하는 방법을 살펴봅니다.
이러한 계층은 수학의 모든 분야에 등장하지만,
이 장에서는 대수학(algebra) 예제에 초점을 맞춥니다.

기존 계층을 사용하는 법을 더 논의하기 전에 계층 구축을 다루는 것이 조금 이르다고 느껴질 수도 있습니다.
하지만 계층을 사용하려면 그 밑바탕 기술(technology)에 대한 어느 정도의 이해가 필요합니다.
따라서 이 장은 우선 너무 세세한 내용을 외우려 하기보다 한 번 읽고,
다음 장들을 본 뒤 다시 돌아와 두 번째로 읽는 편이 좋습니다.

이 장에서는 Mathlib에 이미 있는 여러 대상을 더 단순한 버전으로 다시 정의합니다.
따라서 우리 버전과 원래 버전을 구분하기 위해 첨자(subscript)를 붙입니다.
예를 들어 `Ring₁`은 `Ring`의 우리 버전입니다.
그리고 구조를 형식화하는 더 강력한 방법을 점차 설명할 것이므로,
이 첨자는 때때로 1보다 더 커질 것입니다.

## 8.1. 기초(Basics)

Lean의 모든 계층의 맨 아래에는 데이터를 담는 클래스(data-carrying class)가 있습니다.
다음 클래스는 주어진 타입 `α`에 `one`이라 불리는 특별한 원소(distinguished element)가 주어졌음을 기록합니다.
이 단계에서는 아직 아무 성질도 요구하지 않습니다.

```
class One₁ (α : Type) where
 /-- 단위원(one) 원소. -/
 one : α

```

이 장에서는 클래스를 훨씬 더 많이 사용할 것이므로,
`class` 명령이 정확히 무엇을 하는지 좀 더 자세히 이해할 필요가 있습니다.
먼저 위 `class` 명령은 매개변수 `α : Type`와 하나의 필드 `one`을 가진 구조체 `One₁`를 정의합니다.
동시에 이 구조체를 클래스(class)로 표시하여,
`One₁ α` 타입의 인수가 대괄호(square bracket) 안에 나타나면
인스턴스 탐색(instance resolution) 절차로 추론될 수 있게 합니다.
이 두 효과는 `structure` 명령과 `class` 속성(attribute)을 결합해서,
즉 `@[class] structure`로도 얻을 수 있습니다.
하지만 `class` 명령은 추가로 `One₁` 자신의 필드들 안에서
`One₁ α`가 인스턴스-암묵 인수(instance-implicit argument)로 나타나도록 보장합니다.
다음을 비교해 보세요.

```
#check One₁.one -- One₁.one {α : Type} [self : One₁ α] : α

@[class] structure One₂ (α : Type) where
 /-- 단위원(one) 원소. -/
 one : α

#check One₂.one

```

두 번째 `#check`에서는 `self : One₂ α`가 명시적 인수(explicit argument)라는 것을 볼 수 있습니다.
이제 첫 번째 버전이 실제로 명시적 인수 없이도 쓰일 수 있음을 확인해 봅시다.

```
example (α : Type) [One₁ α] : α := One₁.one

```

덧붙이면, 위 예제에서 `One₁ α`를 인스턴스-암묵으로 표시하는 것은
해당 선언의 *사용*에만 영향을 주므로 약간은 과한 일처럼 보일 수 있습니다.
왜냐하면 `example` 명령이 만든 선언은 재사용되지 않기 때문입니다.
하지만 이렇게 하면 그 인수에 이름을 붙이지 않아도 되고,
무엇보다 `One₁ α` 인수를 인스턴스-암묵으로 표시하는 좋은 습관을 들일 수 있습니다.

또 한 가지는, 이 모든 것이 Lean이 `α`가 무엇인지 알 때만 작동한다는 점입니다.
위 예제에서 타입 지정(type ascription) `: α`를 빼면,
Lean은 다음과 비슷한 오류 메시지를 냅니다.
`typeclass instance problem is stuck, it is often due to metavariables One₁ (?m.263 α)`.
여기서 `?m.263 α`는 “`α`에 의존하는 어떤 타입”을 뜻하고,
263은 자동 생성된 식별 번호입니다.
이 문제를 피하는 또 다른 방법은 다음처럼 타입 주석(type annotation)을 쓰는 것입니다.

```
example (α : Type) [One₁ α] := (One₁.one : α)

```

이 문제는 [3.6절](C03_Logic.html#sequences-and-convergence)에서 수열의 극한을 다룰 때도
이미 겪었을 수 있습니다.
예를 들어 `0 < 1`이라고 쓸 때,
그것이 자연수에 대한 부등식인지 실수에 대한 부등식인지 Lean에 알려 주지 않으면 같은 종류의 문제가 생깁니다.

이제 `One₁.one`에 표기(notation)를 부여하겠습니다.
기본 내장 표기 `1`과 충돌하고 싶지 않으므로 `𝟙`을 쓰겠습니다.
다음 명령으로 이를 할 수 있습니다.
첫 줄은 `One₁.one`의 문서를 `𝟙` 기호의 문서로도 쓰라고 Lean에 지시합니다.

```
@[inherit_doc]
notation "𝟙" => One₁.one

example {α : Type} [One₁ α] : α := 𝟙

example {α : Type} [One₁ α] : (𝟙 : α) = 𝟙 := rfl

```

다음으로 이항 연산(binary operation)을 기록하는 데이터 클래스가 필요합니다.
아직 덧셈과 곱셈 중 어느 쪽으로 정할지 결정하지 않을 것이므로,
여기서는 다이아몬드 기호 `⋄`를 사용하겠습니다.

```
class Dia₁ (α : Type) where
 dia : α → α → α

infixl:70 " ⋄ " => Dia₁.dia

```

`One₁` 예제와 마찬가지로,
이 단계에서는 연산에 아무 성질도 요구하지 않습니다.
이제 `⋄`로 표기되는 연산이 결합적이라는 사실을 담은 반군(semigroup) 구조 클래스를 정의해 봅시다.
우선은 `Dia₁` 인스턴스 하나와,
`⋄`의 결합법칙을 말하는 `Prop` 값 필드 `dia_assoc`를 가진 구조체를 수작업으로 정의합니다.

```
class Semigroup₀ (α : Type) where
 toDia₁ : Dia₁ α
 /-- 다이아몬드 연산(diamond operation)은 결합적(associative)이다. -/
 dia_assoc : ∀ a b c : α, a ⋄ b ⋄ c = a ⋄ (b ⋄ c)

```

여기서 `dia_assoc`를 적을 때는 이미 정의된 필드 `toDia₁`가 로컬 문맥(local context)에 있으므로,
Lean은 `a ⋄ b`의 의미를 만들기 위해 `Dia₁ α` 인스턴스를 찾을 때 그것을 사용할 수 있습니다.
하지만 이 `toDia₁` 필드는 타입 클래스 인스턴스 데이터베이스(type class instance database)에 자동으로 들어가지는 않습니다.
그래서 `example {α : Type} [Semigroup₁ α] (a b : α) : α := a ⋄ b` 같은 선언은
`failed to synthesize instance Dia₁ α` 오류와 함께 실패합니다.

이를 고치려면 나중에 `instance` 속성을 붙이면 됩니다.

```
attribute [instance] Semigroup₀.toDia₁

example {α : Type} [Semigroup₀ α] (a b : α) : α := a ⋄ b

```

하지만 이제 계층을 더 쌓기 전에,
`toDia₁` 필드를 추가할 때 다른 구문을 써야 합니다.
그래야 Lean이 `Dia₁ α`의 필드들을 `Semigroup₁` 자신의 필드인 것처럼 취급합니다.
이 방식은 `toDia₁` 인스턴스도 자동으로 추가해 주므로 편리합니다.
`class` 명령은 이를 위해 `extends` 구문을 지원합니다.

```
class Semigroup₁ (α : Type) extends toDia₁ : Dia₁ α where
 /-- 다이아몬드 연산(diamond operation)은 결합적(associative)이다. -/
 dia_assoc : ∀ a b c : α, a ⋄ b ⋄ c = a ⋄ (b ⋄ c)

example {α : Type} [Semigroup₁ α] (a b : α) : α := a ⋄ b

```

이 구문은 `structure` 명령에서도 사용할 수 있습니다.
다만 그 경우에는 `toDia₁` 같은 필드를 직접 쓰는 수고를 덜어 줄 뿐,
`structure`에서는 인스턴스를 따로 정의하지 않으므로 자동 등록까지는 되지 않습니다.

`extends` 구문에서 필드 이름 `toDia₁`은 생략 가능합니다.
기본적으로는 확장하는 클래스 이름 앞에 `to`를 붙인 이름을 사용합니다.

```
class Semigroup₂ (α : Type) extends Dia₁ α where
 /-- 다이아몬드 연산(diamond operation)은 결합적(associative)이다. -/
 dia_assoc : ∀ a b c : α, a ⋄ b ⋄ c = a ⋄ (b ⋄ c)

```

이제 `⋄` 연산과 특별한 원소 `𝟙`을 결합하고,
이 원소가 양쪽에서 중립원(neutral element)임을 공리로 추가해 봅시다.

```
class DiaOneClass₁ (α : Type) extends One₁ α, Dia₁ α where
 /-- `one`은 diamond에 대한 왼쪽 항등원(left neutral element)이다. -/
 one_dia : ∀ a : α, 𝟙 ⋄ a = a
 /-- `one`은 diamond에 대한 오른쪽 항등원(right neutral element)이다. -/
 dia_one : ∀ a : α, a ⋄ 𝟙 = a

```

다음 예제에서는 `α`가 `DiaOneClass₁` 구조를 가진다고 알려 주고,
`Dia₁` 인스턴스와 `One₁` 인스턴스를 모두 쓰는 성질을 적습니다.
Lean이 이 인스턴스들을 어떻게 찾는지 보기 위해 추적(trace) 옵션을 켭니다.
그 결과는 Infoview에서 볼 수 있습니다.
기본적으로는 다소 축약되어 보이지만,
검은 화살표가 붙은 줄을 눌러 펼칠 수 있습니다.
타입 정보(type information)가 충분치 않아 실패한 시도도 함께 보이고,
성공한 시도 안에는 `extends` 구문이 생성한 인스턴스들이 실제로 사용됩니다.

```
set_option trace.Meta.synthInstance true in
example {α : Type} [DiaOneClass₁ α] (a b : α) : Prop := a ⋄ b = 𝟙

```

기존 클래스를 조합할 때는 반드시 새 필드를 넣을 필요는 없습니다.
따라서 모노이드(monoid)는 단순히 다음처럼 정의할 수 있습니다.

```
class Monoid₁ (α : Type) extends Semigroup₁ α, DiaOneClass₁ α

```

겉보기에 이 정의는 아주 단순해 보이지만,
중요한 미묘함(subtlety)을 숨기고 있습니다.
`Semigroup₁ α`와 `DiaOneClass₁ α`는 둘 다 `Dia₁ α`를 확장하므로,
`Monoid₁ α` 인스턴스 하나가 `α` 위에 서로 무관한 두 개의 `⋄` 연산을 주는 것처럼 보일 수 있습니다.
하나는 `Monoid₁.toSemigroup₁`에서 오고,
다른 하나는 `Monoid₁.toDiaOneClass₁`에서 온다고 생각할 수 있기 때문입니다.

실제로 다음처럼 모노이드 클래스를 손으로 만들면,

```
class Monoid₂ (α : Type) where
 toSemigroup₁ : Semigroup₁ α
 toDiaOneClass₁ : DiaOneClass₁ α

```

정말로 서로 관계없는 두 연산
`Monoid₂.toSemigroup₁.toDia₁.dia`와
`Monoid₂.toDiaOneClass₁.toDia₁.dia`가 생깁니다.

하지만 `extends` 구문으로 생성된 버전은 이런 결함을 갖지 않습니다.

```
example {α : Type} [Monoid₁ α] :
 (Monoid₁.toSemigroup₁.toDia₁.dia : α → α → α) = Monoid₁.toDiaOneClass₁.toDia₁.dia := rfl

```

즉 `class` 명령이 여기서 우리를 위해 약간의 “마법”을 수행한 셈입니다.
(`structure` 명령도 마찬가지입니다.)
클래스들이 실제로 어떤 필드를 가지는지 보는 쉬운 방법은 생성자(constructor)를 확인하는 것입니다.
다음을 비교해 보세요.

```
/- Monoid₂.mk {α : Type} (toSemigroup₁ : Semigroup₁ α) (toDiaOneClass₁ : DiaOneClass₁ α) : Monoid₂ α -/
#check Monoid₂.mk

/- Monoid₁.mk {α : Type} [toSemigroup₁ : Semigroup₁ α] [toOne₁ : One₁ α] (one_dia : ∀ (a : α), 𝟙 ⋄ a = a) (dia_one : ∀ (a : α), a ⋄ 𝟙 = a) : Monoid₁ α -/
#check Monoid₁.mk

```

이를 보면 `Monoid₁`은 예상대로 `Semigroup₁ α`를 인수로 받지만,
겹칠(overlap) 수 있는 `DiaOneClass₁ α` 전체를 받지 않고,
대신 겹치지 않는 부분만 분해해서 포함합니다.
그리고 `Monoid₁.toDiaOneClass₁` 인스턴스도 자동 생성하는데,
이는 필드가 아니라 기대되는 시그니처(signature)를 가진 선언입니다.
사용자 입장에서는 확장된 두 클래스 `Semigroup₁`, `DiaOneClass₁` 사이의 대칭성이 다시 복원됩니다.

```
#check Monoid₁.toSemigroup₁
#check Monoid₁.toDiaOneClass₁

```

이제 군(group)을 정의할 준비가 거의 끝났습니다.
모노이드 구조에 모든 원소의 역원(inverse)의 존재를 주장하는 필드를 추가할 수도 있습니다.
하지만 그러면 그 역원을 다시 꺼내 쓰기 위해 추가 작업이 필요합니다.
실제로는 이것을 데이터로 넣는 편이 더 편리합니다.
재사용성(reusability)을 높이기 위해,
먼저 새 데이터 클래스 하나를 정의하고 표기를 붙이겠습니다.

```
class Inv₁ (α : Type) where
 /-- 역원(inversion) 함수. -/
 inv : α → α

@[inherit_doc]
postfix:max "⁻¹" => Inv₁.inv

class Group₁ (G : Type) extends Monoid₁ G, Inv₁ G where
 inv_dia : ∀ a : G, a⁻¹ ⋄ a = 𝟙

```

겉보기에 이 정의는 너무 약해 보일 수 있습니다.
`a⁻¹`이 `a`의 왼쪽 역원(left-inverse)이라는 것만 요구하기 때문입니다.
하지만 오른쪽도 자동으로 따라옵니다.
이를 보이려면 먼저 다음 보조정리가 필요합니다.

```
lemma left_inv_eq_right_inv₁ {M : Type} [Monoid₁ M] {a b c : M} (hba : b ⋄ a = 𝟙) (hac : a ⋄ c = 𝟙) : b = c := by
 rw [← DiaOneClass₁.one_dia c, ← hba, Semigroup₁.dia_assoc, hac, DiaOneClass₁.dia_one b]

```

이 정리에서는 전체 이름(full name)을 계속 써야 해서 꽤 번거롭습니다.
게다가 어떤 사실이 계층의 어느 부분에서 오는지 알고 있어야 합니다.
이를 완화하는 한 가지 방법은 `export` 명령으로 그 사실들을 루트 네임스페이스(root namespace)의 정리로 복사해 오는 것입니다.

```
export DiaOneClass₁ (one_dia dia_one)
export Semigroup₁ (dia_assoc)
export Group₁ (inv_dia)

```

그러면 위 증명을 다음처럼 다시 쓸 수 있습니다.

```
example {M : Type} [Monoid₁ M] {a b c : M} (hba : b ⋄ a = 𝟙) (hac : a ⋄ c = 𝟙) : b = c := by
 rw [← one_dia c, ← hba, dia_assoc, hac, dia_one b]

```

이제 여러분 차례입니다.
우리의 대수적 구조에 대해 몇 가지를 증명해 보세요.

```
lemma inv_eq_of_dia [Group₁ G] {a b : G} (h : a ⋄ b = 𝟙) : a⁻¹ = b :=
 sorry

lemma dia_inv [Group₁ G] (a : G) : a ⋄ a⁻¹ = 𝟙 :=
 sorry

```

이제 환(ring)을 정의하고 싶지만,
심각한 문제가 하나 있습니다.
한 타입 위의 환 구조는
가법군(additive group) 구조와 곱셈 모노이드(multiplicative monoid) 구조를 동시에 포함하고,
그 상호작용에 대한 성질도 포함합니다.
하지만 지금까지는 모든 연산의 표기를 `⋄` 하나로 고정해 두었습니다.
더 근본적으로는,
타입 클래스 시스템(type class system)은
각 타입이 각 타입 클래스의 인스턴스를 하나씩만 가진다고 가정합니다.
이 문제를 해결하는 방법은 여러 가지가 있습니다.
놀랍게도 Mathlib은 꽤 순진한 방식, 즉 가법 이론(additive theory)과 승법 이론(multiplicative theory)을
코드 생성(attribute)으로 거의 그대로 복제하는 방법을 씁니다.
구조와 클래스는 가법/승법 표기 양쪽으로 모두 정의되고,
`to_additive` 속성이 그것들을 연결합니다.
반군처럼 다중 상속(multiple inheritance)이 있는 경우에는,
자동 생성된 “대칭성 복원(symmetry-restoring)” 인스턴스들도 별도로 표시해야 합니다.
조금 기술적이므로 세부를 완전히 이해할 필요는 없습니다.
중요한 점은 정리들을 승법 표기 하나로만 적고 `to_additive`를 붙이면,
예를 들어 `left_inv_eq_right_inv'`의 가법 버전 `left_neg_eq_right_neg'`가 자동 생성된다는 것입니다.
이 가법 버전의 이름은 `whatsnew in` 명령으로 확인할 수 있습니다.

```
class AddSemigroup₃ (α : Type) extends Add α where
 /-- 덧셈(addition)은 결합적(associative)이다. -/
 add_assoc₃ : ∀ a b c : α, a + b + c = a + (b + c)

@[to_additive AddSemigroup₃]
class Semigroup₃ (α : Type) extends Mul α where
 /-- 곱셈(multiplication)은 결합적(associative)이다. -/
 mul_assoc₃ : ∀ a b c : α, a * b * c = a * (b * c)

class AddMonoid₃ (α : Type) extends AddSemigroup₃ α, AddZeroClass α

@[to_additive AddMonoid₃]
class Monoid₃ (α : Type) extends Semigroup₃ α, MulOneClass α

export Semigroup₃ (mul_assoc₃)
export AddSemigroup₃ (add_assoc₃)

whatsnew in
@[to_additive]
lemma left_inv_eq_right_inv' {M : Type} [Monoid₃ M] {a b c : M} (hba : b * a = 1) (hac : a * c = 1) : b = c := by
 rw [← one_mul c, ← hba, mul_assoc₃, hac, mul_one b]

#check left_neg_eq_right_neg'

```

이 기술을 갖추면 가환 반군(commutative semigroup), 가환 모노이드, 가환 군을 쉽게 정의할 수 있고,
이어서 환도 정의할 수 있습니다.

```
class AddCommSemigroup₃ (α : Type) extends AddSemigroup₃ α where
 add_comm : ∀ a b : α, a + b = b + a

@[to_additive AddCommSemigroup₃]
class CommSemigroup₃ (α : Type) extends Semigroup₃ α where
 mul_comm : ∀ a b : α, a * b = b * a

class AddCommMonoid₃ (α : Type) extends AddMonoid₃ α, AddCommSemigroup₃ α

@[to_additive AddCommMonoid₃]
class CommMonoid₃ (α : Type) extends Monoid₃ α, CommSemigroup₃ α

class AddGroup₃ (G : Type) extends AddMonoid₃ G, Neg G where
 neg_add : ∀ a : G, -a + a = 0

@[to_additive AddGroup₃]
class Group₃ (G : Type) extends Monoid₃ G, Inv G where
 inv_mul : ∀ a : G, a⁻¹ * a = 1

```

적절한 경우 정리에 `simp` 태그를 붙이는 것도 잊지 말아야 합니다.

```
attribute [simp] Group₃.inv_mul AddGroup₃.neg_add

```

그러면 표기를 표준적인 것으로 바꾸면서 어느 정도 반복은 생기지만,
적어도 `to_additive`가 승법 표기에서 가법 표기로 번역하는 작업을 대신해 줍니다.

```
@[to_additive]
lemma inv_eq_of_mul [Group₃ G] {a b : G} (h : a * b = 1) : a⁻¹ = b :=
 sorry

```

`to_additive`에 `simp` 속성까지 함께 붙이고,
그 속성이 가법 버전에도 전파되게 할 수 있다는 점도 알아 두세요.

```
@[to_additive (attr := simp)]
lemma Group₃.mul_inv {G : Type} [Group₃ G] {a : G} : a * a⁻¹ = 1 := by
 sorry

@[to_additive]
lemma mul_left_cancel₃ {G : Type} [Group₃ G] {a b c : G} (h : a * b = a * c) : b = c := by
 sorry

@[to_additive]
lemma mul_right_cancel₃ {G : Type} [Group₃ G] {a b c : G} (h : b*a = c*a) : b = c := by
 sorry

class AddCommGroup₃ (G : Type) extends AddGroup₃ G, AddCommMonoid₃ G

@[to_additive AddCommGroup₃]
class CommGroup₃ (G : Type) extends Group₃ G, CommMonoid₃ G

```

이제 환을 정의할 준비가 되었습니다.
설명을 위한 예시로,
여기서는 덧셈의 가환성을 환 정의에 넣지 않고,
그 대신 곧바로 `AddCommGroup₃` 인스턴스를 제공합니다.
Mathlib은 이렇게 하지 않습니다.
실제로는 이런 방식이 어떤 환 인스턴스도 더 쉽게 만들어 주지 않고,
또 Mathlib의 대수 계층은 반환(semiring)도 포함하는데,
반환에는 덧셈의 역원이 없으므로 아래 증명이 그대로 통하지 않기 때문입니다.
여기서 우리가 얻는 것은,
(이 사실을 아직 보지 못한 독자에게는) 좋은 연습문제이기도 하고,
부모 구조(parent structure)를 인스턴스 매개변수로 주고 추가 필드만 공급하는 문법의 예시이기도 합니다.
여기서 `Ring₃ R` 인수는 `AddCommGroup₃ R`가 요구하는 것 중 `add_comm`만 빼고 모두 제공합니다.

```
class Ring₃ (R : Type) extends AddGroup₃ R, Monoid₃ R, MulZeroClass R where
 /-- 곱셈(multiplication)은 덧셈에 대해 왼쪽 분배적(left distributive)이다. -/
 left_distrib : ∀ a b c : R, a * (b + c) = a * b + a * c
 /-- 곱셈(multiplication)은 덧셈에 대해 오른쪽 분배적(right distributive)이다. -/
 right_distrib : ∀ a b c : R, (a + b) * c = a * c + b * c

instance {R : Type} [Ring₃ R] : AddCommGroup₃ R :=
{ add_comm := by
 sorry }

```

물론 정수에 환 구조를 주는 것처럼,
구체적 인스턴스(concrete instance)를 만들 수도 있습니다.
(아래 인스턴스는 물론 Mathlib이 이미 해 둔 일을 활용합니다.)

```
instance : Ring₃ ℤ where
 add := (· + ·)
 add_assoc₃ := add_assoc
 zero := 0
 zero_add := by simp
 add_zero := by simp
 neg := (- ·)
 neg_add := by simp
 mul := (· * ·)
 mul_assoc₃ := mul_assoc
 one := 1
 one_mul := by simp
 mul_one := by simp
 zero_mul := by simp
 mul_zero := by simp
 left_distrib := Int.mul_add
 right_distrib := Int.add_mul

```

연습문제로 순서 관계(order relation)를 위한 간단한 계층도 만들어 볼 수 있습니다.
부분 순서(partial order)와 가환 모노이드(commutative monoid) 구조를 함께 갖고,
`∀ a b : α, a ≤ b → ∀ c : α, c * a ≤ c * b`를 만족하는 *순서 가환 모노이드(ordered commutative monoid)* 의 클래스를 정의해 보세요.
물론 아래 클래스들에 적절한 필드와 `extends` 절을 추가해야 합니다.

```
class LE₁ (α : Type) where
 /-- 크거나 같음(less-or-equal) 관계. -/
 le : α → α → Prop

@[inherit_doc] infix:50 " ≤₁ " => LE₁.le

class Preorder₁ (α : Type)

class PartialOrder₁ (α : Type)

class OrderedCommMonoid₁ (α : Type)

instance : OrderedCommMonoid₁ ℕ where

```

이제 여러 타입(types)이 얽힌 대수적 구조를 논의해 보겠습니다.
대표적인 예가 환 위의 가군(module)입니다.
가군이 무엇인지 모른다면,
그냥 벡터 공간(vector space)이라고 생각하고 우리의 환들이 모두 체(field)라고 생각해도 괜찮습니다.
이 구조들은 가환 가법군(commutative additive group)에 더해,
어떤 환의 원소에 의한 스칼라 곱(scalar multiplication)을 갖습니다.

먼저 타입 `α`의 원소가 타입 `β` 위에 스칼라 곱을 작용시키는 데이터 클래스부터 정의하고,
우결합(right associative) 표기를 붙입니다.

```
class SMul₃ (α : Type) (β : Type) where
 /-- 스칼라 곱(scalar multiplication). -/
 smul : α → β → β

infixr:73 " • " => SMul₃.smul

```

그다음 가군을 정의할 수 있습니다.
(가군이 익숙하지 않다면 계속 벡터 공간이라고 생각해도 됩니다.)

```
class Module₁ (R : Type) [Ring₃ R] (M : Type) [AddCommGroup₃ M] extends SMul₃ R M where
 zero_smul : ∀ m : M, (0 : R) • m = 0
 one_smul : ∀ m : M, (1 : R) • m = m
 mul_smul : ∀ (a b : R) (m : M), (a * b) • m = a • b • m
 add_smul : ∀ (a b : R) (m : M), (a + b) • m = a • m + b • m
 smul_add : ∀ (a : R) (m n : M), a • (m + n) = a • m + a • n

```

여기에는 흥미로운 점이 있습니다.
`R` 위의 환 구조가 매개변수라는 것은 놀랍지 않지만,
`AddCommGroup₃ M`도 `SMul₃ R M`처럼 `extends` 절에 들어가야 할 것처럼 보일 수 있습니다.
그렇게 하면 묘한 오류 메시지가 나옵니다.
`cannot find synthesization order for instance Module₁.toAddCommGroup₃ ...`라는 식의 메시지입니다.
이를 이해하려면,
그런 `extends` 절이 `Module₁.toAddCommGroup₃`라는 필드를 만들고,
그 필드가 인스턴스로 표시된다는 점을 떠올려야 합니다.
그러면 그 인스턴스의 시그니처는 오류 메시지에 나온 것처럼
`(R : Type) → [inst : Ring₃ R] → {M : Type} → [self : Module₁ R M] → AddCommGroup₃ M`가 됩니다.
이런 인스턴스가 데이터베이스에 들어 있으면,
Lean이 어떤 `M`에 대한 `AddCommGroup₃ M` 인스턴스를 찾을 때마다
주 임무(main quest)인 `Module₁ R M`를 찾기 전에,
먼저 전혀 특정되지 않은 타입 `R`과 `Ring₃ R` 인스턴스를 찾아 나서야 합니다.
오류 메시지의 `?R`, `?inst✝` 같은 메타변수(meta-variable)가 바로 그 부수 임무(side-quest)를 뜻합니다.
이런 `Module₁.toAddCommGroup₃` 인스턴스는
인스턴스 탐색 절차(instance resolution procedure)에 거대한 함정(trap)이 되므로,
`class` 명령이 아예 이를 설정하지 않도록 막습니다.

그렇다면 `extends SMul₃ R M`는 왜 괜찮을까요?
이것은
`Module₁.toSMul₃ : {R : Type} →  [inst : Ring₃ R] → {M : Type} → [inst_1 : AddCommGroup₃ M] → [self : Module₁ R M] → SMul₃ R M`
필드를 만듭니다.
여기서 목표 타입 `SMul₃ R M`은 `R`, `M`을 모두 언급하므로
이 필드를 인스턴스로 안전하게 사용할 수 있습니다.
기억하기 쉬운 규칙은 다음과 같습니다.
`extends` 절에 들어가는 각 클래스는
매개변수에 등장하는 모든 타입을 언급해야 합니다.

이제 첫 번째 가군 인스턴스를 만들어 봅시다.
환은 자기 자신 위의 가군입니다.
스칼라 곱은 환의 곱셈을 쓰면 됩니다.

```
instance selfModule (R : Type) [Ring₃ R] : Module₁ R R where
 smul := fun r s ↦ r*s
 zero_smul := zero_mul
 one_smul := one_mul
 mul_smul := mul_assoc₃
 add_smul := Ring₃.right_distrib
 smul_add := Ring₃.left_distrib

```

두 번째 예로,
모든 아벨 군(abelian group)은 `ℤ` 위의 가군입니다.
(이것이 바로 스칼라를 가역(invertible)일 필요가 없는 것으로 일반화하는 이유 중 하나입니다.)
먼저 영원소와 덧셈을 가진 임의의 타입에 대해 자연수에 의한 스칼라 곱을 정의할 수 있습니다.
`n • a`는 `a + ⋯ + a`에서 `a`가 `n`번 나타나는 것으로 정의합니다.
그다음 `(-1) • a = -a`가 되게 하여 정수로 확장합니다.

```
def nsmul₁ {M : Type*} [Zero M] [Add M] : ℕ → M → M
 | 0, _ => 0
 | n + 1, a => a + nsmul₁ n a

def zsmul₁ {M : Type*} [Zero M] [Add M] [Neg M] : ℤ → M → M
 | Int.ofNat n, a => nsmul₁ n a
 | Int.negSucc n, a => -nsmul₁ n.succ a

```

이것이 실제로 가군 구조를 이룬다는 증명은 다소 장황하고,
지금 논의의 핵심은 아닙니다.
그래서 아래 공리들은 `sorry`로 남겨 둡니다.
이 `sorry`를 채우는 것은 요구하지 않습니다.
굳이 해 보고 싶다면 `nsmul₁`, `zsmul₁`에 대한 여러 보조정리를 먼저 세우는 편이 좋을 것입니다.

```
instance abGrpModule (A : Type) [AddCommGroup₃ A] : Module₁ ℤ A where
 smul := zsmul₁
 zero_smul := sorry
 one_smul := sorry
 mul_smul := sorry
 add_smul := sorry
 smul_add := sorry

```

하지만 더 중요한 문제는 이제 `ℤ` 자체에 대해
`ℤ` 위의 가군 구조가 둘 생겼다는 사실입니다.
`ℤ`가 아벨 군이므로 `abGrpModule ℤ`가 하나 있고,
환이므로 `selfModule ℤ`가 또 하나 있습니다.
이 두 가군 구조는 같은 아벨 군 구조에 대응하지만,
스칼라 곱이 같은지는 정의상(definitionally) 분명하지 않습니다.
실제로 같기는 하지만,
그것은 정의로 자명한 것이 아니라 증명이 필요한 사실입니다.
이것은 타입 클래스 인스턴스 탐색에는 매우 나쁜 소식이며,
이 계층을 사용하는 사람에게 큰 혼란을 줍니다.
Lean이 직접 인스턴스를 찾아 보라고 요청받으면 하나를 골라 주고,
다음처럼 어느 것을 골랐는지도 볼 수 있습니다.

```
#synth Module₁ ℤ ℤ -- abGrpModule ℤ

```

하지만 더 간접적인 상황에서는 Lean이 다른 쪽을 추론한 뒤 헷갈릴 수 있습니다.
이런 상황을 *나쁜 다이아몬드(bad diamond)* 라고 합니다.
여기서 diamond는 앞서 쓴 다이아몬드 연산 `⋄`와는 무관하고,
`ℤ`에서 `Module₁ ℤ ℤ`로 가는 경로가
`AddCommGroup₃ ℤ`를 거치는 경로와 `Ring₃ ℤ`를 거치는 경로,
두 갈래로 갈라지는 그림에서 온 이름입니다.

모든 다이아몬드가 나쁜 것은 아니라는 점도 중요합니다.
실제로 Mathlib에는 다이아몬드가 매우 많고,
이 장에서도 이미 많이 등장했습니다.
처음에 본 것처럼 `Monoid₁ α`에서 `Dia₁ α`로 가는 길은
`Semigroup₁ α`를 거칠 수도 있고 `DiaOneClass₁ α`를 거칠 수도 있지만,
`class` 명령이 처리해 준 덕분에 결과로 얻는 두 `Dia₁ α` 인스턴스는 정의상 같습니다.
특히 맨 아래에 `Prop` 값을 가지는 클래스가 있는 다이아몬드는
나쁠 수가 없습니다.
같은 명제의 두 증명은 정의상 동일하게 취급되기 때문입니다.

하지만 우리가 가군에서 만든 다이아몬드는 분명히 나쁩니다.
문제의 근원은 `smul` 필드가 데이터(data)이지 증명(proof)이 아니라는 점입니다.
게다가 두 경로가 주는 구성도 정의상 같지 않습니다.
이 문제를 튼튼하게 해결하는 방법은,
풍부한 구조(rich structure)에서 더 단순한 구조(poor structure)로 내려갈 때
항상 데이터를 *잊는(forget)* 방식으로만 가고,
새 데이터를 *정의하는* 방식으로 가지 않게 하는 것입니다.
이 잘 알려진 패턴은 *망각적 상속(forgetful inheritance)* 으로 불리며,
<https://inria.hal.science/hal-02463336v2>에서 자세히 논의됩니다.

우리의 구체적 상황에서는,
`AddMonoid₃`의 정의를 바꾸어 `nsmul` 데이터 필드를 포함시키고,
이 연산이 위에서 만든 표준적인 자연수 스칼라 곱과 증명 가능하게(provably) 같다는 `Prop` 값 필드들을 추가하면 됩니다.
아래 정의에서 `:=` 뒤에 붙은 것들이 바로 기본값(default value)입니다.
이 기본값 덕분에 대부분의 인스턴스는 예전과 거의 똑같이 만들 수 있습니다.
하지만 `ℤ`의 특수한 경우에는 원하는 구체적 값을 따로 줄 수 있습니다.

```
class AddMonoid₄ (M : Type) extends AddSemigroup₃ M, AddZeroClass M where
 /-- 자연수에 의한 곱셈(multiplication by a natural number). -/
 nsmul : ℕ → M → M := nsmul₁
 /-- `(0 : ℕ)`에 의한 곱셈은 `0`을 준다. -/
 nsmul_zero : ∀ x, nsmul 0 x = 0 := by intros; rfl
 /-- `(n + 1 : ℕ)`에 의한 곱셈은 예상한 대로 작동한다. -/
 nsmul_succ : ∀ (n : ℕ) (x), nsmul (n + 1) x = x + nsmul n x := by intros; rfl

instance mySMul {M : Type} [AddMonoid₄ M] : SMul ℕ M := ⟨AddMonoid₄.nsmul⟩

```

이제 `nsmul` 관련 필드를 직접 주지 않고도
곱(product) 모노이드 인스턴스를 만들 수 있는지 확인해 봅시다.

```
instance (M N : Type) [AddMonoid₄ M] [AddMonoid₄ N] : AddMonoid₄ (M × N) where
 add := fun p q ↦ (p.1 + q.1, p.2 + q.2)
 add_assoc₃ := fun a b c ↦ by ext <;> apply add_assoc₃
 zero := (0, 0)
 zero_add := fun a ↦ by ext <;> apply zero_add
 add_zero := fun a ↦ by ext <;> apply add_zero

```

이제 `ℤ`의 특수한 경우를 다뤄 봅시다.
여기서는 `ℕ`에서 `ℤ`로의 강제 형변환(coercion)과
`ℤ`의 곱셈을 사용해 `nsmul`을 만들고 싶습니다.
특히 증명 필드들이 위의 기본값보다 더 많은 일을 하고 있다는 점에 주목하세요.

```
instance : AddMonoid₄ ℤ where
 add := (· + ·)
 add_assoc₃ := Int.add_assoc
 zero := 0
 zero_add := Int.zero_add
 add_zero := Int.add_zero
 nsmul := fun n m ↦ (n : ℤ) * m
 nsmul_zero := Int.zero_mul
 nsmul_succ := fun n m ↦ show (n + 1 : ℤ) * m = m + n * m
 by rw [Int.add_mul, Int.add_comm, Int.one_mul]

```

이제 문제가 해결되었는지 확인해 봅시다.
Lean은 이미 자연수와 정수의 스칼라 곱을 알고 있으므로,
우리 인스턴스가 실제로 쓰이는지 확인하기 위해 `•` 표기 대신
`SMul.smul`을 호출하고,
위에서 정의한 인스턴스를 명시적으로 넣겠습니다.

```
example (n : ℕ) (m : ℤ) : SMul.smul (self := mySMul) n m = n * m := rfl

```

이 이야기는 이어서 군(group) 정의에 `zsmul` 필드를 넣는 식으로 계속 확장됩니다.
이제 여러분은 Mathlib에서 모노이드, 군, 환, 가군이 어떻게 정의되어 있는지 읽을 준비가 되었습니다.
실제 정의들은 거대한 계층의 일부라 더 복잡하지만,
그 원리는 모두 위에서 설명했습니다.

연습문제로,
앞서 만들었던 순서 관계 계층으로 돌아가
`LT₁` 타입 클래스를 추가해 `<₁` 표기를 갖게 하고,
모든 전순서(preorder)가 `≤₁`로부터 기본값(default value)으로 만들어지는 `<₁`를 함께 갖도록 해 보세요.
그리고 이 두 비교 연산자 사이의 자연스러운 관계를 말하는 `Prop` 값 필드도 넣어 보세요.

## 8.2. 사상(Morphisms)

지금까지 이 장에서는 수학적 구조의 계층을 만드는 법을 논의했습니다.
하지만 구조를 정의하는 일은 사상(morphism)까지 갖추어야 비로소 완성됩니다.
여기에는 두 가지 큰 접근이 있습니다.
가장 직접적인 방법은 함수에 대한 술어(predicate)를 정의하는 것입니다.

```
def isMonoidHom₁ [Monoid G] [Monoid H] (f : G → H) : Prop :=
 f 1 = 1 ∧ ∀ g g', f (g * g') = f g * f g'

```

이 정의에서는 논리곱(conjunction)을 써야 한다는 점이 조금 불편합니다.
특히 사용자는 두 조건을 꺼낼 때 우리가 고른 순서를 기억해야 합니다.
그래서 구조체(structure)를 쓰는 편이 나을 수도 있습니다.

```
structure isMonoidHom₂ [Monoid G] [Monoid H] (f : G → H) : Prop where
 map_one : f 1 = 1
 map_mul : ∀ g g', f (g * g') = f g * f g'

```

여기까지 오면,
이것을 아예 클래스(class)로 만들어
복잡한 함수에 대해서도 더 단순한 함수의 인스턴스로부터 자동 추론하게 하고 싶어질 수도 있습니다.
예를 들어 모노이드 사상의 합성(composition)은 다시 모노이드 사상이며,
이는 유용한 인스턴스처럼 보입니다.
하지만 그런 인스턴스는 탐색 과정에서 어디서나 `g ∘ f`를 찾아야 하므로
클래스 추론에는 매우 까다롭습니다.
`g (f x)` 같은 표현에서 실패한다면 사용자 입장에서는 무척 답답할 것입니다.
보다 일반적으로,
주어진 표현식 속에 어떤 함수가 적용되고 있는지를 알아내는 문제는
*고차 통일화(higher-order unification problem)* 라는 매우 어려운 문제입니다.
그래서 Mathlib은 이 클래스 접근을 쓰지 않습니다.

더 근본적인 질문은,
위와 같이 술어(predicate)를 쓸 것인지
(`def`든 `structure`든),
아니면 함수와 그 성질을 함께 묶는 번들 구조(bundled structure)를 쓸 것인지입니다.
이것은 부분적으로는 심리적인 문제이기도 합니다.
모노이드 사이의 함수가 모노이드 사상이 아닌 경우는 매우 드뭅니다.
그래서 “모노이드 사상”은 맨 함수에 덧붙는 형용사(adjective)라기보다,
독립된 명사(noun)처럼 느껴집니다.
반면 위상 공간 사이의 연속 함수(continuous function)는,
단지 “연속이기까지 한 함수”라고 느낄 수 있습니다.
이것이 Mathlib에 `Continuous` 술어가 있는 이유 중 하나입니다.
예를 들어 다음처럼 쓸 수 있습니다.

```
example : Continuous (id : ℝ → ℝ) := continuous_id

```

물론 연속 함수들의 번들 공간도 있습니다.
예를 들어 연속 함수 공간에 위상을 주는 데에는 그런 번들이 편리합니다.
하지만 연속성을 다루는 주된 도구는 아닙니다.

반면 모노이드 사이의 사상은 다음처럼 번들 구조로 묶습니다.

```
@[ext]
structure MonoidHom₁ (G H : Type) [Monoid G] [Monoid H] where
 toFun : G → H
 map_one : toFun 1 = 1
 map_mul : ∀ g g', toFun (g * g') = toFun g * toFun g'

```

물론 매번 `toFun`을 쓰고 싶지는 않으므로,
`CoeFun` 타입 클래스로 강제 형변환(coercion)을 등록합니다.
첫 번째 인수는 함수로 바꾸고 싶은 타입이고,
두 번째 인수는 목표 함수 타입(target function type)을 설명합니다.
우리 경우에는 `f : MonoidHom₁ G H`에 대해 항상 `G → H`입니다.
또 전술 상태(tactic state)에서 `MonoidHom₁.toFun`이 거의 보이지 않도록,
즉 단순히 `↑` 접두사처럼만 보이도록 `coe` 속성도 붙입니다.

```
instance [Monoid G] [Monoid H] : CoeFun (MonoidHom₁ G H) (fun _ ↦ G → H) where
 coe := MonoidHom₁.toFun

attribute [coe] MonoidHom₁.toFun

```

이제 번들된 모노이드 사상을 실제로 원소에 적용할 수 있는지 확인해 봅시다.

```
example [Monoid G] [Monoid H] (f : MonoidHom₁ G H) : f 1 = 1 := f.map_one

```

같은 방식을 다른 종류의 사상에도 적용하여,
마침내 환 준동형(ring homomorphism)에 도달할 수 있습니다.

```
@[ext]
structure AddMonoidHom₁ (G H : Type) [AddMonoid G] [AddMonoid H] where
 toFun : G → H
 map_zero : toFun 0 = 0
 map_add : ∀ g g', toFun (g + g') = toFun g + toFun g'

instance [AddMonoid G] [AddMonoid H] : CoeFun (AddMonoidHom₁ G H) (fun _ ↦ G → H) where
 coe := AddMonoidHom₁.toFun

attribute [coe] AddMonoidHom₁.toFun

@[ext]
structure RingHom₁ (R S : Type) [Ring R] [Ring S] extends MonoidHom₁ R S, AddMonoidHom₁ R S

```

하지만 이 접근에는 몇 가지 문제가 있습니다.
작은 문제로는 `coe` 속성을 어디에 붙일지가 애매하다는 점입니다.
`RingHom₁.toFun`은 실제로 존재하지 않고,
실제 함수는 `MonoidHom₁.toFun ∘ RingHom₁.toMonoidHom₁`이기 때문입니다.
이것은 속성을 붙일 수 있는 선언(declaration)이 아닙니다.
(물론 `CoeFun (RingHom₁ R S) (fun _ ↦ R → S)` 인스턴스를 따로 정의할 수는 있습니다.)
더 중요한 문제는,
모노이드 사상에 대한 보조정리들이 환 사상에 바로 적용되지 않는다는 점입니다.
그때마다 `RingHom₁.toMonoidHom₁`를 끼워 넣어야 하거나,
모노이드 사상 정리를 환 사상용으로 전부 다시 써야 합니다.
어느 쪽도 매력적이지 않으므로,
Mathlib은 여기서 새로운 계층 기법을 사용합니다.
핵심 아이디어는
“적어도 모노이드 사상인 객체들(objects that are at least monoid morphisms)”을 위한 타입 클래스를 하나 정의하고,
모노이드 사상과 환 사상 모두를 그 클래스의 인스턴스로 만든 다음,
모든 정리를 그 클래스에 대해 서술하는 것입니다.
아래 정의에서 `F`는 `MonoidHom₁ M N`일 수도 있고,
`M`, `N`이 환 구조를 가지면 `RingHom₁ M N`일 수도 있습니다.

```
class MonoidHomClass₁ (F : Type) (M N : Type) [Monoid M] [Monoid N] where
 toFun : F → M → N
 map_one : ∀ f : F, toFun f 1 = 1
 map_mul : ∀ f g g', toFun f (g * g') = toFun f g * toFun f g'

```

하지만 위 구현에는 문제가 있습니다.
아직 함수 강제 형변환(`CoeFun`) 인스턴스를 등록하지 않았습니다.
이제 그걸 정의해 보려 하면 문제가 드러납니다.

```
def badInst [Monoid M] [Monoid N] [MonoidHomClass₁ F M N] : CoeFun F (fun _ ↦ M → N) where
 coe := MonoidHomClass₁.toFun

```

이것을 인스턴스로 만드는 것은 좋지 않습니다.
`f x`처럼 `f`의 타입이 함수 타입이 아닐 때,
Lean은 `CoeFun` 인스턴스를 찾아 `f`를 함수로 바꾸려 합니다.
그런데 위 선언의 타입은
`{M N F : Type} → [Monoid M] → [Monoid N] → [MonoidHomClass₁ F M N] → CoeFun F (fun x ↦ M → N)`입니다.
따라서 이를 적용하려고 할 때,
미지의 타입 `M`, `N`, `F`를 어떤 순서로 추론해야 하는지가 분명하지 않습니다.
이것은 이전에 본 나쁜 인스턴스와는 조금 다른 종류의 문제지만,
본질적으로는 같습니다.
`M`을 모르면 Lean은 미지의 타입에 대한 모노이드 인스턴스를 찾기 위해
데이터베이스의 *모든* 모노이드 인스턴스를 시도해야 하기 때문입니다.
궁금하다면 `set_option synthInstance.checkSynthOrder false in`을 위 선언 앞에 쓰고,
`def badInst`를 `instance`로 바꾼 뒤 이 파일에서 발생하는 이상한 실패들을 관찰해 볼 수 있습니다.

여기서 해결책은 쉽습니다.
먼저 `F`가 무엇인지 찾고,
그다음 `M`, `N`을 거기서 읽어 내라고 Lean에 알려 주면 됩니다.
이를 위해 `outParam` 함수를 사용합니다.
이 함수는 정의상 항등 함수(identity function)이지만,
타입 클래스 기계(type class machinery)가 특별히 인식하여 원하는 탐색 순서를 유도합니다.
따라서 클래스를 다시 정의하되,
`outParam`에 주의합니다.

```
class MonoidHomClass₂ (F : Type) (M N : outParam Type) [Monoid M] [Monoid N] where
 toFun : F → M → N
 map_one : ∀ f : F, toFun f 1 = 1
 map_mul : ∀ f g g', toFun f (g * g') = toFun f g * toFun f g'

instance [Monoid M] [Monoid N] [MonoidHomClass₂ F M N] : CoeFun F (fun _ ↦ M → N) where
 coe := MonoidHomClass₂.toFun

attribute [coe] MonoidHomClass₂.toFun

```

이제 원래 계획대로 이 클래스를 구체적 타입들에 대해 인스턴스화할 수 있습니다.

```
instance (M N : Type) [Monoid M] [Monoid N] : MonoidHomClass₂ (MonoidHom₁ M N) M N where
 toFun := MonoidHom₁.toFun
 map_one := fun f ↦ f.map_one
 map_mul := fun f ↦ f.map_mul

instance (R S : Type) [Ring R] [Ring S] : MonoidHomClass₂ (RingHom₁ R S) R S where
 toFun := fun f ↦ f.toMonoidHom₁.toFun
 map_one := fun f ↦ f.toMonoidHom₁.map_one
 map_mul := fun f ↦ f.toMonoidHom₁.map_mul

```

약속한 대로,
`MonoidHomClass₂ F M N` 인스턴스를 가정하고 `f : F`에 대해 증명한 모든 정리는
모노이드 사상과 환 사상 모두에 적용됩니다.
예를 하나 보겠습니다.

```
lemma map_inv_of_inv [Monoid M] [Monoid N] [MonoidHomClass₂ F M N] (f : F) {m m' : M} (h : m*m' = 1) :
 f m * f m' = 1 := by
 rw [← MonoidHomClass₂.map_mul, h, MonoidHomClass₂.map_one]

example [Monoid M] [Monoid N] (f : MonoidHom₁ M N) {m m' : M} (h : m*m' = 1) : f m * f m' = 1 :=
map_inv_of_inv f h

example [Ring R] [Ring S] (f : RingHom₁ R S) {r r' : R} (h : r*r' = 1) : f r * f r' = 1 :=
map_inv_of_inv f h

```

겉보기에는 이것이 다시 `MonoidHom₁`을 클래스로 만드는 나쁜 생각으로 되돌아간 것처럼 보일 수도 있습니다.
하지만 그렇지 않습니다.
모든 것이 한 단계 위의 추상화(level of abstraction)로 이동했을 뿐입니다.
타입 클래스 탐색은 함수 자체를 찾으려 하지 않고,
`MonoidHom₁`이나 `RingHom₁` 같은 번들 객체를 찾으려 하기 때문입니다.

이 접근에 아직 남아 있는 문제 하나는,
`toFun` 필드와 그에 대응하는 `CoeFun` 인스턴스,
그리고 `coe` 속성 주변에 반복 코드(repetitive code)가 많다는 점입니다.
또 이 패턴이 “추가 성질(extra property)을 가진 함수”에만 쓰인다는 사실,
즉 함수로의 강제 형변환이 단사(injective)여야 한다는 사실도 기록해 두는 편이 좋습니다.
그래서 Mathlib은 한 단계 더 추상화를 도입해
기본 클래스 `DFunLike`(여기서 DFun은 dependent function)를 사용합니다.
이제 이 바탕 위에 `MonoidHomClass`를 다시 정의해 봅시다.

```
class MonoidHomClass₃ (F : Type) (M N : outParam Type) [Monoid M] [Monoid N] extends
 DFunLike F M (fun _ ↦ N) where
 map_one : ∀ f : F, f 1 = 1
 map_mul : ∀ (f : F) g g', f (g * g') = f g * f g'

instance (M N : Type) [Monoid M] [Monoid N] : MonoidHomClass₃ (MonoidHom₁ M N) M N where
 coe := MonoidHom₁.toFun
 coe_injective' _ _ := MonoidHom₁.ext
 map_one := MonoidHom₁.map_one
 map_mul := MonoidHom₁.map_mul

```

물론 사상의 계층은 여기서 끝나지 않습니다.
계속해서 `MonoidHomClass₃`를 확장하는 `RingHomClass₃`를 정의하고,
그것을 `RingHom`, 더 나아가 `AlgebraHom` 등에 인스턴스화할 수도 있습니다.
하지만 사상을 형식화할 때 Mathlib이 사용하는 핵심 아이디어는 이미 모두 살펴보았습니다.
이제 Mathlib의 사상 정의를 읽어도 이해할 준비가 된 셈입니다.

연습문제로,
순서가 있는 타입들 사이의 순서 보존 함수(order-preserving function)에 대한 번들 클래스를 정의해 보고,
이어 순서 보존 모노이드 사상(order-preserving monoid morphism)도 정의해 보세요.
이는 훈련용 연습입니다.
연속 함수와 마찬가지로,
Mathlib에서는 순서 보존 함수도 주로 번들되지 않은 `Monotone` 술어로 다룹니다.
물론 아래 클래스 정의를 완성해야 합니다.

```
@[ext]
structure OrderPresHom (α β : Type) [LE α] [LE β] where
 toFun : α → β
 le_of_le : ∀ a a', a ≤ a' → toFun a ≤ toFun a'

@[ext]
structure OrderPresMonoidHom (M N : Type) [Monoid M] [LE M] [Monoid N] [LE N] extends
MonoidHom₁ M N, OrderPresHom M N

class OrderPresHomClass (F : Type) (α β : outParam Type) [LE α] [LE β]

instance (α β : Type) [LE α] [LE β] : OrderPresHomClass (OrderPresHom α β) α β where

instance (α β : Type) [LE α] [Monoid α] [LE β] [Monoid β] :
 OrderPresHomClass (OrderPresMonoidHom α β) α β where

instance (α β : Type) [LE α] [Monoid α] [LE β] [Monoid β] :
 MonoidHomClass₃ (OrderPresMonoidHom α β) α β
 := sorry

```

## 8.3. 부분 객체(Sub-objects)

어떤 대수적 구조와 그 사상들을 정의한 다음 단계는,
부분군(subgroup), 부분환(subring)처럼 그 구조를 물려받는 부분집합을 다루는 것입니다.
이는 사실 앞 절의 주제와 많이 겹칩니다.
왜냐하면 `X`의 부분집합은 `X → Prop` 함수로 구현되므로,
부분 객체(sub-object)는 어떤 조건을 만족하는 함수라고 볼 수 있기 때문입니다.
따라서 `DFunLike` 클래스와 그 후손들을 만들었던 아이디어를 상당 부분 재사용할 수 있습니다.
다만 `Set X`와 `X → Prop` 사이의 추상화 경계(abstraction barrier)를 깨고 싶지 않으므로,
`DFunLike` 자체를 그대로 쓰지는 않습니다.
대신 `SetLike` 클래스가 있습니다.
이 클래스는 어떤 타입을 `Set` 타입으로의 단사(injection)와 함께 다루고,
그에 대응하는 강제 형변환(coercion)과 `Membership` 인스턴스를 정의합니다.

```
@[ext]
structure Submonoid₁ (M : Type) [Monoid M] where
 /-- 부분 모노이드(submonoid)의 바탕집합(carrier). -/
 carrier : Set M
 /-- 부분 모노이드의 두 원소의 곱은 다시 그 부분 모노이드에 속한다. -/
 mul_mem {a b} : a ∈ carrier → b ∈ carrier → a * b ∈ carrier
 /-- 단위원(unit element)은 부분 모노이드에 속한다. -/
 one_mem : 1 ∈ carrier

/-- `M` 안의 부분 모노이드(submonoid)는 `M`의 집합(set)으로 볼 수 있다. -/
instance [Monoid M] : SetLike (Submonoid₁ M) M where
 coe := Submonoid₁.carrier
 coe_injective' _ _ := Submonoid₁.ext

```

위 `SetLike` 인스턴스 덕분에,
부분모노이드 `N`이 `1`을 포함한다는 사실을 `N.carrier`를 거치지 않고 자연스럽게 쓸 수 있습니다.
또 `N`을 `M` 안의 집합으로 조용히 간주한 뒤,
어떤 함수 아래의 직접상(direct image)도 취할 수 있습니다.

```
example [Monoid M] (N : Submonoid₁ M) : 1 ∈ N := N.one_mem

example [Monoid M] (N : Submonoid₁ M) (α : Type) (f : M → α) := f '' N

```

또 `Subtype`를 이용하는 타입으로의 강제 형변환도 있습니다.
따라서 부분모노이드 `N`이 주어지면,
`(x : N)`처럼 쓸 수 있고,
이를 다시 `M`의 원소로 강제 형변환할 수 있으며,
동시에 `x`가 `N`에 속한다는 사실도 얻습니다.

```
example [Monoid M] (N : Submonoid₁ M) (x : N) : (x : M) ∈ N := x.property

```

이 타입 강제 형변환을 이용하면,
부분모노이드 자체에 모노이드 구조를 주는 일도 할 수 있습니다.
앞서 본 `N`에 대응하는 타입에서 `M`으로의 강제 형변환과,
그 강제 형변환의 단사성을 말하는 `SetCoe.ext`를 사용합니다.
이 둘 모두 `SetLike` 인스턴스가 제공합니다.

```
instance SubMonoid₁Monoid [Monoid M] (N : Submonoid₁ M) : Monoid N where
 mul := fun x y ↦ ⟨x*y, N.mul_mem x.property y.property⟩
 mul_assoc := fun x y z ↦ SetCoe.ext (mul_assoc (x : M) y z)
 one := ⟨1, N.one_mem⟩
 one_mul := fun x ↦ SetCoe.ext (one_mul (x : M))
 mul_one := fun x ↦ SetCoe.ext (mul_one (x : M))

```

위 인스턴스에서 `M`으로의 강제 형변환과 `property` 필드를 직접 쓰는 대신,
다음처럼 구조 분해 바인더(destructuring binder)를 사용할 수도 있습니다.

```
example [Monoid M] (N : Submonoid₁ M) : Monoid N where
 mul := fun ⟨x, hx⟩ ⟨y, hy⟩ ↦ ⟨x*y, N.mul_mem hx hy⟩
 mul_assoc := fun ⟨x, _⟩ ⟨y, _⟩ ⟨z, _⟩ ↦ SetCoe.ext (mul_assoc x y z)
 one := ⟨1, N.one_mem⟩
 one_mul := fun ⟨x, _⟩ ↦ SetCoe.ext (one_mul x)
 mul_one := fun ⟨x, _⟩ ↦ SetCoe.ext (mul_one x)

```

부분모노이드에 대한 정리를 부분군, 부분환에도 적용하려면,
사상에서와 마찬가지로 클래스가 필요합니다.
이 클래스는 `SetLike` 인스턴스를 매개변수로 받기 때문에,
따로 carrier 필드를 두지 않아도 되고,
필드 안에서 바로 멤버십 표기(membership notation)를 쓸 수 있습니다.

```
class SubmonoidClass₁ (S : Type) (M : Type) [Monoid M] [SetLike S M] : Prop where
 mul_mem : ∀ (s : S) {a b : M}, a ∈ s → b ∈ s → a * b ∈ s
 one_mem : ∀ s : S, 1 ∈ s

instance [Monoid M] : SubmonoidClass₁ (Submonoid₁ M) M where
 mul_mem := Submonoid₁.mul_mem
 one_mem := Submonoid₁.one_mem

```

연습문제로 `Subgroup₁` 구조를 정의하고,
`SetLike` 인스턴스와 `SubmonoidClass₁` 인스턴스를 부여해 보세요.
또 `Subgroup₁`에 대응하는 subtype 위에 `Group` 인스턴스를 주고,
`SubgroupClass₁` 클래스도 정의해 보세요.

또 한 가지 매우 중요한 사실은,
Mathlib에서 주어진 대수적 객체의 부분 객체들은 항상 완비 격자(complete lattice)를 이룬다는 점입니다.
이 구조는 실제로 매우 자주 사용됩니다.
예를 들어 “부분모노이드의 교집합은 다시 부분모노이드”라는 정리를 찾고 싶을 수 있지만,
그것은 별도의 정리가 아니라 아래로부터의 합(infimum) 구성입니다.
두 부분모노이드의 경우를 해 봅시다.

```
instance [Monoid M] : Min (Submonoid₁ M) :=
 ⟨fun S₁ S₂ ↦
 { carrier := S₁ ∩ S₂
 one_mem := ⟨S₁.one_mem, S₂.one_mem⟩
 mul_mem := fun ⟨hx, hx'⟩ ⟨hy, hy'⟩ ↦ ⟨S₁.mul_mem hx hy, S₂.mul_mem hx' hy'⟩ }⟩

```

이를 통해 두 부분모노이드의 교집합을 부분모노이드로 얻을 수 있습니다.

```
example [Monoid M] (N P : Submonoid₁ M) : Submonoid₁ M := N ⊓ P

```

위 예제에서 교집합 기호 `∩` 대신 아래합 기호 `⊓`를 써야 한다는 점이 아쉽게 느껴질 수도 있습니다.
하지만 윗합(supremum)을 생각해 보면 오히려 이 표기가 자연스럽습니다.
두 부분모노이드의 합집합(union)은 일반적으로 부분모노이드가 아닙니다.
그럼에도 부분모노이드들은 격자, 더 정확히는 완비 격자를 이룹니다.
실제 `N ⊔ P`는 `N`과 `P`의 합집합이 생성하는 부분모노이드이고,
이를 `N ∪ P`라고 쓰면 오히려 혼란스럽습니다.
따라서 `N ⊓ P`라는 표기가 훨씬 일관적입니다.
이런 일관성은 여러 대수적 구조에 걸쳐 특히 중요합니다.
처음에는 두 벡터 부분공간 `E`, `F`의 합을 `E + F` 대신 `E ⊔ F`로 쓰는 것이 낯설 수 있습니다.
하지만 곧 익숙해질 것입니다.
그리고 나면 `E + F` 표기가 오히려,
`E ⊔ F`의 원소가 `E`의 원소와 `F`의 원소의 합으로 쓸 수 있다는 부수적 사실만 강조하고,
둘을 모두 포함하는 가장 작은 부분공간(smallest vector subspace)이라는 본질을 덜 드러낸다고 느끼게 될 것입니다.

이 장의 마지막 주제는 몫(quotient)입니다.
여기서도 Mathlib은 편리한 표기와 코드 재사용을 위해 공통 장치를 씁니다.
핵심은 `HasQuotient` 클래스이며,
이를 통해 `M ⧸ N` 같은 표기를 사용할 수 있습니다.
여기서 몫 기호 `⧸`는 일반 ASCII 나눗셈 기호가 아니라 별도의 유니코드 문자라는 점에 주의하세요.

예시로 가환 모노이드(commutative monoid)를 부분모노이드로 나눈 몫을 구성해 보겠습니다.
증명은 여러분에게 맡깁니다.
마지막 예제에서는 `Setoid.refl`을 쓸 수 있지만,
적절한 `Setoid` 구조를 자동으로 고르지 못할 수도 있습니다.
이 경우 `@` 문법으로 모든 인수를 명시해,
예를 들어 `@Setoid.refl M N.Setoid`처럼 쓰면 됩니다.

```
def Submonoid.Setoid [CommMonoid M] (N : Submonoid M) : Setoid M where
 r := fun x y ↦ ∃ w ∈ N, ∃ z ∈ N, x*w = y*z
 iseqv := {
 refl := fun x ↦ ⟨1, N.one_mem, 1, N.one_mem, rfl⟩
 symm := fun ⟨w, hw, z, hz, h⟩ ↦ ⟨z, hz, w, hw, h.symm⟩
 trans := by
 sorry
 }

instance [CommMonoid M] : HasQuotient M (Submonoid M) where
 quotient' := fun N ↦ Quotient N.Setoid

def QuotientMonoid.mk [CommMonoid M] (N : Submonoid M) : M → M ⧸ N := Quotient.mk N.Setoid

instance [CommMonoid M] (N : Submonoid M) : Monoid (M ⧸ N) where
 mul := Quotient.map₂ (· * ·) (by
 sorry
 )
 mul_assoc := by
 sorry
 one := QuotientMonoid.mk N 1
 one_mul := by
 sorry
 mul_one := by
 sorry

```
