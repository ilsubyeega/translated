import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.FunctorApplicativeMonad"

#doc (Manual) "Applicative 계약(contract)" =>
%%%
tag := "applicative-laws"
%%%

{anchorName ApplicativeLaws}`Functor`, {anchorName ApplicativeLaws}`Monad`, 그리고 {anchorName SizedCreature}`BEq`, {anchorName MonstrousAssistantMore}`Hashable`를 구현하는 타입들이 그렇듯이, {anchorName ApplicativeLaws}`Applicative`에도 모든 인스턴스(instance)가 따라야 할 규칙(rule) 집합이 있다.

적용적 함자(applicative functor)가 따라야 할 규칙은 네 가지다.
1. 항등(identity)을 존중해야 하므로, {anchorTerm ApplicativeLaws}`pure id <*> v = v`
2. 함수 합성(function composition)을 존중해야 하므로, {anchorTerm ApplicativeLaws}`pure (· ∘ ·) <*> u <*> v <*> w = u <*> (v <*> w)`
3. 순수 연산(pure operation)을 순차화(sequencing)하는 것은 아무 일도 하지 않아야 하므로, {anchorTerm ApplicativeLaws}`pure f <*> pure x`{lit}` = `{anchorTerm ApplicativeLaws}`pure (f x)`
4. 순수 연산의 순서(ordering)는 중요하지 않아야 하므로, {anchorTerm ApplicativeLaws}`u <*> pure x = pure (fun f => f x) <*> u`

{anchorTerm ApplicativeOption}`Applicative Option` 인스턴스에 대해 이를 확인하려면, 먼저 {anchorName ApplicativeLaws}`pure`를 {anchorName ApplicativeOption}`some`으로 전개(expand)하면 된다.

첫 번째 규칙은 {anchorTerm ApplicativeOptionLaws1}`some id <*> v = v`라고 말한다.
{anchorName ApplicativeOption}`Option`에 대한 {anchorName fakeSeq}`seq` 정의에 따르면, 이는 {anchorTerm ApplicativeOptionLaws1}`id <$> v = v`와 같고, 이것은 이미 확인한 {anchorName ApplicativeLaws}`Functor` 규칙 가운데 하나다.

두 번째 규칙은 {anchorTerm ApplicativeOptionLaws2}`some (· ∘ ·) <*> u <*> v <*> w = u <*> (v <*> w)`라고 말한다.
{anchorName ApplicativeOptionLaws2}`u`, {anchorName ApplicativeOptionLaws2}`v`, {anchorName ApplicativeOptionLaws2}`w` 가운데 하나라도 {anchorName ApplicativeOption}`none`이면 양변 모두 {anchorName ApplicativeOption}`none`이므로 성질(property)은 성립한다.
{anchorName ApplicativeOptionLaws2}`u`가 {anchorTerm OptionHomomorphism1}`some f`, {anchorName ApplicativeOptionLaws2}`v`가 {anchorTerm OptionHomomorphism1}`some g`, {anchorName ApplicativeOptionLaws2}`w`가 {anchorTerm OptionHomomorphism1}`some x`라고 가정하면, 이것은 {anchorTerm OptionHomomorphism}`some (· ∘ ·) <*> some f <*> some g <*> some x = some f <*> (some g <*> some x)`라고 말하는 것과 동치다.
양변을 평가하면 같은 결과가 나온다.
```anchorEvalSteps OptionHomomorphism1
some (· ∘ ·) <*> some f <*> some g <*> some x
===>
some (f ∘ ·) <*> some g <*> some x
===>
some (f ∘ g) <*> some x
===>
some ((f ∘ g) x)
===>
some (f (g x))
```
```anchorEvalSteps OptionHomomorphism2
some f <*> (some g <*> some x)
===>
some f <*> (some (g x))
===>
some (f (g x))
```

세 번째 규칙은 {anchorName fakeSeq}`seq`의 정의로부터 직접 따라온다.
```anchorEvalSteps OptionPureSeq
some f <*> some x
===>
f <$> some x
===>
some (f x)
```

네 번째 경우에는, {anchorName ApplicativeLaws}`u`가 {anchorTerm OptionPureSeq}`some f`라고 가정하자. {anchorName AlternativeOption}`none`인 경우에는 등식의 양변 모두 {anchorName AlternativeOption}`none`이기 때문이다.
{anchorTerm OptionPureSeq}`some f <*> some x`는 직접 {anchorTerm OptionPureSeq}`some (f x)`로 평가되며, {anchorTerm OptionPureSeq2}`some (fun g => g x) <*> some f`도 마찬가지다.


