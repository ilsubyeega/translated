import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.ProgramsProofs.TCO"

#doc (Manual) "동등성(Equivalence) 증명하기" =>
%%%
tag := "proving-tail-rec-equiv"
%%%

꼬리 재귀(tail recursion)와 누산기(accumulator)를 사용하도록 다시 작성된 프로그램은 원래 프로그램과 겉모습이 꽤 달라질 수 있다.
원래의 재귀 함수(recursive function)는 대개 이해하기가 훨씬 쉽지만, 실행 시점(run time)에 스택(stack)을 고갈시킬 위험이 있다.
프로그램의 두 버전을 예제로 시험해 단순한 버그를 배제한 뒤에는, 증명(proof)을 사용해 두 프로그램이 동등하다는 사실을 한 번에 확정할 수 있다.

# {lit}`sum`이 같음을 증명하기
%%%
tag := "proving-sum-equal"
%%%

{lit}`sum`의 두 버전이 같음을 증명하려면, 먼저 자리만 잡아 둔 증명(stub proof)과 함께 정리(theorem) 문장을 쓴다.
```anchor sumEq0
theorem non_tail_sum_eq_tail_sum : NonTail.sum = Tail.sum := by
  skip
```
예상대로 Lean은 아직 해결되지 않은 목표를 보여 준다.
```anchorError sumEq0
해결되지 않은 목표(unsolved goals)
⊢ NonTail.sum = Tail.sum
```

여기서는 {anchorName sumEq0}`NonTail.sum`과 {anchorName sumEq0}`Tail.sum`이 정의상(definitional equality) 같지 않으므로 {kw}`rfl` 전술을 적용할 수 없다.
하지만 함수(function)는 정의상 동등성 이외의 방식으로도 같을 수 있다.
같은 입력(input)에 대해 같은 출력(output)을 낸다는 것을 보임으로써 두 함수가 같음을 증명할 수도 있다.
즉, 모든 가능한 입력 $`x`에 대해 $`f(x) = g(x)`를 증명하면 $`f = g`를 증명할 수 있다.
이 원리를 _함수 외연성(function extensionality)_ 이라고 한다.
{anchorName sumEq0}`NonTail.sum`이 {anchorName sumEq0}`Tail.sum`과 같은 이유가 바로 이것이다. 둘 다 숫자 리스트를 더하기 때문이다.

Lean의 전술 언어(tactic language)에서는 함수 외연성을 {anchorTerm sumEq1}`funext`로 호출하며, 뒤에는 임의의 인수에 붙일 이름을 적는다.
그러면 이 임의의 인수가 문맥(context)에 가정으로 추가되고, 목표(goal)는 두 함수를 그 인수에 적용했을 때 결과가 같음을 증명하라는 형태로 바뀐다.
```anchor sumEq1
theorem non_tail_sum_eq_tail_sum : NonTail.sum = Tail.sum := by
  funext xs
```
```anchorError sumEq1
해결되지 않은 목표(unsolved goals)
case h
xs : List Nat
⊢ NonTail.sum xs = Tail.sum xs
```

이 목표는 인수 {anchorName sumEq1}`xs`에 대한 귀납법(induction)으로 증명할 수 있다.
두 {lit}`sum` 함수는 빈 리스트에 적용되면 모두 {anchorTerm TailSum}`0`을 돌려주므로 이것이 기저 사례(base case)다.
입력 리스트 앞에 숫자를 하나 더하면 두 함수 모두 그 숫자를 결과에 더하므로 이것이 귀납 단계(induction step)가 된다.
{anchorTerm sumEq2a}`induction` 전술을 호출하면 목표가 둘 생긴다.
```anchor sumEq2a
theorem non_tail_sum_eq_tail_sum : NonTail.sum = Tail.sum := by
  funext xs
  induction xs with
  | nil => skip
  | cons y ys ih => skip
```
```anchorError sumEq2a
해결되지 않은 목표(unsolved goals)
case h.nil
⊢ NonTail.sum [] = Tail.sum []
```
```anchorError sumEq2b
해결되지 않은 목표(unsolved goals)
case h.cons
y : Nat
ys : List Nat
ih : NonTail.sum ys = Tail.sum ys
⊢ NonTail.sum (y :: ys) = Tail.sum (y :: ys)
```

{anchorName sumEq3}`nil`에 대한 기저 사례는, 두 함수가 빈 리스트를 받으면 모두 {anchorTerm TailSum}`0`을 돌려주기 때문에 {anchorTerm sumEq3}`rfl`로 해결할 수 있다.
```anchor sumEq3
theorem non_tail_sum_eq_tail_sum : NonTail.sum = Tail.sum := by
  funext xs
  induction xs with
  | nil => rfl
  | cons y ys ih => skip
```

