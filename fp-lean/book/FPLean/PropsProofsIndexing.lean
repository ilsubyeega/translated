import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"

set_option verso.exampleModule "Examples.Props"

set_option pp.rawOnError true

#doc (Manual) "막간: 명제(Proposition), 증명(Proof), 그리고 인덱싱(Indexing)" =>
%%%
tag := "props-proofs-indexing"
number := false
htmlSplit := .never
%%%

많은 언어와 마찬가지로 Lean은 배열(array)과 리스트(list)를 인덱싱(indexing)할 때 대괄호를 사용한다.
예를 들어 {moduleTerm}`woodlandCritters`가 다음과 같이 정의되어 있다면,

```anchor woodlandCritters
def woodlandCritters : List String :=
  ["hedgehog", "deer", "snail"]
```

개별 원소를 다음처럼 꺼낼 수 있다.

```anchor animals
def hedgehog := woodlandCritters[0]
def deer := woodlandCritters[1]
def snail := woodlandCritters[2]
```

하지만 네 번째 원소를 꺼내려 하면, 실행 시점(run-time) 오류가 아니라 컴파일 시점(compile-time) 오류가 발생한다.

```anchor outOfBounds
def oops := woodlandCritters[3]
```

```anchorError outOfBounds
인덱스(index)가 유효함을 증명하지 못했습니다. 가능한 해결책은 다음과 같습니다:
  - 인덱스가 유효함을 증명하기 위해 `have` 식(expressions)을 사용하세요
  - 대신 `a[i]!` 표기를 사용하세요. 그러면 실행 시 검사(runtime check)가 수행되고, 인덱스가 유효하지 않으면 'Panic' 오류 메시지가 생성됩니다
  - 대신 `a[i]?` 표기를 사용하세요. 그러면 결과는 `Option` 타입이 됩니다
  - Use `a[i]'h` notation instead, where `h` is a proof that index is valid
⊢ 3 < woodlandCritters.length
```

이 오류 메시지는 Lean이 {moduleTerm}`3 < woodlandCritters.length`를, 즉 {moduleTerm}`3 < List.length woodlandCritters`를 자동으로 수학적으로 증명하려 했다는 뜻이다.
이 명제가 참이면 해당 조회(lookup)가 안전하다는 뜻이지만, Lean은 그것을 증명하지 못했다.
경계를 벗어난 접근(out-of-bounds access)은 매우 흔한 버그 종류이며, Lean은 프로그래밍 언어(programming language)이자 정리 증명기(theorem prover)라는 이중적 성격을 활용해 이런 오류를 가능한 한 많이 배제한다.

이 동작을 이해하려면 세 가지 핵심 아이디어, 즉 명제(proposition), 증명(proof), 전술(tactic)을 이해해야 한다.

# 명제(Propositions)와 증명(Proofs)
%%%
tag := "propositions-and-proofs"
%%%

_명제(proposition)_ 는 참 또는 거짓이 될 수 있는 진술(statement)이다.
다음 영어 문장들은 모두 명제다.

 * $`1 + 1 = 2`
 * 덧셈(addition)은 교환법칙(commutativity)을 만족한다.
 * 소수(prime number)는 무한히 많다.
 * $`1 + 1 = 15`
 * 파리는 프랑스의 수도다.
 * 부에노스아이레스는 대한민국의 수도다.
 * 모든 새는 날 수 있다.

반면 말이 되지 않는 진술은 명제가 아니다.
문법적으로는 문장처럼 보여도, 다음은 어느 것도 명제가 아니다.

 * 1 + 초록 = 아이스크림
 * 모든 수도(capital city)는 소수(prime number)다.
 * 적어도 하나의 gorg는 fleep이다.

명제에는 두 부류가 있다. 하나는 개념의 정의만에 의존하는 순수한 수학적 명제이고, 다른 하나는 세계에 대한 사실이다.
Lean 같은 정리 증명기(theorem prover)는 전자에 관심을 가지며, 펭귄의 비행 능력이나 도시의 법적 지위에 대해서는 아무 말도 하지 않는다.

_증명(proof)_ 은 어떤 명제가 참이라는 것을 설득력 있게 보여 주는 논증(argument)이다.
수학적 명제에 대한 이런 논증은 관련된 개념의 정의와 논리적 추론 규칙을 사용한다.
대부분의 증명은 사람이 이해할 수 있도록 쓰이며, 많은 지루한 세부 사항은 생략된다.
Lean 같은 컴퓨터 보조 정리 증명기(computer-aided theorem prover)는 수학자가 많은 세부 사항을 생략한 채 증명을 쓸 수 있도록 설계되어 있으며, 명시되지 않은 단계를 채워 넣는 일은 소프트웨어의 책임이다.
이 단계들은 기계적으로 검사될 수 있다.
이 덕분에 실수나 간과 가능성이 줄어든다.

Lean에서는 프로그램(program)의 타입(type)이 그 프로그램을 어떤 방식으로 사용할 수 있는지를 기술한다.
예를 들어 {moduleTerm}`Nat → List String` 타입의 프로그램은 {moduleTerm}`Nat` 인수를 받아 문자열 리스트를 돌려주는 함수(function)다.
즉, 각 타입은 그 타입을 가진 프로그램이 무엇인지 규정한다.

Lean에서는 명제도 사실 타입이다.
명제는 그 진술이 참이라는 _증거(evidence)_ 로 무엇이 인정되는지를 지정한다.
이 증거를 제공하면 명제가 증명되며, Lean은 그 증거를 검사한다.
반대로 명제가 거짓이라면, 그런 증거를 구성하는 것은 불가능하다.

예를 들어 명제 $`1 + 1 = 2`는 Lean에서 그대로 쓸 수 있다.
이 명제의 증거는 생성자(constructor) {moduleTerm}`rfl`이며, 이는 _반사성(reflexivity)_ 의 약자다.
수학에서 어떤 관계가 _반사적(reflexive)_ 이라고 할 때는 모든 원소가 자기 자신과 관련되어 있다는 뜻이며, 이는 타당한 동등성(equality) 개념을 가지기 위한 기본 요건이다.
{moduleTerm}`1 + 1`은 계산하면 {moduleTerm}`2`가 되므로, 둘은 실제로 같은 것이다.

```anchor onePlusOneIsTwo
def onePlusOneIsTwo : 1 + 1 = 2 := rfl
```

반면 {moduleTerm}`rfl`은 거짓 명제 $`1 + 1 = 15`를 증명하지 못한다.

```anchor onePlusOneIsFifteen
def onePlusOneIsFifteen : 1 + 1 = 15 := rfl
```

```anchorError onePlusOneIsFifteen
타입 불일치(Type mismatch)
  rfl
