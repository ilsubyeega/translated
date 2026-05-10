import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Monads.Class"

#doc (Manual) "모나드 타입 클래스" =>
%%%
tag := "monad-type-class"
%%%

:::paragraph
모나드(monad)인 각 타입마다 {lit}`ok`나 {lit}`andThen` 같은 연산자를 따로 가져올 필요 없이, Lean 표준 라이브러리(standard library)에는 이 연산자들을 오버로드(overload)할 수 있게 해 주는 타입 클래스(type class)가 들어 있다.
덕분에 같은 연산자를 _어떤_ 모나드에 대해서도 사용할 수 있다.
모나드에는 {lit}`ok`와 {lit}`andThen`에 해당하는 두 연산이 있다.

```anchor FakeMonad
class Monad (m : Type → Type) where
  pure : α → m α
  bind : m α → (α → m β) → m β
```
이 정의는 약간 단순화된 것이다.
Lean 라이브러리(library)에 들어 있는 실제 정의는 조금 더 복잡하며, 뒤에서 소개한다.
:::

:::paragraph
{anchorName MonadOptionExcept}`Option`과 {anchorTerm MonadOptionExcept}`Except ε`에 대한 {anchorName MonadOptionExcept}`Monad` 인스턴스(instance)는 각 타입의 {lit}`andThen` 연산 정의를 약간 바꾸어 만들 수 있다.

```anchor MonadOptionExcept
instance : Monad Option where
  pure x := some x
  bind opt next :=
    match opt with
    | none => none
    | some x => next x

instance : Monad (Except ε) where
  pure x := Except.ok x
  bind attempt next :=
    match attempt with
    | Except.error e => Except.error e
    | Except.ok x => next x
```
:::

:::paragraph
예를 들어 {lit}`firstThirdFifthSeventh`는 반환 타입(return type)이 {anchorTerm Names}`Option α`인 경우와 {anchorTerm Names}`Except String α`인 경우에 대해 각각 따로 정의되어 있었다.
이제는 이를 _어떤_ 모나드에 대해서도 다형적(polymorphic)으로 정의할 수 있다.
다만 서로 다른 모나드는 서로 다른 방식으로 조회(lookup) 실패를 표현할 수 있으므로, 조회 함수(function)를 인수(argument)로 받아야 한다.
{anchorName FakeMonad}`bind`의 중위(infix) 표기는 {lit}`>>=`이며, 이는 앞선 예제에서 {lit}`~~>`가 맡았던 역할과 같다.

```anchor firstThirdFifthSeventhMonad
def firstThirdFifthSeventh [Monad m] (lookup : List α → Nat → m α)
    (xs : List α) : m (α × α × α × α) :=
  lookup xs 0 >>= fun first =>
  lookup xs 2 >>= fun third =>
  lookup xs 4 >>= fun fifth =>
  lookup xs 6 >>= fun seventh =>
  pure (first, third, fifth, seventh)
```
:::

:::paragraph
느린 포유류(slow mammal)와 빠른 새(fast bird)의 예시 목록을 두고 보면, {anchorName firstThirdFifthSeventhMonad}`firstThirdFifthSeventh`의 이 구현은 {moduleName}`Option`과 함께 사용할 수 있다.

```anchor animals
def slowMammals : List String :=
  ["Three-toed sloth", "Slow loris"]

def fastBirds : List String := [
  "Peregrine falcon",
  "Saker falcon",
  "Golden eagle",
  "Gray-headed albatross",
  "Spur-winged goose",
  "Swift",
  "Anna's hummingbird"
]
```
```anchor noneSlow
#eval firstThirdFifthSeventh (fun xs i => xs[i]?) slowMammals
```
```anchorInfo noneSlow
none
```
```anchor someFast
#eval firstThirdFifthSeventh (fun xs i => xs[i]?) fastBirds
```
```anchorInfo someFast
some ("Peregrine falcon", "Golden eagle", "Spur-winged goose", "Anna's hummingbird")
```
:::

:::paragraph
{anchorName getOrExcept}`Except`의 조회 함수 {lit}`get`을 더 구체적인 이름으로 바꾸고 나면, 똑같은 {anchorName firstThirdFifthSeventhMonad}`firstThirdFifthSeventh` 구현을 {anchorName getOrExcept}`Except`에도 그대로 사용할 수 있다.

