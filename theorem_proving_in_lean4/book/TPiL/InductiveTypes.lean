import VersoManual
import TPiL.Examples

open Verso.Genre
open Verso.Genre.Manual hiding tactic
open TPiL

#doc (Manual) "귀납적 타입(Inductive Types)" =>
%%%
tag := "inductive-types"
%%%

```lean
variable {α : Sort u} {β : Sort v}
```

Lean의 형식적 기초(formal foundation)에는 기본 타입(type) `Prop`, `Type 0`, `Type 1`, `Type 2`, ...가 포함되며, 의존 함수 타입(dependent function types) `(x : α) → β`를 형성할 수 있다는 사실을 이미 보았습니다. 예제들에서는 `Bool`, `Nat`, `Int` 같은 추가 타입과 `List`, 곱 타입 `×` 같은 타입 생성자(type constructors)도 사용했습니다. 사실 Lean 라이브러리에서 우주(universe) 자체와 의존 화살표(dependent arrows)를 제외한 거의 모든 구체적 타입(concrete type)과 타입 생성자는, 귀납적 타입(inductive types)이라 불리는 일반적 구성 방식의 한 사례입니다. 놀랍게도 타입 우주, 의존 화살표 타입, 그리고 귀납적 타입만으로도 상당한 수학적 구조 전체를 세울 수 있으며, 나머지는 모두 거기에서 따라 나옵니다.

직관적으로 귀납적 타입은 지정된 생성자(constructor) 목록으로부터 만들어집니다. Lean에서 이를 지정하는 문법은 대략 다음과 같습니다.

```lean
variable {α β ω : Type}

inductive Foo where
  | constructor₁ : α → Foo
  | constructor₂ : β → Foo
  | constructorₙ : ω → Foo
```

```text
inductive Foo where
  | constructor₁ : ... → Foo
  | constructor₂ : ... → Foo
  ...
  | constructorₙ : ... → Foo
```

각 생성자는 `Foo`의 새 객체(object)를 만드는 한 가지 방법을 지정하며, 그 과정은 이미 만들어진 값을 사용할 수도 있습니다. 타입 `Foo`는 오직 이런 방식으로 구성된 객체들만으로 이루어집니다.

아래에서 보겠지만 생성자의 인자(arguments)에는 `Foo` 타입의 객체도 들어갈 수 있습니다. 다만 여기에는 특정한 양성성(positivity) 제약이 있는데, 이것은 `Foo`의 원소가 아래에서부터(bottom up) 구성되도록 보장합니다. 대략 말해 각 `...`는 `Foo`와 이미 정의된 타입들로 이루어진 화살표 타입(arrow type)일 수 있지만, 그 안에서 `Foo`는 나타난다면 의존 화살표 타입의 “도착점(target)”에만 나타나야 합니다.

이 장에서는 여러 귀납적 타입의 예를 살펴봅니다. 또한 상호 귀납 정의(mutually defined inductive types)와 이른바 귀납적 가족(inductive families) 같은, 위 도식을 조금 일반화한 형태도 함께 다룹니다.

논리 연결사(logical connectives)와 마찬가지로, 모든 귀납적 타입에는 도입 규칙(introduction rules)과 제거 규칙(elimination rules)이 함께 옵니다. 도입 규칙은 그 타입의 원소를 어떻게 구성하는지를, 제거 규칙은 그 원소를 다른 구성에 어떻게 “사용”하는지를 보여 줍니다. 이것이 논리 연결사와 닮아 있다는 점은 놀랍지 않습니다. 아래에서 보겠지만 논리 연결사들 역시 귀납적 타입 구성의 예이기 때문입니다. 귀납적 타입의 도입 규칙은 이미 본 적이 있습니다. 바로 타입 정의에 명시한 생성자들이 그것입니다. 제거 규칙은 그 타입에 대한 재귀(recursion) 원리를 제공하며, 그 특수한 경우로 귀납(induction) 원리도 포함합니다.

다음 장에서는 귀납적 타입 위에서 함수를 정의하고 귀납적 증명을 수행할 수 있게 해 주는 Lean의 함수 정의 패키지(function definition package)를 설명할 것입니다. 하지만 귀납적 타입이라는 개념이 워낙 근본적이기 때문에, 먼저 더 저수준(low-level)이고 직접적인 이해를 가지는 것이 중요합니다. 따라서 가장 기초적인 예에서 출발하여 점점 더 정교하고 복잡한 예들로 나아가겠습니다.

# 열거형 타입(Enumerated Types)
%%%
tag := "enumerated-types"
%%%

가장 단순한 종류의 귀납적 타입은 원소들의 유한한 열거 목록(enumerated list)을 가지는 타입입니다.

```lean
inductive Weekday where
  | sunday : Weekday
  | monday : Weekday
  | tuesday : Weekday
  | wednesday : Weekday
  | thursday : Weekday
  | friday : Weekday
  | saturday : Weekday
```

`inductive` 명령은 새로운 타입 `Weekday`를 만듭니다. 생성자들은 모두 `Weekday`이름공간(namespace) 안에 놓입니다.

```lean
inductive Weekday where
 | sunday : Weekday
 | monday : Weekday
 | tuesday : Weekday
 | wednesday : Weekday
 | thursday : Weekday
 | friday : Weekday
 | saturday : Weekday

#check Weekday.sunday
#check Weekday.monday

open Weekday

#check sunday
#check monday
```

`Weekday` 귀납적 타입을 선언할 때는 `: Weekday`를 생략할 수도 있습니다.

```lean
inductive Weekday where
  | sunday
  | monday
  | tuesday
  | wednesday
  | thursday
  | friday
  | saturday
```

```lean
inductive Weekday where
  | sunday
  | monday
  | tuesday
  | wednesday
  | thursday
  | friday
  | saturday
```

`sunday`, `monday`, ..., `saturday`는 `Weekday`의 서로 다른 원소들이며, 그 외에 다른 구별 가능한 성질은 없다고 생각하면 됩니다. 제거 원리(elimination principle) `Weekday.rec`는 타입 `Weekday`와 그 생성자들과 함께 정의됩니다. 이것은 재귀자(recursor)라고도 부르며, 바로 이것이 이 타입을 “귀납적”이게 만듭니다. 즉 각 생성자에 대응하는 값을 지정함으로써 `Weekday` 위의 함수를 정의할 수 있게 해 줍니다. 귀납적 타입은 생성자들에 의해 완전히(exhaustively) 생성되며, 그 생성자들이 만드는 것 이상의 원소는 없다는 것이 직관입니다.

```lean
Weekday.rec.{u} {motive : Weekday → Sort u}
  (sunday : motive Weekday.sunday)
  (monday : motive Weekday.monday)
  (tuesday : motive Weekday.tuesday)
  (wednesday : motive Weekday.wednesday)
  (thursday : motive Weekday.thursday)
  (friday : motive Weekday.friday)
  (saturday : motive Weekday.saturday)
  (t : Weekday) :
  motive t
```

이제 `match` 식(expression)을 사용하여 `Weekday`에서 자연수(natural numbers)로 가는 함수를 정의해 보겠습니다.

```lean
inductive Weekday where
 | sunday : Weekday
 | monday : Weekday
 | tuesday : Weekday
 | wednesday : Weekday
 | thursday : Weekday
 | friday : Weekday
 | saturday : Weekday

open Weekday

def numberOfDay (d : Weekday) : Nat :=
  match d with
  | sunday    => 1
  | monday    => 2
  | tuesday   => 3
  | wednesday => 4
  | thursday  => 5
  | friday    => 6
  | saturday  => 7

#eval numberOfDay Weekday.sunday  -- 1
#eval numberOfDay Weekday.monday  -- 2
#eval numberOfDay Weekday.tuesday -- 3
```

Lean의 논리(logic) 안에서 `match` 식은 귀납적 타입을 선언할 때 생성된 재귀자 `Weekday.rec`를 사용하여 컴파일됩니다. 이것은 결과 항(term)이 타입 이론(type theory) 안에서 올바르게 정의되도록 보장합니다. 반면 컴파일된 코드(compiled code)에서는 다른 함수형 프로그래밍 언어에서와 비슷한 방식으로 `match`가 컴파일됩니다.

```lean
inductive Weekday where
 | sunday : Weekday
 | monday : Weekday
 | tuesday : Weekday
 | wednesday : Weekday
 | thursday : Weekday
 | friday : Weekday
 | saturday : Weekday

open Weekday

def numberOfDay (d : Weekday) : Nat :=
  match d with
  | sunday    => 1
  | monday    => 2
  | tuesday   => 3
  | wednesday => 4
  | thursday  => 5
  | friday    => 6
  | saturday  => 7

set_option pp.all true
#print numberOfDay
#print numberOfDay.match_1
#print Weekday.casesOn
#check @Weekday.rec
```

귀납적 자료형(inductive datatype)을 선언할 때 `deriving Repr`를 사용하면, Lean에게 `Weekday` 객체를 텍스트(text)로 바꾸는 함수를 생성하라고 지시할 수 있습니다. 이 함수는 `#eval` 명령이 `Weekday` 객체를 화면에 표시(display)할 때 사용됩니다. 적절한 `Repr` 인스턴스가 없으면 `#eval`은 그 자리에서 하나를 유도(derive)하려고 시도합니다.

```lean
inductive Weekday where
  | sunday
  | monday
  | tuesday
  | wednesday
  | thursday
  | friday
  | saturday
deriving Repr

open Weekday

#eval tuesday -- Weekday.tuesday
```

