import VersoManual

import TPiL.Examples

open TPiL

open Verso.Genre Manual

#doc (Manual) "의존형 이론(Dependent Type Theory)" =>
%%%
tag := "dependent-type-theory"
htmlSplit := .never
%%%

의존형 이론(dependent type theory)은 강력하고 표현력이 풍부한 언어(language)로서, 복잡한 수학적 주장(mathematical assertions)을 표현하고, 복잡한 하드웨어 및 소프트웨어 명세(specifications)를 작성하며, 이 둘에 대해 자연스럽고 통일된 방식으로 추론(reasoning)할 수 있게 해 줍니다. Lean은 귀납적 타입(inductive types)과 비누적(non-cumulative) 우주(universe)의 가산 계층(countable hierarchy)을 갖춘 구성 계산법(Calculus of Constructions)의 한 형태로 알려진 의존형 이론에 기반합니다. 이 장을 마칠 즈음이면 이러한 말이 의미하는 바의 상당 부분을 이해하게 될 것입니다.

# 단순형 이론(Simple Type Theory)
%%%
tag := "simple-type-theory"
%%%

“타입 이론(type theory)”이라는 이름은 모든 표현식(expression)에 대응하는 _타입(type)_이 있기 때문에 붙었습니다. 예를 들어, 어떤 주어진 문맥(context)에서 `x + 0`은 자연수(natural number)를 나타낼 수 있고, `f`는 자연수에 대한 함수(function)를 나타낼 수 있습니다. 정확한 정의를 선호하는 독자를 위해 덧붙이면, Lean의 자연수는 임의 정밀도(arbitrary-precision)를 갖는 부호 없는 정수(unsigned integer)입니다.

아래는 Lean에서 객체(objects)를 선언하고 그 타입을 확인하는 몇 가지 예입니다.

```lean
/- Define some constants. -/

def m : Nat := 1       -- m is a natural number
def n : Nat := 0
def b1 : Bool := true  -- b1 is a Boolean
def b2 : Bool := false

/- Check their types. -/

#check m            -- m : Nat
#check n
#check n + 0        -- n + 0 : Nat
#check m * (n + 0)  -- m * (n + 0) : Nat
#check b1           -- b1 : Bool
-- "&&" is the Boolean and
#check b1 && b2     -- b1 && b2 : Bool
-- Boolean or
#check b1 || b2     -- b1 || b2 : Bool
-- Boolean "true"
#check true         -- Bool.true : Bool

/- Evaluate -/

#eval 5 * 4         -- 20
#eval m + 2         -- 3
#eval b1 && b2      -- false
```

`/-`와 `-/` 사이에 있는 텍스트는 모두 주석 블록(comment block)을 이루며 Lean은 이를 무시합니다. 마찬가지로, 두 개의 대시 `--`는 그 줄의 나머지가 주석(comment)임을 나타내며 역시 무시됩니다. 주석 블록은 중첩(nesting)될 수 있으므로, 많은 프로그래밍 언어에서와 마찬가지로 코드 덩어리를 “주석 처리(comment out)”하는 것이 가능합니다.

`def` 키워드(keyword)는 현재 작업 환경(working environment)에 새로운 상수 기호(constant symbols)를 선언합니다. 위 예에서 `def m : Nat := 1`은 값이 `1`인, 타입 `Nat`의 새로운 상수 `m`을 정의합니다. `#check` 명령(command)은 Lean에게 해당 대상의 타입을 보고하도록 요청합니다. Lean에서 시스템에 정보를 질의(query)하는 보조 명령(auxiliary commands)은 대개 해시 기호(hash symbol) `#`로 시작합니다. `#eval` 명령은 Lean에게 주어진 표현식을 계산(evaluate)하도록 요청합니다. 여러분도 직접 몇몇 상수를 선언하고 표현식의 타입 검사를 해 보기 바랍니다. 이렇게 새 객체를 선언하는 방식은 시스템을 실험해 보는 좋은 방법입니다.

```
variable (a b : Type)
```

단순형 이론(simple type theory)이 강력한 이유는, 이미 있는 타입들로부터 새로운 타입을 구성(build)할 수 있기 때문입니다. 예를 들어 `a`와 `b`가 타입이면, `a -> b`는 `a`에서 `b`로 가는 함수(functions)의 타입을 나타내고, `a × b`는 `a`의 원소와 `b`의 원소를 짝지은 쌍(pairs)의 타입을 나타냅니다. 이것은 _데카르트 곱(Cartesian product)_이라고도 불립니다. 여기서 ×는 유니코드 기호(Unicode symbol)라는 점에 유의하세요. 유니코드를 적절히 사용하면 가독성(legibility)이 좋아지며, 현대의 편집기(editors)들은 이를 매우 잘 지원합니다. Lean 표준 라이브러리(standard library)에서는 타입을 나타내기 위해 그리스 문자(Greek letters)를 자주 사용하고, `->`보다 더 간결한 표기로 유니코드 기호 `→`를 자주 사용합니다.

```lean
#check Nat → Nat      -- type the arrow as “\to” or "\r"
#check Nat -> Nat     -- alternative ASCII notation

#check Nat × Nat      -- type the product as "\times"
#check Prod Nat Nat   -- alternative notation

#check Nat → Nat → Nat
#check Nat → (Nat → Nat)  --  same type as above

#check Nat × Nat → Nat
#check (Nat → Nat) → Nat -- a "functional"
```
```lean
#check Nat.succ     -- Nat.succ (n : Nat) : Nat
#check (0, 1)       -- (0, 1) : Nat × Nat
#check Nat.add      -- Nat.add : Nat → Nat → Nat

#check Nat.succ 2   -- Nat.succ 2 : Nat
#check Nat.add 3    -- Nat.add 3 : Nat → Nat
#check Nat.add 5 2  -- Nat.add 5 2 : Nat
#check (5, 9).1     -- (5, 9).fst : Nat
#check (5, 9).2     -- (5, 9).snd : Nat

#eval Nat.succ 2   -- 3
#eval Nat.add 5 2  -- 7
#eval (5, 9).1     -- 5
#eval (5, 9).2     -- 9
```

다시 한 번, 여러분 스스로 몇 가지 예를 직접 시도해 보기 바랍니다.

