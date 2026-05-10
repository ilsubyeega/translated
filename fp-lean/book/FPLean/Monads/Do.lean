import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Monads.Do"

#doc (Manual) "모나드를 위한 {kw}`do` 표기법" =>
%%%
tag := "monad-do-notation"
%%%

모나드(monad)에 기반한 API는 매우 강력하지만, {lit}`>>=`와 익명 함수(anonymous function)를 노골적으로 사용하는 방식은 여전히 다소 장황(noisy)하다.
{anchorName names}`HAdd.hAdd`를 직접 호출하는 대신 중위 연산자(infix operator)를 사용하는 것처럼, Lean은 모나드를 위한 문법(syntax)으로 _{kw}`do` 표기법(notation)_ 을 제공하며, 이 문법은 모나드를 사용하는 프로그램을 더 읽고 쓰기 쉽게 만들어 준다.
이것은 바로 {anchorName names}`IO` 프로그램을 작성할 때 사용했던 그 {kw}`do` 표기법이며, {anchorName names}`IO` 역시 모나드다.

{ref "hello-world"}[Hello, World!] 장에서는 {kw}`do` 문법을 사용해 {anchorName names}`IO` 액션(action)들을 결합했지만, 그 의미는 직접 설명했다.
이제 모나드로 프로그래밍하는 법을 이해했으므로, {kw}`do`가 내부적으로는 기저 모나드 연산(underlying monad operation)의 사용으로 어떻게 번역되는지의 관점에서 설명할 수 있다.

{kw}`do`의 첫 번째 번역 규칙은 {kw}`do` 안에 단 하나의 문장(statement)만 있고 그 문장이 단일 식(single expression) {anchorName doSugar1a}`E`일 때 사용된다.
이 경우에는 {kw}`do`를 제거하므로,
```anchor doSugar1a
do E
```
는 다음으로 번역된다.
```anchor doSugar1b
E
```

두 번째 번역 규칙은 {kw}`do`의 첫 문장이 화살표(arrow)를 사용하는 {kw}`let`으로서 지역 변수(local variable)를 바인딩(binding)할 때 사용된다.
이는 바로 그 변수를 바인딩하는 함수(function)와 함께 {lit}`>>=`를 사용하는 형태로 번역된다.
즉,
```anchor doSugar2a
 do let x ← E₁
    Stmt
    …
    Eₙ
```
는 다음으로 번역된다.
```anchor doSugar2b
E₁ >>= fun x =>
  do Stmt
     …
     Eₙ
```

{kw}`do` 블록(block)의 첫 문장이 식(expression)일 경우, 그것은 {anchorName names}`Unit`을 반환하는 모나드 액션(monadic action)으로 간주된다.
따라서 함수는 {anchorName names}`Unit` 생성자(constructor)에 매치(match)하며,
```anchor doSugar3a
  do E₁
     Stmt
     …
     Eₙ
```
는 다음으로 번역된다.
```anchor doSugar3b
E₁ >>= fun () =>
  do Stmt
     …
     Eₙ
```

마지막으로, {kw}`do` 블록의 첫 문장이 {lit}`:=`를 사용하는 {kw}`let`일 경우, 번역된 형태는 보통의 let 식(expression)이 된다.
즉,
```anchor doSugar4a
do let x := E₁
   Stmt
   …
   Eₙ
```
는 다음으로 번역된다.
```anchor doSugar4b
let x := E₁
do Stmt
   …
   Eₙ
```

:::paragraph
{anchorName firstThirdFifthSeventhMonad (module := Examples.Monads.Class)}`Monad` 클래스를 사용하는 {anchorName firstThirdFifthSeventhMonad (module := Examples.Monads.Class)}`firstThirdFifthSeventh`의 정의는 다음과 같다.

```anchor firstThirdFifthSeventhMonad (module := Examples.Monads.Class)
def firstThirdFifthSeventh [Monad m] (lookup : List α → Nat → m α)
    (xs : List α) : m (α × α × α × α) :=
  lookup xs 0 >>= fun first =>
  lookup xs 2 >>= fun third =>
  lookup xs 4 >>= fun fifth =>
  lookup xs 6 >>= fun seventh =>
  pure (first, third, fifth, seventh)
```
{kw}`do` 표기법을 사용하면 훨씬 읽기 쉬워진다.
```anchor firstThirdFifthSeventhDo
def firstThirdFifthSeventh [Monad m] (lookup : List α → Nat → m α)
    (xs : List α) : m (α × α × α × α) := do
  let first ← lookup xs 0
  let third ← lookup xs 2
  let fifth ← lookup xs 4
  let seventh ← lookup xs 6
  pure (first, third, fifth, seventh)
```
:::

