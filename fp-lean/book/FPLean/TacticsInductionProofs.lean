import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Induction"

#doc (Manual) "막간: 전술(Tactics), 귀납법(Induction), 그리고 증명(Proofs)" =>
%%%
tag := "tactics-induction-proofs"
number := false
htmlSplit := .never
%%%

# 증명과 사용자 인터페이스(User Interface)에 관한 한 가지 메모
%%%
tag := "proofs-and-uis"
%%%

이 책은 마치 증명을 한 번에 작성해서 Lean에 제출하면, Lean이 남아 있는 작업을 설명하는 오류 메시지(error message)로 응답하는 것처럼 증명 작성 과정을 제시한다.
하지만 실제로 Lean과 상호작용(interaction)하는 과정은 훨씬 더 쾌적하다.
Lean은 커서를 증명 위에서 이동할 때마다 현재 증명에 대한 정보를 제공하고, 증명을 더 쉽게 해 주는 다양한 상호작용 기능(interactive feature)을 갖추고 있다.
자세한 내용은 사용 중인 Lean 개발 환경(development environment)의 문서를 참고하라.

이 책에서 사용하는 접근법은 증명을 점진적으로 조립해 가는 데 초점을 맞추고, 그에 따라 나오는 메시지를 보여 준다.
이 방식은 전문가가 실제로 작업하는 방식보다 훨씬 느리지만, 증명을 작성하는 동안 Lean이 제공하는 상호작용적 피드백(feedback)의 종류를 잘 보여 준다.
동시에 미완성 증명이 완전한 증명으로 발전해 가는 모습을 보는 것은 증명 자체를 이해하는 데 유익한 관점이다.
증명 작성 능력이 늘어날수록 Lean의 피드백은 오류라기보다 자신의 사고 과정을 돕는 지원처럼 느껴질 것이다.
이 상호작용적 접근을 익히는 일은 매우 중요하다.

# 재귀(Recursion)와 귀납법(Induction)
%%%
tag := "recursion-vs-induction"
%%%

앞 장의 함수 {anchorName plusR_succ_left (module := Examples.DependentTypes.Pitfalls)}`plusR_succ_left`와 {anchorName plusR_zero_left_thm (module:=Examples.DependentTypes.Pitfalls)}`plusR_zero_left`는 두 관점에서 볼 수 있다.
한편으로는 이 함수들이 다른 재귀 함수(recursive function)가 리스트나 문자열, 혹은 다른 자료 구조를 구성하듯이 명제의 증거를 쌓아 올리는 재귀 함수다.
다른 한편으로는, 이 함수들은 _수학적 귀납법(mathematical induction)_ 에 의한 증명에도 대응한다.

수학적 귀납법은 어떤 명제를 _모든_ 자연수(natural number)에 대해 두 단계로 증명하는 기법이다.
 1. 그 명제가 $`0`에 대해 성립함을 보인다. 이를 _기저 사례(base case)_ 라고 한다.
 2. 임의로 고른 어떤 수 $`n`에 대해 그 명제가 성립한다고 가정하고, 그러면 $`n + 1`에 대해서도 성립함을 보인다. 이를 _귀납 단계(induction step)_ 라고 한다. $`n`에 대해 명제가 성립한다고 하는 이 가정을 _귀납 가설(induction hypothesis)_ 이라고 한다.

모든 자연수에 대해 일일이 명제를 확인하는 것은 불가능하므로, 귀납법은 원리상 임의의 특정 자연수에 대해서 확장 가능한 증명을 쓰게 해 준다.
예를 들어 숫자 3에 대한 구체적 증명이 필요하다면, 먼저 기저 사례를 쓰고 그 다음 귀납 단계를 세 번 사용해 0, 1, 2, 마지막으로 3에 대해 명제가 성립함을 보일 수 있다.
따라서 이 방법은 모든 자연수에 대해 명제를 증명한다.

# {kw}`induction` 전술
%%%
tag := "induction-tactic"
%%%

