import VersoManual
import TPiL.Examples

open Verso.Genre Manual
open TPiL



set_option pp.rawOnError true

#doc (Manual) "명제와 증명(Propositions and Proofs)" =>
%%%
tag := "propositions-and-proofs"
htmlSplit := .never
%%%

지금까지 여러분은 Lean에서 객체(objects)와 함수(functions)를 정의하는 몇 가지 방법을 보았습니다. 이 장에서는 의존형 이론(dependent type theory)의 언어를 사용하여 수학적 주장(mathematical assertions)과 증명(proofs)을 작성하는 방법도 설명하기 시작합니다.

# 타입으로서의 명제(Propositions as Types)
%%%
tag := "propositions-as-types"
%%%

의존형 이론의 언어로 정의된 객체들에 관한 주장을 증명하는 한 가지 전략은, 정의 언어(definition language) 위에 주장 언어(assertion language)와 증명 언어(proof language)를 별도로 얹는 것입니다. 하지만 굳이 언어를 이렇게 여러 개로 늘릴 이유는 없습니다. 의존형 이론은 유연하고 표현력이 풍부하므로, 주장과 증명을 동일한 일반 틀(framework) 안에서 표현하지 못할 이유가 없습니다.

예를 들어 명제(propositions)를 나타내기 위한 새로운 타입 `Prop`을 도입하고, 기존 명제들로부터 새로운 명제를 구성하는 생성자(constructors)들을 도입할 수 있습니다.

```lean
def Implies (p q : Prop) : Prop := p → q

#check And     -- And (a b : Prop) : Prop

#check Or      -- Or (a b : Prop) : Prop

#check Not     -- Not (a : Prop) : Prop

#check Implies -- Implies (p q : Prop) : Prop

variable (p q r : Prop)

#check And p q                      -- p ∧ q : Prop

#check Or (And p q) r               -- p ∧ q ∨ r : Prop

#check Implies (And p q) (And q p)  -- Implies (p ∧ q) (q ∧ p) : Prop
```

```lean
variable (p : Prop)
structure Proof (p : Prop) : Type where
  proof : p
variable (t : p) (q r : Prop)
def Implies (p q : Prop) : Prop := p → q
universe u
variable (t1 t2 : p) {α : Type u} {β : Type v}
```

그런 다음 각 원소 `p : Prop`에 대해, `p`의 증명들의 타입(type of proofs)인 또 다른 타입 `Proof p`를 도입할 수 있습니다. “공리(axiom)”는 그런 타입의 상수(constant)가 될 것입니다.

```lean
def Implies (p q : Prop) : Prop := p → q
structure Proof (p : Prop) : Type where
  proof : p

#check Proof   -- Proof (p : Prop) : Type

axiom and_commut (p q : Prop) : Proof (Implies (And p q) (And q p))

variable (p q : Prop)

#check and_commut p q     -- and_commut p q : Proof (Implies (p ∧ q) (q ∧ p))
```

하지만 공리들만으로는 충분하지 않습니다. 기존 증명들로부터 새로운 증명을 만드는 규칙(rules)도 필요합니다. 예를 들어 명제 논리(propositional logic)의 많은 증명 체계(proof systems)에는 _모두스 포넨스(modus ponens)_ 규칙이 있습니다.

> `Implies p q`의 증명이 있고 `p`의 증명이 있으면, `q`의 증명을 얻는다.

이를 다음과 같이 표현할 수 있습니다.

```lean
def Implies (p q : Prop) : Prop := p → q
structure Proof (p : Prop) : Type where
  proof : p

axiom modus_ponens (p q : Prop) :
  Proof (Implies p q) → Proof p →
  Proof q
```

명제 논리의 자연 연역(natural deduction) 체계는 보통 다음 규칙에도 의존합니다.

> `p`를 가설(hypothesis)로 가정했을 때 `q`의 증명이 있다면, 그 가설을 “소거(cancel)”하여 `Implies p q`의 증명을 얻을 수 있다.

이를 다음과 같이 나타낼 수 있습니다.

```lean
def Implies (p q : Prop) : Prop := p → q
structure Proof (p : Prop) : Type where
  proof : p

axiom implies_intro (p q : Prop) :
  (Proof p → Proof q) → Proof (Implies p q)
```

이 접근은 주장과 증명을 구성하는 꽤 합리적인 방법을 제공합니다. 그러면 표현식 `t`가 주장 `p`의 올바른 증명인지 판단하는 일은, 단순히 `t`의 타입이 `Proof p`인지 확인하는 문제가 됩니다.

하지만 몇 가지 단순화(simplifications)가 가능합니다. 우선 `Proof p`를 매번 반복해서 쓰지 않기 위해, `Proof p`와 `p` 자체를 동일시(conflate)할 수 있습니다. 즉 `p : Prop`가 있을 때 `p`를 그것의 증명들의 타입, 곧 하나의 타입으로 해석하는 것입니다. 그러면 `t : p`를 “`t`는 `p`의 증명이다”라는 주장으로 읽을 수 있습니다.

더 나아가, 이렇게 동일시를 하면 함의(implication)에 대한 규칙들 덕분에 `Implies p q`와 `p → q` 사이를 자유롭게 오갈 수 있음을 알 수 있습니다. 다시 말해 명제 `p`, `q` 사이의 함의는, `p`의 임의의 원소를 `q`의 원소로 보내는 함수(function)가 있다는 것과 대응합니다. 따라서 연결사(connective) `Implies`를 따로 도입하는 일은 완전히 중복(redundant)됩니다. 의존형 이론에서 원래 사용하던 함수 공간(function space) 생성자 `p → q`를 그대로 함의의 개념으로 사용할 수 있습니다.

이것이 바로 구성 계산법(Calculus of Constructions), 따라서 Lean이 따르는 접근입니다. 자연 연역 증명 체계에서의 함의 규칙이 함수의 추상화(abstraction)와 적용(application)을 지배하는 규칙과 정확히 대응한다는 사실은 _커리-하워드 동형(Curry-Howard isomorphism)_ 또는 _명제는 타입이다(propositions-as-types)_ 패러다임이라고 불립니다. 실제로 타입 `Prop`은 지난 장에서 설명한 타입 계층(type hierarchy)의 맨 아래에 있는 `Sort 0`에 대한 문법 설탕(syntactic sugar)에 불과합니다. 더 나아가 `Type u` 역시 `Sort (u+1)`의 문법 설탕입니다. `Prop`에는 몇 가지 특별한 성질이 있지만, 다른 타입 우주(type universes)와 마찬가지로 화살표 생성자(arrow constructor)에 대해 닫혀 있습니다. 즉 `p q : Prop`이면 `p → q : Prop`입니다.

