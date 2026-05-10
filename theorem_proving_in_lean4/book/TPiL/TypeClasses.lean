import VersoManual
import TPiL.Examples

open Verso.Genre
open Verso.Genre.Manual hiding tactic
open TPiL

#doc (Manual) "타입 클래스(Type Classes)" =>
%%%
tag := "type-classes"
%%%

타입 클래스(type classes)는 함수형 프로그래밍 언어(functional programming languages)에서 임시적 다형성(ad-hoc polymorphism)을 원칙 있게 지원하기 위한 장치로 도입되었습니다. 먼저, 다형적인 연산(예를 들어 덧셈)을 구현하는 일은 사실 어렵지 않다는 점을 관찰할 수 있습니다. 함수가 타입별(type-specific) 덧셈 구현을 인자(argument)로 받아, 나머지 인자들에 그 구현을 적용하기만 하면 되기 때문입니다. 예를 들어, Lean에서 덧셈 구현을 담는 구조체(structure)를 다음과 같이 선언할 수 있습니다.

```lean
namespace Ex

structure Add (α : Type) where
  add : α → α → α

#check @Add.add -- @Add.add : {α : Type} → Add α → α → α → α

end Ex
```

위 Lean 코드에서 필드(field) `add`의 타입은
`Add.add : {α : Type} → Add α → α → α → α`입니다. 여기서 타입 `α`를 둘러싼 중괄호(curly braces)는 이것이 암시적 인자(implicit argument)임을 뜻합니다. 이 구조를 이용하면 `double`을 다음과 같이 구현할 수 있습니다.

```lean
namespace Ex

structure Add (α : Type) where
  add : α → α → α

def double (s : Add α) (x : α) : α :=
  s.add x x

#eval double { add := Nat.add } 10 -- 20
#eval double { add := Nat.mul } 10 -- 100
#eval double { add := Int.add } 10 -- 20

end Ex
```

즉 자연수 `n`을 두 배로 만드는 일은 `double { add := Nat.add } n`처럼 쓸 수 있습니다. 그러나 사용자가 이런 구현을 매번 손으로 전달해야 한다면 매우 번거롭습니다. 실제로 이렇게 되면 임시적 다형성이 주는 장점 대부분이 사라집니다.

타입 클래스의 핵심 아이디어는 `Add α`와 같은 인자를 암시적(implicit)으로 만들고, 사용자가 등록한 인스턴스(instance) 데이터베이스를 이용해 원하는 구현을 타입클래스 해소(typeclass resolution) 과정으로 자동 합성(synthesize)하게 하는 데 있습니다. 위 예에서 `structure`를 `class`로 바꾸면 `Add.add`의 타입은 다음과 같이 됩니다.

```lean
namespace Ex

class Add (α : Type) where
  add : α → α → α

#check @Add.add -- @Add.add : {α : Type} → [self : Add α] → α → α → α

end Ex
```

여기서 대괄호(square brackets)는 `Add α` 타입의 인자가 인스턴스 암시적(instance implicit)이라는 뜻입니다. 다시 말해 이 인자는 타입클래스 해소로 자동 합성되어야 합니다. 이 `add`는 Haskell의 `add :: Add a => a -> a -> a`에 대응하는 Lean 버전이라고 볼 수 있습니다. 마찬가지로 다음과 같이 인스턴스를 등록할 수 있습니다.

```lean
namespace Ex

class Add (α : Type) where
  add : α → α → α

instance : Add Nat where
  add := Nat.add

instance : Add Int where
  add := Int.add

instance : Add Float where
  add := Float.add

end Ex
```

이제 `n : Nat`, `m : Nat`에 대해 `Add.add n m`을 쓰면 Lean은 목표(goal) `Add Nat`에 대해 타입클래스 해소를 수행하고, 위에서 등록한 `Nat`용 인스턴스를 자동으로 합성합니다. 따라서 `double`을 인스턴스 암시적을 사용하여 다시 구현할 수 있습니다.

```lean
namespace Ex

class Add (α : Type) where
  add : α → α → α

instance : Add Nat where
  add := Nat.add

instance : Add Int where
  add := Int.add

instance : Add Float where
  add := Float.add

def double [Add α] (x : α) : α :=
  Add.add x x

#check @double -- @double : {α : Type} → [Add α] → α → α

#eval double 10 -- 20
#eval double (10 : Int) -- 20
#eval double (7 : Float) -- 14.000000
#eval double (239.0 + 2) -- 482.000000

end Ex
```

일반적으로 인스턴스는 다른 인스턴스들에 복잡하게 의존할 수 있습니다. 예를 들어 `α`에 대해 덧셈이 있다면 `Array α`에도 덧셈이 있다고 선언할 수 있습니다.

```lean
instance [Add α] : Add (Array α) where
  add x y := Array.zipWith (· + ·) x y

#eval Add.add #[1, 2] #[3, 4] -- #[4, 6]
#eval #[1, 2] + #[3, 4]       -- #[4, 6]
```

여기서 `(· + ·)`는 Lean에서 `fun x y => x + y`를 뜻하는 표기(notation)입니다.

```lean
def head [Inhabited α] (xs : List α) : α := default
variable {α : Type u} {x : α} {xs : List α} [Inhabited α]
```

위 예시는 타입 클래스가 표기 오버로딩(overloading notation)에 어떻게 사용되는지를 보여 줍니다. 이제 다른 용도를 하나 더 살펴보겠습니다. 우리는 종종 어떤 타입(type)의 임의의 원소(arbitrary element)가 필요합니다. Lean에서는 어떤 타입이 아예 원소를 가지지 않을 수도 있다는 점을 기억하세요. 그럼에도 정의(definition)의 “모서리 경우(corner case)”에서 임의의 원소를 반환하고 싶을 때가 자주 있습니다. 예를 들어 `xs : List α`일 때 식 `head xs`가 타입 `α`를 갖기를 원할 수 있습니다. 또 많은 정리(theorem)는 해당 타입이 공집합이 아님(nonempty)이라는 추가 가정 아래에서만 성립합니다. 예를 들어 `α`가 타입이라면 `∃ x : α, x = x`는 `α`가 비어 있지 않을 때에만 참입니다.