다음 타입을 가집니다
  ?m.16 = ?m.16
하지만 기대되는 타입은 다음과 같습니다
  1 + 1 = 15
```

이 오류 메시지는 {moduleTerm}`rfl`이 등식(equality)의 양변이 이미 같은 수일 때 그 둘이 같음을 증명할 수 있음을 뜻한다.
{moduleTerm}`1 + 1`은 직접 계산하면 {moduleTerm}`2`가 되므로 둘은 같은 것으로 간주되고, 그래서 {moduleTerm}`onePlusOneIsTwo`는 받아들여진다.
{moduleTerm}`Type`이 {moduleTerm}`Nat`, {moduleTerm}`String`, {moduleTerm}`List (Nat × String × (Int → Float))`처럼 데이터 구조와 함수를 나타내는 타입들을 분류하듯, {moduleTerm}`Prop`은 명제를 기술한다.

명제가 증명되면 그것을 _정리(theorem)_ 라고 부른다.
Lean에서는 정리를 {kw}`def` 대신 {kw}`theorem` 키워드로 선언하는 것이 관례다.
이렇게 하면 독자는 어떤 선언이 수학적 증명으로 읽혀야 하는지, 어떤 선언이 정의(definition)인지 더 쉽게 구분할 수 있다.
일반적으로 증명에서는 “명제가 참이라는 증거가 있다”는 사실이 중요하지, _어떤_ 구체적 증거가 사용되었는지는 그리 중요하지 않다.
반면 정의에서는 어떤 값을 택했는지가 매우 중요하다. 예를 들어 덧셈을 항상 {anchorTerm SomeNats}`0`을 반환하는 것으로 정의했다면 분명 틀렸기 때문이다.
이후의 증명에서는 증명의 내부 세부 사항이 중요하지 않으므로, {kw}`theorem` 키워드를 사용하면 Lean 컴파일러가 더 큰 병렬성(parallelism)을 활용할 수 있다.

앞선 예시는 다음과 같이 다시 쓸 수 있다.

```anchor onePlusOneIsTwoProp
def OnePlusOneIsTwo : Prop := 1 + 1 = 2