명제를 타입으로 보는 방식은 적어도 두 가지로 이해할 수 있습니다. 논리와 수학을 구성적(constructive) 관점에서 보는 이들에게 이것은 명제가 무엇인지에 대한 충실한 표현입니다. 명제 `p`는 일종의 데이터 타입(data type), 곧 어떤 데이터가 `p`의 증명이 되는지를 규정하는 명세(specification)를 나타냅니다. 그러면 `p`의 증명은 단지 올바른 타입을 가진 객체 `t : p`일 뿐입니다.

이런 이념에 기울지 않는 사람은 이것을 단순한 부호화 기법(coding trick)으로 볼 수도 있습니다. 각 명제 `p`에 대해, `p`가 거짓(false)이면 공집합(empty)이고 참(true)이면 하나의 원소(예컨대 `*`)만 갖는 타입을 대응시킨다고 생각하는 것입니다. 후자의 경우, `p`에 대응된 타입이 _거주 가능하다(inhabited)_ 고 말합니다. 함수 적용과 추상화의 규칙이 `Prop`의 어떤 원소가 거주 가능한지를 추적하는 데 편리하게 도움을 준다는 것이 핵심입니다. 따라서 원소 `t : p`를 구성한다는 것은 곧 `p`가 참임을 알려 줍니다. `p`의 거주자를 “`p`가 참이라는 사실”로 생각해도 됩니다. `p → q`의 증명은 “`p`가 참이라는 사실”을 이용해 “`q`가 참이라는 사실”을 얻습니다.

실제로 임의의 명제 `p : Prop`에 대해 Lean의 커널(kernel)은 두 원소 `t1 t2 : p`를 정의상 동등(definitionally equal)한 것으로 다룹니다. 이것은 `(fun x => t) s`와 `t[s/x]`를 정의상 동등하게 다루는 것과 비슷합니다. 이를 _증명 무관성(proof irrelevance)_이라고 하며, 앞 단락의 해석과 잘 부합합니다. 이는 의존형 이론의 언어 안에서 증명 `t : p`를 평범한 객체처럼 다룰 수는 있지만, 그 증명은 `p`가 참이라는 사실 이상의 정보를 담지 않는다는 뜻입니다.

우리가 제시한 두 가지 사고방식은 근본적인 방식으로 다릅니다. 구성주의적 관점에서는 증명은 의존형 이론의 적절한 표현식들로 _지시(denote)_ 되는 추상적 수학적 객체입니다. 반대로 위의 부호화 기법 관점에서 보면, 표현식 자체는 별로 흥미로운 어떤 것을 지시하지 않습니다. 오히려 우리가 그 표현식을 써 내려가고 그것이 올바르게 타입 붙음(well-typed)되었는지 검사할 수 있다는 사실이, 해당 명제가 참임을 보장합니다. 다시 말해 표현식 _그 자체_가 증명입니다.

아래의 설명에서는 이 두 말하기 방식을 오가게 될 것입니다. 때로는 어떤 표현식이 명제의 증명을 “구성한다”, “생산한다”, “반환한다”고 말할 것이고, 다른 때에는 그것이 곧 그런 증명이라고 말할 것입니다. 이는 컴퓨터 과학자들이 때때로 구문(syntax)과 의미(semantics)의 구분을 흐리면서, 어떤 프로그램이 특정 함수를 “계산한다”고 말하기도 하고, 다른 때에는 마치 그 프로그램이 바로 그 함수인 것처럼 말하기도 하는 것과 비슷합니다.

어쨌든 중요한 것은 결론(bottom line)입니다. 의존형 이론의 언어로 수학적 주장을 형식적으로 표현하려면 `p : Prop`인 항(term)을 제시해야 합니다. 그 주장을 _증명(prove)_ 하려면 `t : p`인 항을 제시해야 합니다. 증명 보조기(proof assistant)로서 Lean의 과제는, 우리가 그런 항 `t`를 구성하도록 돕고, 그것이 올바른 형태(well-formed)이며 올바른 타입을 갖는지 검증하는 것입니다.

# 타입으로서의 명제 다루기(Working with Propositions as Types)
%%%
tag := "working-with-propositions-as-types"
%%%

명제는 타입이라는 패러다임(propositions-as-types paradigm)에서는, `→`만 포함하는 정리(theorems)는 람다 추상화(lambda abstraction)와 함수 적용(function application)만으로 증명할 수 있습니다. Lean에서 `theorem` 명령은 새로운 정리를 도입합니다.

```lean
set_option linter.unusedVariables false
---
variable {p : Prop}
variable {q : Prop}

theorem t1 : p → q → p := fun hp : p => fun hq : q => hp
```

이 증명을, 데이터 타입(data types) `α`, `β`에 대해 타입 `α → β → α`를 갖는 표현식 `fun x : α => fun y : β => x`와 비교해 보세요. 이 표현식은 각각 타입 `α`, `β`를 갖는 인자 `x`, `y`를 받아 `x`를 반환하는 함수를 나타냅니다. `t1`의 증명도 같은 형태이며, 차이는 `p`, `q`가 `Type`의 원소가 아니라 `Prop`의 원소라는 점뿐입니다. 직관적으로 말해, `p → q → p`의 증명은 `p`와 `q`가 참이라고 가정하고, 첫 번째 가설을 사용해 결론 `p`가 참임을 (자명하게) 확립합니다.

`theorem` 명령은 사실상 `def` 명령의 한 버전이라는 점에 주목하세요. 명제와 타입의 대응 아래에서는 정리 `p → q → p`를 증명하는 것이 곧 그에 대응하는 타입의 원소를 정의하는 것과 같습니다. 커널의 타입 검사기(type checker) 입장에서는 둘 사이에 차이가 없습니다.

