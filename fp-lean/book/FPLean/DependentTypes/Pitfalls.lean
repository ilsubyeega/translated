import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.DependentTypes.Pitfalls"

#doc (Manual) "의존 타입 프로그래밍의 함정들(pitfalls)" =>
%%%
tag := "dependent-type-pitfalls"
%%%

의존 타입(dependent type)의 유연성은, 덜 표현력 있는 타입 시스템으로는 기술할 수 없는 변화를 타입의 언어(language of types)로 표현할 수 있게 해 주기 때문에, 더 유용한 프로그램을 타입 검사기(type checker)가 받아들이게 해 준다.
동시에 의존 타입이 아주 미세한 수준의 명세(fine-grained specification)를 표현할 수 있다는 점은, 더 많은 버그가 있는 프로그램을 타입 검사기가 거부하게 만든다.
이 힘에는 대가가 따른다.

{anchorName Row (module:=Examples.DependentTypes.DB)}`Row`처럼 타입을 반환하는 함수의 내부 구현(internals)과, 그 함수가 만들어 내는 타입 사이의 긴밀한 결합(coupling)은 더 큰 어려움의 한 사례다.
바로, 함수가 타입 안에 사용되기 시작하면 인터페이스(interface)와 구현(implementation) 사이의 구분이 무너지기 시작한다는 것이다.
보통은 함수의 타입 시그니처(type signature)나 입력-출력 동작(input-output behavior)만 바뀌지 않으면 모든 리팩터링(refactoring)이 정당하다.
함수는 더 효율적인 알고리즘과 데이터 구조(data structure)를 쓰도록 다시 작성될 수 있고, 버그를 고칠 수 있으며, 코드 명료성(code clarity)을 높일 수도 있다.
그런데 함수가 타입 안에 사용되면, 함수 구현의 내부가 타입의 일부가 되고, 따라서 다른 프로그램에 노출되는 _인터페이스_ 의 일부가 된다.

예로 {anchorName plusL}`Nat`에 대한 덧셈(addition) 구현 두 가지를 보자.
{anchorName plusL}`Nat.plusL`은 첫 번째 인수에 대해 재귀적이다.

```anchor plusL
def Nat.plusL : Nat → Nat → Nat
  | 0, k => k
  | n + 1, k => plusL n k + 1
```
반면 {anchorName plusR}`Nat.plusR`은 두 번째 인수에 대해 재귀적이다.

```anchor plusR
def Nat.plusR : Nat → Nat → Nat
  | n, 0 => n
  | n, k + 1 => plusR n k + 1
```
이 두 덧셈 구현은 모두 기저의 수학적 개념(mathematical concept)에 충실하므로, 같은 인수를 주면 같은 결과를 돌려준다.

하지만 이 두 구현은 타입 안에서 사용될 때는 꽤 다른 인터페이스를 제공한다.
예로 두 개의 {anchorName appendL}`Vect`를 이어 붙이는 함수를 생각하자.
이 함수는 인수 길이의 합(sum)을 길이로 가지는 {anchorName appendL}`Vect`를 반환해야 한다.
{anchorName appendL}`Vect`는 본질적으로 더 많은 정보를 담는 타입을 가진 {anchorName moreNames}`List`이므로, 이 함수도 {anchorName moreNames}`List.append`와 마찬가지로 첫 번째 인수에 대해 패턴 매칭과 재귀를 사용해 작성하는 것이 자연스럽다.
타입 시그니처와, 플레이스홀더를 가리키는 초기 패턴 매칭으로 시작하면 두 개의 메시지가 나온다.
```anchor appendL1
def appendL : Vect α n → Vect α k → Vect α (n.plusL k)
  | .nil, ys => _
  | .cons x xs, ys => _
```
첫 번째 메시지는 {anchorName moreNames}`nil` 경우에서, 플레이스홀더를 길이가 {lit}`plusL 0 k`인 {anchorName appendL}`Vect`로 바꾸어야 한다고 말한다.
```anchorError appendL1
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
α : Type u_1
n k : Nat
ys : Vect α k
⊢ Vect α (Nat.plusL 0 k)
```
두 번째 메시지는 {anchorName moreNames}`cons` 경우에서, 플레이스홀더를 길이가 {lit}`plusL (n✝ + 1) k`인 {anchorName appendL}`Vect`로 바꾸어야 한다고 말한다.
```anchorError appendL2
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
α : Type u_1
n k n✝ : Nat
x : α
xs : Vect α n✝
ys : Vect α k
⊢ Vect α ((n✝ + 1).plusL k)
```
{lit}`n` 뒤에 붙은 기호인 _단검(dagger)_ 은 Lean이 내부적으로 발명한 이름을 나타내기 위해 사용된다.
보이지 않는 곳에서, 첫 번째 {anchorName appendL1}`Vect`에 대한 패턴 매칭은 사실상 첫 번째 {anchorName plusL}`Nat`의 값도 정제했다.
생성자 {anchorName moreNames}`cons`의 인덱스(index)가 꼬리 길이가 {anchorTerm Vect (module:=Examples.DependentTypes)}`n`인 {anchorTerm Vect (module:=Examples.DependentTypes)}`n + 1`이기 때문이다.
여기서 {lit}`n✝`은 인수 {anchorName appendL1}`n`보다 1 작은 {anchorName moreNames}`Nat`을 나타낸다.