이제 기본 문법(syntax)을 조금 살펴보겠습니다. 유니코드 화살표 `→`는 `\to`, `\r`, 또는 `\->`를 입력해서 쓸 수 있습니다. ASCII 대안 표기인 `->`를 사용할 수도 있으므로, `Nat -> Nat`와 `Nat → Nat`는 같은 의미입니다. 두 표현 모두 자연수(natural number)를 입력으로 받아 자연수를 출력으로 돌려주는 함수의 타입을 나타냅니다. 데카르트 곱을 나타내는 유니코드 기호 `×`는 `\times`로 입력합니다. 타입을 나타낼 때는 일반적으로 α, β, γ 같은 소문자 그리스 문자를 사용합니다. 이 문자들은 각각 `\a`, `\b`, `\g`로 입력할 수 있습니다.

```
variable (α β : Type) (f : α → β) (x : α) (m n : Nat) (p : Nat × Nat)
```

여기서 더 눈여겨볼 점이 몇 가지 있습니다. 첫째, 함수 `f`를 값 `x`에 적용(apply)하는 표기는 `f x`입니다. 예를 들면 `Nat.succ 2`가 그렇습니다. 둘째, 타입 식(type expressions)에서 화살표는 _오른쪽 결합(right-associative)_을 합니다. 예를 들어 `Nat.add`의 타입은 `Nat → Nat → Nat`인데, 이것은 `Nat → (Nat → Nat)`와 같습니다. 따라서 `Nat.add`는 자연수 하나를 받아, 다시 자연수 하나를 받아 자연수를 돌려주는 또 다른 함수를 반환하는 함수로 볼 수 있습니다. 타입 이론에서는 `Nat.add`를 자연수 쌍(pair)을 입력받아 자연수를 출력하는 함수로 쓰는 것보다, 일반적으로 이런 방식이 더 편리합니다. 예를 들어 이렇게 하면 `Nat.add`를 _부분 적용(partially apply)_ 할 수 있습니다. 위 예는 `Nat.add 3`의 타입이 `Nat → Nat`임을 보여 줍니다. 즉 `Nat.add 3`은 두 번째 인자(argument) `n`을 “기다리는” 함수를 반환하며, 이것은 `Nat.add 3 n`이라고 쓰는 것과 동등합니다.

이미 보았듯이 `m : Nat`와 `n : Nat`가 있으면 `(m, n)`은 `m`과 `n`의 순서쌍(ordered pair)을 나타내며, 그 타입은 `Nat × Nat`입니다. 이것은 자연수 쌍을 만드는 한 방법을 제공합니다. 반대로 `p : Nat × Nat`가 있으면 `p.1 : Nat`와 `p.2 : Nat`라고 쓸 수 있습니다. 이것은 그 두 성분(components)을 꺼내는 방법입니다.

# 객체로서의 타입(Types as objects)
%%%
tag := "types-as-objects"
%%%

Lean의 의존형 이론이 단순형 이론을 확장하는 한 가지 방식은, `Nat`나 `Bool` 같은 대상들, 즉 타입(type) 자체가 일급 시민(first-class citizens)이라는 점입니다. 다시 말해 이들 자체가 객체(objects)입니다. 그러려면 각각의 타입 역시 자기 자신의 타입을 가져야 합니다.

```lean
#check Nat
#check Bool
#check Nat → Bool
#check Nat × Bool
#check Nat → Nat
#check Nat × Nat → Nat
#check Nat → Nat → Nat
#check Nat → (Nat → Nat)
#check Nat → Nat → Bool
#check (Nat → Nat) → Nat
```

위의 각 표현식은 모두 타입 `Type`을 갖는 객체라는 것을 확인할 수 있습니다. 또한 타입을 위한 새로운 상수(constants)를 선언할 수도 있습니다.

```lean
def α : Type := Nat
def β : Type := Bool
def F : Type → Type := List
def G : Type → Type → Type := Prod

#check α        -- α : Type
#check F α      -- F α : Type
#check F Nat    -- F Nat : Type
#check G α      -- G α : Type → Type
#check G α β    -- G α β : Type
#check G α Nat  -- G α Nat : Type
```

위 예가 시사하듯이, 여러분은 이미 `Type → Type → Type` 타입을 갖는 함수의 예를 하나 본 적이 있습니다. 바로 데카르트 곱 `Prod`입니다.

```lean
def α : Type := Nat
def β : Type := Bool

#check Prod α β       -- α × β : Type
#check α × β          -- α × β : Type

#check Prod Nat Nat   -- Nat × Nat : Type
#check Nat × Nat      -- Nat × Nat : Type
```

또 다른 예를 보겠습니다. 임의의 타입 `α`가 주어졌을 때, `List α`는 타입 `α`의 원소들로 이루어진 리스트(lists)의 타입을 나타냅니다.

```lean
def α : Type := Nat

#check List α    -- List α : Type
#check List Nat  -- List Nat : Type
```

Lean의 모든 표현식이 타입을 가진다는 점을 감안하면, 자연스럽게 다음 질문이 생깁니다. 그렇다면 `Type` 자체의 타입은 무엇일까요?

```lean
#check Type      -- Type : Type 1
```

여기서 여러분은 Lean의 타입 체계(typing system)에서 가장 미묘한 측면 가운데 하나와 마주치게 됩니다. Lean의 기초 체계(underlying foundation)에는 무한한 타입 계층(hierarchy of types)이 있습니다.

```lean
#check Type     -- Type : Type 1
#check Type 1   -- Type 1 : Type 2
#check Type 2   -- Type 2 : Type 3
#check Type 3   -- Type 3 : Type 4
#check Type 4   -- Type 4 : Type 5
```

```
universe n
variable (n : Nat)
```

`Type 0`은 “작은(small)” 또는 “보통의(ordinary)” 타입들의 우주(universe)라고 생각하면 됩니다. 그러면 `Type 1`은 `Type 0`을 원소(element)로 포함하는 더 큰 타입 우주이고, `Type 2`는 다시 `Type 1`을 원소로 포함하는 더 큰 우주입니다. 이 목록은 무한합니다. 모든 자연수 `n`에 대해 `Type n`이 있습니다. `Type`은 `Type 0`의 약어(abbreviation)입니다.

```lean
#check Type
#check Type 0
```

다음 표(table)는 지금 논의한 관계를 좀 더 구체적으로 이해하는 데 도움이 됩니다. x축을 따라 이동하는 것은 우주(universe)의 변화를 나타내고, y축을 따라 이동하는 것은 때때로 “차수(degree)”라고 불리는 것의 변화를 나타냅니다.

*
 * 종(sort)
 * `Prop` (`Sort 0`)
 * `Type` (`Sort 1`)
 * `Type 1` (`Sort 2`)
 * `Type 2` (`Sort 3`)
 * ...

*
 * 타입(type)
 * `True`
 * `Bool`
 * `Nat -> Type`
 * `Type -> Type 1`
 * ...