하지만 실용적인(pragmatic) 차이는 몇 가지 있습니다. 보통 정리의 “정의(definition)”를 펼쳐(unfold) 볼 필요는 없습니다. 증명 무관성에 의해 그 정리의 임의의 두 증명은 정의상 동등하기 때문입니다. 정리의 증명이 완성되고 나면, 일반적으로 우리는 그 증명이 _존재한다_는 사실만 알면 충분하며, 그 증명이 정확히 무엇인지는 중요하지 않습니다. 이러한 점을 고려해 Lean은 증명에 _기약 불가능(irreducible)_ 태그를 붙이며, 이는 파서(parser), 더 정확히는 _정교화기(elaborator)_에게 파일을 처리할 때 보통 그것들을 펼칠 필요가 없다는 힌트를 줍니다. 실제로 Lean은 대개 여러 증명을 병렬(parallel)로 처리하고 검사할 수 있습니다. 한 증명의 정확성을 판단하는 데 다른 증명의 세부 내용을 알 필요가 없기 때문입니다. 또한 섹션 변수(section variables)의 경우, 정의의 본문(body)에서 참조된 변수는 자동으로 매개변수(parameters)로 추가되지만, 정리에서는 그 정리의 타입(type)에 나타나는 변수만 추가됩니다. 이는 어떤 명제가 어떻게 증명되었는지가 그 명제 자체에 영향을 주어서는 안 되기 때문입니다.

보통의 정의들과 마찬가지로 `#print` 명령을 사용하면 정리의 증명을 볼 수 있습니다.

```lean
set_option linter.unusedVariables false
variable {p : Prop}
variable {q : Prop}

theorem t1 : p → q → p := fun hp : p => fun hq : q => hp

#print t1 -- theorem t1 : ∀ {p q : Prop}, p → q → p := fun {p q} hp hq => hp
```

람다 추상화 `hp : p`, `hq : q`를 `t1`의 증명에서 임시 가정(temporary assumptions)으로 볼 수 있다는 점에 주목하세요. Lean은 또한 `show` 문(statement)을 사용해 마지막 항 `hp`의 타입을 명시적으로 지정할 수 있게 합니다.

```lean
set_option linter.unusedVariables false
variable {p : Prop}
variable {q : Prop}

theorem t1 : p → q → p :=
  fun hp : p =>
  fun hq : q =>
  show p from hp
```

이처럼 추가 정보를 넣어 주면 증명의 명료성(clarity)이 높아지고, 증명을 작성할 때 오류를 더 쉽게 찾는 데 도움이 됩니다. `show` 명령은 타입을 주석처럼 달아(annotate) 줄 뿐이며, 내부적으로는 우리가 본 `t1`의 여러 표현 방식이 모두 같은 항(term)을 생성합니다.

일반적인 정의와 마찬가지로, 람다로 추상화된 변수들을 콜론(colon)의 왼쪽으로 옮길 수도 있습니다.

```lean
set_option linter.unusedVariables false
variable {p : Prop}
variable {q : Prop}

theorem t1 (hp : p) (hq : q) : p := hp

#print t1    -- theorem t1 : ∀ {p q : Prop}, p → q → p := fun {p q} hp hq => hp
```

정리 `t1`은 함수 적용(function application)처럼 사용할 수 있습니다.

```lean
set_option linter.unusedVariables false
variable {p : Prop}
variable {q : Prop}

theorem t1 (hp : p) (hq : q) : p := hp

axiom hp : p

theorem t2 : q → p := t1 hp
```

`axiom` 선언은 주어진 타입의 원소가 존재한다고 가정(postulate)하는 것이며, 논리적 일관성(logical consistency)을 해칠 수 있습니다. 예를 들어 공집합(empty type) `False`에 원소가 있다고 가정할 수도 있습니다.

```lean
axiom unsound : False
-- Everything follows from false
theorem ex : 1 = 0 :=
  False.elim unsound
```

```
variable {p q : Prop} (hp : p) {t1 : p → q → p}
```

“공리” `hp : p`를 선언한다는 것은, `hp`가 그 증거(witness)인 것처럼 `p`가 참이라고 선언하는 것과 같습니다. `t1 : p → q → p`라는 정리를 `hp : p`라는 사실에 적용하면 `t1 hp : q → p`라는 정리를 얻습니다.

정리 `t1`은 다음과 같이 쓸 수도 있음을 떠올려 봅시다.

```lean
set_option linter.unusedVariables false

theorem t1 {p q : Prop} (hp : p) (hq : q) : p := hp

#print t1
```

이제 `t1`의 타입은 `∀ {p q : Prop}, p → q → p`입니다. 이것은 “모든 명제 쌍 `p`, `q`에 대해 `p → q → p`가 성립한다”는 주장으로 읽을 수 있습니다. 예를 들어 모든 매개변수를 콜론의 오른쪽으로 옮겨 쓸 수도 있습니다.

```lean
set_option linter.unusedVariables false

theorem t1 : ∀ {p q : Prop}, p → q → p :=
  fun {p q : Prop} (hp : p) (hq : q) => hp
```

`p`, `q`가 변수(variables)로 선언되어 있으면 Lean은 그것들을 자동으로 일반화(generalize)해 줍니다.

```lean
variable {p q : Prop}

theorem t1 : p → q → p := fun (hp : p) (hq : q) => hp
```

이렇게 `t1`을 일반화하면, 서로 다른 명제 쌍들에 적용하여 일반 정리의 서로 다른 인스턴스(instances)를 얻을 수 있습니다.

```lean
set_option linter.unusedVariables false

theorem t1 (p q : Prop) (hp : p) (hq : q) : p := hp

variable (p q r s : Prop)

#check t1 p q                -- t1 p q : p → q → p
#check t1 r s                -- t1 r s : r → s → r
#check t1 (r → s) (s → r)    -- t1 (r → s) (s → r) : (r → s) → (s → r) → r → s

variable (h : r → s)

#check t1 (r → s) (s → r) h  -- t1 (r → s) (s → r) h : (s → r) → r → s
```

다시 한 번 말해, 명제는 타입이라는 대응(propositions-as-types correspondence)을 사용하면, 타입 `r → s`의 변수 `h`는 `r → s`가 성립한다는 가설(hypothesis) 또는 전제(premise)로 볼 수 있습니다.

또 다른 예로, 지난 장에서 다루었던 합성 함수(composition function)를 이번에는 타입 대신 명제(propositions)로 생각해 봅시다.