{anchorName plusR_zero_left_done (module:=Examples.DependentTypes.Pitfalls)}`congrArg` 같은 도우미(helper)와 함께 재귀 함수로 귀납 증명을 쓰는 방식은, 증명의 의도를 늘 잘 드러내지는 못한다.
재귀 함수가 실제로 귀납 구조를 갖고 있는 것은 맞지만, 아마 그것은 증명의 _인코딩(encoding)_ 으로 보는 편이 적절할 것이다.
게다가 Lean의 전술 시스템(tactic system)은 재귀 함수를 명시적으로 쓸 때는 사용할 수 없는 여러 자동화 기회를 제공한다.
Lean은 하나의 전술 블록 안에서 전체 귀납 증명을 수행할 수 있는 귀납 _전술(tactic)_ 을 제공한다.
내부적으로 Lean은 이 귀납법 사용에 대응하는 재귀 함수를 구성한다.

{anchorName plusR_zero_left_done (module:=Examples.DependentTypes.Pitfalls)}`plusR_zero_left`를 {kw}`induction` 전술로 증명하려면, 먼저 그 시그니처(signature)를 쓴다. 이것은 진짜 증명이므로 {kw}`theorem`을 사용한다.
그 다음 정의의 본문을 {anchorTerm plusR_ind_zero_left_1}`by induction k`로 쓴다.
```anchor plusR_ind_zero_left_1
theorem plusR_zero_left (k : Nat) : k = Nat.plusR 0 k := by
  induction k
```
그 결과 메시지는 목표(goal)가 두 개 있다고 말한다.
```anchorError plusR_ind_zero_left_1
해결되지 않은 목표(unsolved goals)
case zero
⊢ 0 = Nat.plusR 0 0

case succ
n✝ : Nat
a✝ : n✝ = Nat.plusR 0 n✝
⊢ n✝ + 1 = Nat.plusR 0 (n✝ + 1)
```
전술 블록은 Lean 타입 검사기(type checker)가 파일을 처리하는 동안 실행되는 프로그램이며, 다만 훨씬 더 강력한 C 전처리기 매크로처럼 생각할 수 있다.
전술은 실제 프로그램을 생성한다.

전술 언어(tactic language)에서는 여러 목표가 동시에 있을 수 있다.
각 목표는 어떤 타입과 몇 가지 가정으로 이루어진다.
이는 밑줄을 자리표시자(placeholder)로 사용하는 것과 비슷하다. 목표의 타입은 무엇을 증명해야 하는지를 나타내고, 가정은 범위 안(in-scope)에 있어서 사용할 수 있는 것을 나타낸다.
{lit}`case zero` 목표에는 가정이 없고, 타입은 {anchorTerm others}`Nat.zero = Nat.plusR 0 Nat.zero`이다. 즉, 이는 정리의 진술에서 {anchorName plusR_ind_zero_left_1}`k` 대신 {anchorTerm others}`0`이 들어간 형태다.
{lit}`case succ` 목표에는 {lit}`n✝`와 {lit}`n_ih✝`라는 두 가정이 있다.
내부적으로 {anchorTerm plusR_ind_zero_left_1}`induction` 전술은 전체 타입을 정제(refine)하는 의존적 패턴 매치(dependent pattern match)를 만들고, {lit}`n✝`는 그 패턴에서 {anchorName others}`Nat.succ`의 인수를 나타낸다.
가정 {lit}`n_ih✝`는 생성된 함수를 {lit}`n✝`에 대해 재귀 호출한 결과를 나타낸다.
그 타입은 정리의 전체 타입과 같고, 단지 {anchorName plusR_ind_zero_left_1}`k` 대신 {lit}`n✝`가 들어 있을 뿐이다.
{lit}`case succ` 목표에서 채워야 할 타입은 정리 전체 진술에서 {anchorName plusR_ind_zero_left_1}`k` 대신 {lit}`Nat.succ n✝`가 들어간 형태다.