theorem onePlusOneIsTwo : OnePlusOneIsTwo := rfl
```


# 전술(Tactics)
%%%
tag := "tactics"
%%%

증명은 보통 증거를 직접 제공하기보다 _전술(tactic)_ 을 사용해 작성한다.
전술은 어떤 명제의 증거를 구성하는 작은 프로그램이다.
이 프로그램은 _증명 상태(proof state)_ 안에서 실행되며, 증명해야 할 진술(statement)인 _목표(goal)_ 와, 그것을 증명하는 데 사용할 수 있는 가정(assumption)들을 추적한다.
목표에 전술을 실행하면 새 목표들을 담은 새로운 증명 상태가 만들어진다.
모든 목표가 증명되면 증명은 완료된다.

전술로 증명을 작성하려면 정의를 {kw}`by`로 시작한다.
{kw}`by`를 쓰면 다음 들여쓰기 블록이 끝날 때까지 Lean이 전술 모드(tactic mode)에 들어간다.
전술 모드에서는 Lean이 현재 증명 상태에 대한 지속적인 피드백(feedback)을 제공한다.
전술로 쓴 {anchorTerm onePlusOneIsTwoTactics}`onePlusOneIsTwo` 역시 매우 짧다.

```anchor onePlusOneIsTwoTactics
theorem onePlusOneIsTwo : 1 + 1 = 2 := by
  decide
```

{tactic}`decide` 전술은 _결정 절차(decision procedure)_ 를 호출한다.
이는 어떤 진술이 참인지 거짓인지 검사하고, 그에 맞는 적절한 증명을 돌려주는 프로그램이다.
이 전술은 특히 {anchorTerm SomeNats}`1`, {anchorTerm SomeNats}`2`처럼 구체적인 값으로 작업할 때 주로 사용된다.
이 책에서 중요한 다른 전술은 {tactic}`simp`인데, 이는 “simplify(단순화하다)”의 줄임말이며, 또 하나는 많은 정리를 자동으로 증명할 수 있는 {tactic}`grind`다.

전술이 유용한 이유는 여러 가지다.
 1. 많은 증명은 가장 작은 세부 단계까지 모두 적으면 복잡하고 지루해지는데, 전술은 이런 흥미롭지 않은 부분을 자동화할 수 있다.
 2. 전술로 쓴 증명은 시간이 지나도 유지보수하기 더 쉽다. 유연한 자동화가 정의의 작은 변화들을 흡수해 줄 수 있기 때문이다.
 3. 하나의 전술이 여러 서로 다른 정리를 증명할 수 있기 때문에, Lean은 사용자가 손으로 증명을 쓰지 않아도 되도록 내부적으로 전술을 사용할 수 있다. 예를 들어 배열 조회에는 인덱스가 범위 안에 있다는 증명이 필요한데, 전술이 보통 그 증명을 자동으로 구성할 수 있으므로 사용자는 그것을 직접 신경 쓰지 않아도 된다.

내부적으로 인덱싱 표기법은 사용자의 조회 연산이 안전하다는 점을 증명하기 위해 전술을 사용한다.
이 전술은 산술(arithmetic)에 관한 여러 사실을 고려하고, 여기에 로컬(local)하게 알려진 사실을 결합해 인덱스가 범위 안에 있음을 증명하려고 시도한다.

{tactic}`simp` 전술은 Lean 증명에서 핵심적인 일꾼(workhorse)이다.
이 전술은 목표를 가능한 한 단순한 형태로 다시 쓴다.
많은 경우 이런 재작성(rewriting)은 명제를 매우 단순하게 만들어 자동 증명이 가능하게 한다.
내부적으로는 상세한 형식적 증명(formal proof)이 구성되지만, {tactic}`simp`를 쓰면 이런 복잡성이 가려진다.

{tactic}`decide`와 마찬가지로 {tactic}`grind` 전술도 증명을 끝내는 데 사용된다.
이 전술은 SMT solver의 기법들을 모아 사용하며, 매우 다양한 정리를 증명할 수 있다.
{tactic}`simp`와 달리 {tactic}`grind`는 증명을 완전히 끝내지 못하는 방식으로는 부분적인 진전을 만들 수 없다. 전부 성공하거나, 아니면 실패한다.
{tactic}`grind`는 매우 강력하고, 사용자화(customizable)와 확장성(extensible)도 높다. 이 힘과 유연성 때문에, 어떤 정리 증명에 실패했을 때 출력하는 정보에는 숙련된 Lean 사용자가 실패 원인을 진단하는 데 도움이 되는 내용이 많이 담긴다.
처음에는 이것이 부담스러울 수 있으므로, 이 장에서는 {tactic}`decide`와 {tactic}`simp`만 사용한다.

# 논리 연결사(Logical Connectives)
%%%
tag := "connectives"
%%%

“그리고(and)”, “또는(or)”, “참(true)”, “거짓(false)”, “부정(not)” 같은 논리의 기본 구성 요소를 {deftech}_논리 연결사(logical connective)_ 라고 한다.
각 연결사는 그 진실성을 입증하는 증거가 무엇인지 규정한다.
예를 들어 “_A_ 그리고 _B_”를 증명하려면 _A_와 _B_를 모두 증명해야 한다.
즉, “_A_ 그리고 _B_”에 대한 증거는 _A_의 증거와 _B_의 증거를 모두 담은 쌍(pair)이다.
비슷하게 “_A_ 또는 _B_”에 대한 증거는 _A_의 증거이거나 _B_의 증거다.

특히 이 연결사들 대부분은 자료형(datatype)처럼 정의되어 있고 생성자(constructor)를 가진다.
{anchorTerm AndProp}`A`와 {anchorTerm AndProp}`B`가 명제라면, “{anchorTerm AndProp}`A` 그리고 {anchorTerm AndProp}`B`”는(Lean에서는 {anchorTerm AndProp}`A ∧ B`로 쓴다) 역시 하나의 명제다.
{anchorTerm AndProp}`A ∧ B`의 증거는 생성자 {anchorTerm AndIntro}`And.intro`이며, 그 타입은 {anchorTerm AndIntro}`A → B → A ∧ B`다.
{anchorTerm AndIntro}`A`와 {anchorTerm AndIntro}`B`를 구체적인 명제로 바꾸면, {anchorTerm AndIntroEx}`1 + 1 = 2 ∧ "Str".append "ing" = "String"`을 {anchorTerm AndIntroEx}`And.intro rfl rfl`로 증명할 수 있다.
물론 {tactic}`decide`도 이 증명을 찾아낼 만큼 충분히 강력하다.

```anchor AndIntroExTac
theorem addAndAppend : 1 + 1 = 2 ∧ "Str".append "ing" = "String" := by
  decide