```lean
variable (p q r s : Prop)

theorem t2 (h₁ : q → r) (h₂ : p → q) : p → r :=
  fun h₃ : p =>
  show r from h₁ (h₂ h₃)
```

명제 논리의 정리로서 `t2`는 무엇을 말하고 있을까요?

또한 이 예제에서처럼 가설 이름에 숫자 유니코드 아래첨자(numeric Unicode subscripts)를 사용하는 것이 자주 유용하다는 점에 주목하세요. `\0`, `\1`, `\2`, ... 를 입력하면 됩니다.

# 명제 논리(Propositional Logic)
%%%
tag := "propositional-logic"
%%%

Lean은 표준적인 논리 연결사(logical connectives)와 표기법(notation)을 모두 정의해 둡니다. 명제 연결사(propositional connectives)에는 다음과 같은 표기가 대응합니다.

*
 * ASCII
 * 유니코드(Unicode)
 * 편집기 단축 입력(Editor shortcut)
 * 정의(Definition)

*
 * `True`
 * 
 * 
 * `True`

*
 * `False`
 * 
 * 
 * `False`

*
 * `Not`
 * ¬
 * `\not`, `\neg`
 * `Not`

*
 * /\
 * ∧
 * `\and`
 * `And`

*
 * \/
 * ∨
 * `\or`
 * `Or`

*
 * ->
 * →
 * `\to`, `\r`, `\imp`
 * 

*
 * <->
 * ↔
 * `\iff`, `\lr`
 * `Iff`

이들은 모두 `Prop` 값을 가집니다.

```lean
variable (p q : Prop)

#check p → q → p ∧ q

#check ¬p → p ↔ False

#check p ∨ q → q ∨ p
```

```
variable (p q r a b c d e : Prop)
```

연산 우선순위(order of operations)는 다음과 같습니다. 단항 부정(unary negation) `¬`가 가장 강하게 결합하고, 그 다음이 `∧`, 그 다음이 `∨`, 그 다음이 `→`, 마지막이 `↔`입니다. 예를 들어 `a ∧ b → c ∨ d ∧ e`는 `(a ∧ b) → (c ∨ (d ∧ e))`를 뜻합니다. `→`가 오른쪽 결합(right-associative)이라는 점을 기억하세요. (인자들이 다른 `Type`이 아니라 `Prop`의 원소가 되었다고 해서 달라지는 것은 없습니다.) 다른 이항 연결사(binary connectives)도 마찬가지입니다. 따라서 `p q r : Prop`가 있을 때 `p → q → r`는 “`p`이면, `q`이면, `r`이다”로 읽습니다. 이것은 `p ∧ q → r`의 “커리화된(curried)” 형태입니다.

지난 장에서 우리는 람다 추상화(lambda abstraction)를 `→`에 대한 “도입 규칙(introduction rule)”로 볼 수 있다고 말했습니다. 지금의 맥락에서 그것은 함의를 “도입”하거나 확립하는 방법을 보여 줍니다. 함수 적용(application)은 “제거 규칙(elimination rule)”으로 볼 수 있으며, 증명 안에서 함의를 “제거”하거나 사용하는 방법을 보여 줍니다. 다른 명제 연결사들은 Lean 라이브러리에 정의되어 있고 자동으로 import됩니다. 각 연결사에는 그에 대응하는 표준 도입 및 제거 규칙(canonical introduction and elimination rules)이 함께 제공됩니다.

## 논리곱(Conjunction)
%%%
tag := "conjunction"
%%%

```
variable (p q : Prop) (h1 : p) (h2 : q)
```

표현식 `And.intro h1 h2`는 증명 `h1 : p`, `h2 : q`로부터 `p ∧ q`의 증명을 만듭니다. `And.intro`를 _논리곱 도입(and-introduction)_ 규칙이라고 부르는 것이 일반적입니다. 다음 예에서는 `And.intro`를 사용해 `p → q → p ∧ q`의 증명을 만듭니다.

```lean
variable (p q : Prop)

example (hp : p) (hq : q) : p ∧ q := And.intro hp hq

#check fun (hp : p) (hq : q) => And.intro hp hq
```

`example` 명령은 정리(theorem)를 이름 붙이거나 영구 문맥(permanent context)에 저장하지 않고 진술합니다. 본질적으로는 주어진 항(term)이 지시된 타입을 갖는지만 검사합니다. 설명용(illustration)으로 편리하며, 앞으로도 자주 사용할 것입니다.

```
variable (p q : Prop) (h : p ∧ q)
```

표현식 `And.left h`는 증명 `h : p ∧ q`로부터 `p`의 증명을 만들고, 마찬가지로 `And.right h`는 `q`의 증명입니다. 이들은 보통 왼쪽 및 오른쪽 _논리곱 제거(and-elimination)_ 규칙으로 알려져 있습니다.

```lean
variable (p q : Prop)

example (h : p ∧ q) : p := And.left h
example (h : p ∧ q) : q := And.right h
```

이제 다음과 같은 증명 항(proof term)으로 `p ∧ q → q ∧ p`를 증명할 수 있습니다.

```lean
variable (p q : Prop)

example (h : p ∧ q) : q ∧ p :=
  And.intro (And.right h) (And.left h)
```

```
variable (p q : Prop) (hp : p) (hq : q) (α β : Type) (a : α) (b : β)

```

논리곱 도입과 제거는 데카르트 곱(Cartesian product)에 대한 쌍 만들기(pairing)와 사영(projection) 연산과 유사하다는 점에 주목하세요. 차이는 `hp : p`, `hq : q`가 있을 때 `And.intro hp hq`는 타입 `p ∧ q : Prop`을 갖는 반면, `a : α`, `b : β`가 있을 때 `Prod.mk a b`는 타입 `α × β : Type`을 갖는다는 점입니다. `Prod`는 `Prop`에 사용할 수 없고, `And`는 `Type`에 사용할 수 없습니다. `∧`와 `×`의 유사성은 커리-하워드 동형(Curry-Howard isomorphism)의 또 다른 예이지만, 함의와 함수 공간(function space) 생성자와는 달리 Lean에서는 `∧`와 `×`를 별도로 다룹니다. 이 유비(analogy)를 염두에 두면, 방금 구성한 증명은 쌍의 원소를 뒤바꾸는 함수와 비슷합니다.