*
 * 항(term)
 * `True.intro`
 * `true`
 * `fun n => Fin n`
 * `fun (_ : Type) => Type`
 * ...

```
universe u
variable (α : Type u)
```

하지만 몇몇 연산(operation)은 타입 우주(type universes)에 대해 _다형적(polymorphic)_이어야 합니다. 예를 들어 `List α`는 `α`가 어느 타입 우주에 속하든 상관없이 의미를 가져야 합니다. 이것이 함수 `List`의 타입 시그니처(type signature)를 설명해 줍니다.

```lean
#check List    -- List.{u} (α : Type u) : Type u
```

여기서 `u`는 타입 수준(type levels)을 가리키는 변수입니다. `#check` 명령의 출력은, `α`의 타입이 `Type u`이면 언제나 `List α`의 타입도 `Type u`라는 뜻입니다. 함수 `Prod`도 비슷하게 다형적입니다.

```lean
#check Prod    -- Prod.{u, v} (α : Type u) (β : Type v) : Type (max u v)
```

다형적 상수(polymorphic constants)를 정의하기 위해 Lean은 `universe` 명령을 사용해 우주 변수(universe variables)를 명시적으로 선언할 수 있게 합니다.

```lean
universe u

def F (α : Type u) : Type u := Prod α α

#check F    -- F.{u} (α : Type u) : Type u
```

`F`를 정의할 때 우주 매개변수(universe parameters)를 함께 적어 주면 `universe` 명령을 쓰지 않아도 됩니다.

```lean
def F.{u} (α : Type u) : Type u := Prod α α

#check F    -- F.{u} (α : Type u) : Type u
```

# 함수 추상화와 계산(Function Abstraction and Evaluation)
%%%
tag := "function-abstraction-and-evaluation"
%%%

Lean은 `fun`(또는 `λ`) 키워드(keyword)를 제공하여 다음과 같이 어떤 표현식(expression)으로부터 함수를 만들 수 있게 합니다.

```lean
#check fun (x : Nat) => x + 5   -- fun x => x + 5 : Nat → Nat
-- λ and fun mean the same thing
#check λ (x : Nat) => x + 5     -- fun x => x + 5 : Nat → Nat
```

이 예에서는 `Nat` 타입을 추론(infer)할 수 있습니다.

```lean
#check fun x => x + 5   -- fun x => x + 5 : Nat → Nat
#check λ x => x + 5     -- fun x => x + 5 : Nat → Nat
```

필요한 매개변수(parameters)를 넘겨 주면 람다 함수(lambda function)를 계산할 수 있습니다.

```lean
#eval (λ x : Nat => x + 5) 10    -- 15
```

```
variable {x : α} {t : β}
```

다른 표현식으로부터 함수를 만드는 과정은 _람다 추상화(lambda abstraction)_ 라고 합니다. `x : α`라는 변수가 있고 `t : β`라는 표현식을 구성할 수 있다고 가정합시다. 그러면 `fun (x : α) => t`, 또는 동등하게 `λ (x : α) => t`는 타입 `α → β`의 객체입니다. 이것을 `α`에서 `β`로 가는 함수로 생각하면, 임의의 값 `x`를 값 `t`로 보내는 함수라고 이해할 수 있습니다.

아래는 몇 가지 추가 예입니다.

```lean
#check fun x : Nat => fun y : Bool => if not y then x + 1 else x + 2
#check fun (x : Nat) (y : Bool) => if not y then x + 1 else x + 2
#check fun x y => if not y then x + 1 else x + 2   -- fun x y => if (!y) = true then x + 1 else x + 2 : Nat → Bool → Nat
```

Lean은 마지막 세 예를 같은 표현식으로 해석합니다. 마지막 표현식에서는 `if not y then x + 1 else x + 2`라는 식으로부터 `x`와 `y`의 타입을 추론합니다.

수학에서 흔히 나타나는 함수 연산(function operations)의 몇몇 예는 람다 추상화로 기술할 수 있습니다.

```lean
def f (n : Nat) : String := toString n
def g (s : String) : Bool := s.length > 0

#check fun x : Nat => x        -- fun x => x : Nat → Nat
#check fun x : Nat => true     -- fun x => true : Nat → Bool
#check fun x : Nat => g (f x)  -- fun x => g (f x) : Nat → Bool
#check fun x => g (f x)        -- fun x => g (f x) : Nat → Bool
```

이 표현식들이 무엇을 뜻하는지 생각해 보세요. `fun x : Nat => x`는 `Nat` 위의 항등 함수(identity function)를 나타내고, `fun x : Nat => true`는 언제나 `true`를 반환하는 상수 함수(constant function)를 나타내며, `fun x : Nat => g (f x)`는 `f`와 `g`의 합성(composition)을 나타냅니다. 일반적으로는 타입 표기(type annotation)를 생략하고 Lean에게 그것을 추론하게 둘 수 있습니다. 따라서 `fun x : Nat => g (f x)` 대신 `fun x => g (f x)`라고 쓸 수 있습니다.

함수를 매개변수(parameters)로 넘길 수도 있습니다. 이때 그 함수들에 `f`, `g`와 같은 이름을 주면 구현 안에서 그 이름으로 함수를 사용할 수 있습니다.

```lean
#check fun (g : String → Bool) (f : Nat → String) (x : Nat) => g (f x)
```

타입 자체를 매개변수로 넘길 수도 있습니다.

```lean
#check fun (α β γ : Type) (g : β → γ) (f : α → β) (x : α) => g (f x)
```

예를 들어 마지막 표현식은 세 타입 `α`, `β`, `γ`와 두 함수 `g : β → γ`, `f : α → β`를 받아, `g`와 `f`의 합성을 반환하는 함수를 나타냅니다. (이 함수의 타입을 온전히 이해하려면 아래에서 설명할 _의존 곱(dependent products)_을 이해해야 합니다.)

```
variable (α : Type) (t : β)
-- Avoid warnings
axiom whatever : α
def b : γ := whatever
```

람다 표현식의 일반형은 `fun (x : α) => t`입니다. 여기서 변수 `x`는 “묶인 변수(bound variable)”이며, 실질적으로는 자리표시자(placeholder)입니다. 그 _스코프(scope)_는 표현식 `t`를 넘어서지 않습니다. 예를 들어 `fun (b : β) (x : α) => b`에서의 변수 `b`는 앞서 선언한 상수 `b`와 아무 관련이 없습니다. 사실 이 표현식은 `fun (u : β) (z : α) => u`와 같은 함수를 나타냅니다.

