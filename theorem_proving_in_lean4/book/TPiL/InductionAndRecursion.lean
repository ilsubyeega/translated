import VersoManual
import TPiL.Examples

open Verso.Genre
open Verso.Genre.Manual hiding tactic
open TPiL

#doc (Manual) "귀납과 재귀(Induction and Recursion)" =>
%%%
tag := "induction-and-recursion"
%%%

앞 장에서 우리는 귀납 정의(inductive definitions)가 Lean에서 새로운 타입을 도입하는 강력한 수단이라는 것을 보았습니다. 또한 생성자(constructor)와 재귀자(recursor)는 이런 타입들 위에서 함수를 정의하는 유일한 수단이기도 합니다. 명제-타입 대응(propositions-as-types correspondence) 아래에서 보면, 이것은 귀납(induction)이 곧 가장 근본적인 증명 방법이라는 뜻입니다.

Lean은 재귀 함수(recursive functions)를 정의하고, 패턴 매칭(pattern matching)을 수행하고, 귀납적 증명(inductive proofs)을 작성하는 자연스러운 방법들을 제공합니다. 사용자는 함수가 만족해야 할 방정식(equations)을 나열하여 함수를 정의할 수 있고, 정리의 경우는 발생할 수 있는 여러 경우를 어떻게 처리할지 지정하는 방식으로 증명할 수 있습니다. 이 설명들은 내부적으로는 방정식 컴파일러(equation compiler)라 부를 절차를 통해 원시 재귀자(primitive recursors)로 “컴파일”됩니다. 방정식 컴파일러는 신뢰 코드 기반(trusted code base)의 일부는 아니며, 그 출력은 커널(kernel)에 의해 독립적으로 검증되는 항(term)들입니다.

# 패턴 매칭(Pattern Matching)
%%%
tag := "pattern-matching"
%%%

패턴(pattern)의 해석은 컴파일 과정의 첫 단계입니다. 우리는 `casesOn` 재귀자를 사용하여 귀납적으로 정의된 타입의 생성자들에 따라 경우를 나누어 함수를 정의하고 정리를 증명할 수 있다는 것을 보았습니다. 하지만 복잡한 정의는 중첩된 `casesOn`을 여러 번 사용하게 되며, 이런 정의는 읽고 이해하기가 어려울 수 있습니다. 패턴 매칭은 함수형 프로그래밍 언어 사용자에게 익숙하면서도 더 편리한 접근을 제공합니다.

```lean
open Nat
variable (x : Nat)
```

자연수의 귀납적 타입을 생각해 봅시다. 모든 자연수는 `zero`이거나 `succ x` 꼴이므로, 자연수에서 임의의 타입으로 가는 함수를 정의할 때 이 두 경우에서의 값을 지정하면 됩니다.

```lean
set_option linter.unusedVariables false

open Nat

def sub1 : Nat → Nat
  | zero   => zero
  | succ x => x

def isZero : Nat → Bool
  | zero   => true
  | succ x => false
```

이 함수들을 정의하는 데 사용한 방정식들은 정의적으로(definitionally) 성립합니다.

```lean
open Nat

def sub1 : Nat → Nat
  | zero   => zero
  | succ x => x

def isZero : Nat → Bool
  | zero   => true
  | succ x => false

example : sub1 0 = 0 := rfl
example (x : Nat) : sub1 (succ x) = x := rfl

example : isZero 0 = true := rfl
example (x : Nat) : isZero (succ x) = false := rfl

example : sub1 7 = 6 := rfl
example (x : Nat) : isZero (x + 3) = false := rfl
```

`zero`와 `succ` 대신 더 익숙한 표기를 쓸 수도 있습니다.

```lean
set_option linter.unusedVariables false

def sub1 : Nat → Nat
  | 0     => 0
  | x + 1 => x

def isZero : Nat → Bool
  | 0     => true
  | x + 1 => false
```

덧셈과 `0` 표기에는 `[match_pattern]` 속성이 부여되어 있기 때문에, 패턴 매칭에 사용할 수 있습니다. Lean은 생성자 `zero`와 `succ`가 드러날 때까지 이런 식들을 정규화(normalize)할 뿐입니다.

패턴 매칭은 곱 타입(products)이나 옵션 타입(option types)처럼 어떤 귀납적 타입에도 사용할 수 있습니다.

```lean
def swap : α × β → β × α
  | (a, b) => (b, a)

def foo : Nat × Nat → Nat
  | (m, n) => m + n

def bar : Option Nat → Nat
  | some n => n + 1
  | none   => 0
```

여기서는 함수 정의뿐 아니라, 경우에 따른 증명(proof by cases)을 수행하는 데에도 패턴 매칭을 사용합니다.

```lean
namespace Hidden

def not : Bool → Bool
  | true  => false
  | false => true

theorem not_not : ∀ (b : Bool), not (not b) = b
  | true  => show not (not true) = true from rfl
  | false => show not (not false) = false from rfl

end Hidden
```

패턴 매칭은 귀납적으로 정의된 명제(inductively defined propositions)를 분해(destruct)하는 데에도 사용할 수 있습니다.

```lean
example (p q : Prop) : p ∧ q → q ∧ p
  | And.intro h₁ h₂ => And.intro h₂ h₁

example (p q : Prop) : p ∨ q → q ∨ p
  | Or.inl hp => Or.inr hp
  | Or.inr hq => Or.inl hq
```

이는 논리 연결사(logical connectives)를 사용한 가설을 간결하게 풀어내는(unpack) 방법을 제공합니다.

지금까지의 예에서는 모두 한 번의 경우 나눔(case distinction)만 수행했습니다. 하지만 더 흥미로운 점은, 패턴 안에 중첩된 생성자(nested constructors)를 넣을 수 있다는 것입니다. 다음 예를 보세요.

```lean
def sub2 : Nat → Nat
  | 0     => 0
  | 1     => 0
  | x + 2 => x
```

방정식 컴파일러는 먼저 입력이 `zero`인지, 아니면 `succ x` 꼴인지를 기준으로 나눕니다. 그다음 다시 `x`가 `zero`인지 `succ x`인지에 대해 경우를 나눕니다. 컴파일러는 주어진 패턴들로부터 필요한 경우 나눔을 스스로 결정하며, 패턴이 모든 경우를 다 포괄하지 못하면 오류를 냅니다. 여기서도 산술 표기(arithmetic notation)를 사용할 수 있습니다. 어느 경우든 정의 방정식은 정의적으로 성립합니다.

```lean
def sub2 : Nat → Nat
  | 0   => 0
  | 1   => 0
  | x+2 => x

example : sub2 0 = 0 := rfl
example : sub2 1 = 0 := rfl
example : sub2 (x+2) = x := rfl

example : sub2 5 = 3 := rfl
```

```lean
def sub2 : Nat → Nat
  | 0     => 0
  | 1     => 0
  | x + 2 => x
```

`#print sub2`를 입력하면 이 함수가 재귀자(recursor)들로 어떻게 컴파일되었는지 볼 수 있습니다. Lean은 `sub2`가 내부 보조 함수 `sub2.match_1`을 사용해 정의되었다고 알려 줄 텐데, 그 함수도 출력해 볼 수 있습니다. Lean은 `match` 식을 컴파일할 때 이런 보조 함수들을 사용합니다. 실제로 위 정의는 다음처럼 확장된 것으로 볼 수 있습니다.

```lean
def sub2 : Nat → Nat :=
  fun x =>
    match x with
    | 0     => 0
    | 1     => 0
    | x + 2 => x
```

다음은 중첩 패턴 매칭(nested pattern matching)의 예를 더 보여 줍니다.

```lean
set_option linter.unusedVariables false

example (p q : α → Prop) :
        (∃ x, p x ∨ q x) →
        (∃ x, p x) ∨ (∃ x, q x)
  | Exists.intro x (Or.inl px) => Or.inl (Exists.intro x px)
  | Exists.intro x (Or.inr qx) => Or.inr (Exists.intro x qx)

def foo : Nat × Nat → Nat
  | (0, n)     => 0
  | (m+1, 0)   => 1
  | (m+1, n+1) => 2
```

방정식 컴파일러는 여러 인자(arguments)를 순차적으로 처리할 수 있습니다. 예를 들어 위 예는 두 인자의 함수로 정의하는 편이 더 자연스럽습니다.

```lean
set_option linter.unusedVariables false

def foo : Nat → Nat → Nat
  | 0,     n     => 0
  | m + 1, 0     => 1
  | m + 1, n + 1 => 2
```

또 다른 예는 다음과 같습니다.

```lean
set_option linter.unusedVariables false

def bar : List Nat → List Nat → Nat
  | [],      []      => 0
  | a :: as, []      => a
  | [],      b :: bs => b
  | a :: as, b :: bs => a + b
```

패턴은 쉼표로 구분된다는 점에 주목하세요.

다음 예들에서는 다른 패턴이 함께 주어져 있더라도, 실제 분할(split)은 첫 번째 인자에 대해서만 일어납니다.

```lean
set_option linter.unusedVariables false
namespace Hidden

def and : Bool → Bool → Bool
  | true,  a => a
  | false, _ => false

def or : Bool → Bool → Bool
  | true,  _ => true
  | false, a => a

def cond : Bool → α → α → α
  | true,  x, y => x
  | false, x, y => y

end Hidden
```