귀납 단계(induction step)를 해결하는 첫 단계는 목표를 단순화하는 것이다. {anchorTerm sumEq4}`simp`에게 {anchorName sumEq4}`NonTail.sum`과 {anchorName sumEq4}`Tail.sum`을 전개하라고 시킨다.
```anchor sumEq4
theorem non_tail_sum_eq_tail_sum : NonTail.sum = Tail.sum := by
  funext xs
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    simp [NonTail.sum, Tail.sum]
```
```anchorError sumEq4
해결되지 않은 목표(unsolved goals)
case h.cons
y : Nat
ys : List Nat
ih : NonTail.sum ys = Tail.sum ys
⊢ y + NonTail.sum ys = Tail.sumHelper 0 (y :: ys)
```
{anchorName sumEq5}`Tail.sum`을 전개하면 그것이 즉시 {anchorName sumEq5}`Tail.sumHelper`에 위임한다는 사실이 드러났으므로, 이것도 함께 단순화해야 한다.
```anchor sumEq5
theorem non_tail_sum_eq_tail_sum : NonTail.sum = Tail.sum := by
  funext xs
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    simp [NonTail.sum, Tail.sum, Tail.sumHelper]
```
그 결과 목표에서는 {anchorName TailSum}`sumHelper`가 계산을 한 단계 진행하여 누산기에 {anchorName sumEq5}`y`를 더했다.
```anchorError sumEq5
해결되지 않은 목표(unsolved goals)
case h.cons
y : Nat
ys : List Nat
ih : NonTail.sum ys = Tail.sum ys
⊢ y + NonTail.sum ys = Tail.sumHelper y ys
```
귀납 가설(induction hypothesis)로 재작성(rewrite)하면 목표에서 {anchorName sumEq6}`NonTail.sum`이 모두 사라진다.
```anchor sumEq6
theorem non_tail_sum_eq_tail_sum : NonTail.sum = Tail.sum := by
  funext xs
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    simp [NonTail.sum, Tail.sum, Tail.sumHelper]
    rw [ih]
```
```anchorError sumEq6
해결되지 않은 목표(unsolved goals)
case h.cons
y : Nat
ys : List Nat
ih : NonTail.sum ys = Tail.sum ys
⊢ y + Tail.sum ys = Tail.sumHelper y ys
```
이 새로운 목표는 어떤 수를 리스트의 합에 더하는 것이, {anchorName TailSum}`sumHelper`에서 그 수를 초기 누산기(initial accumulator)로 주는 것과 같다고 말한다.
명확성을 위해 이 새 목표를 별도의 정리로 증명할 수 있다.
```anchor sumEqHelperBad0
theorem helper_add_sum_accum (xs : List Nat) (n : Nat) :
    n + Tail.sum xs = Tail.sumHelper n xs := by
  skip
```
```anchorError sumEqHelperBad0
해결되지 않은 목표(unsolved goals)
xs : List Nat
n : Nat
⊢ n + Tail.sum xs = Tail.sumHelper n xs
```
여기서도 다시 귀납법을 사용하며, 기저 사례는 {anchorTerm sumEqHelperBad1}`rfl`로 끝난다.
```anchor sumEqHelperBad1
theorem helper_add_sum_accum (xs : List Nat) (n : Nat) :
    n + Tail.sum xs = Tail.sumHelper n xs := by
  induction xs with
  | nil => rfl
  | cons y ys ih => skip
```
```anchorError sumEqHelperBad1
해결되지 않은 목표(unsolved goals)
case cons
n y : Nat
ys : List Nat
ih : n + Tail.sum ys = Tail.sumHelper n ys
⊢ n + Tail.sum (y :: ys) = Tail.sumHelper n (y :: ys)
```
이것은 귀납 단계이므로, 목표를 귀납 가설 {anchorName sumEqHelperBad2}`ih`와 맞아떨어질 때까지 단순화해야 한다.
{anchorName sumEqHelperBad2}`Tail.sum`과 {anchorName sumEqHelperBad2}`Tail.sumHelper`의 정의를 사용해 단순화하면 다음과 같다.
```anchor sumEqHelperBad2
theorem helper_add_sum_accum (xs : List Nat) (n : Nat) :
    n + Tail.sum xs = Tail.sumHelper n xs := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    simp [Tail.sum, Tail.sumHelper]
```
```anchorError sumEqHelperBad2
해결되지 않은 목표(unsolved goals)
case cons
n y : Nat
ys : List Nat
ih : n + Tail.sum ys = Tail.sumHelper n ys
⊢ n + Tail.sumHelper y ys = Tail.sumHelper (y + n) ys
```
이상적으로는 귀납 가설을 사용해 {lit}`Tail.sumHelper (y + n) ys`를 치환할 수 있어야 하지만, 실제로는 형태가 맞지 않는다.
귀납 가설은 {lit}`Tail.sumHelper n ys`에 대해서만 사용할 수 있고, {lit}`Tail.sumHelper (y + n) ys`에는 적용할 수 없다.
다시 말해 이 증명은 여기서 막힌다.