형식적으로, 묶인 변수의 이름만 바꾼 정도의 차이밖에 없는 표현식들은 _알파 동치(alpha equivalent)_ 라고 하며, 같은 것으로 간주됩니다. Lean은 이 동치를 인식합니다.

```
variable (t : α → β) (s : α)
```

타입 `α → β`의 항(term) `t`를 타입 `α`의 항 `s`에 적용(apply)하면 표현식 `t s : β`를 얻는다는 점에 주목하세요. 앞의 예로 돌아가 묶인 변수의 이름을 명확하게 바꾸어 보면, 다음 표현식들의 타입은 다음과 같습니다.

```lean
#check (fun x : Nat => x) 1     -- (fun x => x) 1 : Nat
#check (fun x : Nat => true) 1  -- (fun x => true) 1 : Bool

def f (n : Nat) : String := toString n
def g (s : String) : Bool := s.length > 0

#check
  (fun (α β γ : Type) (u : β → γ) (v : α → β) (x : α) => u (v x)) Nat String Bool g f 0
```

예상대로 `(fun x : Nat => x) 1`은 타입 `Nat`를 가집니다. 실제로는 이보다 더 강한 사실이 참이어야 합니다. 즉 표현식 `(fun x : Nat => x)`를 `1`에 적용하면 값 `1`이 “반환(return)”되어야 합니다. 실제로도 그렇습니다.

```lean
#eval (fun x : Nat => x) 1     -- 1
#eval (fun x : Nat => true) 1  -- true
```

이 항(term)들이 어떻게 계산되는지는 나중에 보게 됩니다. 지금은 이것이 의존형 이론의 중요한 특징이라는 점만 기억해 두세요. 모든 항은 계산적 거동(computational behavior)을 가지며, _정규화(normalization)_ 개념을 지원합니다. 원칙적으로 같은 값으로 환원(reduce)되는 두 항은 _정의상 동등(definitionally equal)_ 하다고 불립니다. Lean의 타입 검사기(type checker)는 이들을 같은 것으로 간주하며, Lean은 이러한 동일시(identifications)를 인식하고 지원하기 위해 최선을 다합니다.

Lean은 완전한 프로그래밍 언어(complete programming language)입니다. 이 언어에는 이진 실행 파일(binary executable)을 생성하는 컴파일러(compiler)와 대화형 인터프리터(interpreter)가 있습니다. `#eval` 명령을 사용해 표현식을 실행(execute)할 수 있으며, 함수(function)를 시험해 보는 데 가장 권장되는 방식입니다.

# 정의(Definitions)
%%%
tag := "definitions"
%%%

`def` 키워드가 새로운 이름 붙은 객체(named objects)를 선언하는 중요한 방법 가운데 하나라는 점을 떠올려 봅시다.

```lean
def double (x : Nat) : Nat :=
  x + x
```

다른 프로그래밍 언어에서 함수를 본 적이 있다면, 이것은 더 익숙하게 느껴질 것입니다. `double`이라는 이름은 타입 `Nat`의 입력 매개변수 `x`를 받아 `x + x`를 결과로 내놓는 함수(function)로 정의됩니다. 따라서 반환 타입(return type)은 `Nat`입니다. 그런 다음 이 함수는 다음과 같이 호출(invoke)할 수 있습니다.

```lean
def double (x : Nat) : Nat :=
 x + x
-----
#eval double 3    -- 6
```

이 경우 `def`를 이름이 붙은 `fun`의 일종으로 생각할 수 있습니다. 다음 정의는 같은 결과를 냅니다.

```lean
def double : Nat → Nat :=
  fun x => x + x

#eval double 3    -- 6
```

Lean이 충분한 정보를 갖고 있을 때는 타입 선언(type declarations)을 생략할 수 있습니다. 타입 추론(type inference)은 Lean의 중요한 요소입니다.

```lean
def double :=
  fun (x : Nat) => x + x
```

정의의 일반형은 `def foo : α := bar`입니다. 여기서 `α`는 표현식 `bar`가 반환하는 타입입니다. Lean은 보통 타입 `α`를 추론할 수 있지만, 이를 명시적으로 적어 두는 편이 종종 좋습니다. 그러면 의도가 분명해지고, 정의 오른쪽(right-hand side)이 맞는 타입을 갖지 않을 경우 Lean이 오류(error)를 표시해 줍니다.

오른쪽 항 `bar`는 람다일 필요가 없고 어떤 표현식이든 될 수 있습니다. 따라서 `def`는 단순히 값을 이름 붙이는 데도 사용할 수 있습니다.

```lean
def pi := 3.141592654
```

`def`는 여러 입력 매개변수(input parameters)를 받을 수도 있습니다. 자연수 두 개를 더하는 함수를 하나 만들어 보겠습니다.

```lean
def add (x y : Nat) :=
  x + y

#eval add 3 2               -- 5
```

매개변수 목록(parameter list)은 다음과 같이 나누어 적을 수도 있습니다.

```lean
def double (x : Nat) : Nat :=
  x + x
-----
def add (x : Nat) (y : Nat) :=
  x + y

#eval add (double 3) (7 + 9)  -- 22
```

여기서는 `add`의 첫 번째 인자를 만들기 위해 `double` 함수를 호출했다는 점에 유의하세요.

`def` 안에서는 더 흥미로운 표현식들도 사용할 수 있습니다.

```lean
def greater (x y : Nat) :=
  if x > y then x
  else y
```

이 함수가 무엇을 할지는 아마 쉽게 짐작할 수 있을 것입니다.

다른 함수를 입력으로 받는 함수도 정의할 수 있습니다. 아래 함수는 주어진 함수를 두 번 호출하되, 첫 번째 호출의 출력을 두 번째 호출의 입력으로 넘깁니다.

```lean
def double (x : Nat) : Nat :=
 x + x
-----
def doTwice (f : Nat → Nat) (x : Nat) : Nat :=
  f (f x)

#eval doTwice double 2   -- 8
```

조금 더 추상적으로 가 보면, 타입 매개변수(type parameters)처럼 동작하는 인자도 지정할 수 있습니다.

```lean
def compose (α β γ : Type) (g : β → γ) (f : α → β) (x : α) : γ :=
  g (f x)
```

이는 `compose`가 두 함수 각각이 입력 하나만 받는 한, 임의의 두 함수를 입력 인자로 받는 함수라는 뜻입니다. 타입 대수(type algebra) `β → γ`와 `α → β`는 두 번째 함수의 출력 타입(output type)이 첫 번째 함수의 입력 타입(input type)과 일치해야 한다는 요구를 뜻합니다. 그렇지 않으면 두 함수는 합성될 수 없기 때문입니다.