{anchorTerm plusR_ind_zero_left_1}`induction` 전술을 사용해서 생기는 두 목표는 수학적 귀납법 설명에 나오는 기저 사례와 귀납 단계에 대응한다.
기저 사례는 {lit}`case zero`다.
{lit}`case succ`에서는 {lit}`n_ih✝`가 귀납 가설에 해당하고, {lit}`case succ` 전체가 귀납 단계에 해당한다.

증명을 계속 쓰는 다음 단계는 두 목표를 각각 차례로 다루는 것이다.
{anchorTerm others}`pure ()`를 {kw}`do` 블록에서 “아무것도 하지 않음”을 뜻하게 쓸 수 있듯, 전술 언어에도 아무 일도 하지 않는 {kw}`skip` 문이 있다.
Lean의 문법은 전술을 요구하지만, 아직 어떤 전술을 써야 할지 확실하지 않을 때 {kw}`skip`을 사용할 수 있다.
{kw}`induction` 문의 끝에 {kw}`with`를 붙이면 패턴 매칭과 비슷한 구문을 얻을 수 있다.
```anchor plusR_ind_zero_left_2a
theorem plusR_zero_left (k : Nat) : k = Nat.plusR 0 k := by
  induction k with
  | zero => skip
  | succ n ih => skip
```
두 {kw}`skip` 문 각각에는 관련 메시지가 붙는다.
첫 번째는 기저 사례를 보여 준다.
```anchorError plusR_ind_zero_left_2a
해결되지 않은 목표(unsolved goals)
case zero
⊢ 0 = Nat.plusR 0 0
```
두 번째는 귀납 단계를 보여 준다.
```anchorError plusR_ind_zero_left_2b
해결되지 않은 목표(unsolved goals)
case succ
n : Nat
ih : n = Nat.plusR 0 n
⊢ n + 1 = Nat.plusR 0 (n + 1)
```
귀납 단계에서는 단검 모양 표시가 붙은 접근 불가능한 이름들이 {lit}`succ` 뒤에 적어 둔 이름, 즉 {anchorName plusR_ind_zero_left_2a}`n`과 {anchorName plusR_ind_zero_left_2a}`ih`로 바뀌었다.

{kw}`induction`{lit}` ...`{kw}`with` 뒤의 경우(case)들은 패턴이 아니다. 그것들은 목표 이름 뒤에 0개 이상의 이름이 오는 구조다.
이 이름들은 그 목표에서 도입되는 가정을 가리키는 데 쓰인다. 목표가 도입하는 이름 수보다 더 많이 주면 오류다.
```anchor plusR_ind_zero_left_3
theorem plusR_zero_left (k : Nat) : k = Nat.plusR 0 k := by
  induction k with
  | zero => skip
  | succ n ih lots of names => skip
```
```anchorError plusR_ind_zero_left_3
대안(alternative) `succ`에 변수 이름이 너무 많이 제공되었습니다: 5개를 제공했지만, 2개가 기대되었습니다
```

기저 사례에 집중해 보면, {kw}`rfl` 전술은 재귀 함수 안에서와 마찬가지로 {kw}`induction` 전술 안에서도 잘 작동한다.
```anchor plusR_ind_zero_left_4
theorem plusR_zero_left (k : Nat) : k = Nat.plusR 0 k := by
  induction k with
  | zero => rfl
  | succ n ih => skip
```
재귀 함수 버전의 증명에서는 타입 주석(type annotation)을 이용해 기대 타입을 더 이해하기 쉽게 만들었다.
전술 언어에는 목표를 더 쉽게 풀 수 있도록 변형하는 구체적인 방법들이 여러 있다.
{kw}`unfold` 전술은 정의된 이름을 그 정의로 치환한다.
```anchor plusR_ind_zero_left_5
theorem plusR_zero_left (k : Nat) : k = Nat.plusR 0 k := by
  induction k with
  | zero => rfl
  | succ n ih =>
    unfold Nat.plusR
```
이제 목표의 등식 오른쪽은 {anchorTerm others}`Nat.plusR 0 (Nat.succ n)` 대신 {anchorTerm others}`Nat.plusR 0 n + 1`이 되었다.
```anchorError plusR_ind_zero_left_5
해결되지 않은 목표(unsolved goals)
case succ
n : Nat
ih : n = Nat.plusR 0 n
⊢ n + 1 = Nat.plusR 0 n + 1
```