이후 구조체와 레코드(Structures and Records) 장에서 보겠지만, Lean의 어떤 타입들은 _구조체(structures)_ 입니다. 즉 적절한 인자들의 열(sequence)로부터 그 타입의 원소를 만드는 하나의 표준 _생성자(constructor)_로 정의됩니다. 모든 `p q : Prop`에 대해 `p ∧ q`가 바로 그런 예입니다. 원소를 만드는 표준적인 방법은 적절한 인자 `hp : p`, `hq : q`에 `And.intro`를 적용하는 것입니다. Lean은 관련 타입을 문맥으로부터 추론할 수 있는 경우, 이런 상황에서 익명 생성자(anonymous constructor) 표기 `⟨arg1, arg2, ...⟩`를 사용할 수 있게 합니다. 특히 `And.intro hp hq` 대신 `⟨hp, hq⟩`라고 쓸 수 있는 경우가 많습니다.

```lean
variable (p q : Prop)
variable (hp : p) (hq : q)

#check (⟨hp, hq⟩ : p ∧ q)
```

이 각괄호(angle brackets)는 각각 `\<`, `\>`를 입력해 얻습니다.

```
inductive Foo where | mk
inductive Bar where | mk : Foo → Bar
variable (e : Foo)
def Foo.bar (x : Foo) : Bar := .mk x
```

Lean은 또 다른 유용한 구문 장치(syntactic gadget)를 제공합니다. 귀납적 타입 `Foo`의 표현식 `e`가 있으면(필요하다면 일부 인자에 적용된 상태라도), 표기 `e.bar`는 `Foo.bar e`의 축약형입니다. 이것은 이름공간(namespace)을 열지 않고도 함수에 접근할 수 있는 편리한 방법을 제공합니다. 예를 들어 아래 두 표현식은 같은 뜻입니다.

```lean
variable (xs : List Nat)

#check List.length xs

#check xs.length
```

```
variable (p q : Prop) (h : p ∧ q)
```

따라서 `h : p ∧ q`가 있으면 `And.left h` 대신 `h.left`, `And.right h` 대신 `h.right`라고 쓸 수 있습니다. 그러므로 위의 예제 증명은 다음과 같이 더 편하게 다시 쓸 수 있습니다.

```lean
variable (p q : Prop)

example (h : p ∧ q) : q ∧ p :=
  ⟨h.right, h.left⟩
```

간결함(brevity)과 난해함(obfuscation) 사이에는 미묘한 경계가 있어서, 이렇게 정보를 생략하면 오히려 증명이 읽기 어려워질 때도 있습니다. 하지만 위와 같이 단순한 구성에서, `h`의 타입과 구성 목표가 분명할 때는 이 표기법이 깔끔하고 효과적입니다.

`And.`처럼 생긴 구조는 반복해서 쓰는 경우가 많습니다. Lean은 오른쪽으로 결합하는(right-associative) 중첩 생성자(nested constructors)를 평탄화(flatten)하는 것도 허용하므로, 다음 두 증명은 동등합니다.

```lean
variable (p q : Prop)

example (h : p ∧ q) : q ∧ p ∧ q :=
  ⟨h.right, ⟨h.left, h.right⟩⟩

example (h : p ∧ q) : q ∧ p ∧ q :=
  ⟨h.right, h.left, h.right⟩
```

이 기능도 자주 유용합니다.

## 논리합(Disjunction)
%%%
tag := "disjunction"
%%%

```
variable (p q : Prop) (hp : p) (hq : q)
```

표현식 `Or.intro_left q hp`는 증명 `hp : p`로부터 `p ∨ q`의 증명을 만듭니다. 마찬가지로 `Or.intro_right p hq`는 증명 `hq : q`를 이용해 `p ∨ q`의 증명을 만듭니다. 이들은 왼쪽과 오른쪽 _논리합 도입(or-introduction)_ 규칙입니다.

```lean
variable (p q : Prop)
example (hp : p) : p ∨ q := Or.intro_left q hp
example (hq : q) : p ∨ q := Or.intro_right p hq
```

```
variable (p q r : Prop) (hpq : p ∨ q) (hpr : p → r) (hqr : q → r)
```

_논리합 제거(or-elimination)_ 규칙은 약간 더 복잡합니다. 아이디어는 `p ∨ q`로부터 `r`을 증명할 수 있다는 것입니다. 단 `p`로부터 `r`이 따르고, `q`로부터도 `r`이 따름을 보여야 합니다. 다시 말해 경우 나누기(proof by cases)입니다. 표현식 `Or.elim hpq hpr hqr`에서 `Or.elim`은 세 인자 `hpq : p ∨ q`, `hpr : p → r`, `hqr : q → r`를 받아 `r`의 증명을 생성합니다. 다음 예에서는 `Or.elim`을 사용해 `p ∨ q → q ∨ p`를 증명합니다.

```lean
variable (p q r : Prop)

example (h : p ∨ q) : q ∨ p :=
  Or.elim h
    (fun hp : p =>
      show q ∨ p from Or.intro_right q hp)
    (fun hq : q =>
      show q ∨ p from Or.intro_left p hq)
```

대부분의 경우 `Or.intro_right`, `Or.intro_left`의 첫 번째 인자는 Lean이 자동으로 추론할 수 있습니다. 그래서 Lean은 `Or.intro_right _`, `Or.intro_left _`의 축약형(shorthand)으로 볼 수 있는 `Or.inr`, `Or.inl`을 제공합니다. 따라서 위의 증명 항은 더 간결하게 다음과 같이 쓸 수 있습니다.

```lean
variable (p q r : Prop)

example (h : p ∨ q) : q ∨ p :=
  Or.elim h (fun hp => Or.inr hp) (fun hq => Or.inl hq)
```

전체 표현식 안에는 Lean이 `hp`, `hq`의 타입까지 추론할 만큼 충분한 정보가 있습니다. 하지만 더 긴 버전에서 타입 주석(type annotations)을 적어 주면 증명이 더 읽기 쉬워지고, 오류를 잡고 디버깅(debugging)하는 데에도 도움이 됩니다.

```
variable (h : p ∨ q)
```

`Or`에는 생성자(constructor)가 두 개 있으므로 익명 생성자 표기법은 사용할 수 없습니다. 하지만 `Or.elim h` 대신 `h.elim`이라고 쓸 수는 있습니다.