# 모든 Applicative는 Functor다
%%%
tag := "applicatives-are-functors"
%%%

{anchorName ApplicativeMap}`Applicative`의 두 연산자만으로도 {anchorName ApplicativeMap}`map`을 정의하기에 충분하다.

```anchor ApplicativeMap
def map [Applicative f] (g : α → β) (x : f α) : f β :=
  pure g <*> x
```

하지만 이것을 {anchorName ApplicativeLaws}`Functor`를 구현하는 데 사용하려면, {anchorName ApplicativeLaws}`Applicative`의 계약이 {anchorName ApplicativeLaws}`Functor`의 계약을 보장해야 한다.
{anchorName ApplicativeLaws}`Functor`의 첫 번째 규칙은 {anchorTerm AppToFunTerms}`id <$> x = x`인데, 이는 {anchorName ApplicativeLaws}`Applicative`의 첫 번째 규칙에서 곧바로 따른다.
{anchorName ApplicativeLaws}`Functor`의 두 번째 규칙은 {anchorTerm AppToFunTerms}`map (f ∘ g) x = map f (map g x)`다.
여기서 {anchorName AppToFunTerms}`map`의 정의를 펼치면 {anchorTerm AppToFunTerms}`pure (f ∘ g) <*> x = pure f <*> (pure g <*> x)`가 된다.
순수 연산을 순차화하는 것은 아무 일도 하지 않는다는 규칙을 사용하면, 왼쪽 항은 {anchorTerm AppToFunTerms}`pure (· ∘ ·) <*> pure f <*> pure g <*> x`로 다시 쓸 수 있다.
이는 적용적 함자가 함수 합성을 존중한다는 규칙의 한 사례(instance)다.

이로써 {anchorName ApplicativeLaws}`Applicative`가 {anchorName ApplicativeLaws}`Functor`를 확장하도록 정의할 수 있으며, {anchorName ApplicativeExtendsFunctorOne}`map`의 기본 정의(default definition)는 {anchorName ApplicativeExtendsFunctorOne}`pure`와 {anchorName ApplicativeExtendsFunctorOne}`seq`로 주어질 수 있다.

```anchor ApplicativeExtendsFunctorOne
class Applicative (f : Type → Type) extends Functor f where
  pure : α → f α
  seq : f (α → β) → (Unit → f α) → f β
  map g x := seq (pure g) (fun () => x)
```

# 모든 Monad는 Applicative Functor다
%%%
tag :="monads-are-applicative"
%%%

{anchorName MonadExtends}`Monad`의 인스턴스는 이미 {anchorName MonadSeq}`pure` 구현을 요구한다.
여기에 {anchorName MonadExtends}`bind`를 더하면 {anchorName MonadSeq}`seq`를 정의하기에 충분하다.

```anchor MonadSeq
def seq [Monad m] (f : m (α → β)) (x : Unit → m α) : m β := do
  let g ← f
  let y ← x ()
  pure (g y)
```
다시 말해, {anchorName MonadSeq}`Monad` 계약(contract)이 {anchorName MonadExtends}`Applicative` 계약을 함의한다는 점을 확인하면, {anchorName MonadSeq}`Monad`가 {anchorName MonadExtends}`Applicative`를 확장할 때 이 정의를 {anchorTerm MonadExtends}`seq`의 기본 정의로 사용할 수 있다.

이 절의 나머지는 {anchorName MonadExtends}`bind`에 기반한 {anchorTerm MonadExtends}`seq` 구현이 실제로 {anchorName MonadExtends}`Applicative` 계약을 만족한다는 논증(argument)으로 이루어진다.
함수형 프로그래밍(functional programming)의 아름다운 점 가운데 하나는, 이런 종류의 논증을 {ref "evaluating"}[초기의 식 평가 절]에서 사용한 것과 같은 평가 규칙(evaluation rule)을 이용해 종이와 연필만으로 전개할 수 있다는 것이다.
이 논증을 읽으면서 연산의 의미(meaning)를 함께 생각해 보면 이해에 도움이 되기도 한다.

{kw}`do` 표기를 {lit}`>>=`의 명시적 사용(explicit use)으로 바꾸면 {anchorName MonadSeqDesugar}`Monad` 규칙을 적용하기 더 쉬워진다.