표준 라이브러리(standard library)는 점유형(inhabited type)의 “기본(default)” 원소를 타입클래스 추론(type class inference)으로 찾아낼 수 있도록 `Inhabited`라는 타입 클래스를 정의합니다. 먼저 적절한 클래스를 선언해 봅시다.

```lean
namespace Ex

class Inhabited (α : Type u) where
  default : α

#check @Inhabited.default -- @Inhabited.default : {α : Type u_1} → [self : Inhabited α] → α

end Ex
```

`Inhabited.default`에는 명시적 인자(explicit argument)가 하나도 없다는 점에 주목하세요.

`Inhabited α` 클래스의 원소는 단순히 어떤 `x : α`에 대해 `Inhabited.mk x` 꼴의 표현식(expression)입니다. 사영(projection) `Inhabited.default`는 `Inhabited α`의 원소로부터 `α`의 원소를 “꺼내는(extract)” 역할을 합니다. 이제 몇 가지 인스턴스를 채워 넣어 봅시다.

```lean
namespace Ex

class Inhabited (a : Type _) where
  default : a

instance : Inhabited Bool where
  default := true

instance : Inhabited Nat where
  default := 0

instance : Inhabited Unit where
  default := ()

instance : Inhabited Prop where
  default := True

#eval (Inhabited.default : Nat)  -- 0
#eval (Inhabited.default : Bool) -- true

end Ex
```

`export` 명령을 사용하면 `Inhabited.default`에 대해 `default`라는 별칭(alias)을 만들 수 있습니다.

```lean
namespace Ex

class Inhabited (a : Type _) where
  default : a

instance : Inhabited Bool where
  default := true

instance : Inhabited Nat where
  default := 0

instance : Inhabited Unit where
  default := ()

instance : Inhabited Prop where
  default := True

export Inhabited (default)

#eval (default : Nat)  -- 0
#eval (default : Bool) -- true

end Ex
```

# 인스턴스 연결(Chaining Instances)
%%%
tag := "chaining-instances"
%%%

만약 타입클래스 추론이 여기까지가 전부였다면, 그다지 인상적이지 않았을 것입니다. 그저 정교화기(elaborator)가 조회 표(lookup table)에서 찾을 수 있도록 인스턴스 목록을 저장하는 메커니즘일 뿐이었을 것입니다. 타입클래스 추론이 강력한 이유는 인스턴스를 서로 연결(chain)할 수 있기 때문입니다. 즉, 어떤 인스턴스 선언이 다시 다른 타입 클래스의 암시적 인스턴스에 의존할 수 있습니다. 그러면 클래스 추론이 필요할 때 재귀적으로 인스턴스를 따라가며, 경우에 따라 역추적(backtracking)도 수행하는, 일종의 Prolog류(Prolog-like) 탐색을 하게 됩니다.

예를 들어, 다음 정의는 두 타입 `α`, `β`가 모두 점유형이라면 그 곱(product) `α × β`도 점유형임을 보여 줍니다.

```lean
instance [Inhabited α] [Inhabited β] : Inhabited (α × β) where
  default := (default, default)
```

이 선언을 앞서의 인스턴스들과 함께 두면, 타입클래스 추론은 예를 들어 `Nat × Bool`의 기본 원소를 자동으로 찾아낼 수 있습니다.

```lean
namespace Ex

class Inhabited (α : Type u) where
  default : α

instance : Inhabited Bool where
  default := true

instance : Inhabited Nat where
  default := 0

opaque default [Inhabited α] : α :=
  Inhabited.default

instance [Inhabited α] [Inhabited β] : Inhabited (α × β) where
  default := (default, default)

#eval (default : Nat × Bool) -- (0, true)

end Ex
```

마찬가지로 적절한 상수 함수(constant function)를 이용하면 함수 타입(function type)도 점유형으로 만들 수 있습니다.

```lean
instance [Inhabited β] : Inhabited (α → β) where
  default := fun _ => default
```

연습으로 `List`나 `Sum` 같은 다른 타입들에 대해서도 기본 인스턴스를 정의해 보세요.

```lean
universe u
set_option checkBinderAnnotations false
```

Lean 표준 라이브러리에는 `inferInstance`라는 정의가 들어 있습니다. 그 타입은 `{α : Sort u} → [i : α] → α`이며, 기대 타입(expected type)이 인스턴스일 때 타입클래스 해소 절차를 명시적으로 발동하는 데 유용합니다.

```lean
#check (inferInstance : Inhabited Nat) -- inferInstance : Inhabited Nat

def foo : Inhabited (Nat × Nat) :=
  inferInstance

theorem ex : foo.default = (default, default) :=
  rfl
```

`#print` 명령으로 `inferInstance`가 얼마나 단순한지 직접 확인할 수 있습니다.

```lean
#print inferInstance
```

# 문자열 변환(ToString)
%%%
tag := "ToString"
%%%
```lean
universe u
```

다형적(polymorphic) 메서드 `toString`의 타입은 `{α : Type u} → [ToString α] → α → String`입니다. 자신만의 타입에 대해 인스턴스를 구현하고, 인스턴스 연결을 이용해 복잡한 값을 문자열(string)로 변환할 수 있습니다. Lean은 대부분의 내장(builtin) 타입에 대해 이미 `ToString` 인스턴스를 제공합니다.

```lean
structure Person where
  name : String
  age  : Nat

instance : ToString Person where
  toString p := p.name ++ "@" ++ toString p.age

#eval toString { name := "Leo", age := 542 : Person } -- "Leo@542"
#eval toString ({ name := "Daniel", age := 18 : Person }, "hello") -- "(Daniel@18, hello)"
```

# 숫자 리터럴(Numerals)
%%%
tag := "numerals"
%%%

Lean에서 숫자 리터럴(numerals)은 다형적입니다. 예를 들어 `2` 같은 숫자는 `OfNat` 타입 클래스를 구현하는 모든 타입의 원소를 가리키는 데 사용할 수 있습니다.