정의에서 어떤 인자의 값이 필요 없으면 밑줄 `_`을 사용할 수도 있습니다. 이 밑줄은 와일드카드 패턴(wildcard pattern) 또는 익명 변수(anonymous variable)라고 부릅니다. 방정식 컴파일러 바깥에서의 사용과 달리, 여기에서 밑줄은 암시적 인자(implicit argument)를 뜻하지 않습니다. 와일드카드를 위해 밑줄을 쓰는 방식은 함수형 프로그래밍 언어에서 흔하며, Lean도 그 표기를 채택합니다. [와일드카드와 겹치는 패턴(Wildcards and Overlapping Patterns)] 절에서는 와일드카드 개념을 더 자세히 설명하고, [도달 불가능 패턴(Inaccessible Patterns)] 절에서는 패턴 안에서 암시적 인자를 어떻게 사용할 수 있는지도 설명합니다.

```lean
set_option linter.unusedVariables false

def tail : List α → List α
  | []      => []
  | a :: as => as
```

[귀납적 타입(Inductive Types)] 장에서 설명했듯, 귀납적 자료형(inductive data types)은 매개변수(parameters)에 의존할 수 있습니다. 다음 예는 패턴 매칭을 이용해 `tail` 함수를 정의합니다. 인자 `α : Type u`는 매개변수이므로 패턴 매칭에 참여하지 않으며, 이를 나타내기 위해 콜론 앞에 옵니다. Lean은 매개변수를 콜론 뒤에 두는 것도 허용하지만, 그 경우 해당 매개변수에 대해 패턴 매칭을 하려면 명시적인 `match`가 필요합니다.

```lean
set_option linter.unusedVariables false

def tail1 {α : Type u} : List α → List α
  | []      => []
  | a :: as => as

def tail2 : {α : Type u} → List α → List α
  | α, []      => []
  | α, a :: as => as
```

이 두 예에서 매개변수 `α`의 위치는 다르지만, 두 경우 모두 `α`는 경우 나눔에 참여하지 않는다는 점에서 동일하게 취급됩니다.

Lean은 더 복잡한 형태의 패턴 매칭도 처리할 수 있습니다. 특히 의존 타입(dependent types)의 인자들이 여러 경우 사이에 추가 제약(constraints)을 만들어 내는 경우가 그렇습니다. 이런 종류의 의존 패턴 매칭(dependent pattern matching)은 [의존 패턴 매칭(Dependent Pattern Matching)] 절에서 살펴봅니다.

# 와일드카드와 겹치는 패턴(Wildcards and Overlapping Patterns)
%%%
tag := "wildcards-and-overlapping-patterns"
%%%

앞 절의 예 가운데 하나를 다시 봅시다.

```lean
set_option linter.unusedVariables false

def foo : Nat → Nat → Nat
  | 0,     n     => 0
  | m + 1, 0     => 1
  | m + 1, n + 1 => 2
```

이를 다른 방식으로 제시하면 다음과 같습니다.

```lean
set_option linter.unusedVariables false

def foo : Nat → Nat → Nat
  | 0, n => 0
  | m, 0 => 1
  | m, n => 2
```

두 번째 제시에서는 패턴들이 서로 겹칩니다(overlap). 예를 들어 인자쌍 `0, 0`은 세 가지 경우 모두와 맞습니다. 하지만 Lean은 적용 가능한 첫 번째 방정식(first applicable equation)을 사용하여 이 모호성을 처리합니다. 따라서 이 예에서는 전체 결과가 동일합니다. 특히 다음 방정식들이 정의적으로 성립합니다.

```lean
def foo : Nat → Nat → Nat
  | 0, n => 0
  | m, 0 => 1
  | m, n => 2

example : foo 0       0       = 0 := rfl
example : foo 0       (n + 1) = 0 := rfl
example : foo (m + 1) 0       = 1 := rfl
example : foo (m + 1) (n + 1) = 2 := rfl
```

`m`, `n`의 값이 필요하지 않으므로 와일드카드 패턴을 사용할 수도 있습니다.

```lean
def foo : Nat → Nat → Nat
  | 0, _ => 0
  | _, 0 => 1
  | _, _ => 2
```

이 정의도 앞의 정의와 동일한 정의적 항등식(definitional identities)을 만족함을 확인할 수 있습니다.

```lean
variable (α : Type u) (a : α)
```

일부 함수형 프로그래밍 언어는 불완전 패턴(incomplete patterns)을 지원합니다. 이런 언어에서 인터프리터는 빠진 경우들에 대해 예외(exception)를 일으키거나 임의의 값을 반환합니다. Lean에서는 `Inhabited` 타입 클래스를 사용해 “임의의 값을 돌려주는” 방식과 비슷한 효과를 흉내 낼 수 있습니다. 대략적으로 `Inhabited α`의 원소는 `α`에 어떤 원소가 하나 있다는 증인입니다. [타입 클래스(Type Classes)] 장에서 보겠지만, Lean은 적절한 기초 타입(base types)이 점유형(inhabited)이라고 지시받을 수 있고, 그로부터 다른 구성된 타입들도 점유형임을 자동 추론할 수 있습니다. 이를 바탕으로 표준 라이브러리는 모든 점유형 타입의 기본 원소(default element) `default`를 제공합니다.

또한 `Option α` 타입을 사용하여 불완전 패턴을 흉내 낼 수도 있습니다. 아이디어는 지정된 패턴들에 대해서는 `some a`를 반환하고, 빠진 경우들에 대해서는 `none`을 반환하는 것입니다. 다음 예는 두 접근을 모두 보여 줍니다.

```lean
def f1 : Nat → Nat → Nat
  | 0, _  => 1
  | _, 0  => 2
  | _, _  => default

example : f1 0     0     = 1       := rfl
example : f1 0     (a+1) = 1       := rfl
example : f1 (a+1) 0     = 2       := rfl
example : f1 (a+1) (b+1) = default := rfl

def f2 : Nat → Nat → Option Nat
  | 0, _  => some 1
  | _, 0  => some 2
  | _, _  => none

example : f2 0     0     = some 1 := rfl
example : f2 0     (a+1) = some 1 := rfl
example : f2 (a+1) 0     = some 2 := rfl
example : f2 (a+1) (b+1) = none   := rfl
```

방정식 컴파일러는 매우 영리해서, 다음 정의에서 어느 경우를 빠뜨리면 오류 메시지로 무엇이 다뤄지지 않았는지 알려 줍니다.

```lean
def bar : Nat → List Nat → Bool → Nat
  | 0,   _,      false => 0
  | 0,   b :: _, _     => b
  | 0,   [],     true  => 7
  | a+1, [],     false => a
  | a+1, [],     true  => a + 1
  | a+1, b :: _, _     => a + b
```

또 적절한 상황에서는 `casesOn` 대신 `if ... then ... else`를 사용하기도 합니다.

```lean
set_option pp.proofs true

def foo : Char → Nat
  | 'A' => 1
  | 'B' => 2
  | _   => 3

#print foo.match_1
```

# 구조적 재귀와 귀납(Structural Recursion and Induction)
%%%
tag := "structural-recursion-and-induction"
%%%

방정식 컴파일러가 강력한 이유는 재귀 정의(recursive definitions)도 지원하기 때문입니다. 다음 세 절에서는 각각 다음을 설명합니다.

- 구조적 재귀(structurally recursive definitions)
- 잘기초 재귀(well-founded recursive definitions)
- 상호 재귀(mutually recursive definitions)

일반적으로 방정식 컴파일러는 다음 형태의 입력을 처리합니다.

```text
def foo (a : α) : (b : β) → γ
  | [patterns₁] => t₁
  ...
  | [patternsₙ] => tₙ
```

여기서 `(a : α)`는 매개변수(parameters)의 열이고, `(b : β)`는 패턴 매칭이 일어나는 인자(arguments)의 열이며, `γ`는 `a`와 `b`에 의존할 수 있는 임의의 타입입니다. 각 줄에는 `β`의 각 원소에 대해 하나씩, 동일한 개수의 패턴이 있어야 합니다. 앞에서 보았듯 패턴은 변수(variable), 다른 패턴들에 적용된 생성자(constructor), 혹은 그런 형태로 정규화되는 식(expression)입니다. 이때 비생성자(non-constructors)는 `[match_pattern]` 속성으로 표시되어 있어야 합니다. 생성자가 나타나면 경우 나눔이 일어나고, 생성자의 인자들은 지정된 변수들로 표현됩니다. [의존 패턴 매칭(Dependent Pattern Matching)] 절에서는, 어떤 경우에는 식이 타입 검사(type check)를 통과하기 위해 특정 형태로 강제된다는 것을 보게 될 것입니다. 하지만 그런 식은 실제 패턴 매칭에서 역할을 하지 않습니다. 이런 것들을 바로 그 이유 때문에 도달 불가능 패턴(inaccessible patterns)이라 부릅니다. 다만 지금 이 절에서는 그것들을 사용할 필요가 없습니다.

앞 절에서 보았듯 `t₁, ..., tₙ`은 매개변수 `a`와 해당 패턴이 도입한 변수들을 자유롭게 사용할 수 있습니다. 재귀와 귀납을 가능하게 하는 것은, 이 항들이 오른쪽에서도 `foo`에 대한 재귀 호출(recursive calls)을 포함할 수 있다는 점입니다. 이 절에서는 구조적 재귀를 다룹니다. 이는 `=>` 오른쪽에 나타나는 `foo`의 인자(arguments)가 왼쪽 패턴들의 부분항(subterms)인 경우입니다. 아이디어는 이 인자들이 구조적으로 더 작으며(structurally smaller), 따라서 귀납적 타입 안에서 더 이른 단계에서 나타난다는 것입니다. 다음은 지난 장의 구조적 재귀 예들을 방정식 컴파일러 방식으로 다시 정의한 것입니다.

