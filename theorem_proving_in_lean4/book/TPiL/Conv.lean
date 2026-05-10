import VersoManual
import TPiL.Examples

open Verso.Genre
open Verso.Genre.Manual hiding tactic
open TPiL

#doc (Manual) "변환 전술 모드(The Conversion Tactic Mode)" =>
%%%
tag := "conv"
%%%

전술 블록(tactic block) 안에서는 `conv` 키워드(keyword)를 사용해 _변환 모드(conversion mode)_로 들어갈 수 있습니다. 이 모드는 가정(assumptions)과 목표(goals) 내부를, 심지어 함수 추상화(function abstractions)와 의존 화살표(dependent arrows) 내부까지도 탐색하면서, 재작성(rewriting)이나 단순화(simplifying) 단계를 적용할 수 있게 해 줍니다.

# 기본 탐색과 재작성(Basic navigation and rewriting)
%%%
tag := "basic-navigation-and-rewriting"
%%%

첫 번째 예로, 예제 `(a b c : Nat) : a * (b * c) = a * (c * b)`를 증명해 보겠습니다. (이 파일의 예제들은 다소 인위적입니다. 다른 전술들로도 곧바로 끝낼 수 있기 때문입니다.) 순진한 첫 시도는 전술 모드에 들어가 `rw [Nat.mul_comm]`을 시도하는 것입니다. 하지만 이렇게 하면 항(term) 안에 처음 등장하는 곱셈을 교환(commute)해 버리므로, 목표가 `b * c * a = a * (c * b)`로 바뀝니다. 이 문제를 해결하는 방법은 여러 가지가 있지만, 그중 하나는 더 정밀한 도구(tool)인 변환 모드를 사용하는 것입니다. 아래 코드 블록은 각 줄 뒤에 현재 목표(target)가 어떻게 바뀌는지를 보여 줍니다.

```lean
#guard_msgs (drop all) in
example (a b c : Nat) : a * (b * c) = a * (c * b) := by
  rw [Nat.mul_comm]

example (a b c : Nat) : a * (b * c) = a * (c * b) := by
  conv =>
    lhs
    congr
    rfl
    rw [Nat.mul_comm]
```

위 예제에는 세 가지 탐색 명령(navigation commands)이 나타납니다.

- `lhs`는 관계(relation)의 왼쪽(left-hand side)으로 이동합니다. 여기서는 등식(equality)입니다. 오른쪽(right-hand side)으로 이동하는 `rhs`도 있습니다.
- `congr`는 현재 머리 함수(head function)의 (비의존적이고 명시적인) 인자(arguments) 수만큼 목표를 만듭니다. 여기서 머리 함수는 곱셈입니다.
- `rfl`은 반사성(reflexivity)을 사용해 목표를 닫습니다.

관련된 목표에 도달하면, 일반 전술 모드(normal tactic mode)에서처럼 `rw`를 사용할 수 있습니다.

변환 모드를 사용하는 두 번째 주요 이유는 바인더(binders) 아래에서 재작성하기 위해서입니다. 예를 들어 `(fun x : Nat => 0 + x) = (fun x => x)`를 증명하고 싶다고 합시다. 순진한 첫 시도는 전술 모드에 들어가 `rw [Nat.zero_add]`를 시도하는 것입니다. 하지만 그러면 다음과 같은 답답한 오류가 납니다.

```
error: tactic 'rewrite' failed, did not find instance of the pattern
       in the target expression
  0 + ?n
⊢ (fun x => 0 + x) = fun x => x
```

해결책은 다음과 같습니다.

```lean
example : (fun x : Nat => 0 + x) = (fun x => x) :=  by
  conv =>
    lhs
    intro x
    rw [Nat.zero_add]
```

여기서 `intro x`는 `fun` 바인더 안으로 들어가는 탐색 명령입니다. 물론 이 예제 역시 다소 인위적이며, 다음과 같이 해도 됩니다.

```lean
example : (fun x : Nat => 0 + x) = (fun x => x) := by
  funext x; rw [Nat.zero_add]
```

또는 간단히 다음과 같이 할 수도 있습니다.