# 정의상 동등성
%%%
tag := "definitional-equality"
%%%

{anchorName appendL3}`plusL`의 정의에는 패턴 경우 {anchorTerm plusL}`0, k => k`가 있다.
이는 첫 번째 플레이스홀더의 길이에 적용되므로, 밑줄 타입 {anchorTerm moreNames}`Vect α (Nat.plusL 0 k)`를 다르게 쓰면 {anchorTerm moreNames}`Vect α k`가 된다.
마찬가지로 {anchorName plusL}`plusL`에는 패턴 경우 {anchorTerm plusL}`n + 1, k => plusL n k + 1`도 있다.
이는 두 번째 밑줄의 타입을 동등하게 {lit}`Vect α (plusL n✝ k + 1)`로 쓸 수 있음을 뜻한다.

보이지 않는 곳에서 무엇이 일어나는지 드러내기 위해, 첫 단계로 {anchorName plusL}`Nat` 인수를 명시적으로 적어 보자.
이렇게 하면 이름을 프로그램 안에 직접 썼기 때문에 단검 없는 오류 메시지도 얻게 된다.
```anchor appendL3
def appendL : (n k : Nat) → Vect α n → Vect α k → Vect α (n.plusL k)
  | 0, k, .nil, ys => _
  | n + 1, k, .cons x xs, ys => _
```
```anchorError appendL3
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
α : Type u_1
k : Nat
ys : Vect α k
⊢ Vect α (Nat.plusL 0 k)
```
```anchorError appendL4
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
α : Type u_1
n k : Nat
x : α
xs : Vect α n
ys : Vect α k
⊢ Vect α ((n + 1).plusL k)
```
밑줄에 단순화된 타입 버전을 주석(annotation)으로 달아도 타입 오류가 나지 않는다.
즉 프로그램 안에 적은 타입이 Lean이 스스로 찾아낸 타입과 동등하다는 뜻이다.
```anchor appendL5
def appendL : (n k : Nat) → Vect α n → Vect α k → Vect α (n.plusL k)
  | 0, k, .nil, ys => (_ : Vect α k)
  | n + 1, k, .cons x xs, ys => (_ : Vect α (n.plusL k + 1))
```
```anchorError appendL5
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
α : Type u_1
k : Nat
ys : Vect α k
⊢ Vect α k
```
```anchorError appendL6
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
α : Type u_1
n k : Nat
x : α
xs : Vect α n
ys : Vect α k
⊢ Vect α (n.plusL k + 1)
```

첫 번째 경우는 {anchorTerm appendL5}`Vect α k`를 요구하고, {anchorName appendL5}`ys`가 바로 그 타입을 가진다.
이는 빈 리스트에 다른 리스트를 이어 붙이면 그 다른 리스트가 그대로 반환되는 방식과 평행하다.
첫 번째 밑줄 대신 {anchorName appendL7}`ys`를 넣어 정의를 정제하면, 남은 밑줄은 하나뿐인 프로그램이 된다.
```anchor appendL7
def appendL : (n k : Nat) → Vect α n → Vect α k → Vect α (n.plusL k)
  | 0, k, .nil, ys => ys
  | n + 1, k, .cons x xs, ys => (_ : Vect α (n.plusL k + 1))
```
```anchorError appendL7
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
α : Type u_1
n k : Nat
x : α
xs : Vect α n
ys : Vect α k
⊢ Vect α (n.plusL k + 1)
```

여기서 매우 중요한 일이 일어났다.
Lean이 {anchorTerm moreNames}`Vect α (Nat.plusL 0 k)`를 기대하는 맥락에서, 실제로는 {anchorTerm moreNames}`Vect α k`를 받았다.
하지만 {anchorName plusL}`Nat.plusL`은 {kw}`abbrev`가 아니므로, 타입 검사 중에 실행되어서는 안 될 것처럼 보일 수 있다.
다른 일이 일어나고 있는 것이다.

여기서 핵심은, Lean이 타입 검사 중에 {kw}`abbrev`만 펼치는 것이 아니라는 점이다.
Lean은 또한 두 타입이 서로 동등한지, 그래서 한 타입의 식이 다른 타입이 기대되는 맥락에서 사용될 수 있는지를 검사할 때 계산(computation)을 수행할 수 있다.
이 성질을 _정의상 동등성(definitional equality)_ 이라고 하며, 꽤 미묘하다.