```lean
structure Rational where
  num : Int
  den : Nat
  inv : den ≠ 0

instance : OfNat Rational n where
  ofNat := { num := n, den := 1, inv := by decide }

instance : ToString Rational where
  toString r := s!"{r.num}/{r.den}"

#eval (2 : Rational) -- 2/1
#check (2 : Rational) -- 2 : Rational
#check (2 : Nat)      -- 2 : Nat
```

Lean은 `(2 : Nat)`와 `(2 : Rational)`을 각각
`@OfNat.ofNat Nat 2 (@instOfNatNat 2)`와
`@OfNat.ofNat Rational 2 (@instOfNatRational 2)`로 정교화(elaborate)합니다. 여기서 정교화된 항에 나타나는 숫자 `2`를 원시 자연수(raw natural number)라고 부릅니다. 원시 자연수 `2`는 `nat_lit 2` 매크로(macro)로 직접 입력할 수 있습니다.

```lean
#check nat_lit 2 -- 2 : Nat
```

원시 자연수는 다형적이지 않습니다.

`OfNat` 인스턴스는 숫자 자체에 대해 매개화(parametric)되어 있습니다. 따라서 특정 숫자에 대해서만 인스턴스를 정의할 수도 있습니다. 두 번째 인자는 앞 예처럼 변수(variable)일 수도 있고, 원시 자연수일 수도 있습니다.

```lean
class Monoid (α : Type u) where
  unit : α
  op   : α → α → α

instance [Monoid α] : OfNat α (nat_lit 1) where
  ofNat := Monoid.unit

def getUnit [Monoid α] : α :=
  1
```

# 출력 매개변수(Output Parameters)
%%%
tag := "output-parameters"
%%%

```lean
universe u
variable (T : Type u)
```

기본적으로 Lean은 항(term) `T`가 이미 알려져 있고 미정 부분(missing parts)을 포함하지 않을 때에만 `Inhabited T` 인스턴스를 합성하려고 시도합니다. 다음 명령은 타입에 `_`라는 미정 부분이 남아 있으므로
`typeclass instance problem is stuck, it is often due to metavariables`
오류를 냅니다.

```lean
/--
error: typeclass instance problem is stuck, it is often due to metavariables
  Inhabited (Nat × ?m.2)
-/
#guard_msgs (error) in
#eval (inferInstance : Inhabited (Nat × _))
```

타입 클래스 `Inhabited`의 매개변수(parameter)는 타입클래스 합성기(synthesizer)에 주어지는 입력(input)이라고 볼 수 있습니다. 여러 매개변수를 가지는 타입 클래스에서는 그중 일부를 출력 매개변수(output parameters)로 표시할 수 있습니다. 그러면 이 매개변수들에 미정 부분이 있더라도 Lean은 타입클래스 합성을 시작합니다.

다음 예에서는 출력 매개변수를 사용하여 이종(heterogeneous) 다형 곱셈을 정의합니다.

```lean
namespace Ex

class HMul (α : Type u) (β : Type v) (γ : outParam (Type w)) where
  hMul : α → β → γ

export HMul (hMul)

instance : HMul Nat Nat Nat where
  hMul := Nat.mul

instance : HMul Nat (Array Nat) (Array Nat) where
  hMul a bs := bs.map (fun b => hMul a b)

#eval hMul 4 3         -- 12
#eval hMul 4 #[2, 3, 4] -- #[8, 12, 16]

end Ex
```

여기서 `α`와 `β`는 입력 매개변수이고, `γ`는 출력 매개변수입니다. `hMul a b`라는 적용(application)이 주어지면, `a`와 `b`의 타입이 알려진 뒤 타입클래스 합성기가 호출되고, 결과 타입(resulting type)은 출력 매개변수 `γ`를 통해 얻어집니다. 위 예제에서는 자연수의 동종(homogeneous) 곱셈과 배열의 스칼라 곱(scalar multiplication)이라는 두 인스턴스를 정의했습니다. 인스턴스를 연결하면 이 두 번째 인스턴스를 더 일반화할 수도 있습니다.

```lean
namespace Ex

class HMul (α : Type u) (β : Type v) (γ : outParam (Type w)) where
  hMul : α → β → γ

export HMul (hMul)

instance : HMul Nat Nat Nat where
  hMul := Nat.mul

instance : HMul Int Int Int where
  hMul := Int.mul

instance [HMul α β γ] : HMul α (Array β) (Array γ) where
  hMul a bs := bs.map (fun b => hMul a b)

#eval hMul 4 3                -- 12
#eval hMul 4 #[2, 3, 4]       -- #[8, 12, 16]
#eval hMul (-2) #[3, -1, 4]   -- #[-6, 2, -8]
#eval hMul 2 #[#[2, 3], #[], #[4]] -- #[#[4, 6], #[], #[8]]

end Ex
```

이제 `HMul α β γ` 인스턴스가 있는 한, 타입 `Array β`의 배열에 타입 `α`의 스칼라를 곱하는 새로운 스칼라 배열 곱 인스턴스를 사용할 수 있습니다. 마지막 `#eval`에서는 배열의 배열에 대해 이 인스턴스가 두 번 사용된다는 점에 주목하세요.

출력 매개변수는 인스턴스 합성 중에는 무시됩니다. 즉, 출력 매개변수의 값이 이미 문맥(context)에서 정해져 있더라도, 인스턴스를 선택할 때 그 값은 고려되지 않습니다. 입력 매개변수만으로 인스턴스를 찾은 뒤, Lean이 이미 알려진 출력값이 실제로 일치하는지만 확인합니다.

Lean에는 반출력 매개변수(semi-output parameters)도 있습니다. 이들은 입력 매개변수와 출력 매개변수의 성질을 일부씩 가집니다. 입력 매개변수처럼 인스턴스 선택에 쓰이고, 출력 매개변수처럼 미지의 값을 구체화하는 데도 쓸 수 있습니다. 다만 그 구체화가 유일하게 정해지는 것은 아닙니다. 따라서 반출력 매개변수를 포함한 인스턴스 합성은 어떤 인스턴스가 먼저 고려되느냐에 따라 결과가 달라질 수 있어 예측이 다소 어렵지만, 그만큼 더 유연하기도 합니다.

# 기본 인스턴스(Default Instances)
%%%
tag := "default-instances"
%%%