```


비슷하게 “{anchorTerm OrProp}`A` 또는 {anchorTerm OrProp}`B`”는(Lean에서는 {anchorTerm OrProp}`A ∨ B`로 쓴다) 생성자가 둘이다.
“{anchorTerm OrProp}`A` 또는 {anchorTerm OrProp}`B`”의 증명에는 두 기저 명제 가운데 하나만 참이면 충분하기 때문이다.
두 생성자는 각각 {anchorTerm OrIntro1}`Or.inl`과 {anchorTerm OrIntro2}`Or.inr`이며, 타입은 각각 {anchorTerm OrIntro1}`A → A ∨ B`, {anchorTerm OrIntro2}`B → A ∨ B`다.

함의(implication), 즉 “{anchorTerm impliesDef}`A`이면 {anchorTerm impliesDef}`B`”는 함수(function)로 표현된다.
특히 {anchorTerm impliesDef}`A`의 증거를 {anchorTerm impliesDef}`B`의 증거로 바꾸는 함수 자체가 {anchorTerm impliesDef}`A`가 {anchorTerm impliesDef}`B`를 함의한다는 증거다.
이는 보통 {anchorTerm impliesDef}`A → B`를 {anchorTerm impliesDef}`¬A ∨ B`의 약식 표현으로 설명하는 방식과 다르지만, 두 정식화는 서로 동등하다.

“그리고(and)”의 증거는 생성자이므로 패턴 매칭(pattern matching)에 사용할 수 있다.
예를 들어 {anchorTerm andImpliesOr}`A` 그리고 {anchorTerm andImpliesOr}`B`가 {anchorTerm andImpliesOr}`A` 또는 {anchorTerm andImpliesOr}`B`를 함의한다는 사실의 증명은, {anchorTerm andImpliesOr}`A` 그리고 {anchorTerm andImpliesOr}`B`의 증거에서 {anchorTerm andImpliesOr}`A`의 증거(또는 {anchorTerm andImpliesOr}`B`의 증거)를 꺼낸 뒤, 그것으로 {anchorTerm andImpliesOr}`A` 또는 {anchorTerm andImpliesOr}`B`의 증거를 만드는 함수다.

```anchor andImpliesOr
theorem andImpliesOr : A ∧ B → A ∨ B :=
  fun andEvidence =>
    match andEvidence with
    | And.intro a b => Or.inl a