물론 똑같이 적힌 두 타입은 정의상 동등하다.
{anchorName moreNames}`Nat`과 {anchorName moreNames}`Nat`, 혹은 {anchorTerm moreNames}`List String`과 {anchorTerm moreNames}`List String`은 동등해야 한다.
서로 다른 데이터형으로 만들어진 두 구체적 타입(concrete type)은 동등하지 않으므로, {anchorTerm moreNames}`List Nat`은 {anchorName moreNames}`Int`와 동등하지 않다.
또한 내부 이름만 바꾼 타입도 동등하다.
예를 들어 {anchorTerm moreNames}`(n : Nat) → Vect String n`은 {anchorTerm moreNames}`(k : Nat) → Vect String k`와 같다.
타입 안에는 보통의 데이터도 들어갈 수 있으므로, 정의상 동등성은 데이터가 언제 같은지도 설명해야 한다.
같은 생성자를 같은 방식으로 사용한 데이터는 같으므로, {anchorTerm moreNames}`0`은 {anchorTerm moreNames}`0`과 같고 {anchorTerm moreNames}`[5, 3, 1]`은 {anchorTerm moreNames}`[5, 3, 1]`과 같다.

하지만 타입 안에는 함수 화살표(function arrow), 데이터형, 생성자만 있는 것이 아니다.
_변수(variable)_ 와 _함수(function)_ 도 들어 있다.
변수의 정의상 동등성은 비교적 단순하다.
각 변수는 자기 자신과만 같으므로, {anchorTerm moreNames}`(n k : Nat) → Vect Int n`은 {anchorTerm moreNames}`(n k : Nat) → Vect Int k`와 정의상 동등하지 않다.
반면 함수는 더 복잡하다.
수학에서는 두 함수가 같은 입력-출력 동작을 하면 같다고 보지만, 그것을 검사하는 효율적인 알고리즘은 없다.
게다가 정의상 동등성의 목적은 Lean이 두 타입을 서로 바꾸어 써도 되는지 검사하는 데 있다.
그래서 Lean은 두 함수가 둘 다 {kw}`fun` 식이고 본문(body)이 정의상 동등할 때만, 혹은 사실상 _같은 알고리즘_ 으로 _같은 도우미 함수_ 를 호출할 때만 정의상 동등하다고 본다.
이것은 보통 그다지 도움이 되지 않으므로, 함수의 정의상 동등성은 대체로 정확히 같은 정의된 함수가 두 타입에 동시에 등장하는 경우에 주로 쓰인다.

타입 안에서 함수가 _호출_ 되면, 정의상 동등성 검사는 그 함수 호출을 줄이는(reduce) 일을 포함할 수 있다.
타입 {anchorTerm moreNames}`Vect String (1 + 4)`는 타입 {anchorTerm moreNames}`Vect String (3 + 2)`와 정의상 동등한데, 이는 {anchorTerm moreNames}`1 + 4`와 {anchorTerm moreNames}`3 + 2`가 정의상 동등하기 때문이다.
이 둘의 동등성을 검사하려면 둘 다 {anchorTerm moreNames}`5`로 줄인 뒤, 생성자 규칙을 다섯 번 적용하면 된다.
데이터에 적용된 함수의 정의상 동등성은, 먼저 이미 같은 식인지 확인하여 검사할 수 있다.
예를 들어 {anchorTerm moreNames}`["a", "b"] ++ ["c"]`가 자기 자신과 같은지 확인하기 위해 굳이 줄일 필요는 없다.
같지 않다면 함수를 호출하여 값으로 바꾸고, 그다음 그 값을 검사할 수 있다.

모든 함수 인수가 구체적인 데이터는 아니다.
예를 들어 타입에는 {anchorName moreNames}`zero`와 {anchorName moreNames}`succ` 생성자로 만들어지지 않은 {anchorName moreNames}`Nat`가 들어갈 수 있다.
타입 {anchorTerm moreFun}`(n : Nat) → Vect String n`에서 변수 {anchorName moreFun}`n`은 {anchorName moreFun}`Nat`이지만, 함수가 호출되기 전에는 그것이 _어떤_ {anchorName moreFun}`Nat`인지 알 수 없다.
실제로 그 함수는 처음에는 {anchorTerm moreNames}`0`으로, 나중에는 {anchorTerm moreNames}`17`로, 또다시 {anchorTerm moreNames}`33`으로 호출될 수도 있다.
{anchorName appendL}`appendL`의 정의에서 보았듯이, 타입이 {anchorName moreFun}`Nat`인 변수는 {anchorName appendL}`plusL` 같은 함수에 인수로 넘겨질 수도 있다.
실제로 타입 {anchorTerm moreFun}`(n : Nat) → Vect String n`은 타입 {anchorTerm moreNames}`(n : Nat) → Vect String (Nat.plusL 0 n)`과 정의상 동등하다.