`HMul` 클래스에서 `α`, `β`는 입력값(input values)으로 취급됩니다. 따라서 이 두 타입이 모두 알려진 뒤에야 타입클래스 합성이 시작됩니다. 하지만 실제로는 이것이 지나치게 제한적일 때가 많습니다.

```lean
namespace Ex

class HMul (α : Type u) (β : Type v) (γ : outParam (Type w)) where
  hMul : α → β → γ

export HMul (hMul)

instance : HMul Int Int Int where
  hMul := Int.mul

def xs : List Int := [1, 2, 3]

/--
error: typeclass instance problem is stuck
  HMul Int ?m.2 (?m.11 y)

Note: Lean will not try to resolve this typeclass instance problem because the second type argument to `HMul` is a metavariable. This argument must be fully determined before Lean will try to resolve the typeclass.
-/
#guard_msgs (error) in
#eval fun y => xs.map (fun x => hMul x y)

end Ex
```

여기서는 `y`의 타입이 주어지지 않았기 때문에 `HMul` 인스턴스가 합성되지 않습니다. 하지만 이런 상황에서는 `x`와 `y`의 타입이 같다고 보는 것이 자연스러울 때가 많습니다. 바로 이런 경우를 위해 기본 인스턴스(default instances)를 사용할 수 있습니다.

```lean
namespace Ex

class HMul (α : Type u) (β : Type v) (γ : outParam (Type w)) where
  hMul : α → β → γ

export HMul (hMul)

@default_instance
instance : HMul Int Int Int where
  hMul := Int.mul

def xs : List Int := [1, 2, 3]

#check fun y => xs.map (fun x => hMul x y)
-- fun y => List.map (fun x => hMul x y) xs : Int → List Int

end Ex
```

위 인스턴스에 `default_instance` 속성(attribute)을 붙이면, Lean은 아직 보류 중인(pending) 타입클래스 합성 문제에 이 인스턴스를 사용하도록 시도합니다. 실제 Lean 구현에서는 산술 연산자(arithmetical operators)에 대해 동종 클래스(homogeneous classes)와 이종 클래스(heterogeneous classes)를 모두 정의합니다. 또한 `a + b`, `a * b`, `a - b`, `a / b`, `a % b`는 모두 이종 버전에 대한 표기입니다.

`OfNat` 클래스에서는 `OfNat Nat n`이 기본 우선순위(priority) 100을 갖는 기본 인스턴스입니다. 그래서 기대 타입이 알려지지 않을 때 숫자 `2`는 기본적으로 `Nat` 타입으로 해석됩니다. 더 높은 우선순위를 주는 기본 인스턴스를 정의하면 내장(builtin) 인스턴스를 덮어쓸 수도 있습니다.

```lean
structure Rational where
  num : Int
  den : Nat
  inv : den ≠ 0

@default_instance 200
instance : OfNat Rational n where
  ofNat := { num := n, den := 1, inv := by decide }

instance : ToString Rational where
  toString r := s!"{r.num}/{r.den}"

#check 2 -- 2 : Rational
```

우선순위는 서로 다른 기본 인스턴스들 사이의 상호작용을 조절하는 데도 유용합니다. 예를 들어 `xs : List α`일 때 `xs.map (fun x => 2 * x)`를 정교화할 때는, 곱셈에 대한 동종 인스턴스가 `OfNat α 2`의 기본 인스턴스보다 더 높은 우선순위를 가져야 합니다. 이는 특히 `HMul α α α`만 구현하고 `HMul Nat α α`는 구현하지 않았을 때 중요합니다.

이제 Lean에서 표기 `a * b`가 실제로 어떻게 정의되는지 보겠습니다.

```lean
namespace Ex

class OfNat (α : Type u) (n : Nat) where
  ofNat : α

@default_instance
instance (n : Nat) : OfNat Nat n where
  ofNat := n

class HMul (α : Type u) (β : Type v) (γ : outParam (Type w)) where
  hMul : α → β → γ

class Mul (α : Type u) where
  mul : α → α → α

@default_instance 10
instance [Mul α] : HMul α α α where
  hMul a b := Mul.mul a b

infixl:70 " * " => HMul.hMul

end Ex
```

`Mul` 클래스는 동종 곱셈만 구현하는 타입에 대해 특히 편리합니다.

# 국소 인스턴스(Local Instances)
%%%
tag := "local-instances"
%%%

Lean에서 타입 클래스는 속성(attributes) 위에 구현되어 있습니다. 따라서 `local` 수식자(modifier)를 사용하면 현재 `section`이나 `namespace`가 닫힐 때까지만, 혹은 현재 파일 끝까지 만 효력을 갖는 인스턴스를 정의할 수 있습니다.

```lean
structure Point where
  x : Nat
  y : Nat

section

local instance : Add Point where
  add a b := { x := a.x + b.x, y := a.y + b.y }

def double (p : Point) :=
  p + p

end

/--
error: failed to synthesize
  HAdd Point Point ?m.5
-/
#guard_msgs in
def triple (p : Point) :=
  p + p + p
```

또한 `attribute` 명령을 사용하여 현재 `section`이나 `namespace`가 닫힐 때까지, 또는 현재 파일 끝까지 어떤 인스턴스를 일시적으로 비활성화(disable)할 수도 있습니다.

```lean
structure Point where
  x : Nat
  y : Nat

instance addPoint : Add Point where
  add a b := { x := a.x + b.x, y := a.y + b.y }

def double (p : Point) :=
  p + p

attribute [-instance] addPoint

/--
error: failed to synthesize
  HAdd Point Point ?m.5
-/
#guard_msgs in
def triple (p : Point) :=
  p + p + p
```

이 명령은 보통 문제를 진단(diagnose)할 때에만 사용하는 것이 좋습니다.

# 범위 인스턴스(Scoped Instances)
%%%
tag := "scoped-instances"
%%%

이름공간(namespace) 안에는 범위 인스턴스(scoped instances)도 선언할 수 있습니다. 이런 종류의 인스턴스는 해당 이름공간 내부에 있을 때나, 그 이름공간을 `open`했을 때에만 활성화됩니다.

