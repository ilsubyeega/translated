import VersoManual
import TPiL.Examples

open Verso.Genre Manual
open TPiL

#doc (Manual) "Lean과 상호작용하기(Interacting with Lean)" =>

이제 여러분은 의존형 이론(dependent type theory)의 기초를, 수학적 객체를 정의하는 언어이자 증명을 구성하는 언어로서 모두 익혔습니다. 아직 빠져 있는 한 가지는 새로운 데이터 타입(data type)을 정의하는 메커니즘입니다. 다음 장에서는 _귀납적 데이터 타입(inductive data type)_ 개념을 도입하여 이 공백을 메울 것입니다. 하지만 먼저 이 장에서는 타입 이론의 기계적 측면에서 잠시 벗어나, Lean과 실용적으로 상호작용하는 여러 측면을 살펴보겠습니다.

여기에 담긴 정보가 당장 모두 유용하지는 않을 수 있습니다. 먼저 이 장을 훑어보며 Lean의 기능들에 대한 감을 잡고, 필요할 때마다 다시 돌아오기를 권합니다.

# 메시지(Messages)
%%%
tag := "messages"
%%%

Lean은 세 종류의 메시지를 생성합니다.

: 오류(Errors)

  오류는 코드에 불일치(inconsistency)가 있어 처리할 수 없을 때 발생합니다. 예를 들어 문법 오류(syntax error), 예컨대 닫는 `)`의 누락, 혹은 자연수에 함수를 더하려는 시도처럼 타입 오류(type error)가 여기에 해당합니다.

: 경고(Warnings)

  경고는 `sorry`의 존재처럼 코드에 잠재적 문제(potential problem)가 있음을 알립니다. 오류와는 달리 코드가 무의미한 것은 아니지만, 경고는 주의 깊게 살펴볼 가치가 있습니다.

: 정보(Information)

  정보 메시지는 코드의 문제를 뜻하지 않으며, `#check`, `#eval` 같은 명령의 출력이 여기에 포함됩니다.

Lean은 어떤 명령이 기대한 메시지를 정확히 내는지도 검사할 수 있습니다. 메시지가 일치하면, 해당 오류들은 무시되고, 올바른 오류가 발생했는지를 보장하는 용도로 사용할 수 있습니다. 반대로 일치하지 않으면 새로운 오류가 발생합니다. 기대하는 메시지를 나타내려면 `#guard_msgs` 명령을 사용합니다.

예를 들면 다음과 같습니다.
```lean
/--
error: Type mismatch
  "Not a number"
has type
  String
but is expected to have type
  Nat
-/
#guard_msgs in
def x : Nat := "Not a number"
```

`#guard_msgs` 뒤 괄호에 메시지 범주(category)를 붙이면, 해당 범주만 검사하고 다른 메시지는 그대로 통과시킵니다. 다음 예에서는 `#eval`이 `sorry` 때문에 오류를 내지만, `sorry`에 대해 항상 발생하는 경고는 평소처럼 출력됩니다.
```lean
/--
error: aborting evaluation since the expression depends on the
'sorry' axiom, which can lead to runtime instability and crashes.

To attempt to evaluate anyway despite the risks, use the '#eval!'
command.
-/
#guard_msgs(error) in
#eval (sorry : Nat)
```

이 설정이 없으면 두 메시지가 모두 포착됩니다.
```lean
/--
error: aborting evaluation since the expression depends on the
'sorry' axiom, which can lead to runtime instability and crashes.

To attempt to evaluate anyway despite the risks, use the '#eval!'
command.
---
warning: declaration uses 'sorry'
-/
#guard_msgs in
#eval (sorry : Nat)
```

이 책의 몇몇 예제에서는 기대되는 오류를 표시하기 위해 `#guard_msgs`를 사용합니다.

# 파일 가져오기(Importing Files)
%%%
tag := "importing-files"
%%%

Lean 프런트엔드(front end)의 목표는 사용자 입력을 해석하고, 형식 표현식(formal expressions)을 구성하며, 그것들이 잘 형성되고(well-formed) 타입이 올바른지(type-correct) 검사하는 것입니다. Lean은 또한 지속적인 검사와 피드백을 제공하는 여러 편집기(editor)를 지원합니다. 더 자세한 정보는 Lean 문서 페이지를 참고하세요.

Lean 표준 라이브러리(standard library)의 정의와 정리들은 여러 파일에 흩어져 있습니다. 사용자도 추가 라이브러리를 쓰거나, 여러 파일에 걸친 자신의 프로젝트를 만들고 싶을 수 있습니다. Lean이 시작될 때는 `Init` 폴더의 내용이 자동으로 import되며, 여기에는 여러 기초적 정의와 구성들이 들어 있습니다. 그래서 이 책의 예제 대부분은 별도 준비 없이 곧바로 작동합니다.

하지만 추가 파일을 사용하려면 파일 맨 앞에서 `import` 문으로 직접 가져와야 합니다. 예를 들어

> `import Bar.Baz.Blah`

라는 명령은 `Bar/Baz/Blah.olean` 파일을 가져옵니다. 여기서 경로는 Lean _검색 경로(search path)_에 대해 해석됩니다. 검색 경로가 어떻게 결정되는지는 Lean 문서 페이지에서 확인할 수 있습니다. 기본적으로 표준 라이브러리 디렉터리와, 어떤 맥락에서는 사용자의 로컬 프로젝트 루트가 포함됩니다.

import는 추이적(transitive)입니다. 즉 `Foo`를 import하고 `Foo`가 `Bar`를 import했다면, `Bar`의 내용도 사용할 수 있으며 별도로 import할 필요가 없습니다.

# section에 대하여 더 보기(More on Sections)
%%%
tag := "more-on-sections"
%%%