{anchorName againFun}`n`과 {anchorTerm againFun}`Nat.plusL 0 n`이 정의상 동등한 이유는, {anchorName plusL}`plusL`의 패턴 매칭이 _첫 번째_ 인수를 검사하기 때문이다.
이 점은 문제가 되기도 한다.
{anchorTerm moreFun}`(n : Nat) → Vect String n`은, 비록 0이 덧셈의 좌측 항등원(left identity)이면서 동시에 우측 항등원(right identity)여야 함에도 불구하고, 타입 {anchorTerm stuckFun}`(n : Nat) → Vect String (Nat.plusL n 0)`과는 정의상 동등하지 _않다_.
그 이유는 패턴 매칭이 변수를 만나면 막혀 버리기 때문이다.
{anchorName stuckFun}`n`의 실제 값이 알려질 때까지는 {anchorTerm stuckFun}`Nat.plusL n 0`의 어떤 경우를 선택해야 하는지 알 방법이 없다.

같은 문제는 질의 예제의 {anchorName Row (module:=Examples.DependentTypes.DB)}`Row` 함수에서도 나타난다.
타입 {anchorTerm RowStuck (module:=Examples.DependentTypes.DB)}`Row (c :: cs)`는 어떤 데이터형으로도 줄어들지 않는데, 이는 {anchorName RowStuck (module:=Examples.DependentTypes.DB)}`Row`의 정의가 단일 원소 리스트와 두 개 이상 원소를 가진 리스트에 대해 별도 경우를 두기 때문이다.
다시 말해, 변수 {anchorName RowStuck (module:=Examples.DependentTypes.DB)}`cs`를 구체적인 {anchorName moreNames}`List` 생성자와 맞추려 할 때 계산이 막힌다.
이 때문에 {anchorName RowStuck (module:=Examples.DependentTypes.DB)}`Row`를 분해하거나 구성하는 거의 모든 함수는 {anchorName RowStuck (module:=Examples.DependentTypes.DB)}`Row` 자체와 같은 세 가지 경우를 다시 매칭해야 한다.
막힌 계산을 풀어 주면 패턴 매칭이나 생성자에 쓸 수 있는 구체적 타입이 드러나기 때문이다.

{anchorName appendL8}`appendL`에서 빠진 경우는 {lit}`Vect α (Nat.plusL n k + 1)`을 요구한다.
인덱스(index)에 있는 {lit}`+ 1`은 다음 단계가 {anchorName consNotLengthN (module:=Examples.DependentTypes)}`Vect.cons`를 사용하는 것임을 시사한다.
```anchor appendL8
def appendL : (n k : Nat) → Vect α n → Vect α k → Vect α (n.plusL k)
  | 0, k, .nil, ys => ys
  | n + 1, k, .cons x xs, ys => .cons x (_ : Vect α (n.plusL k))
```
```anchorError appendL8
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
α : Type u_1
n k : Nat
x : α
xs : Vect α n
ys : Vect α k
⊢ Vect α (n.plusL k)
```
{anchorName appendL9}`appendL`에 대한 재귀 호출은 원하는 길이를 가진 {anchorName appendL9}`Vect`를 구성할 수 있다.

```anchor appendL9
def appendL : (n k : Nat) → Vect α n → Vect α k → Vect α (n.plusL k)
  | 0, k, .nil, ys => ys
  | n + 1, k, .cons x xs, ys => .cons x (appendL n k xs ys)
```
이제 프로그램이 완성되었으므로, {anchorName appendL9}`n`과 {anchorName appendL9}`k`에 대한 명시적 매칭을 제거하면 함수를 더 읽기 쉽고 호출하기도 쉽게 만들 수 있다.

```anchor appendL
def appendL : Vect α n → Vect α k → Vect α (n.plusL k)
  | .nil, ys => ys
  | .cons x xs, ys => .cons x (appendL xs ys)
```

정의상 동등성을 사용해 타입을 비교한다는 것은, 함수 정의의 내부를 포함하여 정의상 동등성에 관여하는 모든 것이 의존 타입(dependent type)과 색인된 패밀리를 사용하는 프로그램의 _인터페이스_ 일부가 된다는 뜻이다.
함수의 내부를 타입에 노출한다는 것은, 노출된 프로그램을 리팩터링할 때 그것을 사용하는 프로그램이 더 이상 타입 검사를 통과하지 못할 수 있음을 뜻한다.
특히 {anchorName appendL}`appendL`의 타입에 {anchorName appendL}`plusL`이 사용된다는 사실은, 그 정의를 결과는 같지만 방식이 다른 {anchorName plusR}`plusR`로 바꿀 수 없게 만든다.

# 덧셈에서 막히기
%%%
tag := "stuck-addition"
%%%