```lean
structure Point where
  x : Nat
  y : Nat

namespace Point

scoped instance : Add Point where
  add a b := { x := a.x + b.x, y := a.y + b.y }

def double (p : Point) :=
  p + p

end Point

/--
error: failed to synthesize
  HAdd Point Point ?m.3
-/
#guard_msgs (error) in
#check fun (p : Point) => p + p + p

namespace Point
#check fun (p : Point) => p + p + p
end Point

open Point
#check fun (p : Point) => p + p + p
```

`open scoped <namespace>` 명령을 사용하면, 이름공간 안의 이름들을 여는(open) 것은 아니면서도 범위 속성(scoped attributes)만 활성화할 수 있습니다.

```lean
structure Point where
  x : Nat
  y : Nat

namespace Point

scoped instance : Add Point where
  add a b := { x := a.x + b.x, y := a.y + b.y }

def double (p : Point) :=
  p + p

end Point

open scoped Point
#check fun (p : Point) => p + p + p

/--
error: Unknown identifier `double`
-/
#guard_msgs (error) in
#check fun (p : Point) => double p
```

# 결정 가능 명제(Decidable Propositions)
%%%
tag := "decidable-propositions"
%%%

이제 표준 라이브러리에 정의된 또 다른 타입 클래스, 즉 결정 가능(decidable) 명제의 타입 클래스 `Decidable`을 살펴보겠습니다. 대략적으로 말해 `Prop`의 원소는 그 참·거짓을 판정할 수 있을 때 결정 가능하다고 합니다. 이 구별은 구성적 수학(constructive mathematics)에서만 실질적인 의미가 있습니다. 고전적(classical) 관점에서는 모든 명제가 결정 가능하기 때문입니다. 하지만 예를 들어 고전 원리(classical principle)를 사용해 함수를 경우 나눔(by cases)으로 정의하면, 그 함수는 계산 가능(computable)하지 않게 됩니다.

알고리즘적 관점에서 보면, `Decidable` 타입 클래스는 어떤 명제가 참인지 거짓인지 실제로 판정하는 절차(procedure)를 추론하도록 하는 장치입니다. 그 결과, 계산 가능한 경우에는 그런 계산적 정의(computational definitions)를 지원하면서도, 동시에 고전적 정의와 고전적 추론으로 부드럽게 넘어갈 수 있게 해 줍니다.

표준 라이브러리에서 `Decidable`은 형식적으로 다음과 같이 정의됩니다.

```lean
namespace Hidden

class inductive Decidable (p : Prop) where
  | isFalse (h : ¬p) : Decidable p
  | isTrue  (h : p)  : Decidable p

end Hidden
```

논리적으로 보면 `t : Decidable p`가 있다는 것은 `t' : p ∨ ¬p`가 있다는 것보다 더 강한 정보입니다. 왜냐하면 `p`의 진릿값(truth value)에 따라 임의의 타입의 값을 정의할 수 있기 때문입니다. 예를 들어 `if p then a else b`라는 식이 의미를 가지려면 `p`가 결정 가능해야 합니다. 이 식은 `ite p a b`의 구문적 설탕(syntactic sugar)인데, `ite`는 다음과 같이 정의됩니다.

```lean
namespace Hidden

def ite {α : Sort u}
    (c : Prop) [h : Decidable c]
    (t e : α) : α :=
  h.casesOn (motive := fun _ => α) (fun _ => e) (fun _ => t)

end Hidden
```

표준 라이브러리에는 `ite`의 변형인 `dite`도 있습니다. 이것은 의존적 `if-then-else` 식(dependent if-then-else expression)입니다.

```lean
namespace Hidden

def dite {α : Sort u}
    (c : Prop) [h : Decidable c]
    (t : c → α) (e : Not c → α) : α :=
  Decidable.casesOn (motive := fun _ => α) h e t

end Hidden
```

즉 `dite c t e`에서는 “then” 가지(branch)에서 `hc : c`를, “else” 가지에서는 `hnc : ¬c`를 가정할 수 있습니다. 이를 더 편하게 쓰도록 Lean은 `dite c (fun h : c => t h) (fun h : ¬c => e h)` 대신 `if h : c then t else e`라고 쓸 수 있게 해 줍니다.

고전 논리(classical logic)를 사용하지 않으면 모든 명제가 결정 가능하다고 증명할 수는 없습니다. 그러나 어떤 특정한 명제들은 결정 가능하다는 것을 증명할 수 있습니다. 예를 들어 자연수와 정수에 대한 동등성(equality), 비교(comparison) 같은 기본 연산의 결정 가능성을 증명할 수 있습니다. 더 나아가 결정 가능성은 명제 연결사(propositional connectives)에 대해서도 보존됩니다.

```lean
#check @instDecidableAnd -- @instDecidableAnd : {p q : Prop} → [dp : Decidable p] → [dq : Decidable q] → Decidable (p ∧ q)
#check @instDecidableOr
#check @instDecidableNot
```

따라서 자연수 위의 결정 가능한 술어(decidable predicates)에 대해서 경우 나눔 정의(definitions by cases)를 수행할 수 있습니다.

```lean
def step (a b x : Nat) : Nat :=
  if x < a ∨ x > b then 0 else 1

set_option pp.explicit true
#print step
```

암시적 인자 출력을 켜 두면, 정교화기가 적절한 인스턴스들을 적용하여 명제 `x < a ∨ x > b`의 결정 가능성을 자동으로 추론했다는 사실을 볼 수 있습니다.

고전 공리(classical axioms)를 사용하면 모든 명제가 결정 가능함을 증명할 수 있습니다. 고전 공리를 불러오고 `Classical`이름공간을 열면, 결정 가능성에 대한 일반 인스턴스를 사용할 수 있습니다.

```lean
open Classical
```

그 뒤에는 모든 `p`에 대해 `Decidable p` 인스턴스가 존재합니다. 따라서 라이브러리에서 결정 가능성을 가정으로 사용하는 정리들은, 고전적으로 추론하고 싶을 때 자유롭게 사용할 수 있습니다. 다만 공리와 계산(Axioms and Computation)에서 보겠지만, 배중률(law of the excluded middle)을 사용하여 함수를 정의하면 그 함수를 계산적으로 사용할 수 없게 될 수 있습니다. 그래서 표준 라이브러리는 `propDecidable` 인스턴스에 낮은 우선순위(low priority)를 부여합니다.