```lean
open Nat

def add : Nat → Nat → Nat
  | m, zero   => m
  | m, succ n => succ (add m n)

theorem add_zero (m : Nat)   : add m zero = m := rfl
theorem add_succ (m n : Nat) : add m (succ n) = succ (add m n) := rfl

theorem zero_add : ∀ n, add zero n = n
  | zero   => rfl
  | succ n => congrArg succ (zero_add n)

def mul : Nat → Nat → Nat
  | n, zero   => zero
  | n, succ m => add (mul n m) n
```

`zero_add`의 증명은 Lean에서 귀납 증명이 실제로 재귀의 한 형태임을 잘 보여 줍니다.

위 예는 `add`의 정의 방정식이 정의적으로 성립함을 보여 주며, `mul`도 마찬가지입니다. 방정식 컴파일러는 가능한 한 이런 성질이 성립하도록 노력하며, 단순한 구조적 귀납에서는 일반적으로 그렇습니다. 그러나 다른 상황에서는 환원(reductions)이 정의적으로가 아니라 명제적으로(propositionally)만 성립합니다. 즉 그것들은 명시적으로 적용해야 하는 등식 정리(equational theorems)입니다. 방정식 컴파일러는 이런 정리들도 내부적으로 생성합니다. 사용자가 직접 쓰도록 만든 것은 아니고, 대신 `simp` 전술이 필요할 때 그것들을 사용하도록 구성되어 있습니다. 다음 `zero_add` 증명은 바로 그런 방식으로 작동합니다.

```lean
open Nat

def add : Nat → Nat → Nat
  | m, zero   => m
  | m, succ n => succ (add m n)

theorem zero_add : ∀ n, add zero n = n
  | zero   => by simp [add]
  | succ n => by simp [add, zero_add]
```

패턴 매칭에 의한 정의와 마찬가지로, 구조적 재귀나 귀납의 매개변수(parameters)도 콜론 앞에 올 수 있습니다. 이런 매개변수들은 정의가 처리되기 전에 단순히 국소 문맥(local context)에 추가됩니다. 예를 들어 덧셈 정의는 다음처럼도 쓸 수 있습니다.

```lean
open Nat

def add (m : Nat) : Nat → Nat
  | zero   => m
  | succ n => succ (add m n)
```

또 `match`를 사용하여 같은 예를 다음처럼 쓸 수도 있습니다.

```lean
open Nat

def add (m n : Nat) : Nat :=
  match n with
  | zero   => m
  | succ n => succ (add m n)
```

구조적 재귀의 더 흥미로운 예로는 피보나치 함수 `fib`가 있습니다.

```lean
def fib : Nat → Nat
  | 0   => 1
  | 1   => 1
  | n+2 => fib (n+1) + fib n

example : fib 0 = 1 := rfl
example : fib 1 = 1 := rfl
example : fib (n + 2) = fib (n + 1) + fib n := rfl
example : fib 7 = 21 := rfl
```

```lean
variable (n : Nat)
open Nat
```

여기서 `fib`의 `n + 2`에서의 값(이는 정의적으로 `succ (succ n)`과 같습니다)은 `n + 1`에서의 값(정의적으로 `succ n`)과 `n`에서의 값으로 정의됩니다. 하지만 이것은 피보나치 수를 계산하는 데 악명 높은 비효율적 방법입니다. 실행 시간은 `n`에 대해 지수적(exponential)입니다. 다음은 더 나은 방법입니다.

```lean
def fibFast (n : Nat) : Nat :=
  (loop n).2
where
  loop : Nat → Nat × Nat
    | 0   => (0, 1)
    | n+1 => let p := loop n; (p.2, p.1 + p.2)

#eval fibFast 100 -- 573147844013817084101
```

같은 정의를 `where` 대신 `let rec`로 쓰면 다음과 같습니다.

```lean
def fibFast (n : Nat) : Nat :=
  let rec loop : Nat → Nat × Nat
    | 0   => (0, 1)
    | n+1 => let p := loop n; (p.2, p.1 + p.2)
  (loop n).2
```

두 경우 모두 Lean은 보조 함수 `fibFast.loop`를 생성합니다.

구조적 재귀를 처리하기 위해 방정식 컴파일러는 값들의 전체 과거(course-of-values) 재귀를 사용합니다. 이를 위해 각 귀납 타입과 함께 자동 생성되는 상수 `below`와 `brecOn`을 사용합니다. 작동 방식을 대략 이해하려면 `Nat.below`와 `Nat.brecOn`의 타입을 살펴보면 됩니다.

```lean
variable (C : Nat → Type u)

#check (@Nat.below C : Nat → Type u)
#reduce @Nat.below C (3 : Nat)
#check (@Nat.brecOn C : (n : Nat) → ((n : Nat) → @Nat.below C n → C n) → C n)
```

```lean
variable (C : Nat → Type u) (n : Nat)
```

타입 `@Nat.below C (3 : Nat)`는 `C 0`, `C 1`, `C 2`의 원소들을 저장하는 데이터 구조(data structure)입니다. 값들의 전체 과거 재귀(course-of-values recursion)는 `Nat.brecOn`으로 구현됩니다. 이것은 타입 `(n : Nat) → C n`의 의존 함수가 특정 입력 `n`에서 갖는 값을, `@Nat.below C n`의 원소로 주어지는 모든 이전 값(previous values)을 바탕으로 정의할 수 있게 해 줍니다.

전체 과거 재귀의 사용은, 방정식 컴파일러가 함수의 종료(termination)를 커널에 정당화하는 데 사용하는 기법들 가운데 하나입니다. 이것은 코드 생성기(code generator)에는 영향을 주지 않습니다. 코드 생성기는 다른 함수형 언어 컴파일러와 마찬가지로 재귀 함수를 컴파일합니다. `#eval fib <n>`은 `<n>`에 대해 지수 시간이 걸린다는 점을 기억하세요. 반면 `#reduce fib <n>`은 `brecOn` 구성에 기반한, 커널로 전달된 정의를 사용하므로 효율적입니다.

```lean
def fib : Nat → Nat
  | 0   => 1
  | 1   => 1
  | n+2 => fib (n+1) + fib n

-- 느림:
-- #eval fib 50
-- 빠름:
#reduce fib 50

#print fib
```

또 다른 좋은 재귀 정의의 예는 리스트 덧붙이기 함수 `append`입니다.

```lean
def append : List α → List α → List α
  | [],    bs => bs
  | a::as, bs => a :: append as bs

example : append [1, 2, 3] [4, 5] = [1, 2, 3, 4, 5] := rfl
```

다음 예도 있습니다. 첫 번째 리스트와 두 번째 리스트의 원소들을 각각 더하다가, 둘 중 하나가 먼저 끝나면 멈춥니다.

```lean
def listAdd [Add α] : List α → List α → List α
  | [],      _       => []
  | _,       []      => []
  | a :: as, b :: bs => (a + b) :: listAdd as bs

#eval listAdd [1, 2, 3] [4, 5, 6, 6, 9, 10] -- [5, 7, 9]
```

아래 연습문제에서 이런 예들을 직접 더 실험해 보길 권합니다.

# 국소 재귀 선언(Local recursive declarations)
%%%
tag := "local-recursive-declarations"
%%%

`let rec` 키워드를 사용하여 국소 재귀 선언(local recursive declarations)을 정의할 수 있습니다.

```lean
def replicate (n : Nat) (a : α) : List α :=
  let rec loop : Nat → List α → List α
    | 0,   as => as
    | n+1, as => loop n (a::as)
  loop n []

#check @replicate.loop -- @replicate.loop : {α : Type u_1} → α → Nat → List α → List α
```

Lean은 각 `let rec`마다 보조 선언(auxiliary declaration)을 하나 생성합니다. 위 예에서는 `replicate` 안의 `let rec loop`에 대해 `replicate.loop`를 만들었습니다. Lean은 `let rec` 선언 안에 나타나는 모든 국소 변수(local variable)를 추가 매개변수(additional parameters)로 붙여 선언을 “닫는다(close)”는 점에 유의하세요. 이 예에서는 국소 변수 `a`가 `let rec loop` 안에 등장합니다.

`let rec`는 전술 모드(tactic mode)에서도, 귀납 증명(proofs by induction)을 구성할 때에도 사용할 수 있습니다.

```lean
def replicate (n : Nat) (a : α) : List α :=
  let rec loop : Nat → List α → List α
    | 0,   as => as
    | n+1, as => loop n (a::as)
  loop n []

theorem length_replicate (n : Nat) (a : α) :
    (replicate n a).length = n := by
  let rec aux (n : Nat) (as : List α) :
      (replicate.loop a n as).length = n + as.length := by
    match n with
    | 0   => simp [replicate.loop]
    | n+1 => simp +arith [replicate.loop, aux n]
  exact aux n []
```

정의 뒤에 `where` 절을 사용하여 보조 재귀 선언을 도입할 수도 있습니다. Lean은 이를 `let rec`로 바꿔 줍니다.

```lean
def replicate (n : Nat) (a : α) : List α :=
  loop n []
where
  loop : Nat → List α → List α
    | 0,   as => as
    | n+1, as => loop n (a::as)

theorem length_replicate (n : Nat) (a : α) :
    (replicate n a).length = n := by
  exact aux n []
where
  aux (n : Nat) (as : List α) :
      (replicate.loop a n as).length = n + as.length := by
    match n with
    | 0   => simp [replicate.loop]
    | n+1 => simp +arith [replicate.loop, aux n]
```

# 잘기초 재귀와 귀납(Well-Founded Recursion and Induction)
%%%
tag := "well-founded-recursion-and-induction"
%%%