Lean은 이론(theory)을 구조화하는 데 도움이 되는 다양한 `section` 메커니즘을 제공합니다. “변수와 section(Variables and Sections)” 절에서 보았듯이, `section` 명령은 함께 모아야 할 이론 요소들을 묶을 뿐 아니라, 필요에 따라 정리와 정의의 인자로 자동 삽입될 변수를 선언할 수도 있게 해 줍니다. `variable` 명령의 목적은 다음 예처럼 정리에서 사용할 변수를 선언하는 데 있다는 점을 기억하세요.

```lean
section
variable (x y : Nat)

def double := x + x

#check double y

#check double (2 * x)

attribute local simp Nat.add_assoc Nat.add_comm Nat.add_left_comm

theorem t1 : double (x + y) = double x + double y := by
  simp double

#check t1 y

#check t1 (2 * x)

theorem t2 : double (x * y) = double x * y := by
  simp double, Nat.add_mul

end
```

`double`의 정의에서는 `x`를 인자로 따로 선언할 필요가 없습니다. Lean이 의존성을 감지하여 자동으로 삽입하기 때문입니다. 마찬가지로 Lean은 `t1`, `t2`에서 `x`의 출현도 감지하여, 거기에도 자동으로 넣어 줍니다. 반면 `double`에는 `y`가 인자로 들어가지 않는다는 점에 유의하세요. 변수는 실제로 사용되는 선언에만 포함됩니다.

# 네임스페이스에 대하여 더 보기(More on Namespaces)
%%%
tag := "more-on-namespaces"
%%%

Lean에서 식별자(identifier)는 `Foo.Bar.baz`처럼 계층적 이름(hierarchical names)으로 이루어집니다. “네임스페이스(Namespaces)” 절에서 보았듯이 Lean은 이러한 이름을 다루기 위한 메커니즘을 제공합니다. `namespace Foo` 명령은 `end Foo`를 만날 때까지 각 정의와 정리의 이름 앞에 `Foo`를 붙입니다. 이어서 `open Foo` 명령은 `Foo` 접두사를 가진 정의와 정리에 대해 임시 별칭(alias)을 만듭니다.

```lean
namespace Foo
def bar : Nat := 1
end Foo

open Foo

#check bar

#check Foo.bar
```

다음 정의

```lean
def Foo.bar : Nat := 1
```

는 매크로(macro)로 처리되며, 실제로는 다음으로 확장됩니다.

```lean
namespace Foo
def bar : Nat := 1
end Foo
```

정리와 정의의 이름은 유일해야 하지만, 그것들을 가리키는 별칭은 꼭 유일할 필요가 없습니다. 네임스페이스를 열면 어떤 식별자가 모호(ambiguous)해질 수 있습니다. Lean은 타입 정보를 사용해 문맥 안에서 의미를 판별하려 하지만, 언제든 완전한 이름(full name)을 써서 모호성을 없앨 수 있습니다. 이를 위해 문자열 `_root_`는 빈 접두사(empty prefix)를 명시적으로 가리킵니다.

```lean
def String.add (a b : String) : String :=
  a ++ b

def Bool.add (a b : Bool) : Bool :=
  a != b

def add (α β : Type) : Type := Sum α β

open Bool
open String

-- 이 참조(reference)는 모호합니다:
-- #check add

#check String.add           -- String.add (a b : String) : String

#check Bool.add             -- Bool.add (a b : Bool) : Bool

#check _root_.add           -- _root_.add (α β : Type) : Type

#check add "hello" "world"  -- "hello".add "world" : String

#check add true false       -- true.add false : Bool

#check add Nat Nat          -- _root_.add Nat Nat : Type
```

`protected` 키워드를 사용하면 짧은 별칭이 생성되는 것을 막을 수 있습니다.

```lean
protected def Foo.bar : Nat := 1

open Foo

/-- error: Unknown identifier `bar` -/
#guard_msgs in
#check bar -- error

#check Foo.bar
```

이것은 `Nat.rec`, `Nat.recOn`처럼 흔한 이름의 과적재(overloading)를 막기 위해 자주 사용됩니다.

`open` 명령에는 변형도 있습니다. 예를 들어

```lean
open Nat (succ zero gcd)

#check zero     -- Nat.zero : Nat

#eval gcd 15 6  -- 3
```

는 나열한 식별자들에 대해서만 별칭을 만듭니다. 반면

```lean
open Nat hiding succ gcd

#check zero     -- Nat.zero : Nat

/-- error: Unknown identifier `gcd` -/
#guard_msgs in
#eval gcd 15 6  -- error

#eval Nat.gcd 15 6  -- 3
```

는 `Nat` 네임스페이스의 모든 식별자에 대해 별칭을 만들되, 나열한 것들만 제외합니다.

```lean
open Nat renaming mul → times, add → plus

#eval plus (times 2 2) 3  -- 7
```

는 `Nat.mul`을 `times`로, `Nat.add`를 `plus`로 이름 바꿔 별칭을 생성합니다.

때로는 한 네임스페이스에서 다른 네임스페이스로, 또는 최상위(top level)로 별칭을 `export`하는 것이 유용합니다. 예를 들어

```lean
export Nat (succ add sub)
```

는 현재 네임스페이스에 `succ`, `add`, `sub`의 별칭을 만듭니다. 따라서 그 네임스페이스가 열릴 때마다 이 별칭들을 사용할 수 있습니다. 이 명령을 네임스페이스 밖에서 사용하면 별칭은 최상위로 export됩니다.

# 속성(Attributes)
%%%
tag := "attributes"
%%%