# 두 번째 시도
%%%
tag := "proving-sum-equal-again"
%%%

증명을 억지로 밀고 나가기보다, 한 걸음 물러나서 생각해 볼 때다.
왜 꼬리 재귀 버전의 함수가 비꼬리 재귀 버전과 같은가?
핵심적으로 말하면, 리스트의 각 원소마다 누산기는 원래 재귀 결과에 더해졌을 값만큼 증가한다.
이 통찰을 사용하면 우아한 증명을 쓸 수 있다.
결정적으로, 귀납 가설을 _어떤_ 누산기 값에 대해서도 적용할 수 있도록 귀납 증명을 세팅해야 한다.

앞선 시도를 버리고, 그 통찰을 다음과 같은 진술로 옮길 수 있다.
```anchor nonTailEqHelper0
theorem non_tail_sum_eq_helper_accum (xs : List Nat) :
    (n : Nat) → n + NonTail.sum xs = Tail.sumHelper n xs := by
  skip
```
이 진술에서 {anchorName nonTailEqHelper0}`n`이 콜론 뒤의 타입 일부라는 점이 매우 중요하다.
그러면 목표는 {lit}`∀ (n : Nat)`로 시작하게 되는데, 이는 “모든 {lit}`n`에 대해”라는 뜻이다.
```anchorError nonTailEqHelper0
해결되지 않은 목표(unsolved goals)
xs : List Nat
⊢ ∀ (n : Nat), n + NonTail.sum xs = Tail.sumHelper n xs
```
{kw}`induction` 전술을 사용하면 목표들에도 이 “모든” 진술이 그대로 포함된다.
```anchor nonTailEqHelper1a
theorem non_tail_sum_eq_helper_accum (xs : List Nat) :
    (n : Nat) → n + NonTail.sum xs = Tail.sumHelper n xs := by
  induction xs with
  | nil => skip
  | cons y ys ih => skip
```
{anchorName nonTailEqHelper1a}`nil` 경우의 목표는 다음과 같다.
```anchorError nonTailEqHelper1a
해결되지 않은 목표(unsolved goals)
case nil
⊢ ∀ (n : Nat), n + NonTail.sum [] = Tail.sumHelper n []
```
{anchorName nonTailEqHelper1a}`cons`에 대한 귀납 단계에서는 귀납 가설과 구체적 목표 양쪽에 모두 “모든 {lit}`n`에 대해”가 포함된다.
```anchorError nonTailEqHelper1b
해결되지 않은 목표(unsolved goals)
case cons
y : Nat
ys : List Nat
ih : ∀ (n : Nat), n + NonTail.sum ys = Tail.sumHelper n ys
⊢ ∀ (n : Nat), n + NonTail.sum (y :: ys) = Tail.sumHelper n (y :: ys)
```
즉, 목표는 더 어렵게 보이지만, 그에 비례해서 귀납 가설은 훨씬 더 유용해진다.

“모든 $`x`에 대해”로 시작하는 수학적 명제의 증명은 보통 임의의 $`x`를 하나 택해 그에 대해 진술을 증명하는 방식으로 진행한다.
여기서 “임의의”란 $`x`에 대해 추가 성질을 전혀 가정하지 않는다는 뜻이므로, 결과 진술은 _어떤_ $`x`에 대해서도 성립한다.
Lean에서 “모든” 진술은 의존 함수(dependent function)다. 어떤 구체적 값에 적용하더라도 그 명제의 증거를 돌려준다.
마찬가지로 임의의 $`x`를 하나 고르는 과정은 {lit}`fun x => ...`를 쓰는 것과 같다.
전술 언어에서 임의의 $`x`를 선택하는 과정은 {kw}`intro` 전술로 수행되며, 전술 스크립트가 끝나면 Lean이 뒤에서 자동으로 함수를 구성한다.
{kw}`intro` 전술에는 이 임의의 값에 붙일 이름을 주어야 한다.