```anchor getOrExcept
def getOrExcept (xs : List α) (i : Nat) : Except String α :=
  match xs[i]? with
  | none =>
    Except.error s!"Index {i} not found (maximum is {xs.length - 1})"
  | some x =>
    Except.ok x
```
```anchor errorSlow
#eval firstThirdFifthSeventh getOrExcept slowMammals
```
```anchorInfo errorSlow
Except.error "Index 2 not found (maximum is 1)"
```
```anchor okFast
#eval firstThirdFifthSeventh getOrExcept fastBirds
```
```anchorInfo okFast
Except.ok ("Peregrine falcon", "Golden eagle", "Spur-winged goose", "Anna's hummingbird")
```
{anchorName firstThirdFifthSeventhMonad}`m`에 {anchorName firstThirdFifthSeventhMonad}`Monad` 인스턴스가 있어야 한다는 사실은, {lit}`>>=`와 {anchorName firstThirdFifthSeventhMonad}`pure` 연산을 사용할 수 있음을 뜻한다.
:::

# 일반적인 모나드 연산
%%%
tag := "monad-class-polymorphism"
%%%

:::paragraph
서로 다른 많은 타입이 모나드이기 때문에, _어떤_ 모나드에 대해서도 다형적인 함수는 매우 강력하다.
예를 들어 함수 {anchorName mapM}`mapM`은 {anchorName Names (show:=map)}`Functor.map`의 변형(version)으로, 함수 적용 결과를 순서대로 실행(sequence)하고 결합(combine)하기 위해 {anchorName mapM}`Monad`를 사용한다.

```anchor mapM
def mapM [Monad m] (f : α → m β) : List α → m (List β)
  | [] => pure []
  | x :: xs =>
    f x >>= fun hd =>
    mapM f xs >>= fun tl =>
    pure (hd :: tl)
```
함수 인수 {anchorName mapM}`f`의 반환 타입이 어떤 {anchorName mapM}`Monad` 인스턴스를 사용할지를 결정한다.
다시 말해 {anchorName mapM}`mapM`은 로그(log)를 만들어 내는 함수, 실패할 수 있는 함수, 가변 상태(mutable state)를 사용하는 함수에 모두 쓸 수 있다.
{anchorName mapM}`f`의 타입이 사용 가능한 효과(effect)를 결정하므로, API 설계자(designer)는 효과를 매우 엄격하게 통제할 수 있다.
:::

:::paragraph
{ref "numbering-tree-nodes"}[이 장의 도입부]에서 설명했듯이, {anchorTerm StateEx}`State σ α`는 타입이 {anchorName StateEx}`σ`인 가변 변수(mutable variable)를 사용하고 타입이 {anchorName StateEx}`α`인 값을 반환하는 프로그램(program)을 나타낸다.
이 프로그램들은 실제로는 시작 상태(initial state)를 받아 값(value)과 최종 상태(final state)의 쌍(pair)을 돌려주는 함수(function)다.
{anchorName StateMonad}`Monad` 클래스는 매개변수(parameter)가 하나의 타입 인수(type argument)를 받아야 하므로, 곧 {anchorTerm StateEx}`Type → Type`이어야 한다.
따라서 {anchorName StateMonad}`State`에 대한 인스턴스는 상태 타입 {anchorName StateMonad}`σ`를 언급해야 하며, 이 {anchorName StateMonad}`σ`는 인스턴스의 매개변수가 된다.

```anchor StateMonad
instance : Monad (State σ) where
  pure x := fun s => (s, x)
  bind first next :=
    fun s =>
      let (s', x) := first s
      next x s'
```
이 말은 {anchorName StateEx}`get`과 {anchorName StateEx}`set`을 {anchorName StateMonad}`bind`로 이어 붙인 호출들 사이에서 상태의 타입이 바뀔 수 없다는 뜻이며, 이는 상태를 사용하는 계산(stateful computation)에 대해 충분히 타당한 규칙이다.
연산자 {anchorName increment}`increment`는 저장된 상태(state)를 주어진 양만큼 늘리고, 이전 값을 돌려준다.

```anchor increment
def increment (howMuch : Int) : State Int Int :=
  get >>= fun i =>
  set (i + howMuch) >>= fun () =>
  pure i
```
:::