Lean의 주요 기능은 사용자 입력을 커널(kernel)이 올바른지 검사할 형식 표현식으로 번역하고, 그것을 나중에 사용할 수 있도록 환경(environment)에 저장하는 것입니다. 하지만 어떤 명령들은 환경에 있는 객체에 속성(attribute)을 부여하거나, 표기(notation)를 정의하거나, 타입 클래스(type class)의 인스턴스(instance)를 선언하는 등 다른 효과도 가집니다. 이들 대부분은 전역적(global) 효과를 가지며, 현재 파일뿐 아니라 그것을 import하는 모든 파일에서도 계속 유효합니다. 그러나 이런 명령들은 흔히 `local` 한정자를 지원하며, 이 경우 현재 `section`이나 `namespace`가 닫힐 때까지만, 또는 현재 파일 끝까지만 효과를 가집니다.

“단순화기 사용하기(Using the Simplifier)” 절에서 보았듯이, 정리들은 `simp` 속성으로 주석(annotation)될 수 있고, 그러면 단순화기가 사용할 수 있게 됩니다. 다음 예에서는 리스트의 접두 관계(prefix relation)를 정의하고, 이 관계가 반사적(reflexive)임을 증명한 뒤, 그 정리에 `simp` 속성을 부여합니다.

```lean
def isPrefix (l₁ : List α) (l₂ : List α) : Prop :=
  ∃ t, l₁ ++ t = l₂

@simp theorem List.isPrefix_self (as : List α) : isPrefix as as :=
  ⟨[], by simp⟩

example : isPrefix 1, 2, 3 1, 2, 3 := by
  simp
```

그러면 단순화기는 `isPrefix 1, 2, 3 1, 2, 3`을 `True`로 재작성하여 증명합니다.

속성은 정의 이후 아무 때나 부여할 수도 있습니다.

```lean
def isPrefix (l₁ : List α) (l₂ : List α) : Prop :=
 ∃ t, l₁ ++ t = l₂

theorem List.isPrefix_self (as : List α) : isPrefix as as :=
  ⟨[], by simp⟩

attribute simp List.isPrefix_self
```

이 모든 경우에서 속성은 해당 선언이 있는 파일을 import하는 모든 파일에서 계속 유효합니다. `local` 한정자를 붙이면 범위를 제한할 수 있습니다.

```lean
def isPrefix (l₁ : List α) (l₂ : List α) : Prop :=
 ∃ t, l₁ ++ t = l₂

section

theorem List.isPrefix_self (as : List α) : isPrefix as as :=
  ⟨[], by simp⟩

attribute local simp List.isPrefix_self

example : isPrefix 1, 2, 3 1, 2, 3 := by
  simp

end

/-- error: `simp` made no progress -/
#guard_msgs in
example : isPrefix 1, 2, 3 1, 2, 3 := by
  simp
```

또 다른 예로, `instance` 명령을 사용해 표기 `≤`를 `isPrefix` 관계에 할당할 수 있습니다. 이 명령은 타입 클래스 장에서 설명하겠지만, 관련 정의에 `instance` 속성을 부여함으로써 작동합니다.

```lean
def isPrefix (l₁ : List α) (l₂ : List α) : Prop :=
  ∃ t, l₁ ++ t = l₂

instance : LE (List α) where
  le := isPrefix

theorem List.isPrefix_self (as : List α) : as ≤ as :=
  ⟨[], by simp⟩
```

이 할당 역시 지역적(local)으로 만들 수 있습니다.

```lean
def isPrefix (l₁ : List α) (l₂ : List α) : Prop :=
  ∃ t, l₁ ++ t = l₂

def instLe : LE (List α) :=
  { le := isPrefix }

section
attribute local instance instLe

example (as : List α) : as ≤ as :=
  ⟨[], by simp⟩

end

/--
error: failed to synthesize
  LE (List α)

Hint: Additional diagnostic information may be available using the
`set_option diagnostics true` command.
-/
#guard_msgs in
example (as : List α) : as ≤ as :=
  ⟨[], by simp⟩
```

아래 “표기(Notation)” 절에서는 Lean의 표기 정의 메커니즘이 역시 `local` 한정자를 지원한다는 것을 보게 됩니다. 그러나 “옵션 설정하기(Setting Options)” 절에서 볼 옵션(option) 설정은 이 패턴을 따르지 않습니다. 옵션은 _오직 지역적으로만_ 설정할 수 있으며, 그 범위는 항상 현재 section이나 현재 파일로 제한됩니다.

# 암시적 인자에 대하여 더 보기(More on Implicit Arguments)
%%%
tag := "more-on-implicit-arguments"
%%%

```
variable (α : Type u) (β : α → Type v) (t : {x : α} → β x)
```

“암시적 인자(Implicit Arguments)” 절에서 보았듯이, Lean이 어떤 항 `t`의 타입을 `{x : α} → β x`처럼 보여 준다면, 중괄호는 `x`가 `t`의 _암시적 인자(implicit argument)_로 표시되었다는 뜻입니다. 이것은 여러분이 `t`를 쓸 때마다 자리표시자(placeholder), 즉 “구멍(hole)”이 삽입되어 `t`가 `@t _`로 바뀐다는 뜻입니다. 이것을 원하지 않으면 `@t`라고 직접 써야 합니다.

```
def f (x : Nat) {y : Nat} (z : Nat) : Nat := x + y + z
-- 동등합니다:
example := f 7
example := @f 7 _
```

암시적 인자는 eager하게 삽입된다는 점에 주목하세요. 예를 들어 함수 `f : (x : Nat) → {y : Nat} → (z : Nat) → Nat`를 정의했다고 합시다. 그러면 뒤의 인자 없이 `f 7`이라는 식을 쓰면, 이것은 `@f 7 _`로 파싱(parse)됩니다.

```
def f (x : Nat) {{y : Nat}} (z : Nat) : Nat := x + y + z
-- 단순히 f 7
example := f 7
-- 다음은 서로 동등합니다:
example := @f 7 _ 3
example := f 7 3
-- 대체 구문(alternative syntax):
def f' (x : Nat) ⦃y : Nat⦄ (z : Nat) : Nat := x + y + z
```