또한 `compose`는 타입 `α`의 세 번째 인자를 받아, 이를 두 번째 함수(로컬 이름은 `f`)에 적용하고, 그 결과(타입 `β`)를 첫 번째 함수(로컬 이름은 `g`)의 입력으로 넘깁니다. 첫 번째 함수는 타입 `γ`를 반환하므로, 그것이 곧 `compose` 함수의 반환 타입이 됩니다.

`compose`는 임의의 타입 `α β γ`에 대해 작동한다는 점에서 매우 일반적입니다. 따라서 각 함수가 하나의 매개변수만 받고, 두 번째 함수의 출력 타입이 첫 번째 함수의 입력 타입과 일치하기만 하면, `compose`는 거의 어떤 두 함수라도 합성할 수 있습니다. 예를 들면 다음과 같습니다.

```lean
def compose (α β γ : Type) (g : β → γ) (f : α → β) (x : α) : γ :=
  g (f x)
def double (x : Nat) : Nat :=
  x + x
-----
def square (x : Nat) : Nat :=
  x * x

#eval compose Nat Nat Nat double square 3  -- 18
```

# 지역 정의(Local Definitions)
%%%
tag := "local-definitions"
%%%

```
variable (t1 : α) (t2 : β)
```

Lean은 `let` 키워드(keyword)를 사용해 “지역(local)” 정의를 도입할 수 있게 합니다. 표현식 `let a := t1; t2`는 `t2`에서 `a`가 나타나는 모든 곳을 `t1`으로 치환(replacing)한 결과와 정의상 동등합니다.

```lean
#check let y := 2 + 2; y * y   -- let y := 2 + 2; y * y : Nat
#eval  let y := 2 + 2; y * y   -- 16

def twice_double (x : Nat) : Nat :=
  let y := x + x; y * y

#eval twice_double 2   -- 16
```

```
def twice_double (x : Nat) : Nat :=
  let y := x + x; y * y

variable (x : Nat)
```

여기서 `twice_double x`는 항 `(x + x) * (x + x)`와 정의상 동등합니다.

여러 `let` 문(statement)을 이어 붙이면 복수의 대입(assignments)을 결합할 수 있습니다.

```lean
#check let y := 2 + 2; let z := y + y; z * z
#eval  let y := 2 + 2; let z := y + y; z * z   -- 64
```

줄바꿈(line break)을 사용하면 `;`를 생략할 수도 있습니다.

```lean
def t (x : Nat) : Nat :=
  let y := x + x
  y * y
```

```
variable (t1 : α) (t2 : β)
```

표현식 `let a := t1; t2`의 의미가 `(fun a => t2) t1`의 의미와 매우 비슷하다는 점에 주목하세요. 하지만 둘은 동일하지 않습니다. 첫 번째 표현식에서는 `t2` 안의 모든 `a`를 `t1`의 구문적 약어(syntactic abbreviation)로 생각해야 합니다. 두 번째 표현식에서는 `a`가 변수이며, 표현식 `fun a => t2`는 `a`의 값과 무관하게 독립적으로 의미를 가져야 합니다. `let` 구성(construct)은 더 강력한 약어 기제이며, `let a := t1; t2` 형태의 표현식 가운데 `(fun a => t2) t1`의 형태로는 표현할 수 없는 것들도 있습니다. 연습문제로, 왜 아래에서 `foo`의 정의는 타입 검사를 통과하지만 `bar`의 정의는 통과하지 않는지 이해해 보세요.

```lean
def foo := let a := Nat; fun x : a => x + 2
/*-
  def bar := (fun a => fun x : a => x + 2) Nat
-/
```

# 변수와 섹션(Variables and Sections)
%%%
tag := "variables-and-sections"
%%%

다음 세 함수 정의를 생각해 봅시다.

```lean
def compose (α β γ : Type) (g : β → γ) (f : α → β) (x : α) : γ :=
  g (f x)

def doTwice (α : Type) (h : α → α) (x : α) : α :=
  h (h x)

def doThrice (α : Type) (h : α → α) (x : α) : α :=
  h (h (h x))
```

Lean은 이런 선언(declarations)을 더 간결하게 보이도록 `variable` 명령을 제공합니다.

```lean
variable (α β γ : Type)

def compose (g : β → γ) (f : α → β) (x : α) : γ :=
  g (f x)

def doTwice (h : α → α) (x : α) : α :=
  h (h x)

def doThrice (h : α → α) (x : α) : α :=
  h (h (h x))
```

`Type`뿐 아니라 임의의 타입의 변수도 선언할 수 있습니다.

```lean
variable (α β γ : Type)
variable (g : β → γ) (f : α → β) (h : α → α)
variable (x : α)

def compose := g (f x)
def doTwice := h (h x)
def doThrice := h (h (h x))

#print compose
#print doTwice
#print doThrice
```

출력을 보면, 이 세 그룹의 정의는 정확히 같은 효과를 낸다는 것을 알 수 있습니다.

`variable` 명령은, 이름으로 참조되는 선언된 변수들을 정의 내부에 묶인 변수(bound variables)로 삽입하라고 Lean에 지시합니다. Lean은 어떤 변수가 정의 안에서 명시적(explicit)으로 또는 암묵적(implicit)으로 사용되는지 충분히 영리하게 판단합니다. 따라서 정의를 작성할 때 `α`, `β`, `γ`, `g`, `f`, `h`, `x`를 고정된 객체들처럼 다루고, 정의를 위한 추상화(abstraction)는 Lean이 자동으로 수행하게 둘 수 있습니다.

이렇게 선언된 변수는 작업 중인 파일의 끝까지 스코프(scope)에 남아 있습니다. 하지만 때로는 변수의 스코프를 제한하는 것이 유용합니다. 이를 위해 Lean은 `section`이라는 개념을 제공합니다.

```lean
section useful
  variable (α β γ : Type)
  variable (g : β → γ) (f : α → β) (h : α → α)
  variable (x : α)

  def compose := g (f x)
  def doTwice := h (h x)
  def doThrice := h (h (h x))
end useful
```

섹션(section)이 닫히면 변수들은 스코프를 벗어나므로 더 이상 참조할 수 없습니다.

섹션 안의 줄은 반드시 들여쓸 필요가 없습니다. 또한 섹션에 이름을 붙일 필요도 없어서, 익명 `section` / `end` 쌍을 사용할 수도 있습니다. 하지만 이름을 붙였다면 동일한 이름으로 닫아야 합니다. 섹션은 중첩(nested)될 수도 있어서, 새 변수를 점진적으로 선언할 수 있습니다.