```lean
variable (p q r : Prop)

example (h : p ∨ q) : q ∨ p :=
  h.elim (fun hp => Or.inr hp) (fun hq => Or.inl hq)
```

이런 축약 표기가 가독성(readability)을 높이는지 떨어뜨리는지는 다시 한 번 스스로 판단해서 사용해야 합니다.

## 부정과 거짓(Negation and Falsity)
%%%
tag := "negation-and-falsity"
%%%

```
variable (p q : Prop) (hnp : ¬ p) (hp : p)
```

부정(negation) `¬p`는 사실상 `p → False`로 정의되므로, `p`로부터 모순(contradiction)을 이끌어 내면 `¬p`를 얻게 됩니다. 마찬가지로 `hnp hp`는 `hp : p`와 `hnp : ¬p`로부터 `False`의 증명을 만듭니다. 다음 예는 이 두 규칙을 사용해 `(p → q) → ¬q → ¬p`의 증명을 만듭니다. (`¬` 기호는 `\not` 또는 `\neg`로 입력합니다.)

```lean
variable (p q : Prop)

example (hpq : p → q) (hnq : ¬q) : ¬p :=
  fun hp : p =>
  show False from hnq (hpq hp)
```

연결사 `False`에는 단 하나의 제거 규칙(elimination rule)인 `False.elim`만 있습니다. 이것은 모순으로부터는 어떤 것이든 따라나온다는 사실을 표현합니다. 이 규칙은 흔히 _ex falso_ (정식으로는 _ex falso sequitur quodlibet_) 또는 _폭발 원리(principle of explosion)_ 라고도 불립니다.

```lean
variable (p q : Prop)

example (hp : p) (hnp : ¬p) : q := False.elim (hnp hp)
```

거짓으로부터 따라나오는 임의의 사실 `q`는 `False.elim`의 암묵적 인자(implicit argument)이며, 자동으로 추론됩니다. 상충하는 가설들로부터 임의의 사실을 도출하는 이 패턴은 매우 흔하므로 `absurd`라는 이름으로 제공됩니다.

```lean
variable (p q : Prop)

example (hp : p) (hnp : ¬p) : q := absurd hp hnp
```

예를 들어 다음은 `¬p → q → (q → p) → r`의 증명입니다.

```lean
variable (p q r : Prop)

example (hnp : ¬p) (hq : q) (hqp : q → p) : r :=
  absurd (hqp hq) hnp
```

참고로 `False`가 제거 규칙만 갖는 것과 마찬가지로, `True`는 도입 규칙(introduction rule) `True.intro : True`만 가집니다. 다시 말해 `True`는 단지 참이며, 그에 대한 표준 증명(canonical proof)은 `True.intro`입니다.

## 논리적 동치(Logical Equivalence)
%%%
tag := "logical-equivalence"
%%%

```
variable (p q : Prop) (h1 : p → q) (h2 : q → p) (h : p ↔ q)
```

표현식 `Iff.intro h1 h2`는 `h1 : p → q`, `h2 : q → p`로부터 `p ↔ q`의 증명을 만듭니다. 표현식 `Iff.mp h`는 `h : p ↔ q`로부터 `p → q`의 증명을 만들고, `Iff.mpr h`는 `q → p`의 증명을 만듭니다. 아래는 `p ∧ q ↔ q ∧ p`의 증명입니다.

```lean
variable (p q : Prop)

theorem and_swap : p ∧ q ↔ q ∧ p :=
  Iff.intro
    (fun h : p ∧ q =>
     show q ∧ p from And.intro (And.right h) (And.left h))
    (fun h : q ∧ p =>
     show p ∧ q from And.intro (And.right h) (And.left h))

#check and_swap p q    -- and_swap p q : p ∧ q ↔ q ∧ p

variable (h : p ∧ q)
example : q ∧ p := Iff.mp (and_swap p q) h
```

앞 방향(forward direction)과 뒤 방향(backward direction)의 증명으로부터 `p ↔ q`의 증명을 구성할 때 익명 생성자 표기(anonymous constructor notation)를 사용할 수 있고, `mp`, `mpr`에 대해서도 점 표기법(dot notation)을 사용할 수 있습니다. 따라서 위 예들은 더 간결하게 다음과 같이 쓸 수 있습니다.

```lean
variable (p q : Prop)

theorem and_swap : p ∧ q ↔ q ∧ p :=
  ⟨ fun h => ⟨h.right, h.left⟩, fun h => ⟨h.right, h.left⟩ ⟩

example (h : p ∧ q) : q ∧ p := (and_swap p q).mp h
```

# 보조 부목표 도입하기(Introducing Auxiliary Subgoals)
%%%
tag := "introducing-auxiliary-subgoals"
%%%

이제 Lean이 긴 증명을 구조화하는 데 제공하는 또 다른 장치(device)인 `have` 구문(construct)을 소개하기에 좋은 시점입니다. 이것은 증명 안에 보조 부목표(auxiliary subgoal)를 도입합니다. 아래는 이전 절의 예를 조금 변형한 간단한 예입니다.

```lean
variable (p q : Prop)

example (h : p ∧ q) : q ∧ p :=
  have hp : p := h.left
  have hq : q := h.right
  show q ∧ p from And.intro hq hp
```

```
variable (p q : Prop) (s : p) (t : q)
```

내부적으로 표현식 `have h : p := s; t`는 항 `(fun (h : p) => t) s`를 생성합니다. 다시 말해 `s`는 `p`의 증명이고, `t`는 `h : p`를 가정했을 때 원하는 결론의 증명이며, 둘은 람다 추상화와 적용으로 결합됩니다. 이 단순한 장치는 긴 증명을 구조화하는 데 매우 유용합니다. 중간 `have`들을 최종 목표로 가는 디딤돌(stepping stones)로 사용할 수 있기 때문입니다.

Lean은 또한 목표(goal)로부터 거꾸로 추론하는 구조화된 방식도 지원합니다. 이것은 보통 수학에서의 “...을 보이면 충분하다(suffices to show)” 구문에 해당합니다. 다음 예는 앞선 증명의 마지막 두 줄을 단지 바꿔 놓은 것입니다.