```anchor MonadSeqDesugar
def seq [Monad m] (f : m (α → β)) (x : Unit → m α) : m β := do
  f >>= fun g =>
  x () >>= fun y =>
  pure (g y)
```


이 정의가 항등(identity)을 존중하는지 확인하려면, {anchorTerm mSeqRespIdInit}`seq (pure id) (fun () => v) = v`를 확인하면 된다.
왼쪽 항은 {anchorTerm mSeqRespIdInit}`pure id >>= fun g => (fun () => v) () >>= fun y => pure (g y)`와 동치다.
가운데의 unit 함수(unit function)는 곧바로 제거할 수 있으므로, {anchorTerm mSeqRespIdInit}`pure id >>= fun g => v >>= fun y => pure (g y)`가 된다.
{anchorName mSeqRespIdInit}`pure`가 {anchorTerm mSeqRespIdInit}`>>=`의 왼쪽 항등(left identity)이라는 사실을 사용하면, 이는 {anchorTerm mSeqRespIdInit}`v >>= fun y => pure (id y)`와 같고, 다시 {anchorTerm mSeqRespIdInit}`v >>= fun y => pure y`가 된다.
{anchorTerm mSeqRespIdInit}`fun x => f x`는 {anchorName mSeqRespIdInit}`f`와 같으므로, 이는 {anchorTerm mSeqRespIdInit}`v >>= pure`와 같다. 마지막으로 {anchorName mSeqRespIdInit}`pure`가 {anchorTerm mSeqRespIdInit}`>>=`의 오른쪽 항등(right identity)이라는 사실을 이용하면 {anchorName mSeqRespIdInit}`v`를 얻는다.

이런 비형식적 추론(informal reasoning)은 약간의 재형식화(reformatting)를 통해 더 읽기 쉽게 만들 수 있다.
다음 표(chart)에서 “{lit}`EXPR1 ={ REASON }= EXPR2`”는 “{lit}`REASON` 때문에 {lit}`EXPR1`은 {lit}`EXPR2`와 같다”라고 읽으면 된다.

```anchorEqSteps mSeqRespId
pure id >>= fun g => v >>= fun y => pure (g y)
={
/-- `pure`는 `>>=`의 왼쪽 항등(left identity)이다 -/
by simp [LawfulMonad.pure_bind]
}=
v >>= fun y => pure (id y)
={
/-- `id` 호출을 줄인다 -/
}=
v >>= fun y => pure y
={
/-- `fun x => f x`는 `f`와 같다 -/
by
  have {α β } {f : α → β} : (fun x => f x) = (f) := rfl
  rfl
}=
v >>= pure
={
/-- `pure`는 `>>=`의 오른쪽 항등(right identity)이다 -/
by simp
}=
v
```