그렇다면 append를 {anchorName appendR}`plusR`로 정의하면 어떻게 될까?
앞과 똑같이, 각 경우에 명시적 길이와 플레이스홀더 밑줄로 시작하면 다음과 같은 유용한 오류 메시지가 나온다.
```anchor appendR1
def appendR : (n k : Nat) → Vect α n → Vect α k → Vect α (n.plusR k)
  | 0, k, .nil, ys => _
  | n + 1, k, .cons x xs, ys => _
```
```anchorError appendR1
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
α : Type u_1
k : Nat
ys : Vect α k
⊢ Vect α (Nat.plusR 0 k)
```
```anchorError appendR2
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
α : Type u_1
n k : Nat
x : α
xs : Vect α n
ys : Vect α k
⊢ Vect α ((n + 1).plusR k)
```
하지만 첫 번째 플레이스홀더에 {anchorTerm appendR3}`Vect α k` 타입 주석을 달려고 하면 타입 불일치(type mismatch) 오류가 발생한다.
```anchor appendR3
def appendR : (n k : Nat) → Vect α n → Vect α k → Vect α (n.plusR k)
  | 0, k, .nil, ys => (_ : Vect α k)
  | n + 1, k, .cons x xs, ys => _
```
```anchorError appendR3
타입 불일치(Type mismatch)
  ?m.11
다음 타입을 가집니다
  Vect α k
하지만 기대되는 타입은 다음과 같습니다
  Vect α (Nat.plusR 0 k)
```
이 오류는 {anchorTerm plusRinfo}`Nat.plusR 0 k`와 {anchorName plusRinfo}`k`가 정의상 동등하지 _않다_ 는 점을 가리키고 있다.

:::paragraph
이는 {anchorName plusR}`plusR`가 다음과 같이 정의되어 있기 때문이다.

```anchor plusR
def Nat.plusR : Nat → Nat → Nat
  | n, 0 => n
  | n, k + 1 => plusR n k + 1
```
이 함수는 첫 번째 인수가 아니라 _두 번째_ 인수에 대해 패턴 매칭한다.
따라서 그 위치에 변수 {anchorName plusRinfo}`k`가 있으면 계산이 진행되지 못한다.
Lean 표준 라이브러리의 {anchorName plusRinfo}`Nat.add`는 {anchorName plusRinfo}`plusL`이 아니라 {anchorName plusRinfo}`plusR`와 동등하므로, 이를 이 정의에 사용하려 해도 정확히 같은 어려움에 부딪힌다.
```anchor appendR4
def appendR : (n k : Nat) → Vect α n → Vect α k → Vect α (n + k)
  | 0, k, .nil, ys => (_ : Vect α k)
  | n + 1, k, .cons x xs, ys => _
```
```anchorError appendR4
타입 불일치(Type mismatch)
  ?m.15
다음 타입을 가집니다
  Vect α k
하지만 기대되는 타입은 다음과 같습니다
  Vect α (0 + k)
```

덧셈이 변수 위에서 _막히고_ 있다.
이를 풀어 주려면 {ref "equality-and-ordering"}[명제적 동등성(propositional equality)]이 필요하다.
:::

# 명제적 동등성
%%%
tag := "propositional-equality"
%%%

명제적 동등성은 두 식이 같다는 수학적 진술(mathematical statement)이다.
정의상 동등성이 Lean이 필요할 때마다 자동으로 검사하는 일종의 주변 사실(ambient fact)이라면, 명제적 동등성에 대한 진술은 명시적 증명(explicit proof)을 요구한다.
동등성 명제가 일단 증명되면, 프로그램 안에서 그 증명을 사용해 타입을 수정하여 동등성의 한쪽을 다른 쪽으로 치환할 수 있고, 이로써 타입 검사기의 막힘을 풀 수 있다.

정의상 동등성이 그렇게 제한적인 이유는 그것을 알고리즘으로 검사할 수 있어야 하기 때문이다.
명제적 동등성은 훨씬 더 풍부하지만, 컴퓨터는 일반적으로 두 식이 명제적으로 같은지 스스로 검사할 수는 없다.
다만 어떤 제시된 증명이 실제로 증명인지는 검증할 수 있다.
정의상 동등성과 명제적 동등성의 분리는 인간과 기계 사이의 역할 분담을 나타낸다.
가장 지루한 동등성은 정의상 동등성의 일부로 자동 검사되어, 인간의 정신을 명제적 동등성 안에 있는 더 흥미로운 문제에 집중하게 해 준다.
마찬가지로, 정의상 동등성은 타입 검사기가 자동으로 사용하지만, 명제적 동등성은 특별히 요청해서 사용해야 한다.