```lean
variable (p q : Prop)

example (h : p ∧ q) : q ∧ p :=
  have hp : p := h.left
  suffices hq : q from And.intro hq hp
  show q from And.right h
```

`suffices hq : q`라고 쓰면 두 개의 목표가 남습니다. 첫째, `hq : q`라는 추가 가설을 두고 원래의 목표 `q ∧ p`를 증명함으로써, 실제로 `q`를 보이면 충분하다는 사실을 보여야 합니다. 마지막으로 실제로 `q`를 보여야 합니다.

# 고전 논리(Classical Logic)
%%%
tag := "classical-logic"
%%%

지금까지 본 도입 및 제거 규칙들은 모두 구성적(constructive)입니다. 즉 이들은 명제는 타입이라는 대응에 기초한 논리 연결사의 계산적 이해(computational understanding)를 반영합니다. 보통의 고전 논리(classical logic)는 여기에 배중률(law of the excluded middle) `p ∨ ¬p`를 추가합니다. 이 원리를 사용하려면 `Classical`이름공간을 열어야 합니다.

```lean
open Classical

variable (p : Prop)

#check em p
```

```
variable (p q RH : Prop)
```

직관적으로 구성적 논리의 `Or`는 매우 강합니다. `p ∨ q`를 주장한다는 것은 둘 중 어느 쪽이 성립하는지 알고 있음을 뜻합니다. `RH`가 리만 가설(Riemann hypothesis)을 나타낸다면, 고전 수학자는 아직 어느 쪽도 확정할 수 없더라도 `RH ∨ ¬RH`를 기꺼이 주장합니다.

배중률의 한 결과는 이중 부정 제거(double-negation elimination) 원리입니다.

```lean
open Classical

theorem dne {p : Prop} (h : ¬¬p) : p :=
  Or.elim (em p)
    (fun hp : p => hp)
    (fun hnp : ¬p => absurd hnp h)
```

```
open Classical
variable (p : Prop)
theorem dne {p : Prop} (h : ¬¬p) : p :=
  Or.elim (em p)
    (fun hp : p => hp)
    (fun hnp : ¬p => absurd hnp h)
```

이중 부정 제거는 임의의 명제 `p`를 증명할 수 있게 해 줍니다. `¬p`를 가정하고 `False`를 이끌어 내면 되기 때문인데, 이것은 곧 `¬¬p`를 증명하는 것과 같습니다. 다시 말해 이중 부정 제거는 _귀류법(proof by contradiction)_을 가능하게 합니다. 이것은 일반적으로 구성 논리(constructive logic)에서는 허용되지 않습니다. 연습문제로, 그 역, 즉 `dne`로부터 `em`을 증명할 수 있음을 보여 보아도 좋습니다.

고전 공리(classical axioms)는 `em`에 기대어 정당화할 수 있는 추가적인 증명 패턴(patterns of proof)도 제공합니다. 예를 들어 경우 나누기(proof by cases)를 수행할 수 있습니다.

```lean
open Classical
variable (p : Prop)

example (h : ¬¬p) : p :=
  byCases
    (fun h1 : p => h1)
    (fun h1 : ¬p => absurd h1 h)
```

또는 귀류법으로 증명할 수도 있습니다.

```lean
open Classical
variable (p : Prop)

example (h : ¬¬p) : p :=
  byContradiction
    (fun h1 : ¬p =>
     show False from h h1)
```

구성적으로 사고하는 데 익숙하지 않다면, 고전적 추론(classical reasoning)이 어디에서 사용되는지 감각을 익히는 데 시간이 조금 걸릴 수 있습니다. 다음 예에서는 그것이 필요합니다. 왜냐하면 구성적 관점에서는 `p`와 `q`가 둘 다 참이 아니라는 사실을 안다고 해서, 어느 쪽이 거짓인지까지 반드시 알 수 있는 것은 아니기 때문입니다.

```lean
open Classical
variable (p q : Prop)

example (h : ¬(p ∧ q)) : ¬p ∨ ¬q :=
  Or.elim (em p)
    (fun hp : p =>
      Or.inr
        (show ¬q from
          fun hq : q =>
          h ⟨hp, hq⟩))
    (fun hp : ¬p =>
      Or.inl hp)
```

나중에 우리는 구성 논리 안에서도 배중률이나 이중 부정 제거 같은 원리를 허용할 수 있는 상황들이 _실제로 존재한다_는 것을 보게 될 것이며, Lean은 그런 맥락에서 배중률에 의존하지 않고도 고전적 추론을 사용할 수 있도록 지원합니다.

Lean에서 고전적 추론을 지원하기 위해 사용되는 전체 공리 목록(full list of axioms)은 공리와 계산(Axioms and Computation) 장에서 논의됩니다.

# 명제 논리의 타당식 예시(Examples of Propositional Validities)
%%%
tag := "examples-of-propositional-validities"
%%%

```
variable (p q r s : Prop)
```

Lean의 표준 라이브러리에는 명제 논리의 많은 타당한 명제(valid statements)에 대한 증명이 들어 있으며, 여러분은 그것들을 자신의 증명에서 자유롭게 사용할 수 있습니다. 다음 목록은 흔히 쓰이는 항등식(identities)들을 포함합니다.

교환법칙(Commutativity):

1. `p ∧ q ↔ q ∧ p`
2. `p ∨ q ↔ q ∨ p`

결합법칙(Associativity):

3. `(p ∧ q) ∧ r ↔ p ∧ (q ∧ r)`
4. `(p ∨ q) ∨ r ↔ p ∨ (q ∨ r)`

분배법칙(Distributivity):

5. `p ∧ (q ∨ r) ↔ (p ∧ q) ∨ (p ∧ r)`
6. `p ∨ (q ∧ r) ↔ (p ∨ q) ∧ (p ∨ r)`

기타 성질(Other properties):

7. `(p → (q → r)) ↔ (p ∧ q → r)`
8. `((p ∨ q) → r) ↔ (p → r) ∧ (q → r)`
9. `¬(p ∨ q) ↔ ¬p ∧ ¬q`
10. `¬p ∨ ¬q → ¬(p ∧ q)`
11. `¬(p ∧ ¬p)`
12. `p ∧ ¬q → ¬(p → q)`
13. `¬p → (p → q)`
14. `(¬p ∨ q) → (p → q)`
15. `p ∨ False ↔ p`
16. `p ∧ False ↔ False`
17. `¬(p ↔ ¬p)`
18. `(p → q) → (¬q → ¬p)`