:::paragraph
{anchorName mapMincrementOut}`increment`와 함께 {anchorName mapMincrementOut}`mapM`을 사용하면, 리스트의 항목(entry)들의 합(sum)을 계산하는 프로그램이 된다.
더 구체적으로는, 가변 변수에는 지금까지의 합이 들어 있고 결과 리스트에는 누적 합(running sum)이 들어 있다.
즉, {anchorTerm mapMincrement}`mapM increment`의 타입은 {anchorTerm mapMincrement}`List Int → State Int (List Int)`이고, {anchorName StateMonad}`State`의 정의를 펼치면 {anchorTerm mapMincrement2}`List Int → Int → (Int × List Int)`가 된다.
이 함수는 초깃값(initial sum)을 인수로 받는데, 그 값은 {anchorTerm mapMincrementOut}`0`이어야 한다.
```anchor mapMincrementOut
#eval mapM increment [1, 2, 3, 4, 5] 0
```
```anchorInfo mapMincrementOut
(15, [0, 1, 3, 6, 10])
```
:::

:::paragraph
{ref "logging"}[로깅(logging) 효과]는 {anchorName MonadWriter}`WithLog`를 사용해 표현할 수 있다.
{anchorName StateEx}`State`와 마찬가지로, 이에 대한 {anchorName MonadWriter}`Monad` 인스턴스 역시 기록되는 데이터(logged data)의 타입에 대해 다형적이다.

```anchor MonadWriter
instance : Monad (WithLog logged) where
  pure x := {log := [], val := x}
  bind result next :=
    let {log := thisOut, val := thisRes} := result
    let {log := nextOut, val := nextRes} := next thisRes
    {log := thisOut ++ nextOut, val := nextRes}
```
:::

:::paragraph
{anchorName saveIfEven}`saveIfEven`은 짝수(even number)는 로그에 남기지만, 자신의 인수는 바꾸지 않고 그대로 돌려주는 함수다.

```anchor saveIfEven
def saveIfEven (i : Int) : WithLog Int Int :=
  (if isEven i then
    save i
   else pure ()) >>= fun () =>
  pure i
```
이 함수를 {anchorName mapMsaveIfEven}`mapM`과 함께 사용하면, 짝수들로 이루어진 로그와 변하지 않은 입력 리스트가 짝지어진(pair) 결과가 나온다.
```anchor mapMsaveIfEven
#eval mapM saveIfEven [1, 2, 3, 4, 5]
```
```anchorInfo mapMsaveIfEven
{ log := [2, 4], val := [1, 2, 3, 4, 5] }
```
:::


# 항등 모나드
%%%
tag := "Id-monad"
%%%

모나드는 실패(failure), 예외(exception), 로깅(logging)처럼 효과가 있는 프로그램을 데이터(data)와 함수(function)의 명시적 표현(explicit representation)으로 인코딩한다.
하지만 때로는 유연성(flexibility)을 위해 모나드를 사용하도록 API를 작성해 두었더라도, 그 API의 사용자(client)는 인코딩된 효과를 전혀 필요로 하지 않을 수 있다.
{deftech}_항등 모나드(identity monad)_ 는 아무 효과도 없는 모나드다.
이 모나드는 순수 코드(pure code)를 모나드 API와 함께 사용할 수 있게 해 준다.

```anchor IdMonad
def Id (t : Type) : Type := t

instance : Monad Id where
  pure x := x
  bind x f := f x
```
{anchorName IdMonad}`pure`의 타입은 {anchorTerm IdMore}`α → Id α`여야 하지만, {anchorTerm IdMore}`Id α`는 그냥 {anchorTerm IdMore}`α`로 계산(reduce)된다.
마찬가지로 {anchorName IdMonad}`bind`의 타입은 {anchorTerm IdMore}`α → (α → Id β) → Id β`여야 한다.
이 역시 {anchorTerm IdMore}`α → (α → β) → β`로 줄어드므로, 두 번째 인수를 첫 번째 인수에 적용(apply)하면 결과를 얻을 수 있다.