```


:::table +header
*
  - 연결사(Connective)
  - Lean 문법(Syntax)
  - 증거(Evidence)
*
 -  참(True)
 -  {anchorName connectiveTable}`True`
 -  {anchorTerm connectiveTable}`True.intro : True`

*
 -  거짓(False)
 -  {anchorName connectiveTable}`False`
 -  증거 없음

*
 -  {anchorName connectiveTable}`A` 그리고 {anchorName connectiveTable}`B`
 -  {anchorTerm connectiveTable}`A ∧ B`
 -  {anchorTerm connectiveTable}`And.intro : A → B → A ∧ B`

*
 -  {anchorName connectiveTable}`A` 또는 {anchorName connectiveTable}`B`
 -  {anchorTerm connectiveTable}`A ∨ B`
 -  {anchorTerm connectiveTable}`Or.inl : A → A ∨ B` 또는 {anchorTerm connectiveTable}`Or.inr : B → A ∨ B`

*
 -  {anchorName connectiveTable}`A`가 {anchorName connectiveTable}`B`를 함의함
 -  {anchorTerm connectiveTable}`A → B`
 -  {anchorName connectiveTable}`A`의 증거를 {anchorName connectiveTable}`B`의 증거로 바꾸는 함수

*
 -  not {anchorName connectiveTable}`A`
 -  {anchorTerm connectiveTable}`¬A`
 -  {anchorName connectiveTable}`A`의 증거를 {anchorName connectiveTable}`False`의 증거로 바꾸는 함수


:::

{tactic}`decide` 전술은 이런 연결사를 사용하는 정리도 증명할 수 있다.
예를 들면 다음과 같다.

```anchor connectivesD
theorem onePlusOneOrLessThan : 1 + 1 = 2 ∨ 3 < 5 := by decide
theorem notTwoEqualFive : ¬(1 + 1 = 5) := by decide
theorem trueIsTrue : True := by decide
theorem trueOrFalse : True ∨ False := by decide
theorem falseImpliesTrue : False → True := by decide
```


# 인수로서의 증거(Evidence as Arguments)
%%%
tag := "evidence-passing"
%%%

경우에 따라 리스트를 안전하게 인덱싱하려면 그 리스트가 최소한 어떤 길이를 가져야 하지만, 리스트 자체는 구체적 값이 아니라 변수(variable)일 수 있다.
이 조회가 안전하려면, 리스트가 충분히 길다는 증거가 있어야 한다.
인덱싱을 안전하게 만드는 가장 쉬운 방법 중 하나는, 자료 구조를 조회하는 함수가 그 안전성 증거를 인수(argument)로 받게 하는 것이다.
예를 들어 리스트의 세 번째 원소를 돌려주는 함수는 일반적으로 안전하지 않다. 리스트에는 원소가 0개, 1개, 2개만 들어 있을 수도 있기 때문이다.

```anchor thirdErr
def third (xs : List α) : α := xs[2]
```

```anchorError thirdErr
인덱스(index)가 유효함을 증명하지 못했습니다. 가능한 해결책은 다음과 같습니다:
  - 인덱스가 유효함을 증명하기 위해 `have` 식(expressions)을 사용하세요
  - 대신 `a[i]!` 표기를 사용하세요. 그러면 실행 시 검사(runtime check)가 수행되고, 인덱스가 유효하지 않으면 'Panic' 오류 메시지가 생성됩니다
  - 대신 `a[i]?` 표기를 사용하세요. 그러면 결과는 `Option` 타입이 됩니다
  - Use `a[i]'h` notation instead, where `h` is a proof that index is valid