어떤 구조(structure)와 관련된 정의(definition)와 정리(theorem)를 같은 이름의 이름공간에 모아 두는 것은 자주 유용합니다. 예를 들어 `numberOfDay` 함수를 `Weekday`이름공간 안에 둘 수 있습니다. 그러면 그 이름공간을 열었을 때 더 짧은 이름을 사용할 수 있습니다.

또한 `Weekday`에서 `Weekday`로 가는 함수도 정의할 수 있습니다.

```lean
inductive Weekday where
 | sunday : Weekday
 | monday : Weekday
 | tuesday : Weekday
 | wednesday : Weekday
 | thursday : Weekday
 | friday : Weekday
 | saturday : Weekday
 deriving Repr

namespace Weekday

def next (d : Weekday) : Weekday :=
  match d with
  | sunday    => monday
  | monday    => tuesday
  | tuesday   => wednesday
  | wednesday => thursday
  | thursday  => friday
  | friday    => saturday
  | saturday  => sunday

def previous (d : Weekday) : Weekday :=
  match d with
  | sunday    => saturday
  | monday    => sunday
  | tuesday   => monday
  | wednesday => tuesday
  | thursday  => wednesday
  | friday    => thursday
  | saturday  => friday

#eval next (next tuesday)      -- Weekday.thursday
#eval next (previous tuesday)  -- Weekday.tuesday

example : next (previous tuesday) = tuesday :=
  rfl

end Weekday
```

이제 임의의 `Weekday` `d`에 대해 `next (previous d) = d`라는 일반 정리를 어떻게 증명할 수 있을까요? `match`를 사용하여 각 생성자별 경우(case)에 대한 증명을 제시하면 됩니다.

```lean
inductive Weekday where
 | sunday : Weekday
 | monday : Weekday
 | tuesday : Weekday
 | wednesday : Weekday
 | thursday : Weekday
 | friday : Weekday
 | saturday : Weekday
 deriving Repr

namespace Weekday

def next (d : Weekday) : Weekday :=
 match d with
 | sunday    => monday
 | monday    => tuesday
 | tuesday   => wednesday
 | wednesday => thursday
 | thursday  => friday
 | friday    => saturday
 | saturday  => sunday

def previous (d : Weekday) : Weekday :=
 match d with
 | sunday    => saturday
 | monday    => sunday
 | tuesday   => monday
 | wednesday => tuesday
 | thursday  => wednesday
 | friday    => thursday
 | saturday  => friday

theorem next_previous (d : Weekday) : next (previous d) = d :=
  match d with
  | sunday    => rfl
  | monday    => rfl
  | tuesday   => rfl
  | wednesday => rfl
  | thursday  => rfl
  | friday    => rfl
  | saturday  => rfl
```

전술(tactic) 증명을 사용하면 더 간결하게 쓸 수 있습니다.

```lean
inductive Weekday where
 | sunday : Weekday
 | monday : Weekday
 | tuesday : Weekday
 | wednesday : Weekday
 | thursday : Weekday
 | friday : Weekday
 | saturday : Weekday
 deriving Repr

namespace Weekday

def next (d : Weekday) : Weekday :=
 match d with
 | sunday    => monday
 | monday    => tuesday
 | tuesday   => wednesday
 | wednesday => thursday
 | thursday  => friday
 | friday    => saturday
 | saturday  => sunday

def previous (d : Weekday) : Weekday :=
 match d with
 | sunday    => saturday
 | monday    => sunday
 | tuesday   => monday
 | wednesday => tuesday
 | thursday  => wednesday
 | friday    => thursday
 | saturday  => friday

theorem next_previous (d : Weekday) : next (previous d) = d := by
  cases d <;> rfl
```

아래의 [귀납적 타입을 위한 전술(Tactics for Inductive Types)] 절에서는 귀납적 타입을 활용하도록 설계된 추가 전술들을 소개합니다.

명제-타입 대응(propositions-as-types correspondence) 아래에서는 `match`를 사용해 함수를 정의할 뿐 아니라 정리도 증명할 수 있다는 점에 주목하세요. 다시 말해 경우 나눔에 의한 증명(proof by cases)은, “정의되는 것”이 데이터 조각(piece of data)이 아니라 증명(proof)이라는 점만 다를 뿐, 경우 나눔에 의한 정의(definition by cases)의 한 형태입니다.

Lean 라이브러리의 `Bool` 타입 역시 열거형 타입의 한 예입니다.

```lean
namespace Hidden

inductive Bool where
  | false : Bool
  | true  : Bool

end Hidden
```

(이 예제들을 실행할 때는 `Hidden`이라는 이름공간 안에 두었습니다. 그래야 `Bool` 같은 이름이 표준 라이브러리의 `Bool`과 충돌(conflict)하지 않습니다. 이런 타입들은 시스템 시작 시 자동으로 불러오는 Lean의 `prelude`에 들어 있기 때문입니다.)

연습으로, 이러한 타입들에 대한 도입 규칙과 제거 규칙이 정확히 어떤 역할을 하는지 생각해 보세요. 더 나아가 `Bool` 타입 위에 불리언 연산(boolean operations) `and`, `or`, `not`를 정의하고, 흔히 쓰이는 항등식(identity)을 검증해 보기를 권합니다. 이항 연산(binary operation) `and`는 다음처럼 `match`를 사용해 정의할 수 있습니다.

```lean
namespace Hidden

def and (a b : Bool) : Bool :=
  match a with
  | true  => b
  | false => false

end Hidden
```

마찬가지로 대부분의 항등식은 적절한 `match`를 도입한 뒤 `rfl`을 사용하여 증명할 수 있습니다.

# 인자를 받는 생성자(Constructors with Arguments)
%%%
tag := "constructors-with-arguments"
%%%

```lean
variable (α : Type u) (β : Type v) (a : α) (b : β)
```

열거형 타입은 생성자가 아무 인자도 받지 않는 아주 특별한 경우입니다. 일반적으로 “구성(construction)”은 어떤 데이터에 의존할 수 있고, 그 데이터는 구성된 결과 안에 표현됩니다. 라이브러리의 곱 타입(product type)과 합 타입(sum type)의 정의를 보겠습니다.

```lean
namespace Hidden

inductive Prod (α : Type u) (β : Type v)
  | mk : α → β → Prod α β

inductive Sum (α : Type u) (β : Type v) where
  | inl : α → Sum α β
  | inr : β → Sum α β

end Hidden
```

이 예들에서 무슨 일이 일어나는지 생각해 봅시다. 곱 타입은 하나의 생성자 `Prod.mk`를 가지며, 이 생성자는 두 개의 인자를 받습니다. `Prod α β` 위의 함수를 정의하려면 입력이 `Prod.mk a b` 꼴이라고 가정하고, `a`와 `b`를 사용해 출력을 지정해야 합니다. 이를 통해 `Prod`의 두 사영(projection)을 정의할 수 있습니다. 표준 라이브러리에서는 `Prod α β`를 `α × β`로, `Prod.mk a b`를 `(a, b)`로 표기(notation)한다는 점을 기억하세요.

```lean
namespace Hidden

inductive Prod (α : Type u) (β : Type v)
  | mk : α → β → Prod α β

def fst {α : Type u} {β : Type v} (p : Prod α β) : α :=
  match p with
  | Prod.mk a b => a

def snd {α : Type u} {β : Type v} (p : Prod α β) : β :=
  match p with
  | Prod.mk a b => b

end Hidden
```

함수 `fst`는 쌍(pair) `p`를 받습니다. `match`는 `p`를 `Prod.mk a b` 꼴의 쌍으로 해석합니다. 또한 [의존형 이론(Dependent Type Theory)] 장에서 보았듯, 이 정의들을 가능한 한 일반적으로 만들기 위해 타입 `α`, `β`가 어느 우주(universe)에 속하든 허용합니다.

```lean
universe u_2 u_3 u_1
variable (b : Bool) {α : Type u} {t1 t2 : α}
```

다음은 `match` 대신 재귀자 `Prod.casesOn`을 사용하는 또 다른 예입니다.

```lean
def prod_example (p : Bool × Nat) : Nat :=
  Prod.casesOn (motive := fun _ => Nat) p
    (fun b n => cond b (2 * n) (2 * n + 1))

#eval prod_example (true, 3)
#eval prod_example (false, 3)
```

인자 `motive`는 우리가 구성하려는 객체의 타입을 지정하는 데 쓰입니다. 이 타입은 쌍에 의존할 수도 있기 때문에 함수(function)입니다. `cond` 함수는 불리언 조건식(boolean conditional)입니다. 즉 `cond b t1 t2`는 `b`가 참이면 `t1`을, 그렇지 않으면 `t2`를 돌려줍니다. 함수 `prod_example`은 불리언 `b`와 숫자 `n`으로 이루어진 쌍을 받아, `b`가 참인지 거짓인지에 따라 `2 * n` 또는 `2 * n + 1`을 반환합니다.

```lean
open Sum
variable {α : Type u} {β : Type v} (a : α) (b : β)
```

이에 비해 합 타입(sum type)은 `inl`과 `inr` 두 생성자를 가집니다. 각각은 하나의 명시적 인자(explicit argument)를 받습니다. `Sum α β` 위의 함수를 정의하려면 두 경우를 처리해야 합니다. 입력이 `inl a` 꼴이면 `a`를 이용해 출력을 지정해야 하고, 입력이 `inr b` 꼴이면 `b`를 이용해 출력을 지정해야 합니다.