:::paragraph
항등 모나드를 사용하면 {anchorName mapMId}`mapM`은 {anchorName Names (show:=map)}`Functor.map`과 동등해진다.
하지만 이렇게 호출하려면 Lean에게 의도한 모나드가 {anchorName mapMId}`Id`라는 힌트(hint)를 주어야 한다.
```anchor mapMId
def numbers := mapM (m := Id) (do return · + 1) [1, 2, 3, 4, 5]
```
타입이 어떤 모나드를 사용해야 하는지에 대해 구체적인 단서를 제공하지 않는 문맥(context)에서 {anchorName mapMIdId}`mapM`을 사용하면 “instance problem is stuck” 메시지가 나타난다.
```anchor mapMIdId
def numbers := mapM (do return · + 1) [1, 2, 3, 4, 5]
```
```anchorError mapMIdId
타입 클래스(typeclass) 인스턴스 문제(instance problem)가 막혔습니다
  Pure ?m.6

참고(Note): `Pure`의 타입 인수(argument)는 메타변수(metavariable)이므로, Lean은 이 타입 클래스(typeclass) 인스턴스 문제(instance problem)를 해결하려고 시도하지 않습니다. Lean이 타입 클래스를 해결하기 전에 이 인수는 완전히 결정되어야 합니다.

힌트(Hint): 타입 주석(type annotation)을 추가하고 함수(function)에 암묵적 인수(implicit argument)를 제공하면, Lean은 타입 클래스 해결(typeclass resolution)에 더 많은 정보를 얻게 됩니다. 예를 들어 `Nat`로 의도한 변수 `x`가 있는데 Lean이 이를 `?m` 같은 미해결 타입으로 보고한다면, `x`를 `(x : Nat)`로 바꾸면 타입 클래스 해결이 다시 진행될 수 있습니다.
```
:::

# 모나드 계약
%%%
tag := "monad-contract"
%%%

{anchorName MonadContract}`BEq`와 {anchorName MonadContract}`Hashable`의 모든 인스턴스 쌍이 같다고 판정된 두 값에 대해 같은 해시(hash)를 보장해야 하듯이, 각 {anchorName MonadContract}`Monad` 인스턴스가 따라야 하는 계약(contract)도 있다.
첫째, {anchorName MonadContract}`pure`는 {anchorName MonadContract}`bind`의 왼쪽 항등원(left identity)이어야 한다.
즉, {anchorTerm MonadContract}`bind (pure v) f`는 {anchorTerm MonadContract}`f v`와 같아야 한다.
둘째, {anchorName MonadContract}`pure`는 {anchorName MonadContract}`bind`의 오른쪽 항등원(right identity)이어야 하므로, {anchorTerm MonadContract}`bind v pure`는 {anchorName MonadContract2}`v`와 같아야 한다.
마지막으로, {anchorName MonadContract}`bind`는 결합적(associative)이어야 하므로, {anchorTerm MonadContract}`bind (bind v f) g`는 {anchorTerm MonadContract}`bind v (fun x => bind (f x) g)`와 같아야 한다.

이 계약은 보다 일반적으로 효과(effect)가 있는 프로그램이 기대해야 할 성질을 규정한다.
{anchorName MonadContract}`pure`에는 효과가 없으므로, 그 효과를 {anchorName MonadContract}`bind`로 이어 붙여도 결과가 바뀌어서는 안 된다.
{anchorName MonadContract}`bind`의 결합법칙(associative property)은 기본적으로 순서화(sequence)를 위해 필요한 장부 정리(bookkeeping) 자체는 중요하지 않으며, 실제로 무슨 일이 어떤 순서로 일어나는지만 보존되면 된다는 뜻이다.

# 연습문제
%%%
tag := "monad-class-exercises"
%%%

## 트리(tree) 위의 매핑(mapping)
%%%
tag := none
%%%

:::paragraph
함수 {anchorName ex1}`BinTree.mapM`을 정의하라.
리스트에 대한 {anchorName mapM}`mapM`과 비슷하게, 이 함수는 트리(tree)의 각 데이터 항목(entry)에 모나드 함수(monadic function)를 전위 순회(preorder traversal) 방식으로 적용해야 한다.
타입 시그니처(type signature)는 다음과 같아야 한다.
```anchorTerm ex1
def BinTree.mapM [Monad m] (f : α → m β) : BinTree α → m (BinTree β)
```
:::

## Option 모나드 계약
%%%
tag := none
%%%

:::paragraph
먼저 {anchorName badOptionMonad}`Option`에 대한 {anchorName badOptionMonad}`Monad` 인스턴스가 모나드 계약을 만족한다는 설득력 있는 논증(argument)을 작성하라.
그다음 다음 인스턴스를 생각해 보자.
```anchor badOptionMonad
instance : Monad Option where
  pure x := some x
  bind opt next := none
```
두 메서드(method)는 모두 올바른 타입을 가진다.
그렇다면 이 인스턴스는 왜 모나드 계약을 위반하는가?
:::