Lean은 더 약한(weaker) 표기도 제공합니다. 이것은 뒤에 명시적 인자(explicit argument)가 올 때에만 자리표시자를 삽입하라고 지시합니다. 이 표기는 이중 중괄호로 쓸 수 있으므로, `f`의 타입은 `f : (x : Nat) → {{y : Nat}} → (z : Nat) → Nat`이 됩니다. 이 경우 `f 7`은 그대로 파싱되지만, `f 7 3`은 강한(strong) 표기와 마찬가지로 `@f 7 _ 3`으로 파싱됩니다. 이 표기는 `⦃y : Nat⦄`라고도 쓸 수 있으며, 유니코드 괄호는 각각 `\{{`, `\}}`로 입력합니다.

차이를 설명하기 위해, 반사적(reflexive)이고 유클리드적인(Euclidean) 관계가 대칭적(symmetric)이면서 추이적(transitive)이라는 것을 보이는 다음 예를 생각해 봅시다.

```lean
def reflexive {α : Type u} (r : α → α → Prop) : Prop :=
  ∀ (a : α), r a a

def symmetric {α : Type u} (r : α → α → Prop) : Prop :=
  ∀ {a b : α}, r a b → r b a

def transitive {α : Type u} (r : α → α → Prop) : Prop :=
  ∀ {a b c : α}, r a b → r b c → r a c

def Euclidean {α : Type u} (r : α → α → Prop) : Prop :=
  ∀ {a b c : α}, r a b → r a c → r b c

theorem th1 {α : Type u} {r : α → α → Prop}
            (reflr : reflexive r) (euclr : Euclidean r)
            : symmetric r :=
  fun {a b : α} =>
  fun (h : r a b) =>
  show r b a from euclr h (reflr _)

theorem th2 {α : Type u} {r : α → α → Prop}
            (symmr : symmetric r) (euclr : Euclidean r)
            : transitive r :=
  fun {a b c : α} =>
  fun (rab : r a b) (rbc : r b c) =>
  euclr (symmr rab) rbc

theorem th3 {α : Type u} {r : α → α → Prop}
            (reflr : reflexive r) (euclr : Euclidean r)
            : transitive r :=
 th2 (th1 reflr @euclr) @euclr

variable (r : α → α → Prop)
variable (euclr : Euclidean r)

#check euclr
```

결과는 작은 단계들로 나뉩니다. `th1`은 반사적이고 유클리드적인 관계가 대칭적임을 보이고, `th2`는 대칭적이고 유클리드적인 관계가 추이적임을 보입니다. 그리고 `th3`는 이 둘을 결합합니다. 하지만 `euclr`의 암시적 인자를 수동으로 비활성화해야 한다는 점에 주목하세요. 그렇지 않으면 너무 많은 암시적 인자가 삽입되기 때문입니다. 약한 암시적 인자를 사용하면 이 문제는 사라집니다.

```lean
def reflexive {α : Type u} (r : α → α → Prop) : Prop :=
  ∀ (a : α), r a a

def symmetric {α : Type u} (r : α → α → Prop) : Prop :=
  ∀ {{a b : α}}, r a b → r b a

def transitive {α : Type u} (r : α → α → Prop) : Prop :=
  ∀ {{a b c : α}}, r a b → r b c → r a c

def Euclidean {α : Type u} (r : α → α → Prop) : Prop :=
  ∀ {{a b c : α}}, r a b → r a c → r b c

theorem th1 {α : Type u} {r : α → α → Prop}
            (reflr : reflexive r) (euclr : Euclidean r)
            : symmetric r :=
  fun {a b : α} =>
  fun (h : r a b) =>
  show r b a from euclr h (reflr _)

theorem th2 {α : Type u} {r : α → α → Prop}
            (symmr : symmetric r) (euclr : Euclidean r)
            : transitive r :=
  fun {a b c : α} =>
  fun (rab : r a b) (rbc : r b c) =>
  euclr (symmr rab) rbc

theorem th3 {α : Type u} {r : α → α → Prop}
            (reflr : reflexive r) (euclr : Euclidean r)
            : transitive r :=
  th2 (th1 reflr euclr) euclr

variable (r : α → α → Prop)
variable (euclr : Euclidean r)

#check euclr  -- euclr : Euclidean r
```

세 번째 종류의 암시적 인자도 있는데, 이것은 대괄호(square brackets)로 표시합니다. 이는 타입 클래스(type class)에 사용되며, 해당 장에서 설명합니다.

# 표기(Notation)
%%%
tag := "notation"
%%%

Lean의 식별자에는 숫자와 문자는 물론, 그리스 문자도 들어갈 수 있습니다. 단, `∀`, `Σ`, `λ`는 이미 의존형 이론에서 특별한 의미를 가지므로 제외합니다. 또한 아래첨자(subscript)도 포함할 수 있는데, 이는 `\_` 뒤에 원하는 아래첨자 문자를 입력하여 넣을 수 있습니다.

Lean의 파서(parser)는 확장 가능(extensible)합니다. 즉 새로운 표기(notation)를 정의할 수 있습니다.

Lean의 구문(syntax)은 아주 기초적인 `mixfix` 표기부터 사용자 정의 정교화기(custom elaborator)까지, 모든 수준에서 사용자가 확장하고 맞춤화할 수 있습니다. 실제로 내장 구문(builtin syntax)도 모두 사용자에게 공개된 동일한 메커니즘과 API를 사용해 파싱되고 처리됩니다. 이 절에서는 그러한 여러 확장 지점(extension points)을 설명합니다.