# 이름공간(Namespaces)
%%%
tag := "namespaces"
%%%

Lean은 정의(definitions)들을 중첩되고 계층적인 _이름공간(namespace)_으로 묶을 수 있게 해 줍니다.

```lean
namespace Foo
  def a : Nat := 5
  def f (x : Nat) : Nat := x + 7

  def fa : Nat := f a
  def ffa : Nat := f (f a)

  #check a
  #check f
  #check fa
  #check ffa
  #check Foo.fa
end Foo

-- #check a  -- error
-- #check f  -- error
#check Foo.a
#check Foo.f
#check Foo.fa
#check Foo.ffa

open Foo

#check a
#check f
#check fa
#check Foo.fa
```

지금 `Foo`이름공간(namespace) 안에서 작업한다고 선언하면, 그 안에서 선언되는 모든 식별자(identifier)는 접두사(prefix) `Foo.`를 포함하는 전체 이름(full name)을 갖습니다. 이름공간 내부에서는 더 짧은 이름(shorter names)으로 식별자를 참조할 수 있지만, 이름공간을 벗어나면 더 긴 이름을 사용해야 합니다. `section`과 달리 이름공간은 반드시 이름이 있어야 합니다. 루트 수준(root level)에는 오직 하나의 익명 이름공간만 있습니다.

`open` 명령은 짧은 이름들을 현재 문맥(current context)으로 가져옵니다. 모듈(module)을 import할 때는, 그 모듈이 포함하는 하나 이상의 이름공간을 열어 짧은 식별자(short identifiers)에 접근하고 싶을 때가 많습니다. 하지만 경우에 따라서는, 예를 들어 다른 이름공간의 식별자와 충돌(conflict)할 수 있을 때, 이 정보를 완전 수식 이름(fully qualified name)으로 보호된 상태로 남겨 두고 싶을 수도 있습니다. 따라서 이름공간은 작업 환경에서 이름들을 관리하는 방법을 제공합니다.

예를 들어 Lean은 리스트(lists)에 관한 정의와 정리(theorems)를 `List`이름공간에 묶어 둡니다.

```lean
#check List.nil
#check List.cons
#check List.map
```

`open List` 명령을 사용하면 더 짧은 이름을 사용할 수 있습니다.

```lean
open List

#check nil
#check cons
#check map
```

섹션과 마찬가지로 이름공간도 중첩될 수 있습니다.

```lean
namespace Foo
  def a : Nat := 5
  def f (x : Nat) : Nat := x + 7

  def fa : Nat := f a

  namespace Bar
    def ffa : Nat := f (f a)

    #check fa
    #check ffa
  end Bar

  #check fa
  #check Bar.ffa
end Foo

#check Foo.fa
#check Foo.Bar.ffa

open Foo

#check fa
#check Bar.ffa
```

닫힌 이름공간은 나중에, 심지어 다른 파일(file)에서도 다시 열 수 있습니다.

```lean
namespace Foo
  def a : Nat := 5
  def f (x : Nat) : Nat := x + 7

  def fa : Nat := f a
end Foo

#check Foo.a
#check Foo.f

namespace Foo
  def ffa : Nat := f (f a)
end Foo
```

섹션과 마찬가지로, 중첩된 이름공간은 열린 순서의 역순으로 닫아야 합니다. 이름공간과 섹션은 서로 다른 목적을 가집니다. 이름공간은 데이터를 조직(organize)하고, 섹션은 정의에 삽입될 변수를 선언합니다. 섹션은 `set_option`, `open` 같은 명령의 스코프를 한정하는 데에도 유용합니다.

하지만 많은 점에서 `namespace ... end` 블록은 `section ... end` 블록과 같은 방식으로 동작합니다. 특히 이름공간 안에서 `variable` 명령을 사용하면 그 스코프는 해당 이름공간으로 제한됩니다. 마찬가지로 이름공간 안에서 `open` 명령을 사용하면, 이름공간이 닫힐 때 그 효과도 사라집니다.

# 의존형 이론을 의존형이게 만드는 것은 무엇인가?(What makes dependent type theory dependent?)
%%%
tag := "what-makes-dependent-type-theory-dependent"
%%%

```
variable (α : Type) (n : Nat)
```

짧게 말하면, 타입(types)이 매개변수(parameters)에 의존(depend)할 수 있기 때문입니다. 여러분은 이미 그 좋은 예를 하나 보았습니다. 타입 `List α`는 인자(argument) `α`에 의존하며, 바로 이 의존성이 `List Nat`와 `List Bool`을 구별합니다. 또 다른 예로 `Vector α n`을 생각해 봅시다. 이것은 길이(length) `n`을 갖는, `α`의 원소들로 이루어진 벡터(vectors)의 타입입니다. 이 타입은 두 개의 매개변수에 의존합니다. 벡터 원소의 타입 `α : Type`과 벡터의 길이 `n : Nat`입니다.

```
def cons (α : Type) (a : α) (as : List α) : List α :=
  List.cons a as
variable (α : Type) (a : α) (as : List α)
```

리스트의 맨 앞(head)에 새 원소를 삽입하는 함수 `cons`를 작성하고 싶다고 합시다. 그렇다면 `cons`는 어떤 타입을 가져야 할까요? 이런 함수는 _다형적(polymorphic)_ 입니다. `Nat`, `Bool`, 혹은 임의의 타입 `α`에 대한 `cons` 함수가 같은 방식으로 동작하리라고 기대하기 때문입니다. 따라서 타입 자체를 `cons`의 첫 번째 인자로 두는 것이 자연스럽습니다. 그러면 임의의 타입 `α`에 대해 `cons α`는 타입 `α`의 리스트에 대한 삽입 함수가 됩니다. 다시 말해 모든 `α`에 대해 `cons α`는 원소 `a : α`와 리스트 `as : List α`를 받아 새로운 리스트를 반환하는 함수이며, 따라서 `cons α a as : List α`를 얻습니다.

`cons α`가 타입 `α → List α → List α`를 가져야 한다는 것은 분명합니다. 하지만 `cons` 자체는 어떤 타입을 가져야 할까요? 첫 번째 추측은 `Type → α → List α → List α`일 수 있지만, 곰곰이 생각해 보면 이것은 말이 되지 않습니다. 이 표현식의 `α`는 아무것도 가리키지 않기 때문입니다. 반면 실제로는 그것이 타입 `Type`을 갖는 첫 번째 인자를 가리켜야 합니다. 다시 말해 함수의 첫 번째 인자가 `α : Type`이라고 _가정하면_, 그 다음 두 원소의 타입은 각각 `α`와 `List α`입니다. 이 타입들은 첫 번째 인자 `α`에 따라 달라집니다.