{anchorName nonTailEqHelper2}`nil` 경우에서 {kw}`intro`를 사용하면, 목표 앞의 {lit}`∀ (n : Nat),`가 사라지고 문맥에 {lit}`n : Nat`라는 가정이 추가된다.
```anchor nonTailEqHelper2
theorem non_tail_sum_eq_helper_accum (xs : List Nat) :
    (n : Nat) → n + NonTail.sum xs = Tail.sumHelper n xs := by
  induction xs with
  | nil => intro n
  | cons y ys ih => skip
```
```anchorError nonTailEqHelper2
해결되지 않은 목표(unsolved goals)
case nil
n : Nat
⊢ n + NonTail.sum [] = Tail.sumHelper n []
```
이 명제적 동등성(propositional equality)의 양변은 모두 정의상 {anchorName nonTailEqHelper3}`n`과 같으므로, {anchorTerm nonTailEqHelper3}`rfl`이면 충분하다.
```anchor nonTailEqHelper3
theorem non_tail_sum_eq_helper_accum (xs : List Nat) :
    (n : Nat) → n + NonTail.sum xs = Tail.sumHelper n xs := by
  induction xs with
  | nil =>
    intro n
    rfl
  | cons y ys ih => skip
```
{anchorName nonTailEqHelper3}`cons` 목표에도 역시 “모든”이 들어 있다.
```anchorError nonTailEqHelper3
해결되지 않은 목표(unsolved goals)
case cons
y : Nat
ys : List Nat
ih : ∀ (n : Nat), n + NonTail.sum ys = Tail.sumHelper n ys
⊢ ∀ (n : Nat), n + NonTail.sum (y :: ys) = Tail.sumHelper n (y :: ys)
```
이는 {kw}`intro`를 사용하라는 신호다.
```anchor nonTailEqHelper4
theorem non_tail_sum_eq_helper_accum (xs : List Nat) :
    (n : Nat) → n + NonTail.sum xs = Tail.sumHelper n xs := by
  induction xs with
  | nil =>
    intro n
    rfl
  | cons y ys ih =>
    intro n
```
```anchorError nonTailEqHelper4
해결되지 않은 목표(unsolved goals)
case cons
y : Nat
ys : List Nat
ih : ∀ (n : Nat), n + NonTail.sum ys = Tail.sumHelper n ys
n : Nat
⊢ n + NonTail.sum (y :: ys) = Tail.sumHelper n (y :: ys)
```
이제 목표에는 {lit}`y :: ys`에 적용된 {anchorName nonTailEqHelper5}`NonTail.sum`과 {anchorName nonTailEqHelper5}`Tail.sumHelper`가 모두 들어 있다.
단순화기를 사용하면 다음 단계가 더 분명해진다.
```anchor nonTailEqHelper5
theorem non_tail_sum_eq_helper_accum (xs : List Nat) :
    (n : Nat) → n + NonTail.sum xs = Tail.sumHelper n xs := by
  induction xs with
  | nil =>
    intro n
    rfl
  | cons y ys ih =>
    intro n
    simp [NonTail.sum, Tail.sumHelper]
```
```anchorError nonTailEqHelper5
해결되지 않은 목표(unsolved goals)
case cons
y : Nat
ys : List Nat
ih : ∀ (n : Nat), n + NonTail.sum ys = Tail.sumHelper n ys
n : Nat
⊢ n + (y + NonTail.sum ys) = Tail.sumHelper (y + n) ys
```
이 목표는 귀납 가설과 아주 비슷하다.
하지만 정확히 맞지 않는 점이 두 가지 있다.
 * 등식의 왼쪽이 {lit}`n + (y + NonTail.sum ys)`인데, 귀납 가설이 쓰이려면 어떤 수가 {lit}`NonTail.sum ys`에 더해진 형태여야 한다.
   즉, 이 목표는 덧셈의 결합법칙(associativity)을 이용해 {lit}`(n + y) + NonTail.sum ys`로 다시 써야 한다.
 * 왼쪽을 그렇게 바꾸고 나면, 오른쪽의 누산기 인수(accumulator argument)는 {lit}`y + n`이 아니라 {lit}`n + y`여야 귀납 가설과 맞는다.
   이 재작성은 덧셈의 교환법칙(commutativity)으로 정당화된다.