{anchorName plusR_succ_left (module:=Examples.DependentTypes.Pitfalls)}`congrArg` 같은 함수나 {anchorTerm appendR (module:=Examples.DependentTypes.Pitfalls)}`▸` 같은 연산자를 사용하지 않고도, 등식 증명으로 목표를 변형하게 해 주는 전술들이 있다.
그중 가장 중요한 것 하나가 {kw}`rw`인데, 이는 등식 증명의 리스트를 받아 목표 안에서 왼쪽을 오른쪽으로 치환한다.
{anchorName plusR_ind_zero_left_6}`plusR_zero_left`에서는 이것이 거의 올바르게 동작한다.
```anchor plusR_ind_zero_left_6
theorem plusR_zero_left (k : Nat) : k = Nat.plusR 0 k := by
  induction k with
  | zero => rfl
  | succ n ih =>
    unfold Nat.plusR
    rw [ih]
```
하지만 재작성의 방향(direction)이 잘못되었다.
{anchorName others}`n`을 {anchorTerm others}`Nat.plusR 0 n`으로 바꾸자 목표는 단순해지지 않고 더 복잡해졌다.
```anchorError plusR_ind_zero_left_6
해결되지 않은 목표(unsolved goals)
case succ
n : Nat
ih : n = Nat.plusR 0 n
⊢ Nat.plusR 0 n + 1 = Nat.plusR 0 (Nat.plusR 0 n) + 1
```
{kw}`rw` 호출에서 {anchorName plusR_zero_left_done}`ih` 앞에 왼쪽 화살표를 붙이면 이를 바로잡을 수 있다. 이렇게 하면 등식의 오른쪽을 왼쪽으로 치환하라고 지시한다.

```anchor plusR_zero_left_done
theorem plusR_zero_left (k : Nat) : k = Nat.plusR 0 k := by
  induction k with
  | zero => rfl
  | succ n ih =>
    unfold Nat.plusR
    rw [←ih]
```
이 재작성으로 등식의 양변이 완전히 같아지고, Lean은 {kw}`rfl`을 자동으로 처리한다.
이로써 증명이 끝난다.

# 전술 골프(Tactic Golf)
%%%
tag := "tactic-golf"
%%%

지금까지는 전술 언어가 진가를 충분히 보여 주지 못했다.
위의 증명은 재귀 함수 버전보다 짧지 않다. 전체 Lean 언어 대신 도메인 특화 언어(domain-specific language)로 썼을 뿐이다.
하지만 전술을 사용한 증명은 더 짧고, 더 쉽고, 더 유지보수하기 좋을 수 있다.
골프에서 점수가 낮을수록 좋은 것처럼, 전술 골프(tactic golf)에서는 더 짧은 증명이 더 좋다.

{anchorName plusR_zero_left_golf_1}`plusR_zero_left`의 귀납 단계는 단순화 전술 {tactic}`simp`를 사용해 증명할 수 있다.
{tactic}`simp`만 단독으로 쓰면 도움은 되지 않는다.
```anchor plusR_zero_left_golf_1
theorem plusR_zero_left (k : Nat) : k = Nat.plusR 0 k := by
  induction k with
  | zero => rfl
  | succ n ih =>
    simp
```
```anchorError plusR_zero_left_golf_1
`simp`가 아무 진전도 이루지 못했습니다
```
하지만 {tactic}`simp`는 정의들의 집합을 활용하도록 설정할 수 있다.
{kw}`rw`와 마찬가지로 이 인수들은 리스트로 전달된다.
{tactic}`simp`에게 {anchorName plusR_zero_left_golf_1}`Nat.plusR`의 정의를 고려하라고 하면 더 단순한 목표가 나온다.
```anchor plusR_zero_left_golf_2
theorem plusR_zero_left (k : Nat) : k = Nat.plusR 0 k := by
  induction k with
  | zero => rfl
  | succ n ih =>
    simp [Nat.plusR]
```
```anchorError plusR_zero_left_golf_2
해결되지 않은 목표(unsolved goals)
case succ
n : Nat
ih : n = Nat.plusR 0 n
⊢ n = Nat.plusR 0 n
```
특히 이제 목표는 귀납 가설과 동일하다.
단순한 등식들을 자동으로 증명해 줄 뿐 아니라, 단순화기는 {anchorTerm others}`Nat.succ A = Nat.succ B` 같은 목표를 자동으로 {anchorTerm others}`A = B`로 바꿔 준다.
귀납 가설 {anchorName plusR_zero_left_golf_3}`ih`는 정확히 필요한 타입을 갖고 있으므로, {kw}`exact` 전술로 그것을 사용하라고 지시할 수 있다.