```lean
namespace Hidden

open Classical
noncomputable scoped
instance (priority := low) propDecidable (a : Prop) : Decidable a :=
  choice <| match em a with
    | Or.inl h => ⟨isTrue h⟩
    | Or.inr h => ⟨isFalse h⟩

end Hidden
```

이렇게 해 두면 Lean은 먼저 다른 인스턴스를 우선적으로 시도하고, 결정 가능성을 다른 방법으로 추론할 수 없을 때에만 `propDecidable`로 되돌아갑니다.

`Decidable` 타입 클래스는 정리 증명을 위한 소규모 자동화(small-scale automation)도 제공합니다. 표준 라이브러리에는 `Decidable` 인스턴스를 사용하여 간단한 목표(goal)를 해결하는 전술(tactic) `decide`와, 대응하는 `Bool` 값을 계산하는 함수 `decide`가 있습니다.

```lean
example : 10 < 5 ∨ 1 > 0 := by
  decide

example : ¬(True ∧ False) := by
  decide

example : 10 * 20 = 200 := by
  decide

theorem ex : True ∧ 2 = 1 + 1 := by
  decide

#print ex

#check @of_decide_eq_true -- @of_decide_eq_true : ∀ {p : Prop} [inst : Decidable p], decide p = true → p
#check @decide            -- decide : (p : Prop) → [h : Decidable p] → Bool
```

작동 방식은 다음과 같습니다. 식 `decide p`는 `p`에 대한 결정 절차(decision procedure)를 추론하려고 시도하고, 성공하면 `true` 또는 `false`로 계산됩니다. 특히 `p`가 참인 닫힌(closed) 식이라면 `decide p`는 정의상(definitional) 불린값 `true`로 환원됩니다. 그리고 `decide p = true`가 성립한다는 가정 아래서 `of_decide_eq_true`는 `p`의 증명을 만들어 냅니다. 전술 `decide`는 이 모든 과정을 한데 묶어 목표 `p`를 증명합니다. 앞의 관찰에 따르면, `p`에 대해 추론된 결정 절차가 정의적으로 `isTrue` 경우로 계산될 수 있을 만큼 충분한 정보를 가지고 있는 한 `decide`는 성공합니다.

# 타입클래스 추론 관리(Managing Type Class Inference)
%%%
tag := "managing-type-class-inference"
%%%

어떤 상황에서 Lean이 타입클래스 추론으로 찾아낼 수 있는 표현식을 직접 공급해야 한다면, `inferInstance`를 사용하여 Lean에게 그 추론을 수행하게 할 수 있습니다.

```lean
def foo : Add Nat := inferInstance
def bar : Inhabited (Nat → Nat) := inferInstance

#check @inferInstance -- @inferInstance : {α : Sort u_1} → [i : α] → α
```

실제로는 `(t : T)` 표기를 이용해 어떤 클래스의 인스턴스를 찾고 싶은지 더 간결하게 지정할 수도 있습니다.

```lean
#check (inferInstance : Add Nat)
```

보조 정의(auxiliary definition) `inferInstanceAs`를 사용할 수도 있습니다.

```lean
#check inferInstanceAs (Add Nat)
#check @inferInstanceAs -- inferInstanceAs : (α : Sort u_1) → [i : α] → α
```

때로는 클래스가 어떤 정의 아래에 감춰져 있어서 Lean이 인스턴스를 찾지 못할 때가 있습니다. 예를 들어 Lean은 `Inhabited (Set α)`의 인스턴스를 자동으로 찾지 못합니다. 이 경우에는 그것을 명시적으로 선언할 수 있습니다.

```lean
def Set (α : Type u) := α → Prop

/--
error: failed to synthesize
  Inhabited (Set α)
-/
#guard_msgs in
example : Inhabited (Set α) :=
  inferInstance

instance : Inhabited (Set α) :=
  inferInstanceAs (Inhabited (α → Prop))
```

한편 기대한 인스턴스를 타입클래스 추론이 찾지 못하거나, 더 심한 경우에는 무한 루프(infinite loop)에 빠져 시간 초과(time out)가 나는 일도 있습니다. 이런 상황을 디버그(debug)하기 위해 Lean은 탐색 과정을 추적(trace)하도록 할 수 있습니다.

```lean
set_option trace.Meta.synthInstance true
```

VS Code를 사용 중이라면, 관련 정리나 정의 위에 마우스를 올리거나 `Ctrl` `Shift` `Enter`로 메시지 창(messages window)을 열어 결과를 읽을 수 있습니다.

다음 옵션들로 탐색을 제한(limit)할 수도 있습니다.

```lean
set_option synthInstance.maxHeartbeats 10000
set_option synthInstance.maxSize 400
```

`synthInstance.maxHeartbeats`는 타입클래스 해소 문제당 허용되는 최대 `heartbeat` 수를 지정합니다. heartbeat는 작은 메모리 할당(memory allocations)의 수(천 단위)를 뜻하며, `0`은 제한이 없음을 의미합니다. `synthInstance.maxSize`는 타입클래스 인스턴스 합성 절차가 해를 구성하는 데 사용할 수 있는 최대 인스턴스 수를 의미합니다.

또 VS Code와 Emacs 편집기 모드에서는 `set_option` 안에서 탭 완성(tab completion)이 동작하므로, 적절한 옵션을 찾는 데 도움이 됩니다.

앞에서 언급했듯, 주어진 문맥에 있는 타입클래스 인스턴스들은 Prolog류 프로그램(Prolog-like program)처럼 작동하여 역추적 탐색(backtracking search)을 낳습니다. 이 프로그램의 효율성과 실제로 발견되는 해(solution)는 시스템이 어떤 순서로 인스턴스를 시도하느냐에 따라 달라질 수 있습니다. 일반적으로 나중에 선언된 인스턴스가 먼저 시도됩니다. 다른 모듈(module)에 선언된 인스턴스들에 대해서는, 어떤 이름공간이 어떤 순서로 열렸는가에 따라 시도 순서가 달라집니다. 나중에 열린 이름공간에 선언된 인스턴스가 더 먼저 시도됩니다.