다음 것들은 고전적 추론을 필요로 합니다.

19. `(p → r ∨ s) → ((p → r) ∨ (p → s))`
20. `¬(p ∧ q) → ¬p ∨ ¬q`
21. `¬(p → q) → p ∧ ¬q`
22. `(p → q) → (¬p ∨ q)`
23. `(¬q → ¬p) → (p → q)`
24. `p ∨ ¬p`
25. `(((p → q) → p) → p)`

식별자(identifier) `sorry`는 마치 마법처럼 어떤 것의 증명이든, 심지어 어떤 데이터 타입이든 그 객체를 만들어 냅니다. 물론 이것은 증명 방법으로서는 건전하지 않습니다. 예를 들어 `False`를 증명하는 데에도 사용할 수 있습니다. 그래서 Lean은 `sorry`에 의존하는 정리를 사용하거나 import하는 파일에 대해 심각한 경고(severe warnings)를 냅니다. 하지만 긴 증명을 점진적으로 작성할 때는 매우 유용합니다. 위에서 아래로(top down) 증명을 작성하면서, 하위 증명(subproofs) 자리를 `sorry`로 채우면 됩니다. Lean이 `sorry`가 들어 있는 항(term)을 받아들이는지 확인하세요. 받아들이지 않는다면 먼저 고쳐야 할 오류가 있는 것입니다. 그 다음 각 `sorry`를 실제 증명으로 차례로 바꾸어, 더 이상 남지 않을 때까지 진행하면 됩니다.

또 하나 유용한 요령이 있습니다. `sorry` 대신 밑줄 `_`을 자리표시자(placeholder)로 사용할 수 있습니다. 이는 해당 인자가 암묵적이며 Lean이 자동으로 채워야 한다는 뜻이라는 점을 기억하세요. Lean이 이를 채우려고 시도했다가 실패하면, “don't know how to synthesize placeholder”라는 오류 메시지(자리표시자를 어떻게 합성해야 할지 모르겠다는 뜻)와 함께, 기대하는 항의 타입 및 문맥에서 사용 가능한 모든 객체와 가설을 보여 줍니다. 다시 말해 Lean은 해소되지 않은 각 자리표시자마다, 그 지점에서 채워 넣어야 할 부목표(subgoal)를 보고해 줍니다. 그러면 그 자리표시자들을 점차 채워 넣으면서 증명을 구성할 수 있습니다.

참고를 위해, 위 목록에서 가져온 타당식(validities)의 샘플 증명 두 개를 아래에 제시합니다.

```lean
open Classical

-- distributivity
example (p q r : Prop) : p ∧ (q ∨ r) ↔ (p ∧ q) ∨ (p ∧ r) :=
  Iff.intro
    (fun h : p ∧ (q ∨ r) =>
      have hp : p := h.left
      Or.elim (h.right)
        (fun hq : q =>
          show (p ∧ q) ∨ (p ∧ r) from Or.inl ⟨hp, hq⟩)
        (fun hr : r =>
          show (p ∧ q) ∨ (p ∧ r) from Or.inr ⟨hp, hr⟩))
    (fun h : (p ∧ q) ∨ (p ∧ r) =>
      Or.elim h
        (fun hpq : p ∧ q =>
          have hp : p := hpq.left
          have hq : q := hpq.right
          show p ∧ (q ∨ r) from ⟨hp, Or.inl hq⟩)
        (fun hpr : p ∧ r =>
          have hp : p := hpr.left
          have hr : r := hpr.right
          show p ∧ (q ∨ r) from ⟨hp, Or.inr hr⟩))

-- an example that requires classical reasoning
example (p q : Prop) : ¬(p ∧ ¬q) → (p → q) :=
  fun h : ¬(p ∧ ¬q) =>
  fun hp : p =>
  show q from
    Or.elim (em q)
      (fun hq : q => hq)
      (fun hnq : ¬q => absurd (And.intro hp hnq) h)
```

# 연습문제(Exercises)
%%%
tag := none
%%%

다음 항등식들을 증명하세요. `sorry` 자리표시자를 실제 증명으로 바꾸면 됩니다.

```lean
variable (p q r : Prop)

-- commutativity of ∧ and ∨
example : p ∧ q ↔ q ∧ p := sorry
example : p ∨ q ↔ q ∨ p := sorry

-- associativity of ∧ and ∨
example : (p ∧ q) ∧ r ↔ p ∧ (q ∧ r) := sorry
example : (p ∨ q) ∨ r ↔ p ∨ (q ∨ r) := sorry

-- distributivity
example : p ∧ (q ∨ r) ↔ (p ∧ q) ∨ (p ∧ r) := sorry
example : p ∨ (q ∧ r) ↔ (p ∨ q) ∧ (p ∨ r) := sorry

-- other properties
example : (p → (q → r)) ↔ (p ∧ q → r) := sorry
example : ((p ∨ q) → r) ↔ (p → r) ∧ (q → r) := sorry
example : ¬(p ∨ q) ↔ ¬p ∧ ¬q := sorry
example : ¬p ∨ ¬q → ¬(p ∧ q) := sorry
example : ¬(p ∧ ¬p) := sorry
example : p ∧ ¬q → ¬(p → q) := sorry
example : ¬p → (p → q) := sorry
example : (¬p ∨ q) → (p → q) := sorry
example : p ∨ False ↔ p := sorry
example : p ∧ False ↔ False := sorry
example : (p → q) → (¬q → ¬p) := sorry
```

다음 항등식들도 증명하세요. 이들은 고전적 추론을 필요로 합니다.

```lean
open Classical

variable (p q r : Prop)

example : (p → q ∨ r) → ((p → q) ∨ (p → r)) := sorry
example : ¬(p ∧ q) → ¬p ∨ ¬q := sorry
example : ¬(p → q) → p ∧ ¬q := sorry
example : (p → q) → (¬p ∨ q) := sorry
example : (¬q → ¬p) → (p → q) := sorry
example : p ∨ ¬p := sorry
example : (((p → q) → p) → p) := sorry
```

고전 논리를 사용하지 않고 `¬(p ↔ ¬p)`를 증명해 보세요.