```lean
def sum_example (s : Sum Nat Nat) : Nat :=
  Sum.casesOn (motive := fun _ => Nat) s
    (fun n => 2 * n)
    (fun n => 2 * n + 1)

#eval sum_example (Sum.inl 3)
#eval sum_example (Sum.inr 3)
```

```lean
open Sum
variable (n : Nat)
```

이 예는 앞의 예와 비슷하지만, 이번에는 `sum_example`의 입력이 암묵적으로 `inl n` 또는 `inr n` 꼴 중 하나입니다. 첫 번째 경우 함수는 `2 * n`을, 두 번째 경우에는 `2 * n + 1`을 반환합니다.

```lean
variable {α β : Type} {a : α} {b : β}
open Sum
```

곱 타입이 `α β : Type`라는 매개변수(parameters)에 의존한다는 점에 주목하세요. 이 매개변수들은 `Prod` 자체의 인자일 뿐 아니라 생성자들의 인자이기도 합니다. Lean은 이러한 인자들이 생성자의 뒷부분 인자나 반환 타입(return type)으로부터 추론 가능하면, 그것들을 암시적(implicit)으로 만듭니다.

[자연수 정의하기(Defining the Natural Numbers)] 절에서는 귀납적 타입의 생성자가 그 타입 자신으로부터 인자를 받을 때 어떤 일이 일어나는지 보겠습니다. 이 절의 예들을 특징짓는 점은, 각 생성자가 오직 이미 정의된 타입들에만 의존한다는 것입니다.

여러 생성자를 가진 타입은 선택적(disjunctive)입니다. `Sum α β`의 원소는 `inl a` 꼴이거나 `inr b` 꼴입니다. 반면 여러 인자를 받는 생성자는 결합적(conjunctive) 정보를 도입합니다. `Prod.mk a b`라는 `Prod α β`의 원소로부터 우리는 `a`와 `b`를 모두 꺼낼 수 있습니다. 일반적인 귀납적 타입은, 임의 개수의 생성자와 각 생성자의 임의 개수 인자를 허용함으로써 이 두 특징을 모두 가질 수 있습니다.

함수 정의(function definitions)와 마찬가지로, Lean의 귀납 정의 문법은 생성자 인자들에 이름(named arguments)을 붙여 콜론 앞에 둘 수 있게 해 줍니다.

```lean
namespace Hidden

inductive Prod (α : Type u) (β : Type v) where
  | mk (fst : α) (snd : β) : Prod α β

inductive Sum (α : Type u) (β : Type v) where
  | inl (a : α) : Sum α β
  | inr (b : β) : Sum α β

end Hidden
```

이 정의들의 결과는 이 절 앞부분에서 보인 정의들과 본질적으로 같습니다.

`Prod`처럼 생성자가 하나뿐인 타입은 순수하게 결합적(conjunctive)입니다. 생성자는 단지 인자 목록을 하나의 데이터 조각으로 묶을 뿐이며, 이는 사실상 튜플(tuple)과 같습니다. 단, 뒤따르는 인자의 타입이 앞선 인자의 타입에 의존할 수 있다는 점이 다릅니다. 이런 타입은 “레코드(record)” 또는 “구조체(structure)”로도 생각할 수 있습니다. Lean에서는 `structure` 키워드를 사용하여 이런 귀납적 타입과 그 사영들(projections)을 한 번에 정의할 수 있습니다.

```lean
namespace Hidden

structure Prod (α : Type u) (β : Type v) where
  mk ::
  fst : α
  snd : β

end Hidden
```

이 예는 귀납적 타입 `Prod`, 생성자 `mk`, 표준 제거자(eliminators) `rec`, `recOn`, 그리고 앞에서 정의했던 사영 `fst`, `snd`를 한꺼번에 도입합니다.

생성자의 이름을 직접 지정하지 않으면 Lean은 기본값(default)으로 `mk`를 사용합니다. 예를 들어 다음은 색(color)을 RGB 값의 세 쌍으로 저장하는 레코드를 정의합니다.

```lean
structure Color where
  red : Nat
  green : Nat
  blue : Nat
deriving Repr

def yellow := Color.mk 255 255 0

#eval Color.red yellow
```

`yellow`의 정의는 보인 세 값을 가진 레코드를 만들고, 사영 `Color.red`는 빨강 성분(red component)을 돌려줍니다.

`structure` 명령은 대수 구조(algebraic structures)를 정의할 때 특히 유용하며, Lean은 이를 다루기 위한 풍부한 기반구조(infrastructure)를 제공합니다. 예를 들어 다음은 반군(semigroup)의 정의입니다.

```lean
structure Semigroup where
  carrier : Type u
  mul : carrier → carrier → carrier
  mul_assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
```

이에 대해서는 [구조체와 레코드(Structures and Records)] 장에서 더 많은 예를 보겠습니다.

이미 의존 곱 타입(dependent product type) `Sigma`도 논의한 바 있습니다.

```lean
namespace Hidden

inductive Sigma {α : Type u} (β : α → Type v) where
  | mk : (a : α) → β a → Sigma β

end Hidden
```

라이브러리에 들어 있는 귀납적 타입의 또 다른 두 예는 다음과 같습니다.

```lean
namespace Hidden

inductive Option (α : Type u) where
  | none : Option α
  | some : α → Option α

inductive Inhabited (α : Type u) where
  | mk : α → Inhabited α

end Hidden
```

```lean
variable {α : Type u} {β : Type v} {γ : Type u'} (b : β) (f : α → Option β) (a : α)
```

의존형 이론(dependent type theory)의 의미론(semantics)에는 부분 함수(partial function)에 대한 내장 개념이 없습니다. 함수 타입 `α → β`나 의존 함수 타입 `(a : α) → β`의 원소는 모든 입력에서 값을 가진다고 가정됩니다. `Option` 타입은 부분 함수를 표현하는 한 가지 방법을 제공합니다. `Option β`의 원소는 `none`이거나, 어떤 값 `b : β`에 대한 `some b` 꼴입니다. 따라서 `α → Option β` 타입의 원소 `f`는 `α`에서 `β`로 가는 부분 함수로 볼 수 있습니다. 각 `a : α`에 대해 `f a`는 `none`을 반환하여 “정의되지 않음(undefined)”을 나타내거나, 아니면 `some b`를 반환합니다.

`Inhabited α`의 원소는 단지 `α`에 원소가 하나 있다는 사실의 증인(witness)입니다. 뒤에서 `Inhabited`가 Lean의 타입 클래스(type class) 예라는 것을 보게 될 것입니다. Lean은 적절한 바탕 타입(base types)이 점유형(inhabited)이라고 선언하도록 지시받을 수 있으며, 그에 근거하여 다른 구성된 타입들도 점유형임을 자동으로 추론할 수 있습니다.

연습으로, `α`에서 `β`로, `β`에서 `γ`로 가는 부분 함수들의 합성(composition) 개념을 발전시키고 그것이 기대한 대로 작동함을 보여 보기를 권합니다. 또한 `Bool`과 `Nat`이 점유형임을 보이고, 두 점유형 타입의 곱이 점유형이며, 점유형 타입으로 가는 함수들의 타입도 점유형임을 보여 보기를 권합니다.

# 귀납적으로 정의된 명제(Inductively Defined Propositions)
%%%
tag := "inductively-defined-propositions"
%%%

귀납적으로 정의된 타입은 어떤 타입 우주(type universe)에도 살 수 있으며, 가장 아래 우주(bottom-most one)인 `Prop`도 예외가 아닙니다. 사실 논리 연결사들은 정확히 이런 식으로 정의됩니다.

```lean
namespace Hidden

inductive False : Prop

inductive True : Prop where
  | intro : True

inductive And (a b : Prop) : Prop where
  | intro : a → b → And a b

inductive Or (a b : Prop) : Prop where
  | inl : a → Or a b
  | inr : b → Or a b

end Hidden
```

```lean
variable (p : Prop) (hp : p) (α : Type u) (β : Type v)
```

이들이 앞서 보았던 도입 규칙과 제거 규칙을 어떻게 낳는지 생각해 보세요. 귀납적 타입의 제거자(eliminator)가 어디로 제거될 수 있는지, 즉 재귀자(recursor)의 목표가 어떤 종류의 타입이 될 수 있는지를 지배하는 규칙도 있습니다. 대략 말해 `Prop`에 사는 귀납적 타입의 특징은, 다른 `Prop` 타입들로만 제거할 수 있다는 점입니다. 이는 `p : Prop`이고 `hp : p`일 때, `hp`는 데이터(data)를 담지 않는다는 이해와 잘 맞습니다. 다만 이 규칙에는 작은 예외가 있는데, 아래의 [귀납적 가족(Inductive Families)] 절에서 설명하겠습니다.

존재 한정자(existential quantifier)도 귀납적으로 정의됩니다.

```lean
namespace Hidden

inductive Exists {α : Sort u} (p : α → Prop) : Prop where
  | intro (w : α) (h : p w) : Exists p

end Hidden
```

표기 `∃ x : α, p`는 `Exists (fun x : α => p)`의 구문적 설탕(syntactic sugar)이라는 점을 기억하세요.

`False`, `True`, `And`, `Or`의 정의는 각각 `Empty`, `Unit`, `Prod`, `Sum`의 정의와 정확히 평행합니다. 차이는 전자는 `Prop`의 원소를 만들고, 후자는 어떤 `u`에 대한 `Type u`의 원소를 만든다는 점입니다. 비슷한 방식으로 `∃ x : α, p`는 `Σ x : α, β`의 `Prop`-값 판이라고 볼 수 있습니다.

```lean
variable (α : Type u) (β : Type v) (p : Prop)
```