덧셈의 결합법칙과 교환법칙은 이미 Lean 표준 라이브러리(standard library)에서 증명되어 있다.
결합법칙의 증명 이름은 {anchorTerm NatAddAssoc}`Nat.add_assoc`이며, 타입은 {anchorTerm NatAddAssoc}`(n m k : Nat) → (n + m) + k = n + (m + k)`다.
교환법칙의 증명 이름은 {anchorTerm NatAddComm}`Nat.add_comm`이고, 타입은 {anchorTerm NatAddComm}`(n m : Nat) → n + m = m + n`이다.
보통 {kw}`rw` 전술에는 타입이 등식인 식(expression)을 준다.
하지만 인수의 타입이 등식을 반환하는 의존 함수(dependent function)라면, 전술은 그 함수에 어떤 인수를 주면 목표 안의 무언가와 맞는 등식이 되는지 추론하려 한다.
결합법칙을 적용할 자리는 하나뿐이지만, {anchorTerm NatAddAssoc}`(n + m) + k = n + (m + k)`에서 목표와 맞는 쪽이 오른쪽이므로 재작성 방향은 뒤집어야 한다.
```anchor nonTailEqHelper6
theorem non_tail_sum_eq_helper_accum (xs : List Nat) :
    (n : Nat) → n + NonTail.sum xs = Tail.sumHelper n xs := by
  induction xs with
  | nil =>
    intro n
    rfl
  | cons y ys ih =>
    intro n
    simp [NonTail.sum, Tail.sumHelper]
    rw [←Nat.add_assoc]
```
```anchorError nonTailEqHelper6
해결되지 않은 목표(unsolved goals)
case cons
y : Nat
ys : List Nat
ih : ∀ (n : Nat), n + NonTail.sum ys = Tail.sumHelper n ys
n : Nat
⊢ n + y + NonTail.sum ys = Tail.sumHelper (y + n) ys
```
하지만 여기서 {anchorTerm nonTailEqHelper7}`rw [Nat.add_comm]`를 직접 쓰면 원하지 않는 결과가 나온다.
{kw}`rw` 전술이 재작성할 위치를 잘못 추측해, 의도하지 않은 목표를 만들어 버린다.
```anchor nonTailEqHelper7
theorem non_tail_sum_eq_helper_accum (xs : List Nat) :
    (n : Nat) → n + NonTail.sum xs = Tail.sumHelper n xs := by
  induction xs with
  | nil =>
    intro n
    rfl
  | cons y ys ih =>
    intro n
    simp [NonTail.sum, Tail.sumHelper]
    rw [←Nat.add_assoc]
    rw [Nat.add_comm]
```
```anchorError nonTailEqHelper7
해결되지 않은 목표(unsolved goals)
case cons
y : Nat
ys : List Nat
ih : ∀ (n : Nat), n + NonTail.sum ys = Tail.sumHelper n ys
n : Nat
⊢ NonTail.sum ys + (n + y) = Tail.sumHelper (y + n) ys
```
이 문제는 {anchorName nonTailEqHelper8}`Nat.add_comm`에 {anchorName nonTailEqHelper8}`y`와 {anchorName nonTailEqHelper8}`n`을 인수로 명시적으로 제공하면 해결된다.
```anchor nonTailEqHelper8
theorem non_tail_sum_eq_helper_accum (xs : List Nat) :
    (n : Nat) → n + NonTail.sum xs = Tail.sumHelper n xs := by
  induction xs with
  | nil =>
    intro n
    rfl
  | cons y ys ih =>
    intro n
    simp [NonTail.sum, Tail.sumHelper]
    rw [←Nat.add_assoc]
    rw [Nat.add_comm y n]
```
```anchorError nonTailEqHelper8
해결되지 않은 목표(unsolved goals)
case cons
y : Nat
ys : List Nat
ih : ∀ (n : Nat), n + NonTail.sum ys = Tail.sumHelper n ys
n : Nat
⊢ n + y + NonTail.sum ys = Tail.sumHelper (n + y) ys
```
이제 목표는 귀납 가설과 정확히 맞는다.
특히 귀납 가설의 타입은 의존 함수 타입이다.
{anchorName nonTailEqHelperDone}`ih`에 {anchorTerm nonTailEqHelperDone}`n + y`를 적용하면 정확히 원하는 타입을 얻는다.
{kw}`exact` 전술은 인수가 목표와 _정확히_ 같은 타입을 가질 때 그 목표를 끝낸다.

```anchor nonTailEqHelperDone
theorem non_tail_sum_eq_helper_accum (xs : List Nat) :
    (n : Nat) → n + NonTail.sum xs = Tail.sumHelper n xs := by
  induction xs with
  | nil => intro n; rfl
  | cons y ys ih =>
    intro n
    simp [NonTail.sum, Tail.sumHelper]
    rw [←Nat.add_assoc]
    rw [Nat.add_comm y n]
    exact ih (n + y)
```