```lean
def cons (α : Type) (a : α) (as : List α) : List α :=
  List.cons a as

#check cons Nat        -- cons Nat : Nat → List Nat → List Nat
#check cons Bool       -- cons Bool : Bool → List Bool → List Bool
#check cons            -- cons (α : Type) (a : α) (as : List α) : List α
```

```
variable (α : Type) (β : α → Type) (a : α) (f : (a : α) → β a)
```

이것은 _의존 함수 타입(dependent function type)_ 또는 _의존 화살표 타입(dependent arrow type)_의 한 예입니다. `α : Type`과 `β : α → Type`이 주어졌다고 합시다. 이때 `β`를 `α` 위의 타입 족(family of types)이라고 생각하면, 즉 각 `a : α`에 대해 타입 `β a`가 하나씩 있다고 생각하면, 타입 `(a : α) → β a`는 각 `a : α`에 대해 `f a`가 `β a`의 원소가 되는 함수 `f`의 타입을 나타냅니다. 다시 말해 `f`가 반환하는 값의 타입(type)이 입력(input)에 의존합니다.

```
variable (α : Type) (β : Type) (a : α) (f : (a : α) → β a)
```

`β : Type`인 임의의 표현식 `β`에 대해 `(a : α) → β`가 항상 의미를 가진다는 점에 주목하세요. `β`의 값이 `a`에 의존할 때(예를 들어 앞 문단의 `β a`처럼), `(a : α) → β`는 의존 함수 타입을 나타냅니다. 반대로 `β`가 `a`에 의존하지 않을 때는 `(a : α) → β`는 단순히 `α → β`와 다르지 않습니다. 실제로 의존형 이론(dependent type theory)과 Lean에서 `α → β`는 `β`가 `a`에 의존하지 않을 때 `(a : α) → β`의 표기법(notation)에 불과합니다.

리스트 예제로 돌아가서, 아래 `List` 함수들의 타입을 `#check` 명령으로 살펴볼 수 있습니다. `@` 기호와 둥근 괄호(round braces) 및 중괄호(curly braces)의 차이는 곧 설명하겠습니다.

```lean
#check @List.cons    -- @List.cons : {α : Type u_1} → α → List α → List α
#check @List.nil     -- @List.nil : {α : Type u_1} → List α
#check @List.length  -- @List.length : {α : Type u_1} → List α → Nat
#check @List.append  -- @List.append : {α : Type u_1} → List α → List α → List α
```

```
variable (α : Type) (β : α → Type) (a : α) (b : β a)
```

의존 함수 타입 `(a : α) → β a`가 `β`가 `a`에 의존하도록 허용함으로써 함수 타입 `α → β`의 개념을 일반화하듯이, 의존 데카르트 곱 타입(dependent Cartesian product type) `(a : α) × β a`는 같은 방식으로 데카르트 곱 `α × β`를 일반화합니다. 의존 곱(dependent products)은 _시그마 타입(sigma types)_이라고도 하며, `Σ a : α, β a`라고 쓸 수도 있습니다. 의존 쌍(dependent pair)을 만들 때는 `⟨a, b⟩` 또는 `Sigma.mk a b`를 사용할 수 있습니다. 문자 `⟨`, `⟩`는 각각 `\langle`, `\rangle` 또는 `\<`, `\>`로 입력할 수 있습니다.

```lean
universe u v

def f (α : Type u) (β : α → Type v) (a : α) (b : β a) : (a : α) × β a :=
  ⟨a, b⟩

def g (α : Type u) (β : α → Type v) (a : α) (b : β a) : Σ a : α, β a :=
  Sigma.mk a b

def h1 (x : Nat) : Nat :=
  (f Type (fun α => α) Nat x).2

#eval h1 5 -- 5

def h2 (x : Nat) : Nat :=
  (g Type (fun α => α) Nat x).2

#eval h2 5 -- 5
```

위의 함수 `f`와 `g`는 같은 함수를 나타냅니다.

# 암묵적 인자(Implicit Arguments)
%%%
tag := "implicit-arguments"
%%%

리스트가 다음과 같이 구현되어 있다고 가정합시다.

```lean
universe u
def Lst (α : Type u) : Type u := List α
def Lst.cons (α : Type u) (a : α) (as : Lst α) : Lst α := List.cons a as
def Lst.nil (α : Type u) : Lst α := List.nil
def Lst.append (α : Type u) (as bs : Lst α) : Lst α := List.append as bs
-----
#check Lst          -- Lst.{u} (α : Type u) : Type u
#check Lst.cons     -- Lst.cons.{u} (α : Type u) (a : α) (as : Lst α) : Lst α
#check Lst.nil      -- Lst.nil.{u} (α : Type u) : Lst α
#check Lst.append   -- Lst.append.{u} (α : Type u) (as bs : Lst α) : Lst α
```

그러면 다음과 같이 `Nat` 리스트를 구성할 수 있습니다.

```lean
universe u
def Lst (α : Type u) : Type u := List α
def Lst.cons (α : Type u) (a : α) (as : Lst α) : Lst α := List.cons a as
def Lst.nil (α : Type u) : Lst α := List.nil
def Lst.append (α : Type u) (as bs : Lst α) : Lst α := List.append as bs
-----
#check Lst.cons Nat 0 (Lst.nil Nat)

def as : Lst Nat := Lst.nil Nat
def bs : Lst Nat := Lst.cons Nat 5 (Lst.nil Nat)

#check Lst.append Nat as bs
```

```
def Lst (α : Type u) : Type u := List α
variable (α : Type)
```

생성자(constructors)들이 타입들에 대해 다형적(polymorphic)이기 때문에, 타입 `Nat`을 인자로 여러 번 반복해서 넣어 주어야 합니다. 하지만 이 정보는 중복(redundant)입니다. 예를 들어 `Lst.cons Nat 5 (Lst.nil Nat)`에서 인자 `α`는 두 번째 인자 `5`가 타입 `Nat`를 갖는다는 사실로부터 추론할 수 있습니다. 마찬가지로 `Lst.nil Nat`의 인자도 그 표현식 자체의 다른 부분이 아니라, 그것이 `Lst.cons`의 인자로 전달된다는 사실로부터 추론할 수 있습니다. `Lst.cons`는 그 위치에서 타입 `Lst α`의 원소를 기대하기 때문입니다.