α : Type ?u.5379
xs : List α
⊢ 2 < xs.length
```

하지만 인덱싱이 안전하다는 증거를 인수로 추가하면, 리스트에 최소한 세 개의 원소가 있어야 한다는 의무를 호출자(caller)에게 넘길 수 있다.

```anchor third
def third (xs : List α) (ok : xs.length > 2) : α := xs[2]
```

이 예시에서 {anchorTerm third}`xs.length > 2`는 {anchorTerm third}`xs`가 정말로 두 개보다 많은 원소를 가졌는지 _검사하는_ 프로그램이 아니다.
그것은 참일 수도 거짓일 수도 있는 명제이며, 인수 {anchorTerm third}`ok`는 그 명제가 참이라는 증거여야 한다.

함수가 구체적인 리스트에 적용되면 그 길이는 알려져 있다.
이런 경우 {anchorTerm thirdCritters}`by decide`가 자동으로 증거를 구성해 준다.

```anchor thirdCritters
#eval third woodlandCritters (by decide)
```

```anchorInfo thirdCritters
"snail"
```


# 증거 없이 인덱싱하기(Indexing Without Evidence)
%%%
tag := "indexing-without-evidence"
%%%

인덱싱 연산이 범위 안에 있다는 점을 증명하기가 실용적이지 않은 경우에는 다른 대안이 있다.
물음표를 붙이면 결과가 {anchorName thirdOption}`Option`이 되며, 인덱스가 범위 안에 있으면 결과는 {anchorName OptionNames}`some`, 아니면 {anchorName OptionNames}`none`이다.
예를 들면 다음과 같다.


```anchor thirdOption
def thirdOption (xs : List α) : Option α := xs[2]?
```

```anchor thirdOptionCritters
#eval thirdOption woodlandCritters
```

```anchorInfo thirdOptionCritters
some "snail"
```

```anchor thirdOptionTwo
#eval thirdOption ["only", "two"]
```

```anchorInfo thirdOptionTwo
none
```

:::paragraph
인덱스가 범위를 벗어나면 {moduleTerm}`Option`을 반환하는 대신 프로그램을 중단(crash)시키는 버전도 있다.

```anchor crittersBang
#eval woodlandCritters[1]!
```

```anchorInfo crittersBang
"deer"
```
:::


# 마주칠 수 있는 메시지(Messages You May Meet)
%%%
tag := "props-proofs-indexing-messages"
%%%
명제가 참이라는 것뿐 아니라 거짓이라는 것도 {anchorTerm thirdRabbitErr}`decide` 전술로 증명할 수 있다.
원소가 하나뿐인 리스트가 두 개보다 많은 원소를 가진다는 명제를 증명하라고 시키면, {anchorTerm thirdRabbitErr}`decide`는 그 명제가 실제로 거짓이라는 것을 알려 주는 오류를 돌려준다.

```anchor thirdRabbitErr
#eval third ["rabbit"] (by decide)
```


```anchorError thirdRabbitErr
전술(tactic) `decide`가 다음 명제를 증명했습니다
  ["rabbit"].length > 2
거짓(false)입니다
```


{tactic}`simp`와 {tactic}`decide` 전술은 {kw}`def`로 정의한 이름을 자동으로 전개(unfold)하지 않는다.
{anchorTerm onePlusOneIsStillTwo}`OnePlusOneIsTwo`를 {anchorTerm onePlusOneIsStillTwo}`simp`로 증명하려 하면 실패한다.

```anchor onePlusOneIsStillTwo
theorem onePlusOneIsStillTwo : OnePlusOneIsTwo := by simp
```

오류 메시지는 단순히 아무 일도 하지 못했다고 말한다. {anchorTerm onePlusOneIsStillTwo}`OnePlusOneIsTwo`를 전개하지 않으면 진전을 낼 수 없기 때문이다.

```anchorError onePlusOneIsStillTwo
`simp`가 아무 진전도 이루지 못했습니다
```

{anchorTerm onePlusOneIsStillTwo2}`decide`를 써도 실패한다.

```anchor onePlusOneIsStillTwo2
theorem onePlusOneIsStillTwo : OnePlusOneIsTwo := by decide
```

이 역시 {anchorName onePlusOneIsStillTwo2}`OnePlusOneIsTwo`를 전개하지 않기 때문이다.

```anchorError onePlusOneIsStillTwo2
합성(synthesize)에 실패했습니다
  Decidable OnePlusOneIsTwo