새 표기를 도입하는 기능은 프로그래밍 언어에서는 비교적 드물며, 때로는 코드를 흐릴 수 있다는 이유로 탐탁지 않게 여겨지기도 합니다. 그러나 형식화(formalization)에서는 각 분야의 확립된 관습과 표기를 코드 안에 간결하게 표현하는 데 매우 귀중한 도구입니다. 기본 표기를 넘어, 잘 동작하는 매크로(macro)를 통해 반복되는 상용구(boilerplate)를 걷어내고, 서브문제를 효율적이고 읽기 좋게 텍스트로 인코딩하는 사용자 정의 DSL(domain-specific language) 전체를 끼워 넣을 수 있다는 Lean의 능력은 프로그래머와 증명 엔지니어 모두에게 큰 도움이 됩니다.

## 표기와 우선순위(Notations and Precedence)
%%%
tag := "notations-and-precedence"
%%%

가장 기본적인 구문 확장 명령은 새로운 접두(prefix), 중위(infix), 후위(postfix) 연산자를 도입하거나 기존 것을 과적재(overload)하는 것입니다.

```lean
infixl:65   " + " => HAdd.hAdd  -- left-associative
infix:50    " = " => Eq         -- non-associative
infixr:80   " ^ " => HPow.hPow  -- right-associative
prefix:100  "-"   => Neg.neg
postfix:max "⁻¹"  => Inv.inv
```

연산자 종류, 즉 “결합 방식(fixity)”을 나타내는 초기 명령 이름 뒤에는, 콜론 `:`이 앞선 _파싱 우선순위(parsing precedence)_를 적습니다. 그 다음에는 이중 따옴표로 둘러싼 새 토큰이나 기존 토큰을 쓰고(공백은 pretty printing에 사용됩니다), 마지막으로 화살표 `=>` 뒤에는 이 연산자가 번역될 함수(function)를 적습니다.

우선순위는 연산자가 인자들에 얼마나 “강하게” 결합하는지를 나타내는 자연수입니다. 즉 연산 순서(order of operations)를 부호화합니다. 이를 더 정확히 보기 위해, 위 명령들이 실제로는 아래와 같은 명령으로 펼쳐진다는 점을 보겠습니다.

```lean
notation:65 lhs:65 " + " rhs:66 => HAdd.hAdd lhs rhs
notation:50 lhs:51 " = " rhs:51 => Eq lhs rhs
notation:80 lhs:81 " ^ " rhs:80 => HPow.hPow lhs rhs
notation:100 "-" arg:100 => Neg.neg arg
 -- `max` is a shorthand for precedence 1024:
notation:1024 arg:1024 "⁻¹" => Inv.inv arg

variable {p : Nat} {a b c : α} Add α Pow α α
```

사실 첫 번째 코드 블록의 명령들은 모두 더 일반적인 `notation` 명령으로 번역되는 명령 매크로(command macro)입니다. 이러한 매크로 작성은 아래에서 다시 보게 됩니다. `notation` 명령은 단일 토큰 대신, 토큰들과 우선순위가 달린 이름 있는 항 자리표시자(named term placeholder)가 섞인 열(sequence)을 받을 수 있습니다. 이 자리표시자들은 `=>` 오른쪽에서 참조할 수 있으며, 그 위치에서 파싱된 해당 항으로 치환됩니다. 우선순위 `p`를 가진 자리표시자는 그 위치에서 우선순위가 적어도 `p`인 표기만 받아들입니다.

따라서 문자열 `a + b + c`는 `a + (b + c)`와 같은 것으로 파싱될 수 없습니다. `infixl` 표기의 오른쪽 피연산자(operand)는 표기 자체보다 우선순위가 하나 더 높기 때문입니다. 반대로 `infixr`는 오른쪽 피연산자에 표기 자체의 우선순위를 그대로 사용하므로, `a ^ b ^ c`는 `a ^ (b ^ c)`로 파싱될 _수_ 있습니다. 직접 `notation`을 써서 다음과 같이 중위 표기를 도입하면

```lean
def wobble : α → β → γ := sorry

notation:65 lhs:65 " ~ " rhs:65 => wobble lhs rhs

variable (a : α) (b : β) (c : γ)
def wobble : α → β → γ := sorry
notation:65 lhs:65 " ~ " rhs:65 => wobble lhs rhs

```

우선순위만으로 결합성(associativity)이 충분히 정해지지 않는 경우, Lean의 파서는 기본적으로 오른쪽 결합(right associativity)을 택합니다. 좀 더 정확히 말하면, Lean의 파서는 모호한 문법(ambiguous grammar) 앞에서 지역적 _최장 파스(longest parse)_ 규칙을 따릅니다. 예를 들어 `a ~ b ~ c`에서 `a ~`의 오른쪽을 파싱할 때, 현재 우선순위가 허용하는 한 가능한 오래 파싱을 계속합니다. 즉 `b`에서 멈추지 않고 `~ c`까지 파싱합니다. 따라서 전체 항은 `a ~ (b ~ c)`와 동등합니다.

앞서 말했듯이, `notation` 명령을 사용하면 토큰과 자리표시자를 자유롭게 섞은 임의의 _mixfix_ 구문을 정의할 수 있습니다.

```lean
set_option quotPrecheck false

notation:max "(" e ")" => e
notation:10 Γ " ⊢ " e " : " τ => Typing Γ e τ
```

우선순위를 적지 않은 자리표시자는 기본값으로 `0`을 가지며, 따라서 그 자리에서 어떤 우선순위의 표기든 받아들입니다. 두 표기가 겹칠 때도 역시 최장 파스 규칙을 적용합니다.

```lean
notation:65 a " + " b:66 " + " c:66 => a + b - c
#eval 1 + 2 + 3  -- 0
```

새 표기가 이항(binary) 표기보다 우선됩니다. 이항 표기는 연쇄(chaining)되기 전에 `1 + 2`에서 파싱을 멈추기 때문입니다. 같은 최장 파스를 받아들이는 표기가 여럿이면, 선택은 정교화(elaboration) 단계로 미뤄지고, 정확히 하나의 과적재만 타입에 맞을 때만 성공합니다.