이 시점에서 또 하나의 귀납적 타입 ` {x : α // p}`를 언급하는 것이 좋겠습니다. 이것은 `∃ x : α, p`와 `Σ x : α, β`의 중간쯤 되는, 일종의 혼합형(hybrid)입니다.

```lean
namespace Hidden

inductive Subtype {α : Type u} (p : α → Prop) where
  | mk : (x : α) → p x → Subtype p

end Hidden
```

```lean
variable {α : Type u} {p : α → Prop}
```

사실 Lean에서는 `Subtype`를 `structure` 명령으로 정의합니다.

```lean
namespace Hidden

structure Subtype {α : Sort u} (p : α → Prop) where
  val : α
  property : p val

end Hidden
```

표기 `{x : α // p x}`는 `Subtype (fun x : α => p x)`의 구문적 설탕입니다. 이 표기는 집합론(set theory)의 부분집합 표기법(subset notation)을 본뜬 것입니다. 즉 `{x : α // p x}`는 속성 `p`를 만족하는 `α`의 원소들의 모음을 나타낸다는 직관을 담고 있습니다.

# 자연수 정의하기(Defining the Natural Numbers)
%%%
tag := "defining-the-natural-numbers"
%%%

지금까지 본 귀납적으로 정의된 타입들은 비교적 “평평(flat)”했습니다. 생성자는 데이터를 감싸서(wrap) 타입 안에 넣고, 대응하는 재귀자는 그 데이터를 꺼내어(unpack) 처리했습니다. 그런데 생성자가 바로 지금 정의 중인 타입의 원소에 작용하기 시작하면 상황이 훨씬 더 흥미로워집니다. 전형적인 예가 자연수 타입 `Nat`입니다.

```lean
namespace Hidden

inductive Nat where
  | zero : Nat
  | succ : Nat → Nat

end Hidden
```

```lean
open Nat
variable {motive : Nat → Sort u} {f : (n : Nat) → motive n} {n : Nat}
```

생성자는 두 개입니다. 먼저 `zero : Nat`가 있습니다. 이것은 인자를 받지 않으므로 바로 얻을 수 있습니다. 반면 생성자 `succ`는 오직 이미 구성된 `Nat`에만 적용할 수 있습니다. 이를 `zero`에 적용하면 `succ zero : Nat`를 얻고, 다시 적용하면 `succ (succ zero) : Nat`를 얻는 식입니다. 직관적으로 `Nat`는 이러한 생성자를 가진 타입들 가운데 “가장 작은(smallest)” 타입입니다. 즉 `zero`에서 시작해 `succ`를 반복 적용함으로써 완전히(exhaustively) 그리고 자유롭게(freely) 생성됩니다.

앞서와 마찬가지로, `Nat`의 재귀자는 `Nat`에서 임의의 영역(domain)으로 가는 의존 함수(dependent function) `f`를 정의하도록 설계되어 있습니다. 즉 어떤 `motive : Nat → Sort u`에 대해 `(n : Nat) → motive n`의 원소 `f`를 정의합니다. 이 재귀자는 두 경우를 처리해야 합니다. 입력이 `zero`인 경우와, 어떤 `n : Nat`에 대한 `succ n` 꼴인 경우입니다. 첫 번째 경우에는 앞과 같이 적절한 타입의 목표값(target value)을 바로 지정합니다. 하지만 두 번째 경우에는 재귀자가 `n`에서의 `f` 값이 이미 계산되어 있다고 가정할 수 있습니다. 따라서 재귀자의 다음 인자는 `n`과 `f n`을 이용하여 `f (succ n)` 값을 지정합니다. 재귀자의 타입을 확인하면 다음과 같습니다.

```lean
Nat.rec.{u} :
  {motive : Nat → Sort u} →
  (zero : motive Nat.zero) →
  (succ : (n : Nat) → motive n → motive (Nat.succ n)) →
  (t : Nat) → motive t
```

암시적 인자 `motive`는 정의하려는 함수의 공역(codomain)입니다. 타입 이론(type theory)에서는 이것을 제거/재귀의 동기(motive)라고 흔히 부르는데, 우리가 어떤 종류의 객체를 구성하고 싶은지 서술하기 때문입니다. 그 다음 두 인자는 위에서 설명한 대로 영(zero) 경우와 후속자(successor) 경우를 어떻게 계산할지 지정합니다. 이들은 부차 전제(minor premises)라고도 불립니다. 마지막의 `t : Nat`는 함수의 입력이며, 대전제(major premise)라고도 합니다.

`Nat.recOn`은 `Nat.rec`와 유사하지만, 대전제가 부차 전제들보다 앞에 옵니다.

```lean
Nat.recOn.{u} :
  {motive : Nat → Sort u} →
  (t : Nat) →
  (zero : motive Nat.zero) →
  (succ : ((n : Nat) → motive n → motive (Nat.succ n))) →
  motive t
```

```lean
def add (m n : Nat) : Nat :=
  match n with
  | Nat.zero   => m
  | Nat.succ n => Nat.succ (add m n)
variable {n m : Nat}
open Nat
```

예를 들어 자연수의 덧셈 함수 `add m n`을 생각해 봅시다. `m`을 고정하면 `n`에 대한 재귀로 덧셈을 정의할 수 있습니다. 기저 사례(base case)에서는 `add m zero`를 `m`으로 둡니다. 후속자 단계(successor step)에서는 `add m n` 값이 이미 정해졌다고 가정하고, `add m (succ n)`을 `succ (add m n)`으로 정의합니다.

```lean
namespace Hidden

inductive Nat where
  | zero : Nat
  | succ : Nat → Nat
deriving Repr

def add (m n : Nat) : Nat :=
  match n with
  | Nat.zero   => m
  | Nat.succ n => Nat.succ (add m n)

open Nat

#eval add (succ (succ zero)) (succ zero)

end Hidden
```

이런 정의는 `Nat` 같은 이름공간 안에 두는 것이 유용합니다. 그러면 그 이름공간에서 익숙한 표기를 정의할 수도 있습니다. 이제 덧셈의 두 정의 방정식(defining equations)은 정의적으로(definitionally) 성립합니다.

```lean
namespace Hidden

inductive Nat where
 | zero : Nat
 | succ : Nat → Nat
deriving Repr

namespace Nat

def add (m n : Nat) : Nat :=
  match n with
  | Nat.zero   => m
  | Nat.succ n => Nat.succ (add m n)

instance : Add Nat where
  add := add

theorem add_zero (m : Nat) : m + zero = m := rfl
theorem add_succ (m n : Nat) : m + succ n = succ (m + n) := rfl

end Nat

end Hidden
```

`instance` 명령이 어떻게 작동하는지는 [타입 클래스(Type Classes)] 장에서 설명하겠습니다. 아래 예들에서는 Lean 내장 자연수를 사용하겠습니다.

```lean
variable {n : Nat} {motive : Nat → Sort u} {ih : motive n}
```

하지만 `0 + n = n` 같은 사실을 증명하려면 귀납법(induction)이 필요합니다. 앞에서 보았듯 귀납 원리(induction principle)는 공역 `motive n`이 `Prop`의 원소일 때 재귀 원리(recursion principle)의 특수한 경우입니다. 이것은 익숙한 귀납적 증명의 패턴을 나타냅니다. `∀ n, motive n`을 증명하려면 먼저 `motive 0`을 증명하고, 그다음 임의의 `n`에 대해 귀납 가정(induction hypothesis) `ih : motive n`을 가정한 뒤 `motive (n + 1)`을 증명하면 됩니다.

```lean
namespace Hidden

open Nat

theorem zero_add (n : Nat) : 0 + n = n :=
  Nat.recOn (motive := fun x => 0 + x = x)
   n
   (show 0 + 0 = 0 from rfl)
   (fun (n : Nat) (ih : 0 + n = n) =>
    show 0 + (n + 1) = n + 1 from
    calc 0 + (n + 1)
      _ = (0 + n) + 1 := rfl
      _ = n + 1       := by rw [ih])

end Hidden
```

다시 말해, 증명의 맥락(context)에서 `Nat.recOn`을 사용하면 그것은 사실상 귀납 원리로 작동합니다. 이런 종류의 증명에서는 `rw`와 `simp` 전술이 매우 효과적인 경우가 많습니다. 이 경우에는 둘 다 다음과 같이 증명을 줄여 줍니다.

```lean
namespace Hidden

open Nat

theorem zero_add (n : Nat) : 0 + n = n :=
  Nat.recOn (motive := fun x => 0 + x = x) n
    rfl
    (fun n ih => by simp [ih])

end Hidden
```

```lean
variable (m n k : Nat)
```

또 다른 예로 덧셈의 결합법칙(associativity) `∀ m n k, m + n + k = m + (n + k)`을 증명해 봅시다. (`+` 표기는 왼쪽 결합(left associative)이므로 `m + n + k`는 실제로 `(m + n) + k`입니다.) 가장 어려운 부분은 어느 변수에 대해 귀납할지를 고르는 일입니다. 덧셈이 두 번째 인자에 대한 재귀로 정의되었으므로 `k`가 좋은 후보입니다. 실제로 그렇게 정하면 증명은 거의 저절로 써집니다.

```lean
namespace Hidden

open Nat
theorem add_assoc (m n k : Nat) : m + n + k = m + (n + k) :=
  Nat.recOn (motive := fun k => m + n + k = m + (n + k)) k
    (show m + n + 0 = m + (n + 0) from rfl)
    (fun k (ih : m + n + k = m + (n + k)) =>
      show m + n + (k + 1) = m + (n + (k + 1)) from
      calc m + n + (k + 1)
        _ = (m + n + k) + 1   := rfl
        _ = (m + (n + k)) + 1 := by rw [ih]
        _ = m + ((n + k) + 1) := rfl
        _ = m + (n + (k + 1)) := rfl)

end Hidden
```