구조적 재귀를 사용할 수 없을 때는 잘기초 재귀(well-founded recursion)를 통해 종료를 증명할 수 있습니다. 이를 위해서는 잘기초 관계(well-founded relation)와, 각 재귀 호출이 그 관계에 대해 감소(decreasing)한다는 증명이 필요합니다. 의존형 이론은 이런 잘기초 재귀를 부호화(encode)하고 정당화(justify)할 만큼 충분히 강력합니다. 어떻게 작동하는지 이해하기 위해 먼저 필요한 논리적 배경(logical background)부터 시작합시다.

```lean
variable (α : Type u) (a : α) (r : α → α → Prop)
```

Lean 표준 라이브러리는 두 술어(predicate) `Acc r a`와 `WellFounded r`를 정의합니다. 여기서 `r`은 타입 `α` 위의 이항 관계(binary relation)이고, `a`는 `α`의 원소입니다.

```lean
variable (α : Sort u)
variable (r : α → α → Prop)

#check (Acc r : α → Prop)
#check (WellFounded r : Prop)
```

첫 번째 술어 `Acc`는 귀납적으로 정의된 술어입니다. 그 정의에 따르면 `Acc r x`는 `∀ y, r y x → Acc r y`와 동치입니다. `r y x`를 일종의 순서 관계(order relation) `y ≺ x`라고 생각하면, `Acc r x`는 `x`가 아래쪽에서 접근 가능(accessible from below)하다는 뜻입니다. 즉 `x`의 모든 선행자(predecessors)가 접근 가능하다는 말입니다. 특히 선행자가 전혀 없는 원소는 자동으로 접근 가능합니다. 따라서 어떤 타입 `α`가 주어지면, 그 접근 가능한 원소 각각에 대해 먼저 모든 선행자에 값을 할당한 뒤 재귀적으로 값을 할당할 수 있어야 합니다.

관계 `r`이 잘기초임을 나타내는 `WellFounded r`는 정확히 “해당 타입의 모든 원소가 접근 가능하다”는 뜻입니다. 위의 관찰에 따라, `r`가 타입 `α` 위의 잘기초 관계라면 `r`에 대한 잘기초 재귀 원리가 있어야 합니다. 그리고 실제로 그렇습니다. 표준 라이브러리는 바로 그 목적의 `WellFounded.fix`를 정의합니다.

```lean
noncomputable
def f {α : Sort u}
    (r : α → α → Prop)
    (h : WellFounded r)
    (C : α → Sort v)
    (F : (x : α) → ((y : α) → r y x → C y) → C x) :
    (x : α) → C x :=
WellFounded.fix h F
```

여기에는 많은 등장인물이 나오지만, 첫 번째 묶음은 이미 익숙합니다. 타입 `α`, 관계 `r`, 그리고 `r`가 잘기초라는 가정 `h`입니다. 변수 `C`는 재귀 정의의 동기(motive)를 나타냅니다. 각 `x : α`에 대해 `C x`의 원소를 하나 구성하고 싶은 것입니다. 함수 `F`는 이를 위한 귀납적 레시피(inductive recipe)를 제공합니다. 즉 `x`의 각 선행자 `y`에 대해 `C y`의 원소들이 주어졌을 때 `C x`의 원소를 어떻게 만들지를 말해 줍니다.

```lean
variable {x y : α} (C : α → Sort v) (r : α → α → Prop)
```

`WellFounded.fix`는 귀납 원리(induction principle)로도 똑같이 잘 작동합니다. 즉 `≺`가 잘기초이고 `∀ x, C x`를 증명하고 싶다면, 임의의 `x`에 대해 `∀ y, r y x → C y`를 가정했을 때 `C x`를 보이는 것으로 충분합니다.

위 예에서 `noncomputable` 수식자를 사용한 이유는 현재 코드 생성기가 `WellFounded.fix`를 직접 지원하지 않기 때문입니다. `WellFounded.fix`는 Lean이 함수의 종료를 정당화하는 또 다른 도구입니다.

Lean은 자연수 위의 보통 순서 `<`가 잘기초라는 것을 알고 있습니다. 또한 사전식 순서(lexicographic order)처럼, 이미 알고 있는 잘기초 순서들로부터 새로운 잘기초 순서를 만드는 여러 방법도 알고 있습니다.

다음은 표준 라이브러리에 들어 있는 자연수 나눗셈(division)의 정의와 본질적으로 같은 정의입니다.

```lean
open Nat

theorem div_lemma {x y : Nat} : 0 < y ∧ y ≤ x → x - y < x :=
  fun h => sub_lt (Nat.lt_of_lt_of_le h.left h.right) h.left

def div.F (x : Nat) (f : (x₁ : Nat) → x₁ < x → Nat → Nat) (y : Nat) : Nat :=
  if h : 0 < y ∧ y ≤ x then
    f (x - y) (div_lemma h) y + 1
  else
    zero

noncomputable def div := WellFounded.fix (measure id).wf div.F

#reduce div 8 2 -- 4
```

이 정의는 다소 난해합니다. 여기서 재귀는 `x`에 대해 일어나며, `div.F x f : Nat → Nat`는 고정된 `x`에 대한 “`y`로 나누기” 함수입니다. `div.F`의 두 번째 인자인 재귀 레시피 `f`는, `x`보다 작은 모든 값 `x₁`에 대한 “`y`로 나누기” 함수를 돌려주어야 한다는 점을 기억해야 합니다.

정교화기(elaborator)는 이런 정의를 더 편하게 만들도록 설계되어 있습니다. 다음처럼 써도 받아들입니다.

```lean
def div (x y : Nat) : Nat :=
  if h : 0 < y ∧ y ≤ x then
    have : x - y < x := Nat.sub_lt (Nat.lt_of_lt_of_le h.1 h.2) h.1
    div (x - y) y + 1
  else
    0
```

Lean은 재귀 정의를 만나면 먼저 구조적 재귀를 시도하고, 그것이 실패할 때에만 잘기초 재귀로 넘어갑니다. Lean은 재귀 호출이 더 작아짐을 보이기 위해 `decreasing_tactic` 전술을 사용합니다. 위 예의 보조 명제 `x - y < x`는 이 전술을 위한 힌트(hint)로 보면 됩니다.

`div`의 정의 방정식은 정의적으로는 성립하지 않지만, `unfold` 전술을 사용해 `div`를 펼칠(unfold) 수는 있습니다. 여기서는 어느 `div` 호출을 펼칠지 고르기 위해 `conv`를 사용합니다.

```lean
def div (x y : Nat) : Nat :=
 if h : 0 < y ∧ y ≤ x then
   have : x - y < x := Nat.sub_lt (Nat.lt_of_lt_of_le h.1 h.2) h.1
   div (x - y) y + 1
 else
   0

example (x y : Nat) :
    div x y =
    if 0 < y ∧ y ≤ x then
      div (x - y) y + 1
    else 0 := by
  conv => lhs; unfold div
  rfl

example (x y : Nat) (h : 0 < y ∧ y ≤ x) :
    div x y = div (x - y) y + 1 := by
  conv => lhs; unfold div
  simp [h]
```

다음 예도 비슷합니다. 자연수를 0과 1의 리스트로 표현된 이진 표기(binary expression)로 바꿉니다. 재귀 호출이 감소한다는 증거를 제공해야 하는데, 여기서는 `sorry`를 사용했습니다. `sorry`가 들어 있어도 인터프리터가 함수를 계산하는 데에는 문제가 없지만, 이런 항(term)이 들어 있을 때는 `#eval` 대신 `#eval!`를 사용해야 합니다.

```lean
def natToBin : Nat → List Nat
  | 0     => [0]
  | 1     => [1]
  | n + 2 =>
    have : (n + 2) / 2 < n + 2 := sorry
    natToBin ((n + 2) / 2) ++ [n % 2]

#eval! natToBin 1234567
```

마지막 예로, Ackermann 함수는 자연수 위 사전식 순서의 잘기초성에 의해 직접 정의할 수 있다는 점을 보겠습니다. `termination_by` 절은 Lean에게 사전식 순서(lexicographic order)를 사용하라고 지시합니다. 이 절은 실제로 함수 인자들을 `Nat × Nat` 타입의 원소로 보내고, Lean은 타입클래스 추론을 통해 `WellFoundedRelation (Nat × Nat)`의 원소를 합성합니다.

```lean
def ack : Nat → Nat → Nat
  | 0,   y   => y+1
  | x+1, 0   => ack x 1
  | x+1, y+1 => ack x (ack (x+1) y)
termination_by x y => (x, y)
```

많은 경우 Lean은 적절한 사전식 순서를 자동으로 찾아낼 수 있습니다. Ackermann 함수도 그런 경우이므로 `termination_by` 절은 사실 선택 사항입니다.

```lean
def ack : Nat → Nat → Nat
  | 0,   y   => y+1
  | x+1, 0   => ack x 1
  | x+1, y+1 => ack x (ack (x+1) y)
```

```lean
variable {α : Type u} {β : Type v}
```

위 예에서 사전식 순서가 사용되는 이유는 `WellFoundedRelation (α × β)` 인스턴스가 사전식 순서를 사용하기 때문입니다. Lean은 다음 인스턴스도 정의합니다.

```lean
instance (priority := low) [SizeOf α] : WellFoundedRelation α :=
  sizeOfWFRel
```

다음 예에서는 `as.size - i`가 재귀 호출에서 감소한다는 것을 보임으로써 종료를 증명합니다.

```lean
def takeWhile (p : α → Bool) (as : Array α) : Array α :=
  go 0 #[]
where
  go (i : Nat) (r : Array α) : Array α :=
    if h : i < as.size then
      let a := as[i]
      if p a then
        go (i+1) (r.push a)
      else
        r
    else
      r
  termination_by as.size - i
```