```anchor plusR_zero_left_golf_3
theorem plusR_zero_left (k : Nat) : k = Nat.plusR 0 k := by
  induction k with
  | zero => rfl
  | succ n ih =>
    simp [Nat.plusR]
    exact ih
```

하지만 {kw}`exact`의 사용은 다소 취약하다.
증명을 “골프”하는 동안 귀납 가설의 이름이 바뀌면, 이 증명은 더 이상 동작하지 않는다.
{kw}`assumption` 전술은 현재 목표와 _어떤_ 가정이라도 일치하면 그 가정으로 목표를 해결한다.

```anchor plusR_zero_left_golf_4
theorem plusR_zero_left (k : Nat) : k = Nat.plusR 0 k := by
  induction k with
  | zero => rfl
  | succ n ih =>
    simp [Nat.plusR]
    assumption
```

이 증명은 {kw}`unfold`와 명시적 재작성을 사용한 앞선 증명보다 더 짧지는 않다.
하지만 일련의 변형을 거치면, {tactic}`simp`가 많은 종류의 목표를 풀 수 있다는 점을 활용하여 훨씬 짧게 만들 수 있다.
첫 단계는 {kw}`induction` 끝의 {kw}`with`를 제거하는 것이다.
구조적이고 읽기 쉬운 증명에서는 {kw}`with` 구문이 편리하다.
누락된 경우가 있으면 불평해 주고, 귀납 구조도 분명하게 보여 준다.
하지만 증명을 줄이려면 더 유연한 접근이 필요한 경우가 많다.

{kw}`with` 없이 {kw}`induction`을 쓰면, 단순히 목표가 두 개인 증명 상태가 생긴다.
{kw}`case` 전술은 {kw}`induction`{lit}` ...`{kw}`with`의 분기에서처럼 이들 중 하나를 선택하는 데 사용할 수 있다.
즉, 다음 증명은 앞선 증명과 동등하다.

```anchor plusR_zero_left_golf_5
theorem plusR_zero_left (k : Nat) : k = Nat.plusR 0 k := by
  induction k
  case zero => rfl
  case succ n ih =>
    simp [Nat.plusR]
    assumption
```

목표가 하나뿐인 문맥(context), 즉 {anchorTerm plusR_zero_left_golf_6a}`k = Nat.plusR 0 k`에서는, {anchorTerm plusR_zero_left_golf_5}`induction k` 전술이 목표 둘을 만들어 낸다.
일반적으로 어떤 전술은 실패해서 오류를 내거나, 아니면 하나의 목표를 받아 0개 이상의 새 목표로 바꾼다.
각 새 목표는 아직 증명해야 할 남은 내용을 나타낸다.
결과가 목표 0개라면, 그 전술은 성공한 것이고 그 증명 부분은 끝난 것이다.

{kw}`<;>` 연산자는 두 전술을 인수로 받아 새 전술을 만든다.
{lit}`T1 `{kw}`<;>`{lit}` T2`는 현재 목표에 {lit}`T1`을 적용하고, 그 다음 {lit}`T1`이 만든 _모든_ 목표에 {lit}`T2`를 적용한다.
즉, {kw}`<;>`를 사용하면 여러 종류의 목표를 풀 수 있는 일반적인 전술을, 새로 생긴 여러 목표 모두에 한 번에 적용할 수 있다.
그런 일반 전술의 대표 예가 {tactic}`simp`다.