# 강제 형변환(Coercions)
%%%
tag := "coercions"
%%%

Lean에서는 자연수 타입 `Nat`와 정수 타입 `Int`가 서로 다릅니다. 하지만 자연수를 정수 안으로 포함시키는 함수 `Int.ofNat`가 있습니다. 즉 필요할 때는 임의의 자연수를 정수로 볼 수 있습니다. Lean에는 이런 종류의 _강제 형변환(coercion)_을 감지하고 삽입하는 메커니즘이 있습니다. 강제 형변환은 과적재된 연산자 `↑`를 사용해 명시적으로 요청할 수도 있습니다.

```lean
variable (m n : Nat)
variable (i j : Int)

#check i + m      -- i + ↑m : Int

#check i + m + j  -- i + ↑m + j : Int

#check i + m + n  -- i + ↑m + ↑n : Int
```

# 정보 출력(Displaying Information)
%%%
tag := "displaying-information"
%%%

Lean의 현재 상태(current state)와 현재 문맥에서 사용 가능한 객체 및 정리에 대한 정보를 질의(query)하는 방법은 여러 가지가 있습니다. 그중 가장 흔한 두 가지는 이미 본 `#check`와 `#eval`입니다. `#check`는 모든 인자를 명시적으로 만드는 `@` 연산자와 자주 함께 사용된다는 점을 기억하세요. 이 밖에도 `#print` 명령을 사용하여 어떤 식별자에 대한 정보든 얻을 수 있습니다. 그 식별자가 정의(definition)나 정리(theorem)를 뜻하면, Lean은 그 타입과 정의를 출력합니다. 상수(constant)나 공리(axiom)라면 그 사실과 함께 타입을 보여 줍니다.

```lean
-- 등식(equality) 예시
#check Eq

#check @Eq

#check Eq.symm

#check @Eq.symm

#print Eq.symm

-- 논리곱(And) 예시
#check And

#check And.intro

#check @And.intro

-- 사용자가 정의한 함수(user-defined function)
def foo {α : Type u} (x : α) : α := x

#check foo

#check @foo

#print foo
```

# 옵션 설정하기(Setting Options)
%%%
tag := "setting-options"
%%%

Lean은 자신의 동작을 제어하기 위해 사용자가 설정할 수 있는 여러 내부 변수(internal variable)를 유지합니다. 구문은 다음과 같습니다.

`set_option <name> <value>`

아주 유용한 옵션 집합 중 하나는 Lean의 _pretty printer_가 항(term)을 출력하는 방식을 제어합니다. 다음 옵션들은 `true` 또는 `false` 값을 받습니다.

```
pp.explicit  : 암시적 인자 표시
pp.universes : 숨겨진 우주 매개변수 표시
pp.notation  : 정의된 표기를 사용해 출력
```

예를 들어 다음 설정을 하면 출력이 훨씬 길어집니다.

```lean
set_option pp.explicit true
set_option pp.universes true
set_option pp.notation false

#check 2 + 2 = 4

#reduce (fun x => x + 2) = (fun x => x + 3)

#check (fun x => x + 1) 1
```

`set_option pp.all true` 명령은 이 설정들을 한꺼번에 수행하고, `set_option pp.all false`는 이전 값으로 되돌립니다. 추가 정보를 더 많이 출력하는 것은 증명을 디버깅하거나 난해한 오류 메시지를 이해하려 할 때 매우 유용합니다. 다만 정보가 너무 많으면 부담스러울 수 있으며, 보통의 상호작용에서는 Lean의 기본값으로도 충분한 경우가 많습니다.

# 라이브러리 사용하기(Using the Library)
%%%
tag := "using-the-library"
%%%

Lean을 효과적으로 사용하려면 라이브러리 안의 정의와 정리를 필연적으로 활용하게 됩니다. 파일 처음의 `import` 명령이 다른 파일에서 미리 컴파일된 결과를 가져오고, import가 추이적이라는 점을 기억하세요. 즉 `Foo`를 import했고 `Foo`가 `Bar`를 import한다면, `Bar`의 정의와 정리도 사용할 수 있습니다. 하지만 더 짧은 이름을 제공하는 네임스페이스 열기(open)는 자동으로 이어지지 않습니다. 각 파일에서 여러분이 쓰고 싶은 네임스페이스를 직접 열어야 합니다.

일반적으로 라이브러리와 그 내용을 잘 아는 것은 중요합니다. 그래야 어떤 정리, 정의, 표기, 자원이 사용 가능한지 알 수 있습니다. 곧 보겠지만 Lean 편집기 모드도 필요한 것을 찾는 데 도움을 주지만, 라이브러리 내용을 직접 살펴보는 일은 대개 피할 수 없습니다. Lean 표준 라이브러리는 온라인 GitHub에서도 볼 수 있습니다.

- https://github.com/leanprover/lean4/tree/master/src/Init

- https://github.com/leanprover/lean4/tree/master/src/Std

GitHub의 브라우저 인터페이스를 사용하면 이 디렉터리와 파일의 내용을 볼 수 있습니다. Lean을 자신의 컴퓨터에 설치했다면 `lean` 폴더 안에서 파일 관리자를 사용해 탐색할 수도 있습니다. 각 파일 맨 위의 주석 헤더(comment header)는 추가 정보를 제공합니다.

Lean 라이브러리 개발자들은 필요한 정리 이름을 추측하거나, 이를 지원하는 Lean 모드 편집기에서 탭 완성(tab completion)으로 찾기 쉽도록 일반적인 명명 지침(naming guidelines)을 따릅니다. 식별자는 보통 `camelCase`, 타입은 `CamelCase`를 사용합니다. 정리 이름은 서로 다른 구성 요소를 `_`로 구분한 설명적 이름(descriptive name)을 주로 씁니다. 종종 정리 이름은 단지 결론 자체를 묘사합니다.