여기서는 보조 함수 `go`가 재귀적이지, `takeWhile` 자체는 재귀적이지 않다는 점에 주목하세요. 다시 말해 Lean은 이런 패턴도 자동으로 인식할 수 있으므로 `termination_by` 절은 사실 없어도 됩니다.

```lean
def takeWhile (p : α → Bool) (as : Array α) : Array α :=
  go 0 #[]
where
  go (i : Nat) (r : Array α) : Array α :=
    if h : i < as.size then
      let a := as[i]
      if p a then
        go (i+1) (r.push a)
      else
        r
    else
      r
```

기본적으로 Lean은 재귀 호출이 감소함을 보이기 위해 `decreasing_tactic`을 사용합니다. `decreasing_by` 수식자는 사용자가 직접 전술을 제공할 수 있게 해 줍니다. 다음이 그 예입니다.

```lean
theorem div_lemma {x y : Nat} : 0 < y ∧ y ≤ x → x - y < x :=
  fun ⟨ypos, ylex⟩ => Nat.sub_lt (Nat.lt_of_lt_of_le ypos ylex) ypos

def div (x y : Nat) : Nat :=
  if h : 0 < y ∧ y ≤ x then
    div (x - y) y + 1
  else
    0
decreasing_by apply div_lemma; assumption
```

`decreasing_by`는 `termination_by`를 대체하는 것이 아니라 보완(complement)한다는 점에 유의하세요. `termination_by`는 사용할 잘기초 관계를 지정하는 데 쓰이고, `decreasing_by`는 재귀 호출이 감소함을 보여 줄 나만의 전술을 제공하는 데 쓰입니다. 다음 예에서는 두 가지를 모두 사용합니다.

```lean
def ack : Nat → Nat → Nat
  | 0,   y   => y+1
  | x+1, 0   => ack x 1
  | x+1, y+1 => ack x (ack (x+1) y)
termination_by x y => (x, y)
decreasing_by
  all_goals simp_wf
  · apply Prod.Lex.left; simp +arith
  · apply Prod.Lex.right; simp +arith
  · apply Prod.Lex.left; simp +arith
```

또한 `decreasing_by sorry`를 사용하여 “이 함수는 종료한다”고 Lean에게 그냥 믿어 달라고(trust us) 할 수도 있습니다.

```lean
def natToBin : Nat → List Nat
  | 0     => [0]
  | 1     => [1]
  | n + 2 => natToBin ((n + 2) / 2) ++ [n % 2]
decreasing_by sorry

#eval! natToBin 1234567
```

하지만 `sorry`를 사용하는 것은 새로운 공리(new axiom)를 도입하는 것과 같으므로 피해야 한다는 점을 기억하세요. 다음 예에서는 `sorry`를 사용해 `False`를 증명했습니다. `#print axioms unsound`를 실행하면 `unsound`가 `sorry`를 구현하는 데 쓰인 부정합한 공리(unsound axiom) `sorryAx`에 의존한다는 것을 볼 수 있습니다.

```lean
def unsound (x : Nat) : False :=
  unsound (x + 1)
decreasing_by sorry

#check unsound 0
-- `unsound 0`은 `False`의 증명입니다

#print axioms unsound -- 'unsound' depends on axioms: [sorryAx]
```

```lean
variable {α : Type w} {β  : Type u} {γ : Type v} {G : Prop}
```

요약하면 다음과 같습니다.

- `termination_by`가 없으면, 가능할 경우 어떤 인자(argument)를 선택한 뒤 그 타입에 대한 잘기초 관계를 타입클래스 추론으로 합성하여 사용합니다.
- `termination_by`가 지정되면, 함수 인자들을 어떤 타입 `α`의 원소로 보내고, 다시 타입클래스 추론을 사용합니다. `β × γ`에 대한 기본 인스턴스가 `β`, `γ`의 잘기초 관계들에 기반한 사전식 순서라는 점을 기억하세요.
- `Nat`에 대한 기본 잘기초 관계 인스턴스는 `(· < ·)`입니다.
- 기본적으로는 `decreasing_tactic`이 선택된 잘기초 관계에 대해 재귀 호출이 더 작음을 보이는 데 사용됩니다. 이 전술이 실패하면 오류 메시지에 남은 목표 `... |- G`가 표시됩니다. `decreasing_tactic`은 `assumption`을 사용하므로, 목표 `G`를 증명하는 `have` 식을 힌트로 추가할 수도 있습니다. 또는 `decreasing_by`를 사용하여 사용자 전술을 제공할 수 있습니다.

# 함수적 귀납(Functional Induction)
%%%
tag := "functional-induction"
%%%

Lean은 재귀 함수(recursive functions)에 대해 맞춤형 귀납 원리(bespoke induction principles)를 생성합니다. 이 귀납 원리들은 자료형(datatype)의 구조가 아니라 함수 정의의 재귀 구조(recursive structure)를 따릅니다. 함수에 대한 증명은 보통 함수 자체의 재귀 구조를 따르는 편이 자연스럽기 때문에, 이러한 귀납 원리는 함수 관련 명제를 더 편리하게 증명하게 해 줍니다.

예를 들어 `ack`의 함수적 귀납 원리를 사용하여 결과가 항상 `0`보다 크다는 사실을 증명하면, `ack`의 패턴 매치 각 팔(arm)마다 하나의 경우가 생깁니다.

```lean
def ack : Nat → Nat → Nat
  | 0,   y   => y+1
  | x+1, 0   => ack x 1
  | x+1, y+1 => ack x (ack (x+1) y)

theorem ack_gt_zero : ack n m > 0 := by
  fun_induction ack with
  | case1 y =>
    simp
  | case2 x ih =>
    exact ih
  | case3 x y ih1 ih2 =>
    simp [ack, *]
```

`case1`에서 목표는 다음과 같습니다.

```text
case case1
y : Nat
⊢ y + 1 > 0
```

여기서 목표 속 `y + 1`은 `ack`의 첫 번째 경우가 반환하는 값에 대응합니다.

`case2`에서는 목표가 다음과 같습니다.

```text
case case2
x : Nat
ih : ack x 1 > 0
⊢ ack x 1 > 0
```

목표 속 `ack x 1`은 `ack`을 패턴 변수 `x + 1`, `0`에 적용했을 때 두 번째 경우가 반환하는 값에 대응합니다. 이 항은 자동으로 우변(right-hand side)으로 단순화됩니다. 그리고 귀납 가정 `ih : ack x 1 > 0`은 바로 이 경우의 재귀 호출에 대응하므로 정확히 우리가 필요한 답입니다.

`case3`에서는 목표가 다음과 같습니다.

```text
case case3
x : Nat
y : Nat
ih1 : ack (x + 1) y > 0
ih2 : ack x (ack (x + 1) y) > 0
⊢ ack x (ack (x + 1) y) > 0
```

목표 속 `ack x (ack (x + 1) y)`는 `ack`의 세 번째 경우에서, `ack`을 `x + 1`, `y + 1`에 적용했을 때 반환되는 값입니다. 귀납 가정 `ih1`, `ih2`는 각각 재귀 호출들에 대응하며, `ih1`은 중첩 재귀 호출(nested recursive call)에 해당합니다. 다시 말해 귀납 가정이 딱 맞게 주어집니다.

`fun_induction ack`를 사용하면 목표와 귀납 가정들이 `ack`의 재귀 구조에 맞게 생성됩니다. 따라서 증명은 한 줄로도 쓸 수 있습니다.

```lean
def ack : Nat → Nat → Nat
  | 0,   y   => y+1
  | x+1, 0   => ack x 1
  | x+1, y+1 => ack x (ack (x+1) y)

theorem ack_gt_zero : ack n m > 0 := by
  fun_induction ack <;> simp [*, ack]
```

`cases` 전술에 대응하는 `fun_cases` 전술도 있습니다. 이것은 함수의 제어 흐름(control flow)의 각 분기(branch)에 대해 경우를 하나씩 만들어 줍니다. `fun_cases`와 `fun_induction`은 둘 다, 실제로 택하지 않은 경로(path)를 배제하는 가정(assumptions)도 함께 제공합니다.

다음 함수 `f`는 다섯 개 불리언의 논리합(five-way Boolean disjunction)을 나타냅니다.

```lean
def f : Bool → Bool → Bool → Bool → Bool → Bool
  | true, _, _, _ , _ => true
  | _, true, _, _ , _ => true
  | _, _, true, _ , _ => true
  | _, _, _, true, _  => true
  | _, _, _, _, x  => x
```

이 함수가 논리합이라는 것을 증명하려면, 마지막 경우에서는 앞선 인자들 가운데 어느 것도 `true`가 아니라는 정보가 필요합니다. 이 정보는 전술이 자동으로 제공합니다.

```lean
def f : Bool → Bool → Bool → Bool → Bool → Bool
  | true, _, _, _ , _ => true
  | _, true, _, _ , _ => true
  | _, _, true, _ , _ => true
  | _, _, _, true, _  => true
  | _, _, _, _, x  => x

theorem f_or : f b1 b2 b3 b4 b5 = (b1 || b2 || b3 || b4 || b5) := by
  fun_cases f
  all_goals sorry
```

각 경우에는 앞선 경우들을 배제하는 가정이 포함됩니다.