{tactic}`simp`는 기저 사례의 증명을 끝낼 수도 있고 귀납 단계의 증명도 진전시킬 수 있으므로, 이것을 {kw}`induction`과 {kw}`<;>`와 함께 쓰면 증명이 더 짧아진다.
```anchor plusR_zero_left_golf_6a
theorem plusR_zero_left (k : Nat) : k = Nat.plusR 0 k := by
  induction k <;> simp [Nat.plusR]
```
그러면 변형된 귀납 단계 하나만 남는다.
```anchorError plusR_zero_left_golf_6a
해결되지 않은 목표(unsolved goals)
case succ
n✝ : Nat
a✝ : n✝ = Nat.plusR 0 n✝
⊢ n✝ = Nat.plusR 0 n✝
```
이 목표에서 {kw}`assumption`을 실행하면 증명이 끝난다.

```anchor plusR_zero_left_golf_6
theorem plusR_zero_left (k : Nat) : k = Nat.plusR 0 k := by
  induction k <;> simp [Nat.plusR] <;> assumption
```
여기서는 {lit}`ih`에 이름을 명시적으로 붙인 적이 없으므로, {kw}`exact`는 사용할 수 없었을 것이다.

초보자에게 이 증명이 더 읽기 쉬운 것은 아니다.
하지만 숙련된 사용자는 {tactic}`simp` 같은 강력한 전술로 여러 간단한 경우를 처리해 두고, 증명의 텍스트는 흥미로운 경우에 집중하는 패턴을 흔히 사용한다.
또 이런 증명은 함수나 자료형의 작은 변경에 대해서도 더 강건(robust)한 경향이 있다.
전술 골프는 증명 작성에서 좋은 취향과 스타일을 기르는 데 유용한 훈련이다.

# 다른 자료형에 대한 귀납법(Induction on Other Datatypes)
%%%
tag := "induction-other-types"
%%%

수학적 귀납법은 {anchorName others}`Nat.zero`에 대한 기저 사례와 {anchorName others}`Nat.succ`에 대한 귀납 단계를 제공함으로써 자연수에 대한 명제를 증명한다.
귀납의 원리는 다른 자료형(datatype)에도 유효하다.
재귀 인수(recursive argument)가 없는 생성자는 기저 사례가 되고, 재귀 인수가 있는 생성자는 귀납 단계가 된다.
귀납 증명을 수행할 수 있는 능력은 이 자료형들을 _귀납적(inductive)_ 자료형이라 부르는 바로 그 이유다.

그 한 예가 이진 트리(binary tree)에 대한 귀납법이다.
이진 트리에 대한 귀납법은 어떤 명제를 _모든_ 이진 트리에 대해 두 단계로 증명하는 기법이다.
 1. 그 명제가 {anchorName TreeCtors}`BinTree.leaf`에 대해 성립함을 보인다. 이것이 기저 사례다.
 2. 임의로 고른 트리 {anchorName TreeCtors}`l`, {anchorName TreeCtors}`r`에 대해 그 명제가 성립한다고 가정하고, 그러면 {anchorTerm TreeCtors}`BinTree.branch l x r`에 대해서도 성립함을 보인다. 여기서 {anchorName TreeCtors}`x`는 임의로 고른 새로운 데이터 값이다. 이것이 _귀납 단계(induction step)_ 다. {anchorName TreeCtors}`l`, {anchorName TreeCtors}`r`에 대해 명제가 성립한다고 하는 가정들은 _귀납 가설(induction hypothesis)_ 이다.

{anchorName BinTree_count}`BinTree.count`는 트리 안의 가지(branch) 수를 센다.