실제 증명에서는 목표를 이 보조 정리(helper theorem)의 타입과 맞추기 위해 조금만 더 작업하면 된다.
첫 단계는 여전히 함수 외연성(function extensionality)을 호출하는 것이다.
```anchor nonTailEqReal0
theorem non_tail_sum_eq_tail_sum : NonTail.sum = Tail.sum := by
  funext xs
```
```anchorError nonTailEqReal0
해결되지 않은 목표(unsolved goals)
case h
xs : List Nat
⊢ NonTail.sum xs = Tail.sum xs
```
다음 단계는 {anchorName nonTailEqReal1}`Tail.sum`을 전개해 {anchorName TailSum}`Tail.sumHelper`를 드러내는 것이다.
```anchor nonTailEqReal1
theorem non_tail_sum_eq_tail_sum : NonTail.sum = Tail.sum := by
  funext xs
  simp [Tail.sum]
```
```anchorError nonTailEqReal1
해결되지 않은 목표(unsolved goals)
case h
xs : List Nat
⊢ NonTail.sum xs = Tail.sumHelper 0 xs
```
이제 타입은 거의 맞는다.
하지만 보조 정리 쪽 왼편에는 더해지는 항이 하나 더 있다.
즉, 현재 목표는 {lit}`NonTail.sum xs = Tail.sumHelper 0 xs`인데, {anchorName nonTailEqHelper0}`non_tail_sum_eq_helper_accum`에 {anchorName nonTailEqReal2}`xs`와 {anchorTerm NatZeroAdd}`0`을 적용하면 {lit}`0 + NonTail.sum xs = Tail.sumHelper 0 xs`라는 타입이 나온다.
또 다른 표준 라이브러리 증명인 {anchorTerm NatZeroAdd}`Nat.zero_add`의 타입은 {anchorTerm NatZeroAdd}`(n : Nat) → 0 + n = n`이다.
이를 {anchorTerm nonTailEqReal2}`NonTail.sum xs`에 적용하면 {anchorTerm NatZeroAddApplied}`0 + NonTail.sum xs = NonTail.sum xs`라는 타입의 식을 얻으므로, 이를 오른쪽에서 왼쪽으로 재작성하면 원하는 목표가 된다.
```anchor nonTailEqReal2
theorem non_tail_sum_eq_tail_sum : NonTail.sum = Tail.sum := by
  funext xs
  simp [Tail.sum]
  rw [←Nat.zero_add (NonTail.sum xs)]
```
```anchorError nonTailEqReal2
해결되지 않은 목표(unsolved goals)
case h
xs : List Nat
⊢ 0 + NonTail.sum xs = Tail.sumHelper 0 xs
```
마지막으로 이 보조 정리를 사용해 증명을 끝낼 수 있다.

```anchor nonTailEqRealDone
theorem non_tail_sum_eq_tail_sum : NonTail.sum = Tail.sum := by
  funext xs
  simp [Tail.sum]
  rw [←Nat.zero_add (NonTail.sum xs)]
  exact non_tail_sum_eq_helper_accum xs 0
```

이 증명은 누산기를 전달하는 꼬리 재귀 함수가 비꼬리 재귀 버전과 같음을 증명할 때 사용할 수 있는 일반적인 패턴(pattern)을 보여 준다.
첫 단계는 시작 누산기(starting accumulator) 인수와 최종 결과(final result) 사이의 관계를 찾아내는 것이다.
예를 들어 {anchorName TailSum}`Tail.sumHelper`를 누산기 {anchorName accum_stmt}`n`으로 시작하면 최종 합이 {anchorName accum_stmt}`n`에 더해지고, {anchorName accum_stmt}`Tail.reverseHelper`를 누산기 {anchorName accum_stmt}`ys`로 시작하면 최종 뒤집힌 리스트가 {anchorName accum_stmt}`ys` 앞에 붙는다.
두 번째 단계는 이 관계를 정리 문장으로 써서 귀납법으로 증명하는 것이다.
실제로는 누산기를 보통 {anchorTerm TailSum}`0`이나 {anchorTerm accum_stmt}`[]` 같은 중립값(neutral value)으로 초기화하지만, 시작 누산기를 임의의 값으로 둘 수 있는 이 더 일반적인 진술이 강한 귀납 가설을 얻는 데 꼭 필요하다.
마지막으로 실제 초기 누산기 값에 대해 이 보조 정리를 적용하면 원하는 증명이 나온다.
예를 들어 {anchorName nonTailEqRealDone}`non_tail_sum_eq_tail_sum`에서는 누산기를 {anchorTerm TailSum}`0`으로 지정한다.
이를 위해서는 중립 초기 누산기 값이 올바른 위치에 나타나도록 목표를 재작성해야 할 수 있다.