{ref "props-proofs-indexing"}[명제, 증명, 인덱싱]에서는 몇몇 동등성 명제를 {tactic}`decide`를 사용해 증명했다.
그 동등성 명제는 사실 이미 정의상 동등성인 것들이었다.
일반적으로 명제적 동등성 진술은, 먼저 그것을 정의상 동등성이거나 이미 증명된 동등성과 충분히 가까운 형태로 바꾼 다음, {tactic}`decide`나 {tactic}`simp` 같은 도구로 단순해진 경우를 처리함으로써 증명한다.
{tactic}`simp` 전술은 꽤 강력하다.
보이지 않는 곳에서 여러 빠른 자동 도구를 사용해 증명을 구성한다.
더 단순한 전술인 {kw}`rfl`은 정의상 동등성을 이용해 명제적 동등성을 증명한다.
이름 {kw}`rfl`은 equality의 _반사성(reflexivity)_ 에서 왔는데, 이는 모든 것은 자기 자신과 같다는 성질이다.

{anchorName appendR}`appendR`의 막힘을 풀려면 {anchorTerm plusR_zero_left1}`k = Nat.plusR 0 k`라는 증명이 필요하다.
이는 {anchorName plusR}`plusR`가 두 번째 인수의 변수 때문에 막혀 있기 때문에 정의상 동등성이 아니다.
이를 계산하게 하려면 {anchorName plusR_zero_left1}`k`가 구체적인 생성자가 되어야 한다.
이 일은 패턴 매칭의 몫이다.

:::paragraph
특히 {anchorName plusR_zero_left1}`k`는 _어떤_ {anchorName plusR_zero_left1}`Nat`도 될 수 있으므로, 이 작업은 _임의의_ {anchorName plusR_zero_left1}`k`에 대해 {anchorTerm plusR_zero_left1}`k = Nat.plusR 0 k`라는 증거를 돌려줄 수 있는 함수를 요구한다.
즉 이는 타입이 {anchorTerm plusR_zero_left1}`(k : Nat) → k = Nat.plusR 0 k`인, 동등성 증명을 반환하는 함수여야 한다.
초기 패턴과 플레이스홀더로 시작하면 다음 메시지가 나온다.
```anchor plusR_zero_left1
def plusR_zero_left : (k : Nat) → k = Nat.plusR 0 k
  | 0 => _
  | k + 1 => _
```
```anchorError plusR_zero_left1
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
⊢ 0 = Nat.plusR 0 0
```
```anchorError plusR_zero_left2
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
k : Nat
⊢ k + 1 = Nat.plusR 0 (k + 1)
```
패턴 매칭으로 {anchorName plusR_zero_left1}`k`를 {anchorTerm plusR_zero_left1}`0`으로 정제했으므로, 첫 번째 플레이스홀더는 이제 실제로 정의상 성립하는 진술의 증거를 뜻한다.
{kw}`rfl` 전술이 이를 처리해 주고, 두 번째 플레이스홀더만 남긴다.
```anchor plusR_zero_left3
def plusR_zero_left : (k : Nat) → k = Nat.plusR 0 k
  | 0 => by rfl
  | k + 1 => _
```
:::

두 번째 플레이스홀더는 조금 더 까다롭다.
식 {anchorTerm plusRStep}`Nat.plusR 0 k + 1`은 식 {anchorTerm plusRStep}`Nat.plusR 0 (k + 1)`과 정의상 동등하다.
즉 목표는 {anchorTerm plusR_zero_left4}`k + 1 = Nat.plusR 0 k + 1`로도 쓸 수 있다.
```anchor plusR_zero_left4
def plusR_zero_left : (k : Nat) → k = Nat.plusR 0 k
  | 0 => by rfl
  | k + 1 => (_ : k + 1 = Nat.plusR 0 k + 1)
```
```anchorError plusR_zero_left4
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
k : Nat
⊢ k + 1 = Nat.plusR 0 k + 1
```

:::paragraph
동등성 양변의 {anchorTerm plusR_zero_left4}`+ 1` 아래에는, 함수 자체가 반환하는 것과 같은 형태의 또 하나의 진술이 놓여 있다.
즉 {anchorName plusR_zero_left4}`k`에 대한 재귀 호출은 {anchorTerm plusR_zero_left4}`k = Nat.plusR 0 k`라는 증거를 반환할 것이다.
동등성이 동등성이려면 함수 인수에도 적용될 수 있어야 한다.
다시 말해 {anchorTerm congr}`x = y`이면 {anchorTerm congr}`f x = f y`다.
표준 라이브러리에는 함수와 동등성 증명을 받아, 그 함수가 동등성 양변에 적용된 새로운 증명을 돌려주는 {anchorName congr}`congrArg`라는 함수가 있다.
이 경우 함수는 {anchorTerm plusR_zero_left_done}`(· + 1)`이다.

```anchor plusR_zero_left_done
def plusR_zero_left : (k : Nat) → k = Nat.plusR 0 k
  | 0 => by rfl
  | k + 1 =>
    congrArg (· + 1) (plusR_zero_left k)
```
:::

:::paragraph
이것은 사실 명제에 대한 증명이므로 {kw}`theorem`으로 선언하는 편이 좋다.