인스턴스가 시도되는 순서는 우선순위(priority)를 부여하여 바꿀 수 있습니다. 인스턴스가 선언될 때는 기본 우선순위(default priority)가 할당되며, 다른 우선순위를 직접 줄 수도 있습니다. 다음 예는 그 방법을 보여 줍니다.

```lean
class Foo where
  a : Nat
  b : Nat

instance (priority := default + 1) i1 : Foo where
  a := 1
  b := 1

instance i2 : Foo where
  a := 2
  b := 2

example : Foo.a = 1 :=
  rfl

instance (priority := default + 2) i3 : Foo where
  a := 3
  b := 3

example : Foo.a = 3 :=
  rfl
```

# 타입 클래스를 이용한 강제 형변환(Coercions using Type Classes)
%%%
tag := "coercions-using-type-classes"
%%%

```lean
variable {n : Nat} {α : Type u} {as : List α}
def Set (α : Type u) := α → Prop
```

가장 기본적인 종류의 강제 형변환(coercion)은 한 타입의 원소를 다른 타입의 원소로 보내는 것입니다. 예를 들어 `Nat`에서 `Int`로의 강제 형변환이 있으면, 임의의 `n : Nat`를 `Int`의 원소로 볼 수 있습니다. 하지만 어떤 강제 형변환은 매개변수에 의존합니다. 예를 들어 임의의 타입 `α`에 대해, `as : List α`를 `Set α`의 원소로 볼 수 있습니다. 즉 리스트에 나타나는 원소들의 집합으로 볼 수 있습니다. 이런 강제 형변환은 `α`에 의해 매개화된 타입 가족(family of types) `List α` 위에서 정의됩니다.

Lean은 세 종류의 강제 형변환을 허용합니다.

- 한 타입 가족에서 다른 타입 가족으로의 강제 형변환
- 한 타입 가족에서 sort의 클래스(class of sorts)로의 강제 형변환
- 한 타입 가족에서 함수 타입(function types)의 클래스로의 강제 형변환

첫 번째 종류는 원천 가족(source family)의 임의의 원소를 대응하는 목표 가족(target family)의 원소로 보게 합니다. 두 번째 종류는 원천 가족의 원소를 타입(type)으로 보게 합니다. 세 번째 종류는 원천 가족의 원소를 함수(function)로 보게 합니다. 이 세 경우를 차례대로 보겠습니다.

Lean에서 강제 형변환은 타입클래스 해소 프레임워크 위에 구현되어 있습니다. `α`에서 `β`로의 강제 형변환은 `Coe α β`의 인스턴스를 선언함으로써 정의합니다. 예를 들어 `Bool`에서 `Prop`으로의 강제 형변환은 다음과 같이 정의할 수 있습니다.

```lean
instance : Coe Bool Prop where
  coe b := b = true
```

그러면 `if`-`then`-`else` 표현식 안에서 불리언(boolean) 항을 사용할 수 있습니다.

```lean
#eval if true then 5 else 3
#eval if false then 5 else 3
```

`List α`에서 `Set α`로의 강제 형변환도 다음처럼 정의할 수 있습니다.

```lean
def Set (α : Type u) := α → Prop
def Set.empty {α : Type u} : Set α := fun _ => False
def Set.mem (a : α) (s : Set α) : Prop := s a
def Set.singleton (a : α) : Set α := fun x => x = a
def Set.union (a b : Set α) : Set α := fun x => a x ∨ b x
notation "{ " a " }" => Set.singleton a
infix:55 " ∪ " => Set.union

def List.toSet : List α → Set α
  | []    => Set.empty
  | a::as => {a} ∪ as.toSet

instance : Coe (List α) (Set α) where
  coe a := a.toSet

def s : Set Nat := {1}

#check s ∪ [2, 3] -- s ∪ [2, 3].toSet : Set Nat
```

표기 `↑`를 사용하면 특정 위치에 강제 형변환을 강제로 삽입(force)할 수 있습니다. 이는 의도를 분명히 하거나, 강제 형변환 해소 시스템의 한계를 우회할 때 유용합니다.

```lean
def Set (α : Type u) := α → Prop
def Set.empty {α : Type u} : Set α := fun _ => False
def Set.mem (a : α) (s : Set α) : Prop := s a
def Set.singleton (a : α) : Set α := fun x => x = a
def Set.union (a b : Set α) : Set α := fun x => a x ∨ b x
notation "{ " a " }" => Set.singleton a
infix:55 " ∪ " => Set.union

def List.toSet : List α → Set α
  | []    => Set.empty
  | a::as => {a} ∪ as.toSet

instance : Coe (List α) (Set α) where
  coe a := a.toSet

def s : Set Nat := {1}

#check let x := ↑[2, 3]; s ∪ x -- let x := [2, 3].toSet; s ∪ x : Set Nat
#check let x := [2, 3]; s ∪ x  -- let x := [2, 3]; s ∪ x.toSet : Set Nat
```

Lean은 `CoeDep` 타입 클래스를 사용한 의존적 강제 형변환(dependent coercions)도 지원합니다. 예를 들어 임의의 명제를 `Bool`로 강제 형변환할 수는 없고, `Decidable` 타입클래스를 구현한 명제만 그렇게 할 수 있습니다.

```lean
instance (p : Prop) [Decidable p] : CoeDep Prop p Bool where
  coe := decide p
```

Lean은 필요할 경우 비의존적(non-dependent) 강제 형변환들을 연쇄(chain)하기도 합니다. 실제로 `CoeT` 타입 클래스는 `Coe`의 추이적 폐포(transitive closure)에 해당합니다.

이제 두 번째 종류의 강제 형변환으로 넘어가겠습니다. sort의 클래스(class of sorts)란 `Type u` 같은 우주(universe)들의 모음을 뜻합니다. 이 두 번째 종류의 강제 형변환은 대략 다음 꼴입니다.

```text
c : (x₁ : A₁) → ... → (xₙ : Aₙ) → F x₁ ... xₙ → Type u
```