```text
case case1
b2 : Bool
b3 : Bool
b4 : Bool
b5 : Bool
⊢ true = (true || b2 || b3 || b4 || b5)

case case2
b1 : Bool
b3 : Bool
b4 : Bool
b5 : Bool
x✝ : b1 = true → False
⊢ true = (b1 || true || b3 || b4 || b5)

case case3
b1 : Bool
b2 : Bool
b4 : Bool
b5 : Bool
x✝¹ : b1 = true → False
x✝ : b2 = true → False
⊢ true = (b1 || b2 || true || b4 || b5)

case case4
b1 : Bool
b2 : Bool
b3 : Bool
b5 : Bool
x✝² : b1 = true → False
x✝¹ : b2 = true → False
x✝ : b3 = true → False
⊢ true = (b1 || b2 || b3 || true || b5)

case case5
b1 : Bool
b2 : Bool
b3 : Bool
b4 : Bool
b5 : Bool
x✝³ : b1 = true → False
x✝² : b2 = true → False
x✝¹ : b3 = true → False
x✝ : b4 = true → False
⊢ b5 = (b1 || b2 || b3 || b4 || b5)
```

가정과 목표를 함께 단순화하는 `simp_all` 전술은 이 모든 경우를 처리할 수 있습니다.

```lean
def f : Bool → Bool → Bool → Bool → Bool → Bool
  | true, _, _, _ , _ => true
  | _, true, _, _ , _ => true
  | _, _, true, _ , _ => true
  | _, _, _, true, _  => true
  | _, _, _, _, x  => x

theorem f_or : f b1 b2 b3 b4 b5 = (b1 || b2 || b3 || b4 || b5) := by
  fun_cases f <;> simp_all
```

# 상호 재귀(Mutual Recursion)
%%%
tag := "mutual-recursion"
%%%

Lean은 상호 재귀 정의(mutual recursive definitions)도 지원합니다. 문법은 상호 귀납 타입(mutual inductive types)의 문법과 비슷합니다. 다음은 한 예입니다.

```lean
mutual
  def even : Nat → Bool
    | 0   => true
    | n+1 => odd n

  def odd : Nat → Bool
    | 0   => false
    | n+1 => even n
end

example : even (a + 1) = odd a := by
  simp [even]

example : odd (a + 1) = even a := by
  simp [odd]

theorem even_eq_not_odd : ∀ a, even a = not (odd a) := by
  intro a; induction a
  . simp [even, odd]
  . simp [even, odd, *]
```

이것이 상호 정의인 이유는 `even`이 `odd`를 통해 재귀적으로 정의되고, `odd`는 다시 `even`을 통해 정의되기 때문입니다. 내부적으로는 이것이 하나의 재귀 정의로 컴파일됩니다. 내부 함수는 입력으로 합 타입(sum type)의 원소를 받습니다. 즉 `even`의 입력이거나 `odd`의 입력입니다. 그리고 그 입력에 맞는 출력을 돌려줍니다. 이 함수를 정의하기 위해 Lean은 적절한 잘기초 측도(well-founded measure)를 사용합니다. 이런 내부 사항은 사용자에게 감추어지는 것이 의도된 것이며, 실제로는 위에서처럼 `simp`(또는 `unfold`)를 사용하는 것이 정석입니다.

상호 재귀 정의는 상호 및 중첩 귀납 타입(mutual and nested inductive types)을 다루는 자연스러운 방법도 제공합니다. 앞에서 제시한 `Even`과 `Odd`의 상호 귀납 술어(mutual inductive predicates) 정의를 다시 떠올려 봅시다.

```lean
mutual
  inductive Even : Nat → Prop where
    | even_zero : Even 0
    | even_succ : ∀ n, Odd n → Even (n + 1)

  inductive Odd : Nat → Prop where
    | odd_succ : ∀ n, Even n → Odd (n + 1)
end
```

생성자 `even_zero`, `even_succ`, `odd_succ`는 어떤 수가 짝수(even) 또는 홀수(odd)임을 보여 주는 긍정적 수단(positive means)을 제공합니다. 하지만 0이 홀수가 아님을 알기 위해서는, 그리고 뒤 두 함의(implication)를 거꾸로 뒤집기 위해서는, 귀납 타입이 바로 이 생성자들에 의해 생성된다는 사실을 사용해야 합니다. 늘 그렇듯 생성자들은 타입 이름을 딴 이름공간 안에 들어가며, `open Even Odd`를 사용하면 더 편하게 접근할 수 있습니다.

```lean
mutual
 inductive Even : Nat → Prop where
   | even_zero : Even 0
   | even_succ : ∀ n, Odd n → Even (n + 1)
 inductive Odd : Nat → Prop where
   | odd_succ : ∀ n, Even n → Odd (n + 1)
end

open Even Odd

theorem not_odd_zero : ¬ Odd 0 :=
  fun h => nomatch h

theorem even_of_odd_succ : ∀ n, Odd (n + 1) → Even n
  | _, odd_succ n h => h

theorem odd_of_even_succ : ∀ n, Even (n + 1) → Odd n
  | _, even_succ n h => h
```

또 다른 예로, 중첩 귀납 타입(nested inductive type)을 사용해 항(term)의 집합을 귀납적으로 정의할 수 있습니다. 항은 문자열(string)로 이름 붙여진 상수(constant)이거나, 어떤 상수를 상수들의 리스트(list of constants)에 적용한 결과라고 합시다.

```lean
inductive Term where
  | const : String → Term
  | app   : String → List Term → Term
```

그러면 상호 재귀 정의를 사용하여, 항 안에 나타나는 상수의 개수와 항들의 리스트 안에 나타나는 상수의 개수를 함께 셀 수 있습니다.

```lean
inductive Term where
 | const : String → Term
 | app   : String → List Term

namespace Term

mutual
  def numConsts : Term → Nat
    | const _ => 1
    | app _ cs => numConstsLst cs

  def numConstsLst : List Term → Nat
    | [] => 0
    | c :: cs => numConsts c + numConstsLst cs
end

def sample := app "f" [app "g" [const "x"], const "y"]

#eval numConsts sample

end Term
```

마지막 예로 함수 `replaceConst a b e`를 정의해 봅시다. 이것은 항 `e` 안에서 상수 `a`를 `b`로 바꾸는 함수입니다. 그리고 상수의 개수는 바뀌지 않는다는 것도 증명합니다. 이 증명은 상호 재귀(즉 상호 귀납)를 사용합니다.

```lean
inductive Term where
 | const : String → Term
 | app   : String → List Term

namespace Term

mutual
 def numConsts : Term → Nat
   | const _ => 1
   | app _ cs => numConstsLst cs
 def numConstsLst : List Term → Nat
   | [] => 0
   | c :: cs => numConsts c + numConstsLst cs
end

mutual
  def replaceConst (a b : String) : Term → Term
    | const c => if a == c then const b else const c
    | app f cs => app f (replaceConstLst a b cs)

  def replaceConstLst (a b : String) : List Term → List Term
    | [] => []
    | c :: cs => replaceConst a b c :: replaceConstLst a b cs
end

mutual
  theorem numConsts_replaceConst (a b : String) (e : Term) :
      numConsts (replaceConst a b e) = numConsts e := by
    match e with
    | const c =>
      simp [replaceConst]; split <;> simp [numConsts]
    | app f cs =>
      simp [replaceConst, numConsts, numConsts_replaceConstLst a b cs]

  theorem numConsts_replaceConstLst (a b : String) (es : List Term) :
      numConstsLst (replaceConstLst a b es) = numConstsLst es := by
    match es with
    | [] => simp [replaceConstLst, numConstsLst]
    | c :: cs =>
      simp [replaceConstLst, numConstsLst, numConsts_replaceConst a b c,
            numConsts_replaceConstLst a b cs]
end
```

# 의존 패턴 매칭(Dependent Pattern Matching)
%%%
tag := "dependent-pattern-matching"
%%%


```lean
inductive Vect (α : Type u) : Nat → Type u
  | nil  : Vect α 0
  | cons : α → {n : Nat} → Vect α n → Vect α (n+1)

def map (f : α → β) : Vect α n → Vect β n
  | .nil => .nil
  | .cons x xs => .cons (f x) (map f xs)

def zip : Vect α n → Vect β n → Vect (α × β) n
  | .nil, .nil => .nil
  | .cons x xs, .cons y ys => .cons (x, y) (zip xs ys)

def unzip : Vect (α × β) n → (Vect α n × Vect β n)
  | .nil => (.nil, .nil)
  | .cons (x, y) xys =>
    let (xs, ys) := unzip xys
    (.cons x xs, .cons y ys)

def tail : Vect α (n + 1) → Vect α n
  | .cons x xs => xs

variable {v : Vect α (n + 1)}
open Vect
```

[패턴 매칭(Pattern Matching)] 절에서 본 모든 예는 `casesOn`과 `recOn`만으로도 쉽게 쓸 수 있습니다. 하지만 `Vect α n` 같은 색인된 귀납 가족(indexed inductive families)의 경우는 흔히 그렇지 않습니다. 왜냐하면 경우 나눔(case splits)이 색인(indices)의 값에 제약을 가하기 때문입니다. 방정식 컴파일러가 없다면, `map`, `zip`, `unzip` 같은 매우 단순한 함수조차 재귀자(recursor)를 사용해 정의하려면 많은 상용구(boilerplate) 코드가 필요했을 것입니다. 이 어려움을 이해하기 위해, 벡터 `v : Vect α (n + 1)`를 받아 첫 번째 원소를 삭제하는 함수 `tail`을 정의하는 일을 생각해 봅시다.

```lean
inductive Vect (α : Type u) : Nat → Type u
  | nil  : Vect α 0
  | cons : α → {n : Nat} → Vect α n → Vect α (n + 1)
```

처음에는 `Vect.casesOn`을 사용하면 될 것처럼 보일 수 있습니다.

```lean
Vect.casesOn.{u, v}
  {α : Type v} {motive : (a : Nat) → Vect α a → Sort u}
  {a : Nat}
  (t : Vect α a)
  (nil : motive 0 nil)
  (cons : (a : α) → {n : Nat} → (a_1 : Vect α n) →
    motive (n + 1) (cons a a_1)) :
  motive a t
```