이 증명 역시 다음처럼 더 줄일 수 있습니다.

```lean
open Nat

theorem add_assoc (m n k : Nat) : m + n + k = m + (n + k) :=
  Nat.recOn (motive := fun k => m + n + k = m + (n + k)) k
    rfl
    (fun k ih => by simp [add_succ (m + n) k, ih]; rfl)
```

이제 덧셈의 교환법칙(commutativity)을 증명한다고 해 봅시다. 두 번째 인자에 대한 귀납을 택하면 다음과 같이 시작할 수 있습니다.

```lean
open Nat

theorem add_comm (m n : Nat) : m + n = n + m :=
  Nat.recOn (motive := fun x => m + x = x + m) n
   (show m + 0 = 0 + m by rw [Nat.zero_add, Nat.add_zero])
   (fun (n : Nat) (ih : m + n = n + m) =>
    show m + succ n = succ n + m from
    calc m + succ n
      _ = succ (m + n) := rfl
      _ = succ (n + m) := by rw [ih]
      _ = succ n + m   := sorry)
```

이 지점에서 `succ (n + m) = succ n + m`이라는 추가 보조 사실(supporting fact)이 필요하다는 것을 알 수 있습니다. 이것은 `m`에 대한 귀납으로 증명할 수 있습니다.

```lean
open Nat

theorem succ_add (n m : Nat) : succ n + m = succ (n + m) :=
  Nat.recOn (motive := fun x => succ n + x = succ (n + x)) m
    (show succ n + 0 = succ (n + 0) from rfl)
    (fun (m : Nat) (ih : succ n + m = succ (n + m)) =>
     show succ n + succ m = succ (n + succ m) from
     calc succ n + succ m
       _ = succ (succ n + m)   := rfl
       _ = succ (succ (n + m)) := by rw [ih]
       _ = succ (n + succ m)   := rfl)
```

그런 다음 앞선 증명의 `sorry`를 `succ_add`로 대체할 수 있습니다. 이 증명들도 다시 더 압축할 수 있습니다.

```lean
namespace Hidden

inductive Nat where
 | zero : Nat
 | succ : Nat → Nat
deriving Repr

def add (m n : Nat) : Nat :=
  match n with
  | Nat.zero   => m
  | Nat.succ n => Nat.succ (add m n)

instance : Add Nat where
  add := add

namespace Nat

theorem add_zero (m : Nat) : m + zero = m := rfl

theorem add_succ (m n : Nat) : m + succ n = succ (m + n) := rfl

theorem zero_add (n : Nat) : zero + n = n :=
  Nat.recOn (motive := fun x => zero + x = x) n
    rfl
    (fun n ih => by simpa [add_zero, add_succ])

end Nat

open Nat

theorem succ_add (n m : Nat) : succ n + m = succ (n + m) :=
  Nat.recOn (motive := fun x => succ n + x = succ (n + x)) m
    rfl
    (fun m ih => by simpa [add_succ (succ n)])

theorem add_comm (m n : Nat) : m + n = n + m :=
  Nat.recOn (motive := fun x => m + x = x + m) n
    (by simp [add_zero, zero_add])
    (fun m ih => by simp_all [succ_add, add_succ])

end Hidden
```

# 다른 재귀적 자료형(Other Recursive Data Types)
%%%
tag := "other-recursive-data-types"
%%%

귀납적으로 정의된 타입의 몇 가지 예를 더 살펴봅시다. 임의의 타입 `α`에 대해, `α`의 원소들의 리스트(list) 타입 `List α`는 라이브러리에서 다음처럼 정의됩니다.

```lean
namespace Hidden

inductive List (α : Type u) where
  | nil  : List α
  | cons (h : α) (t : List α) : List α

namespace List

def append (as bs : List α) : List α :=
  match as with
  | nil       => bs
  | cons a as => cons a (append as bs)

theorem nil_append (as : List α) : append nil as = as :=
  rfl

theorem cons_append (a : α) (as bs : List α) :
    append (cons a as) bs = cons a (append as bs) :=
  rfl

end List

end Hidden
```

타입 `α`의 원소들로 된 리스트는 빈 리스트 `nil`이거나, 원소 `h : α` 하나 뒤에 리스트 `t : List α`가 이어진 형태입니다. 첫 원소 `h`는 흔히 리스트의 머리(head)라고 하고, 나머지 `t`는 꼬리(tail)라고 부릅니다.

연습으로 다음을 증명해 보세요.

```lean
namespace Hidden

inductive List (α : Type u) where
| nil  : List α
| cons : α → List α → List α

namespace List

def append (as bs : List α) : List α :=
 match as with
 | nil       => bs
 | cons a as => cons a (append as bs)

theorem nil_append (as : List α) : append nil as = as :=
 rfl

theorem cons_append (a : α) (as bs : List α)
                    : append (cons a as) bs = cons a (append as bs) :=
 rfl

theorem append_nil (as : List α) :
    append as nil = as :=
  sorry

theorem append_assoc (as bs cs : List α) :
    append (append as bs) cs = append as (append bs cs) :=
  sorry

end List
end Hidden
```

```lean
universe u
def length : {α : Type u} → List α → Nat := List.length
def append : {α : Type u} → List α → List α → List α := List.append
variable (as bs : List α)
```

또 리스트의 길이를 돌려주는 함수 `length : {α : Type u} → List α → Nat`를 직접 정의해 보고, 그것이 기대한 대로 작동함을 증명해 보세요. 예를 들어 `length (append as bs) = length as + length bs` 같은 성질입니다.

또 다른 예로 이진 나무(binary trees)의 타입을 정의할 수 있습니다.

```lean
inductive BinaryTree where
  | leaf : BinaryTree
  | node : BinaryTree → BinaryTree → BinaryTree
```

사실 가산 분기(countably branching) 나무의 타입도 정의할 수 있습니다.

```lean
inductive CBTree where
  | leaf : CBTree
  | sup : (Nat → CBTree) → CBTree

namespace CBTree

def succ (t : CBTree) : CBTree :=
  sup (fun _ => t)

def toCBTree : Nat → CBTree
  | 0 => leaf
  | n+1 => succ (toCBTree n)

def omega : CBTree :=
  sup toCBTree

end CBTree
```

# 귀납적 타입을 위한 전술(Tactics for Inductive Types)
%%%
tag := "tactics-for-inductive-types"
%%%

귀납적 타입이 Lean에서 차지하는 근본적 중요성을 생각하면, 이를 효과적으로 다루도록 설계된 전술들이 여럿 있다는 사실은 놀랍지 않습니다. 여기에서는 그중 일부를 설명합니다.

```lean
variable {x : InductiveType}
```

`cases` 전술은 귀납적으로 정의된 타입의 원소에 작용하며, 이름 그대로 가능한 생성자 각각에 따라 그 원소를 분해(decompose)합니다. 가장 기본적인 형태에서는 국소 문맥(local context)에 있는 원소 `x`에 적용됩니다. 그러면 목표(goal)는 `x`가 각 생성 형태(construction)로 대체된 경우들로 나뉩니다.

```lean
example (p : Nat → Prop)
    (hz : p 0) (hs : ∀ n, p (Nat.succ n)) :
    ∀ n, p n := by
  intro n
  cases n
  . exact hz
  . apply hs
```

첫 번째 분기(branch)에서 증명 상태(proof state)는 다음과 같습니다.

```text
case zero
p : Nat → Prop
hz : p 0
hs : ∀ (n : Nat), p n.succ
⊢ p 0
```

두 번째 분기에서는 다음과 같습니다.

```text
case succ
p : Nat → Prop
hz : p 0
hs : ∀ (n : Nat), p n.succ
n✝ : Nat
⊢ p (n✝ + 1)
```

여기에는 몇 가지 편의 기능도 있습니다. 먼저 `cases`는 `with` 절을 사용해 각 경우의 변수 이름을 직접 선택하게 해 줍니다. 다음 예에서는 `succ`의 인자 이름을 `m`으로 정하여 두 번째 경우가 `succ m`을 가리키도록 했습니다. 더 중요한 점은, `cases` 전술이 목표 변수(target variable)에 의존하는 국소 문맥의 항목들을 감지한다는 것입니다. 그런 항목들을 되돌린(revert) 뒤 분할(split)을 수행하고 다시 도입(reintroduce)합니다. 아래 예에서 가정 `h : n ≠ 0`는 첫 번째 분기에서는 `h : 0 ≠ 0`이 되고, 두 번째 분기에서는 `h : m + 1 ≠ 0`이 됩니다.

```lean
open Nat

example (n : Nat) (h : n ≠ 0) : succ (pred n) = n := by
  cases n with
  | zero =>
    apply absurd rfl h
  | succ m =>
    rfl
```

`cases`는 명제를 증명하는 데뿐 아니라 데이터를 생산(produce data)하는 데도 쓸 수 있습니다.

```lean
def f (n : Nat) : Nat := by
  cases n; exact 3; exact 7

example : f 0 = 3 := rfl
example : f 5 = 7 := rfl
```

여기서도 마찬가지로 `cases`는 의존성을 되돌렸다가 분할하고, 다시 문맥에 도입합니다.