```lean
#check Nat.succ_ne_zero

#check Nat.zero_add

#check Nat.mul_one

#check Nat.le_of_succ_le_succ

open Nat
```

Lean의 식별자는 계층적 네임스페이스로 조직될 수 있다는 점을 기억하세요. 예를 들어 `Nat` 네임스페이스 안의 정리 `le_of_succ_le_succ`의 완전한 이름은 `Nat.le_of_succ_le_succ`이지만, `open Nat` 명령을 쓰면 더 짧은 이름을 사용할 수 있습니다. 단, `protected`로 표시되지 않은 이름에 한합니다. 귀납적 타입과 구조체(structures and records)를 다루는 장에서 보겠지만, Lean에서 구조체나 귀납적 데이터 타입을 정의하면 관련 연산들이 자동 생성되고, 이들은 정의되는 타입과 같은 이름의 네임스페이스에 저장됩니다. 예를 들어 곱 타입(product type)에는 다음 연산들이 딸려 있습니다.

```lean
#check @Prod.mk

#check @Prod.fst

#check @Prod.snd

#check @Prod.rec
```

첫 번째는 쌍(pair)을 구성하는 데 쓰이고, 다음 두 개 `Prod.fst`, `Prod.snd`는 두 성분을 투영(project)합니다. 마지막 `Prod.rec`는 두 성분에 대한 함수로부터 곱 타입 위의 함수를 정의하는 또 다른 메커니즘을 제공합니다. `Prod.rec` 같은 이름은 _protected_이므로, `Prod` 네임스페이스가 열려 있어도 완전한 이름을 사용해야 합니다.

명제는 타입이다(propositions as types) 대응에 따라 논리 연결사(logical connectives)도 귀납적 타입의 인스턴스이므로, 우리는 이들에도 점 표기(dot notation)를 자주 사용합니다.

```lean
#check @And.intro

#check @And.casesOn

#check @And.left

#check @And.right

#check @Or.inl

#check @Or.inr

#check @Or.elim

#check @Exists.intro

#check @Exists.elim

#check @Eq.refl

#check @Eq.subst
```

# 자동으로 묶이는 암시적 인자(Auto Bound Implicit Arguments)
%%%
tag := "auto-bound-implicit-arguments"
%%%

앞 절에서는 암시적 인자 덕분에 함수 사용이 더 편리해진다는 것을 보았습니다. 하지만 `compose` 같은 함수조차 정의할 때는 여전히 꽤 장황합니다. 특히 우주 다형적(universe polymorphic) `compose`는 이전에 정의한 것보다 더 장황합니다.

```lean
universe u v w

def compose {α : Type u} {β : Type v} {γ : Type w}
    (g : β → γ) (f : α → β) (x : α) : γ :=
  g (f x)
```

`compose`를 정의할 때 우주 매개변수를 직접 적으면 `universe` 명령도 생략할 수 있습니다.

```lean
def compose.{u, v, w}
    {α : Type u} {β : Type v} {γ : Type w}
    (g : β → γ) (f : α → β) (x : α) : γ :=
  g (f x)
```

Lean 4는 _자동으로 묶이는 암시적 인자(auto bound implicit arguments)_ 라는 새 기능을 지원합니다. 이 기능 덕분에 `compose` 같은 함수를 훨씬 편하게 쓸 수 있습니다. Lean이 선언(declaration)의 헤더를 처리할 때, 묶이지 않은 식별자(unbound identifier)가 있으면 자동으로 암시적 인자에 추가합니다. 따라서 이 기능을 사용하면 `compose`를 다음처럼 쓸 수 있습니다.

```lean
def compose (g : β → γ) (f : α → β) (x : α) : γ :=
  g (f x)

#check @compose -- @compose : {β : Sort u_1} → {γ : Sort u_2} → {α : Sort u_3} → (β → γ) → (α → β) → α → γ
```

Lean이 `Type` 대신 `Sort`를 사용한 더 일반적인 타입을 추론했다는 점에 유의하세요.

우리는 이 기능을 매우 좋아하며 Lean 구현에도 광범위하게 사용합니다. 하지만 일부 사용자는 이것이 불편할 수 있다는 점도 알고 있습니다. 그래서 `set_option autoImplicit false` 명령으로 비활성화할 수 있습니다.

```lean
set_option autoImplicit false

/--
error: Unknown identifier `β`
---
error: Unknown identifier `γ`
---
error: Unknown identifier `α`
---
error: Unknown identifier `β`
---
error: Unknown identifier `α`
---
error: Unknown identifier `γ`
-/
#guard_msgs in
def compose (g : β → γ) (f : α → β) (x : α) : γ :=
  g (f x)
```

# 암시적 람다(Implicit Lambdas)
%%%
tag := "implicit-lambdas"
%%%

표현식의 기대 타입(expected type)이 아직 암시적 인자를 기다리는 함수일 때, 정교화기(elaborator)는 자동으로 해당 람다(lambda)를 도입합니다. 예를 들어 `pure`의 타입은 첫 번째 인자가 암시적 타입 `α`라고 말하지만, `ReaderT.pure`의 첫 번째 인자는 reader monad의 문맥 타입 `ρ`입니다. Lean은 이를 자동으로 `fun {α} => ...`로 감싸 주며, 덕분에 본문(body) 안의 암시적 인자들을 정교화기가 올바르게 채울 수 있습니다.

```lean
variable (ρ : Type) (m : Type → Type) Monad m

instance : Monad (ReaderT ρ m) where
  pure := ReaderT.pure
  bind := ReaderT.bind
```

사용자는 `@`를 쓰거나 `{}` 혹은 `[]` 바인더 주석을 가진 람다 식을 직접 써서 암시적 람다 기능을 끌 수 있습니다. 다음은 몇 가지 예입니다.