# 함수적 귀납법(Functional Induction)
%%%
tag := "fun-induction"
%%%

{anchorName nonTailEqRealDone}`non_tail_sum_eq_helper_accum`의 증명은 {anchorName TailSum}`Tail.sumHelper`의 구현을 아주 밀접하게 따른다.
하지만 구현 구조와 수학적 귀납법이 기대하는 구조 사이에 완벽한 일치가 있는 것은 아니므로, 가정 {anchorName nonTailEqHelperDone}`n`을 조심스럽게 관리해야 한다.
{anchorName nonTailEqHelperDone}`non_tail_sum_eq_helper_accum`의 경우에는 일이 그리 많지 않지만, 정의가 {tactic}`induction`이 기대하는 구조에서 더 멀리 떨어진 함수들에 대한 증명은 더 많은 bookkeeping을 요구한다.

Lean은 재귀 함수에 대한 정리를 인수 하나에 대한 귀납법으로 증명하는 방법 외에도, 함수의 재귀 호출 구조(call structure)를 따라 귀납하는 방식의 증명도 지원한다.
이 {deftech}_함수적 귀납법(functional induction)_ 은 재귀 호출이 없는 각 제어 흐름(control flow) 분기에 대해 하나의 기저 사례를 만들고, 재귀 호출이 있는 각 분기에 대해서는 귀납 단계를 만든다.
함수적 귀납법으로 하는 증명은 재귀가 없는 분기들에 대해 정리가 성립함을 보여야 하며, 각 재귀 호출의 결과에 대해 정리가 성립한다고 가정하면 해당 재귀 분기의 결과에 대해서도 정리가 성립함을 보여야 한다.

:::paragraph
함수적 귀납법을 사용하면 {anchorName nonTailEqHelperFunInd1}`non_tail_sum_eq_helper_accum`이 더 단순해진다.
```anchor nonTailEqHelperFunInd1
theorem non_tail_sum_eq_helper_accum (xs : List Nat) (n : Nat) :
    n + NonTail.sum xs = Tail.sumHelper n xs := by
  fun_induction Tail.sumHelper with
  | case1 n => skip
  | case2 n y ys ih => skip
```
이 증명의 각 분기는 {anchorName TailSum}`Tail.sumHelper`의 해당 분기와 정확히 대응한다.
```anchorTerm TailSum
def Tail.sumHelper (soFar : Nat) : List Nat → Nat
  | [] => soFar
  | x :: xs => sumHelper (x + soFar) xs
```
첫 번째 분기 {anchorTerm nonTailEqHelperFunInd1}`case1`에서는 등식 오른쪽이 누산기 값이며, 증명 안에서는 그 이름이 {anchorName nonTailEqHelperFunInd1}`n`이다.
```anchorError nonTailEqHelperFunInd1
해결되지 않은 목표(unsolved goals)
case case1
n : Nat
⊢ n + NonTail.sum [] = n
```
두 번째 분기 {anchorTerm nonTailEqHelperFunInd1}`case2`에서는 등식 오른쪽이 꼬리 재귀 루프의 다음 단계다.
```anchorError nonTailEqHelperFunInd1
해결되지 않은 목표(unsolved goals)
case case2
n y : Nat
ys : List Nat
ih : y + n + NonTail.sum ys = Tail.sumHelper (y + n) ys
⊢ n + NonTail.sum (y :: ys) = Tail.sumHelper (y + n) ys
```
:::

:::paragraph
그 결과 증명은 더 단순해질 수 있다.
덧셈의 성질을 사용하는 점을 포함해 논변의 핵심은 같지만, 번거로운 bookkeeping이 사라진다.
더 이상 누산기 값을 손으로 조절할 필요가 없고, 귀납 가설도 구체적인 값으로 인스턴스화(instantiation)하지 않고 바로 사용할 수 있다.
```anchor nonTailEqHelperFunInd2
theorem non_tail_sum_eq_helper_accum (xs : List Nat) (n : Nat) :
    n + NonTail.sum xs = Tail.sumHelper n xs := by
  fun_induction Tail.sumHelper with
  | case1 n => simp [NonTail.sum]
  | case2 n y ys ih =>
    simp [NonTail.sum]
    rw [←Nat.add_assoc]
    rw [Nat.add_comm n y]
    assumption
```
:::