이것은 의존형 이론의 핵심 특징입니다. 항(term)들은 많은 정보를 담고 있고, 그 가운데 일부는 문맥(context)으로부터 자주 추론할 수 있습니다. Lean에서는 밑줄 `_`을 사용해 시스템이 그 정보를 자동으로 채우도록 지시합니다. 이것이 “암묵적 인자(implicit argument)”입니다.

```lean
universe u
def Lst (α : Type u) : Type u := List α
def Lst.cons (α : Type u) (a : α) (as : Lst α) : Lst α := List.cons a as
def Lst.nil (α : Type u) : Lst α := List.nil
def Lst.append (α : Type u) (as bs : Lst α) : Lst α := List.append as bs
#check Lst
#check Lst.cons
#check Lst.nil
#check Lst.append
-----
#check Lst.cons _ 0 (Lst.nil _)

def as : Lst Nat := Lst.nil _
def bs : Lst Nat := Lst.cons _ 5 (Lst.nil _)

#check Lst.append _ as bs -- Lst.append Nat as bs : Lst Nat
```

하지만 이렇게 밑줄을 계속 입력하는 것 역시 번거롭습니다. 함수가 문맥으로부터 대체로 추론 가능한 인자를 받을 때, Lean은 이 인자를 기본적으로 암묵적(implicit)으로 남겨 두라고 지정할 수 있게 합니다. 이를 위해서는 해당 인자들을 다음과 같이 중괄호(curly braces) 안에 넣습니다.

```lean
universe u
def Lst (α : Type u) : Type u := List α

def Lst.cons {α : Type u} (a : α) (as : Lst α) : Lst α := List.cons a as
def Lst.nil {α : Type u} : Lst α := List.nil
def Lst.append {α : Type u} (as bs : Lst α) : Lst α := List.append as bs

#check Lst.cons 0 Lst.nil

def as : Lst Nat := Lst.nil
def bs : Lst Nat := Lst.cons 5 Lst.nil

#check Lst.append as bs
```

달라진 것은 변수 선언에서 `α : Type u`를 감싼 중괄호뿐입니다. 이 장치는 함수 정의(function definitions)에도 사용할 수 있습니다.

```lean
universe u
def ident {α : Type u} (x : α) := x
```

`ident`의 타입을 확인할 때는, 그 시그니처(signature)가 곧바로 표시되는 것을 피하기 위해 괄호로 감싸야 합니다.

```lean
universe u
def ident {α : Type u} (x : α) := x
---------
#check (ident)       -- ident : ?m.22 → ?m.22
#check ident 1       -- ident 1 : Nat
#check ident "hello" -- ident "hello" : String
#check @ident        -- @ident : {α : Type u_1} → α → α
```

이렇게 하면 `ident`의 첫 번째 인자가 암묵적이 됩니다. 표기상(notationally)으로는 타입 명세(specification)를 숨기므로, `ident`가 마치 임의의 타입의 인자 하나만 받는 것처럼 보입니다. 실제로 표준 라이브러리에서는 `id` 함수가 정확히 이런 방식으로 정의되어 있습니다. 여기서는 이름 충돌(clash of names)을 피하기 위해 비전통적인 이름을 택했을 뿐입니다.

변수는 `variable` 명령으로 선언될 때도 암묵적으로 지정할 수 있습니다.

```lean
universe u

section
  variable {α : Type u}
  variable (x : α)
  def ident := x
end

#check ident
#check ident 4
#check ident "hello"
```

여기서의 `ident` 정의는 위의 정의와 같은 효과를 냅니다.

Lean에는 암묵적 인자를 구체화(instantiating)하는 매우 복잡한 메커니즘(mechanisms)이 있으며, 나중에 우리는 이를 사용해 함수 타입, 술어(predicates), 심지어 증명(proofs)까지 추론할 수 있음을 보게 됩니다. 항(term) 안의 이러한 “구멍(holes)” 또는 “자리표시자(placeholders)”를 채우는 과정을 흔히 _정교화(elaboration)_ 라고 부릅니다. 암묵적 인자가 있다는 것은 때때로 어떤 표현식의 의미를 정확히 확정하기에 정보가 충분하지 않을 수 있음을 뜻합니다. `id`나 `List.nil` 같은 표현식은 서로 다른 문맥에서 서로 다른 의미를 취할 수 있기 때문에 _다형적(polymorphic)_이라고 말합니다.

```
variable (T : Type) (e : T)
```

표현식 `e`의 타입 `T`는 언제나 `(e : T)`라고 써서 지정할 수 있습니다. 이는 Lean의 정교화기(elaborator)에게, 암묵적 인자를 해소(resolve)하려 할 때 `T`를 `e`의 타입으로 사용하라고 지시합니다. 아래 두 번째 예 쌍에서는 이 메커니즘을 이용해 표현식 `id`와 `List.nil`의 원하는 타입을 지정하고 있습니다.

```lean
#check (List.nil)             -- [] : List ?m.2
#check (id)                   -- id : ?m.1 → ?m.1

#check (List.nil : List Nat)  -- [] : List Nat
#check (id : Nat → Nat)       -- id : Nat → Nat
```

Lean에서 숫자 리터럴(numerals)은 다중 정의(overloaded)되어 있지만, 그 타입을 추론할 수 없는 경우 Lean은 기본값(default)으로 그것이 자연수라고 가정합니다. 따라서 아래 첫 두 `#check` 명령의 표현식은 같은 방식으로 정교화(elaborated)되며, 세 번째 `#check` 명령은 `2`를 정수(integer)로 해석합니다.

```lean
#check 2            -- 2 : Nat
#check (2 : Nat)    -- 2 : Nat
#check (2 : Int)    -- 2 : Int
```

```
variable (foo : {α : Type} → α → β)
```

하지만 때로는 어떤 함수의 인자를 암묵적이라고 선언해 두었는데, 이제는 그 인자를 명시적(explicit)으로 주고 싶을 수도 있습니다. `foo`가 그런 함수라면, `@foo`라는 표기(notation)는 모든 인자를 명시적으로 만든 동일한 함수를 나타냅니다.

```lean
#check @id        -- @id : {α : Sort u_1} → α → α
#check @id Nat    -- id : Nat → Nat
#check @id Bool   -- id : Bool → Bool

#check @id Nat 1     -- id 1 : Nat
#check @id Bool true -- id true : Bool
```

이제 첫 번째 `#check` 명령이 자리표시자(placeholders)를 삽입하지 않은 채 식별자 `id`의 타입을 준다는 점에 주목하세요. 더 나아가 출력은 첫 번째 인자가 암묵적임을 보여 줍니다.