함수 합성(function composition)을 존중하는지 확인하려면, {anchorTerm ApplicativeLaws}`pure (· ∘ ·) <*> u <*> v <*> w = u <*> (v <*> w)`를 확인하면 된다.
첫 번째 단계는 {lit}`<*>`를 {anchorName MonadSeqDesugar}`seq`의 이 정의로 바꾸는 것이다.
그 다음에는 {anchorName ApplicativeLaws}`Monad` 계약의 항등(identity) 규칙과 결합법칙(associativity) 규칙을 사용하는 (다소 긴) 단계열(series of steps)만으로 양쪽을 서로 바꿔 갈 수 있다.
```anchorEqSteps mSeqRespComp
seq (seq (seq (pure (· ∘ ·)) (fun _ => u))
      (fun _ => v))
  (fun _ => w)
={
/-- `seq`의 정의 -/
}=
((pure (· ∘ ·) >>= fun f =>
   u >>= fun x =>
   pure (f x)) >>= fun g =>
  v >>= fun y =>
  pure (g y)) >>= fun h =>
 w >>= fun z =>
 pure (h z)
={
/-- `pure`는 `>>=`의 왼쪽 항등(left identity)이다 -/
by simp only [LawfulMonad.pure_bind]
}=
((u >>= fun x =>
   pure (x ∘ ·)) >>= fun g =>
   v >>= fun y =>
  pure (g y)) >>= fun h =>
 w >>= fun z =>
 pure (h z)
={
/-- 명료성을 위한 괄호 삽입 -/
}=
((u >>= fun x =>
   pure (x ∘ ·)) >>= (fun g =>
   v >>= fun y =>
  pure (g y))) >>= fun h =>
 w >>= fun z =>
 pure (h z)
={
/-- `>>=`의 결합법칙(associativity) -/
by simp only [LawfulMonad.bind_assoc]
}=
(u >>= fun x =>
  pure (x ∘ ·) >>= fun g =>
 v  >>= fun y => pure (g y)) >>= fun h =>
 w >>= fun z =>
 pure (h z)
={
/-- `pure`는 `>>=`의 왼쪽 항등이다 -/
by simp only [LawfulMonad.pure_bind]
}=
(u >>= fun x =>
  v >>= fun y =>
  pure (x ∘ y)) >>= fun h =>
 w >>= fun z =>
 pure (h z)
={
/-- `>>=`의 결합법칙 -/
by simp only [LawfulMonad.bind_assoc]
}=
u >>= fun x =>
v >>= fun y =>
pure (x ∘ y) >>= fun h =>
w >>= fun z =>
pure (h z)
={
/-- `pure`는 `>>=`의 왼쪽 항등이다 -/
by simp [bind_pure_comp]; rfl
}=
u >>= fun x =>
v >>= fun y =>
w >>= fun z =>
pure ((x ∘ y) z)
={
/-- 함수 합성(function composition)의 정의 -/
}=
u >>= fun x =>
v >>= fun y =>
w >>= fun z =>
pure (x (y z))
={
/--
이제 거꾸로 움직이기 시작할 차례다!
`pure`는 `>>=`의 왼쪽 항등이다.
-/
by simp
}=
u >>= fun x =>
v >>= fun y =>
w >>= fun z =>
pure (y z) >>= fun q =>
pure (x q)
={
/-- `>>=`의 결합법칙 -/
by simp
}=
u >>= fun x =>
v >>= fun y =>
 (w >>= fun p =>
  pure (y p)) >>= fun q =>
 pure (x q)
={
/-- `>>=`의 결합법칙 -/
by simp
}=
u >>= fun x =>
 (v >>= fun y =>
  w >>= fun q =>
  pure (y q)) >>= fun z =>
 pure (x z)
={
/-- 여기에는 `seq`의 정의도 포함된다 -/
}=
u >>= fun x =>
seq v (fun () => w) >>= fun q =>
pure (x q)
={
/-- 여기에도 `seq`의 정의가 포함된다 -/
}=
seq u (fun () => seq v (fun () => w))
```


순수 연산을 순차화하는 것이 아무 일도 하지 않는다는 점을 확인하려면 다음과 같다.
```anchorEqSteps mSeqPureNoOp
seq (pure f) (fun () => pure x)
={
/-- `seq`를 그 정의로 치환 -/
}=
pure f >>= fun g =>
pure x >>= fun y =>
pure (g y)
={
/-- `pure`는 `>>=`의 왼쪽 항등이다 -/
by simp
}=
pure f >>= fun g =>
pure (g x)
={
/-- `pure`는 `>>=`의 왼쪽 항등이다 -/
by simp
}=
pure (f x)
```


마지막으로, 순수 연산의 순서가 중요하지 않다는 점을 확인하려면 다음과 같다.
```anchorEqSteps mSeqPureNoOrder
seq u (fun () => pure x)
={
/-- `seq`의 정의 -/
}=
u >>= fun f =>
pure x >>= fun y =>
pure (f y)
={
/-- `pure`는 `>>=`의 왼쪽 항등이다 -/
by simp
}=
u >>= fun f =>
pure (f x)
={
/-- 규칙과 맞도록, 한 식을 동치인 다른 식으로 영리하게 바꾼다 -/
}=
u >>= fun f =>
pure ((fun g => g x) f)
={
/-- `pure`는 `>>=`의 왼쪽 항등이다 -/
by simp [LawfulMonad.pure_bind]
}=
pure (fun g => g x) >>= fun h =>
u >>= fun f =>
pure (h f)
={
/-- `seq`의 정의 -/
}=
seq (pure (fun f => f x)) (fun () => u)
```


이로써 {anchorName ApplicativeLaws}`Monad`가 {anchorName ApplicativeLaws}`Applicative`를 확장하도록 정의할 수 있으며, {anchorTerm MonadExtends}`seq`의 기본 정의는 다음과 같다.