여기서 `F`는 앞서 본 것과 같은 타입 가족입니다. 이런 강제 형변환이 있으면, `t`가 `F a₁ ... aₙ` 타입일 때 `s : t`처럼 쓸 수 있습니다. 다시 말해 `F a₁ ... aₙ`의 원소를 타입으로 볼 수 있게 해 줍니다. 이는 대수 구조(algebraic structures)를 정의할 때 매우 유용합니다. 왜냐하면 구조의 구성 요소 중 하나인 운반체(carrier)가 `Type`이기 때문입니다. 예를 들어 반군(semigroup)은 다음과 같이 정의할 수 있습니다.

```lean
structure Semigroup where
  carrier : Type u
  mul : carrier → carrier → carrier
  mul_assoc (a b c : carrier) : mul (mul a b) c = mul a (mul b c)

instance (S : Semigroup) : Mul S.carrier where
  mul a b := S.mul a b

instance : CoeSort Semigroup (Type u) where
  coe s := s.carrier
```

즉 반군은 타입 `carrier`, 이항 연산 `mul`, 그리고 그 연산이 결합적(associative)이라는 성질로 이루어집니다. 위 `instance` 덕분에 `a b : S.carrier`일 때 `Semigroup.mul S a b` 대신 `a * b`라고 쓸 수 있습니다. Lean은 `a`, `b`의 타입으로부터 `S`를 추론할 수 있기 때문입니다. 함수 `Semigroup.carrier`는 `Semigroup` 클래스를 `Type u`라는 sort로 보냅니다.

```lean
#check Semigroup.carrier -- Semigroup.carrier.{u} (self : Semigroup) : Type u
```

이 함수를 강제 형변환으로 선언하면, `S : Semigroup`가 있을 때 `a : S.carrier` 대신 `a : S`라고 쓸 수 있습니다.

```lean
structure Semigroup where
  carrier : Type u
  mul : carrier → carrier → carrier
  mul_assoc (a b c : carrier) : mul (mul a b) c = mul a (mul b c)

instance (S : Semigroup) : Mul S.carrier where
  mul a b := S.mul a b

instance : CoeSort Semigroup (Type u) where
  coe s := s.carrier

example (S : Semigroup) (a b c : S) : (a * b) * c = a * (b * c) :=
  Semigroup.mul_assoc _ a b c
```

바로 이 강제 형변환 덕분에 `(a b c : S)`라고 쓸 수 있습니다. 주의할 점은 `Coe Semigroup (Type u)`가 아니라 `CoeSort Semigroup (Type u)`의 인스턴스를 정의한다는 것입니다.

세 번째 종류는 함수 타입(function types)의 클래스(class of function types)로의 강제 형변환입니다. 함수 타입의 클래스란 `(z : B) → C` 같은 Pi 타입(Pi types)의 모음입니다. 세 번째 종류의 강제 형변환은 대략 다음 꼴입니다.

```text
c : (x₁ : A₁) → ... → (xₙ : Aₙ) → (y : F x₁ ... xₙ) → (z : B) → C
```

여기서도 `F`는 타입 가족이고, `B`와 `C`는 `x₁, ..., xₙ, y`에 의존할 수 있습니다. 이 강제 형변환이 있으면 `t`가 `F a₁ ... aₙ`의 원소일 때 `t s`처럼 쓸 수 있습니다. 즉 `F a₁ ... aₙ`의 원소를 함수로 볼 수 있게 해 줍니다.

앞의 반군 예를 이어서, 두 반군 `S1`, `S2` 사이의 사상(morphism)을 정의해 봅시다. 이는 `S1`의 운반체에서 `S2`의 운반체로 가는 함수이며, 곱셈을 보존(respect)해야 합니다. 사영 `Morphism.mor`는 사상을 그 밑의 함수(underlying function)로 보냅니다.

```lean
structure Semigroup where
  carrier : Type u
  mul : carrier → carrier → carrier
  mul_assoc (a b c : carrier) : mul (mul a b) c = mul a (mul b c)

instance (S : Semigroup) : Mul S.carrier where
  mul a b := S.mul a b

instance : CoeSort Semigroup (Type u) where
  coe s := s.carrier

structure Morphism (S1 S2 : Semigroup) where
  mor : S1 → S2
  resp_mul : ∀ a b : S1, mor (a * b) = (mor a) * (mor b)

#check @Morphism.mor
```

이 사영은 세 번째 종류의 강제 형변환에 딱 맞는 후보입니다.

```lean
structure Semigroup where
  carrier : Type u
  mul : carrier → carrier → carrier
  mul_assoc (a b c : carrier) : mul (mul a b) c = mul a (mul b c)

instance (S : Semigroup) : Mul S.carrier where
  mul a b := S.mul a b

instance : CoeSort Semigroup (Type u) where
  coe s := s.carrier

structure Morphism (S1 S2 : Semigroup) where
  mor : S1 → S2
  resp_mul : ∀ a b : S1, mor (a * b) = (mor a) * (mor b)

instance (S1 S2 : Semigroup) :
    CoeFun (Morphism S1 S2) (fun _ => S1 → S2) where
  coe m := m.mor

theorem resp_mul {S1 S2 : Semigroup} (f : Morphism S1 S2) (a b : S1)
        : f (a * b) = f a * f b :=
  f.resp_mul a b

example (S1 S2 : Semigroup) (f : Morphism S1 S2) (a : S1) :
      f (a * a * a) = f a * f a * f a :=
  calc f (a * a * a)
    _ = f (a * a) * f a := by rw resp_mul f
    _ = f a * f a * f a := by rw resp_mul f
```

이 강제 형변환이 있으면 `f.mor (a * a * a)` 대신 `f (a * a * a)`라고 쓸 수 있습니다. `Morphism`인 `f`가 함수가 기대되는 위치에서 사용되면, Lean이 자동으로 강제 형변환을 삽입합니다. `CoeSort`와 마찬가지로, 이 종류의 강제 형변환에도 `CoeFun`이라는 별도 클래스가 있습니다. 여기서 매개변수 `γ`는 우리가 강제 형변환하려는 함수 타입을 지정하는 데 사용되며, 이 타입은 강제 형변환의 원천 타입에 의존할 수도 있습니다.