:::paragraph
{anchorName mapM}`Monad` 타입 클래스 없이, 트리(tree)의 노드(node)에 번호를 붙이는 함수 {anchorName numberMonadicish (module := Examples.Monads)}`number`는 다음과 같이 작성되었다.

```anchor numberMonadicish (module := Examples.Monads)
def number (t : BinTree α) : BinTree (Nat × α) :=
  let rec helper : BinTree α → State Nat (BinTree (Nat × α))
    | BinTree.leaf => ok BinTree.leaf
    | BinTree.branch left x right =>
      helper left ~~> fun numberedLeft =>
      get ~~> fun n =>
      set (n + 1) ~~> fun () =>
      helper right ~~> fun numberedRight =>
      ok (BinTree.branch numberedLeft (n, x) numberedRight)
  (helper t 0).snd
```
{anchorName mapM}`Monad`와 {kw}`do`를 쓰면 정의가 훨씬 덜 시끄러워진다.

```anchor numberDo
def number (t : BinTree α) : BinTree (Nat × α) :=
  let rec helper : BinTree α → State Nat (BinTree (Nat × α))
    | BinTree.leaf => pure BinTree.leaf
    | BinTree.branch left x right => do
      let numberedLeft ← helper left
      let n ← get
      set (n + 1)
      let numberedRight ← helper right
      ok (BinTree.branch numberedLeft (n, x) numberedRight)
  (helper t 0).snd
```
:::

{anchorName names}`IO`에 대해 {kw}`do`가 제공하는 모든 편의 기능(convenience)은 다른 모나드와 함께 사용할 때도 그대로 쓸 수 있다.
예를 들어 중첩 액션(nested action) 역시 어떤 모나드에서든 동작한다.
{anchorName mapM (module:=Examples.Monads.Class)}`mapM`의 원래 정의는 다음과 같았다.

```anchor mapM (module := Examples.Monads.Class)
def mapM [Monad m] (f : α → m β) : List α → m (List β)
  | [] => pure []
  | x :: xs =>
    f x >>= fun hd =>
    mapM f xs >>= fun tl =>
    pure (hd :: tl)
```
{kw}`do` 표기법을 사용하면 다음처럼 쓸 수 있다.

```anchor mapM
def mapM [Monad m] (f : α → m β) : List α → m (List β)
  | [] => pure []
  | x :: xs => do
    let hd ← f x
    let tl ← mapM f xs
    pure (hd :: tl)
```
중첩 액션을 사용하면 원래의 비모나드(non-monadic) {anchorName names}`map`만큼 거의 짧아진다.

```anchor mapMNested
def mapM [Monad m] (f : α → m β) : List α → m (List β)
  | [] => pure []
  | x :: xs => do
    pure ((← f x) :: (← mapM f xs))
```
중첩 액션을 사용하면 {anchorName numberDoShort}`number` 역시 훨씬 더 간결하게 만들 수 있다.

```anchor numberDoShort
def increment : State Nat Nat := do
  let n ← get
  set (n + 1)
  pure n

def number (t : BinTree α) : BinTree (Nat × α) :=
  let rec helper : BinTree α → State Nat (BinTree (Nat × α))
    | BinTree.leaf => pure BinTree.leaf
    | BinTree.branch left x right => do
      pure
        (BinTree.branch
          (← helper left)
          ((← increment), x)
          (← helper right))
  (helper t 0).snd
```



# 연습문제
%%%
tag := "monad-do-notation-exercises"
%%%

 * {anchorName evaluateM (module:=Examples.Monads.Class)}`evaluateM`와 그 보조 함수(helper), 그리고 서로 다른 구체적 사용 사례(use case)들을, {lit}`>>=`의 명시적 호출 대신 {kw}`do` 표기법을 사용하도록 다시 작성하라.
 * 중첩 액션을 사용해 {anchorName firstThirdFifthSeventhDo}`firstThirdFifthSeventh`를 다시 작성하라.