```lean
def Tuple (α : Type) (n : Nat) :=
  { as : List α // as.length = n }

def f {n : Nat} (t : Tuple α n) : Nat := by
  cases n; exact 3; exact 7

def myTuple : Tuple Nat 3 :=
  ⟨[0, 1, 2], rfl⟩

example : f myTuple = 7 :=
  rfl
```

다음은 인자를 가진 여러 생성자의 예입니다.

```lean
inductive Foo where
  | bar1 : Nat → Nat → Foo
  | bar2 : Nat → Nat → Nat → Foo

def silly (x : Foo) : Nat := by
  cases x with
  | bar1 a b => exact b
  | bar2 c d e => exact e
```

각 생성자에 대한 대안(alternative)은 생성자가 선언된 순서대로 해결할 필요가 없습니다.

```lean
inductive Foo where
  | bar1 : Nat → Nat → Foo
  | bar2 : Nat → Nat → Nat → Foo

def silly (x : Foo) : Nat := by
  cases x with
  | bar2 c d e => exact e
  | bar1 a b => exact b
```

`with` 구문은 구조화된 증명(structured proofs)을 쓰는 데 편리합니다. Lean은 이를 보완하는 `case` 전술도 제공합니다. 이 전술은 특정 목표(goal)에 초점을 맞추고 변수 이름을 부여하게 해 줍니다.

```lean
inductive Foo where
  | bar1 : Nat → Nat → Foo
  | bar2 : Nat → Nat → Nat → Foo

def silly (x : Foo) : Nat := by
  cases x
  case bar1 a b => exact b
  case bar2 c d e => exact e
```

`case` 전술은 꽤 영리해서, 생성자를 적절한 목표와 자동으로 맞춥니다. 예를 들어 위 목표들을 거꾸로 채워 넣을 수도 있습니다.

```lean
inductive Foo where
  | bar1 : Nat → Nat → Foo
  | bar2 : Nat → Nat → Nat → Foo

def silly (x : Foo) : Nat := by
  cases x
  case bar2 c d e => exact e
  case bar1 a b => exact b
```

`cases`는 임의의 식(expression)에도 사용할 수 있습니다. 그 식이 목표 안에 등장한다면, `cases` 전술은 그 식을 일반화(generalize)하고, 그 결과 생긴 전칭 변수(universally quantified variable)를 도입한 뒤, 그 변수에 대해 경우 나눔을 수행합니다.

```lean
open Nat

example (p : Nat → Prop) (hz : p 0) (hs : ∀ n, p (succ n)) (m k : Nat)
        : p (m + 3 * k) := by
  cases m + 3 * k
  exact hz
  apply hs
```

이것은 “`m + 3 * k`가 0인지, 아니면 어떤 수의 후속자인지에 따라 경우를 나누라”고 말하는 것과 같습니다. 기능적으로는 다음과 동등합니다.

```lean
open Nat

example (p : Nat → Prop) (hz : p 0) (hs : ∀ n, p (succ n)) (m k : Nat)
        : p (m + 3 * k) := by
  generalize m + 3 * k = n
  cases n
  exact hz
  apply hs
```

`generalize`에 의해 식 `m + 3 * k` 자체는 지워집니다. 중요한 것은 그것이 `0` 꼴인지 `n✝ + 1` 꼴인지뿐입니다. 이런 형태의 `cases`는 방정식 안에 그 식을 언급하는 가설(hypothesis)을 자동으로 되돌리지 않습니다. 그런 항이 어떤 가설에 나타나고, 그 가설도 함께 일반화하고 싶다면 직접 `revert`해야 합니다.

만약 경우를 나누려는 식이 목표에 나타나지 않으면, `cases` 전술은 `have`를 사용해 그 식의 타입(type)을 문맥에 추가합니다. 예를 들면 다음과 같습니다.

```lean
example (p : Prop) (m n : Nat)
        (h₁ : m < n → p) (h₂ : m ≥ n → p) : p := by
  cases Nat.lt_or_ge m n
  case inl hlt => exact h₁ hlt
  case inr hge => exact h₂ hge
```

정리 `Nat.lt_or_ge m n`은 `m < n ∨ m ≥ n`을 말합니다. 따라서 위 증명은 이 두 경우로 나누는 것으로 생각하는 것이 자연스럽습니다. 첫 번째 분기에서는 가설 `hlt : m < n`을, 두 번째 분기에서는 `hge : m ≥ n`을 얻게 됩니다. 이 증명은 기능적으로 다음과 같습니다.

```lean
example (p : Prop) (m n : Nat)
        (h₁ : m < n → p) (h₂ : m ≥ n → p) : p := by
  have h : m < n ∨ m ≥ n := Nat.lt_or_ge m n
  cases h
  case inl hlt => exact h₁ hlt
  case inr hge => exact h₂ hge
```

첫 두 줄 뒤에는 `h : m < n ∨ m ≥ n`이라는 가설이 생기고, 우리는 단지 그것에 대해 경우를 나눌 뿐입니다.

또 다른 예로, 자연수에서 동등성의 결정 가능성(decidability of equality)을 이용해 `m = n`과 `m ≠ n`의 두 경우로 나눌 수 있습니다.

```lean
#check Nat.sub_self

example (m n : Nat) : m - n = 0 ∨ m ≠ n := by
  cases Decidable.em (m = n) with
  | inl heq => rw [heq]; apply Or.inl; exact Nat.sub_self n
  | inr hne => apply Or.inr; exact hne
```

`Classical`을 열면 모든 명제에 대해 배중률(law of the excluded middle)을 사용할 수 있다는 점을 기억하세요. 하지만 타입클래스 추론(type class inference)을 사용하면 Lean은 실제로 관련 결정 절차(decision procedure)를 찾아낼 수 있습니다. 즉 이런 경우 나눔을 계산 가능한 함수(computable function) 안에서도 사용할 수 있습니다.

`cases` 전술이 경우에 따른 증명(proof by cases)을 수행하는 데 쓰이듯이, `induction` 전술은 귀납 증명(proof by induction)을 수행하는 데 사용됩니다. 문법은 `cases`와 비슷하지만, 인자는 반드시 국소 문맥의 항(term)이어야 합니다. 예를 들어 다음과 같습니다.

```lean
namespace Hidden

theorem zero_add (n : Nat) : 0 + n = n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Nat.add_succ, ih]

end Hidden
```

`cases`와 마찬가지로, `with` 대신 `case` 전술을 사용할 수도 있습니다.

```lean
namespace Hidden

theorem zero_add (n : Nat) : 0 + n = n := by
  induction n
  case zero => rfl
  case succ n ih => rw [Nat.add_succ, ih]

end Hidden
```

다음은 추가 예들입니다. 원문에는 이 지점에 TODO 주석이 남아 있지만, 코드 예시는 그대로 유효합니다.

```lean
namespace Hidden

inductive Nat where
  | zero
  | succ : Nat → Nat

def Nat.toNat : Nat → _root_.Nat
  | .zero => .zero
  | .succ n => .succ n.toNat

def Nat.ofNat : _root_.Nat → Nat
  | .zero => .zero
  | .succ n => .succ (.ofNat n)

def add (m n : Nat) : Nat :=
  match n with
  | Nat.zero   => m
  | Nat.succ n => Nat.succ (add m n)

instance : Add Nat where
  add := add

instance : OfNat Nat n where
  ofNat := .ofNat n

@[simp]
theorem zero_zero : (.zero : Nat) = 0 := rfl
theorem add_zero (n : Nat) : n + 0 = n := rfl
theorem add_succ (n k : Nat) : n + k.succ = (n + k).succ := rfl

open Nat

theorem zero_add (n : Nat) : 0 + n = n := by
  induction n <;> simp [*, add_zero, add_succ]

theorem succ_add (m n : Nat) : succ m + n = succ (m + n) := by
  induction n <;> simp [*, add_zero, add_succ]

theorem add_comm (m n : Nat) : m + n = n + m := by
  induction n <;> simp [*, add_zero, add_succ, succ_add, zero_add]

theorem add_assoc (m n k : Nat) : m + n + k = m + (n + k) := by
  induction k <;> simp [*, add_zero, add_succ]

end Hidden
```

`induction` 전술은 여러 목표(targets), 즉 여러 대전제(major premises)를 갖는 사용자 정의 귀납 원리(user-defined induction principles)도 지원합니다. 다음 예에서는 `Nat.mod.inductionOn`을 사용합니다. 이 정리의 형식은 다음과 같습니다.

```lean
Nat.mod.inductionOn
  {motive : Nat → Nat → Sort u}
  (x y  : Nat)
  (ind  : ∀ x y, 0 < y ∧ y ≤ x → motive (x - y) y → motive x y)
  (base : ∀ x y, ¬(0 < y ∧ y ≤ x) → motive x y) :
  motive x y
```

```lean
example (x : Nat) {y : Nat} (h : y > 0) : x % y < y := by
  induction x, y using Nat.mod.inductionOn with
  | ind x y h₁ ih =>
    rw [Nat.mod_eq_sub_mod h₁.2]
    exact ih h
  | base x y h₁ =>
    have : ¬ 0 < y ∨ ¬ y ≤ x := Iff.mp (Decidable.not_and_iff_or_not ..) h₁
    match this with
    | Or.inl h₁ => exact absurd h h₁
    | Or.inr h₁ =>
      have hgt : y > x := Nat.gt_of_not_le h₁
      rw [← Nat.mod_eq_of_lt hgt] at hgt
      assumption
```

전술 안에서도 `match` 표기를 사용할 수 있습니다.