힌트(Hint): `set_option diagnostics true` 명령을 사용하면 추가 진단 정보(additional diagnostic information)를 볼 수 있을 수 있습니다.
```

{ref "abbrev-vs-def"}[이 문제는 {kw}`abbrev`로 {anchorName onePlusOneIsStillTwo}`OnePlusOneIsTwo`를 정의하면 해결된다]. {kw}`abbrev`는 그 정의를 전개 대상으로 표시해 주기 때문이다.

Lean이 인덱싱 연산이 안전하다는 컴파일 시점 증거를 찾지 못할 때 생기는 오류 외에도, 안전하지 않은 인덱싱을 사용하는 다형적(polymorphic) 함수에서는 다음 메시지를 볼 수 있다.

```anchor unsafeThird
def unsafeThird (xs : List α) : α := xs[2]!
```


```anchorError unsafeThird
합성(synthesize)에 실패했습니다
  Inhabited α

힌트(Hint): `set_option diagnostics true` 명령을 사용하면 추가 진단 정보(additional diagnostic information)를 볼 수 있을 수 있습니다.
```

이 메시지는 Lean을 정리 증명을 위한 논리(logic)이자 프로그래밍 언어로 모두 쓸 수 있게 유지하기 위해 필요한 기술적 제약(technical restriction) 때문에 생긴다.
구체적으로, 타입에 적어도 한 개의 값이 존재하는 프로그램만 중단(crash)할 수 있다.
Lean에서 명제는 그 참됨의 증거를 분류하는 일종의 타입(type)이기 때문이다.
거짓 명제(false proposition)에는 그런 증거가 없다.
만약 비어 있는 타입(empty type)을 가진 프로그램이 중단할 수 있다면, 그 중단하는 프로그램은 거짓 명제에 대한 가짜 증거(fake evidence)처럼 사용될 수 있다.

내부적으로 Lean에는 적어도 하나의 값을 가진 것으로 알려진 타입들의 표가 있다.
이 오류는 임의의 타입 {anchorTerm unsafeThird}`α`가 반드시 그 표에 들어 있는 것은 아니라는 뜻이다.
다음 장에서는 이 표에 항목을 추가하는 방법과, {anchorTerm unsafeThird}`unsafeThird` 같은 함수를 성공적으로 작성하는 방법을 설명한다.

리스트와 조회용 대괄호 사이에 공백(whitespace)을 넣으면 또 다른 메시지가 나올 수 있다.

```anchor extraSpace
#eval woodlandCritters [1]
```


```anchorError extraSpace
다음 위치에서는 함수(function)가 기대되었습니다
  woodlandCritters
하지만 이 항(term)의 타입은 다음과 같습니다
  List String

참고(Note): 이 항(term)이 다음 인수(argument)에 적용되고 있으므로 함수(function)가 기대됩니다
  [1]
```

공백을 넣으면 Lean은 이 식을 함수 적용(function application)으로 해석하고, 인덱스를 숫자 하나가 들어 있는 리스트로 해석한다.
이 오류는 Lean이 {anchorTerm woodlandCritters}`woodlandCritters`를 함수로 취급하려다 실패해서 생긴 것이다.

## 연습문제(Exercises)
%%%
tag := "props-proofs-indexing-exercises"
%%%

* 다음 정리들을 {anchorTerm exercises}`rfl`을 사용해 증명하라: {anchorTerm exercises}`2 + 3 = 5`, {anchorTerm exercises}`15 - 8 = 7`, {anchorTerm exercises}`"Hello, ".append "world" = "Hello, world"`. {anchorTerm exercises}`5 < 18`을 {anchorTerm exercises}`rfl`로 증명하려 하면 무슨 일이 일어나는가? 왜 그런가?
* 다음 정리들을 {anchorTerm exercises}`by decide`를 사용해 증명하라: {anchorTerm exercises}`2 + 3 = 5`, {anchorTerm exercises}`15 - 8 = 7`, {anchorTerm exercises}`"Hello, ".append "world" = "Hello, world"`, {anchorTerm exercises}`5 < 18`.
* 리스트의 다섯 번째 원소를 조회하는 함수를 작성하라. 이 조회가 안전하다는 증거를 함수의 인수로 전달하라.
