# 1. 서론(Introduction)

## 1.1. 시작하기(Getting Started)

이 책의 목표는 Lean 4 상호작용형 증명 보조기(interactive proof assistant)를 사용해 수학(mathematics)을 형식화(formalize)하는 방법을 익히도록 돕는 데 있습니다.
독자가 어느 정도의 수학(mathematics)을 알고 있다고 가정하지만, 많은 선행 지식을 요구하지는 않습니다.
우리는 정수론(number theory)부터 측도론(measure theory), 해석학(analysis)에 이르는 예제를 다루겠지만,
그 분야들의 기초적(elementary) 측면에 초점을 맞출 것입니다.
이 분야들이 낯설더라도, 진행하면서 함께 익힐 수 있기를 기대합니다.
또한 형식 기법(formal methods)에 대한 배경지식도 전제하지 않습니다.
형식화(formalization)는 일종의 컴퓨터 프로그래밍(computer programming)으로 볼 수 있습니다.
즉, 우리는 Lean이 이해할 수 있는, 프로그래밍 언어(programming language)와 비슷한 엄격한 형식 언어(formal language)로
수학적 정의(mathematical definition), 정리(theorem), 증명(proof)을 작성하게 됩니다.
그 대가로 Lean은 피드백(feedback)과 정보를 제공하고,
식(expression)을 해석하며 그것들이 올바른 형식(well-formed)을 갖추었는지 보장하고,
궁극적으로는 우리의 증명이 옳다는 것을 인증(certify)해 줍니다.