```lean
example : p ∨ q → q ∨ p := by
  intro h
  match h with
  | Or.inl _  => apply Or.inr; assumption
  | Or.inr h2 => apply Or.inl; exact h2
```

편의를 위해, 패턴 매칭(pattern matching)은 `intro`, `funext` 같은 전술에도 통합되어 있습니다.

```lean
example : s ∧ q ∧ r → p ∧ r → q ∧ p := by
  intro ⟨_, ⟨hq, _⟩⟩ ⟨hp, _⟩
  exact ⟨hq, hp⟩

example :
    (fun (x : Nat × Nat) (y : Nat × Nat) => x.1 + y.2)
    =
    (fun (x : Nat × Nat) (z : Nat × Nat) => z.2 + x.1) := by
  funext (a, b) (c, d)
  show a + d = d + a
  rw [Nat.add_comm]
```

이 절을 마무리하며 귀납적 타입을 다루기 위해 특별히 설계된 마지막 전술 하나를 소개하겠습니다. 바로 `injection` 전술입니다. 귀납적 타입의 원소들은 자유롭게(freely) 생성되도록 설계되어 있기 때문에, 생성자들은 단사적(injective)이고 서로소(disjoint)한 치역(range)을 가집니다. `injection` 전술은 이 사실을 활용합니다.

```lean
open Nat

example (m n k : Nat) (h : succ (succ m) = succ (succ n))
        : n + k = m + k := by
  injection h with h'
  injection h' with h''
  rw [h'']
```

첫 번째 `injection`은 문맥에 `h' : m.succ = n.succ`를 추가하고, 두 번째는 `h'' : m = n`을 추가합니다.

`injection` 전술은 또한 서로 다른 생성자들이 서로 같다고 놓임으로써 생기는 모순(contradiction)도 감지하여 목표를 닫습니다.

```lean
open Nat

example (m n : Nat) (h : succ m = 0) : n = n + 7 := by
  injection h

example (m n : Nat) (h : succ m = 0) : n = n + 7 := by
  contradiction

example (h : 7 = 4) : False := by
  contradiction
```

두 번째 예가 보여 주듯이 `contradiction` 전술도 이런 형태의 모순을 감지합니다.

# 귀납적 가족(Inductive Families)
%%%
tag := "inductive-families"
%%%

이제 Lean이 허용하는 귀납 정의(inductive definitions)의 범위를 거의 다 설명했습니다. 지금까지는 재귀적 생성자(recursive constructors)를 얼마든지 가질 수 있는 귀납적 타입을 도입할 수 있다는 것을 보았습니다. 사실 하나의 귀납 정의는, 지금부터 설명할 방식으로, 색인(index)이 붙은 귀납적 타입의 가족(family)을 한꺼번에 도입할 수 있습니다.

귀납적 가족이란 다음과 같은 형태의 동시 귀납(simultaneous induction)으로 정의되는 색인된 타입 가족(indexed family of types)입니다.

```text
inductive foo : ... → Sort u where
  | constructor₁ : ... → foo ...
  | constructor₂ : ... → foo ...
  ...
  | constructorₙ : ... → foo ...
```

```lean
universe u
```

보통의 귀납 정의가 어떤 `Sort u`의 원소를 구성하는 것과 달리, 더 일반적인 버전은 `... → Sort u`라는 함수를 구성합니다. 여기서 `...`는 인자 타입들의 열(sequence)이며, 이를 색인(indices)이라고도 합니다. 그리고 각 생성자는 이 가족의 어떤 구성원(member)의 원소를 만듭니다. 한 예로 `α`의 원소들로 이루어진 길이 `n`의 벡터(vector) 타입 `Vect α n`의 정의를 들 수 있습니다.

```lean
inductive Vect (α : Type u) : Nat → Type u where
  | nil  : Vect α 0
  | cons : α → {n : Nat} → Vect α n → Vect α (n + 1)
```

`cons` 생성자는 `Vect α n`의 원소를 받아 `Vect α (n + 1)`의 원소를 돌려준다는 점에 주목하세요. 즉 이 가족의 한 구성원 원소를 사용해 다른 구성원 원소를 만듭니다.

더 특이한 예로는 Lean의 동등성 타입(equality type) 정의가 있습니다.

```lean
namespace Hidden

inductive Eq {α : Sort u} (a : α) : α → Prop where
  | refl : Eq a a

end Hidden
```

```lean
variable (α : Sort u) (a : α) (x : α)
```

고정된 `α : Sort u`와 `a : α`에 대해 이 정의는 `x : α`로 색인된 타입 가족 `Eq a x`를 구성합니다. 그러나 생성자는 오직 하나, `refl`뿐이며, 그것은 `Eq a a`의 원소입니다. 직관적으로 `Eq a x`의 증명을 구성하는 유일한 방법은, `x`가 `a`일 때 반사성(reflexivity)을 사용하는 것입니다. 즉 `Eq a x`라는 타입 가족에서 점유된(inhabited) 타입은 `Eq a a`뿐입니다. Lean이 생성하는 제거 원리는 다음과 같습니다.

```lean
set_option pp.proofs true

universe u v

#check (@Eq.rec : {α : Sort u} → {a : α} →
                  {motive : (x : α) → a = x → Sort v} →
                  motive a rfl →
                  {b : α} → (h : a = b) → motive b h)
```

동등성의 기본 공리(basic axioms)가 모두 생성자 `refl`과 제거자 `Eq.rec`만으로부터 따라 나온다는 것은 놀라운 사실입니다. 다만 동등성의 정의는 다소 비전형적(atypical)이므로, 이에 대해서는 [공리적 세부사항(Axiomatic Details)] 절에서 더 논의하겠습니다.

재귀자 `Eq.rec`는 치환(substitution)을 정의하는 데에도 사용됩니다.

```lean
namespace Hidden

theorem subst {α : Type u} {a b : α} {p : α → Prop}
    (h₁ : Eq a b) (h₂ : p a) : p b :=
  Eq.rec (motive := fun x _ => p x) h₂ h₁

end Hidden
```

`match`를 사용해 `subst`를 정의할 수도 있습니다.

```lean
namespace Hidden

theorem subst {α : Type u} {a b : α} {p : α → Prop}
    (h₁ : Eq a b) (h₂ : p a) : p b :=
  match h₁ with
  | rfl => h₂

end Hidden
```

실제로 Lean은 `match` 식을 `Eq.casesOn`, `Eq.ndrec` 같은 생성 보조자(helper)들을 이용한 정의로 컴파일합니다. 그리고 이 보조자들 자체는 다시 `Eq.rec`를 이용해 정의됩니다.

```lean
namespace Hidden

theorem subst {α : Type u} {a b : α} {p : α → Prop}
    (h₁ : a = b) (h₂ : p a) : p b :=
  match h₁ with
  | rfl => h₂

set_option pp.all true
#print subst
#print subst.match_1_1
#print Eq.casesOn
#print Eq.ndrec

end Hidden
```

재귀자나 `match`를 `h₁ : a = b`와 함께 사용할 때, 우리는 `a`와 `b`가 같다고 가정할 수 있습니다. 그러면 `p b`와 `p a`도 같은 것으로 볼 수 있습니다.

`Eq`가 대칭적(symmetric)이고 추이적(transitive)이라는 사실을 증명하는 것은 어렵지 않습니다. 다음 예에서는 `symm`을 증명하고, `trans`와 `congr`(합동성, congruence)는 연습문제로 남겨 둡니다.

```lean
namespace Hidden

variable {α β : Type u} {a b c : α}

theorem symm (h : Eq a b) : Eq b a :=
  match h with
  | rfl => rfl

theorem trans (h₁ : Eq a b) (h₂ : Eq b c) : Eq a c :=
  sorry

theorem congr (f : α → β) (h : Eq a b) : Eq (f a) (f b) :=
  sorry

end Hidden
```

타입 이론(type theory) 문헌에는 귀납 정의를 더 일반화한 원리들, 예를 들어 귀납-재귀(induction-recursion)와 귀납-귀납(induction-induction)이 있습니다. Lean은 이런 원리들을 지원하지 않습니다.

# 공리적 세부사항(Axiomatic Details)
%%%
tag := "axiomatic-details"
%%%

지금까지는 예를 통해 귀납적 타입과 그 문법을 설명했습니다. 이 절은 공리적 기초(axiomatic foundations)에 관심 있는 독자를 위해 추가 정보를 제공합니다.

귀납적 타입의 생성자는 매개변수(parameters)와 색인(indices)를 받는다는 것을 이미 보았습니다. 직관적으로 매개변수는 귀납적 구성 전체에서 고정된 채로 남는 인자들이고, 색인은 동시에 구성되는 타입 가족을 매개화(parameterize)하는 인자들입니다. 각 생성자는 타입을 가져야 하는데, 그 인자 타입들은 이전에 정의된 타입들, 매개변수와 색인의 타입들, 그리고 현재 정의 중인 귀납적 가족으로부터 구성됩니다. 이때 마지막 것이 나타난다면 반드시 엄격 양성(strictly positive)으로만 나타나야 합니다. 이는 귀납적 타입이 정의 중인 생성자의 어떤 인자 안에 나타날 때, 그 인자가 의존 화살표 타입이며, 그 안에서 귀납적 타입은 오직 결과 타입(resulting type)으로만 등장해야 하고, 색인들은 상수(constants)와 앞선 인자들로 주어져야 한다는 뜻입니다.

귀납적 타입은 어떤 `Sort u`에 살기 때문에, 그 `u`가 정확히 어떤 우주 수준(universe level)로 구체화(instantiated)될 수 있는지 묻는 것은 자연스럽습니다. 귀납적 타입 가족 `C`의 정의에 있는 각 생성자 `c`는 다음 꼴입니다.