```anchor BinTree_count
def BinTree.count : BinTree α → Nat
  | .leaf => 0
  | .branch l _ r =>
    1 + l.count + r.count
```
{ref "leading-dot-notation"}[트리를 뒤집는 것(mirroring a tree)]은 그 안의 가지 수를 바꾸지 않는다.
이것은 트리에 대한 귀납법으로 증명할 수 있다.
첫 단계는 정리를 서술하고 {kw}`induction`을 호출하는 것이다.
```anchor mirror_count_0a
theorem BinTree.mirror_count (t : BinTree α) :
    t.mirror.count = t.count := by
  induction t with
  | leaf => skip
  | branch l x r ihl ihr => skip
```
기저 사례는 leaf의 거울상을 세는 것이 leaf 자체를 세는 것과 같다고 말한다.
```anchorError mirror_count_0a
해결되지 않은 목표(unsolved goals)
case leaf
α : Type
⊢ leaf.mirror.count = leaf.count
```
귀납 단계에서는 왼쪽과 오른쪽 부분 트리(subtree)를 뒤집어도 각각의 가지 수가 변하지 않는다고 가정할 수 있고, 그런 부분 트리를 가진 branch를 뒤집어도 전체 가지 수가 보존됨을 증명하라고 요구한다.
```anchorError mirror_count_0b
해결되지 않은 목표(unsolved goals)
case branch
α : Type
l : BinTree α
x : α
r : BinTree α
ihl : l.mirror.count = l.count
ihr : r.mirror.count = r.count
⊢ (l.branch x r).mirror.count = (l.branch x r).count
```


기저 사례는 {anchorName mirror_count_1}`leaf`를 뒤집으면 다시 {anchorName mirror_count_1}`leaf`가 되므로 참이다. 따라서 등식의 양변은 정의상(definitional equality) 같다.
이는 {anchorName mirror_count_1}`BinTree.mirror`를 전개하라고 {tactic}`simp`에 지시하여 표현할 수 있다.
```anchor mirror_count_1
theorem BinTree.mirror_count (t : BinTree α) :
    t.mirror.count = t.count := by
  induction t with
  | leaf => simp [BinTree.mirror]
  | branch l x r ihl ihr => skip
```
귀납 단계에서는 목표 안에서 귀납 가설과 즉시 일치하는 것이 없다.
{anchorName mirror_count_2}`BinTree.count`와 {anchorName mirror_count_2}`BinTree.mirror`의 정의를 사용해 단순화하면 그 관계가 드러난다.
```anchor mirror_count_2
theorem BinTree.mirror_count (t : BinTree α) :
    t.mirror.count = t.count := by
  induction t with
  | leaf => simp [BinTree.mirror]
  | branch l x r ihl ihr =>
    simp [BinTree.mirror, BinTree.count]
```
```anchorError mirror_count_2
해결되지 않은 목표(unsolved goals)
case branch
α : Type
l : BinTree α
x : α
r : BinTree α
ihl : l.mirror.count = l.count
ihr : r.mirror.count = r.count
⊢ 1 + r.mirror.count + l.mirror.count = 1 + l.count + r.count
```
두 귀납 가설을 모두 사용하면 목표 왼쪽을 오른쪽과 거의 같은 형태로 바꿀 수 있다.
```anchor mirror_count_3
theorem BinTree.mirror_count (t : BinTree α) :
    t.mirror.count = t.count := by
  induction t with
  | leaf => simp [BinTree.mirror]
  | branch l x r ihl ihr =>
    simp [BinTree.mirror, BinTree.count]
    rw [ihl, ihr]
```
```anchorError mirror_count_3
해결되지 않은 목표(unsolved goals)
case branch
α : Type
l : BinTree α
x : α
r : BinTree α
ihl : l.mirror.count = l.count
ihr : r.mirror.count = r.count
⊢ 1 + r.count + l.count = 1 + l.count + r.count
```

{tactic}`simp` 전술은 {anchorTerm mirror_count_4}`+arith` 옵션을 전달하면 추가적인 산술 항등식(arithmetic identity)을 사용할 수 있다.
이것만으로도 이 목표를 증명하기에 충분하며, 결과는 다음과 같다.

```anchor mirror_count_4
theorem BinTree.mirror_count (t : BinTree α) :
    t.mirror.count = t.count := by
  induction t with
  | leaf => simp [BinTree.mirror]
  | branch l x r ihl ihr =>
    simp [BinTree.mirror, BinTree.count]
    rw [ihl, ihr]
    simp +arith
```