그런데 `nil` 경우에서는 무엇을 반환해야 할까요? 여기에는 묘한 점이 있습니다. `v`의 타입이 `Vect α (n + 1)`라면 `v`는 `nil`일 수 없습니다. 하지만 이 사실을 `Vect.casesOn`에 어떻게 전달해야 할지는 분명하지 않습니다.

한 가지 해결책은 보조 함수(auxiliary function)를 정의하는 것입니다.

```lean
set_option linter.unusedVariables false
inductive Vect (α : Type u) : Nat → Type u
  | nil  : Vect α 0
  | cons : α → {n : Nat} → Vect α n → Vect α (n+1)
namespace Vect

def tailAux (v : Vect α m) : m = n + 1 → Vect α n :=
  Vect.casesOn (motive := fun x _ => x = n + 1 → Vect α n) v
    (fun h : 0 = n + 1 => Nat.noConfusion h)
    (fun (a : α) (m : Nat) (as : Vect α m) =>
     fun (h : m + 1 = n + 1) =>
       Nat.noConfusion h (fun h1 : m = n => h1 ▸ as))

def tail (v : Vect α (n+1)) : Vect α n :=
  tailAux v rfl

end Vect
```

`nil` 경우에서는 `m`이 `0`으로 구체화되고, `Nat.noConfusion`은 `0 = n + 1`이 일어날 수 없음을 사용합니다. 그렇지 않은 경우 `v`는 `cons a as` 꼴이고, 우리는 길이 `m`의 벡터 `as`를 길이 `n`의 벡터로 캐스팅(cast)한 뒤 그대로 반환하면 됩니다.

`tail` 정의의 어려움은 색인들 사이의 관계(relationships between the indices)를 유지하는 데 있습니다. `tailAux` 안의 가정 `m = n + 1`은 `n`과 부차 전제(minor premise)에 연결된 색인 사이의 관계를 전달하는 역할을 합니다. 또한 `0 = n + 1` 경우는 도달 불가능(unreachable)하며, 이런 경우를 버리는 정석적인 방법이 바로 `Nat.noConfusion`입니다.

하지만 `tail` 함수는 재귀 방정식(recursive equations)을 사용하면 훨씬 쉽게 정의할 수 있고, 방정식 컴파일러가 필요한 상용구 코드를 모두 자동 생성해 줍니다. 다음은 비슷한 예들입니다.

```lean
set_option linter.unusedVariables false
inductive Vect (α : Type u) : Nat → Type u
  | nil  : Vect α 0
  | cons : α → {n : Nat} → Vect α n → Vect α (n+1)
namespace Vect

def head : {n : Nat} → Vect α (n+1) → α
  | n, cons a as => a

def tail : {n : Nat} → Vect α (n+1) → Vect α n
  | n, cons a as => as

theorem eta : ∀ {n : Nat} (v : Vect α (n+1)), cons (head v) (tail v) = v
  | n, cons a as => rfl

def map (f : α → β → γ) : {n : Nat} → Vect α n → Vect β n → Vect γ n
  | 0,   nil,       nil       => nil
  | n+1, cons a as, cons b bs => cons (f a b) (map f as bs)

def zip : {n : Nat} → Vect α n → Vect β n → Vect (α × β) n
  | 0,   nil,       nil       => nil
  | n+1, cons a as, cons b bs => cons (a, b) (zip as bs)

end Vect
```

`head nil` 같은 “도달 불가능한” 경우에 대해서는 재귀 방정식을 따로 쓰지 않아도 됩니다. 색인된 가족(indexed families)에 대해 자동 생성되는 정의는 상당히 복잡합니다. 예를 들어 다음을 보세요.

```lean
set_option linter.unusedVariables false
inductive Vect (α : Type u) : Nat → Type u
  | nil  : Vect α 0
  | cons : α → {n : Nat} → Vect α n → Vect α (n+1)
namespace Vect

def zipWith (f : α → β → γ) : {n : Nat} → Vect α n → Vect β n → Vect γ n
  | 0,   nil,       nil       => nil
  | n+1, cons a as, cons b bs => cons (f a b) (zipWith f as bs)

#print zipWith
#print zipWith.match_1

end Vect
```

```lean
inductive Vect (α : Type u) : Nat → Type u
  | nil  : Vect α 0
  | cons : α → {n : Nat} → Vect α n → Vect α (n+1)
```

`zipWith` 함수는 손으로 정의하려면 `tail`보다도 더 번거롭습니다. `Vect.recOn`, `Vect.casesOn`, `Vect.noConfusion`을 사용해 직접 시도해 보길 권합니다.

# 도달 불가능 패턴(Inaccessible Patterns)
%%%
tag := "inaccessible-patterns"
%%%