```anchor plusR_zero_left_thm
theorem plusR_zero_left : (k : Nat) → k = Nat.plusR 0 k
  | 0 => by rfl
  | k + 1 =>
    congrArg (· + 1) (plusR_zero_left k)
```
:::

명제적 동등성은 오른쪽 삼각형 연산자 {anchorTerm appendRsubst}`▸`를 사용해 프로그램 안에 투입할 수 있다.
이 연산자는 첫 번째 인수로 동등성 증명, 두 번째 인수로 다른 식을 받아, 두 번째 인수의 타입 안에서 동등성의 한쪽을 다른 쪽으로 바꾼다.
즉 다음 정의에는 타입 오류가 없다.
```anchor appendRsubst
def appendR : (n k : Nat) → Vect α n → Vect α k → Vect α (n.plusR k)
  | 0, k, .nil, ys => plusR_zero_left k ▸ (_ : Vect α k)
  | n + 1, k, .cons x xs, ys => _
```
첫 번째 플레이스홀더는 이제 기대한 타입을 가진다.
```anchorError appendRsubst
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
α : Type u_1
k : Nat
ys : Vect α k
⊢ Vect α k
```
따라서 이제 그것을 {anchorName appendR5}`ys`로 채울 수 있다.
```anchor appendR5
def appendR : (n k : Nat) → Vect α n → Vect α k → Vect α (n.plusR k)
  | 0, k, .nil, ys => plusR_zero_left k ▸ ys
  | n + 1, k, .cons x xs, ys => _
```

남은 플레이스홀더를 채우려면 또 다른 덧셈 인스턴스를 풀어야 한다.
```anchorError appendR5
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
α : Type u_1
n k : Nat
x : α
xs : Vect α n
ys : Vect α k
⊢ Vect α ((n + 1).plusR k)
```
여기서 증명해야 할 명제는 {anchorTerm plusR_succ_left}`Nat.plusR (n + 1) k = Nat.plusR n k + 1`이다.
이것을 {anchorTerm appendRsubst}`▸`와 함께 사용하면 {anchorTerm appendRsubst}`+ 1`을 식의 맨 위로 끌어올려 {anchorName Vect}`cons`의 인덱스와 맞출 수 있다.

이 증명은 {anchorName appendR}`plusR`의 두 번째 인수, 즉 {anchorName appendR5}`k`에 대해 패턴 매칭하는 재귀 함수다.
{anchorName appendR5}`plusR` 자체가 두 번째 인수에 대해 패턴 매칭하기 때문에, 이 증명은 패턴 매칭으로 그것을 “막힘 해제(unstick)”하여 계산 동작을 드러낼 수 있다.
증명의 골격(skeleton)은 {anchorName appendR}`plusR_zero_left`의 골격과 매우 비슷하다.
```anchor plusR_succ_left_0
theorem plusR_succ_left (n : Nat) :
    (k : Nat) → Nat.plusR (n + 1) k = Nat.plusR n k + 1
  | 0 => by rfl
  | k + 1 => _
```

남은 경우의 타입은 정의상 {anchorTerm congr}`Nat.plusR (n + 1) k + 1 = Nat.plusR n (k + 1) + 1`과 동등하므로, {anchorName plusR_zero_left_thm}`plusR_zero_left`와 마찬가지로 {anchorName congr}`congrArg`로 해결할 수 있다.
```anchorError plusR_succ_left_2
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
n k : Nat
⊢ (n + 1).plusR (k + 1) = n.plusR (k + 1) + 1
```
그 결과 완성된 증명은 다음과 같다.

```anchor plusR_succ_left
theorem plusR_succ_left (n : Nat) :
    (k : Nat) → Nat.plusR (n + 1) k = Nat.plusR n k + 1
  | 0 => by rfl
  | k + 1 => congrArg (· + 1) (plusR_succ_left n k)
```

완성된 증명을 사용하면 {anchorName appendR}`appendR`의 두 번째 경우의 막힘을 풀 수 있다.

```anchor appendR
def appendR : (n k : Nat) → Vect α n → Vect α k → Vect α (n.plusR k)
  | 0, k, .nil, ys =>
    plusR_zero_left k ▸ ys
  | n + 1, k, .cons x xs, ys =>
    plusR_succ_left n k ▸ .cons x (appendR n k xs ys)
```
길이 인수를 다시 암묵적(implicit)으로 만들면, 증명에서 더는 그것들의 이름을 직접 부를 수 없다.
하지만 타입이 맞기 위해서는 다른 값이 들어갈 수 없기 때문에, Lean의 타입 검사기는 보이지 않는 곳에서 그것들을 자동으로 채울 충분한 정보를 갖고 있다.

```anchor appendRImpl
def appendR : Vect α n → Vect α k → Vect α (n.plusR k)
  | .nil, ys => plusR_zero_left _ ▸ ys
  | .cons x xs, ys => plusR_succ_left _ _ ▸ .cons x (appendR xs ys)
```