Lean에 대해서는
[Lean 프로젝트 페이지](https://leanprover.github.io)와
[Lean 커뮤니티 웹페이지](https://leanprover-community.github.io/)에서 더 알아볼 수 있습니다.
이 튜토리얼은 Lean의 크고 계속 성장하는 라이브러리(library)인 *Mathlib*을 바탕으로 합니다.
아직 참여하지 않았다면
[Lean Zulip 온라인 채팅 그룹](https://leanprover.zulipchat.com/)
에도 꼭 들어가 보기를 강력히 권합니다.
그곳에는 질문에 답하고 정서적으로도 도움을 주려는,
활기차고 친절한 Lean 애호가들의 공동체(community)가 있습니다.

이 책은 온라인에서 pdf나 html 버전으로도 읽을 수 있지만,
원래는 VS Code 편집기(editor) 안에서 Lean을 실행하면서
상호작용적(interactive)으로 읽도록 설계되었습니다.
시작하려면 다음을 따르세요.

1. [설치 안내](https://leanprover-community.github.io/get_started.html)를 따라 Lean 4와 VS Code를 설치합니다.

2. [git](https://git-scm.com/)이 설치되어 있는지 확인합니다.

3. [이 안내](https://leanprover-community.github.io/install/project.html#working-on-an-existing-project)를 따라
   `mathematics_in_lean` 저장소(repository)를 가져와 VS Code에서 엽니다.

4. 이 책의 각 절(section)에는 예제(example)와 연습문제(exercise)가 들어 있는 Lean 파일이 하나씩 대응됩니다.
   이 파일들은 장(chapter)별로 정리된 `MIL` 폴더에서 찾을 수 있습니다.
   우리는 그 폴더를 복사한 뒤, 복사본에서 실험하고 연습문제를 풀어 보기를 강력히 권합니다.
   이렇게 하면 원본을 그대로 보존할 수 있고,
   저장소(repository)가 바뀔 때 갱신(update)하기도 더 쉬워집니다(아래 설명 참고).
   복사본 이름은 `my_files`든 무엇이든 원하는 대로 정하면 되고,
   그 안에서 자신만의 Lean 파일도 만들 수 있습니다.

그다음에는 VS Code의 사이드 패널(side panel)에서 다음과 같이 교재(textbook)를 열 수 있습니다.

1. `ctrl-shift-P`(macOS에서는 `command-shift-P`)를 누릅니다.

2. 나타나는 입력창에 `Lean 4: Docs: Show Documentation Resources`를 입력하고 엔터를 누릅니다.
   (메뉴에서 해당 항목이 강조되면 바로 엔터로 선택할 수 있습니다.)

3. 열리는 창에서 `Mathematics in Lean`을 클릭합니다.

또는 [Gitpod](https://gitpod.io/)를 사용해,
클라우드(cloud)에서 Lean과 VS Code를 실행할 수도 있습니다.
방법은 Github의 Mathematics in Lean
[프로젝트 페이지](https://github.com/leanprover-community/mathematics_in_lean)에 나와 있습니다.
이 경우에도 위에서 설명한 것처럼 MIL 폴더의 복사본에서 작업하기를 권합니다.

이 교재와 연결된 저장소(repository)는 아직도 계속 다듬어지는 작업 중(work in progress)입니다.
`mathematics_in_lean` 폴더 안에서 `git pull`을 실행한 뒤
`lake exe cache get`을 실행하면 저장소를 갱신(update)할 수 있습니다.
(이 설명은 `MIL` 폴더의 내용을 바꾸지 않았다는 가정하에 성립합니다.
그래서 우리가 복사본을 만들라고 권한 것입니다.)

우리는 독자가 `MIL` 폴더의 연습문제를 풀면서,
설명(explanation), 지시(instruction), 힌트(hint)가 담긴 교재를 함께 읽기를 의도하고 있습니다.
텍스트에는 종종 다음과 같은 예제가 들어 있습니다.

```
#eval "Hello, World!"

```

이 예제에 대응하는 내용을 연관된 Lean 파일에서 찾을 수 있을 것입니다.
해당 줄을 클릭하면 VS Code는 `Lean Goal` 창에 Lean의 피드백(feedback)을 보여 주고,
`#eval` 명령 위에 커서를 올리면 그 명령에 대한 Lean의 응답(response)을 팝업(pop-up) 창으로 보여 줍니다.
파일을 직접 수정하고 자신만의 예제를 시도해 보기를 권합니다.

또한 이 책에는 도전적인 연습문제(exercise)가 아주 많이 들어 있습니다.
이것들을 서둘러 지나치지 마세요.
Lean은 수학(mathematics)에 대해 읽기만 하는 것이 아니라,
상호작용적(interactive)으로 수학을 *수행하는 것*에 관한 도구입니다.
연습문제를 실제로 풀어 보는 것은 이 경험의 핵심입니다.
모든 문제를 다 풀 필요는 없습니다.
관련 기술(skill)을 충분히 익혔다고 느껴지면 다음으로 넘어가도 좋습니다.
언제든 각 절(section)에 대응하는 `solutions` 폴더의 풀이와 자신의 답을 비교할 수 있습니다.

## 1.2. 개요(Overview)

간단히 말해 Lean은 *종속 타입 이론(dependent type theory)*이라고 불리는 형식 언어(formal language) 안에서
복잡한 식(complex expression)을 구축하는 도구입니다.

모든 식(expression)은 *타입(type)*을 가지며,
`#check` 명령으로 그 타입을 출력할 수 있습니다.
ℕ 또는 ℕ → ℕ 같은 타입을 갖는 식도 있습니다.
이런 것들은 수학적 객체(mathematical object)입니다.

```
#check 2 + 2

def f (x : ℕ) :=
 x + 3

#check f

```

어떤 식은 `Prop` 타입을 갖습니다.
이런 것들은 수학적 진술(mathematical statement)입니다.

```
#check 2 + 2 = 4

def FermatLastTheorem :=
 ∀ x y z n : ℕ, n > 2 ∧ x * y * z ≠ 0 → x ^ n + y ^ n ≠ z ^ n

#check FermatLastTheorem

```

어떤 식은 `P`라는 타입을 가지는데,
그 `P` 자체가 다시 `Prop` 타입인 경우가 있습니다.
그러한 식은 명제(proposition) `P`의 증명(proof)입니다.

```
theorem easy : 2 + 2 = 4 :=
 rfl

#check easy

theorem hard : FermatLastTheorem :=
 sorry

#check hard

```

`FermatLastTheorem` 타입의 식(expression)을 실제로 구성해서,
Lean이 그것을 그 타입의 항(term)으로 받아들인다면,
그것은 정말 대단한 일을 한 것입니다.
(`sorry`를 쓰는 것은 반칙이고, Lean도 그것을 알고 있습니다.)
이제 여러분은 이 게임의 정체를 알게 되었습니다.
남은 것은 규칙(rule)을 배우는 일뿐입니다.

이 책은 동반 튜토리얼(companion tutorial)인
[Theorem Proving in Lean](https://leanprover.github.io/theorem_proving_in_lean4/)과 상호보완적(complementary)입니다.
그 책은 Lean의 기저 논리 틀(logical framework)과 핵심 문법(core syntax)을 더 철저하게 소개합니다.
*Theorem Proving in Lean*은 새 식기세척기(dishwasher)를 쓰기 전에
사용자 설명서(user manual)를 처음부터 끝까지 다 읽고 싶어 하는 사람을 위한 책에 가깝습니다.
반대로 먼저 *시작(start)* 버튼을 누르고,
냄비 세척 기능(potscrubber feature)은 나중에 알아내는 쪽을 선호하는 사람이라면,
여기서 시작하고 필요할 때 *Theorem Proving in Lean*을 참고하는 편이 더 자연스럽습니다.

*Mathematics in Lean*이 *Theorem Proving in Lean*과 다른 또 하나의 점은,
여기서는 *전술(tactic)*의 사용을 훨씬 더 강조한다는 것입니다.
우리가 복잡한 식(expression)을 구축하려고 한다는 점을 생각하면,
Lean은 이를 수행하는 두 가지 방식을 제공합니다.
하나는 식 자체를 직접 적는 것이고
(즉, 그에 맞는 텍스트 설명을 작성하는 것입니다),
다른 하나는 Lean에게 그것을 어떻게 구성할지에 대한 *지시(instruction)*를 제공하는 것입니다.
예를 들어, 다음 식은
`n`이 짝수(even)라면 `m * n`도 짝수라는 사실의 증명(proof)을 나타냅니다.

```
example : ∀ m n : Nat, Even n → Even (m * n) := fun m n ⟨k, (hk : n = k + k)⟩ ↦
 have hmn : m * n = m * k + m * k := by rw [hk, mul_add]
 show ∃ l, m * n = l + l from ⟨_, hmn⟩

```

이 *증명 항(proof term)*은 한 줄로 더 압축할 수 있습니다.

```
example : ∀ m n : Nat, Even n → Even (m * n) :=
fun m n ⟨k, hk⟩ ↦ ⟨m * k, by rw [hk, mul_add]⟩

```

반면 다음은 같은 정리(theorem)를 증명하는 *전술 스타일 증명(tactic-style proof)*입니다.
`--`로 시작하는 줄은 주석(comment)이므로 Lean이 무시합니다.

```
example : ∀ m n : Nat, Even n → Even (m * n) := by
 -- `m`과 `n`이 자연수라고 하고, `n = 2 * k`라고 가정하자.
 rintro m n ⟨k, hk⟩
 -- `m * n`이 어떤 자연수의 두 배임을 보이면 된다. 이를 `m * k`의 두 배로 보이자.
 use m * k
 -- `n`을 대입하면,
 rw [hk]
 -- 이제 자명하다.
 ring

```

이런 증명을 VS Code에 한 줄씩 입력하면,
Lean은 별도의 창에 *증명 상태(proof state)*를 보여 주어
이미 확립한 사실(fact)과 정리를 증명하기 위해 남아 있는 과제(task)가 무엇인지 알려 줍니다.
줄을 따라가며 증명을 다시 재생(replay)해 볼 수도 있는데,
커서가 놓인 지점의 증명 상태를 Lean이 계속 보여 주기 때문입니다.
이 예제에서는 첫 줄이 `m`과 `n`을 도입(introduce)하고
(원했다면 그 자리에서 이름을 바꿀 수도 있었습니다),
가정(hypothesis) `Even n`을 `k`와 `n = 2 * k`라는 가정으로 분해(decompose)한다는 것을 보게 됩니다.
둘째 줄 `use m * k`는,
`m * n = 2 * (m * k)`를 보여 줌으로써 `m * n`이 짝수임을 보이겠다고 선언하는 역할을 합니다.
그다음 줄은 `rw` 전술(tactic)을 사용해 목표(goal) 안에서 `n`을 `2 * k`로 바꾸는데,
`rw`는 “rewrite”의 약자입니다.
그리고 `ring` 전술은 이렇게 생긴 목표 `m * (2 * k) = 2 * (m * k)`를 해결합니다.

작은 단계(step)들로 증명을 만들어 가면서 점진적 피드백(incremental feedback)을 받을 수 있다는 점은
매우 강력합니다.
그 때문에 전술 증명(tactic proof)은 증명 항(proof term)보다
더 쉽고 더 빠르게 작성되는 경우가 많습니다.
두 방식 사이에 날카로운 구분이 있는 것은 아닙니다.
전술 증명은 증명 항 안에 삽입될 수 있는데,
위 예제의 `by rw [hk, mul_add]`라는 구절이 바로 그런 경우입니다.
반대로, 전술 증명 한가운데에 짧은 증명 항(short proof term)을 넣는 것이 유용한 경우도 자주 보게 됩니다.
그럼에도 이 책에서는 전술(tactic)의 사용에 초점을 맞출 것입니다.

우리의 예제에서 전술 증명도 다음처럼 한 줄로 줄일 수 있습니다.

```
example : ∀ m n : Nat, Even n → Even (m * n) := by
 rintro m n ⟨k, hk⟩; use m * k; rw [hk]; ring

```

여기서는 전술(tactic)을 사용해 작은 증명 단계들을 수행했습니다.
하지만 전술은 상당한 수준의 자동화(automation)를 제공할 수도 있고,
더 긴 계산(calculation)이나 더 큰 추론 단계(inferential step)를 정당화할 수도 있습니다.
예를 들어 짝홀성(parity)에 관한 명제를 단순화하는 특정 규칙(rule)과 함께
Lean의 단순화기(simplifier)를 호출해서,
우리의 정리를 자동으로 증명할 수 있습니다.

```
example : ∀ m n : Nat, Even n → Even (m * n) := by
 intros; simp [*, parity_simps]

```

두 입문서 사이의 또 다른 큰 차이는,
*Theorem Proving in Lean*은 Lean의 코어(core)와 그에 내장된 전술들만 사용하지만,
*Mathematics in Lean*은 Lean의 강력하고 계속 성장하는 라이브러리(library)인 *Mathlib* 위에 세워져 있다는 점입니다.
그 결과 우리는 라이브러리 안에 있는 수학적 객체(mathematical object)와 정리(theorem),
그리고 매우 유용한 전술(tactic) 일부를 실제로 사용하는 법을 보여 줄 수 있습니다.
이 책은 라이브러리 전체를 완전히 개관(overview)하는 용도로 쓰이도록 의도된 것은 아닙니다.
폭넓은 문서(documentation)는 [커뮤니티](https://leanprover-community.github.io/) 웹페이지에 있습니다.
오히려 우리의 목표는 그러한 형식화(formalization)를 떠받치는 사고방식(style of thinking)을 소개하고,
기본적인 진입점(entry point)을 짚어 주어,
독자가 라이브러리를 편안하게 탐색(browse)하면서
스스로 필요한 것을 찾아갈 수 있게 하는 데 있습니다.

상호작용형 정리 증명(interactive theorem proving)은 좌절감을 줄 수도 있고,
학습 곡선(learning curve)도 가파릅니다.
하지만 Lean 커뮤니티는 초심자(newcomer)에게 매우 우호적이며,
[Lean Zulip 채팅 그룹](https://leanprover.zulipchat.com/)에는
질문에 답해 줄 사람들이 하루 종일(round the clock) 있습니다.
우리는 여러분을 그곳에서 보게 되기를 바라며,
머지않아 여러분 역시 그런 질문에 답하고
*Mathlib*의 발전에 기여(contribute)하게 되리라고 믿습니다.

그러니 여러분이 이 임무(mission)를 받아들일 생각이 있다면,
이제 과감히 뛰어드세요.
연습문제를 시도하고, 질문을 들고 Zulip에 오고, 즐기세요.
다만 미리 경고해 두자면,
상호작용형 정리 증명(interactive theorem proving)은 여러분에게
수학(mathematics)과 수학적 추론(mathematical reasoning)을 근본적으로 새로운 방식으로 생각하도록 요구할 것입니다.
여러분의 삶이 예전과 같지 않을 수도 있습니다.

*감사의 말(Acknowledgments).* 이 튜토리얼을 VS Code에서 실행할 수 있는
기반 구조(infrastructure)를 마련해 준 Gabriel Ebner에게 감사드립니다.
또한 Lean 4로 이 자료를 이식(port)하는 데 도움을 준 Kim Morrison과 Mario Carneiro에게도 감사드립니다.
아울러 다음 분들의 도움과 교정(correction)에도 깊이 감사드립니다.
Takeshi Abe,
Julian Berman, Alex Best, Thomas Browning,
Bulwi Cha, Hanson Char, Bryan Gin-ge Chen, Steven Clontz, Mauricio Collaris, Johan Commelin,
Mark Czubin,
Alexandru Duca,
Pierpaolo Frasa,
Denis Gorbachev, Winston de Greef, Mathieu Guay-Paquet,
Marc Huisinga,
Benjamin Jones,
Julian Külshammer,
Victor Liu, Jimmy Lu,
Martin C. Martin, Giovanni Mascellani, John McDowell, Joseph McKinsey, Bhavik Mehta, Isaiah Mindich,
Kabelo Moiloa, Hunter Monroe, Pietro Monticone,
Oliver Nash, Emanuelle Natale, Filippo A. E. Nuccio,
Pim Otte,
Bartosz Piotrowski,
Nicolas Rolland, Keith Rush,
Yannick Seurin, Guilherme Silva, Bernardo Subercaseaux,
Pedro Sánchez Terraf, Matthew Toohey, Alistair Tucker,
Floris van Doorn,
Eric Wieser,
그리고 그 밖의 많은 분들께도 감사드립니다.
우리의 작업은 Hoskinson Center for Formal Mathematics의 부분적 지원(partial support)을 받았습니다.