의존 패턴(dependent matching pattern) 안의 어떤 인자는 정의에 본질적이지 않지만, 식의 타입을 적절히 특수화(specialize)하기 위해 포함되어야 하는 경우가 있습니다. Lean은 이런 부분항(subterms)을 패턴 매칭에 대해 도달 불가능(inaccessible)하다고 표시할 수 있게 합니다. 이런 주석(annotation)은 특히 좌변(left-hand side)에 나오는 항이 변수도 아니고 생성자 적용도 아닌 경우에 중요합니다. 그런 항은 패턴 매칭의 적절한 목표(target)가 아니기 때문입니다. 도달 불가능 패턴은 패턴의 “상관없는(don't care)” 구성 요소처럼 생각할 수 있습니다. 이를 표시하려면 `.(t)`라고 쓰면 됩니다. 만약 해당 패턴을 추론할 수 있다면 편의상 `_`를 쓸 수도 있습니다.

다음 예에서는 “`f`의 상(image)에 속한다”는 성질을 정의하는 귀납 타입을 선언합니다. `ImageOf f b` 타입의 원소는 `b`가 `f`의 상에 있다는 증거(evidence)로 볼 수 있으며, 생성자 `imf`는 이런 증거를 구성하는 데 사용됩니다. 그러면 `f`의 상 안에 있는 원소를, 그것으로 보내지는 원소로 되돌리는 일종의 “역함수(inverse)”를 정의할 수 있습니다. 타입 규칙(typing rules) 때문에 첫 번째 인자에 `f a`를 써야 하지만, 이 항은 변수도 생성자 적용도 아니고 실제 패턴 매칭 정의에서 아무 역할도 하지 않습니다. 따라서 아래 `inverse`를 정의하려면 `f a`를 반드시 도달 불가능으로 표시해야 합니다.

```lean
inductive ImageOf {α β : Type u} (f : α → β) : β → Type u where
  | imf : (a : α) → ImageOf f (f a)

open ImageOf

def inverse {f : α → β} : (b : β) → ImageOf f b → α
  | .(f a), imf a => a

def inverse' {f : α → β} : (b : β) → ImageOf f b → α
  | _, imf a => a
```

이 예에서 도달 불가능 주석은 `.(f a)` 안의 `f`가 패턴 매칭 변수(pattern matching variable)가 아님을 분명히 해 줍니다.

도달 불가능 패턴은 의존 패턴 매칭을 사용하는 정의를 더 명확하게 하고 제어(control)하는 데에도 쓰입니다. 예를 들어 다음 `Vect.add` 함수는, 덧셈이 정의된 타입의 원소들로 이루어진 두 벡터를 더합니다.

```lean
inductive Vect (α : Type u) : Nat → Type u
  | nil  : Vect α 0
  | cons : α → {n : Nat} → Vect α n → Vect α (n+1)

def Vect.add [Add α] : {n : Nat} → Vect α n → Vect α n → Vect α n
  | 0,   nil,       nil       => nil
  | n+1, cons a as, cons b bs => cons (a + b) (add as bs)
```

인자 `{n : Nat}`가 콜론 뒤에 나타나는 이유는, 정의 전체에서 고정된 채로 둘 수 없기 때문입니다. 이 정의를 구현할 때 방정식 컴파일러는 먼저 첫 번째 인자가 `0`인지 `n+1` 꼴인지 경우를 나눕니다. 그런 다음 다음 두 인자에 대해 중첩된 경우 나눔을 수행하고, 각 경우에서 첫 번째 패턴과 호환되지 않는 경우는 배제합니다.

하지만 사실 첫 번째 인자에 대해 경우를 나눌 필요는 없습니다. `Vect`의 `casesOn` 제거자는 두 번째 인자에 대해 경우를 나눌 때 이 첫 번째 인자를 자동으로 추상화(abstract)하여 `0` 또는 `n + 1`로 바꾸어 줍니다. 도달 불가능 패턴을 사용하면 방정식 컴파일러에게 `n`에 대한 경우 나눔을 피하라고 알려 줄 수 있습니다.

```lean
inductive Vect (α : Type u) : Nat → Type u
  | nil  : Vect α 0
  | cons : α → {n : Nat} → Vect α n → Vect α (n+1)
namespace Vect

def add [Add α] : {n : Nat} → Vect α n → Vect α n → Vect α n
  | .(_), nil,       nil       => nil
  | .(_), cons a as, cons b bs => cons (a + b) (add as bs)

end Vect
```

어떤 위치를 도달 불가능 패턴으로 표시하면, 방정식 컴파일러는 첫째로 그 인자의 형태(form)가 다른 인자들이 가하는 제약으로부터 추론되어야 한다고 이해하고, 둘째로 그 첫 번째 인자가 패턴 매칭에는 참여하지 않아야 한다고 이해합니다.

편의를 위해 도달 불가능 패턴 `.( _)`는 그냥 `_`로 써도 됩니다.

```lean
inductive Vect (α : Type u) : Nat → Type u
  | nil  : Vect α 0
  | cons : α → {n : Nat} → Vect α n → Vect α (n+1)
namespace Vect

def add [Add α] : {n : Nat} → Vect α n → Vect α n → Vect α n
  | _, nil,       nil       => nil
  | _, cons a as, cons b bs => cons (a + b) (add as bs)

end Vect
```

위에서 언급했듯 `{n : Nat}` 인자는 정의 전체에서 고정될 수 없기 때문에 패턴 매칭의 일부입니다. Lean은 이런 판별자(discriminants)를 사용자가 일일이 명시하지 않아도 암묵적으로 포함해 줍니다.

```lean
inductive Vect (α : Type u) : Nat → Type u
  | nil  : Vect α 0
  | cons : α → {n : Nat} → Vect α n → Vect α (n+1)
namespace Vect

def add [Add α] {n : Nat} : Vect α n → Vect α n → Vect α n
  | nil,       nil       => nil
  | cons a as, cons b bs => cons (a + b) (add as bs)

end Vect
```

자동 경계 암시자(auto bound implicits) 기능과 결합하면 선언을 더 간단히 써서 다음처럼 만들 수도 있습니다.

```lean
inductive Vect (α : Type u) : Nat → Type u
  | nil  : Vect α 0
  | cons : α → {n : Nat} → Vect α n → Vect α (n+1)
namespace Vect

def add [Add α] : Vect α n → Vect α n → Vect α n
  | nil,       nil       => nil
  | cons a as, cons b bs => cons (a + b) (add as bs)

end Vect
```

이런 기능들을 사용하면, 앞 절들에서 정의했던 다른 벡터 함수들도 다음처럼 더 간결하게 쓸 수 있습니다.

```lean
set_option linter.unusedVariables false
inductive Vect (α : Type u) : Nat → Type u
  | nil  : Vect α 0
  | cons : α → {n : Nat} → Vect α n → Vect α (n+1)
namespace Vect

def head : Vect α (n+1) → α
  | cons a as => a

def tail : Vect α (n+1) → Vect α n
  | cons a as => as

theorem eta : (v : Vect α (n+1)) → cons (head v) (tail v) = v
  | cons a as => rfl

def map (f : α → β → γ) : Vect α n → Vect β n → Vect γ n
  | nil,       nil       => nil
  | cons a as, cons b bs => cons (f a b) (map f as bs)

def zip : Vect α n → Vect β n → Vect (α × β) n
  | nil,       nil       => nil
  | cons a as, cons b bs => cons (a, b) (zip as bs)

end Vect
```

# `match` 식(Match Expressions)
%%%
tag := "match-expressions"
%%%

Lean은 많은 함수형 언어에서 볼 수 있는 `match`-`with` 식 컴파일러도 제공합니다.

```lean
set_option linter.unusedVariables false

def isNotZero (m : Nat) : Bool :=
  match m with
  | 0     => false
  | n + 1 => true
```

겉보기에는 보통의 패턴 매칭 정의와 크게 다르지 않지만, 중요한 점은 `match`가 식(expression) 안의 어디에서나, 그리고 임의의 인자들에 대해 사용될 수 있다는 것입니다.

```lean
set_option linter.unusedVariables false

def isNotZero (m : Nat) : Bool :=
  match m with
  | 0     => false
  | n + 1 => true

def filter (p : α → Bool) : List α → List α
  | []      => []
  | a :: as =>
    match p a with
    | true => a :: filter p as
    | false => filter p as

example : filter isNotZero [1, 0, 0, 3, 0] = [1, 3] := rfl
```

또 다른 예는 다음과 같습니다.

```lean
def foo (n : Nat) (b c : Bool) :=
  5 + match n - 5, b && c with
      | 0,     true  => 0
      | m + 1, true  => m + 7
      | 0,     false => 5
      | m + 1, false => m + 3

#eval foo 7 true false

example : foo 7 true false = 9 := rfl
```

Lean은 시스템 전반에서 패턴 매칭을 구현하기 위해 내부적으로 `match` 구성을 사용합니다. 따라서 다음 네 정의는 모두 결과적으로 같은 효과를 가집니다.

```lean
def bar₁ : Nat × Nat → Nat
  | (m, n) => m + n

def bar₂ (p : Nat × Nat) : Nat :=
  match p with
  | (m, n) => m + n

def bar₃ : Nat × Nat → Nat :=
  fun (m, n) => m + n

def bar₄ (p : Nat × Nat) : Nat :=
  let (m, n) := p; m + n
```

이런 변형들은 명제를 분해(destruct)하는 데에도 똑같이 유용합니다.

```lean
variable (p q : Nat → Prop)

example : (∃ x, p x) → (∃ y, q y) → ∃ x y, p x ∧ q y
  | ⟨x, px⟩, ⟨y, qy⟩ => ⟨x, y, px, qy⟩

example (h₀ : ∃ x, p x) (h₁ : ∃ y, q y)
        : ∃ x y, p x ∧ q y :=
  match h₀, h₁ with
  | ⟨x, px⟩, ⟨y, qy⟩ => ⟨x, y, px, qy⟩

example : (∃ x, p x) → (∃ y, q y) → ∃ x y, p x ∧ q y :=
  fun ⟨x, px⟩ ⟨y, qy⟩ => ⟨x, y, px, qy⟩

example (h₀ : ∃ x, p x) (h₁ : ∃ y, q y)
        : ∃ x y, p x ∧ q y :=
  let ⟨x, px⟩ := h₀
  let ⟨y, qy⟩ := h₁
  ⟨x, y, px, qy⟩
```

# 연습문제(Exercises)
%%%
tag := none
%%%

```lean
open List

variable {xs : List α} {n : Nat}
```

1. 이름 충돌을 피하기 위해 `Hidden` 같은 이름공간을 열고, 방정식 컴파일러를 사용하여 자연수에 대한 덧셈, 곱셈, 거듭제곱(exponentiation)을 정의해 보세요. 그리고 방정식 컴파일러를 사용하여 그 기본 성질들 가운데 일부를 증명해 보세요.

2. 비슷하게, 방정식 컴파일러를 사용하여 리스트에 대한 기본 연산들(예: `reverse`)을 정의하고, 귀납법으로 리스트에 관한 정리들을 증명해 보세요. 예를 들면 임의의 리스트 `xs`에 대해 `reverse (reverse xs) = xs` 같은 사실입니다.

3. 자연수에 대한 전체 과거 재귀(course-of-value recursion)를 수행하는 자신의 함수를 정의해 보세요. 비슷하게 `WellFounded.fix`도 스스로 정의해 볼 수 있는지 생각해 보세요.

4. [의존 패턴 매칭(Dependent Pattern Matching)] 절의 예들을 따라, 두 벡터를 덧붙이는 함수를 정의해 보세요. 이 문제는 다소 까다롭고, 보조 함수가 필요할 것입니다.

5. 다음 산술 표현식(arithmetic expressions) 타입을 생각해 봅시다. 여기서 `var n`은 변수 `vₙ`이고, `const n`은 값이 `n`인 상수입니다.

```lean
inductive Expr where
  | const : Nat → Expr
  | var : Nat → Expr
  | plus : Expr → Expr → Expr
  | times : Expr → Expr → Expr
deriving Repr

open Expr

def sampleExpr : Expr :=
  plus (times (var 0) (const 7)) (times (const 2) (var 1))
```

여기서 `sampleExpr`는 `(v₀ * 7) + (2 * v₁)`를 나타냅니다.

각 `var n`을 `v n`으로 평가하도록, 이런 표현식을 평가하는 함수 `eval`을 작성해 보세요.

```lean
inductive Expr where
  | const : Nat → Expr
  | var : Nat → Expr
  | plus : Expr → Expr → Expr
  | times : Expr → Expr → Expr
  deriving Repr
open Expr

def sampleExpr : Expr :=
  plus (times (var 0) (const 7)) (times (const 2) (var 1))

def eval (v : Nat → Nat) : Expr → Nat
  | const n     => sorry
  | var n       => v n
  | plus e₁ e₂  => sorry
  | times e₁ e₂ => sorry

def sampleVal : Nat → Nat
  | 0 => 5
  | 1 => 6
  | _ => 0

-- 직접 실행해 보세요. 여기서는 47이 나와야 합니다.
-- #eval eval sampleVal sampleExpr
```

상수 융합(constant fusion), 즉 `5 + 7` 같은 부분항(subterm)을 `12`로 단순화하는 절차를 구현해 보세요. 보조 함수 `simpConst`를 사용하여, `plus`나 `times`를 만났을 때 먼저 인자들을 재귀적으로 단순화하고, 그다음 `simpConst`를 적용해 결과를 더 단순화해 보세요.

```lean
inductive Expr where
  | const : Nat → Expr
  | var : Nat → Expr
  | plus : Expr → Expr → Expr
  | times : Expr → Expr → Expr
  deriving Repr
open Expr

def eval (v : Nat → Nat) : Expr → Nat
  | const n     => sorry
  | var n       => v n
  | plus e₁ e₂  => sorry
  | times e₁ e₂ => sorry

def simpConst : Expr → Expr
  | plus (const n₁) (const n₂)  => const (n₁ + n₂)
  | times (const n₁) (const n₂) => const (n₁ * n₂)
  | e                           => e

def fuse : Expr → Expr := sorry

theorem simpConst_eq (v : Nat → Nat)
        : ∀ e : Expr, eval v (simpConst e) = eval v e :=
  sorry

theorem fuse_eq (v : Nat → Nat)
        : ∀ e : Expr, eval v (fuse e) = eval v e :=
  sorry
```

마지막 두 정리는 이러한 단순화 정의들이 표현식의 값을 보존한다는 것을 보여 줍니다.