```lean
example : (fun x : Nat => 0 + x) = (fun x => x) := by
  simp
```

`conv`는 지역 문맥(local context)에 있는 가설 `h`를 `conv at h`를 사용해 재작성할 수도 있습니다.

# 패턴 매칭(Pattern matching)
%%%
tag := "pattern-matching-conv"
%%%

위와 같은 명령들로 탐색하는 일은 번거로울 수 있습니다. 다음과 같이 패턴 매칭(pattern matching)으로 이를 단축할 수 있습니다.

```lean
example (a b c : Nat) : a * (b * c) = a * (c * b) := by
  conv in b * c =>
    rw [Nat.mul_comm]
```

이것은 단지 다음 코드의 문법 설탕(syntax sugar)일 뿐입니다.

```lean
example (a b c : Nat) : a * (b * c) = a * (c * b) := by
  conv =>
    pattern b * c
    rw [Nat.mul_comm]
```

물론 와일드카드(wildcards)도 허용됩니다.

```lean
example (a b c : Nat) : a * (b * c) = a * (c * b) := by
  conv in _ * c => rw [Nat.mul_comm]
```

# 변환 전술 구조화(Structuring conversion tactics)
%%%
tag := "structuring-conversion-tactics"
%%%

중괄호(curly brackets)와 `.`도 `conv` 모드에서 전술을 구조화(structure)하는 데 사용할 수 있습니다.

```lean
example (a b c : Nat) : (0 + a) * (b * c) = a * (c * b) := by
  conv =>
    lhs
    congr
    . rw [Nat.zero_add]
    . rw [Nat.mul_comm]
```

# 변환 모드 안의 다른 전술들(Other tactics inside conversion mode)
%%%
tag := "other-tactics-inside-conversion-mode"
%%%

- `arg i`는 함수 적용(application)의 `i`번째 비의존적(nondependent) 명시적(explicit) 인자로 들어갑니다.

  ```lean
  example (a b c : Nat) : a * (b * c) = a * (c * b) := by
    conv =>
      lhs
      arg 2
      rw [Nat.mul_comm]
  ```

- `args`는 `congr`의 다른 이름(alternative name)입니다.

- `simp`는 현재 목표에 단순화기(simplifier)를 적용합니다. 일반 전술 모드에서 사용할 수 있는 것과 같은 옵션(options)을 지원합니다.

  ```lean
  def f (x : Nat) :=
    if x > 0 then x + 1 else x + 2

  example (g : Nat → Nat)
      (h₁ : g x = x + 1) (h₂ : x > 0) :
      g x = f x := by
    conv =>
      rhs
      simp [f, h₂]
    exact h₁
  ```

- `enter [1, x, 2, y]`는 주어진 인자(arguments)에 따라 `arg`와 `intro`를 반복(iterate)합니다.

- `done`은 풀리지 않은 목표(unsolved goals)가 남아 있으면 실패합니다.

- `trace_state`는 현재 전술 상태(tactic state)를 표시합니다.

- `whnf`는 항(term)을 약한 머리 정규형(weak head normal form)으로 바꿉니다.

- `tactic => <tactic sequence>`는 일반 전술 모드로 돌아갑니다. 이는 `conv` 모드가 직접 지원하지 않는 목표를 해결(discharge)하거나, 사용자 정의 합동(congruence) 및 외연성(extensionality) 보조정리(lemmas)를 적용할 때 유용합니다.

  ```lean
  example (g : Nat → Nat → Nat)
          (h₁ : ∀ x, x ≠ 0 → g x x = 1)
          (h₂ : x ≠ 0)
          : g x x + x = 1 + x := by
    conv =>
      lhs
      arg 1
      rw [h₁]
      . skip
      . tactic =>
         exact h₂
  ```

- `apply <term>`은 `tactic => apply <term>`의 문법 설탕입니다.

  ```lean
  example (g : Nat → Nat → Nat)
          (h₁ : ∀ x, x ≠ 0 → g x x = 1)
          (h₂ : x ≠ 0)
          : g x x + x = 1 + x := by
    conv =>
      lhs
      arg 1
      rw [h₁]
      . skip
      . apply h₂
  ```