```text
c : (a : α) → (b : β[a]) → C a p[a,b]
```

여기서 `a`는 데이터 타입 매개변수들의 열이고, `b`는 생성자 인자들의 열이며, `p[a, b]`는 색인들입니다. 이 색인들은 귀납적 가족의 어느 구성원에 해당 구성이 들어가는지를 결정합니다. (물론 이 설명은 다소 단순화된 것으로, 실제로는 의존성이 맞기만 하면 생성자 인자들은 어떤 순서로도 나타날 수 있습니다.) `C`의 우주 수준에 대한 제약은, 귀납적 타입이 `Prop`(즉 `Sort 0`)에 착지(land)하도록 지정되었는지 여부에 따라 두 경우로 나뉩니다.

먼저 귀납적 타입이 `Prop`에 착지하도록 지정되지 않은 경우를 봅시다. 그러면 우주 수준 `u`는 다음 조건을 만족해야 합니다.

> 위와 같은 각 생성자 `c`와, `β[a]` 열에 들어 있는 각 `βk[a]`에 대해, 만약 `βk[a] : Sort v`라면 `u ≥ v`여야 한다.

즉 우주 수준 `u`는 생성자의 인자를 나타내는 각 타입의 우주 수준 이상이어야 합니다.

반대로 귀납적 타입이 `Prop`에 착지하도록 지정된 경우에는, 생성자 인자들의 우주 수준에 제약이 없습니다. 하지만 이 우주 수준들은 제거 규칙(elimination rule)에 영향을 줍니다. 일반적으로 `Prop`에 있는 귀납적 타입의 경우, 제거 규칙의 motive도 `Prop` 안에 있어야 합니다.

다만 이 마지막 규칙에는 예외가 있습니다. 생성자가 하나뿐이고 각 생성자 인자가 `Prop` 안에 있거나 색인(index)인 경우에는, 귀납적으로 정의된 `Prop`로부터 임의의 `Sort`로 제거할 수 있습니다. 직관적으로는 이 경우 제거가, 그 타입이 점유되어 있다는 사실만으로 이미 주어진 정보 이상을 사용하지 않기 때문입니다. 이 특수한 경우를 단원소 제거(singleton elimination)라고 합니다.

우리는 이미 귀납적으로 정의된 동등성 타입의 제거자 `Eq.rec`를 적용할 때 단원소 제거가 작동하는 모습을 보았습니다. `h : Eq a b`를 이용하면 `h₂ : p a`를 `p b`로 캐스팅(cast)할 수 있습니다. `p a`와 `p b`가 임의의 타입이더라도 마찬가지입니다. 왜냐하면 이 캐스트는 새로운 데이터를 만들지 않고, 이미 가진 데이터를 다시 해석(reinterpret)하기만 하기 때문입니다. 단원소 제거는 이질적 동등성(heterogeneous equality)과 잘기초 재귀(well-founded recursion)에서도 사용되며, 이는 [귀납과 재귀(Induction and Recursion)] 장에서 다룹니다.

# 상호 및 중첩 귀납 타입(Mutual and Nested Inductive Types)
%%%
tag := "mutual-and-nested-inductive-types"
%%%

이제 자주 유용한 두 가지 귀납 타입 일반화를 살펴보겠습니다. Lean은 이를 위에서 설명한 더 원시적인 종류의 귀납 타입으로 “컴파일”하여 지원합니다. 다시 말해 Lean은 먼저 더 일반적인 정의를 파싱한 뒤, 그것에 기반한 보조 귀납 타입(auxiliary inductive types)을 정의하고, 그 보조 타입들을 이용해 우리가 실제로 원하는 타입을 정의합니다. 다음 장에서 설명할 방정식 컴파일러(equation compiler)가 있어야 이러한 타입을 효과적으로 사용할 수 있습니다. 그래도 여기서 선언 형태를 설명하는 것은 의미가 있습니다. 왜냐하면 그것들이 보통의 귀납 정의를 약간 변형한 것에 불과하기 때문입니다.

먼저 Lean은 상호 정의된(mutually defined) 귀납 타입을 지원합니다. 아이디어는 둘 이상의 귀납 타입을 동시에 정의하면서, 각각이 서로를 참조하게 하는 것입니다.

```lean
mutual
  inductive Even : Nat → Prop where
    | even_zero : Even 0
    | even_succ : (n : Nat) → Odd n → Even (n + 1)

  inductive Odd : Nat → Prop where
    | odd_succ : (n : Nat) → Even n → Odd (n + 1)
end
```

이 예에서는 두 타입이 동시에 정의됩니다. 자연수 `n`은 `0`이거나 어떤 홀수(odd)보다 1 큰 경우 `Even`이고, 어떤 짝수(even)보다 1 큰 경우 `Odd`입니다. 아래 연습문제에서는 이 정의의 세부를 직접 풀어 쓰도록 묻습니다.

상호 귀납 정의는 유한 트리(finite tree)의 표기를 정의하는 데도 사용할 수 있습니다. 여기서 각 노드(node)는 `α`의 원소로 라벨(label)됩니다.

```lean
mutual
    inductive Tree (α : Type u) where
      | node : α → TreeList α → Tree α

    inductive TreeList (α : Type u) where
      | nil  : TreeList α
      | cons : Tree α → TreeList α → TreeList α
end
```

이 정의에 따르면 `Tree α`의 원소는 `α`의 원소 하나와, 비어 있을 수도 있는 서브트리(subtrees) 목록을 주어 구성할 수 있습니다. 이 서브트리 목록은 `TreeList α` 타입으로 표현되며, 빈 리스트 `nil`이거나 하나의 트리와 또 다른 `TreeList α`의 `cons`입니다.

그러나 이 정의는 다루기 불편합니다. 서브트리 목록이 `TreeList α`가 아니라 `List (Tree α)` 타입으로 주어지면 훨씬 좋을 것입니다. 특히 Lean 라이브러리에는 리스트에 대한 함수와 정리가 많이 들어 있기 때문입니다. 물론 `TreeList α`가 `List (Tree α)`와 동형(isomorphic)이라는 것은 보일 수 있지만, 이 동형을 따라 결과를 앞뒤로 옮기는 일은 번거롭습니다.

사실 Lean은 우리가 정말 원하는 귀납 타입을 직접 정의할 수 있게 해 줍니다.

```lean
inductive Tree (α : Type u) where
  | mk : α → List (Tree α) → Tree α
```

이것을 중첩 귀납 타입(nested inductive type)이라고 합니다. 이 정의는 바로 앞 절에서 준 귀납 타입의 엄격한 명세를 벗어납니다. 왜냐하면 `Tree`가 생성자 `mk`의 인자들 사이에서 엄격 양성(strictly positively)으로 나타나는 것이 아니라, `List` 타입 생성자 안에 중첩되어(nested) 나타나기 때문입니다. 그러면 Lean은 커널(kernel) 안에서 `TreeList α`와 `List (Tree α)` 사이의 동형을 자동으로 구성하고, 그 동형을 통해 `Tree`의 생성자들을 정의합니다.

# 연습문제(Exercises)
%%%
tag := none
%%%

```lean
open Nat
variable {n m : Nat}
def length : List α → Nat
  | [] => 0
  | _ :: xs => length xs + 1
def reverse : List α → List α := go []
where
  go (acc : List α) : List α → List α
    | [] => acc
    | x :: xs => go (x :: acc) xs
variable {xs ys : List α}

inductive Term where
  | const (n : Nat)
  | var (n : Nat)
  | plus (s t : Term)
  | times (s t : Term)
open Term
variable {s t : Term}
```

1. 자연수에 대한 다른 연산들, 예를 들어 곱셈(multiplication), 전임자 함수(predecessor function, `pred 0 = 0`), 절단 뺄셈(truncated subtraction, `m`이 `n`보다 크거나 같으면 `n - m = 0`), 거듭제곱(exponentiation) 등을 정의해 보세요. 그런 다음 이미 증명한 정리들을 바탕으로, 이 연산들의 기본 성질도 증명해 보세요.

   이런 것들 가운데 많은 것이 이미 Lean의 코어 라이브러리에 정의되어 있으므로, 이름 충돌(name clash)을 피하기 위해 `Hidden` 같은 이름공간 안에서 작업하는 것이 좋습니다.

2. 리스트에 대한 연산들, 예를 들어 `length` 함수나 `reverse` 함수를 정의해 보세요. 그리고 다음과 같은 성질들을 증명해 보세요.

   a. `length (xs ++ ys) = length xs + length ys`

   b. `length (reverse xs) = length xs`

   c. `reverse (reverse xs) = xs`

3. 다음 생성자들로 이루어진 항(term)의 귀납적 자료형을 정의해 보세요.

   - `const n`: 자연수 `n`을 나타내는 상수
   - `var n`: 번호가 `n`인 변수
   - `plus s t`: `s`와 `t`의 합
   - `times s t`: `s`와 `t`의 곱

   그리고 변수들에 값을 할당하는 assignment에 대해, 이런 항을 재귀적으로 평가(evaluate)하는 함수를 정의해 보세요.

4. 마찬가지로 명제 논리식(propositional formulas)의 타입을 정의하고, 그 위의 여러 함수들을 정의해 보세요. 예를 들어 평가 함수(evaluation function), 논리식의 복잡도(complexity)를 측정하는 함수들, 그리고 주어진 변수(variable)를 다른 논리식으로 치환(substitute)하는 함수 등이 있습니다.