# 장단점
%%%
tag := "dependent-types-pros-and-cons"
%%%

색인된 패밀리는 중요한 성질을 하나 갖는다.
그것들에 대한 패턴 매칭이 정의상 동등성에 영향을 준다는 점이다.
예를 들어 {anchorTerm Vect}`Vect`에 대한 {kw}`match` 식에서 {anchorName Vect}`nil` 경우가 되면, 길이는 그냥 {anchorTerm moreNames}`0`이 _되어 버린다_.
정의상 동등성은 늘 작동하고 명시적으로 호출할 필요가 없기 때문에 매우 편리할 수 있다.

하지만 의존 타입과 패턴 매칭에서 정의상 동등성을 사용하는 일에는 गंभीर한 소프트웨어 공학적 단점이 있다.
첫째, 함수는 타입 안에서 쓰이기 좋도록 특별히 작성되어야 하며, 타입 안에서 쓰기 편한 함수가 꼭 가장 효율적인 알고리즘을 사용하는 것은 아니다.
일단 어떤 함수가 타입 안에서 사용되어 노출되면, 그 구현이 인터페이스의 일부가 되어 향후 리팩터링이 어려워진다.
둘째, 정의상 동등성은 느릴 수 있다.
Lean이 두 식이 정의상 동등한지 검사해야 할 때, 해당 함수가 복잡하고 추상화 계층이 많다면 많은 코드를 실행해야 할 수도 있다.
셋째, 정의상 동등성 실패로 인한 오류 메시지는 함수의 내부 구현 관점으로 서술될 수 있기 때문에 언제나 이해하기 쉬운 것은 아니다.
오류 메시지에 나타난 식이 어디서 왔는지 이해하기가 늘 쉽지는 않다.
마지막으로, 자명하지 않은 불변식을 여러 색인된 패밀리와 의존 타입 함수 모음으로 부호화하면 구조가 깨지기 쉬울 때가 많다.
함수의 노출된 환원(reduction) 동작이 편리한 정의상 동등성을 제공하지 못한다는 사실이 드러나면, 시스템의 초기 정의를 자주 바꿔야 한다.
대안은 프로그램을 동등성 증명 호출로 도배하는 것이지만, 그렇게 되면 프로그램이 꽤 다루기 어려워질 수 있다.

관용적인 Lean 코드(idiomatic Lean code)에서는 색인된 데이터형을 자주 쓰지 않는다.
대신 중요한 불변식을 강제하기 위해 부분 타입(subtype)과 명시적 명제(explicit proposition)를 사용하는 경우가 보통이다.
이 접근법은 많은 명시적 증명을 포함하고, 정의상 동등성에 대한 의존은 매우 적다.
상호작용적 정리 증명기(interactive theorem prover)에 걸맞게, Lean은 명시적 증명을 편리하게 만들도록 설계되어 있다.
일반적으로 대부분의 경우에는 이 접근법을 선호하는 편이 낫다.

하지만 데이터형의 색인된 패밀리를 이해하는 일은 중요하다.
{anchorName plusR_zero_left_thm}`plusR_zero_left`나 {anchorName plusR_succ_left}`plusR_succ_left` 같은 재귀 함수는 사실 _수학적 귀납법(mathematical induction)에 의한 증명_ 이다.
재귀의 기저 경우는 귀납법의 기저 경우에 대응하고, 재귀 호출은 귀납 가설(induction hypothesis)에 대한 호소를 나타낸다.
더 일반적으로, Lean의 새로운 명제는 종종 증거의 귀납 타입(inductive type of evidence)으로 정의되며, 이런 귀납 타입은 대개 인덱스를 가진다.
정리를 증명하는 과정은 사실 이 절의 증명과 크게 다르지 않게, 보이지 않는 곳에서 이런 타입의 식을 구성하는 일이다.
또한 어떤 경우에는 색인된 데이터형이 정확히 알맞은 도구일 때도 있다.
그것들을 언제 써야 하는지 알기 위해서도, 그것들을 능숙하게 다루는 능력은 중요하다.

# 연습문제
%%%
tag := "dependent-type-pitfalls-exercises"
%%%

 * {anchorName plusR_succ_left}`plusR_succ_left` 스타일의 재귀 함수를 사용해, 모든 {anchorName moreNames}`Nat` {anchorName exercises}`n`, {anchorName exercises}`k`에 대해 {anchorTerm exercises}`n.plusR k = n + k`임을 증명하라.
 * {anchorName moreNames}`Vect`에 대한 함수를 하나 작성하라. 이 함수에서는 {anchorName plusR}`plusR`이 {anchorName plusL}`plusL`보다 더 자연스럽고, {anchorName plusL}`plusL`을 사용하려면 정의 안에서 증명을 사용해야 하게 되어야 한다.