전개할 정의들뿐 아니라, 단순화기는 목표를 단순화하는 동안 재작성으로 사용할 등식 증명의 이름들도 받을 수 있다.
{anchorName mirror_count_5}`BinTree.mirror_count`는 다음과 같이도 쓸 수 있다.

```anchor mirror_count_5
theorem BinTree.mirror_count (t : BinTree α) :
    t.mirror.count = t.count := by
  induction t with
  | leaf => simp [BinTree.mirror]
  | branch l x r ihl ihr =>
    simp +arith [BinTree.mirror, BinTree.count, ihl, ihr]
```
증명이 더 복잡해질수록, 가정 이름을 일일이 적는 일은 번거로워질 수 있다.
게다가 가정 이름을 수동으로 쓰면, 여러 부분 목표(subgoal)에 같은 증명 단계를 재사용하기가 더 어려워질 수 있다.
{tactic}`simp`나 {kw}`simp +arith`에 인수 {lit}`*`를 주면, 단순화 또는 해결 과정에서 _모든_ 가정을 사용하라는 뜻이 된다.
즉, 이 증명은 다음과 같이도 쓸 수 있다.

```anchor mirror_count_6
theorem BinTree.mirror_count (t : BinTree α) :
    t.mirror.count = t.count := by
  induction t with
  | leaf => simp [BinTree.mirror]
  | branch l x r ihl ihr =>
    simp +arith [BinTree.mirror, BinTree.count, *]
```
두 분기 모두 단순화기를 사용하므로, 이 증명은 더 줄일 수 있다.

```anchor mirror_count_7
theorem BinTree.mirror_count (t : BinTree α) :
    t.mirror.count = t.count := by
  induction t <;> simp +arith [BinTree.mirror, BinTree.count, *]
```

# {lit}`grind` 전술
%%%
tag := "grind"
%%%

{tactic}`grind` 전술은 많은 정리를 자동으로 증명할 수 있다.
{tactic}`simp`처럼 고려해야 할 추가 사실(fact)이나 전개할 함수를 담은 선택적 리스트를 받을 수 있지만, {tactic}`simp`와 달리 로컬 가설(local hypothesis)을 자동으로 고려한다.
또 특정 수학 영역(domain)에 대한 추론 능력은 {tactic}`simp`의 산술 지원보다 훨씬 강하다.
{anchorName mirror_count_8}`BinTree.mirror_count`의 증명은 {tactic}`grind`를 사용하도록 다음처럼 다시 쓸 수 있다.
```anchor mirror_count_8
theorem BinTree.mirror_count (t : BinTree α) :
    t.mirror.count = t.count := by
  induction t <;> grind [BinTree.mirror, BinTree.count]
```

이 책에 나오는 증명들은 대체로 비교적 소박하므로, 대부분은 {tactic}`grind`가 지닌 진정한 위력을 드러낼 기회를 제공하지는 못한다.
하지만 책 뒤쪽의 몇몇 증명에서는 {tactic}`grind`가 매우 편리하게 쓰인다.

# 연습문제(Exercises)
%%%
tag := "tactics-induction-proofs-exercises"
%%%

 * {anchorName plusR_succ_left (module:=Examples.DependentTypes.Pitfalls)}`plusR_succ_left`를 {kw}`induction`{lit}` ...`{kw}`with` 전술을 사용해 증명하라.
 * {anchorName plusR_succ_left (module:=Examples.DependentTypes.Pitfalls)}`plusR_succ_left`의 증명을 한 줄에서 {kw}`<;>`를 사용하도록 다시 작성하라.
 * 리스트 이어 붙이기(appending)가 결합법칙(associativity)을 만족함을 리스트에 대한 귀납법으로 증명하라.
   ```anchorTerm ex
   theorem List.append_assoc (xs ys zs : List α) :
       xs ++ (ys ++ zs) = (xs ++ ys) ++ zs
   ```