```lean
set_option linter.unusedVariables false
namespace Ex2

def id1 : {α : Type} → α → α :=
  fun x => x

def listId : List ({α : Type} → α → α) :=
  (fun x => x) :: []

-- 이 예에서는 암시적 람다 도입(implicit lambda introduction)이 비활성화되어 있습니다. 이유는
-- `fun` 앞에 `@`를 사용했기 때문입니다
def id2 : {α : Type} → α → α :=
  @fun α (x : α) => id1 x

def id3 : {α : Type} → α → α :=
  @fun α x => id1 x

def id4 : {α : Type} → α → α :=
  fun x => id1 x

-- 이 예에서는 암시적 람다 도입(implicit lambda introduction)이 비활성화되어 있습니다
-- 바인더 표기(binder annotation) `{...}`를 사용했기 때문입니다
def id5 : {α : Type} → α → α :=
  fun {α} x => id1 x

end Ex2
```

# 단순 함수를 위한 문법 설탕(Sugar for Simple Functions)
%%%
tag := "sugar-for-simple-functions"
%%%

Lean에는 `fun` 대신 익명 자리표시자(anonymous placeholder)를 사용해 단순한 함수를 기술하는 표기가 있습니다. 항(term)의 일부로 `·`가 나타나면, 가장 가까운 바깥 괄호가 그 `·`를 인자로 받는 함수가 됩니다. 괄호 안에 다른 괄호 없이 여러 자리표시자가 있으면, 그것들은 왼쪽에서 오른쪽 순서로 인자가 됩니다. 몇 가지 예를 보겠습니다.

```lean
namespace Ex3

#check (· + 1) -- fun x => x + 1 : Nat → Nat

#check (2 - ·) -- fun x => 2 - x : Nat → Nat

#eval 1, 2, 3, 4, 5.foldl (· * ·) 1 -- 120

def f (x y z : Nat) :=
  x + y + z

#check (f · 1 ·) -- fun x1 x2 => f x1 1 x2 : Nat → Nat → Nat

#eval (1, 2), (3, 4), (5, 6).map (·.1) -- 1, 3, 5

end Ex3
```

중첩 괄호(nested parentheses)는 새로운 함수를 도입합니다. 다음 예에서는 서로 다른 두 개의 람다 식이 생성됩니다.

```lean
#check (Prod.mk · (· + 1)) -- fun x => (x, fun x => x + 1) : ?m.2 → ?m.2 × (Nat → Nat)
```

# 이름 붙은 인자(Named Arguments)
%%%
tag := "named-arguments"
%%%

이름 붙은 인자(named arguments)는 인자의 위치(position)가 아니라 매개변수(parameter) 이름과의 일치로 특정 인자를 지정하게 해 줍니다. 매개변수 순서를 기억하지 못하지만 이름은 알고 있다면, 인자를 어떤 순서로든 넘길 수 있습니다. Lean이 추론하지 못한 암시적 매개변수의 값도 직접 제공할 수 있습니다. 또한 이름 붙은 인자는 각 인자가 무엇을 뜻하는지 드러내므로 코드의 가독성(readability)도 높여 줍니다.

```lean
def sum (xs : List Nat) :=
  xs.foldl (init := 0) (·+·)

#eval sum 1, 2, 3, 4
-- 10

example {a b : Nat} {p : Nat → Nat → Nat → Prop}
    (h₁ : p a b b) (h₂ : b = a) :
    p a a b :=
  Eq.subst (motive := fun x => p a x b) h₂ h₁
```

다음 예들에서는 이름 붙은 인자와 기본 인자(default argument)의 상호작용을 보여 줍니다.

```lean
def f (x : Nat) (y : Nat := 1) (w : Nat := 2) (z : Nat) :=
  x + y + w - z

example (x z : Nat) : f (z := z) x = x + 1 + 2 - z := rfl

example (x z : Nat) : f x (z := z) = x + 1 + 2 - z := rfl

example (x y : Nat) : f x y = fun z => x + y + 2 - z := rfl

example : f = (fun x z => x + 1 + 2 - z) := rfl

example (x : Nat) : f x = fun z => x + 1 + 2 - z := rfl

example (y : Nat) : f (y := 5) = fun x z => x + 5 + 2 - z := rfl

def g {α} Add α (a : α) (b? : Option α := none) (c : α) : α :=
  match b? with
  | none   => a + c
  | some b => a + b + c

variable {α} Add α

example : g = fun (a c : α) => a + c := rfl

example (x : α) : g (c := x) = fun (a : α) => a + x := rfl

example (x : α) : g (b? := some x) = fun (a c : α) => a + x + c := rfl

example (x : α) : g x = fun (c : α) => x + c := rfl

example (x y : α) : g x y = fun (c : α) => x + y + c := rfl
```

누락된 명시적 인자(explicit arguments)를 `_`로 채우기 위해 `..`를 사용할 수 있습니다. 이 기능은 이름 붙은 인자와 결합될 때 패턴(pattern)을 작성하는 데 유용합니다. 다음은 예시입니다.

```lean
inductive Term where
  | var    (name : String)
  | num    (val : Nat)
  | app    (fn : Term) (arg : Term)
  | lambda (name : String) (type : Term) (body : Term)

def getBinderName : Term → Option String
  | Term.lambda (name := n) .. => some n
  | _ => none

def getBinderType : Term → Option Term
  | Term.lambda (type := t) .. => some t
  | _ => none
```

생략 부호(ellipsis)는 Lean이 자동으로 추론할 수 있는 명시적 인자들이 많아 `_`를 길게 늘어놓고 싶지 않을 때도 유용합니다.

```lean
example (f : Nat → Nat) (a b c : Nat) : f (a + b + c) = f (a + (b + c)) :=
  congrArg f (Nat.add_assoc ..)
```