:::paragraph
{tactic}`grind` 전술은 이런 종류의 목표에 아주 잘 맞는다.
{tactic}`simp`나 {tactic}`rw`와 달리 이것은 방향성(directional)을 갖지 않는다. 내부적으로 사실들의 모음을 축적해 가다가 목표를 완전히 증명하거나, 그렇지 못하면 실패한다.
또한 덧셈의 결합법칙과 교환법칙처럼 산술에 관한 기본 사실들을 사용하도록 미리 설정되어 있으며, 귀납 가설 같은 로컬 가정도 자동으로 활용한다.
{tactic}`grind`를 사용하면 이 증명은 짧고 직접적인 형태가 된다.
```anchor nonTailEqHelperFunInd3
theorem non_tail_sum_eq_helper_accum (xs : List Nat) (n : Nat) :
    n + NonTail.sum xs = Tail.sumHelper n xs := by
  fun_induction Tail.sumHelper <;> grind [NonTail.sum]
```
이 증명은 숙련된 프로그래머에게 이 증명을 설명하는 방식과도 잘 맞는다. “그냥 {anchorName nonTailEqHelperFunInd3}`Tail.sumHelper`의 두 분기를 확인하면 된다!”
:::

# 연습문제
%%%
tag := "tail-recursion-proof-exercises"
%%%

## 몸풀기
%%%
tag := none
%%%

{kw}`induction` 전술을 사용해 {anchorName NatZeroAdd}`Nat.zero_add`, {anchorName NatAddAssoc}`Nat.add_assoc`, {anchorName NatAddComm}`Nat.add_comm`에 대한 자신만의 증명을 작성하라.

## 더 많은 누산기 증명
%%%
tag := none
%%%

### 리스트 뒤집기
%%%
tag := none
%%%

{anchorName NonTailSum}`sum`에 대한 증명을 {anchorName NonTailReverse}`NonTail.reverse`와 {anchorName TailReverse}`Tail.reverse`에 대한 증명으로 바꾸어 보라.
첫 단계는 {anchorName TailReverse}`Tail.reverseHelper`에 전달되는 누산기 값과 비꼬리 재귀 뒤집기 결과 사이의 관계를 생각하는 것이다.
{anchorName TailSum}`Tail.sumHelper`에서 누산기에 숫자를 더하는 것이 전체 합에 그 숫자를 더하는 것과 같았듯이, {anchorName TailReverse}`Tail.reverseHelper`에서 {anchorName names}`List.cons`를 사용해 누산기에 새 원소를 추가하는 일도 전체 결과에 대한 어떤 변화와 동등하다.
연필과 종이로 서로 다른 누산기 값을 서너 개쯤 직접 시도해 보고, 그 관계가 분명해질 때까지 관찰하라.
그 관계를 사용해 적절한 보조 정리를 증명하라.
이 보조 정리를 리스트에 대한 귀납법으로도, 함수적 귀납법으로도 각각 증명해 보라.
그 다음 전체 정리를 적어라.
{anchorName reverseEqStart}`NonTail.reverse`와 {anchorName TailReverse}`Tail.reverse`는 다형적(polymorphic)이므로, 둘의 동등성을 진술하려면 Lean이 {anchorName reverseEqStart}`α`에 어떤 타입을 써야 할지 스스로 추론하지 못하게 하기 위해 {lit}`@`를 사용해야 한다.
{anchorName reverseEqStart}`α`를 보통의 인수처럼 다루게 만든 다음에는, {kw}`funext`를 {anchorName reverseEqStart}`α`와 {anchorName reverseEqStart}`xs` 두 인수 모두에 대해 호출해야 한다.
```anchor reverseEqStart
theorem non_tail_reverse_eq_tail_reverse :
    @NonTail.reverse = @Tail.reverse := by
  funext α xs
```
그러면 적절한 목표가 생긴다.
```anchorError reverseEqStart
해결되지 않은 목표(unsolved goals)
case h.h
α : Type u_1
xs : List α
⊢ NonTail.reverse xs = Tail.reverse xs
```


### 팩토리얼(Factorial)
%%%
tag := none
%%%

이전 절의 연습문제에서 작성한 {anchorName NonTailFact}`NonTail.factorial`이 자신의 꼬리 재귀 해법과 같음을, 누산기와 결과 사이의 관계를 찾아 적절한 보조 정리를 증명함으로써 보여라.