```anchor MonadExtends
class Monad (m : Type → Type) extends Applicative m where
  bind : m α → (α → m β) → m β
  seq f x :=
    bind f fun g =>
    bind (x ()) fun y =>
    pure (g y)
```
{anchorName MonadExtends}`Applicative` 자체의 {anchorTerm ApplicativeExtendsFunctorOne}`map` 기본 정의 덕분에, 모든 {anchorName MonadExtends}`Monad` 인스턴스는 {anchorName MonadExtends}`Applicative` 및 {anchorName ApplicativeExtendsFunctorOne}`Functor` 인스턴스도 자동으로 생성한다.

# 추가 요구 사항(additional stipulations)
%%%
tag := "additional-stipulations"
%%%

각 타입 클래스(type class)에 연결된 개별 계약(individual contract)을 따르는 것에 더해, {anchorName ApplicativeLaws}`Functor`, {anchorName ApplicativeLaws}`Applicative`, {anchorName ApplicativeLaws}`Monad`의 결합 구현(combined implementation)은 이러한 기본 구현(default implementation)과 동등하게 작동해야 한다.
다르게 말하면, {anchorName ApplicativeLaws}`Applicative`와 {anchorName ApplicativeLaws}`Monad` 인스턴스를 둘 다 제공하는 타입은, {anchorName MonadSeq}`Monad` 인스턴스가 기본적으로 생성하는 버전과 다르게 동작하는 {anchorTerm MonadExtends}`seq` 구현을 가져서는 안 된다.
이는 다형적 함수(polymorphic function)를 리팩터링(refactor)하면서 {lit}`>>=`의 사용을 동등한 {lit}`<*>` 사용으로 바꾸거나, {lit}`<*>`의 사용을 동등한 {lit}`>>=` 사용으로 바꿀 수 있기 때문에 중요하다.
이런 리팩터링은 해당 코드를 사용하는 프로그램의 의미(meaning)를 바꾸어서는 안 된다.

이 규칙은 왜 {anchorName ValidateAndThen}`Validate.andThen`을 {anchorName ApplicativeLaws}`Monad` 인스턴스의 {anchorName MonadExtends}`bind` 구현에 사용하면 안 되는지를 설명해 준다.
그 자체만 놓고 보면, 이는 모나드 계약을 만족한다.
하지만 이것을 사용해 {anchorTerm MonadExtends}`seq`를 구현하면, 그 동작은 {anchorTerm MonadExtends}`seq` 자체와 동등하지 않다.
어디서 차이가 나는지 보려면, 둘 다 오류를 반환하는 두 계산(computation)의 예를 생각해 보자.
하나는 함수(function)를 검증하면서 생긴 오류(이는 함수의 앞선 인수(argument)를 검증하다 생긴 것일 수도 있다)이고, 다른 하나는 인수를 검증하면서 생긴 오류인 예로 시작하자.

```anchor counterexample
def notFun : Validate String (Nat → String) :=
  .errors { head := "First error", tail := [] }

def notArg : Validate String Nat :=
  .errors { head := "Second error", tail := [] }
```

{anchorName Validate}`Validate`의 {anchorName ApplicativeValidate}`Applicative` 인스턴스에서 온 {lit}`<*>` 버전으로 이 둘을 결합하면, 두 오류가 모두 사용자에게 보고된다.
```anchorEvalSteps realSeq
notFun <*> notArg
===>
match notFun with
| .ok g => g <$> notArg
| .errors errs =>
  match notArg with
  | .ok _ => .errors errs
  | .errors errs' => .errors (errs ++ errs')
===>
match notArg with
| .ok _ =>
  .errors { head := "First error", tail := [] }
| .errors errs' =>
  .errors ({ head := "First error", tail := [] } ++ errs')
===>
.errors
  ({ head := "First error", tail := [] } ++
   { head := "Second error", tail := []})
===>
.errors {
  head := "First error",
  tail := ["Second error"]
}
```

{anchorName MonadSeqDesugar}`seq`의 {lit}`>>=` 기반 구현을, 여기서는 {anchorName fakeSeq}`andThen`으로 다시 쓴 버전으로 사용하면, 첫 번째 오류만 남는다.
```anchorEvalSteps fakeSeq
seq notFun (fun () => notArg)
===>
notFun.andThen fun g =>
notArg.andThen fun y =>
pure (g y)
===>
match notFun with
| .errors errs => .errors errs
| .ok val =>
  (fun g =>
    notArg.andThen fun y =>
    pure (g y)) val
===>
.errors { head := "First error", tail := [] }
```
