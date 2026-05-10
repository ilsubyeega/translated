# Mathematics in Lean — 한국어 번역본 (검수 반영)

기준일: 2026-05-10

범위: README 및 1장부터 13장까지 전체

원칙: 학문적 용어는 가능한 경우 `한국어(English)` 병행 표기, Lean 코드 블록은 원문 유지


---


# Mathematics in Lean

이 튜토리얼(tutorial)은 Lean 4, VS Code, Mathlib에 의존합니다.
교재(textbook)는 온라인과 이 저장소(repository)에서 모두 볼 수 있으며,
[HTML 형식(html format)](https://leanprover-community.github.io/mathematics_in_lean/) 또는
[PDF 문서(pdf document)](https://leanprover-community.github.io/mathematics_in_lean/mathematics_in_lean.pdf)로 제공됩니다.
이 책은 여러분이 컴퓨터에 이 저장소의 복사본(copy)을 두고,
예제(examples)와 연습문제(exercises)를 직접 따라 하면서 읽도록 설계되었습니다.
또는 Github Codespaces나 Gitpod를 사용해
클라우드(cloud)에서 Lean과 VS Code를 실행할 수도 있습니다.

이 버전의 *Mathematics in Lean*은 [Lean 4](https://leanprover.github.io/)와
[Mathlib](https://github.com/leanprover-community/mathlib4)를 기준으로 만들어졌습니다.
Lean 3 버전은
[https://github.com/leanprover-community/mathematics_in_lean3](https://github.com/leanprover-community/mathematics_in_lean3)를 보세요.

## 이 저장소를 컴퓨터에서 사용하는 방법(To use this repository on your computer)

다음을 수행하세요.

1. 다음 [안내(instructions)](https://leanprover-community.github.io/get_started.html)에 따라 Lean 4와 VS Code를 설치합니다.
2. [git](https://git-scm.com/)이 설치되어 있는지 확인합니다.
3. 다음 [안내(instructions)](https://leanprover-community.github.io/install/project.html#working-on-an-existing-project)에 따라
   `mathematics_in_lean` 저장소를 내려받아(fetch) VS Code에서 엽니다.
4. 교재의 각 절(section)에는 예제와 연습문제가 들어 있는 대응 Lean 파일이 있습니다.
   이 파일들은 장(chapter)별로 정리된 `MIL` 폴더(folder)에서 찾을 수 있습니다.
   우리는 그 폴더를 복사(copy)한 뒤,
   그 복사본에서 실험(experiment)하고 연습문제를 풀어 보기를 강력히 권합니다.
   이렇게 하면 원본이 그대로 보존되고,
   저장소가 바뀔 때 업데이트하기도 더 쉬워집니다(아래 설명 참조).
   그 복사본의 이름은 `my_files`든 원하는 어떤 것이든 좋고,
   거기에서 여러분 자신의 Lean 파일도 만들 수 있습니다.

이 단계까지 오면,
웹 브라우저(web browser)에서
[https://leanprover-community.github.io/mathematics_in_lean/](https://leanprover-community.github.io/mathematics_in_lean/)을 열어
교재를 읽고 VS Code에서 연습문제를 풀기 시작할 수 있습니다.

이 교재와 저장소는 아직도 진행 중인 작업(work in progress)입니다.
`mathematics_in_lean` 폴더 안에서 `git pull`을 입력하고,
이어 `lake exe cache get`을 실행하면 저장소를 업데이트할 수 있습니다.
(이는 `MIL` 폴더의 내용을 바꾸지 않았다는 가정 하에서 가능하며,
그래서 우리가 복사본을 만들라고 권한 것입니다.)

## 이 저장소를 Github Codespaces와 함께 사용하는 방법(To use this repository with Github Codespaces)

Lean 설치에 어려움이 있다면,
Github Codespaces를 사용해 브라우저(browser)에서 직접 Lean을 실행할 수 있습니다.
이를 위해서는 Github 계정(account)이 필요합니다.
Github에 로그인되어 있다면 다음을 클릭하세요.

<a href='https://codespaces.new/leanprover-community/mathematics_in_lean' target="_blank" rel="noreferrer noopener"><img src='https://github.com/codespaces/badge.svg' alt='Open in GitHub Codespaces' style='max-width: 100%;'></a>

Machine type이 `4-core`인지 확인한 뒤,
`Create codespace`를 누르세요.
(이 과정에는 몇 분이 걸릴 수 있습니다.)
그러면 클라우드에 가상 머신(virtual machine)이 만들어지고,
Lean과 Mathlib이 설치됩니다.

`MIL` 폴더 안의 아무 `.lean` 파일이나 열면 Lean이 시작되지만,
이 역시 약간의 시간이 걸릴 수 있습니다.
위의 컴퓨터 사용 안내에서 설명했듯이,
`MIL` 디렉터리(directory)의 복사본을 만들어 사용하는 것을 권합니다.
브라우저에서 터미널(terminal)을 열고,
앞서와 마찬가지로 `git pull` 다음 `lake exe cache get`을 입력하면 저장소를 업데이트할 수 있습니다.

Codespaces는 매월 일정 시간의 무료 사용 시간(free hours)을 제공합니다.
작업을 마쳤다면 키보드에서 `Ctrl/Cmd+Shift+P`를 누르고,
`stop current codespace`를 입력하기 시작한 다음,
옵션 목록에서 `Codespaces: Stop Current Codespace`를 선택하세요.
만약 잊더라도 걱정할 필요는 없습니다.
가상 머신은 일정 시간 동안 활동이 없으면 자동으로 멈춥니다.

이전에 사용하던 작업공간(workspace)을 다시 시작하려면
<https://github.com/codespaces>를 방문하세요.

## 이 저장소를 Gitpod와 함께 사용하는 방법(To use this repository with Gitpod)

Gitpod는 Github Codespaces의 대안(alternative)이지만,
전화번호 인증(verify your phone number)이 필요하므로 약간 덜 편리합니다.
Gitpod 계정이 있거나 새로 가입할 의향이 있다면,
브라우저를 다음 주소로 열어 보세요.
[https://gitpod.io/#/https://github.com/leanprover-community/mathematics_in_lean](https://gitpod.io/#/https://github.com/leanprover-community/mathematics_in_lean).
그러면 클라우드에 가상 머신이 만들어지고,
Lean과 Mathlib이 설치됩니다.
그 뒤 저장소의 가상 복사본(virtual copy) 위에서 실행되는
VS Code 창을 보게 됩니다.
위의 컴퓨터 사용 안내에서 설명했듯,
`MIL` 디렉터리의 복사본을 만들어 사용하는 것을 권합니다.
브라우저에서 터미널을 열고,
앞과 같이 `git pull` 다음 `lake exe cache get`을 입력하면 저장소를 업데이트할 수 있습니다.

Gitpod는 매월 50시간의 무료 사용 시간(free hours)을 제공합니다.
작업을 마친 뒤에는 왼쪽 메뉴에서 `Stop workspace`를 선택하세요.
작업공간은 마지막 상호작용(last interaction) 이후 30분이 지나거나,
탭을 닫은 뒤 3분이 지나면 자동으로 멈추어야 합니다.

이전에 사용하던 작업공간을 다시 시작하려면
[https://gitpod.io/workspaces/](https://gitpod.io/workspaces/)로 이동하세요.
필터(filter)를 Active에서 All로 바꾸면,
최근 작업공간(recent workspaces)을 모두 볼 수 있습니다.
작업공간을 고정(pin)하여 활성 목록(active ones)에 유지할 수도 있습니다.

## 기여하기(Contributing)

풀 리퀘스트(PRs)와 이슈(issues)는 상위(source) 저장소(repository)인
[https://github.com/avigad/mathematics_in_lean_source](https://github.com/avigad/mathematics_in_lean_source)에 올려야 합니다.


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


# 2. 기초(Basics)

이 장의 목적은 Lean에서 수학적 추론(mathematical reasoning)의 기본 요소(nuts and bolts),
즉 계산(calculating), 보조정리(lemma)와 정리(theorem)의 적용,
그리고 일반적 구조(generic structure)에 대한 추론을 소개하는 데 있습니다.

## 2.1. 계산(Calculating)

우리는 보통 수학적 계산(mathematical calculation)을 수행할 때
그것을 증명(proof)이라고 생각하지는 않습니다.
하지만 Lean이 요구하듯 계산의 각 단계를 정당화(justify)하면,
그 전체 결과는 계산의 왼쪽 항(left-hand side)이 오른쪽 항(right-hand side)과 같다는 사실의 증명이 됩니다.

Lean에서는 정리(theorem)를 진술하는 것이 곧 목표(goal)를 진술하는 것과 같습니다.
즉, 그 정리를 증명하겠다는 목표를 세우는 것입니다.
Lean은 재작성 전술(rewriting tactic) `rw`를 제공하는데,
이 전술은 목표(goal) 안에서 항등식(identity)의 왼쪽을 오른쪽으로 바꾸어 줍니다.
`a`, `b`, `c`가 실수(real number)라면,
`mul_assoc a b c`는 `a * b * c = a * (b * c)`라는 항등식이고,
`mul_comm a b`는 `a * b = b * a`라는 항등식입니다.
Lean에는 보통 이런 사실을 명시적으로 언급하지 않아도 되는 자동화(automation)가 있지만,
설명을 위해서는 이런 정리들을 직접 보는 것이 유익합니다.
Lean에서는 곱셈(multiplication)이 왼쪽 결합(left-associative)이므로,
`mul_assoc`의 왼쪽 항은 `(a * b) * c`라고 써도 됩니다.
하지만 Lean의 표기 관습(notational convention)을 의식해서,
Lean이 괄호(parenthesis)를 생략하는 곳에서는 우리도 생략하는 것이 대체로 좋은 스타일(style)입니다.

`rw`를 직접 써 봅시다.

```
example (a b c : ℝ) : a * b * c = b * (a * c) := by
 rw [mul_comm a b]
 rw [mul_assoc b a c]

```

연관된 예제 파일의 맨 앞 `import` 줄은
Mathlib에서 실수(real number) 이론과 유용한 자동화(automation)를 가져옵니다(import).
간결함(brevity)을 위해,
교재 본문에서는 이런 정보들을 보통 생략합니다.

무슨 일이 일어나는지 보기 위해 자유롭게 내용을 바꾸어 보세요.
VS Code에서는 `ℝ` 문자를 `\R` 또는 `\real`로 입력할 수 있습니다.
공백(space)이나 탭(tab) 키를 누르기 전까지는 기호(symbol)가 나타나지 않습니다.
Lean 파일을 읽다가 기호 위에 마우스를 올리면,
VS Code가 그 기호를 입력하는 데 사용할 수 있는 문법(syntax)을 보여 줍니다.
사용 가능한 모든 축약(abbreviation)을 보고 싶다면 Ctrl-Shift-P를 누른 뒤
`Lean 4: Show Unicode Input Abbreviations` 명령에 접근하기 위해 `abbreviations`를 입력하면 됩니다.
키보드에서 역슬래시(backslash)를 입력하기 어렵다면,
`lean4.input.leader` 설정을 바꾸어 선행 문자(leading character)를 변경할 수 있습니다.

커서(cursor)가 전술 증명(tactic proof)의 중간에 놓여 있으면,
Lean은 *Lean Infoview* 창에서 현재 *증명 상태(proof state)*를 보여 줍니다.
증명의 각 단계를 지나 커서를 옮길 때마다,
상태(state)가 어떻게 바뀌는지 볼 수 있습니다.
Lean의 전형적인 증명 상태는 다음과 같이 생길 수 있습니다.

```
1 goal
x y : ℕ,
h₁ : Prime x,
h₂ : ¬Even x,
h₃ : y > x
⊢ y ≥ 4

```

`⊢`로 시작하는 줄 이전의 줄들은 *문맥(context)*을 나타냅니다.
즉, 현재 사용 가능한 객체(object)와 가정(assumption)입니다.
이 예제에는 자연수(natural number)인 `x`, `y`라는 두 객체가 있고,
`h₁`, `h₂`, `h₃`라는 이름이 붙은 세 개의 가정도 있습니다.
Lean에서는 문맥(context)에 있는 모든 항목에 식별자(identifier)가 붙습니다.
이 아래첨자(subscript)가 붙은 라벨(label)은 `h\1`, `h\2`, `h\3`처럼 입력할 수 있지만,
합법적인 식별자라면 무엇이든 괜찮습니다.
예를 들어 `h1`, `h2`, `h3`를 써도 되고,
`foo`, `bar`, `baz`를 써도 됩니다.
마지막 줄은 *목표(goal)*, 즉 증명해야 할 사실(fact)을 나타냅니다.
어떤 사람들은 증명해야 할 사실을 *타깃(target)*이라 부르고,
문맥과 타깃을 합친 전체를 *목표(goal)*라고 부르기도 합니다.
실제로는 의도된 의미가 대개 분명합니다.

이제 다음 항등식(identity)들을 증명해 보세요.
각 경우 `sorry`를 전술 증명(tactic proof)으로 바꾸면 됩니다.
`rw` 전술에서는 왼쪽 화살표(left arrow) `\l`을 사용해 항등식(identity)을 뒤집을 수 있습니다.
예를 들어 `rw [← mul_assoc a b c]`는
현재 목표에서 `a * (b * c)`를 `a * b * c`로 바꿉니다.
이때 왼쪽 화살표는 `mul_assoc`가 제공하는 항등식에서 오른쪽에서 왼쪽으로 간다는 뜻일 뿐,
목표(goal)의 왼쪽이나 오른쪽과는 관계가 없다는 점에 유의하세요.

```
example (a b c : ℝ) : c * b * a = b * (a * c) := by
 sorry

example (a b c : ℝ) : a * (b * c) = b * (a * c) := by
 sorry

```

`mul_assoc`, `mul_comm` 같은 항등식(identity)은 인자(argument) 없이도 사용할 수 있습니다.
이 경우 재작성 전술(rewrite tactic)은 목표(goal) 안의 식(expression) 가운데
왼쪽 항과 일치하는 첫 번째 패턴(pattern)을 찾아 바꿉니다.

```
example (a b c : ℝ) : a * b * c = b * c * a := by
 rw [mul_assoc]
 rw [mul_comm]

```

또한 *부분적(partial)* 정보만 줄 수도 있습니다.
예를 들어 `mul_comm a`는 `a * ?` 형태의 아무 패턴이나 찾아서
`? * a`로 바꿉니다.
다음 예제들 중 첫 번째는 인자를 전혀 주지 않고,
두 번째는 인자 하나만 주어 풀어 보세요.

```
example (a b c : ℝ) : a * (b * c) = b * (c * a) := by
 sorry

example (a b c : ℝ) : a * (b * c) = b * (a * c) := by
 sorry

```

`rw`는 지역 문맥(local context)에 있는 사실(fact)에도 사용할 수 있습니다.

```
example (a b c d e f : ℝ) (h : a * b = c * d) (h' : e = f) : a * (b * e) = c * (d * f) := by
 rw [h']
 rw [← mul_assoc]
 rw [h]
 rw [mul_assoc]

```

다음 문제도 풀어 보세요.
두 번째 문제에서는 정리(theorem) `sub_self`를 사용할 수 있습니다.

```
example (a b c d e f : ℝ) (h : b * c = e * f) : a * b * c * d = a * e * f * d := by
 sorry

example (a b c d : ℝ) (hyp : c = b * a - d) (hyp' : d = a * b) : c = 0 := by
 sorry

```

대괄호(square bracket) 안에 관련 항등식(identity)을 쉼표(comma)로 나열하면,
여러 재작성(rewrite)을 한 명령(command)으로 수행할 수도 있습니다.

```
example (a b c d e f : ℝ) (h : a * b = c * d) (h' : e = f) : a * (b * e) = c * (d * f) := by
 rw [h', ← mul_assoc, h, mul_assoc]

```

이 경우에도 재작성 목록(list)에서 쉼표 뒤에 커서를 두면,
점진적 진행 상황(incremental progress)을 계속 확인할 수 있습니다.

또 다른 요령은, 예제(example)나 정리(theorem) 바깥에서
변수(variable)를 한 번에 선언(declare)하는 것입니다.
그러면 Lean이 그것들을 자동으로 포함해 줍니다.

```
variable (a b c d e f : ℝ)

example (h : a * b = c * d) (h' : e = f) : a * (b * e) = c * (d * f) := by
 rw [h', ← mul_assoc, h, mul_assoc]

```

위 증명의 시작 부분에서 전술 상태(tactic state)를 살펴보면,
Lean이 실제로 모든 변수를 포함했다는 것을 확인할 수 있습니다.
`section ... end` 블록(block)에 넣으면
그 선언(declaration)의 범위(scope)를 제한할 수 있습니다.
마지막으로, 서론에서 보았듯 Lean에는
식(expression)의 타입(type)을 확인하는 명령(command)이 있습니다.

```
section
variable (a b c : ℝ)

#check a
#check a + b
#check (a : ℝ)
#check mul_comm a b
#check (mul_comm a b : a * b = b * a)
#check mul_assoc c a b
#check mul_comm a
#check mul_comm

end

```

`#check` 명령은 객체(object)와 사실(fact) 모두에 대해 작동합니다.
`#check a`에 대해 Lean은 `a`의 타입(type)이 `ℝ`라고 보고합니다.
`#check mul_comm a b`에 대해서는,
`mul_comm a b`가 `a * b = b * a`라는 사실의 증명(proof)이라고 알려 줍니다.
`#check (a : ℝ)` 명령은 `a`의 타입이 `ℝ`라는 우리의 기대를 명시하는 것이고,
그렇지 않으면 Lean이 오류(error)를 발생시킵니다.
마지막 세 개의 `#check` 명령 출력은 나중에 설명하겠지만,
그동안 직접 살펴보고 자신만의 `#check` 명령을 실험해 보아도 좋습니다.

예제를 몇 개 더 해 봅시다.
정리(theorem) `two_mul a`는 `2 * a = a + a`라고 말합니다.
정리 `add_mul`, `mul_add`는 곱셈의 덧셈에 대한 분배법칙(distributivity)을 나타내고,
정리 `add_assoc`는 덧셈의 결합법칙(associativity)을 나타냅니다.
정확한 진술(statement)은 `#check` 명령으로 확인해 보세요.

```
example : (a + b) * (a + b) = a * a + 2 * (a * b) + b * b := by
 rw [mul_add, add_mul, add_mul]
 rw [← add_assoc, add_assoc (a * a)]
 rw [mul_comm b a, ← two_mul]

```

이 증명은 편집기(editor) 안에서 한 단계씩 따라가면 이해할 수 있지만,
그 자체만으로는 읽기 어렵습니다.
Lean은 이런 종류의 증명을 더 구조적으로 작성할 수 있도록
`calc` 키워드(keyword)를 제공합니다.

```
example : (a + b) * (a + b) = a * a + 2 * (a * b) + b * b :=
 calc
 (a + b) * (a + b) = a * a + b * a + (a * b + b * b) := by
 rw [mul_add, add_mul, add_mul]
 _ = a * a + (b * a + a * b) + b * b := by
 rw [← add_assoc, add_assoc (a * a)]
 _ = a * a + 2 * (a * b) + b * b := by
 rw [mul_comm b a, ← two_mul]

```

증명이 `by`로 시작하지 않는다는 점에 주목하세요.
`calc`로 시작하는 식(expression)은 *증명 항(proof term)*입니다.
`calc` 식은 전술 증명(tactic proof) 안에서도 사용할 수 있지만,
그 경우 Lean은 그 결과로 만들어진 증명 항을 사용해 목표(goal)를 해결하라는 지시로 해석합니다.
`calc` 문법(syntax)은 다소 예민합니다.
밑줄(underscore)과 정당화(justification)는 위 형식을 따라야 합니다.
Lean은 들여쓰기(indentation)를 이용해
전술 블록(tactic block)이나 `calc` 블록이 어디서 시작하고 끝나는지 판단하므로,
위 증명에서 들여쓰기를 바꾸어 보며 어떤 일이 일어나는지 확인해 보세요.

`calc` 증명을 작성하는 한 가지 방법은,
먼저 각 단계의 정당화(justification)에 `sorry`를 넣어 개요(outline)를 만들고,
Lean이 그 표현식을 일단 받아들이는지 확인한 뒤,
각 단계를 전술(tactic)로 채워 넣는 것입니다.

```
example : (a + b) * (a + b) = a * a + 2 * (a * b) + b * b :=
 calc
 (a + b) * (a + b) = a * a + b * a + (a * b + b * b) := by
 sorry
 _ = a * a + (b * a + a * b) + b * b := by
 sorry
 _ = a * a + 2 * (a * b) + b * b := by
 sorry

```

다음 항등식(identity)은 순수한 `rw` 증명과,
더 구조화된 `calc` 증명 두 방식으로 모두 증명해 보세요.

```
example : (a + b) * (c + d) = a * c + a * d + b * c + b * d := by
 sorry

```

다음 연습문제(exercise)는 조금 더 어렵습니다.
아래 나열된 정리(theorem)들을 사용할 수 있습니다.

```
example (a b : ℝ) : (a + b) * (a - b) = a ^ 2 - b ^ 2 := by
 sorry

#check pow_two a
#check mul_sub a b c
#check add_mul a b c
#check add_sub a b c
#check sub_sub a b c
#check add_zero a

```

문맥(context)에 있는 가정(assumption) 안에서도 재작성(rewrite)을 수행할 수 있습니다.
예를 들어 `rw [mul_comm a b] at hyp`는
가정 `hyp` 안의 `a * b`를 `b * a`로 바꿉니다.

```
example (a b c d : ℝ) (hyp : c = d * a + b) (hyp' : b = a * d) : c = 2 * a * d := by
 rw [hyp'] at hyp
 rw [mul_comm d a] at hyp
 rw [← two_mul (a * d)] at hyp
 rw [← mul_assoc 2 a d] at hyp
 exact hyp

```

마지막 단계에서 `exact` 전술(tactic)이 `hyp`를 사용해 목표(goal)를 해결할 수 있는 이유는,
그 시점에서 `hyp`가 목표와 정확히 일치하기 때문입니다.

이 절의 마지막으로,
Mathlib은 `ring` 전술(tactic)이라는 유용한 자동화 도구를 제공합니다.
이 전술은 국소 가정(local assumption)을 사용하지 않고,
오직 환 공리(ring axiom)만으로 따라 나오는 임의의 가환환(commutative ring) 항등식(identity)을 증명하도록 설계되었습니다.

```
example : c * b * a = b * (a * c) := by
 ring

example : (a + b) * (a + b) = a * a + 2 * (a * b) + b * b := by
 ring

example : (a + b) * (a - b) = a ^ 2 - b ^ 2 := by
 ring

example (hyp : c = d * a + b) (hyp' : b = a * d) : c = 2 * a * d := by
 rw [hyp, hyp']
 ring

```

`ring` 전술은 `Mathlib.Data.Real.Basic`를 가져올 때 간접적으로 함께 import되지만,
다음 절에서 보겠듯이 실수(real number) 이외의 구조(structure)에 대한 계산에도 사용할 수 있습니다.
원한다면 `import Mathlib.Tactic` 명령으로 명시적으로 가져올 수도 있습니다.
다른 흔한 대수 구조(algebraic structure)를 위한 유사한 전술도 뒤에서 보게 됩니다.

`rw`에는 `nth_rw`라는 변형(variation)도 있는데,
이것을 사용하면 목표(goal) 안의 특정 출현(occurrence)만 선택해 바꿀 수 있습니다.
가능한 일치(match)는 1부터 번호가 매겨지므로,
다음 예제에서 `nth_rw 2 [h]`는 두 번째 `a + b`를 `c`로 바꿉니다.

```
example (a b c : ℕ) (h : a + b = c) : (a + b) * (a + b) = a * c + b * c := by
 nth_rw 2 [h]
 rw [add_mul]

```

## 2.2. 대수 구조에서 항등식 증명하기(Proving Identities in Algebraic Structures)

수학적으로 환(ring)은 객체(object)들의 모임(collection) `R`,
연산(operation) `+`, `×`, 상수(constant) `0`, `1`,
그리고 `x ↦ -x`라는 연산을 갖춘 구조(structure)로서 다음을 만족합니다.

* `R`은 `+`에 대해 *아벨 군(abelian group)*을 이루며,
  `0`은 덧셈 항등원(additive identity)이고 음수화(negation)는 역원(inverse)입니다.

* 곱셈(multiplication)은 항등원(identity) `1`을 갖는 결합적(associative) 연산이며,
  덧셈(addition)에 대해 분배(distribute)됩니다.

Lean에서는 이 객체들의 모임을 *타입(type)* `R`으로 표현합니다.
환 공리(ring axiom)는 다음과 같습니다.

```
variable (R : Type*) [Ring R]

#check (add_assoc : ∀ a b c : R, a + b + c = a + (b + c))
#check (add_comm : ∀ a b : R, a + b = b + a)
#check (zero_add : ∀ a : R, 0 + a = a)
#check (neg_add_cancel : ∀ a : R, -a + a = 0)
#check (mul_assoc : ∀ a b c : R, a * b * c = a * (b * c))
#check (mul_one : ∀ a : R, a * 1 = a)
#check (one_mul : ∀ a : R, 1 * a = a)
#check (mul_add : ∀ a b c : R, a * (b + c) = a * b + a * c)
#check (add_mul : ∀ a b c : R, (a + b) * c = a * c + b * c)

```

첫 줄의 대괄호(square bracket)에 대해서는 뒤에서 더 배우게 되겠지만,
지금은 이 선언(declaration)이 타입(type) `R`과,
`R` 위의 환 구조(ring structure)를 우리에게 제공한다고만 이해해도 충분합니다.
그러면 Lean은 `R`의 원소(element)에 대해 일반적인 환 표기(generic ring notation)를 사용할 수 있게 하고,
환에 관한 정리(theorem) 라이브러리를 활용할 수 있게 합니다.

정리(theorem) 이름들 가운데 일부는 이미 익숙할 것입니다.
지난 절에서 실수(real number)에 대해 계산할 때 사용했던 바로 그 이름들이기 때문입니다.
Lean은 자연수(natural number)나 정수(integer) 같은 구체적 수학 구조(concrete mathematical structure)에 대해서만 아니라,
공리적으로 특징지어진 환(ring) 같은 추상 구조(abstract structure)에 대해서도 강력합니다.
더 나아가 Lean은 추상 구조와 구체 구조 모두에 대해 *일반적 추론(generic reasoning)*을 지원하며,
적절한 인스턴스(instance)를 인식하도록 훈련되어 있습니다.
그래서 환에 대한 어떤 정리든 정수 `ℤ`, 유리수 `ℚ`, 복소수 `ℂ` 같은 구체적 환(concrete ring)에 적용할 수 있습니다.
또한 순서환(ordered ring)이나 체(field)처럼
환을 확장(extend)하는 추상 구조의 임의의 인스턴스에도 적용할 수 있습니다.

하지만 실수(real number)의 중요한 성질이 모두 임의의 환(arbitrary ring)에서 성립하는 것은 아닙니다.
예를 들어 실수에서의 곱셈은 가환적(commutative)이지만,
일반적인 환에서는 그렇지 않습니다.
선형대수학(linear algebra)을 배운 적이 있다면,
각 `n`에 대해 실수 `n × n` 행렬(matrix)들이
보통 가환성이 성립하지 않는 환을 이룬다는 것을 알 것입니다.
반면 `R`을 *가환환(commutative ring)*으로 선언하면,
지난 절의 정리(theorem)들은 `ℝ`를 `R`로 바꾸어도 모두 계속 성립합니다.

```
variable (R : Type*) [CommRing R]
variable (a b c d : R)

example : c * b * a = b * (a * c) := by ring

example : (a + b) * (a + b) = a * a + 2 * (a * b) + b * b := by ring

example : (a + b) * (a - b) = a ^ 2 - b ^ 2 := by ring

example (hyp : c = d * a + b) (hyp' : b = a * d) : c = 2 * a * d := by
 rw [hyp, hyp']
 ring

```

다른 모든 증명도 바뀌지 않은 채 그대로 통과한다는 것은 직접 확인해 보기 바랍니다.
`by ring`, `by linarith`, `by sorry`처럼 증명이 짧을 때는,
`by`와 같은 줄에 써도 흔하고 허용되는 스타일(style)입니다.
좋은 증명 작성 스타일(proof-writing style)은
간결함(concision)과 가독성(readability) 사이의 균형을 잡아야 합니다.

이 절의 목표는 지난 절에서 익힌 기술(skill)을 강화하고,
그것을 환(ring)에 대한 공리적 추론(axiomatic reasoning)에 적용하는 것입니다.
우리는 위에 나열한 공리(axiom)에서 출발하여,
그로부터 다른 사실(fact)을 유도(derive)할 것입니다.
우리가 증명하는 사실들 대부분은 이미 Mathlib에 들어 있습니다.
라이브러리 내용(contents)과 이름 짓기 관례(naming convention)를 익히는 데 도움이 되도록,
여기서는 우리가 증명한 버전에도 같은 이름을 붙이겠습니다.

Lean은 프로그래밍 언어(programming language)와 비슷한 조직 메커니즘(organizational mechanism)을 제공합니다.
정의(definition)나 정리(theorem) `foo`가 *네임스페이스(namespace)* `bar` 안에 도입(introduce)되면,
전체 이름(full name)은 `bar.foo`가 됩니다.
나중에 `open bar` 명령으로 그 네임스페이스를 *연다(open)*면,
짧은 이름 `foo`를 사용할 수 있습니다.
이름 충돌(name clash)로 인한 오류(error)를 피하기 위해,
다음 예제에서는 라이브러리 정리들의 우리 버전을
`MyRing.`이라는 새로운 네임스페이스에 넣겠습니다.

다음 예제는 `add_zero`와 `add_neg_cancel`이
환 공리(ring axiom)로 꼭 필요하지 않음을 보여 줍니다.
나머지 공리들로부터 유도되기 때문입니다.

```
namespace MyRing
variable {R : Type*} [Ring R]

theorem add_zero (a : R) : a + 0 = a := by rw [add_comm, zero_add]

theorem add_neg_cancel (a : R) : a + -a = 0 := by rw [add_comm, neg_add_cancel]

#check MyRing.add_zero
#check add_zero

end MyRing

```

이것의 효과는,
라이브러리 안의 정리(theorem)를 잠시 다시 증명한 뒤,
그다음에는 다시 라이브러리 버전을 계속 사용할 수 있다는 것입니다.
하지만 속임수는 쓰지 마세요.
뒤따르는 연습문제(exercise)에서는,
이 절의 앞부분에서 이미 증명한 환에 관한 일반 사실(general fact)만 사용하도록 주의하세요.

(세심하게 보고 있었다면,
`(R : Type*)`의 둥근 괄호(round bracket)를
`{R : Type*}`의 중괄호(curly bracket)로 바꾸었다는 점을 눈치챘을 것입니다.
이것은 `R`을 *암묵적 인자(implicit argument)*로 선언한 것입니다.
잠시 후 그 의미를 설명하겠지만,
그동안은 너무 걱정하지 않아도 됩니다.)

다음은 유용한 정리(theorem)입니다.

```
theorem neg_add_cancel_left (a b : R) : -a + (a + b) = b := by
 rw [← add_assoc, neg_add_cancel, zero_add]

```

이 정리의 대응 버전(companion version)을 증명해 보세요.

```
theorem add_neg_cancel_right (a b : R) : a + b + -b = a := by
 sorry

```

이것들을 사용하여 다음을 증명하세요.

```
theorem add_left_cancel {a b c : R} (h : a + b = a + c) : b = c := by
 sorry

theorem add_right_cancel {a b c : R} (h : a + b = c + b) : a = c := by
 sorry

```

충분히 계획을 세우면,
각 정리는 세 번의 재작성(rewrite)만으로도 증명할 수 있습니다.

이제 중괄호(curly bracket)의 의미를 설명하겠습니다.
문맥(context)에 `a`, `b`, `c`와 가정 `h : a + b = a + c`가 있고,
거기서 `b = c`를 결론(conclusion)으로 얻고 싶다고 합시다.
Lean에서는 정리(theorem)를 객체(object)에 적용하는 것과 똑같이
가정(hypothesis)과 사실(fact)에도 적용할 수 있으므로,
처음에는 `add_left_cancel a b c h`가 `b = c`의 증명(proof)일 것이라고 생각할 수 있습니다.
하지만 `h` 자체가 우리가 염두에 둔 객체가 `a`, `b`, `c`임을 분명히 말해 주고 있으므로,
이를 모두 명시적으로 쓰는 것은 중복(redundant)입니다.
이 경우에는 몇 글자 더 입력하는 것이 큰 부담은 아니지만,
보다 복잡한 식(expression)에 `add_left_cancel`을 적용하려 한다면
그 식을 매번 쓰는 것은 번거로울 것입니다.
이럴 때 Lean은 어떤 인자를 *암묵적(implicit)*으로 표시하게 해 주는데,
이는 그 인자를 생략하고 나중 인자나 가정으로부터 추론(infer)하라는 뜻입니다.
`{a b c : R}`의 중괄호가 바로 그 역할을 합니다.
따라서 위 정리의 진술 아래에서는,
올바른 식은 단순히 `add_left_cancel h`입니다.

이를 보여 주기 위해,
`a * 0 = 0`이 환 공리(ring axiom)로부터 따라 나옴을 증명해 봅시다.

```
theorem mul_zero (a : R) : a * 0 = 0 := by
 have h : a * 0 + a * 0 = a * 0 + 0 := by
 rw [← mul_add, add_zero, add_zero]
 rw [add_left_cancel h]

```

여기서는 새로운 요령을 사용했습니다.
증명을 한 단계씩 따라가 보면 무슨 일이 일어나는지 볼 수 있습니다.
`have` 전술(tactic)은 새로운 목표(goal)
`a * 0 + a * 0 = a * 0 + 0`를 도입(introduce)하는데,
그 문맥(context)은 원래 목표와 같습니다.
다음 줄이 들여쓰기되어 있다는 사실은,
Lean이 이 새 목표를 증명하기 위한 전술 블록(tactic block)을 기대하고 있음을 뜻합니다.
그래서 들여쓰기(indentation)는 모듈식(modular) 증명 스타일을 촉진합니다.
들여쓰기된 부분증명(subproof)이 `have`가 도입한 목표를 해결하는 것입니다.
그다음에는 다시 원래 목표를 증명하는 상태로 돌아오지만,
이제 새로운 가정 `h`가 추가되어 있습니다.
한번 증명했으므로 이제 자유롭게 사용할 수 있는 것입니다.
이 시점에서 목표(goal)는 정확히 `add_left_cancel h`의 결과와 같습니다.

같은 방식으로 `apply add_left_cancel h` 또는 `exact add_left_cancel h`로도
증명을 마칠 수 있었습니다.
`exact` 전술은 인자로 현재 목표를 완전히 증명하는 증명 항(proof term)을 받으며,
추가 목표를 만들지 않습니다.
`apply` 전술은 그 변형(variant)으로,
인자가 반드시 완전한 증명일 필요는 없습니다.
부족한 부분은 Lean이 자동으로 추론하거나,
새로운 목표(new goal)로 남깁니다.
기술적으로는 `exact`가 `apply`보다 약하므로 중복처럼 보일 수 있지만,
사람 독자에게 증명 스크립트(proof script)를 조금 더 분명하게 보여 주고,
라이브러리(library)가 변할 때 유지보수(maintain)하기 쉽게 해 줍니다.

곱셈(multiplication)은 가환적(commutative)이라고 가정하지 않았으므로,
다음 정리도 약간의 노력이 필요합니다.

```
theorem zero_mul (a : R) : 0 * a = 0 := by
 sorry

```

이제 다음 연습문제에서 각 `sorry`도
증명(proof)으로 바꿀 수 있어야 합니다.
여전히 이 절에서 확립한 환에 관한 사실만 사용하세요.

```
theorem neg_eq_of_add_eq_zero {a b : R} (h : a + b = 0) : -a = b := by
 sorry

theorem eq_neg_of_add_eq_zero {a b : R} (h : a + b = 0) : a = -b := by
 sorry

theorem neg_zero : (-0 : R) = 0 := by
 apply neg_eq_of_add_eq_zero
 rw [add_zero]

theorem neg_neg (a : R) : - -a = a := by
 sorry

```

세 번째 정리에서 `0` 대신 `(-0 : R)`라는 주석(annotation)을 써야 했던 이유는,
`R`을 지정하지 않으면 Lean이 우리가 어느 `0`을 뜻하는지 추론할 수 없기 때문입니다.
기본값(default)으로는 자연수(natural number)의 `0`로 해석됩니다.

Lean에서는 환(ring)에서의 뺄셈(subtraction)이
가법 역원(additive inverse)을 더하는 것과 같다는 사실을 증명할 수 있습니다.

```
example (a b : R) : a - b = a + -b :=
 sub_eq_add_neg a b

```

실수(real number)에서는 이것이 *정의(definition)* 자체입니다.

```
example (a b : ℝ) : a - b = a + -b :=
 rfl

example (a b : ℝ) : a - b = a + -b := by
 rfl

```

증명 항(proof term) `rfl`은 “reflexivity”의 줄임말입니다.
이를 `a - b = a + -b`의 증명으로 제시하면,
Lean은 정의(definition)를 펼쳐(unfold) 양변이 같은 것임을 인식합니다.
`rfl` 전술도 같은 일을 합니다.
이것은 Lean의 기저 논리(underlying logic)에서 말하는 *정의적 동등성(definitional equality)*의 한 예입니다.
이는 `sub_eq_add_neg`로 재작성(rewrite)하여 `a - b`를 `a + -b`로 바꿀 수 있을 뿐 아니라,
어떤 문맥에서는 실수(real number)를 다루는 동안
양변을 서로 바꾸어 써도 된다는 뜻입니다.
예를 들어 이제 여러분은 지난 절의 정리 `self_sub`를 증명할 만큼 충분한 정보를 가지고 있습니다.

```
theorem self_sub (a : R) : a - a = 0 := by
 sorry

```

이 정리를 `rw`로 증명할 수 있음을 보여 보세요.
또한 임의의 환 `R` 대신 실수(real number)를 넣으면,
`apply` 또는 `exact`만으로도 증명할 수 있습니다.

Lean은 임의의 환에서 `1 + 1 = 2`가 성립한다는 것을 알고 있습니다.
약간의 노력만 더하면,
지난 절의 정리 `two_mul`도 증명할 수 있습니다.

```
theorem one_add_one_eq_two : 1 + 1 = (2 : R) := by
 norm_num

theorem two_mul (a : R) : 2 * a = a + a := by
 sorry

```

이 절의 마지막으로,
위에서 확립한 덧셈(addition)과 음수화(negation)에 관한 사실들 가운데 일부는
환 공리(ring axiom) 전체의 힘을 필요로 하지 않으며,
심지어 덧셈의 가환성(commutativity)도 필요로 하지 않는다는 점을 지적해 두겠습니다.
더 약한 개념인 *군(group)*은 다음과 같이 공리화(axiomatize)할 수 있습니다.

```
variable (A : Type*) [AddGroup A]

#check (add_assoc : ∀ a b c : A, a + b + c = a + (b + c))
#check (zero_add : ∀ a : A, 0 + a = a)
#check (neg_add_cancel : ∀ a : A, -a + a = 0)

```

군 연산(group operation)이 가환적(commutative)일 때는 가법 표기(additive notation)를,
그렇지 않을 때는 승법 표기(multiplicative notation)를 사용하는 것이 관례(convention)입니다.
그래서 Lean은 가법 버전(additive version)뿐 아니라
승법 버전(multiplicative version)도 정의합니다
(그리고 그 아벨 변형(abelian variant)인 `AddCommGroup`, `CommGroup`도 함께 정의합니다).

```
variable {G : Type*} [Group G]

#check (mul_assoc : ∀ a b c : G, a * b * c = a * (b * c))
#check (one_mul : ∀ a : G, 1 * a = a)
#check (inv_mul_cancel : ∀ a : G, a⁻¹ * a = 1)

```

자신감이 있다면,
이 공리들만 사용해 다음 군(group) 관련 사실들을 증명해 보세요.
그 과정에서 여러 보조정리(helper lemma)를 먼저 증명해야 할 것입니다.
이 절에서 다룬 증명들이 힌트가 됩니다.

```
theorem mul_inv_cancel (a : G) : a * a⁻¹ = 1 := by
 sorry

theorem mul_one (a : G) : a * 1 = a := by
 sorry

theorem mul_inv_rev (a b : G) : (a * b)⁻¹ = b⁻¹ * a⁻¹ := by
 sorry

```

이 보조정리들을 매번 직접 호출(explicitly invoke)하는 것은 번거롭기 때문에,
Mathlib은 대부분의 경우를 처리하기 위한 `ring` 유사 전술(tactic)을 제공합니다.
비가환 승법 군(non-commutative multiplicative group)에는 `group`,
아벨 가법 군(abelian additive group)에는 `abel`,
비가환환(non-commutative ring)에는 `noncomm_ring`이 있습니다.
대수 구조(algebraic structure)는 `Ring`, `CommRing`이라 부르는데,
전술 이름은 `noncomm_ring`, `ring`인 것이 이상하게 보일 수 있습니다.
이는 부분적으로는 역사적 이유 때문이지만,
더 자주 쓰이는 가환환용 전술(tactic)에 더 짧은 이름을 주는 편의성 때문이기도 합니다.

## 2.3. 정리와 보조정리 사용하기(Using Theorems and Lemmas)

재작성(rewriting)은 등식(equation)을 증명하는 데는 훌륭하지만,
다른 종류의 정리(theorem)는 어떨까요?
예를 들어 `b ≤ c`일 때 `a + e^b ≤ a + e^c`가 성립한다는 것과 같은 부등식(inequality)은 어떻게 증명할 수 있을까요?
우리는 이미 정리(theorem)를 인자(argument)와 가정(hypothesis)에 적용할 수 있고,
`apply`, `exact` 전술로 목표(goal)를 해결할 수 있다는 것을 보았습니다.
이 절에서는 그 도구들을 본격적으로 활용하겠습니다.

라이브러리 정리 `le_refl`과 `le_trans`를 생각해 봅시다.

```
#check (le_refl : ∀ a : ℝ, a ≤ a)
#check (le_trans : a ≤ b → b ≤ c → a ≤ c)

```

[3.1절](C03_Logic.html#implication-and-the-universal-quantifier)에서 더 자세히 설명하겠지만,
`le_trans`의 진술에 있는 암묵적 괄호(implicit parenthesis)는 오른쪽으로 결합하므로,
이는 `a ≤ b → (b ≤ c → a ≤ c)`로 해석해야 합니다.
라이브러리 설계자들은 `le_trans`의 인자 `a`, `b`, `c`를 암묵적(implicit)으로 설정했기 때문에,
Lean은 여러분이 그것들을 명시적으로 제공하는 것을 허용하지 않습니다
(정말로 고집한다면 예외가 있지만 그것도 나중에 이야기하겠습니다).
대신 사용되는 문맥(context)에서 그것들을 추론(infer)하기를 기대합니다.
예를 들어 문맥에 `h : a ≤ b`, `h' : b ≤ c`가 있으면,
다음은 모두 올바르게 작동합니다.

```
variable (h : a ≤ b) (h' : b ≤ c)

#check (le_refl : ∀ a : Real, a ≤ a)
#check (le_refl a : a ≤ a)
#check (le_trans : a ≤ b → b ≤ c → a ≤ c)
#check (le_trans h : b ≤ c → a ≤ c)
#check (le_trans h h' : a ≤ c)

```

`apply` 전술은 일반 명제(general statement)나 함의(implication)의 증명을 받아,
그 결론(conclusion)을 현재 목표와 맞추려 하고,
필요한 가정(hypothesis)이 있으면 그것들을 새로운 목표로 남깁니다.
주어진 증명이 목표와 정확히 일치한다면
(*정의적(definitional) 동등성까지 고려해서*),
`apply` 대신 `exact`를 사용할 수 있습니다.
따라서 다음 예제는 모두 작동합니다.

```
example (x y z : ℝ) (h₀ : x ≤ y) (h₁ : y ≤ z) : x ≤ z := by
 apply le_trans
 · apply h₀
 · apply h₁

example (x y z : ℝ) (h₀ : x ≤ y) (h₁ : y ≤ z) : x ≤ z := by
 apply le_trans h₀
 apply h₁

example (x y z : ℝ) (h₀ : x ≤ y) (h₁ : y ≤ z) : x ≤ z :=
 le_trans h₀ h₁

example (x : ℝ) : x ≤ x := by
 apply le_refl

example (x : ℝ) : x ≤ x :=
 le_refl x

```

첫 번째 예제에서 `le_trans`를 적용하면 목표가 두 개 생기고,
점(dot)을 사용해 각 증명이 어디서 시작되는지 표시합니다.
점은 선택 사항이지만,
목표(goal)에 *초점(focus)*을 맞추는 역할을 합니다.
점으로 시작된 블록 안에서는 오직 하나의 목표만 보이고,
블록이 끝나기 전에 그것을 완료해야 합니다.
여기서는 새 점을 시작함으로써 첫 번째 블록을 끝냈습니다.
들여쓰기를 줄이는 방식으로도 할 수 있습니다.
세 번째 예제와 마지막 예제에서는 아예 전술 모드(tactic mode)에 들어가지 않았습니다.
`le_trans h₀ h₁`와 `le_refl x`가 바로 필요한 증명 항(proof term)입니다.

다음은 라이브러리의 몇 가지 정리입니다.

```
#check (le_refl : ∀ a, a ≤ a)
#check (le_trans : a ≤ b → b ≤ c → a ≤ c)
#check (lt_of_le_of_lt : a ≤ b → b < c → a < c)
#check (lt_of_lt_of_le : a < b → b ≤ c → a < c)
#check (lt_trans : a < b → b < c → a < c)

```

이 정리들과 `apply`, `exact`를 사용해 다음을 증명해 보세요.

```
example (h₀ : a ≤ b) (h₁ : b < c) (h₂ : c ≤ d) (h₃ : d < e) : a < e := by
 sorry

```

사실 Lean에는 이런 종류의 일을 자동으로 처리해 주는 전술도 있습니다.

```
example (h₀ : a ≤ b) (h₁ : b < c) (h₂ : c ≤ d) (h₃ : d < e) : a < e := by
 linarith

```

`linarith` 전술은 *선형 산술(linear arithmetic)*을 다루도록 설계되었습니다.

```
example (h : 2 * a ≤ 3 * b) (h' : 1 ≤ a) (h'' : d = 2) : d + a ≤ 5 * b := by
 linarith

```

`linarith`는 문맥(context)에 있는 등식(equation)과 부등식(inequality)뿐 아니라,
인자(argument)로 넘겨 준 추가 부등식도 사용합니다.
다음 예제의 `exp_le_exp.mpr h'`는
`exp b ≤ exp c`의 증명(proof)인데,
그 이유는 곧 설명하겠습니다.
Lean에서는 함수(function) `f`를 인자 `x`에 적용할 때 `f x`라고 쓰는데,
정리나 사실 `h`를 인자에 적용할 때도 똑같이 `h x`라고 씁니다.
괄호(parenthesis)는 `f (x + y)`처럼 인자가 복합적(compound)일 때만 필요합니다.
괄호가 없으면 `f x + y`는 `(f x) + y`로 해석됩니다.

```
example (h : 1 ≤ a) (h' : b ≤ c) : 2 + a + exp b ≤ 3 * a + exp c := by
 linarith [exp_le_exp.mpr h']

```

다음은 실수(real number)의 부등식을 증명하는 데 사용할 수 있는
라이브러리 정리들입니다.

```
#check (exp_le_exp : exp a ≤ exp b ↔ a ≤ b)
#check (exp_lt_exp : exp a < exp b ↔ a < b)
#check (log_le_log : 0 < a → a ≤ b → log a ≤ log b)
#check (log_lt_log : 0 < a → a < b → log a < log b)
#check (add_le_add : a ≤ b → c ≤ d → a + c ≤ b + d)
#check (add_le_add_left : a ≤ b → ∀ c, c + a ≤ c + b)
#check (add_le_add_right : a ≤ b → ∀ c, a + c ≤ b + c)
#check (add_lt_add_of_le_of_lt : a ≤ b → c < d → a + c < b + d)
#check (add_lt_add_of_lt_of_le : a < b → c ≤ d → a + c < b + d)
#check (add_lt_add_left : a < b → ∀ c, c + a < c + b)
#check (add_lt_add_right : a < b → ∀ c, a + c < b + c)
#check (add_nonneg : 0 ≤ a → 0 ≤ b → 0 ≤ a + b)
#check (add_pos : 0 < a → 0 < b → 0 < a + b)
#check (add_pos_of_pos_of_nonneg : 0 < a → 0 ≤ b → 0 < a + b)
#check (exp_pos : ∀ a, 0 < exp a)
#check add_le_add_left

```

`exp_le_exp`, `exp_lt_exp` 같은 정리 중 일부는 *쌍함의(bi-implication)*를 사용합니다.
이는 “if and only if”, 즉 “필요충분하다”를 뜻합니다.
(VS Code에서는 `\lr` 또는 `\iff`로 입력할 수 있습니다.)
이 논리 연결자(connective)는 다음 장에서 더 자세히 다루겠습니다.
이런 정리는 `rw`와 함께 사용해 목표(goal)를 동치(equivalent)인 다른 목표로 바꿀 수 있습니다.

```
example (h : a ≤ b) : exp a ≤ exp b := by
 rw [exp_le_exp]
 exact h

```

하지만 이 절에서는,
`h : A ↔ B`라는 동치(equivalence)가 주어졌을 때
`h.mp`가 정방향(forward direction) `A → B`를,
`h.mpr`가 역방향(reverse direction) `B → A`를 준다는 사실을 사용하겠습니다.
여기서 `mp`는 “modus ponens”,
`mpr`는 “modus ponens reverse”를 뜻합니다.
원한다면 `h.mp`, `h.mpr` 대신 `h.1`, `h.2`를 써도 됩니다.
따라서 다음 증명은 올바르게 작동합니다.

```
example (h₀ : a ≤ b) (h₁ : c < d) : a + exp c + e < b + exp d + e := by
 apply add_lt_add_of_lt_of_le
 · apply add_lt_add_of_le_of_lt h₀
 apply exp_lt_exp.mpr h₁
 apply le_refl

```

첫 줄 `apply add_lt_add_of_lt_of_le`는 목표를 두 개 만들고,
점(dot)을 사용해 첫 번째 목표의 증명과 두 번째 목표의 증명을 구분합니다.

이제 다음 예제들을 스스로 풀어 보세요.
가운데 예제는 `norm_num` 전술이 구체적 수치 목표(concrete numeric goal)를 해결할 수 있음을 보여 줍니다.

```
example (h₀ : d ≤ e) : c + exp (a + d) ≤ c + exp (a + e) := by sorry

example : (0 : ℝ) < 1 := by norm_num

example (h : a ≤ b) : log (1 + exp a) ≤ log (1 + exp b) := by
 have h₀ : 0 < 1 + exp a := by sorry
 apply log_le_log h₀
 sorry

```

이 예제들에서 알 수 있듯,
필요한 라이브러리 정리(library theorem)를 찾아내는 능력은
형식화(formalization)의 중요한 부분입니다.
이를 위해 사용할 수 있는 전략(strategy)은 여러 가지가 있습니다.

* Mathlib의 [GitHub 저장소(repository)](https://github.com/leanprover-community/mathlib4)를 직접 둘러볼 수 있습니다.

* Mathlib [웹페이지](https://leanprover-community.github.io/mathlib4_docs/)의 API 문서(documentation)를 사용할 수 있습니다.

* 패턴(pattern)으로 Lean과 Mathlib의 정의(definition), 정리(theorem)를 검색하기 위해 Loogle <https://loogle.lean-lang.org>를 사용할 수 있습니다.

* Mathlib의 이름 짓기 관례(naming convention)와 편집기의 Ctrl-space 자동완성(completion)
  (Mac에서는 Cmd-space)을 활용해 정리 이름을 추측할 수 있습니다.
  Lean에서 `A_of_B_of_C`라는 이름의 정리는,
  대체로 `B`, `C` 형태의 가정으로부터 `A` 형태의 결론을 끌어낸다는 뜻입니다.
  여기서 `A`, `B`, `C`는 우리가 목표를 소리 내어 읽을 때의 방식에 가까운 이름입니다.
  따라서 `x + y ≤ ...` 꼴을 증명하는 정리는 아마도 `add_le`로 시작할 가능성이 큽니다.
  `add_le`를 입력하고 Ctrl-space를 누르면 도움이 되는 선택지를 볼 수 있습니다.
  Ctrl-space를 두 번 누르면 사용 가능한 자동완성에 대한 더 많은 정보를 볼 수 있다는 점도 기억하세요.

* VS Code에서 기존 정리 이름을 마우스 오른쪽 버튼으로 클릭하면,
  편집기(editor)가 그 정리가 정의된 파일로 이동할 수 있는 메뉴(menu)를 보여 줍니다.
  그 주변에서 비슷한 정리들을 찾을 수 있습니다.

* 관련 정리를 라이브러리에서 찾아 보려는 `apply?` 전술을 사용할 수 있습니다.

```
example : 0 ≤ a ^ 2 := by
 -- `apply?`가 적절한 보조정리(lemma)를 제안한다.
 exact sq_nonneg a

```

이 예제에서 `apply?`를 시험해 보려면,
`exact` 명령을 지우고 그 위 줄의 주석을 해제(uncomment)하면 됩니다.
이런 요령들을 사용해서,
다음 예제에 필요한 것이 무엇인지 찾아 보세요.

```
example (h : a ≤ b) : c - exp b ≤ c - exp a := by
 sorry

```

같은 요령으로 `apply?` 대신 `linarith`를 사용해도
문제가 해결된다는 것도 확인해 보세요.

다음은 또 다른 부등식(inequality)의 예입니다.

```
example : 2*a*b ≤ a^2 + b^2 := by
 have h : 0 ≤ a^2 - 2*a*b + b^2
 calc
 a^2 - 2*a*b + b^2 = (a - b)^2 := by ring
 _ ≥ 0 := by apply pow_two_nonneg

 calc
 2*a*b = 2*a*b + 0 := by ring
 _ ≤ 2*a*b + (a^2 - 2*a*b + b^2) := add_le_add (le_refl _) h
 _ = a^2 + b^2 := by ring

```

Mathlib은 보통 `*`, `^` 같은 이항 연산(binary operation) 주위에 공백(space)을 두지만,
이 예제에서는 좀 더 압축된 형식이 오히려 가독성을 높입니다.
여기서 눈여겨볼 점이 몇 가지 있습니다.
첫째, `s ≥ t`라는 식(expression)은 정의적으로 `t ≤ s`와 동등합니다.
원칙적으로는 둘을 서로 바꾸어 쓸 수 있어야 합니다.
하지만 Lean의 자동화 중 일부는 이 동등성을 인식하지 못하므로,
Mathlib은 대체로 `≥`보다 `≤`를 선호합니다.
둘째, 여기서는 `ring` 전술을 아주 많이 사용했습니다.
정말 시간을 절약해 줍니다.
마지막으로 두 번째 `calc` 증명의 둘째 줄에서,
`by exact add_le_add (le_refl _) h`라고 쓰는 대신
증명 항 `add_le_add (le_refl _) h`를 직접 쓸 수도 있습니다.

사실 위 증명에서 유일하게 영리한 부분은
가정 `h`를 떠올리는 것입니다.
그 가정만 있으면 두 번째 계산은 선형 산술(linear arithmetic)만 포함하므로,
`linarith`가 처리할 수 있습니다.

```
example : 2*a*b ≤ a^2 + b^2 := by
 have h : 0 ≤ a^2 - 2*a*b + b^2
 calc
 a^2 - 2*a*b + b^2 = (a - b)^2 := by ring
 _ ≥ 0 := by apply pow_two_nonneg
 linarith

```

아주 좋습니다.
이 아이디어를 사용해 다음 정리(theorem)를 증명해 보세요.
`abs_le'.mpr` 정리를 사용할 수 있습니다.
또한 논리곱(conjunction)을 두 목표로 분리하기 위해 `constructor` 전술이 필요할 것입니다.
이는 [3.4절](C03_Logic.html#conjunction-and-biimplication)에서 보게 됩니다.

```
example : |a*b| ≤ (a^2 + b^2)/2 := by
 sorry

#check abs_le'.mpr

```

이 문제를 해결했다면 축하합니다.
여러분은 훌륭한 형식화 전문가(formalizer)가 되는 길에 잘 들어섰습니다.

## 2.4. `apply`와 `rw`를 사용하는 추가 예제(More examples using apply and rw)

실수(real number)에서 `min` 함수는 다음 세 가지 사실에 의해 유일하게 특징지어집니다.

```
#check (min_le_left a b : min a b ≤ a)
#check (min_le_right a b : min a b ≤ b)
#check (le_min : c ≤ a → c ≤ b → c ≤ min a b)

```

비슷한 방식으로 `max`를 특징짓는 정리(theorem)들의 이름도 추측할 수 있겠습니까?

`min`은 `min (a, b)`가 아니라 `min a b`처럼
두 인자(argument) `a`, `b`에 적용해야 한다는 점에 주목하세요.
형식적으로 `min`은 `ℝ → ℝ → ℝ` 타입을 가진 함수(function)입니다.
이처럼 여러 화살표(arrow)를 가진 타입(type)을 쓰면,
암묵적 괄호(implicit parenthesis)가 오른쪽으로 결합하므로
이는 `ℝ → (ℝ → ℝ)`로 해석됩니다.
결과적으로 `a`, `b`가 `ℝ` 타입이면
`min a`는 `ℝ → ℝ` 타입을 가지고,
`min a b`는 `ℝ` 타입을 가집니다.
즉 `min`은 우리가 기대하듯 두 인자를 받는 함수처럼 작동합니다.
이런 식으로 여러 인자를 다루는 방식을
논리학자 Haskell Curry의 이름을 따 *커링(currying)*이라고 합니다.

Lean의 연산자 우선순위(order of operations)도 처음에는 익숙하지 않을 수 있습니다.
함수 적용(function application)은 중위 연산(infix operation)보다 더 강하게 결합하므로,
`min a b + c`는 `(min a b) + c`로 해석됩니다.
시간이 지나면 이런 관습(convention)은 자연스러워질 것입니다.

정리 `le_antisymm`를 사용하면,
서로가 서로보다 작거나 같음을 보여서 두 실수가 같다는 것을 증명할 수 있습니다.
이를 위의 사실들과 함께 사용하면,
`min`의 가환성(commutativity)을 보일 수 있습니다.

```
example : min a b = min b a := by
 apply le_antisymm
 · show min a b ≤ min b a
 apply le_min
 · apply min_le_right
 apply min_le_left
 · show min b a ≤ min a b
 apply le_min
 · apply min_le_right
 apply min_le_left

```

여기서는 점(dot)을 사용해 서로 다른 목표(goal)의 증명을 구분했습니다.
사용 방식이 완전히 일관되지는 않습니다.
바깥 수준에서는 두 목표 모두에 대해 점과 들여쓰기를 사용했지만,
중첩된 증명(nested proof)에서는 목표가 하나만 남을 때까지 점을 사용했습니다.
두 관습 모두 타당하고 유용합니다.
또한 `show` 전술을 사용해 증명 구조를 분명히 하고,
각 블록(block)에서 무엇을 증명하는지 드러냈습니다.
`show`가 없어도 증명은 작동하지만,
이를 사용하면 증명을 읽고 유지보수하기가 더 쉬워집니다.

이 증명이 반복적(repetitive)이라는 점이 마음에 걸릴 수도 있습니다.
나중에 배우게 될 기술을 미리 맛보는 차원에서 말하자면,
반복을 피하는 한 방법은 지역 보조정리(local lemma)를 세우고 그것을 사용하는 것입니다.

```
example : min a b = min b a := by
 have h : ∀ x y : ℝ, min x y ≤ min y x := by
 intro x y
 apply le_min
 apply min_le_right
 apply min_le_left
 apply le_antisymm
 apply h
 apply h

```

보편 한정자(universal quantifier)에 대해서는
[3.1절](C03_Logic.html#implication-and-the-universal-quantifier)에서 더 이야기하겠지만,
여기서는 가정 `h`가 임의의 `x`, `y`에 대해 원하는 부등식이 성립한다고 말한다는 점만 이해하면 충분합니다.
그리고 `intro` 전술은 결론(conclusion)을 보이기 위해
임의의 `x`, `y`를 도입(introduce)합니다.
`le_antisymm` 뒤의 첫 번째 `apply`는 암묵적으로 `h a b`를 사용하고,
두 번째 `apply`는 `h b a`를 사용합니다.

또 다른 해법은 `repeat` 전술을 사용하는 것입니다.
이 전술은 어떤 전술(tactic) 또는 전술 블록을 더 이상 적용할 수 없을 때까지 반복합니다.

```
example : min a b = min b a := by
 apply le_antisymm
 repeat
 apply le_min
 apply min_le_right
 apply min_le_left

```

다음 문제들도 연습문제로 풀어 보세요.
첫 번째는 방금 설명한 요령 중 하나를 사용하면 더 짧게 쓸 수 있습니다.

```
example : max a b = max b a := by
 sorry
example : min (min a b) c = min a (min b c) := by
 sorry

```

물론 `max`의 결합법칙(associativity)도 직접 증명해 보아도 좋습니다.

흥미롭게도 `min`은 `max`에 대해,
곱셈이 덧셈에 대해 분배하듯 분배(distribute)합니다.
그리고 그 역도 성립합니다.
즉 실수(real number)에서는
`min a (max b c) = max (min a b) (min a c)`라는 항등식(identity)과,
`max`, `min`을 뒤바꾼 대응 버전도 성립합니다.
하지만 다음 절에서 보겠듯,
이 사실은 `≤`의 추이성(transitivity), 반사성(reflexivity),
그리고 위에 열거한 `min`, `max`의 특징화만으로는 *따라 나오지 않습니다*.
우리는 실수 위의 `≤`가 *전순서(total order)*라는 사실,
즉 `∀ x y, x ≤ y ∨ y ≤ x`를 만족한다는 사실을 사용해야 합니다.
여기서 `∨`는 “또는(or)”을 뜻하는 논리합(disjunction) 기호입니다.
첫 번째 경우에는 `min x y = x`이고,
두 번째 경우에는 `min x y = y`입니다.
경우 나누기(case split)에 의한 추론은 [3.5절](C03_Logic.html#disjunction)에서 배우겠지만,
지금은 그런 분기를 요구하지 않는 예제에 집중하겠습니다.

그런 예 중 하나가 다음입니다.

```
theorem aux : min a b + c ≤ min (a + c) (b + c) := by
 sorry
example : min a b + c = min (a + c) (b + c) := by
 sorry

```

`aux`는 등식(equality)을 증명하는 데 필요한 두 부등식 중 하나를 제공함이 분명합니다.
하지만 적절한 값에 적용하면 반대 방향(other direction)도 얻을 수 있습니다.
힌트로 `add_neg_cancel_right` 정리와 `linarith` 전술을 사용할 수 있습니다.

Lean의 이름 짓기 관례(naming convention)는
삼각부등식(triangle inequality)의 라이브러리 이름에서도 잘 드러납니다.

```
#check (abs_add : ∀ a b : ℝ, |a + b| ≤ |a| + |b|)

```

또한 `add_sub_cancel_right`를 함께 사용해,
다음 변형(variant)을 증명해 보세요.

```
example : |a| - |b| ≤ |a - b| :=
 sorry
end

```

세 줄 이하로 해낼 수 있는지 보세요.
`sub_add_cancel` 정리를 사용할 수 있습니다.

앞으로의 절들에서 또 하나 중요하게 사용할 관계(relation)는
자연수(natural number) 위의 나눗셈 가능성(divisibility) `x ∣ y`입니다.
주의할 점은 이 나눗셈 기호가 키보드의 일반 막대기(bar) 문자가 아니라는 것입니다.
VS Code에서 `\|`를 입력해야 얻는 유니코드(unicode) 문자입니다.
Mathlib은 관례적으로 정리 이름에서 이를 `dvd`로 표기합니다.

```
example (h₀ : x ∣ y) (h₁ : y ∣ z) : x ∣ z :=
 dvd_trans h₀ h₁

example : x ∣ y * x * z := by
 apply dvd_mul_of_dvd_left
 apply dvd_mul_left

example : x ∣ x ^ 2 := by
 apply dvd_mul_left

```

마지막 예제에서 지수(exponent)는 자연수이고,
`dvd_mul_left`를 적용하면 Lean이 `x^2`의 정의(definition)를
`x^1 * x`로 펼치도록 강제합니다.
다음 문제를 증명하는 데 필요한 정리 이름을 추측해 보세요.

```
example (h : x ∣ w) : x ∣ y * (x * z) + x ^ 2 + w ^ 2 := by
 sorry
end

```

나눗셈 가능성(divisibility)이라는 관점에서 보면,
최대공약수(greatest common divisor) `gcd`와 최소공배수(least common multiple) `lcm`는
각각 `min`, `max`와 비슷한 역할을 합니다.
모든 수가 `0`을 나누므로,
나눗셈 가능성의 관점에서는 `0`이 사실상 가장 큰 원소(greatest element)입니다.

```
variable (m n : ℕ)

#check (Nat.gcd_zero_right n : Nat.gcd n 0 = n)
#check (Nat.gcd_zero_left n : Nat.gcd 0 n = n)
#check (Nat.lcm_zero_right n : Nat.lcm n 0 = 0)
#check (Nat.lcm_zero_left n : Nat.lcm 0 n = 0)

```

다음 문제를 증명하는 데 필요한 정리 이름도 추측해 보세요.

```
example : Nat.gcd m n = Nat.gcd n m := by
 sorry

```

힌트: `dvd_antisymm`를 사용할 수 있습니다.
하지만 그렇게 하면 Lean은 이 식이 일반 정리(generic theorem)와
자연수 전용 버전 `Nat.dvd_antisymm` 사이에서 모호(ambiguous)하다고 불평할 것입니다.
일반 버전을 지정하려면 `_root_.dvd_antisymm`를 쓰면 됩니다.
어느 쪽을 사용해도 괜찮습니다.

## 2.5. 대수 구조에 관한 사실 증명하기(Proving Facts about Algebraic Structures)

[2.2절](#proving-identities-in-algebraic-structures)에서 우리는
실수(real number)를 지배하는 많은 항등식(identity)이
가환환(commutative ring) 같은 더 일반적인 대수 구조(algebraic structure)에서도 성립함을 보았습니다.
대수 구조를 기술할 때는 등식(equation)만이 아니라,
원하는 어떤 공리(axiom)도 사용할 수 있습니다.
예를 들어 *부분순서(partial order)*는
반사적(reflexive), 추이적(transitive), 반대칭적(antisymmetric)인
이항 관계(binary relation)를 갖춘 집합(set)입니다.
실수 위의 `≤`가 그 예입니다.
Lean은 부분순서에 대해 알고 있습니다.

```
variable {α : Type*} [PartialOrder α]
variable (x y z : α)

#check x ≤ y
#check (le_refl x : x ≤ x)
#check (le_trans : x ≤ y → y ≤ z → x ≤ z)
#check (le_antisymm : x ≤ y → y ≤ x → x = y)

```

여기서는 Mathlib의 관례에 따라,
임의의 타입(type)에는 `α`, `β`, `γ` 같은 그리스 문자(Greek letter)
(`\a`, `\b`, `\g`로 입력) 를 사용하고 있습니다.
라이브러리는 환(ring), 군(group) 같은 대수 구조의 운반자(carrier)에 대해
`R`, `G` 같은 문자를 자주 사용하지만,
일반적으로 구조가 거의 없거나 전혀 없는 타입에는 그리스 문자를 사용합니다.

모든 부분순서 `≤`에는 이에 대응하는 *엄격 부분순서(strict partial order)* `<`도 있습니다.
이는 실수 위의 `<`와 어느 정도 비슷하게 작동합니다.
이 순서에서 `x`가 `y`보다 작다는 것은,
`x ≤ y`이면서 동시에 `x ≠ y`라는 것과 동치(equivalent)입니다.

```
#check x < y
#check (lt_irrefl x : ¬ (x < x))
#check (lt_trans : x < y → y < z → x < z)
#check (lt_of_le_of_lt : x ≤ y → y < z → x < z)
#check (lt_of_lt_of_le : x < y → y ≤ z → x < z)

example : x < y ↔ x ≤ y ∧ x ≠ y :=
 lt_iff_le_and_ne

```

이 예제에서 `∧`는 “그리고(and)”를,
`¬`는 “아니다(not)”를 뜻하며,
`x ≠ y`는 `¬ (x = y)`의 약자입니다.
[3장](C03_Logic.html#logic)에서는
이 논리 연결자(logical connective)를 사용해
`<`가 위에서 말한 성질들을 *증명*하는 방법을 배우게 됩니다.

*격자(lattice)*는 부분순서(partial order)를 확장해,
실수 위의 `min`, `max`와 비슷한 연산 `⊓`, `⊔`를 추가한 구조입니다.

```
variable {α : Type*} [Lattice α]
variable (x y z : α)

#check x ⊓ y
#check (inf_le_left : x ⊓ y ≤ x)
#check (inf_le_right : x ⊓ y ≤ y)
#check (le_inf : z ≤ x → z ≤ y → z ≤ x ⊓ y)
#check x ⊔ y
#check (le_sup_left : x ≤ x ⊔ y)
#check (le_sup_right : y ≤ x ⊔ y)
#check (sup_le : x ≤ z → y ≤ z → x ⊔ y ≤ z)

```

`⊓`, `⊔`의 특징화(characterization)는
각각을 *최대 하계(greatest lower bound)*와 *최소 상계(least upper bound)*라고 부르는 이유를 설명해 줍니다.


VS Code에서는 `\glb`와 `\lub`를 입력해 이 기호들을 넣을 수 있습니다.
이 기호들은 각각 *하한(infimum)*과 *상한(supremum)*이라고도 자주 불리며,
Mathlib의 정리 이름에서는 `inf`와 `sup`로 나타납니다.
여기에 더해 이들은 *미트(meet)*와 *조인(join)*이라고 불리기도 합니다.
따라서 격자(lattice)를 다룰 때는 다음 대응을 기억해 두어야 합니다.

* `⊓`는 *최대 하계(greatest lower bound)*, *하한(infimum)*, 또는 *미트(meet)*입니다.

* `⊔`는 *최소 상계(least upper bound)*, *상한(supremum)*, 또는 *조인(join)*입니다.

격자의 예로는 다음과 같습니다.

* 정수(integer)나 실수(real number)처럼 전순서(total order) 위의 `min`과 `max`

* 어떤 영역(domain)의 부분집합(subset)들 전체에 대해, 순서를 `⊆`로 둘 때의 `∩`와 `∪`

* 불린 진릿값(boolean truth value) 위에서, `x`가 거짓(false)이거나 `y`가 참(true)일 때 `x ≤ y`로 두는 순서에 대한 `∧`와 `∨`

* 자연수(natural number) (또는 양의 자연수) 위에서, 나눗셈 가능성(divisibility) 순서 `∣`에 대한 `gcd`와 `lcm`

* 벡터 공간(vector space)의 선형 부분공간(linear subspace)들의 모임.
  여기서 최대 하계는 교집합(intersection)이고,
  최소 상계는 두 부분공간의 합(sum)이며,
  순서는 포함(inclusion)입니다.

* 집합(set) (Lean에서는 타입(type)) 위의 위상(topology)들의 모임.
  여기서 두 위상의 최대 하계는 그 합집합(union)이 생성하는 위상이고,
  최소 상계는 그 교집합이며,
  순서는 역포함(reverse inclusion)입니다.

`min` / `max`, `gcd` / `lcm`의 경우와 마찬가지로,
하한과 상한의 가환성(commutativity)과 결합성(associativity)도
그 특징화 공리(characterizing axioms)와
`le_refl`, `le_trans`만으로 증명할 수 있습니다.

목표가 `x ≤ z`일 때 `apply le_trans`를 쓰는 것은 썩 좋은 생각이 아닙니다.
Lean은 우리가 어떤 중간 원소(intermediate element) `y`를 쓰려는지 알 수 없기 때문입니다.
그래서 `apply le_trans`를 실행하면
`x ≤ ?a`, `?a ≤ z`, 그리고 `α` 같은 세 개의 목표가 생깁니다.
여기서 `?a`는 아마 더 복잡한 자동 생성 이름으로 나타나겠지만,
신비한 `y`를 가리키는 메타변수(metavariable)입니다.
마지막 목표 `α`는 바로 그 `y`의 값을 제공하라는 뜻입니다.
이 목표가 맨 마지막에 오는 이유는
Lean이 첫 번째 목표 `x ≤ ?a`의 증명으로부터
그 값을 자동 추론해 보기를 기대하기 때문입니다.
이 난처한 상황을 피하려면
`calc` 전술(tactic)을 사용해 `y`를 명시적으로 적어 줄 수 있습니다.
또는 `y`를 인자로 받아 예상한 두 목표 `x ≤ y`와 `y ≤ z`를 만드는
`trans` 전술을 쓸 수도 있습니다.
물론 `exact le_trans inf_le_left inf_le_right`처럼
완전한 증명(full proof)을 한 번에 주어도 되지만,
그 경우는 미리 훨씬 더 많은 계획이 필요합니다.

```
example : x ⊓ y = y ⊓ x := by
 sorry

example : x ⊓ y ⊓ z = x ⊓ (y ⊓ z) := by
 sorry

example : x ⊔ y = y ⊔ x := by
 sorry

example : x ⊔ y ⊔ z = x ⊔ (y ⊔ z) := by
 sorry

```

이 정리들은 Mathlib에서 각각
`inf_comm`, `inf_assoc`, `sup_comm`, `sup_assoc`라는 이름으로 찾을 수 있습니다.

또 하나의 좋은 연습문제는
이 공리들만으로 *흡수 법칙(absorption laws)*을 증명하는 것입니다.

```
theorem absorb1 : x ⊓ (x ⊔ y) = x := by
 sorry

theorem absorb2 : x ⊔ x ⊓ y = x := by
 sorry

```

이 정리들은 Mathlib에서
`inf_sup_self`와 `sup_inf_self`라는 이름으로 찾을 수 있습니다.

추가 항등식(identity)
`x ⊓ (y ⊔ z) = (x ⊓ y) ⊔ (x ⊓ z)`와
`x ⊔ (y ⊓ z) = (x ⊔ y) ⊓ (x ⊔ z)`를 만족하는 격자를
*분배 격자(distributive lattice)*라고 합니다.
Lean은 이런 구조도 알고 있습니다.

```
variable {α : Type*} [DistribLattice α]
variable (x y z : α)

#check (inf_sup_left x y z : x ⊓ (y ⊔ z) = x ⊓ y ⊔ x ⊓ z)
#check (inf_sup_right x y z : (x ⊔ y) ⊓ z = x ⊓ z ⊔ y ⊓ z)
#check (sup_inf_left x y z : x ⊔ y ⊓ z = (x ⊔ y) ⊓ (x ⊔ z))
#check (sup_inf_right x y z : x ⊓ y ⊔ z = (x ⊔ z) ⊓ (y ⊔ z))

```

왼쪽 버전(left version)과 오른쪽 버전(right version)은
`⊓`, `⊔`의 가환성을 이용하면 서로 쉽게 동치(equivalent)임을 보일 수 있습니다.
유한 개의 원소만 가진 비분배 격자(nondistributive lattice)를
하나 명시적으로 기술하여,
모든 격자가 분배적(distributive)인 것은 아님을 보이는 것도 좋은 연습입니다.
또 임의의 격자에서
분배 법칙(distributive law) 둘 중 하나만 가정해도
다른 하나가 따라나온다는 사실을 보여 보는 것도 좋은 연습입니다.

```
variable {α : Type*} [Lattice α]
variable (a b c : α)

example (h : ∀ x y z : α, x ⊓ (y ⊔ z) = x ⊓ y ⊔ x ⊓ z) : a ⊔ b ⊓ c = (a ⊔ b) ⊓ (a ⊔ c) := by
 sorry

example (h : ∀ x y z : α, x ⊔ y ⊓ z = (x ⊔ y) ⊓ (x ⊔ z)) : a ⊓ (b ⊔ c) = a ⊓ b ⊔ a ⊓ c := by
 sorry

```

공리적 구조(axiomatic structure)들을 더 큰 구조로 결합할 수도 있습니다.
예를 들어 *엄격 순서환(strict ordered ring)*은
운반자(carrier) 위의 부분순서(partial order)와 함께,
환 연산(ring operation)이 그 순서와 양립한다는 추가 공리(additional axiom)를 갖춘 환(ring)입니다.

```
variable {R : Type*} [Ring R] [PartialOrder R] [IsStrictOrderedRing R]
variable (a b c : R)

#check (add_le_add_left : a ≤ b → ∀ c, c + a ≤ c + b)
#check (mul_pos : 0 < a → 0 < b → 0 < a * b)

```

[3장](C03_Logic.html#logic)에서는
`mul_pos`와 `<`의 정의(definition)로부터
다음 사실을 이끌어 내는 방법을 배우게 됩니다.

```
#check (mul_nonneg : 0 ≤ a → 0 ≤ b → 0 ≤ a * b)

```

그 다음에는
실수의 산술(arithmetic)과 순서(order)를 다룰 때 자주 쓰는 많은 사실들이
임의의 순서환(ordered ring)에 대해서도 일반적으로 성립함을 보이는 연장 연습문제(extended exercise)를 해 볼 수 있습니다.
아래 예제에서는 마지막 두 코드 블록에 열거한 사실들과
환, 부분순서의 성질만을 사용해 보세요.
이 환들은 가환(commutative)이라고 가정하지 않으므로
`ring` 전술은 사용할 수 없다는 점에 주의해야 합니다.

```
example (h : a ≤ b) : 0 ≤ b - a := by
 sorry

example (h: 0 ≤ b - a) : a ≤ b := by
 sorry

example (h : a ≤ b) (h' : 0 ≤ c) : a * c ≤ b * c := by
 sorry

```

마지막으로 예제 하나를 더 보겠습니다.
*거리 공간(metric space)*은
거리(distance) `dist x y` 개념을 갖춘 집합(set)이며,
임의의 두 원소를 하나의 실수(real number)로 대응시킵니다.
거리 함수(distance function)는 다음 공리(axiom)들을 만족한다고 가정합니다.

```
variable {X : Type*} [MetricSpace X]
variable (x y z : X)

#check (dist_self x : dist x x = 0)
#check (dist_comm x y : dist x y = dist y x)
#check (dist_triangle x y z : dist x z ≤ dist x y + dist y z)

```

이 절을 충분히 익혔다면,
이 공리들로부터 거리는 언제나 음이 아님(nonnegative)을 보일 수 있습니다.

```
example (x y : X) : 0 ≤ dist x y := by
 sorry

```

이때 정리 `nonneg_of_mul_nonneg_left`를 활용해 보기를 권합니다.
짐작했겠지만, Mathlib에서 이 정리는 `dist_nonneg`라는 이름으로 제공됩니다.


# 3. 논리(Logic)

지난 장에서는 등식(equation), 부등식(inequality),
그리고 “`x`가 `y`를 나눈다” 같은 기본적인 수학 명제(mathematical statement)를 다루었습니다.
복잡한 수학 명제는 이런 단순한 명제들을
“그리고(and)”, “또는(or)”, “아니다(not)”, “만약 … 이면(if … then)”,
“모든(every)”, “어떤(some)” 같은 논리 용어(logical term)로 결합해 만듭니다.
이 장에서는 이렇게 구성된 명제를 다루는 방법을 설명합니다.

## 3.1. 함의와 보편 한정자(Implication and the Universal Quantifier)

다음 `#check` 뒤의 명제를 생각해 봅시다.

```
#check ∀ x : ℝ, 0 ≤ x → |x| = x

```

말로 풀면,
“모든 실수(real number) `x`에 대해, `0 ≤ x`이면 `x`의 절댓값(absolute value)은 `x`와 같다”입니다.
더 복잡한 명제도 만들 수 있습니다.

```
#check ∀ x y ε : ℝ, 0 < ε → ε ≤ 1 → |x| < ε → |y| < ε → |x * y| < ε

```

이것은 말로 하면,
“모든 `x`, `y`, `ε`에 대하여,
`0 < ε ≤ 1`이고,
`x`의 절댓값이 `ε`보다 작고,
`y`의 절댓값이 `ε`보다 작으면,
`x * y`의 절댓값도 `ε`보다 작다”입니다.
Lean에서 함의(implication)가 연속해서 나오면,
암묵적 괄호(implicit parenthesis)는 오른쪽으로 묶입니다.
즉 위 식은
“`0 < ε`이면, 또 `ε ≤ 1`이면, 또 `|x| < ε`이면 …”으로 해석됩니다.
결과적으로 모든 가정(assumption)이 함께 결론(conclusion)을 함의한다는 뜻입니다.

이런 명제에서 보편 한정자(universal quantifier)가 객체(object)들 위를 돌고,
함의 화살표가 가정(hypothesis)을 도입한다는 점에도 불구하고,
Lean은 둘을 매우 비슷하게 다룬다는 것을 이미 보았습니다.
특히 그런 형태의 정리를 증명해 두면,
객체와 가정에 동일한 방식으로 적용할 수 있습니다.
조금 뒤 직접 증명해 볼 다음 정리를 예로 사용하겠습니다.

```
theorem my_lemma : ∀ x y ε : ℝ, 0 < ε → ε ≤ 1 → |x| < ε → |y| < ε → |x * y| < ε :=
 sorry

section
variable (a b δ : ℝ)
variable (h₀ : 0 < δ) (h₁ : δ ≤ 1)
variable (ha : |a| < δ) (hb : |b| < δ)

#check my_lemma a b δ
#check my_lemma a b δ h₀ h₁
#check my_lemma a b δ h₀ h₁ ha hb

end

```

후속 가정(subsequent hypothesis)으로부터 추론될 수 있는 경우,
Lean에서는 중괄호(curly bracket)를 사용해 한정된 변수들을 암묵적(implicit)으로 만드는 일이 흔하다는 것도 이미 보았습니다.
이렇게 하면 객체(object)를 일일이 언급하지 않고,
가정에만 보조정리(lemma)를 적용할 수 있습니다.

```
theorem my_lemma2 : ∀ {x y ε : ℝ}, 0 < ε → ε ≤ 1 → |x| < ε → |y| < ε → |x * y| < ε :=
 sorry

section
variable (a b δ : ℝ)
variable (h₀ : 0 < δ) (h₁ : δ ≤ 1)
variable (ha : |a| < δ) (hb : |b| < δ)

#check my_lemma2 h₀ h₁ ha hb

end

```

이 단계에서는 `apply` 전술을 사용해 `|a * b| < δ` 꼴의 목표(goal)에 `my_lemma`를 적용하면,
각 가정(hypothesis)을 증명하라는 새로운 목표들이 남는다는 것도 알고 있습니다.

이런 명제를 증명하려면 `intro` 전술을 사용합니다.
다음 예제에서 이 전술이 무엇을 하는지 살펴보세요.

```
theorem my_lemma3 :
 ∀ {x y ε : ℝ}, 0 < ε → ε ≤ 1 → |x| < ε → |y| < ε → |x * y| < ε := by
 intro x y ε epos ele1 xlt ylt
 sorry

```

보편 한정된 변수(universally quantified variable)에 어떤 이름이든 붙일 수 있습니다.
반드시 `x`, `y`, `ε`일 필요는 없습니다.
이 변수들이 암묵적(implicit)으로 표시되어 있어도,
여전히 도입(introduce)해야 한다는 점에 주목하세요.
암묵적이라는 것은 `my_lemma`를 *사용*할 때 식(expression)에서 생략된다는 뜻이지,
우리가 증명하고 있는 명제 자체에서 빠진다는 뜻은 아닙니다.
`intro` 명령 뒤의 목표는,
지난 절에서 했듯 콜론(colon) 앞에 모든 변수와 가정을 미리 적어 두고 시작했을 때의 목표와 같습니다.
조금 뒤에는 증명이 시작된 후에야 변수와 가정을 도입해야 하는 이유를 보게 됩니다.

보조정리(lemma) 증명을 돕기 위해,
다음과 같이 출발점을 제시하겠습니다.

```
theorem my_lemma4 :
 ∀ {x y ε : ℝ}, 0 < ε → ε ≤ 1 → |x| < ε → |y| < ε → |x * y| < ε := by
 intro x y ε epos ele1 xlt ylt
 calc
 |x * y| = |x| * |y| := sorry
 _ ≤ |x| * ε := sorry
 _ < 1 * ε := sorry
 _ = ε := sorry

```

정리 `abs_mul`, `mul_le_mul`, `abs_nonneg`,
`mul_lt_mul_right`, `one_mul`을 사용해 증명을 완성해 보세요.
이런 정리들은 Ctrl-space 자동완성(completion)
(Mac에서는 Cmd-space)으로 찾을 수 있다는 점도 기억하세요.
또 필요충분(if-and-only-if) 명제의 양 방향(direction)을 꺼낼 때
`.mp`, `.mpr` 또는 `.1`, `.2`를 사용할 수 있다는 점도 떠올리면 됩니다.

보편 한정자(universal quantifier)는 정의(definition) 속에 숨어 있는 경우도 많고,
Lean은 필요할 때 정의를 펼쳐(unfold) 그것을 드러냅니다.
예를 들어 두 술어(predicate) `FnUb f a`, `FnLb f a`를 정의해 봅시다.
여기서 `f`는 실수에서 실수로 가는 함수(function)이고,
`a`는 실수입니다.
첫 번째는 `a`가 `f`의 값(value)에 대한 상계(upper bound)라는 뜻이고,
두 번째는 `a`가 하계(lower bound)라는 뜻입니다.

```
def FnUb (f : ℝ → ℝ) (a : ℝ) : Prop :=
 ∀ x, f x ≤ a

def FnLb (f : ℝ → ℝ) (a : ℝ) : Prop :=
 ∀ x, a ≤ f x

```

다음 예제에서 `fun x ↦ f x + g x`는
`x`를 `f x + g x`로 보내는 함수입니다.
형식적 타입 이론(type theory)에서는 `f x + g x`라는 식에서
이 함수를 만드는 과정을 람다 추상(lambda abstraction)이라고 부릅니다.

```
example (hfa : FnUb f a) (hgb : FnUb g b) : FnUb (fun x ↦ f x + g x) (a + b) := by
 intro x
 dsimp
 apply add_le_add
 apply hfa
 apply hgb

```

목표 `FnUb (fun x ↦ f x + g x) (a + b)`에 `intro`를 적용하면,
Lean은 `FnUb`의 정의를 펼치고 `x`를 보편 한정자에 대응시켜 도입합니다.
그러면 목표는 `(fun (x : ℝ) ↦ f x + g x) x ≤ a + b`가 됩니다.
하지만 `(fun x ↦ f x + g x)`를 `x`에 적용하면 `f x + g x`가 되어야 하므로,
`dsimp` 명령이 바로 그 단순화(simplification)를 수행합니다.
(`d`는 “definitional”을 뜻합니다.)
사실 이 명령을 지워도 증명은 여전히 작동합니다.
Lean이 다음 `apply`를 이해하려면 어차피 그 수축(contraction)을 수행해야 하기 때문입니다.
`dsimp`는 단지 목표를 더 읽기 쉽게 만들고,
다음에 무엇을 해야 할지 파악하도록 도와줄 뿐입니다.
또 다른 선택지는 `change f x + g x ≤ a + b`처럼 `change` 전술을 사용하는 것입니다.
이 역시 증명을 더 읽기 쉽게 만들어 주고,
목표가 어떻게 변환되는지 더 세밀하게 제어하게 해 줍니다.

나머지 증명은 일상적입니다.
마지막 두 번의 `apply`는 가정 속 `FnUb` 정의를 Lean이 펼치도록 강제합니다.
다음 명제들도 비슷한 방식으로 증명해 보세요.

```
example (hfa : FnLb f a) (hgb : FnLb g b) : FnLb (fun x ↦ f x + g x) (a + b) :=
 sorry

example (nnf : FnLb f 0) (nng : FnLb g 0) : FnLb (fun x ↦ f x * g x) 0 :=
 sorry

example (hfa : FnUb f a) (hgb : FnUb g b) (nng : FnLb g 0) (nna : 0 ≤ a) :
 FnUb (fun x ↦ f x * g x) (a * b) :=
 sorry

```

`FnUb`, `FnLb`를 실수에서 실수로 가는 함수에 대해 정의했지만,
이 정의와 증명은 훨씬 더 일반적이라는 점을 알아볼 수 있어야 합니다.
이 정의들은 공역(codomain)에 순서(order) 개념이 있는 한,
임의의 두 타입(type) 사이의 함수에 대해서도 의미가 있습니다.
정리 `add_le_add`의 타입을 확인해 보면,
그것이 “순서 있는 가법 가환 모노이드(ordered additive commutative monoid)”라는 구조에 대해 성립함을 알 수 있습니다.
지금 당장은 그 세부 사항이 중요하지 않지만,
자연수, 정수, 유리수, 실수가 모두 이런 구조의 인스턴스라는 점은 기억할 만합니다.
따라서 `fnUb_add`를 այդ 정도의 일반성(generality)에서 증명하면,
이 모든 경우에 적용됩니다.

```
variable {α : Type*} {R : Type*} [AddCommMonoid R] [PartialOrder R] [IsOrderedCancelAddMonoid R]

#check add_le_add

def FnUb' (f : α → R) (a : R) : Prop :=
 ∀ x, f x ≤ a

theorem fnUb_add {f g : α → R} {a b : R} (hfa : FnUb' f a) (hgb : FnUb' g b) :
 FnUb' (fun x ↦ f x + g x) (a + b) := fun x ↦ add_le_add (hfa x) (hgb x)

```

이런 대괄호(square bracket)는
[2.2절](C02_Basics.html#proving-identities-in-algebraic-structures)에서도 이미 보았지만,
아직 그 뜻을 완전히 설명하지는 않았습니다.
구체성을 위해 이 책의 예제 대부분은 실수(real number)에 머물겠지만,
Mathlib에 있는 정의와 정리 중에는 매우 높은 수준의 일반성으로 작동하는 것들이 많다는 점은 알아 두면 좋습니다.

숨어 있는 보편 한정자(hidden universal quantifier)의 또 다른 예로,
Mathlib은 함수가 인수(argument)에 대해 비감소(nondecreasing)한다는 뜻의 술어 `Monotone`을 정의합니다.

```
example (f : ℝ → ℝ) (h : Monotone f) : ∀ {a b}, a ≤ b → f a ≤ f b :=
 @h

```

속성(property) `Monotone f`는 콜론 뒤에 있는 식 그 자체로 정의됩니다.
`h` 앞에 `@` 기호를 붙여야 하는 이유는,
그렇지 않으면 Lean이 `h`의 암묵적 인자를 전개(expand)하고 자리표시자(placeholder)를 삽입하기 때문입니다.

단조성(monotonicity)에 대한 명제를 증명하려면,
보통 두 변수 `a`, `b`와 가정 `a ≤ b`를 `intro`로 도입합니다.
반대로 단조성 가정(monotonicity hypothesis)을 *사용*하려면,
적절한 인자와 가정에 적용한 뒤 생긴 식을 목표에 적용할 수 있습니다.
혹은 그것을 목표에 직접 적용하여,
Lean이 남은 가정을 새로운 부분목표(subgoal)로 보여 주도록 할 수도 있습니다.

```
example (mf : Monotone f) (mg : Monotone g) : Monotone fun x ↦ f x + g x := by
 intro a b aleb
 apply add_le_add
 apply mf aleb
 apply mg aleb

```

증명이 이처럼 짧을 때는,
증명 항(proof term)으로 쓰는 편이 편리할 때가 많습니다.
객체 `a`, `b`와 가정 `aleb`를 잠시 도입하는 증명을 표현하기 위해 Lean은 `fun a b aleb ↦ ...`라는 표기를 사용합니다.
이는 `fun x ↦ x^2`가 객체 `x`를 잠시 이름 붙여 값을 설명하는 함수 표현과 정확히 평행합니다.
그래서 이전 증명에서의 `intro` 명령은,
다음 증명 항에서의 람다 추상(lambda abstraction)에 대응합니다.
그다음 `apply` 명령들은 정리를 그 인자들에 적용하는 식을 구성하는 것에 대응합니다.

```
example (mf : Monotone f) (mg : Monotone g) : Monotone fun x ↦ f x + g x :=
 fun a b aleb ↦ add_le_add (mf aleb) (mg aleb)

```

여기서 유용한 요령 하나를 소개하겠습니다.
`fun a b aleb ↦ _`처럼,
나머지 식이 들어갈 자리에 밑줄(underscore)을 둔 채 증명 항을 쓰기 시작하면,
Lean은 그 식의 값을 추측할 수 없다고 하며 오류(error)를 표시합니다.
이때 VS Code의 Lean Goal 창을 보거나
물결 모양 오류 표시 위에 마우스를 올리면,
남은 식이 해결해야 할 목표(goal)가 무엇인지 Lean이 보여 줍니다.

다음 명제들은 전술(tactic)로 풀어도 좋고,
증명 항(proof term)으로 풀어도 좋습니다.

```
example {c : ℝ} (mf : Monotone f) (nnc : 0 ≤ c) : Monotone fun x ↦ c * f x :=
 sorry

example (mf : Monotone f) (mg : Monotone g) : Monotone fun x ↦ f (g x) :=
 sorry

```

여기 몇 가지 예를 더 보겠습니다.
실수에서 실수로 가는 함수 `f`가 모든 `x`에 대해 `f(-x) = f(x)`이면 *짝함수(even)*,
모든 `x`에 대해 `f(-x) = -f(x)`이면 *홀함수(odd)*라고 합니다.
다음 예제는 이 두 개념을 형식적으로 정의하고,
그들에 관한 한 가지 사실을 증명합니다.
나머지 증명도 완성해 보세요.

```
def FnEven (f : ℝ → ℝ) : Prop :=
 ∀ x, f x = f (-x)

def FnOdd (f : ℝ → ℝ) : Prop :=
 ∀ x, f x = -f (-x)

example (ef : FnEven f) (eg : FnEven g) : FnEven fun x ↦ f x + g x := by
 intro x
 calc
 (fun x ↦ f x + g x) x = f x + g x := rfl
 _ = f (-x) + g (-x) := by rw [ef, eg]

example (of : FnOdd f) (og : FnOdd g) : FnEven fun x ↦ f x * g x := by
 sorry

example (ef : FnEven f) (og : FnOdd g) : FnOdd fun x ↦ f x * g x := by
 sorry

example (ef : FnEven f) (og : FnOdd g) : FnEven fun x ↦ f (g x) := by
 sorry

```

첫 번째 증명은 `dsimp`나 `change`를 사용해 람다 추상(lambda abstraction)을 없애면 더 짧아질 수 있습니다.
하지만 그렇게 명시적으로 제거하지 않으면 뒤의 `rw`는 작동하지 않는다는 점을 확인할 수 있습니다.
그렇지 않으면 식(expression) 안에서 `f x`, `g x` 패턴(pattern)을 찾지 못하기 때문입니다.
다른 전술들과 달리 `rw`는 문법적 수준(syntactic level)에서 작동합니다.
정의를 스스로 펼치거나 축약(reduction)을 적용해 주지 않습니다.
(`erw`라는 변형이 이 방향으로 조금 더 애쓰긴 하지만, 많이 더 애쓰지는 않습니다.)

어디를 보아도 암묵적 보편 한정자(implicit universal quantifier)가 숨어 있습니다.
한번 눈에 익으면 곳곳에서 보이기 시작합니다.

Mathlib에는 집합(set)을 다루는 훌륭한 라이브러리가 있습니다.
Lean은 집합론(set theory)을 기초로 삼지 않으므로,
여기서 “집합(set)”이라는 말은 어떤 주어진 타입 `α`의 수학적 객체 모음이라는 평범한 의미를 가집니다.
`x`의 타입이 `α`이고 `s`의 타입이 `Set α`라면,
`x ∈ s`는 `x`가 `s`의 원소(element)라는 것을 주장하는 명제(proposition)입니다.
반대로 `y`가 다른 타입 `β`를 가진다면 `y ∈ s`라는 식은 말이 되지 않습니다.
여기서 “말이 되지 않는다”는 것은 “타입이 없으므로 Lean이 올바른 형식의 문장으로 받아들이지 않는다”는 뜻입니다.
이는 Zermelo–Fraenkel 집합론처럼,
임의의 수학적 객체 `a`, `b`에 대해 `a ∈ b`가 항상 문법적으로는 잘 형성된(well-formed) 문장인 경우와 대조적입니다.
예를 들어 ZF에서는 `sin ∈ cos`도 형식적으로는 잘 형성된 문장입니다.
이런 점은,
무의미한 식(expression)을 검출해 주어야 하는 증명 보조기(proof assistant)의 기초로 집합론을 사용하지 않는 중요한 이유 중 하나입니다.
Lean에서는 `sin`, `cos`의 타입이 둘 다 `ℝ → ℝ`이고,
이는 정의를 펼친 뒤에도 `Set (ℝ → ℝ)`와 같지 않으므로,
`sin ∈ cos`는 의미가 없습니다.
물론 Lean을 사용해 집합론 자체를 연구할 수도 있습니다.
예를 들어 연속체 가설(continuum hypothesis)의 Zermelo–Fraenkel 공리계로부터의 독립성(independence)은 Lean으로 형식화된 바 있습니다.
하지만 그런 집합론의 메타이론(meta-theory)은 이 책의 범위를 완전히 벗어납니다.

`Set α` 타입의 두 집합 `s`, `t`가 있을 때,
부분집합 관계(subset relation) `s ⊆ t`는
`∀ {x : α}, x ∈ s → x ∈ t`를 뜻하도록 정의됩니다.
한정된 변수는 암묵적(implicit)으로 표시되어 있어서,
`h : s ⊆ t`와 `h' : x ∈ s`가 주어지면
`x ∈ t`의 정당화로 `h h'`를 쓸 수 있습니다.
다음 예제는 부분집합 관계의 반사성(reflexivity)을 정당화하는 전술 증명과 증명 항을 보여 주며,
추이성(transitivity)도 같은 방식으로 해 보라고 요청합니다.

```
variable {α : Type*} (r s t : Set α)

example : s ⊆ s := by
 intro x xs
 exact xs

theorem Subset.refl : s ⊆ s := fun x xs ↦ xs

theorem Subset.trans : r ⊆ s → s ⊆ t → r ⊆ t := by
 sorry

```

우리가 함수에 대해 `FnUb`를 정의했던 것처럼,
`SetUb s a`를 `a`가 집합 `s`의 상계(upper bound)라는 뜻으로 정의할 수도 있습니다.
물론 이는 `s`의 원소가 어떤 순서(order)를 가진 타입에 속한다고 가정합니다.
다음 예제에서는,
`a`가 `s`의 상계이고 `a ≤ b`이면
`b`도 `s`의 상계라는 것을 증명해 보라고 요청합니다.

```
variable {α : Type*} [PartialOrder α]
variable (s : Set α) (a b : α)

def SetUb (s : Set α) (a : α) :=
 ∀ x, x ∈ s → x ≤ a

example (h : SetUb s a) (h' : a ≤ b) : SetUb s b :=
 sorry

```

이 절은 마지막으로 아주 중요한 예 하나를 더 보고 마치겠습니다.
함수 `f`가 모든 `x₁`, `x₂`에 대해
`f(x₁) = f(x₂)`이면 `x₁ = x₂`를 만족할 때,
`f`를 *단사(injective)*라고 합니다.
Mathlib은 `Function.Injective f`를 `x₁`, `x₂`를 암묵적으로 둔 형태로 정의합니다.
다음 예제는 실수에서 상수(constant)를 더하는 모든 함수가 단사임을 보여 줍니다.
그다음에는 0이 아닌 상수배(scalar multiplication by a nonzero constant)도 단사임을 보여 보라고 합니다.
예제에 등장하는 보조정리 이름에서 힌트를 얻을 수 있습니다.
정리 이름의 시작 부분을 추측한 뒤 Ctrl-space 자동완성을 사용하는 것도 잊지 마세요.

```
open Function

example (c : ℝ) : Injective fun x ↦ x + c := by
 intro x₁ x₂ h'
 exact (add_left_inj c).mp h'

example {c : ℝ} (h : c ≠ 0) : Injective fun x ↦ c * x := by
 sorry

```

마지막으로 두 단사 함수의 합성(composition)도 단사라는 것을 보여 보세요.

```
variable {α : Type*} {β : Type*} {γ : Type*}
variable {g : β → γ} {f : α → β}

example (injg : Injective g) (injf : Injective f) : Injective fun x ↦ g (f x) := by
 sorry

```

## 3.2. 존재 한정자(The Existential Quantifier)

VS Code에서 `\ex`로 입력할 수 있는 존재 한정자(existential quantifier)는
“there exists”, 즉 “어떤 것이 존재한다”는 표현을 나타내는 데 사용됩니다.
Lean의 형식식(formal expression) `∃ x : ℝ, 2 < x ∧ x < 3`은
2와 3 사이에 어떤 실수(real number)가 존재한다는 뜻입니다.
(`∧` 기호가 나타내는 논리곱(conjunction)은 [3.4절](#conjunction-and-biimplication)에서 다루겠습니다.)
이런 명제를 증명하는 정석적인 방법(canonical way)은,
실제로 그런 수를 하나 제시(exhibit)하고 그 수가 요구된 성질(property)을 만족함을 보이는 것입니다.
`2.5`는 `5 / 2` 또는,
문맥(context)만으로 실수라는 점이 분명하지 않을 때는 `(5 : ℝ) / 2`로 입력할 수 있는데,
이 수는 필요한 성질을 만족하고,
`norm_num` 전술이 그것을 자동으로 확인해 줍니다.

정보를 조합하는 방법은 몇 가지가 있습니다.
목표가 존재 한정자(existential quantifier)로 시작할 때는,
`use` 전술을 사용해 객체(object)를 제시하고,
그러면 남는 목표는 그 객체가 원하는 성질을 가진다는 것을 보이는 것입니다.

```
example : ∃ x : ℝ, 2 < x ∧ x < 3 := by
 use 5 / 2
 norm_num

```

`use` 전술에는 데이터(data)뿐 아니라 증명(proof)도 함께 줄 수 있습니다.

```
example : ∃ x : ℝ, 2 < x ∧ x < 3 := by
 have h1 : 2 < (5 : ℝ) / 2 := by norm_num
 have h2 : (5 : ℝ) / 2 < 3 := by norm_num
 use 5 / 2, h1, h2

```

사실 `use` 전술은 사용 가능한 가정(assumption)도 자동으로 활용하려고 시도합니다.

```
example : ∃ x : ℝ, 2 < x ∧ x < 3 := by
 have h : 2 < (5 : ℝ) / 2 ∧ (5 : ℝ) / 2 < 3 := by norm_num
 use 5 / 2

```

또는 Lean의 *익명 생성자 표기(anonymous constructor notation)*를 사용해,
존재 한정자(existential quantifier)의 증명을 직접 만들 수도 있습니다.

```
example : ∃ x : ℝ, 2 < x ∧ x < 3 :=
 have h : 2 < (5 : ℝ) / 2 ∧ (5 : ℝ) / 2 < 3 := by norm_num
 ⟨5 / 2, h⟩

```

여기에는 `by`가 없다는 점에 주목하세요.
즉 이것은 명시적 증명 항(explicit proof term)입니다.
왼쪽과 오른쪽 꺾쇠괄호(angle bracket)는 각각 `\<`, `\>`로 입력할 수 있는데,
현재 목표에 맞는 적절한 생성(construction)을 사용하여
주어진 데이터를 조합하라고 Lean에게 지시합니다.
이 표기는 전술 모드(tactic mode)에 들어가지 않고도 사용할 수 있습니다.

```
example : ∃ x : ℝ, 2 < x ∧ x < 3 :=
 ⟨5 / 2, by norm_num⟩

```

이제 존재 명제(exists statement)를 어떻게 *증명*하는지는 알았습니다.
그렇다면 그것을 어떻게 *사용*할까요?
어떤 성질을 가진 객체가 존재한다는 것을 안다면,
그런 객체 하나에 이름을 붙여 그것에 대해 추론할 수 있어야 합니다.
예를 들어 지난 절에서 `FnUb f a`, `FnLb f a`를 보았습니다.
이는 각각 `a`가 `f`의 상계(upper bound), 하계(lower bound)라는 뜻입니다.
존재 한정자를 사용하면,
상계를 구체적으로 적지 않고도 “`f`는 위로 유계(bounded above)이다”라고 말할 수 있습니다.

```
def FnUb (f : ℝ → ℝ) (a : ℝ) : Prop :=
 ∀ x, f x ≤ a

def FnLb (f : ℝ → ℝ) (a : ℝ) : Prop :=
 ∀ x, a ≤ f x

def FnHasUb (f : ℝ → ℝ) :=
 ∃ a, FnUb f a

def FnHasLb (f : ℝ → ℝ) :=
 ∃ a, FnLb f a

```

지난 절의 정리 `FnUb_add`를 사용하면,
`f`, `g`가 각각 상계를 가지면 `fun x ↦ f x + g x`도 상계를 가진다는 것을 증명할 수 있습니다.

```
variable {f g : ℝ → ℝ}

example (ubf : FnHasUb f) (ubg : FnHasUb g) : FnHasUb fun x ↦ f x + g x := by
 rcases ubf with ⟨a, ubfa⟩
 rcases ubg with ⟨b, ubgb⟩
 use a + b
 apply fnUb_add ubfa ubgb

```

`rcases` 전술은 존재 한정자 안의 정보를 꺼내(pack/unpack) 줍니다.
`⟨a, ubfa⟩`처럼 쓰는 주석(annotation)은,
익명 생성자와 같은 꺾쇠괄호를 사용하지만 여기서는 *패턴(pattern)*이라 불립니다.
이는 주된 인자를 풀어낼 때 기대하는 정보의 모양을 나타냅니다.
`f`가 상계를 가진다는 가정 `ubf`가 주어졌을 때,
`rcases ubf with ⟨a, ubfa⟩`는 문맥(context)에 상계 `a`를 새로운 변수로 추가하고,
그것이 실제로 그 성질을 가진다는 가정 `ubfa`도 함께 추가합니다.
목표(goal)는 바뀌지 않습니다.
하지만 이제 우리는 이 새 객체와 새 가정을 사용해 목표를 증명할 수 있습니다.
이는 수학에서 매우 흔한 추론 방식입니다.
가정이 주장하거나 암시하는 객체의 존재를 꺼내어,
그것을 사용해 또 다른 무언가의 존재를 보이는 것입니다.

이 방법으로 다음을 증명해 보세요.
지난 절의 예제 일부를 `fn_ub_add`처럼 이름이 있는 정리(named theorem)로 만들어 두는 것도 도움이 되고,
아니면 그 논증을 직접 증명 안에 넣어도 됩니다.

```
example (lbf : FnHasLb f) (lbg : FnHasLb g) : FnHasLb fun x ↦ f x + g x := by
 sorry

example {c : ℝ} (ubf : FnHasUb f) (h : c ≥ 0) : FnHasUb fun x ↦ c * f x := by
 sorry

```

`rcases`의 `r`은 “recursive”를 뜻합니다.
중첩된 자료(nested data)를 풀어내기 위해 임의로 복잡한 패턴을 사용할 수 있기 때문입니다.
`rintro` 전술은 `intro`와 `rcases`를 결합한 것입니다.

```
example : FnHasUb f → FnHasUb g → FnHasUb fun x ↦ f x + g x := by
 rintro ⟨a, ubfa⟩ ⟨b, ubgb⟩
 exact ⟨a + b, fnUb_add ubfa ubgb⟩

```

실은 Lean은 식(expression)과 증명 항(proof term) 안에서도
패턴 매칭(pattern matching) 방식의 `fun` 표기를 지원합니다.

```
example : FnHasUb f → FnHasUb g → FnHasUb fun x ↦ f x + g x :=
 fun ⟨a, ubfa⟩ ⟨b, ubgb⟩ ↦ ⟨a + b, fnUb_add ubfa ubgb⟩

```

가정(hypothesis)에 들어 있는 정보를 꺼내는 일은 매우 중요하기 때문에,
Lean과 Mathlib은 이를 위한 여러 구문(syntax)을 제공합니다.
예를 들어 `obtain` 전술은 매우 직관적인 문법을 제공합니다.

```
example (ubf : FnHasUb f) (ubg : FnHasUb g) : FnHasUb fun x ↦ f x + g x := by
 obtain ⟨a, ubfa⟩ := ubf
 obtain ⟨b, ubgb⟩ := ubg
 exact ⟨a + b, fnUb_add ubfa ubgb⟩

```

첫 번째 `obtain`은 `ubf`의 “내용(contents)”을 주어진 패턴과 맞춘 뒤,
그 구성 요소(component)를 지정한 변수들에 할당한다고 생각하면 됩니다.
`rcases`와 `obtain`은 인자를 `destruct`한다고 말합니다.

Lean은 다른 함수형 프로그래밍 언어(functional programming language)와 비슷한 구문도 지원합니다.

```
example (ubf : FnHasUb f) (ubg : FnHasUb g) : FnHasUb fun x ↦ f x + g x := by
 cases ubf
 case intro a ubfa =>
 cases ubg
 case intro b ubgb =>
 exact ⟨a + b, fnUb_add ubfa ubgb⟩

example (ubf : FnHasUb f) (ubg : FnHasUb g) : FnHasUb fun x ↦ f x + g x := by
 cases ubf
 next a ubfa =>
 cases ubg
 next b ubgb =>
 exact ⟨a + b, fnUb_add ubfa ubgb⟩

example (ubf : FnHasUb f) (ubg : FnHasUb g) : FnHasUb fun x ↦ f x + g x := by
 match ubf, ubg with
 | ⟨a, ubfa⟩, ⟨b, ubgb⟩ =>
 exact ⟨a + b, fnUb_add ubfa ubgb⟩

example (ubf : FnHasUb f) (ubg : FnHasUb g) : FnHasUb fun x ↦ f x + g x :=
 match ubf, ubg with
 | ⟨a, ubfa⟩, ⟨b, ubgb⟩ =>
 ⟨a + b, fnUb_add ubfa ubgb⟩

```

첫 번째 예제에서 `cases ubf` 뒤에 커서를 놓으면,
이 전술이 Lean이 `intro`라는 태그(tag)를 붙인 하나의 목표를 만든다는 것을 볼 수 있습니다.
(이 이름은 존재 명제의 증명을 만드는 공리적 원시자(axiomatic primitive)의 내부 이름에서 왔습니다.)
그다음 `case` 전술이 각 구성 요소의 이름을 붙입니다.
두 번째 예제는 비슷하지만,
`case` 대신 `next`를 쓰면 `intro`라는 이름을 굳이 언급하지 않아도 됩니다.
마지막 두 예제의 `match`는,
우리가 하고 있는 일이 바로 컴퓨터 과학(computer science)에서 말하는 “패턴 매칭(pattern matching)”임을 강조합니다.
세 번째 증명은 `by`로 시작하므로,
오른쪽 화살표 오른편에는 `match`의 전술 버전(tactic version)이 전술 증명(tactic proof)을 기대합니다.
마지막 예제는 증명 항(proof term)이며,
전술은 전혀 사용되지 않습니다.

이 책의 나머지 부분에서는,
존재 한정자를 다루는 선호되는 방법으로 `rcases`, `rintro`, `obtain`만 사용하겠습니다.
하지만 대안 구문도 한 번쯤 보는 것은 나쁘지 않습니다.
특히 여러분이 컴퓨터 과학자들과 함께 있게 될 가능성이 있다면 더욱 그렇습니다.

`rcases`의 한 가지 쓰임새를 보여 주기 위해,
오래된 수학 명제 하나를 증명해 보겠습니다.
정수 `x`, `y`가 각각 두 제곱의 합(sum of two squares)으로 표현될 수 있다면,
그 곱 `x * y`도 두 제곱의 합으로 표현될 수 있다는 명제입니다.
사실 이 명제는 정수뿐 아니라 임의의 가환환(commutative ring)에 대해서도 참입니다.
다음 예제에서 `rcases`는 두 개의 존재 한정자를 한 번에 풀어냅니다.
그다음 `x * y`를 두 제곱의 합으로 쓰는 데 필요한 “마법 같은 값”들을 `use`에 목록 형태로 제공하고,
`ring`으로 그것들이 실제로 맞는지 확인합니다.

```
variable {α : Type*} [CommRing α]

def SumOfSquares (x : α) :=
 ∃ a b, x = a ^ 2 + b ^ 2

theorem sumOfSquares_mul {x y : α} (sosx : SumOfSquares x) (sosy : SumOfSquares y) :
 SumOfSquares (x * y) := by
 rcases sosx with ⟨a, b, xeq⟩
 rcases sosy with ⟨c, d, yeq⟩
 rw [xeq, yeq]
 use a * c - b * d, a * d + b * c
 ring

```

이 증명은 많은 통찰(insight)을 제공하지는 않지만,
다음과 같이 동기를 부여할 수 있습니다.
*가우스 정수(Gaussian integer)*는 `a + bi` 꼴의 수로,
여기서 `a`, `b`는 정수이고 `i = √-1`입니다.
가우스 정수 `a + bi`의 *노름(norm)*은 정의상 `a^2 + b^2`입니다.
따라서 가우스 정수의 노름은 두 제곱의 합이고,
모든 두 제곱의 합은 이런 식으로 표현될 수 있습니다.
위 정리는 가우스 정수의 곱의 노름이 각 노름의 곱이라는 사실을 반영합니다.
즉 `x`가 `a + bi`의 노름이고,
`y`가 `c + di`의 노름이면,
`xy`는 `(a + bi)(c + di)`의 노름입니다.
이 다소 암호 같은 증명은,
형식화하기 가장 쉬운 증명이 항상 가장 명료한(perspicuous) 증명은 아니라는 사실을 잘 보여 줍니다.
[7.3절](C07_Structures.html#section-building-the-gaussian-integers)에서는
가우스 정수를 직접 정의하고,
이를 사용해 다른 증명을 제시할 수 있도록 필요한 도구를 제공하겠습니다.

존재 한정자 안의 등식(equation)을 꺼낸 뒤,
그것으로 목표 안의 식을 재작성하는 패턴(pattern)은 아주 자주 등장합니다.
그만큼 자주 쓰이기 때문에 `rcases` 전술은 이를 위한 축약(abbreviation)을 제공합니다.
새 식별자(identifier) 대신 `rfl` 키워드를 사용하면,
`rcases`가 재작성을 자동으로 수행합니다.
(이 요령은 패턴 매칭 람다(pattern-matching lambda)에는 작동하지 않습니다.)

```
theorem sumOfSquares_mul' {x y : α} (sosx : SumOfSquares x) (sosy : SumOfSquares y) :
 SumOfSquares (x * y) := by
 rcases sosx with ⟨a, b, rfl⟩
 rcases sosy with ⟨c, d, rfl⟩
 use a * c - b * d, a * d + b * c
 ring

```

보편 한정자(universal quantifier)와 마찬가지로,
존재 한정자도 어디에나 숨어 있습니다.
어디를 봐야 하는지 알면 쉽게 발견할 수 있습니다.
예를 들어 나눗셈 가능성(divisibility)도 암묵적으로는 “존재한다(exists)”는 진술입니다.

```
example (divab : a ∣ b) (divbc : b ∣ c) : a ∣ c := by
 rcases divab with ⟨d, beq⟩
 rcases divbc with ⟨e, ceq⟩
 rw [ceq, beq]
 use d * e; ring

```

여기서도 다시 `rcases`와 `rfl`을 함께 쓰기 좋은 상황이 됩니다.
위 증명에서 직접 시도해 보세요.
상당히 손맛이 좋습니다.

그다음에는 다음을 증명해 보세요.

```
example (divab : a ∣ b) (divac : a ∣ c) : a ∣ b + c := by
 sorry

```

또 다른 중요한 예로,
함수 `f : α → β`가 공역(codomain) `β`의 모든 `y`에 대해,
정의역(domain) `α`의 어떤 `x`가 존재해서 `f(x) = y`가 되면
`f`를 *전사(surjective)*라고 합니다.
이 명제는 보편 한정자와 존재 한정자를 모두 포함하므로,
다음 예제가 `intro`와 `use`를 함께 사용하는 이유가 설명됩니다.

```
example {c : ℝ} : Surjective fun x ↦ x + c := by
 intro x
 use x - c
 dsimp; ring

```

다음 예제도 정리 `mul_div_cancel₀`를 이용해 직접 해 보세요.

```
example {c : ℝ} (h : c ≠ 0) : Surjective fun x ↦ c * x := by
 sorry

```

이쯤에서 `field_simp`라는 전술도 언급할 만합니다.
이 전술은 분모(denominator)를 유용한 방식으로 없애 주는 경우가 많고,
`ring` 전술과 함께 쓰일 수 있습니다.

```
example (x y : ℝ) (h : x - y ≠ 0) : (x ^ 2 - y ^ 2) / (x - y) = x + y := by
 field_simp [h]
 ring

```

다음 예제는 전사성(surjectivity) 가정을 적절한 값에 적용해 사용하는 모습입니다.
`rcases`는 가정뿐 아니라 임의의 식에도 쓸 수 있다는 점을 기억하세요.

```
example {f : ℝ → ℝ} (h : Surjective f) : ∃ x, f x ^ 2 = 4 := by
 rcases h 2 with ⟨x, hx⟩
 use x
 rw [hx]
 norm_num

```

이 방법을 사용해,
전사 함수의 합성(composition)도 전사라는 것을 보여 보세요.

```
variable {α : Type*} {β : Type*} {γ : Type*}
variable {g : β → γ} {f : α → β}

example (surjg : Surjective g) (surjf : Surjective f) : Surjective fun x ↦ g (f x) := by
 sorry

```

## 3.3. 부정(Negation)

기호 `¬`는 부정(negation)을 나타냅니다.
따라서 `¬ x < y`는 `x`가 `y`보다 작지 않다는 뜻이고,
`¬ x = y`(또는 동치인 `x ≠ y`)는 `x`와 `y`가 같지 않다는 뜻이며,
`¬ ∃ z, x < z ∧ z < y`는 `x`와 `y` 사이에 엄밀히(strictly) 놓이는 `z`가 존재하지 않는다는 뜻입니다.
Lean에서 `¬ A` 표기는 `A → False`의 약자입니다.
즉 `A`가 모순(contradiction)을 함의한다고 생각할 수 있습니다.
실질적으로 이것은 여러분이 이미 부정을 다루는 법을 어느 정도 알고 있다는 뜻입니다.
`¬ A`를 증명하려면 가정 `h : A`를 도입한 뒤 `False`를 증명하면 되고,
`h : ¬ A`와 `h' : A`가 있으면 `h h'`를 적용해 `False`를 얻을 수 있습니다.

이를 보여 주기 위해,
엄격한 순서(strict order)에 대한 비반사성(irreflexivity) 원리 `lt_irrefl`을 생각해 봅시다.
이 원리는 모든 `a`에 대해 `¬ a < a`라고 말합니다.
비대칭성(asymmetry) 원리 `lt_asymm`은 `a < b → ¬ b < a`라고 말합니다.
이제 `lt_asymm`이 `lt_irrefl`로부터 따라 나옴을 보여 봅시다.

```
example (h : a < b) : ¬b < a := by
 intro h'
 have : a < a := lt_trans h h'
 apply lt_irrefl a this

```

이 예제는 몇 가지 새로운 요령을 보여 줍니다.
첫째, `have`를 라벨(label) 없이 사용하면,
Lean은 그 이름으로 `this`를 사용합니다.
짧은 증명에서는 이전 결과를 다시 가리키기에 편리합니다.
그리고 이 증명에서 정말 주목해야 할 점은,
`intro` 전술의 결과가 목표 `False`를 남긴다는 사실과,
마침내 `a < a`의 증명을 `lt_irrefl`에 적용해 `False`를 얻는다는 사실입니다.

다음은 또 다른 예제입니다.
여기서는 지난 절에서 정의한,
함수가 상계(upper bound)를 가진다는 뜻의 술어(predicate) `FnHasUb`를 사용합니다.

```
example (h : ∀ a, ∃ x, f x > a) : ¬FnHasUb f := by
 intro fnub
 rcases fnub with ⟨a, fnuba⟩
 rcases h a with ⟨x, hx⟩
 have : f x ≤ a := fnuba x
 linarith

```

문맥(context)에 선형 등식(linear equation)과 부등식(inequality)이 들어 있을 때,
목표가 그것들로부터 따라 나오면 `linarith`를 사용하는 것이 편리하다는 점을 기억하세요.

비슷한 방식으로 다음도 증명해 보세요.

```
example (h : ∀ a, ∃ x, f x < a) : ¬FnHasLb f :=
 sorry

example : ¬FnHasUb fun x ↦ x :=
 sorry

```

Mathlib은 순서(order)와 부정(negation)을 관련짓는 여러 유용한 정리를 제공합니다.

```
#check (not_le_of_gt : a > b → ¬a ≤ b)
#check (not_lt_of_ge : a ≥ b → ¬a < b)
#check (lt_of_not_ge : ¬a ≥ b → a < b)
#check (le_of_not_gt : ¬a > b → a ≤ b)

```

함수 `f`가 비감소(nondecreasing)라는 술어 `Monotone f`를 떠올려 보세요.
방금 나열한 정리들 일부를 이용해 다음을 증명해 보세요.

```
example (h : Monotone f) (h' : f a < f b) : a < b := by
 sorry

example (h : a ≤ b) (h' : f b < f a) : ¬Monotone f := by
 sorry

```

방금 본 첫 번째 예제는,
`<`를 `≤`로 바꾸면 더 이상 증명할 수 없음을 보일 수 있습니다.
보편 한정된 명제(universally quantified statement)의 부정(negation)은
반례(counterexample)를 하나 주면 증명할 수 있다는 점에 주목하세요.
다음 증명을 완성해 보세요.

```
example : ¬∀ {f : ℝ → ℝ}, Monotone f → ∀ {a b}, f a ≤ f b → a ≤ b := by
 intro h
 let f := fun x : ℝ ↦ (0 : ℝ)
 have monof : Monotone f := by sorry
 have h' : f 1 ≤ f 0 := le_refl _
 sorry

```

이 예제는 `let` 전술을 도입합니다.
이 전술은 문맥에 *지역 정의(local definition)*를 추가합니다.
`let` 명령 뒤에 커서를 두면,
목표 창에서 `f : ℝ → ℝ := fun x ↦ 0`라는 정의가 문맥에 추가된 것을 볼 수 있습니다.
Lean은 필요할 때 이 정의를 펼칩니다.
특히 `le_refl`로 `f 1 ≤ f 0`를 증명할 때,
Lean은 `f 1`, `f 0`을 둘 다 `0`으로 줄여 줍니다.

이제 `le_of_not_gt`를 사용해 다음을 증명해 보세요.

```
example (x : ℝ) (h : ∀ ε > 0, x < ε) : x ≤ 0 := by
 sorry

```

방금 수행한 여러 증명에는,
어떤 성질 `P`에 대해
“`P`를 만족하는 것은 아무것도 없다”는 말이
“모든 것이 `P`를 만족하지 않는다”와 같고,
“모든 것이 `P`를 만족하는 것은 아니다”가
“`P`를 만족하지 않는 것이 하나 존재한다”와 같다는 사실이 암묵적으로 들어 있습니다.
즉 다음 네 가지 함의(implication)는 모두 타당합니다.
(다만 그중 하나는 지금까지 설명한 도구만으로는 증명할 수 없습니다.)

```
variable {α : Type*} (P : α → Prop) (Q : Prop)

example (h : ¬∃ x, P x) : ∀ x, ¬P x := by
 sorry

example (h : ∀ x, ¬P x) : ¬∃ x, P x := by
 sorry

example (h : ¬∀ x, P x) : ∃ x, ¬P x := by
 sorry

example (h : ∃ x, ¬P x) : ¬∀ x, P x := by
 sorry

```

첫째, 둘째, 넷째는 이미 본 방법으로 비교적 곧바로 증명할 수 있습니다.
직접 시도해 보기를 권합니다.
셋째는 더 어렵습니다.
어떤 객체의 비존재가 모순된다는 사실에서,
그 객체의 존재를 결론 내리기 때문입니다.
이것은 *고전적(classical)* 수학 추론의 한 예입니다.
모순에 의한 증명(proof by contradiction)을 사용하면 셋째 함의를 다음과 같이 증명할 수 있습니다.

```
example (h : ¬∀ x, P x) : ∃ x, ¬P x := by
 by_contra h'
 apply h
 intro x
 show P x
 by_contra h''
 exact h' ⟨x, h''⟩

```

이 증명이 어떻게 작동하는지 꼭 이해해 보세요.
`by_contra` 전술은 목표 `Q`를 증명할 때,
`¬ Q`를 가정하고 모순을 유도하는 방식으로 작업하게 해 줍니다.
사실 이것은 동치 `not_not : ¬ ¬ Q ↔ Q`를 사용하는 것과 같습니다.
이제 `by_contra`를 사용해 이 동치의 정방향(forward direction)을 증명할 수 있는지 확인해 보세요.
반대 방향(reverse direction)은 보통의 부정 규칙만으로 따라 나옵니다.

```
example (h : ¬¬Q) : Q := by
 sorry

example (h : Q) : ¬¬Q := by
 sorry

```

모순에 의한 증명(proof by contradiction)을 사용해,
위에서 이미 증명한 함의 중 하나의 역(converse)을 다음과 같이 보이세요.
(힌트: 먼저 `intro`를 사용하세요.)

```
example (h : ¬FnHasUb f) : ∀ a, ∃ x, f x > a := by
 sorry

```

앞에 부정이 붙은 복합 명제(compound statement)를 직접 다루는 일은 종종 번거롭습니다.
그래서 수학에서는 부정을 안쪽으로 밀어 넣어(pushing inward)
동치인 더 다루기 쉬운 형태로 바꾸는 패턴이 자주 등장합니다.
이를 돕기 위해 Mathlib은 목표를 그런 식으로 다시 써 주는 `push_neg` 전술을 제공합니다.
`push_neg at h`라고 쓰면 가정 `h`를 그런 식으로 다시 진술해 줍니다.

```
example (h : ¬∀ a, ∃ x, f x > a) : FnHasUb f := by
 push_neg at h
 exact h

example (h : ¬FnHasUb f) : ∀ a, ∃ x, f x > a := by
 dsimp only [FnHasUb, FnUb] at h
 push_neg at h
 exact h

```

두 번째 예제에서는 `FnHasUb`, `FnUb`의 정의를 펼치기 위해 `dsimp`를 사용합니다.
(`FnUb`는 한정자(scope of a quantifier) 안에 나타나므로,
이를 펼칠 때는 `rw`가 아니라 `dsimp`를 써야 합니다.)
위의 `¬∃ x, P x`, `¬∀ x, P x` 예제에서도,
`push_neg` 전술이 기대한 대로 작동함을 확인할 수 있습니다.
논리곱(conjunction) 기호를 아직 본격적으로 설명하지 않았더라도,
`push_neg`를 사용하면 다음을 증명할 수 있어야 합니다.

```
example (h : ¬Monotone f) : ∃ x y, x ≤ y ∧ f y < f x := by
 sorry

```

Mathlib에는 `contrapose`라는 전술도 있습니다.
이 전술은 목표 `A → B`를 `¬B → ¬A`로 바꿉니다.
마찬가지로 `h : A`라는 가정에서 `B`를 증명하려는 상황에서 `contrapose h`를 쓰면,
`¬B` 가정으로부터 `¬A`를 증명하는 목표가 남습니다.
`contrapose` 대신 `contrapose!`를 사용하면,
목표와 관련된 가정에 `push_neg`까지 함께 적용해 줍니다.

```
example (h : ¬FnHasUb f) : ∀ a, ∃ x, f x > a := by
 contrapose! h
 exact h

example (x : ℝ) (h : ∀ ε > 0, x ≤ ε) : x ≤ 0 := by
 contrapose! h
 use x / 2
 constructor <;> linarith

```

`constructor` 명령과,
그 뒤 세미콜론(semicolon)을 사용하는 방식은 아직 설명하지 않았지만,
다음 절에서 다루겠습니다.

이 절의 마지막은 *ex falso* 원리입니다.
이는 모순으로부터는 무엇이든 따라 나온다는 원리입니다.
Lean에서는 이것이 `False.elim`으로 표현되며,
임의의 명제 `P`에 대해 `False → P`를 제공합니다.
다소 이상하게 들릴 수 있지만,
실제로는 매우 자주 등장합니다.
우리는 종종 경우 나누기(case split)로 정리를 증명하는데,
그중 어떤 경우가 모순된다는 것을 보일 수 있을 때가 있습니다.
그 경우 다음 경우로 넘어가기 위해서는,
그 모순이 현재 목표를 성립시킨다고 말해 주어야 합니다.
(경우 나누기 추론의 예는 [3.5절](#disjunction)에서 보게 됩니다.)

Lean은 모순에 도달했을 때 목표를 닫는 여러 방법을 제공합니다.

```
example (h : 0 < 0) : a > 37 := by
 exfalso
 apply lt_irrefl 0 h

example (h : 0 < 0) : a > 37 :=
 absurd h (lt_irrefl 0)

example (h : 0 < 0) : a > 37 := by
 have h' : ¬0 < 0 := lt_irrefl 0
 contradiction

```

`exfalso` 전술은 현재 목표를 `False`를 증명하는 목표로 바꿉니다.
`h : P`, `h' : ¬ P`가 있으면,
항(term) `absurd h h'`는 어떤 명제든 성립시킵니다.
마지막으로 `contradiction` 전술은
`h : P`와 `h' : ¬ P`처럼 가정들 안의 모순을 찾아 목표를 닫으려 시도합니다.
물론 이 예제에서는 `linarith`도 잘 작동합니다.

## 3.4. 논리곱과 쌍함의(Conjunction and Iff)

논리곱(conjunction) 기호 `∧`가 “그리고(and)”를 나타낸다는 것은 이미 보았습니다.
`constructor` 전술을 사용하면,
`A ∧ B` 꼴의 명제를 `A`를 증명하고 이어서 `B`를 증명하는 방식으로 보일 수 있습니다.

```
example {x y : ℝ} (h₀ : x ≤ y) (h₁ : ¬y ≤ x) : x ≤ y ∧ x ≠ y := by
 constructor
 · assumption
 intro h
 apply h₁
 rw [h]

```

이 예제에서 `assumption` 전술은
목표를 해결해 줄 가정(assumption)을 Lean이 찾아 쓰도록 합니다.
마지막 `rw`가 `≤`의 반사성(reflexivity)을 적용하여 목표를 끝낸다는 점에 주목하세요.
다음은 같은 예제를 익명 생성자(anonymous constructor) 꺾쇠괄호를 사용해 수행하는 다른 방법들입니다.
첫 번째는 앞의 증명을 세련된 증명 항(proof-term) 버전으로 쓴 것이고,
`by` 키워드에서 잠시 전술 모드(tactic mode)로 들어갑니다.

```
example {x y : ℝ} (h₀ : x ≤ y) (h₁ : ¬y ≤ x) : x ≤ y ∧ x ≠ y :=
 ⟨h₀, fun h ↦ h₁ (by rw [h])⟩

example {x y : ℝ} (h₀ : x ≤ y) (h₁ : ¬y ≤ x) : x ≤ y ∧ x ≠ y :=
 have h : x ≠ y := by
 contrapose! h₁
 rw [h₁]
 ⟨h₀, h⟩

```

논리곱을 *사용*하려면,
두 부분의 증명을 꺼내(unpack) 사용하면 됩니다.
이를 위해 `rcases` 전술을 쓸 수 있고,
`rintro`나 패턴 매칭 `fun`도 사용할 수 있습니다.
사용 방식은 존재 한정자(existential quantifier)와 매우 비슷합니다.

```
example {x y : ℝ} (h : x ≤ y ∧ x ≠ y) : ¬y ≤ x := by
 rcases h with ⟨h₀, h₁⟩
 contrapose! h₁
 exact le_antisymm h₀ h₁

example {x y : ℝ} : x ≤ y ∧ x ≠ y → ¬y ≤ x := by
 rintro ⟨h₀, h₁⟩ h'
 exact h₁ (le_antisymm h₀ h')

example {x y : ℝ} : x ≤ y ∧ x ≠ y → ¬y ≤ x :=
 fun ⟨h₀, h₁⟩ h' ↦ h₁ (le_antisymm h₀ h')

```

`obtain` 전술과 비슷하게,
패턴 매칭 `have`도 있습니다.

```
example {x y : ℝ} (h : x ≤ y ∧ x ≠ y) : ¬y ≤ x := by
 have ⟨h₀, h₁⟩ := h
 contrapose! h₁
 exact le_antisymm h₀ h₁

```

`rcases`와 달리 여기서는 `have`를 써도 원래 가정 `h`가 문맥에 남습니다.
그리고 이 책에서는 쓰지 않겠지만,
다시 한 번 컴퓨터 과학자식 패턴 매칭 구문도 볼 수 있습니다.

```
example {x y : ℝ} (h : x ≤ y ∧ x ≠ y) : ¬y ≤ x := by
 cases h
 case intro h₀ h₁ =>
 contrapose! h₁
 exact le_antisymm h₀ h₁

example {x y : ℝ} (h : x ≤ y ∧ x ≠ y) : ¬y ≤ x := by
 cases h
 next h₀ h₁ =>
 contrapose! h₁
 exact le_antisymm h₀ h₁

example {x y : ℝ} (h : x ≤ y ∧ x ≠ y) : ¬y ≤ x := by
 match h with
 | ⟨h₀, h₁⟩ =>
 contrapose! h₁
 exact le_antisymm h₀ h₁

```

존재 한정자를 사용하는 경우와 달리,
가정 `h : A ∧ B`의 두 성분의 증명은 `h.left`, `h.right` 또는 동등하게 `h.1`, `h.2`로도 꺼낼 수 있습니다.

```
example {x y : ℝ} (h : x ≤ y ∧ x ≠ y) : ¬y ≤ x := by
 intro h'
 apply h.right
 exact le_antisymm h.left h'

example {x y : ℝ} (h : x ≤ y ∧ x ≠ y) : ¬y ≤ x :=
 fun h' ↦ h.right (le_antisymm h.left h')

```

이 기법들을 이용해,
다음 명제를 여러 방식으로 증명해 보세요.

```
example {m n : ℕ} (h : m ∣ n ∧ m ≠ n) : m ∣ n ∧ ¬n ∣ m :=
 sorry

```

익명 생성자, `rintro`, `rcases`와 함께
`∃`와 `∧`를 중첩(nest)해서 사용할 수도 있습니다.

```
example : ∃ x : ℝ, 2 < x ∧ x < 4 :=
 ⟨5 / 2, by norm_num, by norm_num⟩

example (x y : ℝ) : (∃ z : ℝ, x < z ∧ z < y) → x < y := by
 rintro ⟨z, xltz, zlty⟩
 exact lt_trans xltz zlty

example (x y : ℝ) : (∃ z : ℝ, x < z ∧ z < y) → x < y :=
 fun ⟨z, xltz, zlty⟩ ↦ lt_trans xltz zlty

```

`use` 전술을 사용할 수도 있습니다.

```
example : ∃ x : ℝ, 2 < x ∧ x < 4 := by
 use 5 / 2
 constructor <;> norm_num

example : ∃ m n : ℕ, 4 < m ∧ m < n ∧ n < 10 ∧ Nat.Prime m ∧ Nat.Prime n := by
 use 5
 use 7
 norm_num

example {x y : ℝ} : x ≤ y ∧ x ≠ y → x ≤ y ∧ ¬y ≤ x := by
 rintro ⟨h₀, h₁⟩
 use h₀
 exact fun h' ↦ h₁ (le_antisymm h₀ h')

```

첫 번째 예제에서 `constructor` 뒤의 세미콜론(semicolon)은,
그 결과 생기는 두 목표 모두에 `norm_num` 전술을 적용하라는 뜻입니다.

Lean에서 `A ↔ B`는 *정의상* `(A → B) ∧ (B → A)`는 아닙니다.
하지만 그렇게 정의했어도 되었을 만큼,
실제로는 거의 비슷하게 동작합니다.
이미 `h : A ↔ B`에서 두 방향을 꺼낼 때 `h.mp`, `h.mpr` 또는 `h.1`, `h.2`를 쓸 수 있다는 것을 보았습니다.
`cases`와 그 친구들도 사용할 수 있습니다.
필요충분(iff) 명제를 증명할 때는,
논리곱을 증명할 때처럼 `constructor`나 꺾쇠괄호를 사용할 수 있습니다.

```
example {x y : ℝ} (h : x ≤ y) : ¬y ≤ x ↔ x ≠ y := by
 constructor
 · contrapose!
 rintro rfl
 rfl
 contrapose!
 exact le_antisymm h

example {x y : ℝ} (h : x ≤ y) : ¬y ≤ x ↔ x ≠ y :=
 ⟨fun h₀ h₁ ↦ h₀ (by rw [h₁]), fun h₀ h₁ ↦ h₀ (le_antisymm h h₁)⟩

```

마지막 증명 항은 상당히 난해합니다.
이런 식(expression)을 작성할 때는,
중간중간 밑줄(underscore)을 두어 Lean이 무엇을 기대하는지 확인할 수 있다는 점을 기억하세요.

방금 본 여러 기법과 도구를 사용해 다음을 증명해 보세요.

```
example {x y : ℝ} : x ≤ y ∧ ¬y ≤ x ↔ x ≤ y ∧ x ≠ y :=
 sorry

```

조금 더 흥미로운 연습문제로,
임의의 두 실수 `x`, `y`에 대해
`x^2 + y^2 = 0`일 필요충분조건이 `x = 0`이고 `y = 0`인 것임을 보여 보세요.
`linarith`, `pow_two_nonneg`, `pow_eq_zero`를 사용해
보조정리(auxiliary lemma) 하나를 먼저 증명하는 것을 권합니다.

```
theorem aux {x y : ℝ} (h : x ^ 2 + y ^ 2 = 0) : x = 0 :=
 have h' : x ^ 2 = 0 := by sorry
 pow_eq_zero h'

example (x y : ℝ) : x ^ 2 + y ^ 2 = 0 ↔ x = 0 ∧ y = 0 :=
 sorry

```

Lean에서 쌍함의(bi-implication)는 두 가지 얼굴을 가집니다.
한편으로는 논리곱처럼 다루어 두 방향을 따로 쓸 수 있고,
다른 한편으로는 명제들 사이의 반사적(reflexive), 대칭적(symmetric), 추이적(transitive) 관계로 간주됩니다.
그래서 `calc`나 `rw`와 함께 사용할 수도 있습니다.
명제를 동치인 형태로 재작성하는 것은 종종 편리합니다.
다음 예제에서는 `abs_lt`를 이용해 `|x| < y` 꼴을 `-y < x ∧ x < y`라는 동치 명제로 바꾸고,
그 다음 예제에서는 `Nat.dvd_gcd_iff`를 이용해 `m ∣ Nat.gcd n k`를 `m ∣ n ∧ m ∣ k`로 바꿉니다.

```
example (x : ℝ) : |x + 3| < 5 → -8 < x ∧ x < 2 := by
 rw [abs_lt]
 intro h
 constructor <;> linarith

example : 3 ∣ Nat.gcd 6 15 := by
 rw [Nat.dvd_gcd_iff]
 constructor <;> norm_num

```

이제 아래 정리(theorem)로 `rw`를 사용해,
부정(negation) 함수가 비감소(monotone) 함수가 아님을 짧게 증명해 보세요.
(`push_neg`는 정의를 자동으로 펼치지 않으므로,
정리 증명 안의 `rw [Monotone]`가 필요하다는 점에 유의하세요.)

```
theorem not_monotone_iff {f : ℝ → ℝ} : ¬Monotone f ↔ ∃ x y, x ≤ y ∧ f x > f y := by
 rw [Monotone]
 push_neg
 rfl

example : ¬Monotone fun x : ℝ ↦ -x := by
 sorry

```

이 절의 나머지 연습문제들은 논리곱(conjunction)과 쌍함의(bi-implication)를 더 연습하도록 설계되었습니다.
*부분순서(partial order)*는 추이적(transitive), 반사적(reflexive), 반대칭적(antisymmetric)인 이항 관계(binary relation)라는 점을 기억하세요.
그보다 더 약한 개념도 종종 등장합니다.
*전순서(preorder)*는 단지 반사적이고 추이적인 관계일 뿐입니다.
임의의 전순서 `≤`에 대해,
Lean은 대응하는 엄격 전순서(strict preorder)를 `a < b ↔ a ≤ b ∧ ¬ b ≤ a`로 공리화합니다.
`≤`가 부분순서라면 `a < b`가 `a ≤ b ∧ a ≠ b`와 동치임을 보여 보세요.

```
variable {α : Type*} [PartialOrder α]
variable (a b : α)

example : a < b ↔ a ≤ b ∧ a ≠ b := by
 rw [lt_iff_le_not_ge]
 sorry

```

논리 연산 이외에는,
`le_refl`과 `le_trans`만 있으면 충분합니다.
`≤`가 전순서(preorder)라고만 가정해도,
엄격 순서(strict order)가 비반사적(irreflexive)이고 추이적(transitive)임을 증명할 수 있음을 보여 보세요.
둘째 예제에서는 편의를 위해 `<`를 `≤`와 `¬`로 바꾸는 데 `rw` 대신 단순화기(simplifier)를 사용합니다.
단순화기에 대해서는 나중에 다시 돌아오겠지만,
여기서는 주어진 보조정리를 서로 다른 값으로 여러 번 인스턴스화해서 반복적으로 사용할 수 있다는 사실만 이용하고 있습니다.

```
variable {α : Type*} [Preorder α]
variable (a b c : α)

example : ¬a < a := by
 rw [lt_iff_le_not_ge]
 sorry

example : a < b → b < c → a < c := by
 simp only [lt_iff_le_not_ge]
 sorry

```

## 3.5. 논리합(Disjunction)

논리합(disjunction) `A ∨ B`를 증명하는 정석적인 방법은
`A`를 증명하거나 `B`를 증명하는 것입니다.
`left` 전술은 `A`를 선택하고,
`right` 전술은 `B`를 선택합니다.

```
variable {x y : ℝ}

example (h : y > x ^ 2) : y > 0 ∨ y < -1 := by
 left
 linarith [pow_two_nonneg x]

example (h : -y > x ^ 2 + 1) : y > 0 ∨ y < -1 := by
 right
 linarith [pow_two_nonneg x]

```

“또는(or)”의 증명은 Lean이 어느 쪽 논리합항(disjunct)을 선택해야 하는지 추측해야 하므로,
익명 생성자(anonymous constructor)로는 만들 수 없습니다.
증명 항(proof term)을 쓸 때는,
대신 `Or.inl`과 `Or.inr`를 사용해 선택을 명시적으로 지정합니다.
여기서 `inl`은 “introduction left”,
`inr`는 “introduction right”의 약자입니다.

```
example (h : y > 0) : y > 0 ∨ y < -1 :=
 Or.inl h

example (h : y < -1) : y > 0 ∨ y < -1 :=
 Or.inr h

```

논리합을 한쪽만 증명해서 보인다는 것이 이상하게 느껴질 수도 있습니다.
실제로는 어느 경우가 성립하는지가,
가정과 데이터 안에 암묵적이거나 명시적으로 들어 있는 경우 나누기(case distinction)에 의해 결정되는 일이 많습니다.
`rcases` 전술은 `A ∨ B` 형태의 가정을 사용하는 데 도움이 됩니다.
논리곱이나 존재 한정자에 `rcases`를 사용할 때와 달리,
이 경우 `rcases`는 *두 개의 목표*를 만듭니다.
두 목표는 같은 결론(conclusion)을 가지지만,
첫 번째 분기(branch)에서는 `A`가 참이라고 가정하고,
두 번째 분기에서는 `B`가 참이라고 가정합니다.
즉 이름 그대로 `rcases`는 경우 나누기(proof by cases)를 수행하는 셈입니다.
언제나처럼 각 분기에서 가정에 어떤 이름을 붙일지도 우리가 지정할 수 있습니다.
다음 예제에서는 양쪽 분기 모두에 `h`라는 이름을 쓰라고 Lean에게 지시합니다.

```
example : x < |y| → x < y ∨ x < -y := by
 rcases le_or_gt 0 y with h | h
 · rw [abs_of_nonneg h]
 intro h; left; exact h
 · rw [abs_of_neg h]
 intro h; right; exact h

```

논리곱의 경우 패턴(pattern)이 `⟨h₀, h₁⟩`였는데,
논리합에서는 `h₀ | h₁`로 바뀐다는 점에 주목하세요.
첫 번째 패턴은 `h₀`와 `h₁`를 *둘 다* 담고 있는 데이터를 맞추는 것이고,
막대기(bar)가 들어간 두 번째 패턴은 `h₀` 또는 `h₁` 중 *하나*를 담고 있는 데이터를 맞춘다고 생각하면 됩니다.
이 경우 두 목표가 따로 생기므로,
각 분기에서 같은 이름 `h`를 사용하는 방식을 택했습니다.

절댓값 함수(absolute value function)는 정의상,
`x ≥ 0`이면 `|x| = x`임을 즉시 증명할 수 있도록 되어 있습니다
(`abs_of_nonneg` 정리).
또 `x < 0`이면 `|x| = -x`임도 즉시 증명할 수 있습니다
(`abs_of_neg`).
`le_or_gt 0 x`라는 식(expression)은 `0 ≤ x ∨ x < 0`을 주므로,
이 두 경우로 나눌 수 있게 해 줍니다.

Lean은 논리합에 대해서도 컴퓨터 과학자식 패턴 매칭(pattern matching) 구문을 지원합니다.
여기서는 `cases` 전술이 오히려 더 매력적일 수 있습니다.
각 `case`에 이름을 붙일 수 있고,
각 분기에서 도입되는 가정(hypothesis)의 이름을 그 가정이 실제로 쓰이는 곳 가까이에서 정할 수 있기 때문입니다.

```
example : x < |y| → x < y ∨ x < -y := by
 cases le_or_gt 0 y
 case inl h =>
 rw [abs_of_nonneg h]
 intro h; left; exact h
 case inr h =>
 rw [abs_of_neg h]
 intro h; right; exact h

```

`inl`, `inr`라는 이름은 각각 “intro left”, “intro right”의 약자입니다.
`case`를 사용하면 두 경우를 어느 순서로 증명해도 된다는 장점이 있습니다.
Lean이 태그(tag)를 사용해 관련 목표를 찾아 주기 때문입니다.
그 점이 중요하지 않다면 `next`, `match`, 심지어 패턴 매칭 `have`도 사용할 수 있습니다.

```
example : x < |y| → x < y ∨ x < -y := by
 cases le_or_gt 0 y
 next h =>
 rw [abs_of_nonneg h]
 intro h; left; exact h
 next h =>
 rw [abs_of_neg h]
 intro h; right; exact h

example : x < |y| → x < y ∨ x < -y := by
 match le_or_gt 0 y with
 | Or.inl h =>
 rw [abs_of_nonneg h]
 intro h; left; exact h
 | Or.inr h =>
 rw [abs_of_neg h]
 intro h; right; exact h

```

`match`의 경우에는 논리합을 증명하는 표준 생성자(constructor)의 전체 이름인 `Or.inl`, `Or.inr`를 써야 합니다.
이 교재에서는 논리합에 대한 경우 나누기에는 보통 `rcases`를 사용할 것입니다.

다음 코드 조각의 처음 두 정리를 사용하여,
삼각부등식(triangle inequality)을 증명해 보세요.
이 정리들은 Mathlib에서 쓰는 것과 같은 이름을 갖고 있습니다.

```
namespace MyAbs

theorem le_abs_self (x : ℝ) : x ≤ |x| := by
 sorry

theorem neg_le_abs_self (x : ℝ) : -x ≤ |x| := by
 sorry

theorem abs_add (x y : ℝ) : |x + y| ≤ |x| + |y| := by
 sorry

```

이 연습문제가 재미있었다면(말장난 의도 있습니다),
논리합을 더 연습할 다음 문제도 해 보세요.

```
theorem lt_abs : x < |y| ↔ x < y ∨ x < -y := by
 sorry

theorem abs_lt : |x| < y ↔ -y < x ∧ x < y := by
 sorry

```

중첩된 논리합(nested disjunction)에 대해서도 `rcases`, `rintro`를 사용할 수 있습니다.
이것이 실제로 여러 목표를 만드는 경우 나누기로 이어질 때는,
각 새 목표의 패턴을 세로 막대(vertical bar)로 구분합니다.

```
example {x : ℝ} (h : x ≠ 0) : x < 0 ∨ x > 0 := by
 rcases lt_trichotomy x 0 with xlt | xeq | xgt
 · left
 exact xlt
 · contradiction
 · right; exact xgt

```

패턴을 계속 중첩할 수도 있고,
등식을 대입하기 위해 `rfl` 키워드를 계속 사용할 수도 있습니다.

```
example {m n k : ℕ} (h : m ∣ n ∨ m ∣ k) : m ∣ n * k := by
 rcases h with ⟨a, rfl⟩ | ⟨b, rfl⟩
 · rw [mul_assoc]
 apply dvd_mul_right
 · rw [mul_comm, mul_assoc]
 apply dvd_mul_right

```

다음을 한 줄짜리(길긴 하지만) 증명으로 해낼 수 있는지 보세요.
`rcases`로 가정을 풀고 경우를 나눈 뒤,
세미콜론과 `linarith`를 사용해 각 분기를 마무리하면 됩니다.

```
example {z : ℝ} (h : ∃ x y, z = x ^ 2 + y ^ 2 ∨ z = x ^ 2 + y ^ 2 + 1) : z ≥ 0 := by
 sorry

```

실수(real number)에서는 등식 `x * y = 0`이
`x = 0` 또는 `y = 0`을 뜻합니다.
Mathlib에서 이 사실은 `eq_zero_or_eq_zero_of_mul_eq_zero`라는 이름으로 들어 있으며,
논리합이 자연스럽게 등장하는 또 하나의 좋은 예입니다.
이를 사용해 다음을 증명해 보세요.

```
example {x : ℝ} (h : x ^ 2 = 1) : x = 1 ∨ x = -1 := by
 sorry

example {x y : ℝ} (h : x ^ 2 = y ^ 2) : x = y ∨ x = -y := by
 sorry

```

계산을 도울 때 `ring` 전술을 쓸 수 있다는 점도 기억하세요.

임의의 환 `R`에서,
어떤 0이 아닌 `y`에 대해 `x y = 0`이 되는 원소 `x`를 *왼쪽 영인자(left zero divisor)*라고 하고,
어떤 0이 아닌 `y`에 대해 `y x = 0`이 되는 원소 `x`를 *오른쪽 영인자(right zero divisor)*라고 하며,
이 둘 중 하나인 원소를 그냥 *영인자(zero divisor)*라고 합니다.
정리 `eq_zero_or_eq_zero_of_mul_eq_zero`는
실수가 비자명한(nontrivial) 영인자를 갖지 않는다고 말합니다.
이 성질을 가진 가환환(commutative ring)을 *정역(integral domain)*이라고 합니다.
방금 위의 두 정리에 대한 여러분의 증명은,
임의의 정역에서도 똑같이 작동해야 합니다.

```
variable {R : Type*} [CommRing R] [IsDomain R]
variable (x y : R)

example (h : x ^ 2 = 1) : x = 1 ∨ x = -1 := by
 sorry

example (h : x ^ 2 = y ^ 2) : x = y ∨ x = -y := by
 sorry

```

사실 조심스럽게 하면,
첫 번째 정리는 곱셈의 가환성(commutativity)을 쓰지 않고도 증명할 수 있습니다.
그 경우에는 `CommRing` 대신 `Ring`만 가정하면 충분합니다.

증명 중에는 어떤 명제가 참인지 거짓인지에 따라 경우를 나누고 싶을 때가 있습니다.
임의의 명제 `P`에 대해
`em P : P ∨ ¬ P`를 사용할 수 있습니다.
`em`은 “excluded middle”, 즉 배중률(excluded middle)의 약자입니다.

```
example (P : Prop) : ¬¬P → P := by
 intro h
 cases em P
 · assumption
 · contradiction

```

또는 `by_cases` 전술을 사용할 수도 있습니다.

```
example (P : Prop) : ¬¬P → P := by
 intro h
 by_cases h' : P
 · assumption
 contradiction

```

`by_cases` 전술은 각 분기에서 도입되는 가정에 라벨(label)을 지정할 수 있게 해 줍니다.
이 예제에서는 한 분기에서 `h' : P`,
다른 분기에서 `h' : ¬ P`가 됩니다.
라벨을 생략하면 Lean은 기본적으로 `h`를 사용합니다.
이제 `by_cases`를 사용해 한 방향(direction)을 보이는 방식으로,
다음 동치(equivalence)를 증명해 보세요.

```
example (P Q : Prop) : P → Q ↔ ¬P ∨ Q := by
 sorry

```

## 3.6. 수열과 수렴(Sequences and Convergence)

이제 우리는 제법 실제 수학(real mathematics)을 할 만큼 충분한 기술을 갖추었습니다.
Lean에서는 실수 수열(sequence) `s₀, s₁, s₂, ...`를 함수 `s : ℕ → ℝ`로 표현할 수 있습니다.
이 수열이 어떤 수 `a`로 *수렴(converge)*한다고 말하는 것은,
모든 `ε > 0`에 대해 어떤 시점 이후로 수열이 계속 `a`의 `ε` 이내에 머문다는 뜻입니다.
즉 어떤 수 `N`이 있어서,
모든 `n ≥ N`에 대해 `|s_n - a| < ε`가 성립한다는 것입니다.
Lean에서는 이를 다음과 같이 쓸 수 있습니다.

```
def ConvergesTo (s : ℕ → ℝ) (a : ℝ) :=
 ∀ ε > 0, ∃ N, ∀ n ≥ N, |s n - a| < ε

```

표기 `∀ ε > 0, ...`는 `∀ ε, ε > 0 → ...`의 편리한 축약(abbreviation)이고,
마찬가지로 `∀ n ≥ N, ...`는 `∀ n, n ≥ N → ...`의 축약입니다.
또 `ε > 0`는 `0 < ε`,
`n ≥ N`은 `N ≤ n`으로 정의된다는 점도 기억하세요.

이 절에서는 수렴(convergence)의 몇 가지 성질을 증명할 것입니다.
그에 앞서 등식(equality)을 다루는 데 유용한 세 가지 전술을 소개하겠습니다.
첫째는 `ext` 전술입니다.
이 전술은 두 함수(function)가 같음을 증명하는 방법을 제공합니다.
실수에서 실수로 가는 함수 `f(x) = x + 1`, `g(x) = 1 + x`를 생각해 봅시다.
물론 `f = g`입니다.
모든 `x`에 대해 같은 값을 돌려주기 때문입니다.
`ext` 전술은 각 입력값(argument value)에서 함수값이 같음을 증명함으로써,
함수 사이의 등식을 증명하게 해 줍니다.

```
example : (fun x y : ℝ ↦ (x + y) ^ 2) = fun x y : ℝ ↦ x ^ 2 + 2 * x * y + y ^ 2 := by
 ext
 ring

```

나중에 `ext`가 실제로 더 일반적이라는 것도 보게 될 것이고,
나타나는 변수의 이름을 직접 지정할 수도 있습니다.
예를 들어 위 증명에서 `ext`를 `ext u v`로 바꾸어 보아도 좋습니다.
둘째는 `congr` 전술입니다.
이 전술은 두 식(expression) 사이의 등식을,
서로 다른 부분(part)을 맞추는 방식으로 증명할 수 있게 해 줍니다.

```
example (a b : ℝ) : |a| = |a - b + b| := by
 congr
 ring

```

여기서 `congr` 전술은 양변의 `abs`를 벗겨 내고,
이제 `a = a - b + b`를 증명하라는 목표를 남깁니다.

마지막으로 `convert` 전술은,
어떤 정리의 결론(conclusion)이 현재 목표와 아주 조금 어긋날 때 그 정리를 적용하는 데 사용합니다.
예를 들어 `1 < a`로부터 `a < a * a`를 증명하고 싶다고 합시다.
라이브러리 정리 `mul_lt_mul_right`를 사용하면 `1 * a < a * a`를 증명할 수 있습니다.
한 가지 방법은 목표를 거꾸로 재작성해서 그 형태로 만드는 것입니다.
대신 `convert`를 쓰면,
정리를 있는 그대로 적용한 뒤
목표와 맞추기 위해 필요한 등식들을 따로 증명하게 할 수 있습니다.

```
example {a : ℝ} (h : 1 < a) : a < a * a := by
 convert (mul_lt_mul_right _).2 h
 · rw [one_mul]
 exact lt_trans zero_lt_one h

```

이 예제는 또 하나의 유용한 요령을 보여 줍니다.
밑줄(underscore)이 들어 있는 식을 적용했을 때 Lean이 그것을 자동으로 채울 수 없으면,
그 부분을 그냥 또 하나의 목표(goal)로 남겨 줍니다.

다음은 상수 수열(constant sequence) `a, a, a, ...`가 항상 수렴한다는 것을 보여 줍니다.

```
theorem convergesTo_const (a : ℝ) : ConvergesTo (fun x : ℕ ↦ a) a := by
 intro ε εpos
 use 0
 intro n nge
 rw [sub_self, abs_zero]
 apply εpos

```

Lean에는 `simp`라는 전술도 있는데,
이는 `rw [sub_self, abs_zero]` 같은 단계를 일일이 손으로 수행하는 수고를 종종 줄여 줍니다.
이에 대해서는 곧 더 자세히 설명하겠습니다.

이제 조금 더 흥미로운 정리를 봅시다.
` s`가 `a`로 수렴하고 `t`가 `b`로 수렴하면,
`fun n ↦ s n + t n`은 `a + b`로 수렴한다는 것을 보이겠습니다.
형식 증명(formal proof)을 쓰기 전에,
손으로 쓰는 증명(pen-and-paper proof)을 머릿속에 분명히 그려 두는 것이 도움이 됩니다.
`ε > 0`이 주어지면,
가설(hypothesis)을 사용해 `s`가 어느 시점 이후 `a`의 `ε / 2` 이내에 들어가도록 하는 `Ns`와,
`t`가 어느 시점 이후 `b`의 `ε / 2` 이내에 들어가도록 하는 `Nt`를 얻는 것이 아이디어입니다.
그러면 `n`이 `Ns`, `Nt`의 최댓값(maximum)보다 크거나 같을 때,
수열 `fun n ↦ s n + t n`은 `a + b`의 `ε` 이내에 있어야 합니다.
다음 예제는 이 전략을 구현하기 시작한 것입니다.
어떻게 마무리할지 직접 시도해 보세요.

```
theorem convergesTo_add {s t : ℕ → ℝ} {a b : ℝ}
 (cs : ConvergesTo s a) (ct : ConvergesTo t b) :
 ConvergesTo (fun n ↦ s n + t n) (a + b) := by
 intro ε εpos
 dsimp -- 이 줄은 꼭 필요하지는 않지만 목표(goal)를 조금 정리해 준다.
 have ε2pos : 0 < ε / 2 := by linarith
 rcases cs (ε / 2) ε2pos with ⟨Ns, hs⟩
 rcases ct (ε / 2) ε2pos with ⟨Nt, ht⟩
 use max Ns Nt
 sorry

```

힌트로는 `le_of_max_le_left`, `le_of_max_le_right`를 쓸 수 있고,
`norm_num`은 `ε / 2 + ε / 2 = ε`를 증명해 줄 수 있습니다.
또 `|s n + t n - (a + b)|`가 `|(s n - a) + (t n - b)|`와 같다는 것을 보일 때
`congr` 전술을 사용하는 것이 도움이 됩니다.
그렇게 한 뒤에는 삼각부등식(triangle inequality)을 사용할 수 있습니다.
변수 `s`, `t`, `a`, `b`를 모두 암묵적(implicit)으로 표시한 이유는,
가설들로부터 추론될 수 있기 때문이라는 점도 주목하세요.

덧셈 대신 곱셈으로 같은 정리를 증명하는 일은 까다롭습니다.
그래서 먼저 몇 가지 보조 명제를 증명하며 접근하겠습니다.
다음 증명도 완성해 보세요.
이는 `s`가 `a`로 수렴하면,
`fun n ↦ c * s n`이 `c * a`로 수렴함을 보여 줍니다.
`c`가 0인지 아닌지에 따라 경우를 나누는 것이 유용합니다.
0인 경우는 이미 처리해 두었고,
`c`가 0이 아니라는 추가 가정 아래에서 결과를 증명하는 부분을 여러분에게 남겨 두었습니다.

```
theorem convergesTo_mul_const {s : ℕ → ℝ} {a : ℝ} (c : ℝ) (cs : ConvergesTo s a) :
 ConvergesTo (fun n ↦ c * s n) (c * a) := by
 by_cases h : c = 0
 · convert convergesTo_const 0
 · rw [h]
 ring
 rw [h]
 ring
 have acpos : 0 < |c| := abs_pos.mpr h
 sorry

```

다음 정리도 그 자체로 흥미롭습니다.
수렴하는 수열(convergent sequence)은 결국 절댓값 기준으로 유계(bound)라는 것을 보여 줍니다.
출발점은 이미 적어 두었으니,
마무리해 보세요.

```
theorem exists_abs_le_of_convergesTo {s : ℕ → ℝ} {a : ℝ} (cs : ConvergesTo s a) :
 ∃ N b, ∀ n, N ≤ n → |s n| < b := by
 rcases cs 1 zero_lt_one with ⟨N, h⟩
 use N, |a| + 1
 sorry

```

사실 이 정리는,
모든 `n`에 대해 성립하는 상계 `b`가 존재한다고 더 강하게 말하도록 강화할 수도 있습니다.
하지만 우리의 목적에는 이 버전으로도 충분하며,
이 절 끝에서 더 일반적으로도 같은 현상이 성립함을 보게 됩니다.

다음 보조정리(auxiliary theorem)는,
` s`가 `a`로 수렴하고 `t`가 `0`으로 수렴하면,
`fun n ↦ s n * t n`이 `0`으로 수렴한다는 것입니다.
이를 위해 앞의 정리를 사용해,
어떤 시점 `N₀` 이후에는 `s`를 절댓값으로 제한하는 상계 `B`를 찾습니다.
우리가 개략적으로 적어 둔 전략을 이해해 보고,
증명을 완성해 보세요.

```
theorem aux {s t : ℕ → ℝ} {a : ℝ} (cs : ConvergesTo s a) (ct : ConvergesTo t 0) :
 ConvergesTo (fun n ↦ s n * t n) 0 := by
 intro ε εpos
 dsimp
 rcases exists_abs_le_of_convergesTo cs with ⟨N₀, B, h₀⟩
 have Bpos : 0 < B := lt_of_le_of_lt (abs_nonneg _) (h₀ N₀ (le_refl _))
 have pos₀ : ε / B > 0 := div_pos εpos Bpos
 rcases ct _ pos₀ with ⟨N₁, h₁⟩
 sorry

```

여기까지 왔다면 축하합니다.
이제 우리의 정리까지 거의 다 왔습니다.
다음 증명은 마지막 단계를 완성합니다.

```
theorem convergesTo_mul {s t : ℕ → ℝ} {a b : ℝ}
 (cs : ConvergesTo s a) (ct : ConvergesTo t b) :
 ConvergesTo (fun n ↦ s n * t n) (a * b) := by
 have h₁ : ConvergesTo (fun n ↦ s n * (t n + -b)) 0 := by
 apply aux cs
 convert convergesTo_add ct (convergesTo_const (-b))
 ring
 have := convergesTo_add h₁ (convergesTo_mul_const b cs)
 convert convergesTo_add h₁ (convergesTo_mul_const b cs) using 1
 · ext; ring
 ring

```

또 다른 도전적인 연습문제로,
극한(limit)이 유일하다는 증명의 다음 개요를 채워 보세요.
(용감하다면 개요 자체를 지우고 처음부터 스스로 증명해 보아도 좋습니다.)

```
theorem convergesTo_unique {s : ℕ → ℝ} {a b : ℝ}
 (sa : ConvergesTo s a) (sb : ConvergesTo s b) :
 a = b := by
 by_contra abne
 have : |a - b| > 0 := by sorry
 let ε := |a - b| / 2
 have εpos : ε > 0 := by
 change |a - b| / 2 > 0
 linarith
 rcases sa ε εpos with ⟨Na, hNa⟩
 rcases sb ε εpos with ⟨Nb, hNb⟩
 let N := max Na Nb
 have absa : |s N - a| < ε := by sorry
 have absb : |s N - b| < ε := by sorry
 have : |a - b| < |a - b| := by sorry
 exact lt_irrefl _ this

```

이 절의 마지막으로,
우리의 증명들이 일반화될 수 있다는 점을 지적해 두겠습니다.
예를 들어 자연수(natural number)에 대해 사용한 성질은,
그 구조가 `min`, `max`를 가진 부분순서(partial order)를 이룬다는 점뿐입니다.
따라서 곳곳의 `ℕ`를 임의의 선형순서(linear order) `α`로 바꾸어도 모든 것이 그대로 작동함을 확인할 수 있습니다.

```
variable {α : Type*} [LinearOrder α]

def ConvergesTo' (s : α → ℝ) (a : ℝ) :=
 ∀ ε > 0, ∃ N, ∀ n ≥ N, |s n - a| < ε

```

[11.1절](C11_Topology.html#filters)에서는,
Mathlib이 훨씬 더 일반적인 방식으로 수렴(convergence)을 다루는 장치를 가지고 있음을 보게 됩니다.
이는 정의역(domain)과 공역(codomain)의 구체적 특징을 추상화할 뿐 아니라,
서로 다른 종류의 수렴 자체도 추상화합니다.


# 4. 집합과 함수(Sets and Functions)

집합(set), 관계(relation), 함수(function)의 어휘는
수학의 모든 분야에서 구성을 수행할 때 사용하는
통일된 언어(uniform language)를 제공합니다.
함수와 관계는 집합으로 정의할 수 있기 때문에,
공리적 집합론(axiomatic set theory)은 수학의 기초(foundation)로 사용될 수 있습니다.

반면 Lean의 기초는 원시적 개념인 *타입(type)* 에 기반합니다.
그리고 타입 사이의 함수를 정의하는 방법을 포함합니다.
Lean의 모든 식(expression)에는 타입이 있습니다.
자연수(natural number), 실수(real number), 실수에서 실수로 가는 함수,
군(group), 벡터 공간(vector space) 등이 모두 타입을 가집니다.
일부 식은 아예 *타입 그 자체* 입니다.
즉 그것들의 타입은 `Type`입니다.
Lean과 Mathlib은 새로운 타입을 정의하는 방법과,
그 타입의 대상을 정의하는 방법을 제공합니다.

개념적으로는 타입을 단순히 어떤 객체들의 집합이라고 생각해도 됩니다.
모든 객체가 타입을 갖게 요구하는 데에는 몇 가지 장점이 있습니다.
예를 들어 `+` 같은 기호를 오버로드(overload)할 수 있고,
어떤 객체의 타입으로부터 Lean이 많은 정보를 추론(infer)할 수 있기 때문에
입력(input)이 덜 장황해지는 경우가 많습니다.
또 타입 시스템(type system)은
함수에 잘못된 개수의 인자를 적용했거나,
잘못된 타입의 인자를 적용했을 때
Lean이 오류(error)를 표시하도록 해 줍니다.

Lean의 라이브러리(library)는 실제로 기본적인 집합론적 개념(elementary set-theoretic notion)도 정의합니다.
다만 집합론과 달리,
Lean에서 집합은 항상 어떤 타입의 원소들로 이루어진 집합입니다.
예를 들어 자연수의 집합이거나,
실수에서 실수로 가는 함수들의 집합일 수 있습니다.
타입과 집합의 구별은 처음에는 익숙해지기 어렵지만,
이 장에서 핵심을 차근차근 살펴보겠습니다.

## 4.1. 집합(Sets)

`α`가 임의의 타입이라면,
타입 `Set α`는 `α`의 원소들로 이루어진 집합들의 타입입니다.
이 타입은 익숙한 집합론적 연산과 관계를 지원합니다.
예를 들어 `s ⊆ t`는 `s`가 `t`의 부분집합(subset)이라는 뜻이고,
`s ∩ t`는 `s`와 `t`의 교집합(intersection),
`s ∪ t`는 합집합(union)을 뜻합니다.
부분집합 관계는 `\ss` 또는 `\sub`로,
교집합은 `\i` 또는 `\cap`으로,
합집합은 `\un` 또는 `\cup`으로 입력할 수 있습니다.
라이브러리에는 타입 `α`의 모든 원소를 포함하는 집합 `univ`와,
공집합(empty set) `∅`도 정의되어 있으며,
이는 `\empty`로 입력할 수 있습니다.
`x : α`와 `s : Set α`가 주어졌을 때,
식 `x ∈ s`는 `x`가 `s`의 원소(member)라는 뜻입니다.
집합 소속(membership)을 언급하는 정리(theorem)의 이름에는
종종 `mem`이 들어갑니다.
식 `x ∉ s`는 `¬ x ∈ s`의 축약형입니다.
`∈`는 `\in` 또는 `\mem`으로,
`∉`는 `\notin`으로 입력할 수 있습니다.

집합에 관한 명제를 증명하는 한 가지 방법은
`rw` 또는 단순화기(simplifier)를 써서 정의(definition)를 전개(expand)하는 것입니다.
아래 두 번째 예제에서는 `simp only`를 사용하여,
단순화기가 자신이 가진 전체 항등식(identity) 데이터베이스를 쓰는 대신
우리가 준 목록만 사용하도록 합니다.
`rw`와 달리 `simp`는
전칭 한정자(universal quantifier)나 존재 한정자(existential quantifier) 안쪽에서도
단순화(simplification)를 수행할 수 있습니다.
증명을 한 단계씩 따라가 보면,
이 명령들이 어떤 효과를 내는지 확인할 수 있습니다.

```
variable {α : Type*}
variable (s t u : Set α)
open Set

example (h : s ⊆ t) : s ∩ u ⊆ t ∩ u := by
 rw [subset_def, inter_def, inter_def]
 rw [subset_def] at h
 simp only [mem_setOf]
 rintro x ⟨xs, xu⟩
 exact ⟨h _ xs, xu⟩

example (h : s ⊆ t) : s ∩ u ⊆ t ∩ u := by
 simp only [subset_def, mem_inter_iff] at *
 rintro x ⟨xs, xu⟩
 exact ⟨h _ xs, xu⟩

```

이 예제에서는 정리 이름을 더 짧게 쓰기 위해
`Set` 네임스페이스(namespace)를 열었습니다.
하지만 사실 `rw`와 `simp`를 전부 지워도 괜찮습니다.

```
example (h : s ⊆ t) : s ∩ u ⊆ t ∩ u := by
 intro x xsu
 exact ⟨h xsu.1, xsu.2⟩

```

여기서 일어나는 일은 *정의적 축약(definitional reduction)* 으로 알려져 있습니다.
`intro` 명령과 익명 생성자(anonymous constructor)를 이해하기 위해
Lean이 강제로 정의를 펼치게 되는 것입니다.
다음 예제도 같은 현상을 보여 줍니다.

```
example (h : s ⊆ t) : s ∩ u ⊆ t ∩ u :=
 fun x ⟨xs, xu⟩ ↦ ⟨h xs, xu⟩

```

합집합(union)을 다루려면 `Set.union_def`와 `Set.mem_union`을 쓸 수 있습니다.
`x ∈ s ∪ t`는 `x ∈ s ∨ x ∈ t`로 전개되므로,
`cases` 전술(tactic)을 사용해 정의적 축약을 강제할 수도 있습니다.

```
example : s ∩ (t ∪ u) ⊆ s ∩ t ∪ s ∩ u := by
 intro x hx
 have xs : x ∈ s := hx.1
 have xtu : x ∈ t ∪ u := hx.2
 rcases xtu with xt | xu
 · left
 show x ∈ s ∩ t
 exact ⟨xs, xt⟩
 · right
 show x ∈ s ∩ u
 exact ⟨xs, xu⟩

```

교집합이 합집합보다 더 강하게 결합(bind)하므로,
식 `(s ∩ t) ∪ (s ∩ u)`에서 괄호(parenthesis)는 필수는 아닙니다.
다만 의미를 더 분명하게 해 줍니다.
다음은 같은 사실의 더 짧은 증명입니다.

```
example : s ∩ (t ∪ u) ⊆ s ∩ t ∪ s ∩ u := by
 rintro x ⟨xs, xt | xu⟩
 · left; exact ⟨xs, xt⟩
 · right; exact ⟨xs, xu⟩

```

연습문제로, 반대 포함(other inclusion)을 증명해 보세요.

```
example : s ∩ t ∪ s ∩ u ⊆ s ∩ (t ∪ u) := by
 sorry

```

`rintro`를 사용할 때는,
때로는 논리합(disjunctive) 패턴 `h1 | h2`를 Lean이 올바르게 파싱(parse)하도록
괄호를 둘러야 할 수 있다는 점도 알아두면 좋습니다.

라이브러리는 차집합(set difference) `s \ t`도 정의합니다.
여기서 백슬래시(backslash)는 `\\`로 입력하는 특수 유니코드(unicode) 문자입니다.
식 `x ∈ s \ t`는 `x ∈ s ∧ x ∉ t`로 전개됩니다.
(`∉`는 `\notin`으로 입력할 수 있습니다.)
이를 `Set.diff_eq`와 `dsimp` 또는 `Set.mem_diff`로 수동 재작성(rewrite)할 수 있지만,
아래 두 증명은 그렇게 하지 않고도 같은 포함을 증명하는 방법을 보여 줍니다.

```
example : (s \ t) \ u ⊆ s \ (t ∪ u) := by
 intro x xstu
 have xs : x ∈ s := xstu.1.1
 have xnt : x ∉ t := xstu.1.2
 have xnu : x ∉ u := xstu.2
 constructor
 · exact xs
 intro xtu
 -- 즉 `x ∈ t ∨ x ∈ u`이다.
 rcases xtu with xt | xu
 · show False; exact xnt xt
 · show False; exact xnu xu

example : (s \ t) \ u ⊆ s \ (t ∪ u) := by
 rintro x ⟨⟨xs, xnt⟩, xnu⟩
 use xs
 rintro (xt | xu) <;> contradiction

```

연습문제로 역방향 포함(reverse inclusion)도 증명해 보세요.

```
example : s \ (t ∪ u) ⊆ (s \ t) \ u := by
 sorry

```

두 집합이 서로 같음을 증명하려면,
한쪽의 모든 원소가 다른 쪽의 원소이고 그 반대도 성립함을 보이면 충분합니다.
이 원리는 “외연성(extensionality)”이라고 하며,
당연하게도 `ext` 전술은 이를 처리하도록 설계되어 있습니다.

```
example : s ∩ t = t ∩ s := by
 ext x
 simp only [mem_inter_iff]
 constructor
 · rintro ⟨xs, xt⟩; exact ⟨xt, xs⟩
 · rintro ⟨xt, xs⟩; exact ⟨xs, xt⟩

```

다시 말해,
`mem_inter_iff`를 단순화하는 줄을 지워도 이 증명은 여전히 작동합니다.
사실 해독하기 어려운 증명항(proof term)을 좋아한다면,
다음 한 줄짜리 증명도 가능합니다.

```
example : s ∩ t = t ∩ s :=
 Set.ext fun x ↦ ⟨fun ⟨xs, xt⟩ ↦ ⟨xt, xs⟩, fun ⟨xt, xs⟩ ↦ ⟨xs, xt⟩⟩

```

단순화기(simplifier)를 사용하면 더 짧은 증명도 가능합니다.

```
example : s ∩ t = t ∩ s := by ext x; simp [and_comm]

```

`ext`의 대안으로는
정리 `Subset.antisymm`을 사용하는 방법이 있습니다.
이 정리는 집합 사이의 등식 `s = t`를 증명할 때
`s ⊆ t`와 `t ⊆ s`를 각각 보이면 되게 해 줍니다.

```
example : s ∩ t = t ∩ s := by
 apply Subset.antisymm
 · rintro x ⟨xs, xt⟩; exact ⟨xt, xs⟩
 · rintro x ⟨xt, xs⟩; exact ⟨xs, xt⟩

```

다음 증명항(proof term)을 완성해 보세요.

```
example : s ∩ t = t ∩ s :=
 Subset.antisymm sorry sorry

```

`sorry`를 밑줄(underscore)로 바꾸고,
그 위에 마우스를 올리면 Lean이 그 지점에서 무엇을 기대하는지 보여 준다는 것도 기억하세요.

다음 집합론적 항등식(set-theoretic identity)들도 재미있게 증명해 볼 수 있습니다.

```
example : s ∩ (s ∪ t) = s := by
 sorry

example : s ∪ s ∩ t = s := by
 sorry

example : s \ t ∪ t = s ∪ t := by
 sorry

example : s \ t ∪ t \ s = (s ∪ t) \ (s ∩ t) := by
 sorry

```

집합을 표현(represent)하는 방식의 내부를 들여다보면 다음과 같습니다.
타입 이론(type theory)에서 타입 `α` 위의 *성질(property)* 또는 *술어(predicate)* 는
그저 함수 `P : α → Prop`입니다.
이는 자연스럽습니다.
`a : α`가 주어졌을 때,
`P a`는 곧 “`a`가 `P`를 만족한다”는 명제(proposition)이기 때문입니다.
라이브러리에서 `Set α`는 `α → Prop`로 정의되며,
`x ∈ s`는 `s x`로 정의됩니다.
즉 집합은 사실상 객체(object)로 취급되는 성질입니다.

라이브러리는 조건 제시 표기(set-builder notation)도 정의합니다.
식 `{ y | P y }`는 `(fun y ↦ P y)`로 전개되므로,
`x ∈ { y | P y }`는 `P x`로 축약됩니다.
따라서 짝수(even)라는 성질을 짝수들의 집합으로 바꿀 수 있습니다.

```
def evens : Set ℕ :=
 { n | Even n }

def odds : Set ℕ :=
 { n | ¬Even n }

example : evens ∪ odds = univ := by
 rw [evens, odds]
 ext n
 simp [-Nat.not_even_iff_odd]
 apply Classical.em

```

이 증명을 한 단계씩 따라가면서,
무슨 일이 일어나는지 확인해 보세요.
여기서는 목표(goal)에 `¬ Even n`을 남겨 두고 싶기 때문에,
단순화기에게 보조정리 `Nat.not_even_iff`를 *쓰지 말라* 고 지시한 점에 주목하세요.
`rw [evens, odds]` 줄을 지워도 증명이 계속 작동하는지 확인해 보세요.

사실 조건 제시 표기는 다음 정의들에도 사용됩니다.

* `s ∩ t`는 `{x | x ∈ s ∧ x ∈ t}`,
* `s ∪ t`는 `{x | x ∈ s ∨ x ∈ t}`,
* `∅`는 `{x | False}`,
* `univ`는 `{x | True}`.

`∅`와 `univ`의 타입을 종종 명시적으로 써야 한다는 점에도 유의하세요.
Lean이 우리가 어떤 공집합과 전체집합을 뜻하는지 추론하는 데 어려움을 겪기 때문입니다.
다음 예제는 Lean이 필요할 때 마지막 두 정의를 어떻게 전개하는지 보여 줍니다.
두 번째 예제에서 `trivial`은 라이브러리에 있는 `True`의 표준적(canonical) 증명입니다.

```
example (x : ℕ) (h : x ∈ (∅ : Set ℕ)) : False :=
 h

example (x : ℕ) : x ∈ (univ : Set ℕ) :=
 trivial

```

연습문제로 다음 포함을 증명해 보세요.
`intro n`을 사용해 부분집합 정의를 펼치고,
단순화기(simplifier)를 사용해 집합론적 구성을 논리(logic)로 환원하는 것이 좋습니다.
또 `Nat.Prime.eq_two_or_odd`와 `Nat.odd_iff`를 쓰는 것도 권합니다.

```
example : { n | Nat.Prime n } ∩ { n | n > 2 } ⊆ { n | ¬Even n } := by
 sorry

```

주의할 점이 하나 있습니다.
라이브러리에는 `Prime` 술어(predicate)의 여러 버전이 있어서 다소 혼란스러울 수 있습니다.
가장 일반적인 것은 영원(zero element)을 가진 임의의 가환 모노이드(commutative monoid)에서 의미가 있습니다.
반면 `Nat.Prime`은 자연수에 특화되어 있습니다.
다행히 이 특정한 경우 두 개념이 일치한다는 정리가 있어서,
언제든 한쪽을 다른 쪽으로 바꿔 쓸 수 있습니다.

```
#print Prime

#print Nat.Prime

example (n : ℕ) : Prime n ↔ Nat.Prime n :=
 Nat.prime_iff.symm

example (n : ℕ) (h : Prime n) : Nat.Prime n := by
 rw [Nat.prime_iff]
 exact h

```

전술 `rwa`는 재작성(rewrite) 뒤에 `assumption` 전술을 수행합니다.

```
example (n : ℕ) (h : Prime n) : Nat.Prime n := by
 rwa [Nat.prime_iff]

```

Lean은 표기 `∀ x ∈ s, ...`, 즉 “집합 `s` 안의 모든 `x`에 대해 …”를
`∀ x, x ∈ s → ...`의 축약형으로 도입합니다.
또 `∃ x ∈ s, ...`, 즉 “집합 `s` 안의 어떤 `x`가 있어서 …”라는 표기도 제공합니다.
이들은 종종 *유계 한정자(bounded quantifier)* 라고 불립니다.
이 구문이 한정자의 의미를 집합 `s`로 제한하기 때문입니다.
그 결과,
라이브러리에서 이를 사용하는 정리 이름에는
종종 `ball` 또는 `bex`가 들어갑니다.
정리 `bex_def`는 `∃ x ∈ s, ...`가 `∃ x, x ∈ s ∧ ...`와 동치임을 말합니다.
하지만 `rintro`, `use`, 익명 생성자를 함께 쓰면
이 두 식은 거의 같은 방식으로 동작합니다.
그래서 보통은 `bex_def`를 명시적으로 써서 변환할 필요가 없습니다.
다음 예제를 보세요.

```
variable (s t : Set ℕ)

example (h₀ : ∀ x ∈ s, ¬Even x) (h₁ : ∀ x ∈ s, Prime x) : ∀ x ∈ s, ¬Even x ∧ Prime x := by
 intro x xs
 constructor
 · apply h₀ x xs
 apply h₁ x xs

example (h : ∃ x ∈ s, ¬Even x ∧ Prime x) : ∃ x ∈ s, Prime x := by
 rcases h with ⟨x, xs, _, prime_x⟩
 use x, xs

```

다음과 같은 약간의 변형도 증명해 보세요.

```
section
variable (ssubt : s ⊆ t)

example (h₀ : ∀ x ∈ t, ¬Even x) (h₁ : ∀ x ∈ t, Prime x) : ∀ x ∈ s, ¬Even x ∧ Prime x := by
 sorry

example (h : ∃ x ∈ s, ¬Even x ∧ Prime x) : ∃ x ∈ t, Prime x := by
 sorry

end

```

색인된 합집합(indexed union)과 색인된 교집합(indexed intersection)도
중요한 집합론적 구성입니다.
`α`의 원소들로 이루어진 집합들의 열(sequence)
\(A_0, A_1, A_2, \ldots\)를
함수 `A : ℕ → Set α`로 모델링할 수 있습니다.
이때 `⋃ i, A i`는 그 합집합을,
`⋂ i, A i`는 그 교집합을 뜻합니다.
여기서 자연수 `ℕ`가 특별한 것은 아니므로,
집합들을 색인(index)하는 타입 `I`로 대체할 수 있습니다.
다음 예제가 이를 보여 줍니다.

```
variable {α I : Type*}
variable (A B : I → Set α)
variable (s : Set α)

open Set

example : (s ∩ ⋃ i, A i) = ⋃ i, A i ∩ s := by
 ext x
 simp only [mem_inter_iff, mem_iUnion]
 constructor
 · rintro ⟨xs, ⟨i, xAi⟩⟩
 exact ⟨i, xAi, xs⟩
 rintro ⟨i, xAi, xs⟩
 exact ⟨xs, ⟨i, xAi⟩⟩

example : (⋂ i, A i ∩ B i) = (⋂ i, A i) ∩ ⋂ i, B i := by
 ext x
 simp only [mem_inter_iff, mem_iInter]
 constructor
 · intro h
 constructor
 · intro i
 exact (h i).1
 intro i
 exact (h i).2
 rintro ⟨h1, h2⟩ i
 constructor
 · exact h1 i
 exact h2 i

```

색인된 합집합이나 교집합은,
한정자(quantifier)와 마찬가지로 묶인 변수(bound variable)의 범위(scope)가 가능한 한 멀리 뻗기 때문에,
괄호가 자주 필요합니다.

다음 항등식도 증명해 보세요.
한 방향(direction)에서는 고전 논리(classical logic)가 필요합니다.
증명의 적절한 지점에서 `by_cases xs : x ∈ s`를 사용하는 것을 권합니다.

```
example : (s ∪ ⋂ i, A i) = ⋂ i, A i ∪ s := by
 sorry

```

Mathlib에는 유계 합집합(bounded union)과 유계 교집합(bounded intersection)도 있으며,
이는 유계 한정자와 유사합니다.
그 의미는 `mem_iUnion₂`와 `mem_iInter₂`로 풀어낼 수 있습니다.
아래 예제가 보여 주듯이,
Lean의 단순화기 역시 이런 대체를 수행합니다.

```
def primes : Set ℕ :=
 { x | Nat.Prime x }

example : (⋃ p ∈ primes, { x | p ^ 2 ∣ x }) = { x | ∃ p ∈ primes, p ^ 2 ∣ x } :=by
 ext
 rw [mem_iUnion₂]
 simp

example : (⋃ p ∈ primes, { x | p ^ 2 ∣ x }) = { x | ∃ p ∈ primes, p ^ 2 ∣ x } := by
 ext
 simp

example : (⋂ p ∈ primes, { x | ¬p ∣ x }) ⊆ { x | x = 1 } := by
 intro x
 contrapose!
 simp
 apply Nat.exists_prime_and_dvd

```

다음 예제도 비슷하니 풀어 보세요.
`eq_univ`를 입력하기 시작하면,
탭 자동완성(tab completion)이 `apply eq_univ_of_forall`로 시작하는 것이 좋다고 알려 줄 것입니다.
또 정리 `Nat.exists_infinite_primes`를 사용하는 것도 권합니다.

```
example : (⋃ p ∈ primes, { x | x ≤ p }) = univ := by
 sorry

```

집합들의 모음 `s : Set (Set α)`가 주어졌을 때,
그 합집합 `⋃₀ s`는 타입 `Set α`를 가지며,
`{x | ∃ t ∈ s, x ∈ t}`로 정의됩니다.
마찬가지로 그 교집합 `⋂₀ s`는
`{x | ∀ t ∈ s, x ∈ t}`로 정의됩니다.
이 연산들은 각각 `sUnion`과 `sInter`라고 불립니다.
다음 예제는 이들이 유계 합집합과 유계 교집합과 어떤 관계를 가지는지 보여 줍니다.

```
variable {α : Type*} (s : Set (Set α))

example : ⋃₀ s = ⋃ t ∈ s, t := by
 ext x
 rw [mem_iUnion₂]
 simp

example : ⋂₀ s = ⋂ t ∈ s, t := by
 ext x
 rw [mem_iInter₂]
 rfl

```

라이브러리에서 이 항등식들은 각각
`sUnion_eq_biUnion`, `sInter_eq_biInter`라고 불립니다.

## 4.2. 함수(Functions)

`f : α → β`가 함수이고 `p`가 타입 `β`의 원소들로 이루어진 집합이라면,
라이브러리는 `preimage f p`를 정의하며,
이는 `f ⁻¹' p`로 씁니다.
그 의미는 `{x | f x ∈ p}`입니다.
식 `x ∈ f ⁻¹' p`는 `f x ∈ p`로 축약됩니다.
이는 다음 예제처럼 매우 편리합니다.

```
variable {α β : Type*}
variable (f : α → β)
variable (s t : Set α)
variable (u v : Set β)

open Function
open Set

example : f ⁻¹' (u ∩ v) = f ⁻¹' u ∩ f ⁻¹' v := by
 ext
 rfl

```

`α`의 원소들로 이루어진 집합 `s`가 주어지면,
라이브러리는 `image f s`도 정의하며,
이는 `f '' s`로 씁니다.
의미는 `{y | ∃ x, x ∈ s ∧ f x = y}`입니다.
따라서 가정 `y ∈ f '' s`는
`x : α`와 가정 `xs : x ∈ s`, `xeq : f x = y`를 만족하는
삼중항(triple) `⟨x, xs, xeq⟩`로 분해됩니다.
`rintro` 전술의 `rfl` 태그(tag)
([3.2절](C03_Logic.html#the-existential-quantifier) 참고)는
바로 이런 상황을 위해 만들어졌습니다.

```
example : f '' (s ∪ t) = f '' s ∪ f '' t := by
 ext y; constructor
 · rintro ⟨x, xs | xt, rfl⟩
 · left
 use x, xs
 right
 use x, xt
 rintro (⟨x, xs, rfl⟩ | ⟨x, xt, rfl⟩)
 · use x, Or.inl xs
 use x, Or.inr xt

```

`use` 전술이 가능할 때 목표를 닫기 위해
`rfl`도 함께 적용한다는 점에도 주목하세요.

다음은 또 다른 예제입니다.

```
example : s ⊆ f ⁻¹' (f '' s) := by
 intro x xs
 show f x ∈ f '' s
 use x, xs

```

`use x, xs` 줄을
`apply mem_image_of_mem f xs`로 바꿔도 됩니다.
이 목적에 맞게 설계된 정리를 사용하는 것입니다.
하지만 상(image)이 존재 한정자(existential quantifier)로 정의된다는 사실을 알고 있으면,
여러 경우에 편리합니다.

다음 동치(equivalence)는 좋은 연습문제입니다.

```
example : f '' s ⊆ v ↔ s ⊆ f ⁻¹' v := by
 sorry

```

이는 `image f`와 `preimage f`가
`Set α`와 `Set β` 사이의 *갈루아 연결(Galois connection)* 의 한 예라는 것을 보여 줍니다.
여기서 각 집합 타입은 부분집합 관계로 부분순서(partial order)를 이룹니다.
라이브러리에서 이 동치는 `image_subset_iff`라는 이름을 갖습니다.
실전에서는 오른쪽 표현이 더 유용한 경우가 많습니다.
`y ∈ f ⁻¹' t`는 `f y ∈ t`로 곧바로 전개되지만,
`x ∈ f '' s`를 다루려면 존재 한정자를 분해해야 하기 때문입니다.

아래에는 즐길 만한 집합론적 항등식이 길게 나열되어 있습니다.
한 번에 전부 할 필요는 없습니다.
몇 개만 먼저 풀고,
나머지는 나중으로 미뤄 두어도 좋습니다.

```
example (h : Injective f) : f ⁻¹' (f '' s) ⊆ s := by
 sorry

example : f '' (f ⁻¹' u) ⊆ u := by
 sorry

example (h : Surjective f) : u ⊆ f '' (f ⁻¹' u) := by
 sorry

example (h : s ⊆ t) : f '' s ⊆ f '' t := by
 sorry

example (h : u ⊆ v) : f ⁻¹' u ⊆ f ⁻¹' v := by
 sorry

example : f ⁻¹' (u ∪ v) = f ⁻¹' u ∪ f ⁻¹' v := by
 sorry

example : f '' (s ∩ t) ⊆ f '' s ∩ f '' t := by
 sorry

example (h : Injective f) : f '' s ∩ f '' t ⊆ f '' (s ∩ t) := by
 sorry

example : f '' s \ f '' t ⊆ f '' (s \ t) := by
 sorry

example : f ⁻¹' u \ f ⁻¹' v ⊆ f ⁻¹' (u \ v) := by
 sorry

example : f '' s ∩ v = f '' (s ∩ f ⁻¹' v) := by
 sorry

example : f '' (s ∩ f ⁻¹' u) ⊆ f '' s ∩ u := by
 sorry

example : s ∩ f ⁻¹' u ⊆ f ⁻¹' (f '' s ∩ u) := by
 sorry

example : s ∪ f ⁻¹' u ⊆ f ⁻¹' (f '' s ∪ u) := by
 sorry

```

다음 연습문제 묶음도 시도해 보세요.
이들은 색인된 합집합과 교집합에 대해
상(image)과 원상(preimage)이 어떻게 행동하는지 특징짓습니다.
세 번째 연습문제에서는 색인 집합(index set)이 공집합이 아님을 보장하기 위해
인자(argument) `i : I`가 필요합니다.
어떤 문제든 증명할 때,
`ext`나 `intro`를 사용해 집합 사이의 등식이나 포함의 의미를 펼친 뒤,
`simp`를 호출해 원소 소속 조건을 풀어내는 방법을 권합니다.

```
variable {I : Type*} (A : I → Set α) (B : I → Set β)

example : (f '' ⋃ i, A i) = ⋃ i, f '' A i := by
 sorry

example : (f '' ⋂ i, A i) ⊆ ⋂ i, f '' A i := by
 sorry

example (i : I) (injf : Injective f) : (⋂ i, f '' A i) ⊆ f '' ⋂ i, A i := by
 sorry

example : (f ⁻¹' ⋃ i, B i) = ⋃ i, f ⁻¹' B i := by
 sorry

example : (f ⁻¹' ⋂ i, B i) = ⋂ i, f ⁻¹' B i := by
 sorry

```

라이브러리는 `f`가 `s` 위에서 단사(injective)라는 뜻의 술어
`InjOn f s`도 정의합니다.
정의는 다음과 같습니다.

```
example : InjOn f s ↔ ∀ x₁ ∈ s, ∀ x₂ ∈ s, f x₁ = f x₂ → x₁ = x₂ :=
 Iff.refl _

```

명제 `Injective f`는 증명 가능하게 `InjOn f univ`와 동치입니다.
비슷하게,
라이브러리는 `range f`를 `{x | ∃ y, f y = x}`로 정의하므로,
`range f`는 증명 가능하게 `f '' univ`와 같습니다.
이것은 Mathlib의 흔한 패턴입니다.
함수의 많은 성질이 전체 정의역(full domain)에 대해 정의되지만,
도메인 타입의 부분집합(subset)으로 제한한 상대화(relativized) 버전도 자주 제공됩니다.

다음은 `InjOn`과 `range`의 사용 예입니다.

```
open Set Real

example : InjOn log { x | x > 0 } := by
 intro x xpos y ypos
 intro e
 -- 즉 `log x = log y`이다.
 calc
 x = exp (log x) := by rw [exp_log xpos]
 _ = exp (log y) := by rw [e]
 _ = y := by rw [exp_log ypos]

example : range exp = { y | y > 0 } := by
 ext y; constructor
 · rintro ⟨x, rfl⟩
 apply exp_pos
 intro ypos
 use log y
 rw [exp_log ypos]

```

다음도 증명해 보세요.

```
example : InjOn sqrt { x | x ≥ 0 } := by
 sorry

example : InjOn (fun x ↦ x ^ 2) { x : ℝ | x ≥ 0 } := by
 sorry

example : sqrt '' { x | x ≥ 0 } = { y | y ≥ 0 } := by
 sorry

example : (range fun x ↦ x ^ 2) = { y : ℝ | y ≥ 0 } := by
 sorry

```

함수 `f : α → β`의 역함수(inverse function)를 정의하려면,
두 가지 새로운 재료가 필요합니다.
첫째,
Lean에서 임의의 타입이 공타입(empty type)일 수 있다는 점을 처리해야 합니다.
어떤 `y`에 대해 `f x = y`를 만족하는 `x`가 전혀 없을 때에도,
역함수 값으로 `α`의 기본값(default value)을 지정하고 싶습니다.
변수로 `[Inhabited α]`라는 표기를 추가하는 것은
`α`에 `default`라고 쓰는 선호 원소(preferred element)가 있다고 가정하는 것과 같습니다.
둘째,
`f x = y`를 만족하는 `x`가 둘 이상 있을 경우에는,
역함수가 그중 하나를 *선택(choice)* 해야 합니다.
이를 위해서는 *선택 공리(axiom of choice)* 를 사용해야 합니다.
Lean은 여기에 접근하는 여러 방법을 제공하며,
그중 편리한 한 가지가 아래에 나온 고전적(classical) `choose` 연산자(operator)입니다.

```
variable {α β : Type*} [Inhabited α]

#check (default : α)

variable (P : α → Prop) (h : ∃ x, P x)

#check Classical.choose h

example : P (Classical.choose h) :=
 Classical.choose_spec h

```

`h : ∃ x, P x`가 주어지면,
`Classical.choose h`의 값은 `P x`를 만족하는 어떤 `x`입니다.
정리 `Classical.choose_spec h`는
`Classical.choose h`가 실제로 이 명세(specification)를 만족한다고 말합니다.

이제 이를 바탕으로 역함수(inverse function)를 다음처럼 정의할 수 있습니다.

```
noncomputable section

open Classical

def inverse (f : α → β) : β → α := fun y : β ↦
 if h : ∃ x, f x = y then Classical.choose h else default

theorem inverse_spec {f : α → β} (y : β) (h : ∃ x, f x = y) : f (inverse f y) = y := by
 rw [inverse, dif_pos h]
 exact Classical.choose_spec h

```

`noncomputable section`과 `open Classical` 줄이 필요한 이유는,
우리가 본질적으로 고전 논리(classical logic)를 사용하고 있기 때문입니다.
입력 `y`에 대해 함수 `inverse f`는
그러한 `x`가 존재하면 `f x = y`를 만족하는 어떤 `x`를 돌려주고,
그렇지 않으면 `α`의 기본 원소(default element)를 돌려줍니다.
이것은 *종속 if(dependent if)* 구성의 한 예입니다.
양의 경우(positive case)에 반환값 `Classical.choose h`가
가정 `h`에 의존하기 때문입니다.
항등식 `dif_pos h`는 `h : e`가 주어졌을 때
`if h : e then a else b`를 `a`로 바꾸어 줍니다.
비슷하게 `dif_neg h`는 `h : ¬ e`가 주어졌을 때 `b`로 바꿉니다.
또 비종속 if(non-dependent if)에 대해서는
`if_pos`, `if_neg` 버전도 있으며,
이는 다음 절에서 사용됩니다.
정리 `inverse_spec`는 `inverse f`가 이 명세의 첫 부분을 만족한다는 것을 말합니다.

여기서 모든 것이 완전히 이해되지 않아도 괜찮습니다.
정리 `inverse_spec` 하나만으로도,
`inverse f`가 `f`가 단사일 때이자 그때에만 좌역(left inverse)이고,
`f`가 전사(surjective)일 때이자 그때에만 우역(right inverse)임을 보이기에 충분합니다.
VS Code에서 `LeftInverse`와 `RightInverse`를 더블클릭하거나 오른쪽 클릭하여 정의(definition)를 살펴보거나,
`#print LeftInverse`, `#print RightInverse`를 사용할 수도 있습니다.
그다음 두 정리를 증명해 보세요.
꽤 까다롭습니다.
세부 사항에 매달리기 전에 종이 위에서 먼저 증명해 보는 것이 도움이 됩니다.
각 정리는 짧은 몇 줄 정도로 증명할 수 있을 것입니다.
추가 도전을 원한다면,
각 증명을 한 줄짜리 증명항으로 압축해 보세요.

```
variable (f : α → β)

open Function

example : Injective f ↔ LeftInverse (inverse f) f :=
 sorry

example : Surjective f ↔ RightInverse (inverse f) f :=
 sorry

```

이 절의 마지막으로,
집합에서 멱집합(power set)으로 가는 전사 함수는 존재하지 않는다는
칸토어(Cantor)의 유명한 정리를 타입 이론(type-theoretic) 방식으로 진술합니다.
증명을 이해해 보고,
그다음 비어 있는 두 줄을 채워 보세요.

```
theorem Cantor : ∀ f : α → Set α, ¬Surjective f := by
 intro f surjf
 let S := { i | i ∉ f i }
 rcases surjf S with ⟨j, h⟩
 have h₁ : j ∉ f j := by
 intro h'
 have : j ∉ f j := by rwa [h] at h'
 contradiction
 have h₂ : j ∈ S
 sorry
 have h₃ : j ∉ S
 sorry
 contradiction

```

## 4.3. 슈뢰더-베른슈타인 정리(The Schröder-Bernstein Theorem)

이 장은 집합론(set theory)의 기본적이지만 결코 자명하지 않은 정리 하나로 마무리하겠습니다.
`α`와 `β`를 집합이라고 합시다.
(형식화(formalization)에서는 실제로 타입이 됩니다.)
`f : α → β`와 `g : β → α`가 둘 다 단사(injective)라고 가정합시다.
직관적으로 말하면 이는 `α`가 `β`보다 크지 않고,
반대로 `β`도 `α`보다 크지 않다는 뜻입니다.
`α`와 `β`가 유한(finite)하다면,
이로부터 두 집합의 기수(cardinality)가 같음을 알 수 있고,
이는 곧 둘 사이에 전단사(bijection)가 존재한다는 것과 동치입니다.
19세기에 칸토어(Cantor)는
이 결과가 `α`와 `β`가 무한(infinite)일 때에도 성립한다고 주장했습니다.
이 사실은 이후 데데킨트(Dedekind), 슈뢰더(Schröder), 베른슈타인(Bernstein)에 의해
각각 독립적으로 확립되었습니다.

이 형식화에서는 앞으로 몇 장에 걸쳐 더 자세히 설명할 몇 가지 새로운 방법을 도입합니다.
지금 여기서 너무 빨리 지나간다고 느껴져도 걱정할 필요는 없습니다.
우리가 보여 주고 싶은 것은,
여러분이 이미 실제 수학 정리(real mathematical result)의 형식적 증명(formal proof)에 기여할 수 있는 기술을 갖추고 있다는 점입니다.

증명의 아이디어를 이해하려면,
`α` 안에서 사상 `g`의 상(image)을 생각해 봅시다.
그 상 위에서는 `g`의 역함수(inverse)가 정의되고,
그것은 `β`와 전단사 대응을 이룹니다.

[![슈뢰더-베른슈타인 정리(the Schröder Bernstein theorem)](_images/schroeder_bernstein1.png)](_images/schroeder_bernstein1.png)
문제는,
이 전단사가 그림에서 음영 처리된 영역(shaded region)을 포함하지 않는다는 점입니다.
`g`가 전사가 아니면 이 영역은 공집합이 아닙니다.
반대로 `f`를 사용해 `α` 전체를 `β`로 보낼 수도 있지만,
그 경우에는 `f`가 전사가 아니면 `β`의 일부 원소를 놓치게 됩니다.

[![슈뢰더-베른슈타인 정리(the Schröder Bernstein theorem)](_images/schroeder_bernstein2.png)](_images/schroeder_bernstein2.png)
이제 `α`에서 자기 자신으로 가는 합성(composition) `g ∘ f`를 생각해 봅시다.
이 합성은 단사이므로,
`α`와 그 상(image) 사이의 전단사를 이루어
자기 내부에 축소된 `α`의 사본(copy)을 만듭니다.

[![슈뢰더-베른슈타인 정리(the Schröder Bernstein theorem)](_images/schroeder_bernstein3.png)](_images/schroeder_bernstein3.png)
이 합성은 안쪽 음영 띠(inner shaded ring)를 또 하나의 같은 종류의 집합으로 보냅니다.
이를 더 작은 동심원(concentric) 모양의 음영 띠로 생각할 수 있고,
이 과정을 계속할 수 있습니다.
그 결과 각 띠가 다음 띠와 전단사 대응을 이루는
동심 음영 띠의 열(sequence)을 얻게 됩니다.
각 띠를 다음 띠로 보내고,
`α`의 음영이 없는 부분(unshaded part)은 그대로 두면,
우리는 `α`와 `g`의 상(image) 사이의 전단사를 얻게 됩니다.
여기에 `g^{-1}`을 합성하면,
원하는 `α`와 `β` 사이의 전단사가 얻어집니다.

이 전단사를 더 간단히 기술할 수 있습니다.
음영 영역들의 합집합을 `A`라고 하고,
다음과 같이 `h : α → β`를 정의합니다.

\[\begin{split}h(x) = \begin{cases}
 f(x) & \text{if $x \in A$} \\
 g^{-1}(x) & \text{otherwise.}
\end{cases}\end{split}\]

즉 음영 처리된 부분에서는 `f`를 사용하고,
그 외의 모든 곳에서는 `g`의 역함수를 사용합니다.
이렇게 얻은 사상 `h`는 각 부분이 단사이고
두 부분의 상이 서로소(disjoint)이므로 단사입니다.
또 `h`가 전사라는 것을 보이려면,
`β`의 원소 `y`가 주어졌을 때 `g(y)`를 생각하면 됩니다.
만약 `g(y)`가 음영 영역 안에 있다면,
그것은 가장 바깥 띠(first ring)에는 있을 수 없으므로,
이전 띠(previous ring)에 있는 어떤 `x`에 대해 `g(y) = g(f(x))`여야 합니다.
`g`의 단사성에 의해 `h(x) = f(x) = y`가 됩니다.
반대로 `g(y)`가 음영 영역에 없다면,
`h`의 정의에 의해 `h(g(y)) = y`입니다.
어느 경우이든 `y`는 `h`의 상에 들어갑니다.

이 논증은 그럴듯하게 들리지만,
세부 사항은 섬세합니다.
증명을 형식화하면 결과에 대한 신뢰가 높아질 뿐 아니라,
그 내용을 더 깊이 이해하는 데도 도움이 됩니다.
증명은 고전 논리(classical logic)를 사용하므로,
Lean에게 우리의 정의들이 일반적으로 계산 가능(computable)하지 않을 것임을 알려 줍니다.

```
noncomputable section
open Classical
variable {α β : Type*} [Nonempty β]

```

주석 `[Nonempty β]`는 `β`가 공타입이 아님을 뜻합니다.
이는 우리가 `g^{-1}`을 구성하는 데 사용할 Mathlib 원시 도구(primitive)가
이 가정을 필요로 하기 때문입니다.
`β`가 공집합인 경우의 정리는 자명(trivial)하며,
그 경우까지 형식화를 일반화하는 것도 어렵지 않겠지만,
여기서는 굳이 하지 않겠습니다.
구체적으로 말하면,
Mathlib에 정의된 연산 `invFun`을 사용하려면 `[Nonempty β]`가 필요합니다.
`x : α`가 주어졌을 때,
`invFun g x`는 `β` 안에 `x`의 원상(preimage)이 있으면 그중 하나를 선택하고,
없으면 `β`의 임의 원소를 반환합니다.
함수 `invFun g`는 `g`가 단사일 때 항상 좌역(left inverse)이고,
`g`가 전사일 때 항상 우역(right inverse)입니다.

```
#check (invFun g : α → β)
#check (leftInverse_invFun : Injective g → LeftInverse (invFun g) g)
#check (leftInverse_invFun : Injective g → ∀ y, invFun g (g y) = y)
#check (invFun_eq : (∃ y, g y = x) → g (invFun g x) = x)

```

이제 음영 영역들의 합집합에 해당하는 집합을 다음과 같이 정의합니다.

```
variable (f : α → β) (g : β → α)

def sbAux : ℕ → Set α
 | 0 => univ \ g '' univ
 | n + 1 => g '' (f '' sbAux n)

def sbSet :=
 ⋃ n, sbAux f g n

```

정의 `sbAux`는 *재귀적 정의(recursive definition)* 의 한 예로,
다음 장에서 설명합니다.
이 정의는 다음과 같은 집합 열(sequence of sets)을 정의합니다.

\[\begin{split}S_0 &= \alpha ∖ g(\beta) \\
S_{n+1} &= g(f(S_n)).\end{split}\]

정의 `sbSet`은 우리의 증명 개요에서
집합 \(A = \bigcup_{n \in \mathbb{N}} S_n\)에 해당합니다.
위에서 설명한 함수 `h`는 이제 다음과 같이 정의됩니다.

```
def sbFun (x : α) : β :=
 if x ∈ sbSet f g then f x else invFun g x

```

우리는 `g^{-1}`의 이 정의가
`A`의 여집합(complement), 즉 `α`의 음영이 없는 부분에서
우역(right inverse)이라는 사실이 필요합니다.
이유는 가장 바깥 띠 `S_0`가 정확히 `α \setminus g(β)`이기 때문입니다.
따라서 `A`의 여집합은 `g(β)` 안에 포함됩니다.
결과적으로 `A`의 여집합에 있는 모든 `x`에 대해,
`g(y) = x`인 `y`가 존재합니다.
(`g`의 단사성 때문에 그 `y`는 유일하지만,
다음 정리는 단지 `invFun g x`가 그런 `y` 하나를 돌려준다는 것만 말합니다.)

아래 증명을 한 단계씩 따라가면서 무엇이 일어나는지 이해해 보고,
남은 부분을 채워 보세요.
마지막에는 `invFun_eq`를 써야 합니다.
여기서 `sbAux`로 재작성하면 `sbAux f g 0`이
대응하는 정의 방정식(defining equation)의 오른쪽으로 치환된다는 점에도 주목하세요.

```
theorem sb_right_inv {x : α} (hx : x ∉ sbSet f g) : g (invFun g x) = x := by
 have : x ∈ g '' univ := by
 contrapose! hx
 rw [sbSet, mem_iUnion]
 use 0
 rw [sbAux, mem_diff]
 sorry
 have : ∃ y, g y = x := by
 sorry
 sorry

```

이제 `h`가 단사임을 증명하겠습니다.
비형식적으로는 논증이 다음과 같습니다.
먼저 `h(x₁) = h(x₂)`라고 가정합니다.
`x₁`이 `A` 안에 있다면 `h(x₁) = f(x₁)`입니다.
그리고 다음과 같이 `x₂`도 `A` 안에 있음을 보일 수 있습니다.
만약 그렇지 않다면 `h(x₂) = g^{-1}(x₂)`입니다.
`f(x₁) = h(x₁) = h(x₂)`로부터 `g(f(x₁)) = x₂`를 얻습니다.
`x₁`이 `A` 안에 있으므로 `A`의 정의에 따라 `x₂`도 `A` 안에 있어야 하며,
이는 모순입니다.
따라서 `x₁`이 `A` 안에 있으면 `x₂`도 `A` 안에 있습니다.
그러면 `f(x₁) = h(x₁) = h(x₂) = f(x₂)`이고,
`f`의 단사성에 의해 `x₁ = x₂`입니다.
대칭적인 논증으로,
`x₂`가 `A` 안에 있으면 `x₁`도 `A` 안에 있으며,
다시 `x₁ = x₂`를 얻습니다.

남는 유일한 경우는 `x₁`, `x₂`가 모두 `A`에 속하지 않는 경우입니다.
이때는
`g^{-1}(x₁) = h(x₁) = h(x₂) = g^{-1}(x₂)`입니다.
양변에 `g`를 적용하면 `x₁ = x₂`가 됩니다.

다시 한 번,
아래 증명을 한 단계씩 따라가면서 이 논증이 Lean에서 어떻게 구현되는지 살펴보길 권합니다.
`sb_right_inv`를 사용해 증명을 마무리해 보세요.

```
theorem sb_injective (hf : Injective f) : Injective (sbFun f g) := by
 set A := sbSet f g with A_def
 set h := sbFun f g with h_def
 intro x₁ x₂
 intro (hxeq : h x₁ = h x₂)
 show x₁ = x₂
 simp only [h_def, sbFun, ← A_def] at hxeq
 by_cases xA : x₁ ∈ A ∨ x₂ ∈ A
 · wlog x₁A : x₁ ∈ A generalizing x₁ x₂ hxeq xA
 · symm
 apply this hxeq.symm xA.symm (xA.resolve_left x₁A)
 have x₂A : x₂ ∈ A := by
 apply _root_.not_imp_self.mp
 intro (x₂nA : x₂ ∉ A)
 rw [if_pos x₁A, if_neg x₂nA] at hxeq
 rw [A_def, sbSet, mem_iUnion] at x₁A
 have x₂eq : x₂ = g (f x₁) := by
 sorry
 rcases x₁A with ⟨n, hn⟩
 rw [A_def, sbSet, mem_iUnion]
 use n + 1
 simp [sbAux]
 exact ⟨x₁, hn, x₂eq.symm⟩
 sorry
 push_neg at xA
 sorry

```

이 증명은 몇 가지 새로운 전술(tactic)을 도입합니다.
먼저 `set` 전술에 주목하세요.
이는 `sbSet f g`와 `sbFun f g`에 대해 각각 약어(abbreviation) `A`, `h`를 도입합니다.
그리고 대응하는 정의 방정식에 `A_def`, `h_def`라는 이름을 붙입니다.
이 약어들은 정의적(definitional)이므로,
Lean은 필요할 때 자동으로 펼치기도 합니다.
하지만 항상 그런 것은 아닙니다.
예를 들어 `rw`를 사용할 때는 보통 `A_def`, `h_def`를 명시해야 합니다.
따라서 이런 정의는 절충(tradeoff)을 가져옵니다.
식을 더 짧고 읽기 쉽게 만들지만,
때로는 우리가 더 많은 수고를 해야 합니다.

좀 더 흥미로운 전술은 `wlog`입니다.
이는 위의 비형식적 증명에서 쓰인 대칭성 논증(symmetry argument)을 캡슐화(encapsulate)합니다.
지금 여기서 자세히 다루지는 않겠지만,
우리가 원하는 것을 정확히 해 준다는 점에 주목하세요.
전술 위에 마우스를 올리면 문서(documentation)를 볼 수 있습니다.

전사성(surjectivity)에 대한 논증은 더 쉽습니다.
`β`의 원소 `y`가 주어지면,
`g(y)`가 `A`에 속하는지에 따라 두 경우로 나눕니다.
만약 속한다면,
그것은 가장 바깥 띠 `S_0`에는 속할 수 없습니다.
정의상 `S_0`는 `g`의 상과 서로소이기 때문입니다.
따라서 `g(y)`는 어떤 `n`에 대해 `S_{n+1}`의 원소입니다.
이는 `S_n` 안의 어떤 `x`에 대해
`g(y) = g(f(x))` 꼴이라는 뜻입니다.
`g`의 단사성에 의해 `f(x) = y`를 얻습니다.
반대로 `g(y)`가 `A`의 여집합에 있다면,
즉시 `h(g(y)) = y`가 되므로 끝입니다.

다시 한 번,
증명을 따라가며 남은 부분을 채워 보세요.
전술 `rcases n with _ | n`은
`g y ∈ sbAux f g 0`인 경우와
`g y ∈ sbAux f g (n + 1)`인 경우로 분할합니다.
두 경우 모두에서 `simp [sbAux]`를 호출하면
`sbAux`의 대응하는 정의 방정식이 적용됩니다.

```
theorem sb_surjective (hg : Injective g) : Surjective (sbFun f g) := by
 set A := sbSet f g with A_def
 set h := sbFun f g with h_def
 intro y
 by_cases gyA : g y ∈ A
 · rw [A_def, sbSet, mem_iUnion] at gyA
 rcases gyA with ⟨n, hn⟩
 rcases n with _ | n
 · simp [sbAux] at hn
 simp [sbAux] at hn
 rcases hn with ⟨x, xmem, hx⟩
 use x
 have : x ∈ A := by
 rw [A_def, sbSet, mem_iUnion]
 exact ⟨n, xmem⟩
 rw [h_def, sbFun, if_pos this]
 apply hg hx

 sorry

```

이제 모든 조각을 합칠 수 있습니다.
최종 진술은 짧고 깔끔하며,
증명은 `Bijective h`가 `Injective h ∧ Surjective h`로 전개된다는 사실을 사용합니다.

```
theorem schroeder_bernstein {f : α → β} {g : β → α} (hf : Injective f) (hg : Injective g) :
 ∃ h : α → β, Bijective h := by
 use sbFun f g
 constructor
 · apply sb_injective hf
 apply sb_surjective hg

```


# 5. 초등 정수론(Elementary Number Theory)

이 장에서는 정수론(number theory)의 몇 가지 초등적인 결과를
어떻게 형식화(formalization)하는지 보여 줍니다.
수학적 내용이 더 실질적(substantive)으로 바뀌면서,
증명도 더 길어지고 더 복잡해지며,
지금까지 익힌 기술들을 바탕으로 전개됩니다.

## 5.1. 무리수인 제곱근(Irrational Roots)

고대 그리스인들도 알고 있던 사실,
즉 `√2`가 무리수(irrational number)라는 명제부터 시작합시다.
만약 그렇지 않다고 가정하면,
\(\sqrt{2} = a / b\)를 기약분수(lowest terms)로 쓸 수 있습니다.
양변을 제곱하면 \(a^2 = 2 b^2\)가 되고,
따라서 `a`는 짝수(even)임을 알 수 있습니다.
`a = 2c`라고 쓰면 \(4c^2 = 2b^2\)이므로
결국 \(b^2 = 2c^2\)를 얻습니다.
이로부터 `b`도 짝수임을 알 수 있는데,
이는 `a / b`가 이미 기약분수라고 가정한 것과 모순입니다.

`a / b`가 기약분수라는 것은
`a`와 `b`가 공통 인수(common factor)를 갖지 않는다는 뜻이며,
다시 말해 둘이 *서로소(coprime)* 라는 뜻입니다.
Mathlib은 술어(predicate) `Nat.Coprime m n`를 `Nat.gcd m n = 1`로 정의합니다.
Lean의 익명 투영 표기(anonymous projection notation)를 사용하면,
`s`, `t`가 `Nat` 타입의 식이라 할 때
`Nat.Coprime s t` 대신 `s.Coprime t`라고 쓸 수 있고,
`Nat.gcd`도 마찬가지입니다.
평소처럼 Lean은 필요할 때 `Nat.Coprime`의 정의를 자동으로 펼치지만,
`Nat.Coprime` 식별자를 사용해 재작성하거나 단순화해서
수동으로 전개할 수도 있습니다.
`norm_num` 전술은 구체적인 값을 계산하는 데에도 충분히 똑똑합니다.

```
#print Nat.Coprime

example (m n : Nat) (h : m.Coprime n) : m.gcd n = 1 :=
 h

example (m n : Nat) (h : m.Coprime n) : m.gcd n = 1 := by
 rw [Nat.Coprime] at h
 exact h

example : Nat.Coprime 12 7 := by norm_num

example : Nat.gcd 12 8 = 4 := by norm_num

```

우리는 이미 [2.4절](C02_Basics.html#more-on-order-and-divisibility)에서
`gcd` 함수를 본 적이 있습니다.
정수(integer)에 대한 `gcd` 버전도 있으며,
서로 다른 수 체계(number system) 사이의 관계는 뒤에서 다시 논의하겠습니다.
더 나아가 일반적인 `gcd` 함수와,
보다 넓은 대수 구조(algebraic structure)에서 의미를 갖는
일반적인 `Prime`, `Coprime` 개념도 있습니다.
Lean이 이런 일반성(generality)을 어떻게 관리하는지는
다음 장에서 이해하게 될 것입니다.
그 전까지는 이 절에서 자연수(natural number)에만 집중하겠습니다.

또 소수(prime number)의 개념인 `Nat.Prime`도 필요합니다.
정리 `Nat.prime_def_lt`는 익숙한 특징짓기 하나를 제공하고,
`Nat.Prime.eq_one_or_self_of_dvd`는 또 다른 특징짓기를 제공합니다.

```
#check Nat.prime_def_lt

example (p : ℕ) (prime_p : Nat.Prime p) : 2 ≤ p ∧ ∀ m : ℕ, m < p → m ∣ p → m = 1 := by
 rwa [Nat.prime_def_lt] at prime_p

#check Nat.Prime.eq_one_or_self_of_dvd

example (p : ℕ) (prime_p : Nat.Prime p) : ∀ m : ℕ, m ∣ p → m = 1 ∨ m = p :=
 prime_p.eq_one_or_self_of_dvd

example : Nat.Prime 17 := by norm_num

-- 자주 사용된다.
example : Nat.Prime 2 :=
 Nat.prime_two

example : Nat.Prime 3 :=
 Nat.prime_three

```

자연수에서 소수는
비자명한 인수(nontrivial factor)들의 곱으로 쓸 수 없다는 성질을 가집니다.
보다 넓은 수학적 맥락에서는,
이 성질을 가진 환(ring)의 원소를 *기약(irreducible)* 이라고 부릅니다.
한편 어떤 원소가 곱을 나누면 그 인수 중 하나를 나눈다는 성질을 가지면
그 원소를 *소(prime)* 라고 합니다.
자연수에서는 이 두 개념이 일치한다는 것이 중요한 사실이며,
그 결과 정리 `Nat.Prime.dvd_mul`이 성립합니다.

이 사실을 이용하면 위 논증의 핵심 성질,
즉 어떤 수의 제곱이 짝수이면 그 수 자체도 짝수라는 명제를 얻을 수 있습니다.
Mathlib은 술어 `Even`을 `Algebra.Group.Even`에서 정의하지만,
곧 분명해질 이유 때문에 여기서는 단순히 `2 ∣ m`으로
`m`이 짝수임을 표현하겠습니다.

```
#check Nat.Prime.dvd_mul
#check Nat.Prime.dvd_mul Nat.prime_two
#check Nat.prime_two.dvd_mul

theorem even_of_even_sqr {m : ℕ} (h : 2 ∣ m ^ 2) : 2 ∣ m := by
 rw [pow_two, Nat.prime_two.dvd_mul] at h
 cases h <;> assumption

example {m : ℕ} (h : 2 ∣ m ^ 2) : 2 ∣ m :=
 Nat.Prime.dvd_of_dvd_pow Nat.prime_two h

```

앞으로 진행하면서 필요한 사실을 찾아내는 능숙함이 점점 중요해집니다.
정리 이름의 접두사(prefix)를 어느 정도 추측할 수 있고,
관련 라이브러리를 import 해 두었다면,
탭 완성(tab completion)
(때로는 `ctrl-tab`)을 사용해 원하는 것을 찾을 수 있다는 점을 기억하세요.
또 어떤 식별자(identifier)에서든 `ctrl-click`을 사용하면
그것이 정의된 파일로 이동할 수 있으므로,
주변의 정의와 정리를 둘러볼 수 있습니다.
Lean 공동체 웹페이지의 검색 엔진이나,
정말 필요하면 Zulip도 활용할 수 있습니다.

```
example (a b c : Nat) (h : a * b = a * c) (h' : a ≠ 0) : b = c :=
 -- `apply?`는 다음을 제안한다:
 (mul_right_inj' h').mp h

```

`√2`의 무리성(irrationality)에 대한 증명의 핵심은
다음 정리에 들어 있습니다.
`even_of_even_sqr`와 `Nat.dvd_gcd`를 사용해
증명 스케치를 완성해 보세요.

```
example {m n : ℕ} (coprime_mn : m.Coprime n) : m ^ 2 ≠ 2 * n ^ 2 := by
 intro sqr_eq
 have : 2 ∣ m := by
 sorry
 obtain ⟨k, meq⟩ := dvd_iff_exists_eq_mul_left.mp this
 have : 2 * (2 * k ^ 2) = 2 * n ^ 2 := by
 rw [← sqr_eq, meq]
 ring
 have : 2 * k ^ 2 = n ^ 2 :=
 sorry
 have : 2 ∣ n := by
 sorry
 have : 2 ∣ m.gcd n := by
 sorry
 have : 2 ∣ 1 := by
 sorry
 norm_num at this

```

사실 아주 조금만 바꾸면 `2`를 임의의 소수(prime)로 대체할 수 있습니다.
다음 예제에서 직접 시도해 보세요.
증명 마지막에는 `p ∣ 1`로부터 모순(contradiction)을 도출해야 합니다.
이를 위해
모든 소수는 `2` 이상이라는 `Nat.Prime.two_le`와
`Nat.le_of_dvd`를 사용할 수 있습니다.

```
example {m n p : ℕ} (coprime_mn : m.Coprime n) (prime_p : p.Prime) : m ^ 2 ≠ p * n ^ 2 := by
 sorry

```

이제 다른 접근을 생각해 봅시다.
`p`가 소수이면 `m^2 ≠ p n^2`라는 빠른 증명은 다음과 같습니다.
`m^2 = p n^2`라고 가정하고 `m`과 `n`의 소인수분해(prime factorization)를 보면,
방정식의 왼쪽에서는 `p`가 짝수 번 나타나고,
오른쪽에서는 홀수 번 나타나므로 모순입니다.
이 논증은 `n`, 따라서 `m`이 `0`이 아니어야 한다는 점에 유의하세요.
아래 형식화는 이 가정이 충분하다는 것을 보여 줍니다.

소인수분해의 유일성 정리(unique factorization theorem)는
`0`이 아닌 모든 자연수가 소수들의 곱으로 유일하게 표현된다고 말합니다.
Mathlib에는 이 정리의 형식 버전이 있으며,
이는 수의 소인수들을 오름차순(nondecreasing order)으로 반환하는 함수
`Nat.primeFactorsList`를 통해 표현됩니다.
라이브러리는 `Nat.primeFactorsList n`의 모든 원소가 소수이고,
`n > 0`이면 `n`이 그 인수들의 곱과 같으며,
다른 소수 리스트의 곱이 `n`이라면
그 리스트가 `Nat.primeFactorsList n`의 순열(permutation)이라는 사실을 증명해 둡니다.

```
#check Nat.primeFactorsList
#check Nat.prime_of_mem_primeFactorsList
#check Nat.prod_primeFactorsList
#check Nat.primeFactorsList_unique

```

아직 리스트 소속(list membership), 곱(product), 순열(permutation)을 다루지 않았더라도,
이 정리들과 그 주변 정리들을 둘러볼 수 있습니다.
하지만 현재 목표에는 그런 내용이 필요하지 않습니다.
대신 Mathlib에는 같은 데이터를 함수 형태로 나타내는
`Nat.factorization`이 있습니다.
구체적으로 `Nat.factorization n p`, 또는 `n.factorization p`는,
`n`의 소인수분해에서 `p`의 중복도(multiplicity)를 반환합니다.
우리는 다음 세 사실을 사용하겠습니다.

```
theorem factorization_mul' {m n : ℕ} (mnez : m ≠ 0) (nnez : n ≠ 0) (p : ℕ) :
 (m * n).factorization p = m.factorization p + n.factorization p := by
 rw [Nat.factorization_mul mnez nnez]
 rfl

theorem factorization_pow' (n k p : ℕ) :
 (n ^ k).factorization p = k * n.factorization p := by
 rw [Nat.factorization_pow]
 rfl

theorem Nat.Prime.factorization' {p : ℕ} (prime_p : p.Prime) :
 p.factorization p = 1 := by
 rw [prime_p.factorization]
 simp

```

사실 Lean에서 `n.factorization`은 유한 지지(finite support)를 가진 함수로 정의되므로,
위 증명을 따라가다 보면 다소 낯선 표기법을 보게 됩니다.
지금은 신경 쓰지 않아도 됩니다.
여기서는 위 세 정리를 블랙박스(black box)처럼 사용하면 충분합니다.

다음 예제는 단순화기(simplifier)가
`n^2 ≠ 0`을 `n ≠ 0`으로 대체할 만큼 영리하다는 것을 보여 줍니다.
전술 `simpa`는 `simp`를 호출한 뒤 `assumption`을 수행할 뿐입니다.

위 항등식들을 사용해 증명의 빈칸을 채워 보세요.

```
example {m n p : ℕ} (nnz : n ≠ 0) (prime_p : p.Prime) : m ^ 2 ≠ p * n ^ 2 := by
 intro sqr_eq
 have nsqr_nez : n ^ 2 ≠ 0 := by simpa
 have eq1 : Nat.factorization (m ^ 2) p = 2 * m.factorization p := by
 sorry
 have eq2 : (p * n ^ 2).factorization p = 2 * n.factorization p + 1 := by
 sorry
 have : 2 * m.factorization p % 2 = (2 * n.factorization p + 1) % 2 := by
 rw [← eq1, sqr_eq, eq2]
 rw [add_comm, Nat.add_mul_mod_self_left, Nat.mul_mod_right] at this
 norm_num at this

```

이 증명의 좋은 점은 자연스럽게 일반화된다는 것입니다.
`2`는 특별하지 않습니다.
약간만 바꾸면,
`m^k = r * n^k`라고 썼을 때 임의의 소수 `p`에 대해
`r` 안에서의 `p`의 중복도가 반드시 `k`의 배수(multiple)여야 함을 보일 수 있습니다.

`r * n^k`에 `Nat.count_factors_mul_of_pos`를 사용하려면,
`r`이 양수(positive)라는 사실이 필요합니다.
하지만 `r = 0`이면 아래 정리는 자명하고,
단순화기만으로 쉽게 증명됩니다.
그래서 증명은 경우 분석(cases)으로 진행됩니다.
`rcases r with _ | r` 줄은 목표를 두 경우로 나눕니다.
하나는 `r`을 `0`으로 바꾼 경우이고,
다른 하나는 `r`을 `r + 1`로 바꾼 경우입니다.
두 번째 경우에서는 `r.succ_ne_zero`를 사용할 수 있는데,
이는 `r + 1 ≠ 0`임을 말합니다.
(`succ`는 successor를 뜻합니다.)

또 `have : npow_nz`로 시작하는 줄이
`n^k ≠ 0`의 짧은 증명항(proof term) 증명을 제공한다는 점도 주목하세요.
이 작동 방식을 이해하려면,
이를 전술 스타일의 증명으로 바꿔 본 뒤,
전술이 어떻게 증명항을 기술하는지 생각해 보면 좋습니다.

다음 증명의 빈칸도 채워 보세요.
마지막에는 `Nat.dvd_sub'`와 `Nat.dvd_mul_right`를 사용해 마무리할 수 있습니다.

이 예제는 `p`가 소수라고 가정하지 않지만,
`p`가 소수가 아니면 정의상 `r.factorization p = 0`이므로 결론이 자명합니다.
그럼에도 이 증명은 모든 경우에 대해 그대로 작동합니다.

```
example {m n k r : ℕ} (nnz : n ≠ 0) (pow_eq : m ^ k = r * n ^ k) {p : ℕ} :
 k ∣ r.factorization p := by
 rcases r with _ | r
 · simp
 have npow_nz : n ^ k ≠ 0 := fun npowz ↦ nnz (pow_eq_zero npowz)
 have eq1 : (m ^ k).factorization p = k * m.factorization p := by
 sorry
 have eq2 : ((r + 1) * n ^ k).factorization p =
 k * n.factorization p + (r + 1).factorization p := by
 sorry
 have : r.succ.factorization p = k * m.factorization p - k * n.factorization p := by
 rw [← eq1, pow_eq, eq2, add_comm, Nat.add_sub_cancel]
 rw [this]
 sorry

```

이 결과들을 더 개선하고 싶은 방향은 여러 가지가 있습니다.
우선 `√2`가 무리수라는 증명은
실수(real number)나 복소수(complex number)의 원소로 이해되는
`√2` 자체에 대해 무엇인가를 말해야 합니다.
또 그것이 무리수라고 말하려면,
어떤 유리수(rational number)도 그것과 같지 않다는 내용을 담아야 합니다.
더 나아가 이 절의 정리들을 정수(integer)로 확장하는 것도 자연스럽습니다.
`√2`를 두 정수의 몫으로 쓸 수 있다면
두 자연수의 몫으로도 쓸 수 있다는 것은 수학적으로 자명해 보이지만,
이를 형식적으로 증명하려면 꽤 노력이 필요합니다.

Mathlib에서는 자연수, 정수, 유리수, 실수, 복소수가
각기 별도의 데이터 타입(data type)으로 표현됩니다.
때로는 서로 다른 영역(domain)을 분리해서 다루는 것이 도움이 됩니다.
자연수에 대한 귀납(induction)은 쉽고,
실수가 섞이지 않는 상황에서는 정수의 나눗셈 가능성(divisibility)을 다루는 것이 훨씬 쉽기 때문입니다.
하지만 서로 다른 영역 사이를 중재(mediate)해야 한다는 점은 골칫거리이며,
결국 마주해야 하는 문제입니다.
이 장의 뒤에서 다시 돌아오겠습니다.

또 마지막 정리의 결론을 강화하여,
`r`이 실제로 어떤 `k`제곱수(k-th power)라고 말할 수도 있어야 할 것입니다.
`r`의 `k`제곱근은,
`r`을 나누는 각 소수(prime)를
그 중복도를 `k`로 나눈 만큼만 거듭제곱하여 곱한 것이기 때문입니다.
이를 다루려면 유한 집합 위의 곱(product)과 합(sum)을 더 잘 다루는 수단이 필요하며,
이 역시 나중에 다시 다룰 주제입니다.

사실 이 절의 결과들은 모두 Mathlib의 `Data.Real.Irrational`에서
훨씬 더 일반적으로 확립되어 있습니다.
`multiplicity` 개념은 임의의 가환 모노이드(commutative monoid)에 대해 정의되어 있고,
그 값은 자연수에 무한대를 추가한 확장 자연수 `enat`에 속합니다.
다음 장에서는 Lean이 이런 종류의 일반성(generality)을 어떻게 지원하는지 이해할 수 있는 도구를 갖추기 시작할 것입니다.

## 5.2. 귀납과 재귀(Induction and Recursion)

자연수 집합 \(\mathbb{N} = \{ 0, 1, 2, \ldots \}\)은
그 자체로도 근본적으로 중요할 뿐 아니라,
새로운 수학적 객체(mathematical object)를 구성하는 데에도 중심적 역할을 합니다.
Lean의 기초는 *귀납적 타입(inductive type)* 을 선언할 수 있게 해 주는데,
이는 주어진 *생성자(constructor)* 목록으로부터 귀납적으로 생성되는 타입입니다.
Lean에서 자연수는 다음과 같이 선언됩니다.

```
inductive Nat where
 | zero : Nat
 | succ (n : Nat) : Nat

```

라이브러리에서 `#check Nat`를 쓰고
식별자 `Nat`에 `ctrl-click`을 하면 이것을 확인할 수 있습니다.
이 명령은 `Nat`가 두 생성자 `zero : Nat`와 `succ : Nat → Nat`로부터
자유롭게(freely) 그리고 귀납적으로(inductively) 생성되는 데이터 타입(datatype)임을 말합니다.
물론 라이브러리는 `Nat`, `zero`에 대해
각각 `ℕ`, `0` 표기법을 도입합니다.
(숫자 표기는 이진 표현(binary representation)으로 번역되지만,
지금은 그 세부 사항을 신경 쓸 필요가 없습니다.)

실제로 수학하는 사람의 관점에서 “자유롭게(freely)”란,
타입 `Nat`에 원소 `zero`가 있고,
단사적인 후속 함수(successor function) `succ`가 있으며,
그 상(image)에 `zero`가 포함되지 않는다는 뜻입니다.

```
example (n : Nat) : n.succ ≠ Nat.zero :=
 Nat.succ_ne_zero n

example (m n : Nat) (h : m.succ = n.succ) : m = n :=
 Nat.succ.inj h

```

또 수학자의 관점에서 “귀납적으로(inductively)”란,
자연수에 대해 귀납법(induction)으로 증명하는 원리와
재귀(recursion)로 정의하는 원리가 함께 주어진다는 뜻입니다.
이 절에서는 그것들을 어떻게 사용하는지 보여 줍니다.

다음은 팩토리얼(factorial) 함수의 재귀적 정의(recursive definition) 예입니다.

```
def fac : ℕ → ℕ
 | 0 => 1
 | n + 1 => (n + 1) * fac n

```

이 구문은 익숙해지는 데 약간 시간이 걸립니다.
첫 줄에 `:=`가 없다는 점에 주목하세요.
그다음 두 줄이 각각 재귀 정의의 기저(base) 경우와 귀납 단계(inductive step)를 제공합니다.
이 방정식들은 정의적으로(definitional) 성립하지만,
`fac`라는 이름을 `simp`나 `rw`에 넘겨 수동으로 사용할 수도 있습니다.

```
example : fac 0 = 1 :=
 rfl

example : fac 0 = 1 := by
 rw [fac]

example : fac 0 = 1 := by
 simp [fac]

example (n : ℕ) : fac (n + 1) = (n + 1) * fac n :=
 rfl

example (n : ℕ) : fac (n + 1) = (n + 1) * fac n := by
 rw [fac]

example (n : ℕ) : fac (n + 1) = (n + 1) * fac n := by
 simp [fac]

```

팩토리얼 함수는 사실 Mathlib에 이미 `Nat.factorial`로 정의되어 있습니다.
다시 말해 `#check Nat.factorial`을 친 뒤 `ctrl-click`을 하면 그 정의로 이동할 수 있습니다.
예제 설명을 위해 여기서는 계속 `fac`를 사용하겠습니다.
`Nat.factorial` 정의 앞의 주석 `@[simp]`는
정의 방정식을 단순화기(simplifier)가 기본적으로 쓰는 항등식 데이터베이스에 넣으라는 뜻입니다.

귀납 원리(induction principle)는,
자연수에 관한 일반 명제를 증명하려면
그 명제가 `0`에서 성립함을 보이고,
임의의 자연수 `n`에 대해 성립한다고 가정했을 때 `n + 1`에서도 성립함을 보이면 된다고 말합니다.
따라서 아래 증명에서 `induction' n with n ih`는 두 개의 목표(goal)를 만듭니다.
첫 번째에서는 `0 < fac 0`을 증명해야 하고,
두 번째에서는 추가 가정 `ih : 0 < fac n`이 주어진 상태에서
`0 < fac (n + 1)`을 증명해야 합니다.
`with n ih` 부분은 귀납 변수와 귀납 가설(inductive hypothesis)의 이름을 붙이는 역할을 하며,
원하는 이름을 자유롭게 선택할 수 있습니다.

```
theorem fac_pos (n : ℕ) : 0 < fac n := by
 induction' n with n ih
 · rw [fac]
 exact zero_lt_one
 rw [fac]
 exact mul_pos n.succ_pos ih

```

`induction'` 전술은 귀납 변수에 의존하는 가정도
귀납 가설의 일부로 적절히 포함할 만큼 똑똑합니다.
다음 예제를 한 단계씩 따라가며 무슨 일이 일어나는지 보세요.

```
theorem dvd_fac {i n : ℕ} (ipos : 0 < i) (ile : i ≤ n) : i ∣ fac n := by
 induction' n with n ih
 · exact absurd ipos (not_lt_of_ge ile)
 rw [fac]
 rcases Nat.of_le_succ ile with h | h
 · apply dvd_mul_of_dvd_right (ih h)
 rw [h]
 apply dvd_mul_right

```

다음 예제는 팩토리얼 함수에 대한 거친 하한(lower bound)을 제공합니다.
여기서는 먼저 경우 분석(proof by cases)으로 시작하는 편이 더 쉬워서,
나머지 증명이 `n = 1`인 경우부터 출발하게 됩니다.
`pow_succ` 또는 `pow_succ'`를 써서 귀납 증명으로 논증을 완성해 보세요.

```
theorem pow_two_le_fac (n : ℕ) : 2 ^ (n - 1) ≤ fac n := by
 rcases n with _ | n
 · simp [fac]
 sorry

```

귀납법은 유한 합(finite sum)과 유한 곱(finite product)에 관한 항등식을 증명할 때도 자주 사용됩니다.
Mathlib은 `Finset.sum s f`라는 식을 정의하는데,
여기서 `s : Finset α`는 타입 `α`의 원소로 이루어진 유한 집합(finite set)이고,
`f`는 `α` 위에 정의된 함수입니다.
`f`의 공역(codomain)은
영원소(zero element)를 가진 가환적(commutative)이고 결합적(associative)인 덧셈을 지원하는 어떤 타입이어도 됩니다.
`Algebra.BigOperators.Ring`을 import 하고 `open BigOperators`를 선언하면,
보다 직관적인 표기법 `∑ x ∈ s, f x`를 사용할 수 있습니다.
물론 유한 곱에 대해서도 대응되는 연산과 표기법이 있습니다.

`Finset` 타입과 그 연산은 다음 절과 나중 장에서 다시 다룹니다.
지금은 `Finset.range n`만 사용하겠습니다.
이는 `n`보다 작은 자연수들로 이루어진 유한 집합입니다.

```
variable {α : Type*} (s : Finset ℕ) (f : ℕ → ℕ) (n : ℕ)

#check Finset.sum s f
#check Finset.prod s f

open BigOperators
open Finset

example : s.sum f = ∑ x ∈ s, f x :=
 rfl

example : s.prod f = ∏ x ∈ s, f x :=
 rfl

example : (range n).sum f = ∑ x ∈ range n, f x :=
 rfl

example : (range n).prod f = ∏ x ∈ range n, f x :=
 rfl

```

사실 `Finset.sum_range_zero`와 `Finset.sum_range_succ`는
`n`까지의 합에 대한 재귀적 설명(recursive description)을 제공하고,
곱에 대해서도 마찬가지입니다.

```
example (f : ℕ → ℕ) : ∑ x ∈ range 0, f x = 0 :=
 Finset.sum_range_zero f

example (f : ℕ → ℕ) (n : ℕ) : ∑ x ∈ range n.succ, f x = ∑ x ∈ range n, f x + f n :=
 Finset.sum_range_succ f n

example (f : ℕ → ℕ) : ∏ x ∈ range 0, f x = 1 :=
 Finset.prod_range_zero f

example (f : ℕ → ℕ) (n : ℕ) : ∏ x ∈ range n.succ, f x = (∏ x ∈ range n, f x) * f n :=
 Finset.prod_range_succ f n

```

각 쌍의 첫 번째 항등식은 정의적으로 성립하므로,
증명을 `rfl`로 바꾸어도 됩니다.

다음은 우리가 정의한 팩토리얼 함수를 유한 곱으로 표현한 것입니다.

```
example (n : ℕ) : fac n = ∏ i ∈ range n, (i + 1) := by
 induction' n with n ih
 · simp [fac, prod_range_zero]
 simp [fac, ih, prod_range_succ, mul_comm]

```

여기서 `mul_comm`을 단순화 규칙으로 포함하는 이유는 설명이 필요합니다.
보통 `x * y = y * x` 같은 항등식으로 단순화하는 것은,
무한히 반복될 수 있어 위험해 보입니다.
하지만 Lean의 단순화기는 이를 알아서 처리하며,
일정하지만 임의적인 항들의 순서(order)에서 결과 식이 더 작아지는 경우에만 이 규칙을 적용합니다.
다음 예제는 `mul_assoc`, `mul_comm`, `mul_left_comm` 세 규칙으로 단순화했을 때,
괄호의 위치와 변수의 순서만 다른 곱들을 동일하게 식별할 수 있음을 보여 줍니다.

```
example (a b c d e f : ℕ) : a * (b * c * f * (d * e)) = d * (a * f * e) * (c * b) := by
 simp [mul_assoc, mul_comm, mul_left_comm]

```

대략적으로 말하면,
이 규칙들은 괄호를 오른쪽으로 밀어 넣고,
양변의 식들이 같은 정준 순서(canonical order)를 따르도록 재배열하는 방식으로 작동합니다.
이 규칙들과 덧셈에 대한 대응 규칙들로 단순화하는 것은 꽤 유용한 요령입니다.

다시 합의 항등식으로 돌아가 보면,
`0`부터 `n`까지 자연수의 합이
\(n (n + 1) / 2\)라는 사실을 증명하는 아래 논증을 한 단계씩 따라가 보기를 권합니다.
증명의 첫 단계는 분모(denominator)를 없애는 것입니다.
형식화할 때 이는 일반적으로 유용합니다.
나눗셈(division)이 들어간 계산은 보통 부가 조건(side condition)을 동반하기 때문입니다.
(마찬가지로 자연수 위에서는 가능하면 뺄셈(subtraction)을 피하는 것도 유용합니다.)

```
theorem sum_id (n : ℕ) : ∑ i ∈ range (n + 1), i = n * (n + 1) / 2 := by
 symm; apply Nat.div_eq_of_eq_mul_right (by norm_num : 0 < 2)
 induction' n with n ih
 · simp
 rw [Finset.sum_range_succ, mul_add 2, ← ih]
 ring

```

제곱의 합(sum of squares)에 대한 유사한 항등식이나,
웹에서 찾을 수 있는 다른 항등식들도 직접 증명해 보길 권합니다.

```
theorem sum_sqr (n : ℕ) : ∑ i ∈ range (n + 1), i ^ 2 = n * (n + 1) * (2 * n + 1) / 6 := by
 sorry

```

Lean의 핵심 라이브러리(core library)에서는 덧셈(addition)과 곱셈(multiplication) 자체도
재귀적 정의로 주어지고,
그 기본 성질들은 귀납법으로 증명됩니다.
이런 기초적인 주제에 흥미가 있다면,
아래 개요를 따라 자연수의 복사본(copy) 위에서
덧셈과 곱셈의 교환법칙(commutativity), 결합법칙(associativity),
그리고 곱셈의 덧셈에 대한 분배법칙(distributivity)을 증명해 보는 것도 좋습니다.
`MyNat`에 대해서도 `induction` 전술을 사용할 수 있다는 점에 주목하세요.
Lean은 관련된 귀납 원리(induction principle)를 스스로 알아봅니다.
(물론 그것은 `Nat`의 경우와 같은 원리입니다.)

우선 덧셈의 교환법칙부터 시작합니다.
좋은 경험칙(rule of thumb)은,
덧셈과 곱셈이 두 번째 인자(second argument)에 대한 재귀로 정의되기 때문에,
일반적으로 그 자리에 오는 변수를 기준으로 귀납하는 것이 유리하다는 것입니다.
결합법칙을 증명할 때는 어느 변수를 고를지 약간 까다로울 수 있습니다.

또 흔히 쓰는 `0`, `1`, 덧셈, 곱셈 기호 없이 쓰는 것은 혼란스러울 수 있습니다.
이런 표기법을 정의하는 방법은 나중에 배우게 됩니다.
`MyNat` 네임스페이스(namespace) 안에서는
`MyNat.zero`, `MyNat.succ` 대신 `zero`, `succ`라고 쓸 수 있고,
이 해석이 다른 것보다 우선합니다.
네임스페이스 밖에서는,
아래에서 정의하는 `add`의 전체 이름(full name)은 `MyNat.add`입니다.

이런 종류의 작업을 *정말* 좋아한다면,
잘린 뺄셈(truncated subtraction)과 거듭제곱(exponentiation)을 정의하고,
그 성질도 증명해 볼 수 있습니다.
잘린 뺄셈은 `0` 아래로 내려가지 않는다는 점을 기억하세요.
이를 정의하려면,
`0`이 아닌 수에서 `1`을 빼고 `0`은 그대로 두는
전임자 함수(predecessor function) `pred`를 정의하는 것이 유용합니다.
`pred`는 간단한 재귀의 예로 정의할 수 있습니다.

```
inductive MyNat where
 | zero : MyNat
 | succ : MyNat → MyNat

namespace MyNat

def add : MyNat → MyNat → MyNat
 | x, zero => x
 | x, succ y => succ (add x y)

def mul : MyNat → MyNat → MyNat
 | x, zero => zero
 | x, succ y => add (mul x y) x

theorem zero_add (n : MyNat) : add zero n = n := by
 induction' n with n ih
 · rfl
 rw [add, ih]

theorem succ_add (m n : MyNat) : add (succ m) n = succ (add m n) := by
 induction' n with n ih
 · rfl
 rw [add, ih]
 rfl

theorem add_comm (m n : MyNat) : add m n = add n m := by
 induction' n with n ih
 · rw [zero_add]
 rfl
 rw [add, succ_add, ih]

theorem add_assoc (m n k : MyNat) : add (add m n) k = add m (add n k) := by
 sorry
theorem mul_add (m n k : MyNat) : mul m (add n k) = add (mul m n) (mul m k) := by
 sorry
theorem zero_mul (n : MyNat) : mul zero n = zero := by
 sorry
theorem succ_mul (m n : MyNat) : mul (succ m) n = add (mul m n) n := by
 sorry
theorem mul_comm (m n : MyNat) : mul m n = mul n m := by
 sorry
end MyNat

```

## 5.3. 무한히 많은 소수(Infinitely Many Primes)

귀납과 재귀에 대한 탐구를 이어 가며,
이번에는 수학의 또 다른 고전(classic),
즉 소수가 무한히 많다는 증명을 다루겠습니다.
이를 표현하는 한 가지 방법은,
모든 자연수 `n`에 대해 `n`보다 큰 소수(prime number)가 존재한다는 것입니다.
이를 보이기 위해,
`n! + 1`의 어떤 소인수(prime factor) `p`를 잡습니다.
만약 `p ≤ n`이라면 `p`는 `n!`을 나눕니다.
그런데 `p`는 `n! + 1`도 나누므로 `1`도 나누어야 합니다.
이는 모순입니다.
따라서 `p > n`입니다.

이 증명을 형식화하려면,
`2` 이상인 모든 수가 소인수를 갖는다는 사실을 보여야 합니다.
이를 위해서는 `0`도 `1`도 아닌 자연수는 `2` 이상이라는 명제가 필요합니다.
그리고 여기서 형식화(formalization)의 다소 기묘한 특징이 드러납니다.
이처럼 사소해 보이는 명제들이 오히려 형식화하기 가장 성가신 경우가 많다는 점입니다.
여기서는 그것을 처리하는 몇 가지 방법을 살펴봅니다.

우선 `cases` 전술과,
후속 함수(successor function)가 자연수의 순서(order)를 보존한다는 사실을 사용해 볼 수 있습니다.

```
theorem two_le {m : ℕ} (h0 : m ≠ 0) (h1 : m ≠ 1) : 2 ≤ m := by
 cases m; contradiction
 case succ m =>
 cases m; contradiction
 repeat apply Nat.succ_le_succ
 apply zero_le

```

또 다른 전략은 `interval_cases` 전술을 사용하는 것입니다.
이 전술은 변수가 자연수나 정수의 구간(interval)에 속할 때,
목표를 자동으로 경우들로 나누어 줍니다.
문서는 전술 위에 마우스를 올려 확인할 수 있습니다.

```
example {m : ℕ} (h0 : m ≠ 0) (h1 : m ≠ 1) : 2 ≤ m := by
 by_contra h
 push_neg at h
 interval_cases m <;> contradiction

```

`interval_cases m` 뒤의 세미콜론은,
그 다음 전술이 생성된 모든 경우에 적용된다는 뜻이라는 점을 기억하세요.
또 다른 방법으로는 `decide` 전술이 있습니다.
이는 해당 문제를 해결할 결정 절차(decision procedure)를 찾으려 시도합니다.
Lean은 `∀ x, x < n → ...` 또는 `∃ x, x < n ∧ ...`처럼
유계 한정자(bounded quantifier)로 시작하는 명제의 진릿값을,
유한하게 많은 경우를 각각 판정함으로써 결정할 수 있다는 것을 알고 있습니다.

```
example {m : ℕ} (h0 : m ≠ 0) (h1 : m ≠ 1) : 2 ≤ m := by
 by_contra h
 push_neg at h
 revert h0 h1
 revert h m
 decide

```

이제 정리 `two_le`를 얻었으니,
모든 `2` 이상의 자연수가 소인수(prime divisor)를 갖는다는 사실부터 보겠습니다.
Mathlib에는 가장 작은 소인수(smallest prime divisor)를 반환하는 함수 `Nat.minFac`가 있지만,
라이브러리의 새로운 부분을 익히기 위해 여기서는 그것을 쓰지 않고 직접 증명하겠습니다.

여기서는 보통의 귀납법으로는 충분하지 않습니다.
우리는 *강한 귀납법(strong induction)* 을 사용하고 싶습니다.
즉 모든 자연수 `n`이 어떤 성질 `P`를 가진다는 것을 보이기 위해,
각 `n`에 대해 `n`보다 작은 모든 값에서 `P`가 성립한다고 가정했을 때
`n`에서도 성립함을 보이는 방식입니다.
Lean에서는 이 원리를 `Nat.strong_induction_on`이라고 하며,
`using` 키워드로 귀납 전술이 이것을 사용하도록 지시할 수 있습니다.
이 경우에는 별도의 기저(base) 경우가 없다는 점에 주목하세요.
그것은 일반 귀납 단계 안에 포함되어 있습니다.

논증은 간단합니다.
`n ≥ 2`라고 가정합니다.
`n`이 소수이면 끝입니다.
그렇지 않다면,
소수의 특징짓기 중 하나에 의해 `n`은 비자명한 인수(nontrivial factor) `m`을 가지며,
귀납 가설(inductive hypothesis)을 그 `m`에 적용할 수 있습니다.
다음 증명을 한 단계씩 따라가 보세요.

```
theorem exists_prime_factor {n : Nat} (h : 2 ≤ n) : ∃ p : Nat, p.Prime ∧ p ∣ n := by
 by_cases np : n.Prime
 · use n, np
 induction' n using Nat.strong_induction_on with n ih
 rw [Nat.prime_def_lt] at np
 push_neg at np
 rcases np h with ⟨m, mltn, mdvdn, mne1⟩
 have : m ≠ 0 := by
 intro mz
 rw [mz, zero_dvd_iff] at mdvdn
 linarith
 have mgt2 : 2 ≤ m := two_le this mne1
 by_cases mp : m.Prime
 · use m, mp
 · rcases ih m mltn mgt2 mp with ⟨p, pp, pdvd⟩
 use p, pp
 apply pdvd.trans mdvdn

```

이제 다음과 같은 정리 형태를 증명할 수 있습니다.
아래 스케치를 완성해 보세요.
`Nat.factorial_pos`, `Nat.dvd_factorial`, `Nat.dvd_sub'`를 사용할 수 있습니다.

```
theorem primes_infinite : ∀ n, ∃ p > n, Nat.Prime p := by
 intro n
 have : 2 ≤ Nat.factorial n + 1 := by
 sorry
 rcases exists_prime_factor this with ⟨p, pp, pdvd⟩
 refine ⟨p, ?_, pp⟩
 show p > n
 by_contra ple
 push_neg at ple
 have : p ∣ Nat.factorial n := by
 sorry
 have : p ∣ 1 := by
 sorry
 show False
 sorry

```

이제 위 증명의 변형을 생각해 봅시다.
팩토리얼(factorial) 함수 대신,
유한 집합(finite set) \(\{ p_1, \ldots, p_n \}\)이 주어졌다고 하고
\(\prod_{i = 1}^n p_i + 1\)의 소인수를 생각합니다.
그 소인수는 각각의 \(p_i\)와 달라야 하므로,
모든 소수를 담는 유한 집합은 존재할 수 없다는 결론이 나옵니다.

이 논증을 형식화하려면 유한 집합에 대해 추론해야 합니다.
Lean에서 임의의 타입 `α`에 대해 `Finset α`는
타입 `α`의 원소들로 이루어진 유한 집합을 나타냅니다.
유한 집합을 계산적으로 다루려면
`α` 위의 동등성(equality)을 판정하는 절차가 필요하기 때문에,
아래 코드에는 `[DecidableEq α]` 가정이 들어갑니다.
`ℕ`, `ℤ`, `ℚ` 같은 구체적 데이터 타입에 대해서는
이 가정이 자동으로 만족됩니다.
실수를 다룰 때에는 고전 논리(classical logic)를 사용하고,
계산적 해석(computational interpretation)을 포기함으로써 이를 만족시킬 수 있습니다.

`open Finset` 명령은 관련 정리들의 더 짧은 이름을 쓰기 위해 사용합니다.
집합(set)의 경우와 달리,
`finset`에 관한 동치의 대부분은 정의적으로 성립하지 않으므로,
`Finset.subset_iff`, `Finset.mem_union`, `Finset.mem_inter`, `Finset.mem_sdiff` 같은 동치를 사용해
수동으로 펼쳐야 합니다.
`ext` 전술은 여전히 사용 가능하며,
두 유한 집합의 원소 소속을 비교해 둘이 같음을 보일 수 있습니다.

```
open Finset

section
variable {α : Type*} [DecidableEq α] (r s t : Finset α)

example : r ∩ (s ∪ t) ⊆ r ∩ s ∪ r ∩ t := by
 rw [subset_iff]
 intro x
 rw [mem_inter, mem_union, mem_union, mem_inter, mem_inter]
 tauto

example : r ∩ (s ∪ t) ⊆ r ∩ s ∪ r ∩ t := by
 simp [subset_iff]
 intro x
 tauto

example : r ∩ s ∪ r ∩ t ⊆ r ∩ (s ∪ t) := by
 simp [subset_iff]
 intro x
 tauto

example : r ∩ s ∪ r ∩ t = r ∩ (s ∪ t) := by
 ext x
 simp
 tauto

end

```

여기서 새로운 요령 하나를 썼습니다.
`tauto` 전술(그리고 고전 논리를 사용하는 강화판 `tauto!`)은
명제 논리의 항진명제(propositional tautology)를 처리하는 데 사용할 수 있습니다.
이 방법들을 이용해 다음 두 예제도 증명해 보세요.

```
example : (r ∪ s) ∩ (r ∪ t) = r ∪ s ∩ t := by
 sorry
example : (r \ s) \ t = r \ (s ∪ t) := by
 sorry

```

정리 `Finset.dvd_prod_of_mem`은,
자연수 `n`이 유한 집합 `s`의 원소이면
`n`이 `∏ i ∈ s, i`를 나눈다고 말합니다.

```
example (s : Finset ℕ) (n : ℕ) (h : n ∈ s) : n ∣ ∏ i ∈ s, i :=
 Finset.dvd_prod_of_mem _ h

```

또 `n`이 소수이고 `s`가 소수들의 집합인 경우에는
그 역(converse)도 성립한다는 사실이 필요합니다.
이를 보이려면 다음 보조정리가 필요하며,
`Nat.Prime.eq_one_or_self_of_dvd`를 사용해 증명할 수 있을 것입니다.

```
theorem _root_.Nat.Prime.eq_of_dvd_of_prime {p q : ℕ}
 (prime_p : Nat.Prime p) (prime_q : Nat.Prime q) (h : p ∣ q) :
 p = q := by
 sorry

```

이 보조정리를 사용하면,
소수 `p`가 유한한 소수 집합의 곱을 나누면
그 집합의 원소 중 하나와 같다는 것을 보일 수 있습니다.
Mathlib은 유한 집합에 대한 유용한 귀납 원리(induction principle)를 제공합니다.
임의의 유한 집합 `s`에 대해 어떤 성질이 성립함을 보이려면,
공집합에서 성립함을 보이고,
새 원소 `a ∉ s` 하나를 추가했을 때도 성질이 보존됨을 보이면 됩니다.
이 원리는 `Finset.induction_on`이라고 합니다.
귀납 전술이 이것을 사용하도록 지시할 때,
귀납 단계에서 원소 `a`, 집합 `s`, 가정 `a ∉ s`, 귀납 가설의 이름도 함께 지정할 수 있습니다.
식 `Finset.insert a s`는 `s`와 한 원소 집합 `{a}`의 합집합을 뜻합니다.
또 `Finset.prod_empty`, `Finset.prod_insert`가
곱에 대한 재작성 규칙을 제공합니다.
아래 증명에서는 첫 번째 `simp`가 `Finset.prod_empty`를 적용합니다.
증명 앞부분을 따라가며 귀납이 어떻게 펼쳐지는지 확인하고,
그다음 마무리해 보세요.

```
theorem mem_of_dvd_prod_primes {s : Finset ℕ} {p : ℕ} (prime_p : p.Prime) :
 (∀ n ∈ s, Nat.Prime n) → (p ∣ ∏ n ∈ s, n) → p ∈ s := by
 intro h₀ h₁
 induction' s using Finset.induction_on with a s ans ih
 · simp at h₁
 linarith [prime_p.two_le]
 simp [Finset.prod_insert ans, prime_p.dvd_mul] at h₀ h₁
 rw [mem_insert]
 sorry

```

유한 집합에 대한 성질이 하나 더 필요합니다.
[4장](C04_Sets_and_Functions.html#sets-and-functions)에서,
`α` 위의 집합 `s : Set α`와 술어(predicate) `P`가 주어지면
`{ x ∈ s | P x }`로 `s` 안에서 `P`를 만족하는 원소들의 집합을 나타냈습니다.
`Finset α`의 경우 이에 대응하는 개념은 `s.filter P`로 씁니다.

```
example (s : Finset ℕ) (x : ℕ) : x ∈ s.filter Nat.Prime ↔ x ∈ s ∧ x.Prime :=
 mem_filter

```

이제 소수가 무한히 많다는 명제의 다른 형태를 증명하겠습니다.
즉 임의의 `s : Finset ℕ`가 주어졌을 때,
그 안에 들어 있지 않은 소수 `p`가 존재한다는 것입니다.
모순을 목표로,
모든 소수가 `s` 안에 있다고 가정합니다.
그 뒤 `s`를 잘라서
모든 소수를 포함하고 소수만 포함하는 집합 `s'`를 만듭니다.
그 집합의 곱에 `1`을 더하고,
그 결과의 소인수를 찾으면 원하는 모순이 나옵니다.
아래 스케치를 완성해 보세요.
첫 번째 `have`의 증명에서는 `Finset.prod_pos`를 사용할 수 있습니다.

```
theorem primes_infinite' : ∀ s : Finset Nat, ∃ p, Nat.Prime p ∧ p ∉ s := by
 intro s
 by_contra h
 push_neg at h
 set s' := s.filter Nat.Prime with s'_def
 have mem_s' : ∀ {n : ℕ}, n ∈ s' ↔ n.Prime := by
 intro n
 simp [s'_def]
 apply h
 have : 2 ≤ (∏ i ∈ s', i) + 1 := by
 sorry
 rcases exists_prime_factor this with ⟨p, pp, pdvd⟩
 have : p ∣ ∏ i ∈ s', i := by
 sorry
 have : p ∣ 1 := by
 convert Nat.dvd_sub pdvd this
 simp
 show False
 sorry

```

이렇게 해서 우리는 소수가 무한히 많다는 것을 말하는 두 가지 방식을 보았습니다.
임의의 `n`보다 큰 소수가 존재한다고 말하는 방식과,
어떤 유한 집합 `s`도 모든 소수를 담을 수 없다고 말하는 방식입니다.
아래 두 증명은 이 두 형식이 서로 동치(equivalent)임을 보여 줍니다.
두 번째 증명에서 `s.filter Q`를 만들려면,
`Q`의 성립 여부를 판정할 절차(decidable procedure)가 있어야 합니다.
Lean은 `Nat.Prime`에 대해서는 그런 절차가 있음을 알고 있습니다.
더 일반적으로는 `open Classical`을 써서 고전 논리를 사용하면
그 가정을 없앨 수 있습니다.

Mathlib에서 `Finset.sup s f`는,
`x`가 `s`를 돌 때 `f x`들의 상한(supremum)을 뜻하며,
`ℕ` 공역(codomain)에서는 `s`가 공집합일 때 `0`을 반환합니다.
첫 번째 증명에서는 `s.sup id`를 사용해 `s`의 최대값(maximum value)을 가리킵니다.

```
theorem bounded_of_ex_finset (Q : ℕ → Prop) :
 (∃ s : Finset ℕ, ∀ k, Q k → k ∈ s) → ∃ n, ∀ k, Q k → k < n := by
 rintro ⟨s, hs⟩
 use s.sup id + 1
 intro k Qk
 apply Nat.lt_succ_of_le
 show id k ≤ s.sup id
 apply le_sup (hs k Qk)

theorem ex_finset_of_bounded (Q : ℕ → Prop) [DecidablePred Q] :
 (∃ n, ∀ k, Q k → k ≤ n) → ∃ s : Finset ℕ, ∀ k, Q k ↔ k ∈ s := by
 rintro ⟨n, hn⟩
 use (range (n + 1)).filter Q
 intro k
 simp [Nat.lt_succ_iff]
 exact hn k

```

두 번째 증명의 작은 변형은,
`4`로 나누었을 때 나머지가 `3`인 소수도 무한히 많다는 것을 보여 줍니다.
논증은 다음과 같습니다.
먼저 두 수 `m`, `n`의 곱이 `4`로 나누어 `3`이 남는다면,
둘 중 하나는 `4`로 나누어 `3`이 남아야 합니다.
실제로 둘 다 홀수(odd)여야 하고,
둘 다 `4`로 나누어 `1`이 남는다면
곱도 역시 그렇기 때문입니다.
이 관찰을 이용하면,
어떤 수가 `2`보다 크고 `4`로 나누어 `3`이 남는다면,
그 수도 같은 성질을 가진 소인수를 가진다는 것을 보일 수 있습니다.

이제 `4`로 나누어 `3`이 남는 소수가 유한 개뿐이라고 가정합시다.
이를 \(p_1, \ldots, p_k\)라 하겠습니다.
일반성을 잃지 않고 `p_1 = 3`이라 해도 됩니다.
그 다음 수
\(4 \prod_{i = 2}^k p_i + 3\)를 생각합니다.
이 수는 `4`로 나누어 `3`이 남는 것이 분명하므로,
같은 성질을 가진 소인수 `p`를 가집니다.
`p = 3`일 수는 없습니다.
왜냐하면 `p`가
\(4 \prod_{i = 2}^k p_i + 3\)을 나누고 `p = 3`이라면,
`p`는 \(\prod_{i = 2}^k p_i\)도 나누게 되므로,
`p`는 `i = 2, \ldots, k`에 대한 어떤 \(p_i\)와 같아야 합니다.
그런데 우리는 이 목록에서 `3`을 제외했습니다.
따라서 `p`는 다른 \(p_i\) 중 하나여야 합니다.
그러면 `p`는
\(4 \prod_{i = 2}^k p_i\)를 나누고,
따라서 `3`도 나누게 됩니다.
이는 `p`가 `3`이 아니라는 사실과 모순입니다.

Lean에서 표기 `n % m`은 “`n` modulo `m`”로 읽으며,
`n`을 `m`으로 나누었을 때의 나머지(remainder)를 뜻합니다.

```
example : 27 % 4 = 3 := by norm_num

```

따라서 “`n`이 `4`로 나누어 `3`과 합동(congruent)이다”를
`n % 4 = 3`으로 표현할 수 있습니다.
다음 예제와 정리들은 아래에서 사용할
이 함수에 관한 사실들을 요약합니다.
첫 번째 이름 붙은 정리는,
적은 수의 경우를 나누어 추론하는 또 하나의 예입니다.
두 번째 이름 붙은 정리에서는,
세미콜론이 앞선 전술이 만든 모든 목표들에 이어지는 전술 블록이 적용된다는 뜻임을 기억하세요.

```
example (n : ℕ) : (4 * n + 3) % 4 = 3 := by
 rw [add_comm, Nat.add_mul_mod_self_left]

theorem mod_4_eq_3_or_mod_4_eq_3 {m n : ℕ} (h : m * n % 4 = 3) : m % 4 = 3 ∨ n % 4 = 3 := by
 revert h
 rw [Nat.mul_mod]
 have : m % 4 < 4 := Nat.mod_lt m (by norm_num)
 interval_cases m % 4 <;> simp [-Nat.mul_mod_mod]
 have : n % 4 < 4 := Nat.mod_lt n (by norm_num)
 interval_cases n % 4 <;> simp

theorem two_le_of_mod_4_eq_3 {n : ℕ} (h : n % 4 = 3) : 2 ≤ n := by
 apply two_le <;>
 · intro neq
 rw [neq] at h
 norm_num at h

```

또한 다음 사실도 필요합니다.
이는 `m`이 `n`의 비자명한 약수(nontrivial divisor)라면,
`n / m` 역시 그런 약수라는 것을 말합니다.
`Nat.div_dvd_of_dvd`와 `Nat.div_lt_self`를 사용해 증명을 완성해 보세요.

```
theorem aux {m n : ℕ} (h₀ : m ∣ n) (h₁ : 2 ≤ m) (h₂ : m < n) : n / m ∣ n ∧ n / m < n := by
 sorry

```

이제 모든 조각을 합쳐,
`4`로 나누어 `3`이 남는 모든 수가
같은 성질을 가진 소인수를 가진다는 것을 증명해 보겠습니다.

```
theorem exists_prime_factor_mod_4_eq_3 {n : Nat} (h : n % 4 = 3) :
 ∃ p : Nat, p.Prime ∧ p ∣ n ∧ p % 4 = 3 := by
 by_cases np : n.Prime
 · use n
 induction' n using Nat.strong_induction_on with n ih
 rw [Nat.prime_def_lt] at np
 push_neg at np
 rcases np (two_le_of_mod_4_eq_3 h) with ⟨m, mltn, mdvdn, mne1⟩
 have mge2 : 2 ≤ m := by
 apply two_le _ mne1
 intro mz
 rw [mz, zero_dvd_iff] at mdvdn
 linarith
 have neq : m * (n / m) = n := Nat.mul_div_cancel' mdvdn
 have : m % 4 = 3 ∨ n / m % 4 = 3 := by
 apply mod_4_eq_3_or_mod_4_eq_3
 rw [neq, h]
 rcases this with h1 | h1
 . sorry
 . sorry

```

이제 거의 다 왔습니다.
소수들의 집합 `s`가 주어졌을 때,
그 안에 `3`이 있으면 제거한 결과를 말해야 합니다.
함수 `Finset.erase`가 바로 이 일을 합니다.

```
example (m n : ℕ) (s : Finset ℕ) (h : m ∈ erase s n) : m ≠ n ∧ m ∈ s := by
 rwa [mem_erase] at h

example (m n : ℕ) (s : Finset ℕ) (h : m ∈ erase s n) : m ≠ n ∧ m ∈ s := by
 simp at h
 assumption

```

이제 `4`로 나누어 `3`이 남는 소수가 무한히 많다는 것을 증명할 준비가 되었습니다.
아래 빈칸을 채워 보세요.
우리 풀이에서는 도중에 `Nat.dvd_add_iff_left`와 `Nat.dvd_sub'`를 사용합니다.

```
theorem primes_mod_4_eq_3_infinite : ∀ n, ∃ p > n, Nat.Prime p ∧ p % 4 = 3 := by
 by_contra h
 push_neg at h
 rcases h with ⟨n, hn⟩
 have : ∃ s : Finset Nat, ∀ p : ℕ, p.Prime ∧ p % 4 = 3 ↔ p ∈ s := by
 apply ex_finset_of_bounded
 use n
 contrapose! hn
 rcases hn with ⟨p, ⟨pp, p4⟩, pltn⟩
 exact ⟨p, pltn, pp, p4⟩
 rcases this with ⟨s, hs⟩
 have h₁ : ((4 * ∏ i ∈ erase s 3, i) + 3) % 4 = 3 := by
 sorry
 rcases exists_prime_factor_mod_4_eq_3 h₁ with ⟨p, pp, pdvd, p4eq⟩
 have ps : p ∈ s := by
 sorry
 have pne3 : p ≠ 3 := by
 sorry
 have : p ∣ 4 * ∏ i ∈ erase s 3, i := by
 sorry
 have : p ∣ 3 := by
 sorry
 have : p = 3 := by
 sorry
 contradiction

```

여기까지 증명을 완성했다면 축하합니다.
이것은 꽤 본격적인 형식화(formalization) 작업입니다.

## 5.4. 더 많은 귀납(More Induction)

[5.2절](#52-귀납과-재귀induction-and-recursion)에서
우리는 자연수에 대한 재귀(recursion)로 팩토리얼 함수를 정의하는 방법을 보았습니다.

```
def fac : ℕ → ℕ
 | 0 => 1
 | n + 1 => (n + 1) * fac n

```

또 `induction'` 전술을 사용해 정리를 증명하는 방법도 보았습니다.

```
theorem fac_pos (n : ℕ) : 0 < fac n := by
 induction' n with n ih
 · rw [fac]
 exact zero_lt_one
 rw [fac]
 exact mul_pos n.succ_pos ih

```

프라임 기호가 없는 `induction` 전술은
좀 더 구조화된 구문(structured syntax)을 허용합니다.

```
example (n : ℕ) : 0 < fac n := by
 induction n
 case zero =>
 rw [fac]
 exact zero_lt_one
 case succ n ih =>
 rw [fac]
 exact mul_pos n.succ_pos ih

example (n : ℕ) : 0 < fac n := by
 induction n with
 | zero =>
 rw [fac]
 exact zero_lt_one
 | succ n ih =>
 rw [fac]
 exact mul_pos n.succ_pos ih

```

언제나 그렇듯 `induction` 키워드 위에 마우스를 올리면 문서(documentation)를 읽을 수 있습니다.
`zero`, `succ`라는 경우(case)의 이름은 타입 `ℕ`의 정의에서 온 것입니다.
`succ` 경우에서는 귀납 변수와 귀납 가설(inductive hypothesis)의 이름을
여기처럼 `n`, `ih`로 자유롭게 정할 수 있다는 점에도 주목하세요.
심지어 재귀 함수를 정의할 때 썼던 것과 같은 표기법으로 정리를 증명할 수도 있습니다.

```
theorem fac_pos' : ∀ n, 0 < fac n
 | 0 => by
 rw [fac]
 exact zero_lt_one
 | n + 1 => by
 rw [fac]
 exact mul_pos n.succ_pos (fac_pos' n)

```

여기에서는 `:=`가 없고,
콜론 뒤에 `∀ n`이 있으며,
각 경우마다 `by` 키워드가 있고,
귀납 단계에서는 `fac_pos' n`이라는 귀납적 호출(inductive call)을 사용한다는 점에 주목하세요.
마치 이 정리가 `n`에 대한 재귀 함수인 것처럼 보이고,
귀납 단계에서는 재귀 호출을 하는 셈입니다.

이런 스타일의 정의는 놀랄 만큼 유연합니다.
Lean의 설계자들은 재귀 함수(recursive function)를 정의하는 정교한 수단을 기본 제공했고,
이 수단들은 귀납적 증명에도 그대로 확장됩니다.
예를 들어 여러 개의 기저 경우(base case)를 가진 피보나치 함수(Fibonacci function)를 정의할 수 있습니다.

```
@[simp] def fib : ℕ → ℕ
 | 0 => 0
 | 1 => 1
 | n + 2 => fib n + fib (n + 1)

```

`@[simp]` 주석은 단순화기가 정의 방정식을 사용하라는 뜻입니다.
`rw [fib]`라고 써서 직접 적용할 수도 있습니다.
아래에서는 `n + 2` 경우에 이름을 붙여 두는 것이 도움이 됩니다.

```
theorem fib_add_two (n : ℕ) : fib (n + 2) = fib n + fib (n + 1) := rfl

example (n : ℕ) : fib (n + 2) = fib n + fib (n + 1) := by rw [fib]

```

Lean의 재귀 함수 표기법을 사용하면,
자연수에 대한 귀납 증명을 `fib`의 재귀 정의와 나란히 진행할 수 있습니다.
다음 예제는 n번째 피보나치 수를
황금비(golden ratio) `φ`와 그 켤레(conjugate) `φ'`로 표현하는 명시적 공식(explicit formula)을 제공합니다.
실수 위의 산술 연산(arithmetic operation)은 계산 가능(computable)하지 않으므로,
우리는 정의가 코드를 생성할 것을 기대하지 않는다고 Lean에게 알려야 합니다.

```
noncomputable section

def phi : ℝ := (1 + √5) / 2
def phi' : ℝ := (1 - √5) / 2

theorem phi_sq : phi^2 = phi + 1 := by
 field_simp [phi, add_sq]; ring

theorem phi'_sq : phi'^2 = phi' + 1 := by
 field_simp [phi', sub_sq]; ring

theorem fib_eq : ∀ n, fib n = (phi^n - phi'^n) / √5
 | 0 => by simp
 | 1 => by field_simp [phi, phi']
 | n+2 => by field_simp [fib_eq, pow_add, phi_sq, phi'_sq]; ring

end

```

피보나치 함수에 대한 귀납 증명이 꼭 이런 형태일 필요는 없습니다.
아래에는 연속한 피보나치 수가 서로소(coprime)라는 `Mathlib`의 증명을 재현해 두었습니다.

```
theorem fib_coprime_fib_succ (n : ℕ) : Nat.Coprime (fib n) (fib (n + 1)) := by
 induction n with
 | zero => simp
 | succ n ih =>
 simp only [fib, Nat.coprime_add_self_right]
 exact ih.symm

```

Lean의 계산적 해석(computational interpretation)을 사용하면
피보나치 수를 실제로 계산할 수 있습니다.

```
#eval fib 6
#eval List.range 20 |>.map fib

```

직접적인 `fib` 구현은 계산적으로 비효율적입니다.
실제로 실행 시간은 인자(argument)에 대해 지수적(exponential)입니다.
(왜 그런지 생각해 보세요.)
Lean에서는 다음과 같은 꼬리 재귀(tail-recursive) 버전을 구현할 수 있고,
그 실행 시간이 `n`에 선형(linear)임을 기대할 수 있으며,
동시에 이것이 같은 함수를 계산한다는 것도 증명할 수 있습니다.

```
def fib' (n : Nat) : Nat :=
 aux n 0 1
where aux
 | 0, x, _ => x
 | n+1, x, y => aux n y (x + y)

theorem fib'.aux_eq (m n : ℕ) : fib'.aux n (fib m) (fib (m + 1)) = fib (n + m) := by
 induction n generalizing m with
 | zero => simp [fib'.aux]
 | succ n ih => rw [fib'.aux, ←fib_add_two, ih, add_assoc, add_comm 1]

theorem fib'_eq_fib : fib' = fib := by
 ext n
 erw [fib', fib'.aux_eq 0 n]; rfl

#eval fib' 10000

```

`fib'.aux_eq`의 증명에 있는 `generalizing` 키워드에 주목하세요.
이는 귀납 가설 앞에 `∀ m`을 삽입하여,
귀납 단계에서 `m`이 다른 값도 가질 수 있게 합니다.
이 경우 귀납 단계에서 그 한정자를 `m + 1`에 대해 인스턴스화해야 한다는 것을,
증명을 따라가며 확인해 볼 수 있습니다.

또 `rw` 대신 `erw`(extended rewrite)를 사용한 점에도 주목하세요.
목표를 `fib'.aux_eq`로 재작성하려면,
`fib 0`, `fib 1`을 각각 `0`, `1`로 축약해야 하기 때문입니다.
`erw`는 정의를 펼쳐 매개변수(parameters)를 맞추는 데 있어 `rw`보다 더 공격적입니다.
항상 좋은 것은 아니며,
경우에 따라 시간을 많이 낭비할 수 있으므로 아껴 쓰는 것이 좋습니다.

다음은 `Mathlib`에 있는 또 다른 항등식의 증명에서
`generalizing` 키워드가 사용되는 예입니다.
비형식적 증명은 ProofWiki에서 찾을 수 있습니다.
여기서는 형식적 증명의 두 가지 버전을 제공합니다.

```
theorem fib_add (m n : ℕ) : fib (m + n + 1) = fib m * fib n + fib (m + 1) * fib (n + 1) := by
 induction n generalizing m with
 | zero => simp
 | succ n ih =>
 specialize ih (m + 1)
 rw [add_assoc m 1 n, add_comm 1 n] at ih
 simp only [fib_add_two, Nat.succ_eq_add_one, ih]
 ring

theorem fib_add' : ∀ m n, fib (m + n + 1) = fib m * fib n + fib (m + 1) * fib (n + 1)
 | _, 0 => by simp
 | m, n + 1 => by
 have := fib_add' (m + 1) n
 rw [add_assoc m 1 n, add_comm 1 n] at this
 simp only [fib_add_two, Nat.succ_eq_add_one, this]
 ring

```

연습문제로 `fib_add`를 사용해 다음을 증명해 보세요.

```
example (n : ℕ): (fib n) ^ 2 + (fib (n + 1)) ^ 2 = fib (2 * n + 1) := by sorry

```

Lean의 재귀 함수 정의 메커니즘은 충분히 유연해서,
인자들의 복잡도(complexity)가 어떤 잘기초된 척도(well-founded measure)에 따라 감소하기만 하면
임의의 재귀 호출(arbitrary recursive call)도 허용합니다.
다음 예제에서는 `n ≠ 1`인 모든 자연수 `n`이 소인수를 가진다는 것을 보입니다.
이는 `n`이 `0`이 아니고 소수가 아니면,
더 작은 약수(divisor)를 가진다는 사실을 사용한 것입니다.
(`Nat` 네임스페이스에 같은 이름의 정리가 있다는 것도 확인할 수 있지만,
거기서는 우리가 여기서 제시하는 것과는 다른 증명을 사용합니다.)

```
#check (@Nat.not_prime_iff_exists_dvd_lt :
 ∀ {n : ℕ}, 2 ≤ n → (¬Nat.Prime n ↔ ∃ m, m ∣ n ∧ 2 ≤ m ∧ m < n))

theorem ne_one_iff_exists_prime_dvd : ∀ {n}, n ≠ 1 ↔ ∃ p : ℕ, p.Prime ∧ p ∣ n
 | 0 => by simpa using Exists.intro 2 Nat.prime_two
 | 1 => by simp [Nat.not_prime_one]
 | n + 2 => by
 have hn : n+2 ≠ 1 := by omega
 simp only [Ne, not_false_iff, true_iff, hn]
 by_cases h : Nat.Prime (n + 2)
 · use n+2, h
 · have : 2 ≤ n + 2 := by omega
 rw [Nat.not_prime_iff_exists_dvd_lt this] at h
 rcases h with ⟨m, mdvdn, mge2, -⟩
 have : m ≠ 1 := by omega
 rw [ne_one_iff_exists_prime_dvd] at this
 rcases this with ⟨p, primep, pdvdm⟩
 use p, primep
 exact pdvdm.trans mdvdn

```

`rw [ne_one_iff_exists_prime_dvd] at this` 줄은 마치 마술처럼 보입니다.
우리가 지금 증명하고 있는 바로 그 정리를,
그 증명 안에서 다시 사용하고 있기 때문입니다.
이것이 가능한 이유는,
귀납 호출이 `m`에 대해 인스턴스화되고,
현재 경우가 `n + 2`이며,
문맥(context)에 `m < n + 2`가 있기 때문입니다.
Lean은 이 가설을 이용해 귀납이 잘기초됨(well-founded) 을 보여 줄 수 있습니다.
Lean은 무엇이 감소하는지 꽤 잘 알아내며,
이 경우에는 정리의 진술에 등장하는 `n`과 less-than 관계가 분명합니다.
더 복잡한 경우에는,
Lean이 이 정보를 명시적으로 받도록 하는 메커니즘도 제공합니다.
Lean Reference Manual의 well-founded recursion 절을 참고하면 됩니다.

때로는 증명 중에,
자연수 `n`이 `0`인지 후속수(successor)인지에 따라 경우를 나누고 싶지만,
후속수 경우에서 귀납 가설은 필요하지 않을 수 있습니다.
이때는 `cases`, `rcases` 전술을 사용할 수 있습니다.

```
theorem zero_lt_of_mul_eq_one (m n : ℕ) : n * m = 1 → 0 < n ∧ 0 < m := by
 cases n <;> cases m <;> simp

example (m n : ℕ) : n*m = 1 → 0 < n ∧ 0 < m := by
 rcases m with (_ | m); simp
 rcases n with (_ | n) <;> simp

```

이 역시 유용한 요령입니다.
자연수 `n`에 대한 정리에서 `0`인 경우가 쉬운 경우가 많습니다.
그때 `cases`로 `0`인 경우를 먼저 처리하면,
남는 것은 원래 목표에서 `n`이 `n + 1`로 바뀐 경우가 됩니다.


# 6. 이산수학(Discrete Mathematics)

*이산수학(Discrete Mathematics)* 은 유한 집합(finite set), 유한 객체(finite object), 유한 구조(finite structure)를 연구하는 분야입니다.
우리는 유한 집합의 원소 개수를 셀 수 있고,
그 원소들 위에서 유한 합(finite sum)이나 유한 곱(finite product)을 계산할 수 있으며,
최대값(maximum)과 최소값(minimum)도 구할 수 있습니다.
또 특정 생성 함수(generating function)를 유한 번 적용해 생성되는 객체를 연구할 수 있고,
구조적 재귀(structural recursion)로 함수를 정의하며,
구조적 귀납(structural induction)으로 정리를 증명할 수 있습니다.
이 장에서는 이런 작업을 지원하는 Mathlib의 일부를 설명합니다.

## 6.1. 유한 집합과 유한 타입(Finsets and Fintypes)

Mathlib에서 유한 집합과 유한 타입을 다루는 일은,
라이브러리가 이를 처리하는 여러 방식을 제공하기 때문에 다소 혼란스러울 수 있습니다.
이 절에서는 그중 가장 흔한 것들을 살펴봅니다.

우리는 이미 [5.2절](C05_Elementary_Number_Theory.html#section-induction-and-recursion)과
[5.3절](C05_Elementary_Number_Theory.html#section-infinitely-many-primes)에서 `Finset` 타입을 보았습니다.
이름이 말해 주듯,
`Finset α` 타입의 원소는 `α` 타입의 원소들로 이루어진 유한 집합입니다.
이들을 “finset”이라고 부르겠습니다.
`Finset` 데이터 타입(data type)은 계산적 해석(computational interpretation)을 갖도록 설계되어 있어서,
`Finset α`의 많은 기본 연산은 `α`에 대해 결정 가능한 동등성(decidable equality)을 가정합니다.
이는 `a : α`가 finset `s`의 원소인지 검사하는 알고리즘이 있음을 보장합니다.

```
section
variable {α : Type*} [DecidableEq α] (a : α) (s t : Finset α)

#check a ∈ s
#check s ∩ t

end

```

`[DecidableEq α]` 선언을 지우면,
Lean은 `#check s ∩ t` 줄에서 불평할 것입니다.
교집합(intersection)을 계산할 수 없기 때문입니다.
하지만 실제로 계산 가능한 데이터 타입은 대부분 결정 가능한 동등성을 갖습니다.
또 `Classical` 네임스페이스(namespace)를 열고 `noncomputable section`을 선언하여
고전적으로(classically) 작업하면,
아무 타입의 원소로 이루어진 finset에 대해서도 추론할 수 있습니다.

Finset은 집합(set)이 지원하는 대부분의 집합론적 연산을 지원합니다.

```
open Finset

variable (a b c : Finset ℕ)
variable (n : ℕ)

#check a ∩ b
#check a ∪ b
#check a \ b
#check (∅ : Finset ℕ)

example : a ∩ (b ∪ c) = (a ∩ b) ∪ (a ∩ c) := by
 ext x; simp only [mem_inter, mem_union]; tauto

example : a ∩ (b ∪ c) = (a ∩ b) ∪ (a ∩ c) := by rw [inter_union_distrib_left]

```

여기서는 `Finset` 네임스페이스를 열었는데,
finset에 특화된 정리들이 그 안에 들어 있기 때문입니다.
마지막 예제를 한 단계씩 따라가 보면,
`ext` 다음에 `simp`를 적용했을 때 항등식(identity)이 명제 논리(propositional logic)의 문제로 환원되는 것을 볼 수 있습니다.
연습문제로 [4장](C04_Sets_and_Functions.html#sets-and-functions)의 집합 항등식 몇 가지를
finset으로 옮겨서 증명해 보아도 좋습니다.

우리는 이미 `Finset.range n`이라는 표기법을 보았습니다.
이는 유한 집합 \(\{ 0, 1, \ldots, n-1 \}\)을 뜻합니다.
`Finset`은 원소를 나열(enumerate)하여 유한 집합을 정의하는 것도 허용합니다.

```
#check ({0, 2, 5} : Finset Nat)

def example1 : Finset ℕ := {0, 1, 2}

```

이렇게 제시된 집합에서 원소의 순서(order)와 중복(duplicate)이 중요하지 않다는 것을
Lean에게 인식시키는 방법은 여러 가지가 있습니다.

```
example : ({0, 1, 2} : Finset ℕ) = {1, 2, 0} := by decide

example : ({0, 1, 2} : Finset ℕ) = {0, 1, 1, 2} := by decide

example : ({0, 1} : Finset ℕ) = {1, 0} := by rw [Finset.pair_comm]

example (x : Nat) : ({x, x} : Finset ℕ) = {x} := by simp

example (x y z : Nat) : ({x, y, z, y, z, x} : Finset ℕ) = {x, y, z} := by
 ext i; simp [or_comm, or_assoc, or_left_comm]

example (x y z : Nat) : ({x, y, z, y, z, x} : Finset ℕ) = {x, y, z} := by
 ext i; simp; tauto

```

`insert`를 사용해 `Finset`에 원소 하나를 추가할 수 있고,
`Finset.erase`로 원소 하나를 삭제할 수 있습니다.
`erase`는 `Finset` 네임스페이스 안에 있지만,
`insert`는 루트(root) 네임스페이스에 있다는 점에 주의하세요.

```
example (s : Finset ℕ) (a : ℕ) (h : a ∉ s) : (insert a s |>.erase a) = s :=
 Finset.erase_insert h

example (s : Finset ℕ) (a : ℕ) (h : a ∈ s) : insert a (s.erase a) = s :=
 Finset.insert_erase h

```

사실 `{0, 1, 2}`는 `insert 0 (insert 1 (singleton 2))`에 대한 표기법(notation)일 뿐입니다.

```
set_option pp.notation false in
#check ({0, 1, 2} : Finset ℕ)

```

finset `s`와 술어(predicate) `P`가 주어지면,
조건 제시 표기(set-builder notation) `{x ∈ s | P x}`를 사용해
`P`를 만족하는 `s`의 원소들로 이루어진 집합을 정의할 수 있습니다.
이는 `Finset.filter P s`의 표기이며,
`s.filter P`로도 쓸 수 있습니다.

```
example : {m ∈ range n | Even m} = (range n).filter Even := rfl
example : {m ∈ range n | Even m ∧ m ≠ 3} = (range n).filter (fun m ↦ Even m ∧ m ≠ 3) := rfl

example : {m ∈ range 10 | Even m} = {0, 2, 4, 6, 8} := by decide

```

Mathlib은 함수 아래의 finset의 상(image)도 다시 finset이라는 것을 알고 있습니다.

```
#check (range 5).image (fun x ↦ x * 2)

example : (range 5).image (fun x ↦ x * 2) = {x ∈ range 10 | Even x} := by decide

```

Lean은 두 finset의 데카르트 곱(cartesian product) `s ×ˢ t`도 finset이고,
finset의 멱집합(powerset)도 finset이라는 것을 알고 있습니다.
(`s ×ˢ t` 표기법은 집합(set)에도 사용할 수 있습니다.)

```
#check s ×ˢ t
#check s.powerset

```

finset의 원소들에 대한 연산을 정의하는 것은 까다롭습니다.
그런 정의는 원소를 나열한 순서(order)에 의존하지 않아야 하기 때문입니다.
물론 기존 연산을 조합(composition)해서 함수를 정의할 수는 있습니다.
또 다른 방법은 `Finset.fold`를 사용해 원소들에 이항 연산(binary operation)을 접는(fold) 것입니다.
단, 그 연산이 결합적(associative)이고 가환적(commutative)이어야 합니다.
그래야 결과가 연산 적용 순서와 무관해집니다.
유한 합, 유한 곱, 유한 합집합은 모두 이런 식으로 정의됩니다.
마지막 예제에서 `biUnion`은 “유계 색인 합집합(bounded indexed union)”을 뜻합니다.
일반적인 수학 표기법으로는 \(\bigcup_{i ∈ s} g(i)\)라고 씁니다.

```
#check Finset.fold

def f (n : ℕ) : Int := (↑n)^2

#check (range 5).fold (fun x y : Int ↦ x + y) 0 f
#eval (range 5).fold (fun x y : Int ↦ x + y) 0 f

#check ∑ i ∈ range 5, i^2
#check ∏ i ∈ range 5, i + 1

variable (g : Nat → Finset Int)

#check (range 5).biUnion g

```

finset에 대한 자연스러운 귀납 원리(induction principle)도 있습니다.
모든 finset이 어떤 성질(property)을 가진다는 것을 보이려면,
공집합이 그 성질을 갖고,
finset에 새 원소 하나를 추가할 때도 성질이 보존됨을 보이면 됩니다.
(다음 예제의 귀납 단계에서 `@insert`의 `@` 기호가 필요한 이유는,
암묵적(implicit)으로 표시된 매개변수 `a`, `s`에 이름을 붙이기 위해서입니다.)

```
#check Finset.induction

example {α : Type*} [DecidableEq α] (f : α → ℕ) (s : Finset α) (h : ∀ x ∈ s, f x ≠ 0) :
 ∏ x ∈ s, f x ≠ 0 := by
 induction s using Finset.induction_on with
 | empty => simp
 | @insert a s anins ih =>
 rw [prod_insert anins]
 apply mul_ne_zero
 · apply h; apply mem_insert_self
 apply ih
 intros x xs
 exact h x (mem_insert_of_mem xs)

```

finset `s`에 대해 `Finset.Nonempty s`는 `∃ x, x ∈ s`로 정의됩니다.
고전적 선택(classical choice)을 사용하면 비어 있지 않은 finset에서 원소 하나를 고를 수 있습니다.
비슷하게,
라이브러리는 `Finset.toList s`를 정의해 두었는데,
이는 선택 공리를 사용해 `s`의 원소들을 어떤 순서로든 뽑아 리스트(list)로 만듭니다.

```
noncomputable example (s : Finset ℕ) (h : s.Nonempty) : ℕ := Classical.choose h

example (s : Finset ℕ) (h : s.Nonempty) : Classical.choose h ∈ s := Classical.choose_spec h

noncomputable example (s : Finset ℕ) : List ℕ := s.toList

example (s : Finset ℕ) (a : ℕ) : a ∈ s.toList ↔ a ∈ s := mem_toList

```

선형 순서(linear order)의 원소들로 이루어진 finset에 대해서는
`Finset.min`, `Finset.max`를 사용해 최소 원소(minimum element)와 최대 원소(maximum element)를 고를 수 있고,
격자(lattice)의 원소들로 이루어진 finset에 대해서는 `Finset.inf`, `Finset.sup`를 사용할 수 있습니다.
하지만 한 가지 문제가 있습니다.
공집합 finset의 최소 원소는 무엇이어야 할까요?
아래 함수들의 프라임 버전(primed version)은 finset이 비어 있지 않다는 전제(precondition)를 추가한다는 것을 확인할 수 있습니다.
프라임이 없는 `Finset.min`, `Finset.max`는
공집합인 경우를 처리하기 위해 출력 타입(output type)에 각각 위원소(top element) 또는 아래원소(bottom element)를 추가합니다.
마찬가지로 `Finset.inf`, `Finset.sup`의 프라임 없는 버전은
격자가 각각 위원소 또는 아래원소를 갖는다고 가정합니다.

```
#check Finset.min
#check Finset.min'
#check Finset.max
#check Finset.max'
#check Finset.inf
#check Finset.inf'
#check Finset.sup
#check Finset.sup'

example : Finset.Nonempty {2, 6, 7} := ⟨6, by trivial⟩
example : Finset.min' {2, 6, 7} ⟨6, by trivial⟩ = 2 := by trivial

```

모든 finset `s`는 유한 기수(cardinality) `Finset.card s`를 가지며,
`Finset` 네임스페이스가 열려 있을 때는 `#s`라고 쓸 수 있습니다.

```
#check Finset.card

#eval (range 5).card

example (s : Finset ℕ) : s.card = #s := by rfl

example (s : Finset ℕ) : s.card = ∑ i ∈ s, 1 := by rw [card_eq_sum_ones]

example (s : Finset ℕ) : s.card = ∑ i ∈ s, 1 := by simp

```

다음 절은 바로 이 기수(cardinality)에 대한 추론을 다룹니다.

수학을 형식화할 때는,
정의와 정리를 집합(set)으로 표현할지 타입(type)으로 표현할지 선택해야 하는 경우가 많습니다.
타입을 쓰면 표기와 증명이 단순해지는 경우가 많지만,
타입의 부분집합(subset)을 쓰는 편이 더 유연할 때도 있습니다.
finset의 타입 기반 대응물(type-based analogue)은 *유한 타입(fintype)* 입니다.
즉 어떤 `α`에 대해 `Fintype α`인 구조를 말합니다.
정의상 fintype은 단순히 모든 원소를 포함하는 finset `univ`를 함께 가진 데이터 타입입니다.

```
variable {α : Type*} [Fintype α]

example : ∀ x : α, x ∈ Finset.univ := by
 intro x; exact mem_univ x

```

`Fintype.card α`는 대응하는 finset의 기수와 같습니다.

```
example : Fintype.card α = (Finset.univ : Finset α).card := rfl

```

우리는 이미 fintype의 전형적인 예를 하나 보았습니다.
각 `n`에 대한 타입 `Fin n`입니다.
Lean은 fintype이 곱(product) 같은 연산 아래 닫혀 있다는 것도 인식합니다.

```
example : Fintype.card (Fin 5) = 5 := by simp
example : Fintype.card ((Fin 5) × (Fin 3)) = 15 := by simp

```

`Finset α`의 원소 `s`는 타입 `(↑s : Finset α)`로 강제 형변환(coerce)될 수 있습니다.
이는 `α`의 원소 가운데 `s`에 속하는 것들로 이루어진 부분타입(subtype)입니다.

```
variable (s : Finset ℕ)

example : (↑s : Type) = {x : ℕ // x ∈ s} := rfl
example : Fintype.card ↑s = s.card := by simp

```

Lean과 Mathlib은 *타입 클래스 추론(type class inference)* 을 사용해
fintype에 추가된 구조,
즉 모든 원소를 담는 보편 유한집합(universal finset)을 추적합니다.
다시 말해,
fintype은 그 추가 데이터를 갖춘 대수적 구조(algebraic structure)라고 생각할 수 있습니다.
[7장](C07_Structures.html#structures)에서 이것이 어떻게 작동하는지 설명합니다.

## 6.2. 계수 논법(Counting Arguments)

무언가를 세는 기술은 조합론(combinatorics)의 핵심입니다.
Mathlib에는 finset의 원소 개수를 세는 여러 기본 항등식이 들어 있습니다.

```
open Finset

variable {α β : Type*} [DecidableEq α] [DecidableEq β] (s t : Finset α) (f : α → β)

example : #(s ×ˢ t) = #s * #t := by rw [card_product]
example : #(s ×ˢ t) = #s * #t := by simp

example : #(s ∪ t) = #s + #t - #(s ∩ t) := by rw [card_union]

example (h : Disjoint s t) : #(s ∪ t) = #s + #t := by rw [card_union_of_disjoint h]
example (h : Disjoint s t) : #(s ∪ t) = #s + #t := by simp [h]

example (h : Function.Injective f) : #(s.image f) = #s := by rw [card_image_of_injective _ h]

example (h : Set.InjOn f s) : #(s.image f) = #s := by rw [card_image_of_injOn h]

```

`Finset` 네임스페이스를 열면 `s.card` 대신 `#s` 표기법을 쓸 수 있고,
`card_union` 같은 이름도 짧게 사용할 수 있습니다.

Mathlib은 fintype의 원소 개수도 셀 수 있습니다.

```
open Fintype

variable {α β : Type*} [Fintype α] [Fintype β]

example : card (α × β) = card α * card β := by simp

example : card (α ⊕ β) = card α + card β := by simp

example (n : ℕ) : card (Fin n → α) = (card α)^n := by simp

variable {n : ℕ} {γ : Fin n → Type*} [∀ i, Fintype (γ i)]

example : card ((i : Fin n) → γ i) = ∏ i, card (γ i) := by simp

example : card (Σ i, γ i) = ∑ i, card (γ i) := by simp

```

`Fintype` 네임스페이스를 열지 않으면,
`card` 대신 `Fintype.card`를 써야 합니다.

다음은 finset의 기수를 계산하는 예입니다.
`range n`과,
`n`보다 큰 양만큼 평행이동한 `range n`의 사본의 합집합(union)을 생각해 봅시다.
계산을 위해서는 두 집합이 서로소(disjoint)라는 것을 보여야 합니다.
증명의 첫 줄은
`Disjoint (range n) (image (fun i ↦ m + i) (range n))`
이라는 부가 조건(side condition)을 만들고,
그것은 증명 끝에서 해결됩니다.
`Disjoint` 술어는 너무 일반적이라 바로 쓰기 어렵지만,
정리 `disjoint_iff_ne`가 이를 쓸 만한 형태로 바꾸어 줍니다.

```
#check Disjoint

example (m n : ℕ) (h : m ≥ n) :
 card (range n ∪ (range n).image (fun i ↦ m + i)) = 2 * n := by
 rw [card_union_of_disjoint, card_range, card_image_of_injective, card_range]; omega
 . apply add_right_injective
 . simp [disjoint_iff_ne]; omega

```

이 절 내내 `omega`는 산술 계산(arithmetic calculation)과 부등식(inequality)을 처리하는 데 핵심 도구(workhorse)가 됩니다.

조금 더 흥미로운 예를 봅시다.
\(\{0, \ldots, n\} × \{0, \ldots, n\}\)의 부분집합 가운데,
\(i < j\)를 만족하는 쌍 \((i, j)\)들만 모아 놓은 것을 생각합시다.
이를 좌표평면(coordinate plane)의 격자점(lattice point)으로 생각하면,
이들은 꼭짓점이 \((0,0)\), \((n,n)\)인 정사각형(square)의 위쪽 삼각형(upper triangle)을 이루되,
대각선(diagonal)은 제외한 것입니다.
전체 정사각형의 기수는 \((n + 1)^2\)이고,
대각선의 크기를 빼서 반으로 나누면
삼각형의 기수가 \(n (n + 1) / 2\)임을 알 수 있습니다.

또 다른 방법으로는,
삼각형의 각 행(row)의 크기가 `0, 1, ..., n`이라는 점을 이용할 수도 있습니다.
그러면 기수는 처음 `n`개의 자연수의 합이 됩니다.
아래 증명의 첫 번째 `have`는 삼각형을 행들의 합집합으로 기술합니다.
여기서 `j`번째 행은 `0, 1, ..., j - 1`을 `j`와 짝지은 것입니다.
증명에서 `(., j)` 표기법은 함수 `fun i ↦ (i, j)`를 뜻합니다.
나머지는 finset 기수에 대한 계산일 뿐입니다.

```
def triangle (n : ℕ) : Finset (ℕ × ℕ) := {p ∈ range (n+1) ×ˢ range (n+1) | p.1 < p.2}

example (n : ℕ) : #(triangle n) = (n + 1) * n / 2 := by
 have : triangle n = (range (n+1)).biUnion (fun j ↦ (range j).image (., j)) := by
 ext p
 simp only [triangle, mem_filter, mem_product, mem_range, mem_biUnion, mem_image]
 constructor
 . rintro ⟨⟨hp1, hp2⟩, hp3⟩
 use p.2, hp2, p.1, hp3
 . rintro ⟨p1, hp1, p2, hp2, rfl⟩
 omega
 rw [this, card_biUnion]; swap
 · -- 먼저 서로소(disjointness) 조건을 처리한다.
 intro x _ y _ xney
 simp [disjoint_iff_ne, xney]
 -- 계산을 계속한다.
 transitivity (∑ i ∈ range (n + 1), i)
 · congr; ext i
 rw [card_image_of_injective, card_range]
 intros i1 i2; simp
 rw [sum_range_id]; rfl

```

다음 변형은 finset 대신 fintype으로 같은 계산을 합니다.
타입 `α ≃ β`는 `α`와 `β` 사이의 동치(equivalence) 타입으로,
정방향 사상(forward map), 역방향 사상(backward map),
그리고 둘이 서로 역함수(inverse)임을 보이는 증명들로 이루어집니다.
아래 증명의 첫 번째 `have`는
`triangle n`이 `i : Fin (n + 1)`에 대해 `Fin i`들의 분리합(disjoint union)과 동치임을 보여 줍니다.
흥미롭게도 정방향 함수와 역방향 함수는 명시적으로 쓰지 않고,
전술(tactic)을 사용해 구성됩니다.
이 함수들은 단지 데이터와 정보를 옮기기만 하므로,
`rfl`이 서로 역이라는 것을 증명해 줍니다.

그 다음 `rw [←Fintype.card_coe]`는 `#(triangle n)`을
부분타입(subtype) `{ x // x ∈ triangle n }`의 기수로 바꾸고,
나머지는 계산입니다.

```
example (n : ℕ) : #(triangle n) = (n + 1) * n / 2 := by
 have : triangle n ≃ Σ i : Fin (n + 1), Fin i.val :=
 { toFun := by
 rintro ⟨⟨i, j⟩, hp⟩
 simp [triangle] at hp
 exact ⟨⟨j, hp.1.2⟩, ⟨i, hp.2⟩⟩
 invFun := by
 rintro ⟨i, j⟩
 use ⟨j, i⟩
 simp [triangle]
 exact j.isLt.trans i.isLt
 left_inv := by intro i; rfl
 right_inv := by intro i; rfl }
 rw [←Fintype.card_coe]
 trans; apply (Fintype.card_congr this)
 rw [Fintype.card_sigma, sum_fin_eq_sum_range]
 convert Finset.sum_range_id (n + 1)
 simp_all

```

또 다른 접근도 있습니다.
아래 증명의 첫 줄은 문제를
`2 * #(triangle n) = (n + 1) * n`을 보이는 것으로 바꿉니다.
이는 삼각형 두 개가 정확히 직사각형(rectangle) `range n ×ˢ range (n + 1)`을 채운다는 것을 보이면 됩니다.
연습으로 계산의 각 단계를 채워 보세요.
풀이에서는 마지막 전 단계에서 `omega`를 광범위하게 사용하지만,
아쉽게도 상당 부분은 손으로 처리해야 합니다.

```
example (n : ℕ) : #(triangle n) = (n + 1) * n / 2 := by
 apply Nat.eq_div_of_mul_eq_right (by norm_num)
 let turn (p : ℕ × ℕ) : ℕ × ℕ := (n - 1 - p.1, n - p.2)
 calc 2 * #(triangle n)
 = #(triangle n) + #(triangle n) := by
 sorry
 _ = #(triangle n) + #(triangle n |>.image turn) := by
 sorry
 _ = #(range n ×ˢ range (n + 1)) := by
 sorry
 _ = (n + 1) * n := by
 sorry

```

`triangle`의 정의에서 `n`을 `n + 1`로 바꾸고 `<`를 `≤`로 바꾸면,
아래로 평행이동한 같은 삼각형이 된다는 것을 확인할 수 있습니다.
다음 연습문제는 이 사실을 사용해 두 삼각형의 크기가 같음을 보이도록 묻습니다.

```
def triangle' (n : ℕ) : Finset (ℕ × ℕ) := {p ∈ range n ×ˢ range n | p.1 ≤ p.2}

example (n : ℕ) : #(triangle' n) = #(triangle n) := by sorry

```

이 절의 마지막으로,
2023년 *Lean for the Curious Mathematician*에서 Bhavik Mehta가 진행한
조합론 튜토리얼의 예제와 연습문제를 하나씩 보겠습니다.
정점 집합(vertex set) `s`, `t`를 갖는 이분 그래프(bipartite graph)가 있다고 합시다.
각 `a ∈ s`에서 나가는 간선(edge)이 적어도 세 개 있고,
각 `b ∈ t`로 들어오는 간선은 많아야 한 개라고 가정합니다.
그러면 전체 간선 수는 `s`의 기수의 세 배 이상이고,
동시에 `t`의 기수 이하입니다.
따라서 `s`의 기수의 세 배는 `t`의 기수 이하라는 결론이 나옵니다.
다음 정리는 이 논증을 구현한 것입니다.
여기서는 관계(relation) `r`이 그래프의 간선을 나타냅니다.
증명은 우아한 계산입니다.

```
open Classical
variable (s t : Finset Nat) (a b : Nat)

theorem doubleCounting {α β : Type*} (s : Finset α) (t : Finset β)
 (r : α → β → Prop)
 (h_left : ∀ a ∈ s, 3 ≤ #{b ∈ t | r a b})
 (h_right : ∀ b ∈ t, #{a ∈ s | r a b} ≤ 1) :
 3 * #(s) ≤ #(t) := by
 calc 3 * #(s)
 = ∑ a ∈ s, 3 := by simp [sum_const_nat, mul_comm]
 _ ≤ ∑ a ∈ s, #({b ∈ t | r a b}) := sum_le_sum h_left
 _ = ∑ a ∈ s, ∑ b ∈ t, if r a b then 1 else 0 := by simp
 _ = ∑ b ∈ t, ∑ a ∈ s, if r a b then 1 else 0 := sum_comm
 _ = ∑ b ∈ t, #({a ∈ s | r a b}) := by simp
 _ ≤ ∑ b ∈ t, 1 := sum_le_sum h_right
 _ ≤ #(t) := by simp

```

다음 연습문제도 Mehta의 튜토리얼에서 가져왔습니다.
`A`를 `range (2 * n)`의 부분집합이라고 하고,
그 원소 수가 `n + 1`개라고 합시다.
그러면 `A`는 연속한 정수(consecutive integer) 두 개를 포함할 수밖에 없고,
따라서 서로소인 두 원소도 포함합니다.
튜토리얼을 보면,
아래 사실을 증명하는 데 상당한 노력이 들어갔음을 볼 수 있습니다.
하지만 이제는 `omega`가 이를 자동으로 증명해 줍니다.

```
example (m k : ℕ) (h : m ≠ k) (h' : m / 2 = k / 2) : m = k + 1 ∨ k = m + 1 := by omega

```

Mehta의 연습문제 풀이에서는 비둘기집 원리(pigeonhole principle)를
`exists_lt_card_fiber_of_mul_lt_card_of_maps_to` 형태로 사용하여,
`A` 안에 서로 다른 두 원소 `m`, `k`가 있어서 `m / 2 = k / 2`임을 보입니다.
이 사실의 정당화를 완성한 뒤,
그것을 사용해 증명을 끝내 보세요.

```
example {n : ℕ} (A : Finset ℕ)
 (hA : #(A) = n + 1)
 (hA' : A ⊆ range (2 * n)) :
 ∃ m ∈ A, ∃ k ∈ A, Nat.Coprime m k := by
 have : ∃ t ∈ range n, 1 < #({u ∈ A | u / 2 = t}) := by
 apply exists_lt_card_fiber_of_mul_lt_card_of_maps_to
 · sorry
 · sorry
 rcases this with ⟨t, ht, ht'⟩
 simp only [one_lt_card, mem_filter] at ht'
 sorry

```

## 6.3. 귀납적으로 정의된 타입(Inductively Defined Types)

Lean의 기초는 귀납적 타입(inductive type)을 정의할 수 있게 해 줍니다.
즉 아래에서 위로(bottom up) 생성되는 인스턴스(instance)를 가진 데이터 타입입니다.
예를 들어 `α`의 원소들로 이루어진 리스트의 데이터 타입 `List α`는,
빈 리스트 `nil`에서 시작해
원소를 리스트의 앞(front)에 차례대로 붙여 생성됩니다.
아래에서는 빈 트리(empty tree)에서 시작하여,
기존 두 트리에 새 노드(node) 하나를 붙이는 방식으로 생성되는
이진 트리(binary tree) 타입 `BinTree`를 정의할 것입니다.

Lean에서는 가산 가지치기(countably branching)를 하는 well-founded tree처럼,
무한 객체(infinite object)를 가진 귀납적 타입도 정의할 수 있습니다.
그러나 유한한 귀납적 정의(finite inductive definition)는 이산수학에서 흔히 사용되며,
특히 컴퓨터 과학과 관련된 분야에서 중요합니다.
Lean은 이런 타입을 정의할 수단뿐 아니라,
귀납에 의한 증명(induction)과 재귀에 의한 정의(recursion)의 원리도 제공합니다.
예를 들어 데이터 타입 `List α`는 다음처럼 귀납적으로 정의됩니다.

```
namespace MyListSpace

inductive List (α : Type*) where
 | nil : List α
 | cons : α → List α → List α

end MyListSpace

```

이 귀납 정의는 `List α`의 모든 원소가
빈 리스트 `nil`이거나,
`a`가 `α`의 원소이고 `as`가 `α`의 원소들로 이루어진 리스트일 때
`cons a as` 꼴이라는 것을 말합니다.
생성자의 정식 이름은 `List.nil`, `List.cons`이지만,
`List` 네임스페이스를 열면 더 짧은 표기를 쓸 수 있습니다.
`List` 네임스페이스를 열지 않았더라도,
Lean이 리스트를 기대하는 곳에서는 `.nil`, `.cons a as`라고 쓰면
Lean이 자동으로 `List` 수식자(qualifier)를 붙여 줍니다.
이 절에서는 표준 라이브러리와의 충돌(conflict)을 피하기 위해,
`MyListSpace` 같은 별도 네임스페이스에 임시 정의(temporary definition)를 둡니다.
임시 네임스페이스 바깥에서는 다시 표준 라이브러리 정의를 사용합니다.

Lean은 `nil`에 대해 `[]`, `cons`에 대해 `::` 표기법을 정의해 두었고,
`[a, b, c]`를 `a :: b :: c :: []`로 쓸 수 있게 해 줍니다.
`append`와 `map` 함수는 다음처럼 재귀적으로 정의됩니다.

```
def append {α : Type*} : List α → List α → List α
 | [], bs => bs
 | a :: as, bs => a :: (append as bs)

def map {α β : Type*} (f : α → β) : List α → List β
 | [] => []
 | a :: as => f a :: map f as

#eval append [1, 2, 3] [4, 5, 6]
#eval map (fun n => n^2) [1, 2, 3, 4, 5]

```

기저(base) 경우와 재귀(recursive) 경우가 각각 하나씩 있다는 점에 주목하세요.
각 경우에서 두 정의 절(defining clause)은 정의적으로 성립합니다.

```
theorem nil_append {α : Type*} (as : List α) : append [] as = as := rfl

theorem cons_append {α : Type*} (a : α) (as : List α) (bs : List α) :
 append (a :: as) bs = a :: (append as bs) := rfl

theorem map_nil {α β : Type*} (f : α → β) : map f [] = [] := rfl

theorem map_cons {α β : Type*} (f : α → β) (a : α) (as : List α) :
 map f (a :: as) = f a :: map f as := rfl

```

함수 `append`, `map`은 사실 표준 라이브러리에 이미 정의되어 있으며,
`append as bs`는 `as ++ bs`라고 쓸 수 있습니다.

Lean은 정의의 구조를 따라 귀납 증명을 쓰는 것도 허용합니다.

```
variable {α β γ : Type*}
variable (as bs cs : List α)
variable (a b c : α)

open List

theorem append_nil : ∀ as : List α, as ++ [] = as
 | [] => rfl
 | a :: as => by rw [cons_append, append_nil as]

theorem map_map (f : α → β) (g : β → γ) :
 ∀ as : List α, map g (map f as) = map (g ∘ f) as
 | [] => rfl
 | a :: as => by rw [map_cons, map_cons, map_cons, map_map f g as]; rfl

```

물론 `induction'` 전술을 써도 됩니다.

이 정리들은 물론 표준 라이브러리에도 이미 있습니다.
연습문제로,
표준 `List.reverse`와 충돌하지 않도록 `MyListSpace3` 네임스페이스 안에
리스트를 뒤집는 함수 `reverse`를 정의해 보세요.
`#eval reverse [1, 2, 3, 4, 5]`로 테스트할 수 있습니다.
가장 직접적인 `reverse` 정의는 이차 시간(quadratic time)이 걸리지만,
지금은 괜찮습니다.
표준 라이브러리의 `List.reverse` 정의로 이동해 보면 선형 시간(linear-time) 구현을 볼 수 있습니다.
또 `reverse (as ++ bs) = reverse bs ++ reverse as`와
`reverse (reverse as) = as`를 증명해 보세요.
`cons_append`, `append_assoc`를 사용할 수 있지만,
보조 보조정리(auxiliary lemma)를 스스로 찾아 증명해야 할 수도 있습니다.

```
def reverse : List α → List α := sorry

theorem reverse_append (as bs : List α) : reverse (as ++ bs) = reverse bs ++ reverse as := by
 sorry

theorem reverse_reverse (as : List α) : reverse (reverse as) = as := by sorry

```

또 다른 예로,
다음 이진 트리(binary tree)의 귀납적 정의와,
이진 트리의 크기(size)와 깊이(depth)를 계산하는 함수를 생각해 봅시다.

```
inductive BinTree where
 | empty : BinTree
 | node : BinTree → BinTree → BinTree

namespace BinTree

def size : BinTree → ℕ
 | empty => 0
 | node l r => size l + size r + 1

def depth : BinTree → ℕ
 | empty => 0
 | node l r => max (depth l) (depth r) + 1

```

빈 이진 트리(empty binary tree)를 크기 `0`, 깊이 `0`의 이진 트리로 세는 것이 편리합니다.
문헌에서는 이 데이터 타입을 *확장 이진 트리(extended binary tree)* 라고 부르기도 합니다.
빈 트리를 포함시키면,
예를 들어 `node empty (node empty empty)`처럼,
루트(root) 노드 하나에 왼쪽은 빈 부분트리(empty subtree), 오른쪽은 단일 노드 부분트리를 갖는 트리를 정의할 수 있습니다.

다음은 크기와 깊이를 연결하는 중요한 부등식(inequality)입니다.

```
theorem size_le : ∀ t : BinTree, size t ≤ 2^depth t - 1
 | empty => Nat.zero_le _
 | node l r => by
 simp only [depth, size]
 calc l.size + r.size + 1
 ≤ (2^l.depth - 1) + (2^r.depth - 1) + 1 := by
 gcongr <;> apply size_le
 _ ≤ (2 ^ max l.depth r.depth - 1) + (2 ^ max l.depth r.depth - 1) + 1 := by
 gcongr <;> simp
 _ ≤ 2 ^ (max l.depth r.depth + 1) - 1 := by
 have : 0 < 2 ^ max l.depth r.depth := by simp
 omega

```

다음 부등식은 이것보다 다소 쉽습니다.
증명을 앞 정리처럼 귀납적으로 한다면,
`:= by`를 지워야 한다는 점을 기억하세요.

```
theorem depth_le_size : ∀ t : BinTree, depth t ≤ size t := by sorry

```

또한 이진 트리의 왼쪽 부분트리와 오른쪽 부분트리를 재귀적으로 뒤바꾸는
`flip` 연산도 정의해 보세요.

```
def flip : BinTree → BinTree := sorry

```

올바르게 정의했다면,
다음 증명은 `rfl`이어야 합니다.

```
example: flip (node (node empty (node empty empty)) (node empty empty)) =
 node (node empty empty) (node (node empty empty) empty) := sorry

```

다음도 증명해 보세요.

```
theorem size_flip : ∀ t, size (flip t) = size t := by sorry

```

이 절의 마지막으로 형식 논리(formal logic)를 보겠습니다.
다음은 명제 공식(propositional formula)의 귀납적 정의입니다.

```
inductive PropForm : Type where
 | var (n : ℕ) : PropForm
 | fls : PropForm
 | conj (A B : PropForm) : PropForm
 | disj (A B : PropForm) : PropForm
 | impl (A B : PropForm) : PropForm

```

모든 명제 공식은 변수 `var n`,
상수 거짓 `fls`,
또는 `conj A B`, `disj A B`, `impl A B` 꼴의 복합 공식(compound formula)입니다.
보통 수학 표기법으로는 각각
\(p_n\), \(\bot\), \(A \wedge B\), \(A \vee B\), \(A \to B\)라고 씁니다.
다른 논리 연결사(propositional connective)도 이것들로 정의할 수 있습니다.
예를 들어 \(\neg A\)는 \(A \to \bot\),
\(A \leftrightarrow B\)는 \((A \to B) \wedge (B \to A)\)로 정의할 수 있습니다.

이제 명제 공식의 데이터 타입을 정의했으니,
변수들에 부울 진릿값(Boolean truth value)을 할당하는 함수 `v`에 대해
공식을 평가(evaluate)한다는 것이 무엇인지도 정의할 수 있습니다.

```
def eval : PropForm → (ℕ → Bool) → Bool
 | var n, v => v n
 | fls, _ => false
 | conj A B, v => A.eval v && B.eval v
 | disj A B, v => A.eval v || B.eval v
 | impl A B, v => ! A.eval v || B.eval v

```

다음 정의는 공식 안에 등장하는 변수들의 집합을 지정하고,
이어서 나오는 정리는 그 변수들에 대해 값이 일치하는 두 진리값 할당(truth assignment)에서
공식을 평가하면 같은 값을 얻는다는 것을 보여 줍니다.

```
def vars : PropForm → Finset ℕ
 | var n => {n}
 | fls => ∅
 | conj A B => A.vars ∪ B.vars
 | disj A B => A.vars ∪ B.vars
 | impl A B => A.vars ∪ B.vars

theorem eval_eq_eval : ∀ (A : PropForm) (v1 v2 : ℕ → Bool),
 (∀ n ∈ A.vars, v1 n = v2 n) → A.eval v1 = A.eval v2
 | var n, v1, v2, h => by simp_all [vars, eval, h]
 | fls, v1, v2, h => by simp_all [eval]
 | conj A B, v1, v2, h => by
 simp_all [vars, eval, eval_eq_eval A v1 v2, eval_eq_eval B v1 v2]
 | disj A B, v1, v2, h => by
 simp_all [vars, eval, eval_eq_eval A v1 v2, eval_eq_eval B v1 v2]
 | impl A B, v1, v2, h => by
 simp_all [vars, eval, eval_eq_eval A v1 v2, eval_eq_eval B v1 v2]

```

같은 패턴이 반복되는 것을 보고,
자동화(automation)를 조금 더 똑똑하게 사용할 수 있습니다.

```
theorem eval_eq_eval' (A : PropForm) (v1 v2 : ℕ → Bool) (h : ∀ n ∈ A.vars, v1 n = v2 n) :
 A.eval v1 = A.eval v2 := by
 cases A <;> simp_all [eval, vars, fun A => eval_eq_eval' A v1 v2]

```

함수 `subst A m C`는
공식 `A` 안의 변수 `var m`이 등장하는 모든 곳에 공식 `C`를 대입(substitute)한 결과를 나타냅니다.

```
def subst : PropForm → ℕ → PropForm → PropForm
 | var n, m, C => if n = m then C else var n
 | fls, _, _ => fls
 | conj A B, m, C => conj (A.subst m C) (B.subst m C)
 | disj A B, m, C => disj (A.subst m C) (B.subst m C)
 | impl A B, m, C => impl (A.subst m C) (B.subst m C)

```

예제로,
공식에 등장하지 않는 변수에 대해 치환해도 아무 변화가 없다는 것을 보여 보세요.

```
theorem subst_eq_of_not_mem_vars :
 ∀ (A : PropForm) (n : ℕ) (C : PropForm), n ∉ A.vars → A.subst n C = A := sorry

```

다음 정리는 더 미묘하고 흥미로운 사실을 말합니다.
진리값 할당 `v`에서 `A.subst n C`를 평가하는 것은,
`var n`에 `C`의 값을 할당하도록 바꾼 진리값 할당에서 `A`를 평가하는 것과 같습니다.
증명해 보세요.

```
theorem subst_eval_eq : ∀ (A : PropForm) (n : ℕ) (C : PropForm) (v : ℕ → Bool),
 (A.subst n C).eval v = A.eval (fun m => if m = n then C.eval v else v m) := sorry

```


# 7. 구조(Structures)

현대 수학(modern mathematics)은 대수적 구조(algebraic structure)를 본질적으로 활용합니다.
대수적 구조는 여러 맥락에서 인스턴스화(instantiated)될 수 있는 패턴(pattern)을 응축해 담습니다.
이 분야는 그러한 구조를 정의하고, 구체적 사례를 구성하는 다양한 방법을 제공합니다.

따라서 Lean 역시 구조를 형식적으로(formally) 정의하고 다루는 대응 수단을 제공합니다.
여러분은 이미 [2장](C02_Basics.html#basics)에서 고리(ring), 격자(lattice) 같은 대수적 구조의 예를 보았습니다.
이 장에서는 그때 등장했던 신비한 대괄호(square bracket) 표기
`[Ring α]`, `[Lattice α]`가 무엇을 뜻하는지 설명합니다.
또한 여러분 스스로 대수적 구조를 정의하고 사용하는 방법도 보여 줍니다.

더 기술적인 세부 내용은 [Theorem Proving in Lean](https://leanprover.github.io/theorem_proving_in_lean/)과,
Anne Baanen의 논문 [Use and abuse of instance parameters in the Lean mathematical library](https://arxiv.org/abs/2202.01629)를 참고할 수 있습니다.

## 7.1. 구조 정의하기(Defining structures)

가장 넓은 의미에서 *구조체(structure)* 란 어떤 데이터 묶음(collection of data)에 대한 명세(specification)이며,
그 데이터가 만족해야 하는 제약(constraint)을 포함할 수도 있습니다.
구조체의 *인스턴스(instance)* 는 그 제약을 만족하는 구체적인 데이터 묶음입니다.
예를 들어, 점(point)을 세 개의 실수(real number)로 이루어진 튜플(tuple)로 지정할 수 있습니다.

```
@[ext]
structure Point where
 x : ℝ
 y : ℝ
 z : ℝ

```

`@[ext]` 애너테이션(annotation)은 두 구조체 인스턴스의 각 성분(component)이 같으면
그 인스턴스 자체도 같다는 성질, 즉 *외연성(extensionality)* 을 증명하는 데 쓸 수 있는 정리들을
Lean이 자동 생성하도록 지시합니다.

```
#check Point.ext

example (a b : Point) (hx : a.x = b.x) (hy : a.y = b.y) (hz : a.z = b.z) : a = b := by
 ext
 repeat' assumption

```

이제 `Point` 구조체의 구체적 인스턴스들을 정의할 수 있습니다.
Lean은 이를 위한 여러 방법을 제공합니다.

```
def myPoint1 : Point where
 x := 2
 y := -1
 z := 4

def myPoint2 : Point :=
 ⟨2, -1, 4⟩

def myPoint3 :=
 Point.mk 2 (-1) 4

```

첫 번째 예제에서는 구조체의 필드(field)를 이름으로 명시했습니다.
`myPoint3` 정의에 쓰인 `Point.mk` 함수는 `Point` 구조체의 *생성자(constructor)* 라고 부르며,
원소를 만드는 역할을 합니다.
원한다면 `build`처럼 다른 이름을 줄 수도 있습니다.

```
structure Point' where build ::
 x : ℝ
 y : ℝ
 z : ℝ

#check Point'.build 2 (-1) 4

```

다음 두 예제는 구조체 위의 함수를 정의하는 방법을 보여 줍니다.
두 번째 예제는 `Point.mk` 생성자를 드러내 놓고 쓰는 반면,
첫 번째 예제는 더 간결하게 익명 생성자(anonymous constructor)를 사용합니다.
Lean은 `add`의 명시된 타입으로부터 적절한 생성자를 추론할 수 있습니다.
보통 `Point` 같은 구조체와 관련된 정의와 정리는 같은 이름의 네임스페이스(namespace)에 두는 것이 관례입니다.
아래 예제에서는 `Point` 네임스페이스를 열었기 때문에,
`add`의 전체 이름은 `Point.add`입니다.
네임스페이스가 열려 있지 않다면 전체 이름을 써야 합니다.
하지만 익명 투영 표기(anonymous projection notation)를 사용하면
`Point.add a b` 대신 `a.add b`라고 쓸 수 있어 편리합니다.
Lean은 `a`의 타입이 `Point`라는 사실을 이용해 전자를 후자로 해석합니다.

```
namespace Point

def add (a b : Point) : Point :=
 ⟨a.x + b.x, a.y + b.y, a.z + b.z⟩

def add' (a b : Point) : Point where
 x := a.x + b.x
 y := a.y + b.y
 z := a.z + b.z

#check add myPoint1 myPoint2
#check myPoint1.add myPoint2

end Point

#check Point.add myPoint1 myPoint2
#check myPoint1.add myPoint2

```

이후에도 관련 네임스페이스 안에 정의를 계속 두겠지만,
인용하는 코드 조각에서는 네임스페이스 명령 자체는 생략하겠습니다.
덧셈 함수의 성질을 증명하려면,
`rw`로 정의를 펼치고 `ext`로 구조체 원소 사이의 등식을 성분별 등식으로 환원할 수 있습니다.
아래에서는 정리 이름을 `Point.add_comm`로 유지하기 위해 `protected` 키워드를 사용합니다.
네임스페이스가 열려 있어도 일반 정리 `add_comm`와의 모호성을 피할 수 있어 유용합니다.

```
protected theorem add_comm (a b : Point) : add a b = add b a := by
 rw [add, add]
 ext <;> dsimp
 repeat' apply add_comm

example (a b : Point) : add a b = add b a := by simp [add, add_comm]

```

Lean은 내부적으로 정의를 전개(unfold)하고 투영(projection)을 단순화(simplify)할 수 있으므로,
우리가 원하는 등식이 정의상(definitionally) 바로 성립하는 경우도 있습니다.

```
theorem add_x (a b : Point) : (a.add b).x = a.x + b.x :=
 rfl

```

[5.2절](C05_Elementary_Number_Theory.html#section-induction-and-recursion)에서 재귀 함수(recursive function)를 정의했듯이,
구조체 위의 함수도 패턴 매칭(pattern matching)으로 정의할 수 있습니다.
아래 `addAlt`와 `addAlt'`는 본질적으로 같은 정의이며,
차이는 두 번째에서 익명 생성자 표기를 쓴다는 점뿐입니다.
이 방식이 때로는 편리하지만,
구조적 η-축약(structural eta-reduction) 덕분에 정의상 동치라고 해도
후속 증명에서는 오히려 불편할 수 있습니다.
특히 `rw [addAlt]`를 쓰면 목표창(goal view)에 `match` 문이 남아 더 복잡해집니다.

```
def addAlt : Point → Point → Point
 | Point.mk x₁ y₁ z₁, Point.mk x₂ y₂ z₂ => ⟨x₁ + x₂, y₁ + y₂, z₁ + z₂⟩

def addAlt' : Point → Point → Point
 | ⟨x₁, y₁, z₁⟩, ⟨x₂, y₂, z₂⟩ => ⟨x₁ + x₂, y₁ + y₂, z₁ + z₂⟩

theorem addAlt_x (a b : Point) : (a.addAlt b).x = a.x + b.x := by
 rfl

theorem addAlt_comm (a b : Point) : addAlt a b = addAlt b a := by
 rw [addAlt, addAlt]
 -- 같은 증명이 여전히 작동하지만, 여기의 목표창은 더 읽기 어렵다.
 ext <;> dsimp
 repeat' apply add_comm

```

수학적 구성(mathematical construction)은 종종 묶여 있는 정보를 해체하고,
다른 방식으로 다시 조립하는 일을 포함합니다.
Lean과 Mathlib이 이를 효율적으로 수행하는 다양한 방식을 제공하는 것도 자연스럽습니다.
연습문제로 `Point.add`가 결합적(associative)임을 증명해 보세요.
그다음 점(point)에 대한 스칼라 곱(scalar multiplication)을 정의하고,
그것이 덧셈에 대해 분배(distribute)됨을 보여 보세요.

```
protected theorem add_assoc (a b c : Point) : (a.add b).add c = a.add (b.add c) := by
 sorry

def smul (r : ℝ) (a : Point) : Point :=
 sorry

theorem smul_distrib (r : ℝ) (a b : Point) :
 (smul r a).add (smul r b) = smul r (a.add b) := by
 sorry

```

구조체를 사용하는 것은 대수적 추상화(algebraic abstraction)로 가는 첫걸음일 뿐입니다.
아직 `Point.add`를 일반적인 `+` 기호와 연결하는 방법도 없고,
`Point.add_comm`, `Point.add_assoc`를 일반 정리 `add_comm`, `add_assoc`와 연결하는 방법도 없습니다.
이 일들은 구조체 사용의 *대수적(algebraic)* 측면에 속하며,
다음 절에서 그 방법을 설명합니다.
지금은 구조체를 단순히 객체와 정보를 한데 묶는 방식이라고 생각하면 됩니다.

구조체는 데이터 타입(data type)뿐 아니라 데이터가 만족해야 하는 제약도 함께 명시할 수 있다는 점이 특히 유용합니다.
Lean에서는 이런 제약을 `Prop` 타입의 필드로 표현합니다.
예를 들어 *표준 2-단체(standard 2-simplex)* 는
점 
\((x, y, z)\) 가운데 \(x ≥ 0\), \(y ≥ 0\), \(z ≥ 0\),
그리고 \(x + y + z = 1\)을 만족하는 점들의 집합으로 정의됩니다.
이 개념이 익숙하지 않다면 그림을 그려 보고,
이 집합이 꼭짓점(vertices)
\((1, 0, 0)\), \((0, 1, 0)\), \((0, 0, 1)\)을 갖는
3차원 공간(three-space)의 정삼각형(equilateral triangle)과 그 내부(interior)에 해당함을 확인해 보세요.
Lean에서는 이를 다음과 같이 표현할 수 있습니다.

```
structure StandardTwoSimplex where
 x : ℝ
 y : ℝ
 z : ℝ
 x_nonneg : 0 ≤ x
 y_nonneg : 0 ≤ y
 z_nonneg : 0 ≤ z
 sum_eq : x + y + z = 1

```

마지막 네 필드가 `x`, `y`, `z`, 즉 앞의 세 필드를 참조한다는 점에 주목하세요.
이제 `x`와 `y`를 맞바꾸는 2-단체 위의 자기 사상(self-map)을 정의할 수 있습니다.

```
def swapXy (a : StandardTwoSimplex) : StandardTwoSimplex
 where
 x := a.y
 y := a.x
 z := a.z
 x_nonneg := a.y_nonneg
 y_nonneg := a.x_nonneg
 z_nonneg := a.z_nonneg
 sum_eq := by rw [add_comm a.y a.x, a.sum_eq]

```

더 흥미롭게는, 단체(simplex) 위의 두 점의 중점(midpoint)을 계산할 수도 있습니다.
이 파일의 앞부분에 `noncomputable section`을 둔 이유는
실수에서의 나눗셈(division)을 사용하기 위해서입니다.

```
noncomputable section

def midpoint (a b : StandardTwoSimplex) : StandardTwoSimplex
 where
 x := (a.x + b.x) / 2
 y := (a.y + b.y) / 2
 z := (a.z + b.z) / 2
 x_nonneg := div_nonneg (add_nonneg a.x_nonneg b.x_nonneg) (by norm_num)
 y_nonneg := div_nonneg (add_nonneg a.y_nonneg b.y_nonneg) (by norm_num)
 z_nonneg := div_nonneg (add_nonneg a.z_nonneg b.z_nonneg) (by norm_num)
 sum_eq := by field_simp; linarith [a.sum_eq, b.sum_eq]

```

여기서는 `x_nonneg`, `y_nonneg`, `z_nonneg`는 간결한 증명항(proof term)으로 처리했고,
`sum_eq`는 `by`를 써서 전술 모드(tactic mode)로 증명했습니다.

\(0 \le \lambda \le 1\)을 만족하는 매개변수(parameter) \(\lambda\)가 주어지면,
표준 2-단체의 두 점 `a`, `b`의 가중 평균(weighted average)
\(\lambda a + (1 - \lambda) b\)를 취할 수 있습니다.
위의 `midpoint` 함수와 비슷하게 이 함수를 정의해 보세요.

```
def weightedAverage (lambda : Real) (lambda_nonneg : 0 ≤ lambda) (lambda_le : lambda ≤ 1)
 (a b : StandardTwoSimplex) : StandardTwoSimplex :=
 sorry

```

구조체는 매개변수에 의존할 수도 있습니다.
예를 들어 표준 2-단체를 모든 `n`에 대한 표준 \(n\)-단체(standard \(n\)-simplex)로 일반화할 수 있습니다.
현재 단계에서는 `Fin n` 타입에 대해 많이 알 필요는 없습니다.
단지 이 타입이 원소를 `n`개 가지며,
Lean이 그 위에서 합(sum)을 계산할 수 있다는 것만 알면 충분합니다.

```
open BigOperators

structure StandardSimplex (n : ℕ) where
 V : Fin n → ℝ
 NonNeg : ∀ i : Fin n, 0 ≤ V i
 sum_eq_one : (∑ i, V i) = 1

namespace StandardSimplex

def midpoint (n : ℕ) (a b : StandardSimplex n) : StandardSimplex n
 where
 V i := (a.V i + b.V i) / 2
 NonNeg := by
 intro i
 apply div_nonneg
 · linarith [a.NonNeg i, b.NonNeg i]
 norm_num
 sum_eq_one := by
 simp [div_eq_mul_inv, ← Finset.sum_mul, Finset.sum_add_distrib,
 a.sum_eq_one, b.sum_eq_one]
 field_simp

end StandardSimplex

```

연습문제로 표준 \(n\)-단체의 두 점에 대한 가중 평균도 정의해 보세요.
관련 합을 다룰 때는 `Finset.sum_add_distrib`와 `Finset.mul_sum`을 사용할 수 있습니다.

우리는 구조체가 데이터와 성질(property)을 함께 묶는 데 쓰인다는 것을 보았습니다.
흥미롭게도 구조체는 데이터 없이 성질만 묶는 데에도 사용할 수 있습니다.
예를 들어 다음 구조체 `IsLinear`는 선형성(linearity)의 두 성분을 하나로 묶습니다.

```
structure IsLinear (f : ℝ → ℝ) where
 is_additive : ∀ x y, f (x + y) = f x + f y
 preserves_mul : ∀ x c, f (c * x) = c * f x

section
variable (f : ℝ → ℝ) (linf : IsLinear f)

#check linf.is_additive
#check linf.preserves_mul

end

```

구조체만이 데이터를 묶는 유일한 방법은 아니라는 점도 강조할 만합니다.
예를 들어 `Point` 데이터 구조는 일반적인 타입 곱(type product)으로 정의할 수 있고,
`IsLinear`는 단순한 논리곱(`and`)으로 정의할 수 있습니다.

```
def Point'' :=
 ℝ × ℝ × ℝ

def IsLinear' (f : ℝ → ℝ) :=
 (∀ x y, f (x + y) = f x + f y) ∧ ∀ x c, f (c * x) = c * f x

```

이러한 일반 타입 구성(generic type construction)은
성분들 사이에 의존성이 있는 구조체 대신에도 사용할 수 있습니다.
예를 들어 *부분형(subtype)* 구성은 데이터 한 조각과 그 성질을 결합합니다.
아래 예제의 `PReal`은 양의 실수(positive real number)의 타입이라고 생각하면 됩니다.
`x : PReal`는 두 성분을 갖습니다.
값(value)과, 그 값이 양수라는 성질입니다.
각 성분은 `x.val`과 `x.property`로 접근할 수 있으며,
후자는 `0 < x.val`이라는 사실을 표현합니다.

```
def PReal :=
 { y : ℝ // 0 < y }

section
variable (x : PReal)

#check x.val
#check x.property
#check x.1
#check x.2

end

```

우리는 표준 2-단체뿐 아니라 임의의 `n`에 대한 표준 \(n\)-단체도 부분형으로 정의할 수 있었습니다.

```
def StandardTwoSimplex' :=
 { p : ℝ × ℝ × ℝ // 0 ≤ p.1 ∧ 0 ≤ p.2.1 ∧ 0 ≤ p.2.2 ∧ p.1 + p.2.1 + p.2.2 = 1 }

def StandardSimplex' (n : ℕ) :=
 { v : Fin n → ℝ // (∀ i : Fin n, 0 ≤ v i) ∧ (∑ i, v i) = 1 }

```

마찬가지로 *시그마 타입(Sigma type)* 은 순서쌍(ordered pair)의 일반화로,
두 번째 성분의 타입이 첫 번째 성분에 의존할 수 있습니다.

```
def StdSimplex := Σ n : ℕ, StandardSimplex n

section
variable (s : StdSimplex)

#check s.fst
#check s.snd

#check s.1
#check s.2

end

```

`StdSimplex`의 원소 `s`가 주어지면,
첫 번째 성분 `s.fst`는 자연수(natural number)이고,
두 번째 성분은 그에 대응하는 단체 `StandardSimplex s.fst`의 원소입니다.
시그마 타입과 부분형의 차이는
시그마 타입의 두 번째 성분은 명제(proposition)가 아니라 데이터라는 점입니다.

하지만 곱(product), 부분형(subtype), 시그마 타입을 구조체 대신 사용할 수 있다고 해도,
구조체를 사용하는 데에는 여러 장점이 있습니다.
구조체를 정의하면 내부 표현(representation)을 추상화하고,
성분 접근 함수(accessor)에 사용자 지정 이름(custom name)을 줄 수 있습니다.
이 덕분에 증명이 더 견고(robust)해집니다.
구조체의 인터페이스(interface)에만 의존하는 증명은,
정의 자체를 바꾸더라도 옛 접근자(accessor)를 새 정의로 다시 구현해 주기만 하면
대체로 계속 작동합니다.
또 곧 보겠지만 Lean은 구조체들을 풍부하고 상호 연결된 계층(hierarchy)으로 엮고,
그 상호작용을 관리하는 데 필요한 지원을 제공합니다.

## 7.2. 대수적 구조(Algebraic Structures)

*대수적 구조(algebraic structure)* 라는 말이 무엇을 뜻하는지 분명히 하기 위해,
몇 가지 예를 살펴보면 도움이 됩니다.

1. *부분 순서 집합(partially ordered set)* 은 집합 \(P\)와 그 위의 이항 관계(binary relation) \(\le\)로 이루어지며,
   이 관계는 추이적(transitive)이고 반사적(reflexive)입니다.

2. *군(group)* 은 집합 \(G\)와 결합적(associative)인 이항 연산(binary operation),
   항등원(identity element) \(1\),
   그리고 각 \(g \in G\)에 대해 역원(inverse)을 돌려주는 함수 \(g \mapsto g^{-1}\)로 이루어집니다.
   군의 연산이 가환적(commutative)이면 *아벨 군(abelian group)* 또는 가환 군이라고 합니다.

3. *격자(lattice)* 는 만남(meet)과 이음(join)을 갖는 부분 순서 집합입니다.

4. *환(ring)* 은 덧셈 기호로 쓰는 아벨 군
   \((R, +, 0, x \mapsto -x)\)과,
   결합적인 곱셈 \(\cdot\), 항등원 \(1\),
   그리고 곱셈이 덧셈에 대해 분배됨을 말하는 공리로 이루어집니다.
   곱셈이 가환적이면 *가환환(commutative ring)* 입니다.

5. *순서환(ordered ring)* \((R, +, 0, -, \cdot, 1, \le)\)은 환에 더해 부분 순서(partial order)를 갖고,
   \(a \le b\)이면 모든 \(c\)에 대해 \(a + c \le b + c\)가 성립하며,
   \(0 \le a\), \(0 \le b\)이면 \(0 \le ab\)가 성립하는 구조입니다.

6. *거리 공간(metric space)* 은 집합 \(X\)와 함수
   \(d : X \times X \to \mathbb{R}\)로 이루어지며,
   다음을 만족합니다.

	* 모든 \(x, y \in X\)에 대해 \(d(x, y) \ge 0\).
	
	* \(d(x, y) = 0\)은 \(x = y\)와 동치.
	
	* 모든 \(x, y\)에 대해 \(d(x, y) = d(y, x)\).
	
	* 모든 \(x, y, z\)에 대해 \(d(x, z) \le d(x, y) + d(y, z)\).

7. *위상 공간(topological space)* 은 집합 \(X\)와,
   \(X\)의 부분집합들 가운데 *열린집합(open subset)* 들의 모임 \(\mathcal T\)로 이루어지며,
   다음을 만족합니다.

	* 공집합과 \(X\)는 열린집합이다.
	
	* 두 열린집합의 교집합은 열린집합이다.
	
	* 임의 합집합(arbitrary union)은 열린집합이다.

이 모든 예에서 구조의 원소들은 어떤 집합에 속하는데,
이를 *기저 집합(carrier set)* 이라고 합니다.
때로는 이 집합이 구조 전체를 대신하기도 합니다.
예를 들어 “\(G\)를 군이라고 하자”라고 한 뒤
“\(g \in G\)라 하자”라고 말할 때,
우리는 \(G\)를 구조와 그 기저 집합 양쪽 의미로 모두 사용하고 있습니다.
물론 모든 대수적 구조가 이런 식으로 하나의 기저 집합에만 대응되는 것은 아닙니다.
예를 들어 *이분 그래프(bipartite graph)* 는 두 집합 사이의 관계(relation)를 다루고,
*갈루아 연결(Galois connection)* 역시 두 집합이 필요합니다.
*범주(category)* 또한 흔히 *대상(objects)* 과 *사상(morphisms)* 이라 불리는 두 종류의 집합을 포함합니다.

이 예들은 증명 보조기(proof assistant)가 대수적 추론(algebraic reasoning)을 지원하기 위해 해야 할 일을 보여 줍니다.
첫째, 구체적 구조 인스턴스(concrete instance)를 인식해야 합니다.
예를 들어 수 체계(number system) \(\mathbb{Z}\), \(\mathbb{Q}\), \(\mathbb{R}\)은 모두 순서환입니다.
따라서 순서환에 대한 일반 정리(generic theorem)를 이들 각각에 적용할 수 있어야 합니다.
또 하나의 구체적 집합이 둘 이상의 방식으로 하나의 구조를 이룰 수도 있습니다.
예를 들어 실수 \(\mathbb{R}\)에는 보통의 위상(usual topology) 외에도,
모든 집합이 열린집합인 *이산 위상(discrete topology)* 을 줄 수 있습니다.

둘째, 증명 보조기는 구조에 대한 일반 기호(generic notation)를 지원해야 합니다.
Lean에서는 `*` 표기를 모든 일반적인 수 체계뿐 아니라
일반 군과 일반 환의 곱셈에도 사용합니다.
`f x * y` 같은 식을 쓰면,
Lean은 `f`, `x`, `y`의 타입 정보를 보고 어떤 곱셈을 뜻하는지 결정해야 합니다.

셋째, 구조들이 서로 다른 방식으로 다른 구조를 상속(inherit)할 수 있다는 점을 처리해야 합니다.
어떤 구조는 다른 구조에 공리(axiom)를 더해 확장됩니다.
가환환은 여전히 환이므로,
환에서 의미 있는 정의는 가환환에서도 의미 있고,
환에서 성립하는 정리는 가환환에서도 성립합니다.
또 어떤 구조는 데이터를 더해 확장됩니다.
예를 들어 임의의 환의 덧셈 부분은 가법군(additive group)입니다.
환 구조는 여기에 곱셈, 항등원, 그리고 그것들을 지배하는 공리를 더합니다.
또 한 구조를 다른 구조로부터 정의할 수 있는 경우도 있습니다.
모든 거리 공간은 이에 딸린 *거리 위상(metric space topology)* 을 갖고,
선형 순서(linear ordering)로부터도 다양한 위상을 정의할 수 있습니다.

마지막으로,
수학에서는 함수와 연산을 사용해 구조 자체를 정의할 수 있다는 점도 중요합니다.
군의 곱(product)과 거듭제곱(power)은 다시 군입니다.
모든 `n`에 대해 `n`을 법(modulus)으로 하는 정수는 환을 이루고,
모든 `k > 0`에 대해 그 환 계수를 갖는 다항식(polynomial)의 `k × k` 행렬 역시 환이 됩니다.
즉 우리는 구조의 원소뿐 아니라 구조 자체를 대상으로도 계산(calculate)할 수 있습니다.
이 때문에 대수적 구조는 수학에서 이중적 삶(dual lives)을 삽니다.
객체의 모음을 담는 그릇(container)이기도 하고,
그 자체로 하나의 객체(object)이기도 합니다.
증명 보조기는 이러한 이중 역할을 수용해야 합니다.

어떤 타입에 대수적 구조가 주어졌을 때,
증명 보조기는 그 구조를 인식하고 관련 정의, 정리, 표기를 찾아야 합니다.
이 모든 것은 많은 일을 요구하며,
실제로 그렇습니다.
하지만 Lean은 소수의 근본적인 기제(fundamental mechanism)들로 이를 수행합니다.
이 절의 목표는 그 기제들을 설명하고,
여러분이 직접 사용할 수 있게 하는 것입니다.

첫 번째 재료는 거의 너무 당연해서 언급조차 필요 없어 보일 수 있습니다.
형식적으로 말하면 대수적 구조는 [7.1절](#section-structures)의 의미 그대로의 구조체입니다.
대수적 구조는 어떤 공리적 가정(axiomatic hypothesis)을 만족하는 데이터 묶음(bundle of data)의 명세이며,
이는 정확히 `structure` 명령이 다루도록 설계된 대상입니다.
정말 완벽한 결합이라고 할 수 있습니다.

데이터 타입 `α`가 주어졌을 때,
그 위의 군 구조(group structure)를 다음처럼 정의할 수 있습니다.

```
structure Group₁ (α : Type*) where
 mul : α → α → α
 one : α
 inv : α → α
 mul_assoc : ∀ x y z : α, mul (mul x y) z = mul x (mul y z)
 mul_one : ∀ x : α, mul x one = x
 one_mul : ∀ x : α, mul one x = x
 inv_mul_cancel : ∀ x : α, mul (inv x) x = one

```

여기서 타입 `α`는 `Group₁` 정의의 *매개변수(parameter)* 라는 점에 주목하세요.
따라서 `struc : Group₁ α`라는 객체는
`α` 위의 군 구조라고 생각해야 합니다.
[2.2절](C02_Basics.html#proving-identities-in-algebraic-structures)에서 보았듯이,
`inv_mul_cancel`의 반대쪽 버전인 `mul_inv_cancel`은 다른 군 공리들로부터 따라오므로
정의에 넣을 필요가 없습니다.

이 군 정의는 Mathlib의 `Group` 정의와 비슷하며,
우리 버전과 구분하기 위해 이름을 `Group₁`로 붙였습니다.
`#check Group`을 입력하고 정의로 이동해 보면,
Mathlib의 `Group`은 다른 구조를 확장(extend)하도록 정의되어 있습니다.
그 방법은 나중에 설명하겠습니다.
`#print Group`을 해 보면 Mathlib 버전에 여러 추가 필드(extra field)가 있다는 것도 볼 수 있습니다.
이유는 뒤에서 설명하겠지만,
핵심 데이터(core data)로부터 정의될 수 있는 객체나 함수를
추가 필드로 중복 저장(redundant information)하는 것이 유용할 때가 있습니다.
지금은 그것을 신경 쓰지 않아도 됩니다.
우리의 단순화된 `Group₁`이 본질적으로(Mathlib morally) 동일한 군 개념을 담고 있다고 생각하면 충분합니다.

타입과 구조를 한데 묶는 것도 때로 유용합니다.
Mathlib에는 `Grp` 구조가 있으며,
이는 다음과 같은 구조와 사실상 동등합니다.

```
structure Grp₁ where
 α : Type*
 str : Group₁ α

```

Mathlib 버전은 `Mathlib.Algebra.Category.Grp.Basic`에 있으며,
예제 파일의 import에 이를 추가하면 `#check`로 확인할 수 있습니다.

하지만 아래에서 더 분명해지겠지만,
타입 `α`와 구조 `Group α`를 분리해 두는 편이 더 자주 유용합니다.
이 둘을 함께 *부분적으로 번들된 구조(partially bundled structure)* 라고 부릅니다.
구성 요소 중 대부분을 하나의 구조 안에 넣되,
전부를 넣지는 않는 표현 방식이기 때문입니다.
Mathlib에서는 군의 기저 타입(carrier type)으로 쓰이는 타입에 대해
`G` 같은 대문자 로마자(capital roman letter)를 쓰는 것이 흔합니다.

이제 군, 즉 `Group₁` 타입의 원소를 하나 만들어 봅시다.
임의의 두 타입 `α`, `β`에 대해,
Mathlib은 `α`와 `β` 사이의 *동치(equivalence)* 의 타입 `Equiv α β`를 정의합니다.
그리고 이 타입에 대한 보기 좋은 표기 `α ≃ β`도 제공합니다.
`f : α ≃ β`는 `α`와 `β` 사이의 전단사(bijection)이며,
다음 네 성분으로 표현됩니다.
`α → β` 함수 `f.toFun`,
그 역함수(inverse function) `β → α`인 `f.invFun`,
그리고 이 두 함수가 실제로 서로 역함수임을 말하는 두 성질입니다.

```
variable (α β γ : Type*)
variable (f : α ≃ β) (g : β ≃ γ)

#check Equiv α β
#check (f.toFun : α → β)
#check (f.invFun : β → α)
#check (f.right_inv : ∀ x : β, f (f.invFun x) = x)
#check (f.left_inv : ∀ x : α, f.invFun (f x) = x)
#check (Equiv.refl α : α ≃ α)
#check (f.symm : β ≃ α)
#check (f.trans g : α ≃ γ)

```

마지막 세 구성의 이름 짓기가 꽤 재치 있다는 점도 보세요.
항등 함수 `Equiv.refl`, 역연산 `Equiv.symm`, 합성 `Equiv.trans`는
전단사 대응(bijective correspondence)이라는 성질이 동치 관계(equivalence relation)임을 드러내는 명시적 증거라고 볼 수 있습니다.

또 `f.trans g`에서는 정방향 함수(forward function)를 역순으로 합성해야 한다는 점도 유의하세요.
Mathlib은 `Equiv α β`에서 함수 타입 `α → β`로의 *강제 형변환(coercion)* 을 선언해 두었기 때문에,
`.toFun`을 쓰지 않아도 Lean이 알아서 보충합니다.

```
example (x : α) : (f.trans g).toFun x = g.toFun (f.toFun x) :=
 rfl

example (x : α) : (f.trans g) x = g (f x) :=
 rfl

example : (f.trans g : α → γ) = g ∘ f :=
 rfl

```

Mathlib은 또한 자기 자신과의 동치, 즉 순열(permutation)의 타입 `perm α`도 정의합니다.

```
example (α : Type*) : Equiv.Perm α = (α ≃ α) :=
 rfl

```

`Equiv.Perm α`가 동치의 합성(composition) 아래 군을 이룬다는 것은 분명합니다.
우리는 `mul f g`가 `g.trans f`가 되도록 방향을 정하겠습니다.
그 정방향 함수는 `f ∘ g`입니다.
즉, 곱셈은 우리가 평소 생각하는 순열의 합성입니다.
이 군을 다음처럼 정의할 수 있습니다.

```
def permGroup {α : Type*} : Group₁ (Equiv.Perm α)
 where
 mul f g := Equiv.trans g f
 one := Equiv.refl α
 inv := Equiv.symm
 mul_assoc f g h := (Equiv.trans_assoc _ _ _).symm
 one_mul := Equiv.trans_refl
 mul_one := Equiv.refl_trans
 inv_mul_cancel := Equiv.self_trans_symm

```

실제로 Mathlib은 `Algebra.Group.End` 파일에서
`Equiv.Perm α`에 대해 정확히 이 `Group` 구조를 정의합니다.
언제나 그렇듯 `permGroup` 정의에 쓰인 정리 위에 커서를 올리면 그 명제를 볼 수 있고,
원래 파일의 정의로 이동해 구현 세부를 더 살펴볼 수도 있습니다.

보통 수학에서는 표기(notation)를 구조와 독립적으로 생각합니다.
예를 들어 군 \((G₁, \cdot, 1, \cdot^{-1})\),
\((G₂, \circ, e, i(\cdot))\),
\((G₃, +, 0, -)\)를 생각할 수 있습니다.
첫 번째에서는 이항 연산을 \(\cdot\), 항등원을 \(1\), 역함수를 \(x \mapsto x^{-1}\)로 씁니다.
두 번째와 세 번째에서는 각각 다른 표기를 사용합니다.
하지만 Lean에서 군의 개념을 형식화할 때는 표기가 구조와 더 밀접하게 연결됩니다.
Lean에서는 모든 `Group`의 성분 이름이 `mul`, `one`, `inv`이고,
곧 보겠지만 곱셈 표기(multiplicative notation)는 이들을 가리키도록 설정됩니다.
가법 표기(additive notation)를 쓰고 싶다면,
대신 동형적인 구조 `AddGroup`을 사용합니다.
그 성분 이름은 `add`, `zero`, `neg`이고,
관련 표기도 예상하는 그대로입니다.

[7.1절](#section-structures)에서 정의한 `Point` 타입과 그 위의 덧셈 함수를 떠올려 봅시다.
이 정의들은 이 절에 딸린 예제 파일에도 다시 실려 있습니다.
연습문제로,
위에서 정의한 `Group₁`과 비슷하지만 방금 설명한 가법 이름 체계를 쓰는 `AddGroup₁` 구조를 정의해 보세요.
`Point` 데이터 타입에 음수(negation)와 영원소(zero)를 정의하고,
그 위에 `AddGroup₁` 구조를 정의해 보세요.

```
structure AddGroup₁ (α : Type*) where
 (add : α → α → α)
 -- 나머지를 채워라.
@[ext]
structure Point where
 x : ℝ
 y : ℝ
 z : ℝ

namespace Point

def add (a b : Point) : Point :=
 ⟨a.x + b.x, a.y + b.y, a.z + b.z⟩

def neg (a : Point) : Point := sorry

def zero : Point := sorry

def addGroupPoint : AddGroup₁ Point := sorry

end Point

```

이제 조금 진전이 있었습니다.
Lean에서 대수적 구조를 정의하는 법과,
그 구조의 인스턴스를 정의하는 법을 알게 되었습니다.
하지만 구조에 표기를 연결해,
각 인스턴스에서 그 표기를 사용할 수 있기를 원합니다.
또 구조에 대한 연산을 정의하고 이를 각 구체적 인스턴스에 적용하고 싶고,
구조에 대한 정리를 증명해 어떤 인스턴스에서도 쓸 수 있기를 원합니다.

실제로 Mathlib은 이미 `Equiv.Perm α`에 대해 일반 군 표기, 정의, 정리를 모두 사용할 수 있게 준비되어 있습니다.

```
variable {α : Type*} (f g : Equiv.Perm α) (n : ℕ)

#check f * g
#check mul_assoc f g g⁻¹

-- 모든 군에 대해 정의되는 군의 거듭제곱
#check g ^ n

example : f * g * g⁻¹ = f := by rw [mul_assoc, mul_inv_cancel, mul_one]

example : f * g * g⁻¹ = f :=
 mul_inv_cancel_right f g

example {α : Type*} (f g : Equiv.Perm α) : g.symm.trans (g.trans f) = f :=
 mul_inv_cancel_right f g

```

반면, 위에서 여러분에게 정의해 보라고 한 `Point`의 가법군 구조에 대해서는
이런 일이 자동으로 일어나지 않습니다.
이제 우리의 과제는 `Equiv.Perm α` 예제들이 자연스럽게 작동하도록 만드는
그 “마법”이 무엇인지 이해하는 것입니다.

핵심 문제는 Lean이
우리가 쓴 표현식(expression) 안에 들어 있는 정보만으로
적절한 표기와 암묵적 군 구조(implicit group structure)를 *찾아낼(find)* 수 있어야 한다는 점입니다.
예를 들어 `x`, `y`가 `ℝ` 타입일 때 `x + y`를 쓰면,
Lean은 `+`를 실수의 덧셈으로 해석해야 합니다.
또 `ℝ`가 가환환의 인스턴스임을 알아차려,
가환환에 대한 모든 정의와 정리를 사용할 수 있어야 합니다.
다른 예로,
연속성(continuity)은 Lean에서 임의의 두 위상 공간(topological space) 사이에 대해 정의됩니다.
`f : ℝ → ℂ`일 때 `Continuous f`를 쓰면,
Lean은 `ℝ`와 `ℂ`에 들어 있는 위상을 찾아야 합니다.

이 “마법”은 세 가지가 결합되어 이루어집니다.

1. *논리(logic).* 임의의 군에서 해석되어야 하는 정의는
   군의 타입과 군 구조를 인자로 받습니다.
   마찬가지로 임의의 군 원소에 대한 정리는
   군의 타입과 군 구조에 대한 전칭 양화(universal quantifier)로 시작합니다.

2. *암묵적 인수(implicit argument).* 타입과 구조에 대한 인수는 보통 암묵적으로 두어,
   우리가 직접 쓰거나 정보창(info window)에서 볼 필요가 없게 합니다.
   Lean이 이를 조용히 보충합니다.

3. *타입 클래스 추론(type class inference).* 또는 *클래스 추론(class inference).* 
   Lean이 나중에 사용할 정보를 등록(register)해 두었다가,
   정의, 정리, 표기의 암묵적 인수를 채울 때 활용하는 단순하지만 강력한 장치입니다.

주석 `(grp : Group G)`는 그 인수를 명시적으로 주어야 한다는 뜻이고,
`{grp : Group G}`는 표현식 안의 맥락 단서(contextual cue)로부터 Lean이 알아내 보라는 뜻이며,
`[grp : Group G]`는 해당 인수를 타입 클래스 추론으로 합성(synthesize)하라는 뜻입니다.
이런 인수는 대개 우리가 이름으로 직접 부를 필요가 없기 때문에,
Lean은 `[Group G]`처럼 이름 없이 쓰는 것도 허용합니다.
이미 보았듯 Lean은 자동으로 `_inst_1` 같은 이름을 붙이곤 합니다.
`variables` 명령에서 익명 대괄호 표기를 쓰면,
해당 변수들이 범위(scope)에 있는 동안 Lean은
`G`를 언급하는 모든 정의나 정리에 `[Group G]` 인수를 자동으로 추가합니다.

그렇다면 Lean이 검색(search)에 사용할 정보는 어떻게 등록할까요?
군 예제로 돌아가 보면, 두 가지 변화만 주면 됩니다.
첫째, 군 구조를 정의할 때 `structure` 대신 `class` 키워드를 사용하여,
그 구조가 클래스 추론의 후보(candidate)임을 알립니다.
둘째, 구체적 인스턴스를 `def`가 아니라 `instance`로 정의하여,
Lean의 데이터베이스에 등록합니다.
클래스 변수 이름과 마찬가지로,
인스턴스 정의의 이름도 일반적으로는 우리가 직접 다룰 필요가 없으므로 생략할 수 있습니다.

```
class Group₂ (α : Type*) where
 mul : α → α → α
 one : α
 inv : α → α
 mul_assoc : ∀ x y z : α, mul (mul x y) z = mul x (mul y z)
 mul_one : ∀ x : α, mul x one = x
 one_mul : ∀ x : α, mul one x = x
 inv_mul_cancel : ∀ x : α, mul (inv x) x = one

instance {α : Type*} : Group₂ (Equiv.Perm α) where
 mul f g := Equiv.trans g f
 one := Equiv.refl α
 inv := Equiv.symm
 mul_assoc f g h := (Equiv.trans_assoc _ _ _).symm
 one_mul := Equiv.trans_refl
 mul_one := Equiv.refl_trans
 inv_mul_cancel := Equiv.self_trans_symm

```

다음은 이를 사용하는 예입니다.

```
#check Group₂.mul

def mySquare {α : Type*} [Group₂ α] (x : α) :=
 Group₂.mul x x

#check mySquare

section
variable {β : Type*} (f g : Equiv.Perm β)

example : Group₂.mul f g = g.trans f :=
 rfl

example : mySquare f = f.trans f :=
 rfl

end

```

`#check` 결과를 보면 `Group₂.mul`은
타입 `α`에 대한 암묵적 인수 `[Group₂ α]`를 가지며,
이는 클래스 추론으로 찾기를 기대하는 부분입니다.
즉 `{α : Type*}`는 군 원소의 타입에 대한 암묵적 인수이고,
`[Group₂ α]`는 `α` 위의 군 구조에 대한 암묵적 인수입니다.
마찬가지로 `Group₂`에 대한 일반적인 제곱 함수 `mySquare`를 정의할 때도,
원소 타입 `{α : Type*}`와 군 구조 `[Group₂ α]`를 모두 암묵적 인수로 둡니다.

첫 번째 예제에서 `Group₂.mul f g`를 쓰면,
`f`, `g`의 타입으로부터 Lean은 `Group₂.mul`의 인수 `α`가
`Equiv.Perm β`여야 함을 압니다.
그러면 Lean은 `Group₂ (Equiv.Perm β)`의 원소를 찾아야 하고,
바로 앞의 `instance` 선언이 정확히 그 방법을 알려 줍니다.
문제 해결입니다.

필요할 때 Lean이 찾아 쓰도록 정보를 등록해 두는 이 단순한 기제는 놀랍도록 유용합니다.
예를 들어 Lean의 기초 이론(foundation)에서는 데이터 타입 `α`가 비어 있을 수도 있습니다.
하지만 여러 응용에서는 어떤 타입이 적어도 한 원소를 가진다는 사실이 유용합니다.
예를 들어 리스트(list)의 첫 원소를 돌려주는 `List.headI`는,
리스트가 비어 있으면 기본값(default value)을 반환할 수 있습니다.
이를 위해 Lean 라이브러리는 기본값 하나만 저장하는 클래스 `Inhabited α`를 정의해 둡니다.
`Point` 타입이 그 인스턴스임을 다음처럼 보일 수 있습니다.

```
instance : Inhabited Point where default := ⟨0, 0, 0⟩

#check (default : Point)

example : ([] : List Point).headI = default :=
 rfl

```

클래스 추론은 일반 표기(generic notation)에도 사용됩니다.
표현식 `x + y`는 `Add.add x y`의 축약인데,
예상했겠지만 `Add α`는 `α` 위의 이항 함수를 저장하는 클래스입니다.
`x + y`를 쓰면 Lean은 등록된 `[Add.add α]` 인스턴스를 찾아 그 함수를 사용합니다.
아래에서는 `Point`에 대한 덧셈 함수를 등록합니다.

```
instance : Add Point where add := Point.add

section
variable (x y : Point)

#check x + y

example : x + y = Point.add x y :=
 rfl

end

```

이와 같은 방식으로 다른 타입의 이항 연산에도 `+` 표기를 부여할 수 있습니다.

하지만 더 나아갈 수도 있습니다.
우리는 `*`가 임의의 군에서 쓸 수 있고,
`+`는 임의의 가법군(additive group)에서 쓸 수 있으며,
둘 다 임의의 환(ring)에서 쓸 수 있다는 것을 보았습니다.
Lean에서 새 환 인스턴스를 정의할 때,
그 환에 대해 `+`와 `*`를 다시 정의할 필요는 없습니다.
Lean은 이들이 모든 환에 대해 정의된다는 사실을 알고 있기 때문입니다.
이 방식을 `Group₂` 클래스의 표기에도 적용할 수 있습니다.

```
instance {α : Type*} [Group₂ α] : Mul α :=
 ⟨Group₂.mul⟩

instance {α : Type*} [Group₂ α] : One α :=
 ⟨Group₂.one⟩

instance {α : Type*} [Group₂ α] : Inv α :=
 ⟨Group₂.inv⟩

section
variable {α : Type*} (f g : Equiv.Perm α)

#check f * 1 * g⁻¹

def foo : f * 1 * g⁻¹ = g.symm.trans ((Equiv.refl α).trans f) :=
 rfl

end

```

이 방법이 작동하는 이유는 Lean이 재귀적 검색(recursive search)을 하기 때문입니다.
우리가 선언한 인스턴스들에 따르면,
Lean은 `Mul (Equiv.Perm α)` 인스턴스를 찾기 위해
`Group₂ (Equiv.Perm α)` 인스턴스를 찾고,
후자는 우리가 이미 제공해 두었습니다.
Lean은 이 두 사실을 연결해 찾아낼 수 있습니다.

하지만 방금 예제는 위험합니다.
Lean 라이브러리에는 이미 `Group (Equiv.Perm α)` 인스턴스가 있고,
모든 군에는 곱셈이 정의되어 있기 때문입니다.
즉 어느 인스턴스를 써야 하는지가 모호해질 수 있습니다.
실제로 Lean은 별도로 우선순위(priority)를 지정하지 않으면 더 최근 선언을 선호합니다.
또 한 구조가 다른 구조의 인스턴스임을 알려 주는 또 다른 방법으로 `extends` 키워드가 있습니다.
Mathlib은 예를 들어 모든 가환환이 환이라는 사실을 이 방식으로 표현합니다.
자세한 내용은 [8장](C08_Hierarchies.html#hierarchies)과
*Theorem Proving in Lean*의 [class inference 관련 절](https://leanprover.github.io/theorem_proving_in_lean4/type_classes.html#managing-type-class-inference)을 참고하세요.

일반적으로 이미 표기가 정의되어 있는 대수적 구조의 인스턴스에 대해
`*`의 값을 새로 지정하는 것은 좋지 않습니다.
Lean의 `Group` 개념을 다시 정의하는 것은 어디까지나 인위적 예시입니다.
다만 이 경우에는 군 표기의 두 해석이 모두
동일하게 `Equiv.trans`, `Equiv.refl`, `Equiv.symm`으로 전개(unfold)됩니다.

비슷하게 다소 인위적인 연습문제로,
`Group₂`에 대응하여 `AddGroup₂` 클래스를 정의해 보세요.
임의의 `AddGroup₂`에 대해 덧셈, 음수, 영원을 위한 표기를
각각 `Add`, `Neg`, `Zero` 클래스로 정의하세요.
그리고 `Point`가 `AddGroup₂`의 인스턴스임을 보여 보세요.
직접 써 보면서 `Point` 원소들에 대해 가법군 표기가 잘 작동하는지도 확인해 보세요.

```
class AddGroup₂ (α : Type*) where
 add : α → α → α
 -- 나머지를 채워라.

```

위에서 이미 `Point`에 대해 `Add`, `Neg`, `Zero` 인스턴스를 선언했더라도 큰 문제는 아닙니다.
다시 말해 표기를 합성하는 두 방식은 결국 같은 답을 내놓아야 합니다.

클래스 추론은 미묘(subtle)하며,
우리가 입력하는 식의 해석을 보이지 않게 통제하는 자동화(automation)를 설정하는 일이므로
주의해서 사용해야 합니다.
하지만 현명하게 쓰면 대수적 추론을 가능하게 하는 강력한 도구입니다.

## 7.3. 가우스 정수 만들기(Building the Gaussian Integers)

이제 Lean의 대수적 계층(algebraic hierarchy)을 활용하는 예로,
중요한 수학적 대상인 *가우스 정수(Gaussian integers)* 를 구성하고
그것이 유클리드 영역(Euclidean domain)임을 보여 보겠습니다.
즉, 지금까지의 용어로 말하면,
가우스 정수를 정의하고 그것이 유클리드 영역 구조의 인스턴스임을 증명하겠습니다.

보통 수학에서는 가우스 정수 \(\Bbb{Z}[i]\)를
복소수(complex number)들의 집합
\(\{ a + bi \mid a, b \in \Bbb{Z} \}\)로 봅니다.
하지만 여기서는 이를 복소수의 부분집합(subset)으로 정의하기보다,
그 자체의 데이터 타입(data type)으로 정의하는 것이 목표입니다.
이를 위해 가우스 정수를 정수의 순서쌍(pair of integers)으로 나타내고,
이를 각각 *실수부(real part)* 와 *허수부(imaginary part)* 로 생각합니다.

```
@[ext]
structure GaussInt where
 re : ℤ
 im : ℤ

```

먼저 가우스 정수가 환(ring) 구조를 가진다는 것을 보이겠습니다.
`0`은 `⟨0, 0⟩`, `1`은 `⟨1, 0⟩`,
덧셈은 성분별(pointwise) 덧셈으로 정의합니다.
곱셈 정의를 생각하려면,
`⟨0, 1⟩`로 표현되는 원소 \(i\)가 \(-1\)의 제곱근(square root)이어야 한다는 점을 떠올리면 됩니다.
즉,

\[\begin{split}(a + bi) (c + di) & = ac + bci + adi + bd i^2 \\
 & = (ac - bd) + (bc + ad)i.\end{split}\]

가 되어야 하므로,
아래 `Mul` 정의가 자연스럽습니다.

```
instance : Zero GaussInt :=
 ⟨⟨0, 0⟩⟩

instance : One GaussInt :=
 ⟨⟨1, 0⟩⟩

instance : Add GaussInt :=
 ⟨fun x y ↦ ⟨x.re + y.re, x.im + y.im⟩⟩

instance : Neg GaussInt :=
 ⟨fun x ↦ ⟨-x.re, -x.im⟩⟩

instance : Mul GaussInt :=
 ⟨fun x y ↦ ⟨x.re * y.re - x.im * y.im, x.re * y.im + x.im * y.re⟩⟩

```

[7.1절](#section-structures)에서 말했듯,
데이터 타입과 관련된 정의는 같은 이름의 네임스페이스(namespace)에 두는 것이 좋습니다.
따라서 이 장에 딸린 Lean 파일에서는 이 정의들을 `GaussInt` 네임스페이스 안에 둡니다.

여기서는 `0`, `1`, `+`, `-`, `*`의 해석을 직접 정의하고 있으며,
이를 `GaussInt.zero`처럼 별도 이름으로 정의한 뒤 표기를 연결하는 방식을 쓰지 않았습니다.
하지만 `simp`, `rw`에 쓰기 위해서 명시적 이름(explicit name)을 갖는 정리로 기록하는 것도 유용합니다.

```
theorem zero_def : (0 : GaussInt) = ⟨0, 0⟩ :=
 rfl

theorem one_def : (1 : GaussInt) = ⟨1, 0⟩ :=
 rfl

theorem add_def (x y : GaussInt) : x + y = ⟨x.re + y.re, x.im + y.im⟩ :=
 rfl

theorem neg_def (x : GaussInt) : -x = ⟨-x.re, -x.im⟩ :=
 rfl

theorem mul_def (x y : GaussInt) :
 x * y = ⟨x.re * y.re - x.im * y.im, x.re * y.im + x.im * y.re⟩ :=
 rfl

```

실수부와 허수부를 계산하는 규칙(rule)에 이름을 붙이고,
이를 단순화기(simplifier)에 등록하는 것도 유용합니다.

```
@[simp]
theorem zero_re : (0 : GaussInt).re = 0 :=
 rfl

@[simp]
theorem zero_im : (0 : GaussInt).im = 0 :=
 rfl

@[simp]
theorem one_re : (1 : GaussInt).re = 1 :=
 rfl

@[simp]
theorem one_im : (1 : GaussInt).im = 0 :=
 rfl

@[simp]
theorem add_re (x y : GaussInt) : (x + y).re = x.re + y.re :=
 rfl

@[simp]
theorem add_im (x y : GaussInt) : (x + y).im = x.im + y.im :=
 rfl

@[simp]
theorem neg_re (x : GaussInt) : (-x).re = -x.re :=
 rfl

@[simp]
theorem neg_im (x : GaussInt) : (-x).im = -x.im :=
 rfl

@[simp]
theorem mul_re (x y : GaussInt) : (x * y).re = x.re * y.re - x.im * y.im :=
 rfl

@[simp]
theorem mul_im (x y : GaussInt) : (x * y).im = x.re * y.im + x.im * y.re :=
 rfl

```

이제 가우스 정수가 가환환 `CommRing`의 인스턴스임을 보이는 일은 놀라울 정도로 쉽습니다.
우리는 구조 개념을 아주 잘 활용하고 있습니다.
각 개별 가우스 정수는 `GaussInt` 구조의 인스턴스이고,
타입 `GaussInt` 자체는 관련 연산들과 함께 `CommRing` 구조의 인스턴스입니다.
`CommRing` 구조는 다시 `Zero`, `One`, `Add`, `Neg`, `Mul` 같은 표기용 구조를 확장합니다.

`instance : CommRing GaussInt := _`를 입력한 뒤,
VS Code의 전구(light bulb)를 눌러 구조 골격(skeleton)을 자동 생성해 보세요.
꽤 많은 항목이 나와서 겁이 날 수 있습니다.
하지만 정의로 이동해 보면 많은 필드에는 기본 정의(default definition)가 있어
Lean이 자동으로 채워 준다는 것을 알 수 있습니다.
아래 정의에는 핵심적인 것만 들어 있습니다.
`nsmul`, `zsmul`은 지금은 무시해도 되며,
다음 장에서 설명합니다.
각 경우마다 관련 항등식은 정의를 펼치고,
`ext`로 실수부·허수부로 환원하고,
`simp`를 적용한 뒤,
필요하다면 정수에서의 환 계산(ring calculation)을 수행해서 증명합니다.
반복 코드를 줄이는 방법도 물론 있지만,
그것이 지금 논의의 주제는 아닙니다.

```
instance instCommRing : CommRing GaussInt where
 zero := 0
 one := 1
 add := (· + ·)
 neg x := -x
 mul := (· * ·)
 nsmul := nsmulRec
 zsmul := zsmulRec
 add_assoc := by
 intros
 ext <;> simp <;> ring
 zero_add := by
 intro
 ext <;> simp
 add_zero := by
 intro
 ext <;> simp
 neg_add_cancel := by
 intro
 ext <;> simp
 add_comm := by
 intros
 ext <;> simp <;> ring
 mul_assoc := by
 intros
 ext <;> simp <;> ring
 one_mul := by
 intro
 ext <;> simp
 mul_one := by
 intro
 ext <;> simp
 left_distrib := by
 intros
 ext <;> simp <;> ring
 right_distrib := by
 intros
 ext <;> simp <;> ring
 mul_comm := by
 intros
 ext <;> simp <;> ring
 zero_mul := by
 intros
 ext <;> simp
 mul_zero := by
 intros
 ext <;> simp

```

Lean 라이브러리는 적어도 서로 다른 두 원소를 가지는 타입을 *자명하지 않은(nontrivial)* 타입이라고 부릅니다.
환 맥락에서는 이는 `0 ≠ 1`과 동치입니다.
일반적인 정리들 중 일부는 이 사실을 필요로 하므로,
지금 미리 증명해 두는 편이 좋습니다.

```
instance : Nontrivial GaussInt := by
 use 0, 1
 rw [Ne, GaussInt.ext_iff]
 simp

```

이제 가우스 정수가 한 가지 중요한 추가 성질을 가진다는 것을 보이겠습니다.
*유클리드 영역(Euclidean domain)* 은
환 \(R\)과 *노름(norm)* 함수 \(N : R \to \mathbb{N}\)로 이루어지며,
다음을 만족합니다.

* 모든 \(a\)와 \(b \ne 0\)에 대해,
  \(a = bq + r\)이 되도록 하는 \(q\), \(r\)가 존재하고,
  또한 \(r = 0\)이거나 \(N(r) < N(b)\)이다.

* 모든 \(a\)와 \(b \ne 0\)에 대해,
  \(N(a) \le N(ab)\)이다.

정수환 \(\Bbb{Z}\)에서 \(N(a) = |a|\)로 두면,
이는 전형적인(archetypal) 유클리드 영역의 예입니다.
이 경우 \(q\)는 정수 나눗셈(integer division)의 몫(quotient),
\(r\)는 나머지(remainder)로 잡을 수 있습니다.
Lean에서는 이 함수들이 다음 성질을 만족하도록 정의되어 있습니다.

```
example (a b : ℤ) : a = b * (a / b) + a % b :=
 Eq.symm (Int.ediv_add_emod a b)

example (a b : ℤ) : b ≠ 0 → 0 ≤ a % b :=
 Int.emod_nonneg a

example (a b : ℤ) : b ≠ 0 → a % b < |b| :=
 Int.emod_lt_abs a

```

일반적인 환에서 원소 \(a\)가 \(1\)을 나누면 *단원(unit)* 이라고 합니다.
또 0이 아닌 원소 \(a\)가
단원이 아닌 두 원소의 곱 \(a = bc\)로 쓸 수 없으면 *기약(irreducible)* 이라고 합니다.
정수에서는 모든 기약 원소가 *소(prime)* 입니다.
즉 \(a\)가 곱 \(bc\)를 나누면 \(b\)나 \(c\) 중 하나를 나눕니다.
하지만 다른 환에서는 이 성질이 실패할 수 있습니다.
예를 들어 \(\Bbb{Z}[\sqrt{-5}]\)에서는

\[6 = 2 \cdot 3 = (1 + \sqrt{-5})(1 - \sqrt{-5}),\]

이고,
\(2\), \(3\), \(1 + \sqrt{-5}\), \(1 - \sqrt{-5}\)는 모두 기약이지만 소는 아닙니다.
예를 들어 `2`는
\((1 + \sqrt{-5})(1 - \sqrt{-5})\)를 나누지만,
각 인수 하나하나는 나누지 못합니다.
특히 이 경우에는 유일 인수분해(unique factorization)가 깨져,
숫자 `6`을 기약 원소들의 곱으로 여러 방식으로 분해할 수 있습니다.

반면 모든 유클리드 영역은 유일 인수분해 영역(unique factorization domain)이고,
따라서 모든 기약 원소가 소가 됩니다.
유클리드 영역의 공리는 모든 0이 아닌 원소를
유한 개의 기약 원소 곱으로 쓸 수 있음을 함의합니다.
또 유클리드 알고리듬(Euclidean algorithm)을 사용해
임의의 두 0이 아닌 원소 `a`, `b`의 최대공약수(greatest common divisor)를 구할 수 있음을 함의합니다.
즉 다른 모든 공약수(common divisor)가 그것을 나누는 그런 원소를 찾을 수 있습니다.
이로부터 기약 원소 분해는 단원의 곱셈을 제외하면 유일하다는 사실이 따라옵니다.

이제 노름을
\(N(a + bi) = (a + bi)(a - bi) = a^2 + b^2\)로 정의하면,
가우스 정수가 유클리드 영역이 됨을 보이겠습니다.
여기서 \(a - bi\)는 \(a + bi\)의 *켤레(conjugate)* 입니다.
임의의 복소수 \(x\), \(y\)에 대해 \(N(xy) = N(x)N(y)\)라는 것은 쉽게 확인할 수 있습니다.

이 노름이 가우스 정수를 유클리드 영역으로 만든다는 것을 보이려면,
첫 번째 성질만이 까다롭습니다.
적절한 `q`, `r`를 찾아
\(a + bi = (c + di) q + r\)로 쓰고 싶다고 합시다.
`a + bi`, `c + di`를 복소수로 보고 나누면,

\[\frac{a + bi}{c + di} = \frac{(a + bi)(c - di)}{(c + di)(c-di)} =
 \frac{ac + bd}{c^2 + d^2} + \frac{bc -ad}{c^2+d^2} i.\]

실수부와 허수부는 정수가 아닐 수도 있지만,
가장 가까운 정수(nearest integer) \(u\), \(v\)로 반올림(round)할 수 있습니다.
그러면 오른쪽을 \((u + vi) + (u' + v'i)\)라고 쓸 수 있고,
여기서 \(u' + v'i\)는 남는 부분입니다.
이때 \(|u'| \le 1/2\), \(|v'| \le 1/2\)이므로,

\[N(u' + v' i) = (u')^2 + (v')^2 \le 1/4 + 1/4 \le 1/2.\]

여기에 `c + di`를 곱하면,

\[a + bi = (c + di) (u + vi) + (c + di) (u' + v'i).\]

따라서 `q = u + vi`, `r = (c + di)(u' + v'i)`로 두면
\(a + bi = (c + di) q + r\)이고,
남은 일은 \(N(r)\)을 제한하는 것입니다.

\[N(r) = N(c + di)N(u' + v'i) \le N(c + di) \cdot 1/2 < N(c + di).\]

방금 한 논증은 가우스 정수를 복소수의 부분집합으로 보아야 합니다.
따라서 Lean에서 이를 형식화하는 한 가지 방법은
가우스 정수를 복소수에 넣고(embed),
정수를 가우스 정수에 넣고,
실수에서 정수로 가는 반올림 함수를 정의하고,
이 수 체계들 사이를 오갈 때 매우 세심하게 처리하는 것입니다.
실제로 Mathlib은 정확히 이 접근을 택합니다.
가우스 정수는 *이차 정수(quadratic integers)* 환의 특별한 경우로 구성됩니다.
관련 파일은 [GaussianInt.lean](https://github.com/leanprover-community/mathlib4/blob/master/Mathlib/NumberTheory/Zsqrtd/GaussianInt.lean)입니다.

여기서는 대신 정수 안에서 머무르는 논증을 수행하겠습니다.
이는 수학 형식화(formalizing mathematics)에서 자주 맞닥뜨리는 선택을 잘 보여 줍니다.
라이브러리에 아직 없는 개념이나 기계를 요구하는 논증을 형식화할 때는,
그 개념과 기계를 새로 형식화하거나,
이미 있는 개념과 기계를 활용하도록 논증을 바꾸는 두 가지 길이 있습니다.
첫 번째 선택은 결과가 다른 맥락에서도 재사용(reuse)될 수 있다면 대체로 좋은 투자입니다.
하지만 실용적(pragmatic) 관점에서는,
때로 더 초등적인 증명(elementary proof)을 찾는 편이 더 효율적입니다.

정수에 대한 보통의 몫-나머지 정리(quotient-remainder theorem)는,
모든 \(a\)와 0이 아닌 \(b\)에 대해
\(a = bq + r\), \(0 \le r < b\)를 만족하는 \(q\), \(r\)가 존재한다고 말합니다.
여기서는 약간 변형된 버전,
즉 \(a = bq' + r'\)이고 \(|r'| \le b/2\)인 \(q'\), \(r'\)가 존재한다는 명제를 사용하겠습니다.
첫 번째 정리의 `r`이 `r ≤ b/2`를 만족하면 `q' = q`, `r' = r`로 두면 되고,
그렇지 않으면 `q' = q + 1`, `r' = r - b`로 둘 수 있습니다.
Heather Macbeth가 더 우아한 접근을 제안해 주었는데,
경우 나누기(definition by cases)를 피합니다.
그 방법은 나누기 전에 `a`에 `b / 2`를 더하고,
나머지에서 다시 `b / 2`를 빼는 것입니다.

```
def div' (a b : ℤ) :=
 (a + b / 2) / b

def mod' (a b : ℤ) :=
 (a + b / 2) % b - b / 2

theorem div'_add_mod' (a b : ℤ) : b * div' a b + mod' a b = a := by
 rw [div', mod']
 linarith [Int.ediv_add_emod (a + b / 2) b]

theorem abs_mod'_le (a b : ℤ) (h : 0 < b) : |mod' a b| ≤ b / 2 := by
 rw [mod', abs_le]
 constructor
 · linarith [Int.emod_nonneg (a + b / 2) h.ne']
 have := Int.emod_lt_of_pos (a + b / 2) h
 have := Int.ediv_add_emod b 2
 have := Int.emod_lt_of_pos b zero_lt_two
 linarith

```

여기서도 오랜 친구 `linarith`가 등장합니다.
또 `mod'`를 `div'`로 표현하는 정리도 필요합니다.

```
theorem mod'_eq (a b : ℤ) : mod' a b = a - b * div' a b := by linarith [div'_add_mod' a b]

```

또 \(x^2 + y^2 = 0\)이 정확히 \(x = 0\)이고 \(y = 0\)일 때와 동치라는 사실도 사용할 것입니다.
연습문제로, 이것이 임의의 순서환(ordered ring)에서 성립함을 증명해 보세요.

```
theorem sq_add_sq_eq_zero {α : Type*} [Ring α] [LinearOrder α] [IsStrictOrderedRing α]
 (x y : α) : x ^ 2 + y ^ 2 = 0 ↔ x = 0 ∧ y = 0 := by
 sorry

```

이 절의 나머지 정의와 정리는 모두 `GaussInt` 네임스페이스 안에 두겠습니다.
먼저 `norm` 함수를 정의하고,
그 성질 몇 가지를 증명해 보세요.
모든 증명은 짧습니다.

```
def norm (x : GaussInt) :=
 x.re ^ 2 + x.im ^ 2

@[simp]
theorem norm_nonneg (x : GaussInt) : 0 ≤ norm x := by
 sorry
theorem norm_eq_zero (x : GaussInt) : norm x = 0 ↔ x = 0 := by
 sorry
theorem norm_pos (x : GaussInt) : 0 < norm x ↔ x ≠ 0 := by
 sorry
theorem norm_mul (x y : GaussInt) : norm (x * y) = norm x * norm y := by
 sorry

```

다음으로 켤레(conjugate) 함수를 정의합니다.

```
def conj (x : GaussInt) : GaussInt :=
 ⟨x.re, -x.im⟩

@[simp]
theorem conj_re (x : GaussInt) : (conj x).re = x.re :=
 rfl

@[simp]
theorem conj_im (x : GaussInt) : (conj x).im = -x.im :=
 rfl

theorem norm_conj (x : GaussInt) : norm (conj x) = norm x := by simp [norm]

```

마지막으로 가우스 정수의 나눗셈 `x / y`를 정의합니다.
이는 복소수 몫(complex quotient)을 가장 가까운 가우스 정수로 반올림하는 정의입니다.
이를 위해 맞춤형 `Int.div'`를 사용합니다.
위에서 계산했듯,
`x = a + bi`, `y = c + di`이면
`x / y`의 실수부와 허수부는 각각

\[\frac{ac + bd}{c^2 + d^2} \quad \text{and} \quad \frac{bc -ad}{c^2+d^2},\]

에 가장 가까운 정수입니다.
여기서 분자들은 \((a + bi)(c - di)\)의 실수부와 허수부이고,
분모는 모두 `c + di`의 노름과 같습니다.

```
instance : Div GaussInt :=
 ⟨fun x y ↦ ⟨Int.div' (x * conj y).re (norm y), Int.div' (x * conj y).im (norm y)⟩⟩

```

`x / y`를 정의했으니,
나머지 `x % y`는 `x - (x / y) * y`로 정의합니다.
위와 마찬가지로 정의를 `div_def`, `mod_def` 정리에 기록해 두면
`simp`, `rw`에서 유용합니다.

```
instance : Mod GaussInt :=
 ⟨fun x y ↦ x - y * (x / y)⟩

theorem div_def (x y : GaussInt) :
 x / y = ⟨Int.div' (x * conj y).re (norm y), Int.div' (x * conj y).im (norm y)⟩ :=
 rfl

theorem mod_def (x y : GaussInt) : x % y = x - y * (x / y) :=
 rfl

```

이 정의들로부터 모든 `x`, `y`에 대해 `x = y * (x / y) + x % y`가 바로 나오므로,
남은 일은 `y ≠ 0`일 때 `x % y`의 노름이 `y`의 노름보다 작다는 것을 보이는 것입니다.

우리는 방금 `x / y`의 실수부와 허수부를 각각
`div' (x * conj y).re (norm y)`와
`div' (x * conj y).im (norm y)`로 정의했습니다.
계산해 보면,

> 
> `(x % y) * conj y = (x - x / y * y) * conj y = x * conj y - x / y * (y * conj y)`
> 
> 

입니다.
오른쪽의 실수부와 허수부는 정확히
`mod' (x * conj y).re (norm y)`와
`mod' (x * conj y).im (norm y)`입니다.
`div'`, `mod'`의 성질에 의해,
이들은 `norm y / 2` 이하임이 보장됩니다.
따라서

> 
> `norm ((x % y) * conj y) ≤ (norm y / 2)^2 + (norm y / 2)^2 ≤ (norm y / 2) * norm y`.
> 
> 

반면,

> 
> `norm ((x % y) * conj y) = norm (x % y) * norm (conj y) = norm (x % y) * norm y`.
> 
> 

이를 `norm y`로 나누면
`norm (x % y) ≤ (norm y) / 2 < norm y`를 얻어 원하는 바가 됩니다.

다음 증명은 이 다소 복잡한 계산을 그대로 수행합니다.
세부를 따라가 보면서,
더 깔끔한 논증이 가능한지도 생각해 보세요.

```
theorem norm_mod_lt (x : GaussInt) {y : GaussInt} (hy : y ≠ 0) :
 (x % y).norm < y.norm := by
 have norm_y_pos : 0 < norm y := by rwa [norm_pos]
 have H1 : x % y * conj y = ⟨Int.mod' (x * conj y).re (norm y), Int.mod' (x * conj y).im (norm y)⟩
 · ext <;> simp [Int.mod'_eq, mod_def, div_def, norm] <;> ring
 have H2 : norm (x % y) * norm y ≤ norm y / 2 * norm y
 · calc
 norm (x % y) * norm y = norm (x % y * conj y) := by simp only [norm_mul, norm_conj]
 _ = |Int.mod' (x.re * y.re + x.im * y.im) (norm y)| ^ 2
 + |Int.mod' (-(x.re * y.im) + x.im * y.re) (norm y)| ^ 2 := by simp [H1, norm, sq_abs]
 _ ≤ (y.norm / 2) ^ 2 + (y.norm / 2) ^ 2 := by gcongr <;> apply Int.abs_mod'_le _ _ norm_y_pos
 _ = norm y / 2 * (norm y / 2 * 2) := by ring
 _ ≤ norm y / 2 * norm y := by gcongr; apply Int.ediv_mul_le; norm_num
 calc norm (x % y) ≤ norm y / 2 := le_of_mul_le_mul_right H2 norm_y_pos
 _ < norm y := by
 apply Int.ediv_lt_of_lt_mul
 · norm_num
 · linarith

```

이제 거의 다 왔습니다.
`norm` 함수는 가우스 정수를 0 이상인 정수(nonnegative integer)로 보냅니다.
우리가 필요한 것은 가우스 정수를 자연수(natural number)로 보내는 함수이고,
이를 위해 `norm`에 정수를 자연수로 보내는 `Int.natAbs`를 합성합니다.
다음 두 보조정리 중 첫 번째는
노름을 자연수로 갔다가 다시 정수로 올려도 값이 바뀌지 않음을 말하고,
두 번째는 노름이 감소한다는 사실을 자연수 버전으로 다시 표현합니다.

```
theorem coe_natAbs_norm (x : GaussInt) : (x.norm.natAbs : ℤ) = x.norm :=
 Int.natAbs_of_nonneg (norm_nonneg _)

theorem natAbs_norm_mod_lt (x y : GaussInt) (hy : y ≠ 0) :
 (x % y).norm.natAbs < y.norm.natAbs := by
 apply Int.ofNat_lt.1
 simp only [Int.natCast_natAbs, abs_of_nonneg, norm_nonneg]
 exact norm_mod_lt x hy

```

또 유클리드 영역의 노름 함수가 만족해야 하는 두 번째 핵심 성질도 보여야 합니다.

```
theorem not_norm_mul_left_lt_norm (x : GaussInt) {y : GaussInt} (hy : y ≠ 0) :
 ¬(norm (x * y)).natAbs < (norm x).natAbs := by
 apply not_lt_of_ge
 rw [norm_mul, Int.natAbs_mul]
 apply le_mul_of_one_le_right (Nat.zero_le _)
 apply Int.ofNat_le.1
 rw [coe_natAbs_norm]
 exact Int.add_one_le_of_lt ((norm_pos _).mpr hy)

```

이제 모든 것을 합쳐 가우스 정수가 유클리드 영역의 인스턴스임을 보일 수 있습니다.
우리는 앞서 정의한 몫과 나머지 함수를 사용합니다.
Mathlib의 유클리드 영역 정의는 위에서 제시한 것보다 더 일반적이며,
나머지가 어떤 잘기초 측도(well-founded measure)에 대해 감소함을 보일 수 있게 합니다.
자연수 값을 갖는 노름 함수를 비교하는 것은 그 특수한 경우이고,
이 경우 필요한 성질이 바로
`natAbs_norm_mod_lt`와 `not_norm_mul_left_lt_norm`입니다.

```
instance : EuclideanDomain GaussInt :=
 { GaussInt.instCommRing with
 quotient := (· / ·)
 remainder := (· % ·)
 quotient_mul_add_remainder_eq :=
 fun x y ↦ by rw [mod_def, add_comm] ; ring
 quotient_zero := fun x ↦ by
 simp [div_def, norm, Int.div']
 rfl
 r := (measure (Int.natAbs ∘ norm)).1
 r_wellFounded := (measure (Int.natAbs ∘ norm)).2
 remainder_lt := natAbs_norm_mod_lt
 mul_left_not_lt := not_norm_mul_left_lt_norm }

```

즉각적인 결론 하나는,
가우스 정수에서는 소(prime)와 기약(irreducible)의 개념이 일치한다는 것입니다.

```
example (x : GaussInt) : Irreducible x ↔ Prime x :=
 irreducible_iff_prime

```


# 8. 계층(Hierarchies)

우리는 [7장](C07_Structures.html#structures)에서 군(group)의 클래스를 정의하고 그 인스턴스(instance)를 만드는 방법,
그리고 이어서 가환환(commutative ring) 클래스의 인스턴스를 만드는 방법을 보았습니다.
하지만 그 사이에는 당연히 계층(hierarchy)이 있습니다.
가환환은 특히 가법군(additive group)이기도 합니다.
이 장에서는 이런 계층을 구축하는 방법을 살펴봅니다.
이러한 계층은 수학의 모든 분야에 등장하지만,
이 장에서는 대수학(algebra) 예제에 초점을 맞춥니다.

기존 계층을 사용하는 법을 더 논의하기 전에 계층 구축을 다루는 것이 조금 이르다고 느껴질 수도 있습니다.
하지만 계층을 사용하려면 그 밑바탕 기술(technology)에 대한 어느 정도의 이해가 필요합니다.
따라서 이 장은 우선 너무 세세한 내용을 외우려 하기보다 한 번 읽고,
다음 장들을 본 뒤 다시 돌아와 두 번째로 읽는 편이 좋습니다.

이 장에서는 Mathlib에 이미 있는 여러 대상을 더 단순한 버전으로 다시 정의합니다.
따라서 우리 버전과 원래 버전을 구분하기 위해 첨자(subscript)를 붙입니다.
예를 들어 `Ring₁`은 `Ring`의 우리 버전입니다.
그리고 구조를 형식화하는 더 강력한 방법을 점차 설명할 것이므로,
이 첨자는 때때로 1보다 더 커질 것입니다.

## 8.1. 기초(Basics)

Lean의 모든 계층의 맨 아래에는 데이터를 담는 클래스(data-carrying class)가 있습니다.
다음 클래스는 주어진 타입 `α`에 `one`이라 불리는 특별한 원소(distinguished element)가 주어졌음을 기록합니다.
이 단계에서는 아직 아무 성질도 요구하지 않습니다.

```
class One₁ (α : Type) where
 /-- 단위원(one) 원소. -/
 one : α

```

이 장에서는 클래스를 훨씬 더 많이 사용할 것이므로,
`class` 명령이 정확히 무엇을 하는지 좀 더 자세히 이해할 필요가 있습니다.
먼저 위 `class` 명령은 매개변수 `α : Type`와 하나의 필드 `one`을 가진 구조체 `One₁`를 정의합니다.
동시에 이 구조체를 클래스(class)로 표시하여,
`One₁ α` 타입의 인수가 대괄호(square bracket) 안에 나타나면
인스턴스 탐색(instance resolution) 절차로 추론될 수 있게 합니다.
이 두 효과는 `structure` 명령과 `class` 속성(attribute)을 결합해서,
즉 `@[class] structure`로도 얻을 수 있습니다.
하지만 `class` 명령은 추가로 `One₁` 자신의 필드들 안에서
`One₁ α`가 인스턴스-암묵 인수(instance-implicit argument)로 나타나도록 보장합니다.
다음을 비교해 보세요.

```
#check One₁.one -- One₁.one {α : Type} [self : One₁ α] : α

@[class] structure One₂ (α : Type) where
 /-- 단위원(one) 원소. -/
 one : α

#check One₂.one

```

두 번째 `#check`에서는 `self : One₂ α`가 명시적 인수(explicit argument)라는 것을 볼 수 있습니다.
이제 첫 번째 버전이 실제로 명시적 인수 없이도 쓰일 수 있음을 확인해 봅시다.

```
example (α : Type) [One₁ α] : α := One₁.one

```

덧붙이면, 위 예제에서 `One₁ α`를 인스턴스-암묵으로 표시하는 것은
해당 선언의 *사용*에만 영향을 주므로 약간은 과한 일처럼 보일 수 있습니다.
왜냐하면 `example` 명령이 만든 선언은 재사용되지 않기 때문입니다.
하지만 이렇게 하면 그 인수에 이름을 붙이지 않아도 되고,
무엇보다 `One₁ α` 인수를 인스턴스-암묵으로 표시하는 좋은 습관을 들일 수 있습니다.

또 한 가지는, 이 모든 것이 Lean이 `α`가 무엇인지 알 때만 작동한다는 점입니다.
위 예제에서 타입 지정(type ascription) `: α`를 빼면,
Lean은 다음과 비슷한 오류 메시지를 냅니다.
`typeclass instance problem is stuck, it is often due to metavariables One₁ (?m.263 α)`.
여기서 `?m.263 α`는 “`α`에 의존하는 어떤 타입”을 뜻하고,
263은 자동 생성된 식별 번호입니다.
이 문제를 피하는 또 다른 방법은 다음처럼 타입 주석(type annotation)을 쓰는 것입니다.

```
example (α : Type) [One₁ α] := (One₁.one : α)

```

이 문제는 [3.6절](C03_Logic.html#sequences-and-convergence)에서 수열의 극한을 다룰 때도
이미 겪었을 수 있습니다.
예를 들어 `0 < 1`이라고 쓸 때,
그것이 자연수에 대한 부등식인지 실수에 대한 부등식인지 Lean에 알려 주지 않으면 같은 종류의 문제가 생깁니다.

이제 `One₁.one`에 표기(notation)를 부여하겠습니다.
기본 내장 표기 `1`과 충돌하고 싶지 않으므로 `𝟙`을 쓰겠습니다.
다음 명령으로 이를 할 수 있습니다.
첫 줄은 `One₁.one`의 문서를 `𝟙` 기호의 문서로도 쓰라고 Lean에 지시합니다.

```
@[inherit_doc]
notation "𝟙" => One₁.one

example {α : Type} [One₁ α] : α := 𝟙

example {α : Type} [One₁ α] : (𝟙 : α) = 𝟙 := rfl

```

다음으로 이항 연산(binary operation)을 기록하는 데이터 클래스가 필요합니다.
아직 덧셈과 곱셈 중 어느 쪽으로 정할지 결정하지 않을 것이므로,
여기서는 다이아몬드 기호 `⋄`를 사용하겠습니다.

```
class Dia₁ (α : Type) where
 dia : α → α → α

infixl:70 " ⋄ " => Dia₁.dia

```

`One₁` 예제와 마찬가지로,
이 단계에서는 연산에 아무 성질도 요구하지 않습니다.
이제 `⋄`로 표기되는 연산이 결합적이라는 사실을 담은 반군(semigroup) 구조 클래스를 정의해 봅시다.
우선은 `Dia₁` 인스턴스 하나와,
`⋄`의 결합법칙을 말하는 `Prop` 값 필드 `dia_assoc`를 가진 구조체를 수작업으로 정의합니다.

```
class Semigroup₀ (α : Type) where
 toDia₁ : Dia₁ α
 /-- 다이아몬드 연산(diamond operation)은 결합적(associative)이다. -/
 dia_assoc : ∀ a b c : α, a ⋄ b ⋄ c = a ⋄ (b ⋄ c)

```

여기서 `dia_assoc`를 적을 때는 이미 정의된 필드 `toDia₁`가 로컬 문맥(local context)에 있으므로,
Lean은 `a ⋄ b`의 의미를 만들기 위해 `Dia₁ α` 인스턴스를 찾을 때 그것을 사용할 수 있습니다.
하지만 이 `toDia₁` 필드는 타입 클래스 인스턴스 데이터베이스(type class instance database)에 자동으로 들어가지는 않습니다.
그래서 `example {α : Type} [Semigroup₁ α] (a b : α) : α := a ⋄ b` 같은 선언은
`failed to synthesize instance Dia₁ α` 오류와 함께 실패합니다.

이를 고치려면 나중에 `instance` 속성을 붙이면 됩니다.

```
attribute [instance] Semigroup₀.toDia₁

example {α : Type} [Semigroup₀ α] (a b : α) : α := a ⋄ b

```

하지만 이제 계층을 더 쌓기 전에,
`toDia₁` 필드를 추가할 때 다른 구문을 써야 합니다.
그래야 Lean이 `Dia₁ α`의 필드들을 `Semigroup₁` 자신의 필드인 것처럼 취급합니다.
이 방식은 `toDia₁` 인스턴스도 자동으로 추가해 주므로 편리합니다.
`class` 명령은 이를 위해 `extends` 구문을 지원합니다.

```
class Semigroup₁ (α : Type) extends toDia₁ : Dia₁ α where
 /-- 다이아몬드 연산(diamond operation)은 결합적(associative)이다. -/
 dia_assoc : ∀ a b c : α, a ⋄ b ⋄ c = a ⋄ (b ⋄ c)

example {α : Type} [Semigroup₁ α] (a b : α) : α := a ⋄ b

```

이 구문은 `structure` 명령에서도 사용할 수 있습니다.
다만 그 경우에는 `toDia₁` 같은 필드를 직접 쓰는 수고를 덜어 줄 뿐,
`structure`에서는 인스턴스를 따로 정의하지 않으므로 자동 등록까지는 되지 않습니다.

`extends` 구문에서 필드 이름 `toDia₁`은 생략 가능합니다.
기본적으로는 확장하는 클래스 이름 앞에 `to`를 붙인 이름을 사용합니다.

```
class Semigroup₂ (α : Type) extends Dia₁ α where
 /-- 다이아몬드 연산(diamond operation)은 결합적(associative)이다. -/
 dia_assoc : ∀ a b c : α, a ⋄ b ⋄ c = a ⋄ (b ⋄ c)

```

이제 `⋄` 연산과 특별한 원소 `𝟙`을 결합하고,
이 원소가 양쪽에서 중립원(neutral element)임을 공리로 추가해 봅시다.

```
class DiaOneClass₁ (α : Type) extends One₁ α, Dia₁ α where
 /-- `one`은 diamond에 대한 왼쪽 항등원(left neutral element)이다. -/
 one_dia : ∀ a : α, 𝟙 ⋄ a = a
 /-- `one`은 diamond에 대한 오른쪽 항등원(right neutral element)이다. -/
 dia_one : ∀ a : α, a ⋄ 𝟙 = a

```

다음 예제에서는 `α`가 `DiaOneClass₁` 구조를 가진다고 알려 주고,
`Dia₁` 인스턴스와 `One₁` 인스턴스를 모두 쓰는 성질을 적습니다.
Lean이 이 인스턴스들을 어떻게 찾는지 보기 위해 추적(trace) 옵션을 켭니다.
그 결과는 Infoview에서 볼 수 있습니다.
기본적으로는 다소 축약되어 보이지만,
검은 화살표가 붙은 줄을 눌러 펼칠 수 있습니다.
타입 정보(type information)가 충분치 않아 실패한 시도도 함께 보이고,
성공한 시도 안에는 `extends` 구문이 생성한 인스턴스들이 실제로 사용됩니다.

```
set_option trace.Meta.synthInstance true in
example {α : Type} [DiaOneClass₁ α] (a b : α) : Prop := a ⋄ b = 𝟙

```

기존 클래스를 조합할 때는 반드시 새 필드를 넣을 필요는 없습니다.
따라서 모노이드(monoid)는 단순히 다음처럼 정의할 수 있습니다.

```
class Monoid₁ (α : Type) extends Semigroup₁ α, DiaOneClass₁ α

```

겉보기에 이 정의는 아주 단순해 보이지만,
중요한 미묘함(subtlety)을 숨기고 있습니다.
`Semigroup₁ α`와 `DiaOneClass₁ α`는 둘 다 `Dia₁ α`를 확장하므로,
`Monoid₁ α` 인스턴스 하나가 `α` 위에 서로 무관한 두 개의 `⋄` 연산을 주는 것처럼 보일 수 있습니다.
하나는 `Monoid₁.toSemigroup₁`에서 오고,
다른 하나는 `Monoid₁.toDiaOneClass₁`에서 온다고 생각할 수 있기 때문입니다.

실제로 다음처럼 모노이드 클래스를 손으로 만들면,

```
class Monoid₂ (α : Type) where
 toSemigroup₁ : Semigroup₁ α
 toDiaOneClass₁ : DiaOneClass₁ α

```

정말로 서로 관계없는 두 연산
`Monoid₂.toSemigroup₁.toDia₁.dia`와
`Monoid₂.toDiaOneClass₁.toDia₁.dia`가 생깁니다.

하지만 `extends` 구문으로 생성된 버전은 이런 결함을 갖지 않습니다.

```
example {α : Type} [Monoid₁ α] :
 (Monoid₁.toSemigroup₁.toDia₁.dia : α → α → α) = Monoid₁.toDiaOneClass₁.toDia₁.dia := rfl

```

즉 `class` 명령이 여기서 우리를 위해 약간의 “마법”을 수행한 셈입니다.
(`structure` 명령도 마찬가지입니다.)
클래스들이 실제로 어떤 필드를 가지는지 보는 쉬운 방법은 생성자(constructor)를 확인하는 것입니다.
다음을 비교해 보세요.

```
/- Monoid₂.mk {α : Type} (toSemigroup₁ : Semigroup₁ α) (toDiaOneClass₁ : DiaOneClass₁ α) : Monoid₂ α -/
#check Monoid₂.mk

/- Monoid₁.mk {α : Type} [toSemigroup₁ : Semigroup₁ α] [toOne₁ : One₁ α] (one_dia : ∀ (a : α), 𝟙 ⋄ a = a) (dia_one : ∀ (a : α), a ⋄ 𝟙 = a) : Monoid₁ α -/
#check Monoid₁.mk

```

이를 보면 `Monoid₁`은 예상대로 `Semigroup₁ α`를 인수로 받지만,
겹칠(overlap) 수 있는 `DiaOneClass₁ α` 전체를 받지 않고,
대신 겹치지 않는 부분만 분해해서 포함합니다.
그리고 `Monoid₁.toDiaOneClass₁` 인스턴스도 자동 생성하는데,
이는 필드가 아니라 기대되는 시그니처(signature)를 가진 선언입니다.
사용자 입장에서는 확장된 두 클래스 `Semigroup₁`, `DiaOneClass₁` 사이의 대칭성이 다시 복원됩니다.

```
#check Monoid₁.toSemigroup₁
#check Monoid₁.toDiaOneClass₁

```

이제 군(group)을 정의할 준비가 거의 끝났습니다.
모노이드 구조에 모든 원소의 역원(inverse)의 존재를 주장하는 필드를 추가할 수도 있습니다.
하지만 그러면 그 역원을 다시 꺼내 쓰기 위해 추가 작업이 필요합니다.
실제로는 이것을 데이터로 넣는 편이 더 편리합니다.
재사용성(reusability)을 높이기 위해,
먼저 새 데이터 클래스 하나를 정의하고 표기를 붙이겠습니다.

```
class Inv₁ (α : Type) where
 /-- 역원(inversion) 함수. -/
 inv : α → α

@[inherit_doc]
postfix:max "⁻¹" => Inv₁.inv

class Group₁ (G : Type) extends Monoid₁ G, Inv₁ G where
 inv_dia : ∀ a : G, a⁻¹ ⋄ a = 𝟙

```

겉보기에 이 정의는 너무 약해 보일 수 있습니다.
`a⁻¹`이 `a`의 왼쪽 역원(left-inverse)이라는 것만 요구하기 때문입니다.
하지만 오른쪽도 자동으로 따라옵니다.
이를 보이려면 먼저 다음 보조정리가 필요합니다.

```
lemma left_inv_eq_right_inv₁ {M : Type} [Monoid₁ M] {a b c : M} (hba : b ⋄ a = 𝟙) (hac : a ⋄ c = 𝟙) : b = c := by
 rw [← DiaOneClass₁.one_dia c, ← hba, Semigroup₁.dia_assoc, hac, DiaOneClass₁.dia_one b]

```

이 정리에서는 전체 이름(full name)을 계속 써야 해서 꽤 번거롭습니다.
게다가 어떤 사실이 계층의 어느 부분에서 오는지 알고 있어야 합니다.
이를 완화하는 한 가지 방법은 `export` 명령으로 그 사실들을 루트 네임스페이스(root namespace)의 정리로 복사해 오는 것입니다.

```
export DiaOneClass₁ (one_dia dia_one)
export Semigroup₁ (dia_assoc)
export Group₁ (inv_dia)

```

그러면 위 증명을 다음처럼 다시 쓸 수 있습니다.

```
example {M : Type} [Monoid₁ M] {a b c : M} (hba : b ⋄ a = 𝟙) (hac : a ⋄ c = 𝟙) : b = c := by
 rw [← one_dia c, ← hba, dia_assoc, hac, dia_one b]

```

이제 여러분 차례입니다.
우리의 대수적 구조에 대해 몇 가지를 증명해 보세요.

```
lemma inv_eq_of_dia [Group₁ G] {a b : G} (h : a ⋄ b = 𝟙) : a⁻¹ = b :=
 sorry

lemma dia_inv [Group₁ G] (a : G) : a ⋄ a⁻¹ = 𝟙 :=
 sorry

```

이제 환(ring)을 정의하고 싶지만,
심각한 문제가 하나 있습니다.
한 타입 위의 환 구조는
가법군(additive group) 구조와 곱셈 모노이드(multiplicative monoid) 구조를 동시에 포함하고,
그 상호작용에 대한 성질도 포함합니다.
하지만 지금까지는 모든 연산의 표기를 `⋄` 하나로 고정해 두었습니다.
더 근본적으로는,
타입 클래스 시스템(type class system)은
각 타입이 각 타입 클래스의 인스턴스를 하나씩만 가진다고 가정합니다.
이 문제를 해결하는 방법은 여러 가지가 있습니다.
놀랍게도 Mathlib은 꽤 순진한 방식, 즉 가법 이론(additive theory)과 승법 이론(multiplicative theory)을
코드 생성(attribute)으로 거의 그대로 복제하는 방법을 씁니다.
구조와 클래스는 가법/승법 표기 양쪽으로 모두 정의되고,
`to_additive` 속성이 그것들을 연결합니다.
반군처럼 다중 상속(multiple inheritance)이 있는 경우에는,
자동 생성된 “대칭성 복원(symmetry-restoring)” 인스턴스들도 별도로 표시해야 합니다.
조금 기술적이므로 세부를 완전히 이해할 필요는 없습니다.
중요한 점은 정리들을 승법 표기 하나로만 적고 `to_additive`를 붙이면,
예를 들어 `left_inv_eq_right_inv'`의 가법 버전 `left_neg_eq_right_neg'`가 자동 생성된다는 것입니다.
이 가법 버전의 이름은 `whatsnew in` 명령으로 확인할 수 있습니다.

```
class AddSemigroup₃ (α : Type) extends Add α where
 /-- 덧셈(addition)은 결합적(associative)이다. -/
 add_assoc₃ : ∀ a b c : α, a + b + c = a + (b + c)

@[to_additive AddSemigroup₃]
class Semigroup₃ (α : Type) extends Mul α where
 /-- 곱셈(multiplication)은 결합적(associative)이다. -/
 mul_assoc₃ : ∀ a b c : α, a * b * c = a * (b * c)

class AddMonoid₃ (α : Type) extends AddSemigroup₃ α, AddZeroClass α

@[to_additive AddMonoid₃]
class Monoid₃ (α : Type) extends Semigroup₃ α, MulOneClass α

export Semigroup₃ (mul_assoc₃)
export AddSemigroup₃ (add_assoc₃)

whatsnew in
@[to_additive]
lemma left_inv_eq_right_inv' {M : Type} [Monoid₃ M] {a b c : M} (hba : b * a = 1) (hac : a * c = 1) : b = c := by
 rw [← one_mul c, ← hba, mul_assoc₃, hac, mul_one b]

#check left_neg_eq_right_neg'

```

이 기술을 갖추면 가환 반군(commutative semigroup), 가환 모노이드, 가환 군을 쉽게 정의할 수 있고,
이어서 환도 정의할 수 있습니다.

```
class AddCommSemigroup₃ (α : Type) extends AddSemigroup₃ α where
 add_comm : ∀ a b : α, a + b = b + a

@[to_additive AddCommSemigroup₃]
class CommSemigroup₃ (α : Type) extends Semigroup₃ α where
 mul_comm : ∀ a b : α, a * b = b * a

class AddCommMonoid₃ (α : Type) extends AddMonoid₃ α, AddCommSemigroup₃ α

@[to_additive AddCommMonoid₃]
class CommMonoid₃ (α : Type) extends Monoid₃ α, CommSemigroup₃ α

class AddGroup₃ (G : Type) extends AddMonoid₃ G, Neg G where
 neg_add : ∀ a : G, -a + a = 0

@[to_additive AddGroup₃]
class Group₃ (G : Type) extends Monoid₃ G, Inv G where
 inv_mul : ∀ a : G, a⁻¹ * a = 1

```

적절한 경우 정리에 `simp` 태그를 붙이는 것도 잊지 말아야 합니다.

```
attribute [simp] Group₃.inv_mul AddGroup₃.neg_add

```

그러면 표기를 표준적인 것으로 바꾸면서 어느 정도 반복은 생기지만,
적어도 `to_additive`가 승법 표기에서 가법 표기로 번역하는 작업을 대신해 줍니다.

```
@[to_additive]
lemma inv_eq_of_mul [Group₃ G] {a b : G} (h : a * b = 1) : a⁻¹ = b :=
 sorry

```

`to_additive`에 `simp` 속성까지 함께 붙이고,
그 속성이 가법 버전에도 전파되게 할 수 있다는 점도 알아 두세요.

```
@[to_additive (attr := simp)]
lemma Group₃.mul_inv {G : Type} [Group₃ G] {a : G} : a * a⁻¹ = 1 := by
 sorry

@[to_additive]
lemma mul_left_cancel₃ {G : Type} [Group₃ G] {a b c : G} (h : a * b = a * c) : b = c := by
 sorry

@[to_additive]
lemma mul_right_cancel₃ {G : Type} [Group₃ G] {a b c : G} (h : b*a = c*a) : b = c := by
 sorry

class AddCommGroup₃ (G : Type) extends AddGroup₃ G, AddCommMonoid₃ G

@[to_additive AddCommGroup₃]
class CommGroup₃ (G : Type) extends Group₃ G, CommMonoid₃ G

```

이제 환을 정의할 준비가 되었습니다.
설명을 위한 예시로,
여기서는 덧셈의 가환성을 환 정의에 넣지 않고,
그 대신 곧바로 `AddCommGroup₃` 인스턴스를 제공합니다.
Mathlib은 이렇게 하지 않습니다.
실제로는 이런 방식이 어떤 환 인스턴스도 더 쉽게 만들어 주지 않고,
또 Mathlib의 대수 계층은 반환(semiring)도 포함하는데,
반환에는 덧셈의 역원이 없으므로 아래 증명이 그대로 통하지 않기 때문입니다.
여기서 우리가 얻는 것은,
(이 사실을 아직 보지 못한 독자에게는) 좋은 연습문제이기도 하고,
부모 구조(parent structure)를 인스턴스 매개변수로 주고 추가 필드만 공급하는 문법의 예시이기도 합니다.
여기서 `Ring₃ R` 인수는 `AddCommGroup₃ R`가 요구하는 것 중 `add_comm`만 빼고 모두 제공합니다.

```
class Ring₃ (R : Type) extends AddGroup₃ R, Monoid₃ R, MulZeroClass R where
 /-- 곱셈(multiplication)은 덧셈에 대해 왼쪽 분배적(left distributive)이다. -/
 left_distrib : ∀ a b c : R, a * (b + c) = a * b + a * c
 /-- 곱셈(multiplication)은 덧셈에 대해 오른쪽 분배적(right distributive)이다. -/
 right_distrib : ∀ a b c : R, (a + b) * c = a * c + b * c

instance {R : Type} [Ring₃ R] : AddCommGroup₃ R :=
{ add_comm := by
 sorry }

```

물론 정수에 환 구조를 주는 것처럼,
구체적 인스턴스(concrete instance)를 만들 수도 있습니다.
(아래 인스턴스는 물론 Mathlib이 이미 해 둔 일을 활용합니다.)

```
instance : Ring₃ ℤ where
 add := (· + ·)
 add_assoc₃ := add_assoc
 zero := 0
 zero_add := by simp
 add_zero := by simp
 neg := (- ·)
 neg_add := by simp
 mul := (· * ·)
 mul_assoc₃ := mul_assoc
 one := 1
 one_mul := by simp
 mul_one := by simp
 zero_mul := by simp
 mul_zero := by simp
 left_distrib := Int.mul_add
 right_distrib := Int.add_mul

```

연습문제로 순서 관계(order relation)를 위한 간단한 계층도 만들어 볼 수 있습니다.
부분 순서(partial order)와 가환 모노이드(commutative monoid) 구조를 함께 갖고,
`∀ a b : α, a ≤ b → ∀ c : α, c * a ≤ c * b`를 만족하는 *순서 가환 모노이드(ordered commutative monoid)* 의 클래스를 정의해 보세요.
물론 아래 클래스들에 적절한 필드와 `extends` 절을 추가해야 합니다.

```
class LE₁ (α : Type) where
 /-- 크거나 같음(less-or-equal) 관계. -/
 le : α → α → Prop

@[inherit_doc] infix:50 " ≤₁ " => LE₁.le

class Preorder₁ (α : Type)

class PartialOrder₁ (α : Type)

class OrderedCommMonoid₁ (α : Type)

instance : OrderedCommMonoid₁ ℕ where

```

이제 여러 타입(types)이 얽힌 대수적 구조를 논의해 보겠습니다.
대표적인 예가 환 위의 가군(module)입니다.
가군이 무엇인지 모른다면,
그냥 벡터 공간(vector space)이라고 생각하고 우리의 환들이 모두 체(field)라고 생각해도 괜찮습니다.
이 구조들은 가환 가법군(commutative additive group)에 더해,
어떤 환의 원소에 의한 스칼라 곱(scalar multiplication)을 갖습니다.

먼저 타입 `α`의 원소가 타입 `β` 위에 스칼라 곱을 작용시키는 데이터 클래스부터 정의하고,
우결합(right associative) 표기를 붙입니다.

```
class SMul₃ (α : Type) (β : Type) where
 /-- 스칼라 곱(scalar multiplication). -/
 smul : α → β → β

infixr:73 " • " => SMul₃.smul

```

그다음 가군을 정의할 수 있습니다.
(가군이 익숙하지 않다면 계속 벡터 공간이라고 생각해도 됩니다.)

```
class Module₁ (R : Type) [Ring₃ R] (M : Type) [AddCommGroup₃ M] extends SMul₃ R M where
 zero_smul : ∀ m : M, (0 : R) • m = 0
 one_smul : ∀ m : M, (1 : R) • m = m
 mul_smul : ∀ (a b : R) (m : M), (a * b) • m = a • b • m
 add_smul : ∀ (a b : R) (m : M), (a + b) • m = a • m + b • m
 smul_add : ∀ (a : R) (m n : M), a • (m + n) = a • m + a • n

```

여기에는 흥미로운 점이 있습니다.
`R` 위의 환 구조가 매개변수라는 것은 놀랍지 않지만,
`AddCommGroup₃ M`도 `SMul₃ R M`처럼 `extends` 절에 들어가야 할 것처럼 보일 수 있습니다.
그렇게 하면 묘한 오류 메시지가 나옵니다.
`cannot find synthesization order for instance Module₁.toAddCommGroup₃ ...`라는 식의 메시지입니다.
이를 이해하려면,
그런 `extends` 절이 `Module₁.toAddCommGroup₃`라는 필드를 만들고,
그 필드가 인스턴스로 표시된다는 점을 떠올려야 합니다.
그러면 그 인스턴스의 시그니처는 오류 메시지에 나온 것처럼
`(R : Type) → [inst : Ring₃ R] → {M : Type} → [self : Module₁ R M] → AddCommGroup₃ M`가 됩니다.
이런 인스턴스가 데이터베이스에 들어 있으면,
Lean이 어떤 `M`에 대한 `AddCommGroup₃ M` 인스턴스를 찾을 때마다
주 임무(main quest)인 `Module₁ R M`를 찾기 전에,
먼저 전혀 특정되지 않은 타입 `R`과 `Ring₃ R` 인스턴스를 찾아 나서야 합니다.
오류 메시지의 `?R`, `?inst✝` 같은 메타변수(meta-variable)가 바로 그 부수 임무(side-quest)를 뜻합니다.
이런 `Module₁.toAddCommGroup₃` 인스턴스는
인스턴스 탐색 절차(instance resolution procedure)에 거대한 함정(trap)이 되므로,
`class` 명령이 아예 이를 설정하지 않도록 막습니다.

그렇다면 `extends SMul₃ R M`는 왜 괜찮을까요?
이것은
`Module₁.toSMul₃ : {R : Type} →  [inst : Ring₃ R] → {M : Type} → [inst_1 : AddCommGroup₃ M] → [self : Module₁ R M] → SMul₃ R M`
필드를 만듭니다.
여기서 목표 타입 `SMul₃ R M`은 `R`, `M`을 모두 언급하므로
이 필드를 인스턴스로 안전하게 사용할 수 있습니다.
기억하기 쉬운 규칙은 다음과 같습니다.
`extends` 절에 들어가는 각 클래스는
매개변수에 등장하는 모든 타입을 언급해야 합니다.

이제 첫 번째 가군 인스턴스를 만들어 봅시다.
환은 자기 자신 위의 가군입니다.
스칼라 곱은 환의 곱셈을 쓰면 됩니다.

```
instance selfModule (R : Type) [Ring₃ R] : Module₁ R R where
 smul := fun r s ↦ r*s
 zero_smul := zero_mul
 one_smul := one_mul
 mul_smul := mul_assoc₃
 add_smul := Ring₃.right_distrib
 smul_add := Ring₃.left_distrib

```

두 번째 예로,
모든 아벨 군(abelian group)은 `ℤ` 위의 가군입니다.
(이것이 바로 스칼라를 가역(invertible)일 필요가 없는 것으로 일반화하는 이유 중 하나입니다.)
먼저 영원소와 덧셈을 가진 임의의 타입에 대해 자연수에 의한 스칼라 곱을 정의할 수 있습니다.
`n • a`는 `a + ⋯ + a`에서 `a`가 `n`번 나타나는 것으로 정의합니다.
그다음 `(-1) • a = -a`가 되게 하여 정수로 확장합니다.

```
def nsmul₁ {M : Type*} [Zero M] [Add M] : ℕ → M → M
 | 0, _ => 0
 | n + 1, a => a + nsmul₁ n a

def zsmul₁ {M : Type*} [Zero M] [Add M] [Neg M] : ℤ → M → M
 | Int.ofNat n, a => nsmul₁ n a
 | Int.negSucc n, a => -nsmul₁ n.succ a

```

이것이 실제로 가군 구조를 이룬다는 증명은 다소 장황하고,
지금 논의의 핵심은 아닙니다.
그래서 아래 공리들은 `sorry`로 남겨 둡니다.
이 `sorry`를 채우는 것은 요구하지 않습니다.
굳이 해 보고 싶다면 `nsmul₁`, `zsmul₁`에 대한 여러 보조정리를 먼저 세우는 편이 좋을 것입니다.

```
instance abGrpModule (A : Type) [AddCommGroup₃ A] : Module₁ ℤ A where
 smul := zsmul₁
 zero_smul := sorry
 one_smul := sorry
 mul_smul := sorry
 add_smul := sorry
 smul_add := sorry

```

하지만 더 중요한 문제는 이제 `ℤ` 자체에 대해
`ℤ` 위의 가군 구조가 둘 생겼다는 사실입니다.
`ℤ`가 아벨 군이므로 `abGrpModule ℤ`가 하나 있고,
환이므로 `selfModule ℤ`가 또 하나 있습니다.
이 두 가군 구조는 같은 아벨 군 구조에 대응하지만,
스칼라 곱이 같은지는 정의상(definitionally) 분명하지 않습니다.
실제로 같기는 하지만,
그것은 정의로 자명한 것이 아니라 증명이 필요한 사실입니다.
이것은 타입 클래스 인스턴스 탐색에는 매우 나쁜 소식이며,
이 계층을 사용하는 사람에게 큰 혼란을 줍니다.
Lean이 직접 인스턴스를 찾아 보라고 요청받으면 하나를 골라 주고,
다음처럼 어느 것을 골랐는지도 볼 수 있습니다.

```
#synth Module₁ ℤ ℤ -- abGrpModule ℤ

```

하지만 더 간접적인 상황에서는 Lean이 다른 쪽을 추론한 뒤 헷갈릴 수 있습니다.
이런 상황을 *나쁜 다이아몬드(bad diamond)* 라고 합니다.
여기서 diamond는 앞서 쓴 다이아몬드 연산 `⋄`와는 무관하고,
`ℤ`에서 `Module₁ ℤ ℤ`로 가는 경로가
`AddCommGroup₃ ℤ`를 거치는 경로와 `Ring₃ ℤ`를 거치는 경로,
두 갈래로 갈라지는 그림에서 온 이름입니다.

모든 다이아몬드가 나쁜 것은 아니라는 점도 중요합니다.
실제로 Mathlib에는 다이아몬드가 매우 많고,
이 장에서도 이미 많이 등장했습니다.
처음에 본 것처럼 `Monoid₁ α`에서 `Dia₁ α`로 가는 길은
`Semigroup₁ α`를 거칠 수도 있고 `DiaOneClass₁ α`를 거칠 수도 있지만,
`class` 명령이 처리해 준 덕분에 결과로 얻는 두 `Dia₁ α` 인스턴스는 정의상 같습니다.
특히 맨 아래에 `Prop` 값을 가지는 클래스가 있는 다이아몬드는
나쁠 수가 없습니다.
같은 명제의 두 증명은 정의상 동일하게 취급되기 때문입니다.

하지만 우리가 가군에서 만든 다이아몬드는 분명히 나쁩니다.
문제의 근원은 `smul` 필드가 데이터(data)이지 증명(proof)이 아니라는 점입니다.
게다가 두 경로가 주는 구성도 정의상 같지 않습니다.
이 문제를 튼튼하게 해결하는 방법은,
풍부한 구조(rich structure)에서 더 단순한 구조(poor structure)로 내려갈 때
항상 데이터를 *잊는(forget)* 방식으로만 가고,
새 데이터를 *정의하는* 방식으로 가지 않게 하는 것입니다.
이 잘 알려진 패턴은 *망각적 상속(forgetful inheritance)* 으로 불리며,
<https://inria.hal.science/hal-02463336v2>에서 자세히 논의됩니다.

우리의 구체적 상황에서는,
`AddMonoid₃`의 정의를 바꾸어 `nsmul` 데이터 필드를 포함시키고,
이 연산이 위에서 만든 표준적인 자연수 스칼라 곱과 증명 가능하게(provably) 같다는 `Prop` 값 필드들을 추가하면 됩니다.
아래 정의에서 `:=` 뒤에 붙은 것들이 바로 기본값(default value)입니다.
이 기본값 덕분에 대부분의 인스턴스는 예전과 거의 똑같이 만들 수 있습니다.
하지만 `ℤ`의 특수한 경우에는 원하는 구체적 값을 따로 줄 수 있습니다.

```
class AddMonoid₄ (M : Type) extends AddSemigroup₃ M, AddZeroClass M where
 /-- 자연수에 의한 곱셈(multiplication by a natural number). -/
 nsmul : ℕ → M → M := nsmul₁
 /-- `(0 : ℕ)`에 의한 곱셈은 `0`을 준다. -/
 nsmul_zero : ∀ x, nsmul 0 x = 0 := by intros; rfl
 /-- `(n + 1 : ℕ)`에 의한 곱셈은 예상한 대로 작동한다. -/
 nsmul_succ : ∀ (n : ℕ) (x), nsmul (n + 1) x = x + nsmul n x := by intros; rfl

instance mySMul {M : Type} [AddMonoid₄ M] : SMul ℕ M := ⟨AddMonoid₄.nsmul⟩

```

이제 `nsmul` 관련 필드를 직접 주지 않고도
곱(product) 모노이드 인스턴스를 만들 수 있는지 확인해 봅시다.

```
instance (M N : Type) [AddMonoid₄ M] [AddMonoid₄ N] : AddMonoid₄ (M × N) where
 add := fun p q ↦ (p.1 + q.1, p.2 + q.2)
 add_assoc₃ := fun a b c ↦ by ext <;> apply add_assoc₃
 zero := (0, 0)
 zero_add := fun a ↦ by ext <;> apply zero_add
 add_zero := fun a ↦ by ext <;> apply add_zero

```

이제 `ℤ`의 특수한 경우를 다뤄 봅시다.
여기서는 `ℕ`에서 `ℤ`로의 강제 형변환(coercion)과
`ℤ`의 곱셈을 사용해 `nsmul`을 만들고 싶습니다.
특히 증명 필드들이 위의 기본값보다 더 많은 일을 하고 있다는 점에 주목하세요.

```
instance : AddMonoid₄ ℤ where
 add := (· + ·)
 add_assoc₃ := Int.add_assoc
 zero := 0
 zero_add := Int.zero_add
 add_zero := Int.add_zero
 nsmul := fun n m ↦ (n : ℤ) * m
 nsmul_zero := Int.zero_mul
 nsmul_succ := fun n m ↦ show (n + 1 : ℤ) * m = m + n * m
 by rw [Int.add_mul, Int.add_comm, Int.one_mul]

```

이제 문제가 해결되었는지 확인해 봅시다.
Lean은 이미 자연수와 정수의 스칼라 곱을 알고 있으므로,
우리 인스턴스가 실제로 쓰이는지 확인하기 위해 `•` 표기 대신
`SMul.smul`을 호출하고,
위에서 정의한 인스턴스를 명시적으로 넣겠습니다.

```
example (n : ℕ) (m : ℤ) : SMul.smul (self := mySMul) n m = n * m := rfl

```

이 이야기는 이어서 군(group) 정의에 `zsmul` 필드를 넣는 식으로 계속 확장됩니다.
이제 여러분은 Mathlib에서 모노이드, 군, 환, 가군이 어떻게 정의되어 있는지 읽을 준비가 되었습니다.
실제 정의들은 거대한 계층의 일부라 더 복잡하지만,
그 원리는 모두 위에서 설명했습니다.

연습문제로,
앞서 만들었던 순서 관계 계층으로 돌아가
`LT₁` 타입 클래스를 추가해 `<₁` 표기를 갖게 하고,
모든 전순서(preorder)가 `≤₁`로부터 기본값(default value)으로 만들어지는 `<₁`를 함께 갖도록 해 보세요.
그리고 이 두 비교 연산자 사이의 자연스러운 관계를 말하는 `Prop` 값 필드도 넣어 보세요.

## 8.2. 사상(Morphisms)

지금까지 이 장에서는 수학적 구조의 계층을 만드는 법을 논의했습니다.
하지만 구조를 정의하는 일은 사상(morphism)까지 갖추어야 비로소 완성됩니다.
여기에는 두 가지 큰 접근이 있습니다.
가장 직접적인 방법은 함수에 대한 술어(predicate)를 정의하는 것입니다.

```
def isMonoidHom₁ [Monoid G] [Monoid H] (f : G → H) : Prop :=
 f 1 = 1 ∧ ∀ g g', f (g * g') = f g * f g'

```

이 정의에서는 논리곱(conjunction)을 써야 한다는 점이 조금 불편합니다.
특히 사용자는 두 조건을 꺼낼 때 우리가 고른 순서를 기억해야 합니다.
그래서 구조체(structure)를 쓰는 편이 나을 수도 있습니다.

```
structure isMonoidHom₂ [Monoid G] [Monoid H] (f : G → H) : Prop where
 map_one : f 1 = 1
 map_mul : ∀ g g', f (g * g') = f g * f g'

```

여기까지 오면,
이것을 아예 클래스(class)로 만들어
복잡한 함수에 대해서도 더 단순한 함수의 인스턴스로부터 자동 추론하게 하고 싶어질 수도 있습니다.
예를 들어 모노이드 사상의 합성(composition)은 다시 모노이드 사상이며,
이는 유용한 인스턴스처럼 보입니다.
하지만 그런 인스턴스는 탐색 과정에서 어디서나 `g ∘ f`를 찾아야 하므로
클래스 추론에는 매우 까다롭습니다.
`g (f x)` 같은 표현에서 실패한다면 사용자 입장에서는 무척 답답할 것입니다.
보다 일반적으로,
주어진 표현식 속에 어떤 함수가 적용되고 있는지를 알아내는 문제는
*고차 통일화(higher-order unification problem)* 라는 매우 어려운 문제입니다.
그래서 Mathlib은 이 클래스 접근을 쓰지 않습니다.

더 근본적인 질문은,
위와 같이 술어(predicate)를 쓸 것인지
(`def`든 `structure`든),
아니면 함수와 그 성질을 함께 묶는 번들 구조(bundled structure)를 쓸 것인지입니다.
이것은 부분적으로는 심리적인 문제이기도 합니다.
모노이드 사이의 함수가 모노이드 사상이 아닌 경우는 매우 드뭅니다.
그래서 “모노이드 사상”은 맨 함수에 덧붙는 형용사(adjective)라기보다,
독립된 명사(noun)처럼 느껴집니다.
반면 위상 공간 사이의 연속 함수(continuous function)는,
단지 “연속이기까지 한 함수”라고 느낄 수 있습니다.
이것이 Mathlib에 `Continuous` 술어가 있는 이유 중 하나입니다.
예를 들어 다음처럼 쓸 수 있습니다.

```
example : Continuous (id : ℝ → ℝ) := continuous_id

```

물론 연속 함수들의 번들 공간도 있습니다.
예를 들어 연속 함수 공간에 위상을 주는 데에는 그런 번들이 편리합니다.
하지만 연속성을 다루는 주된 도구는 아닙니다.

반면 모노이드 사이의 사상은 다음처럼 번들 구조로 묶습니다.

```
@[ext]
structure MonoidHom₁ (G H : Type) [Monoid G] [Monoid H] where
 toFun : G → H
 map_one : toFun 1 = 1
 map_mul : ∀ g g', toFun (g * g') = toFun g * toFun g'

```

물론 매번 `toFun`을 쓰고 싶지는 않으므로,
`CoeFun` 타입 클래스로 강제 형변환(coercion)을 등록합니다.
첫 번째 인수는 함수로 바꾸고 싶은 타입이고,
두 번째 인수는 목표 함수 타입(target function type)을 설명합니다.
우리 경우에는 `f : MonoidHom₁ G H`에 대해 항상 `G → H`입니다.
또 전술 상태(tactic state)에서 `MonoidHom₁.toFun`이 거의 보이지 않도록,
즉 단순히 `↑` 접두사처럼만 보이도록 `coe` 속성도 붙입니다.

```
instance [Monoid G] [Monoid H] : CoeFun (MonoidHom₁ G H) (fun _ ↦ G → H) where
 coe := MonoidHom₁.toFun

attribute [coe] MonoidHom₁.toFun

```

이제 번들된 모노이드 사상을 실제로 원소에 적용할 수 있는지 확인해 봅시다.

```
example [Monoid G] [Monoid H] (f : MonoidHom₁ G H) : f 1 = 1 := f.map_one

```

같은 방식을 다른 종류의 사상에도 적용하여,
마침내 환 준동형(ring homomorphism)에 도달할 수 있습니다.

```
@[ext]
structure AddMonoidHom₁ (G H : Type) [AddMonoid G] [AddMonoid H] where
 toFun : G → H
 map_zero : toFun 0 = 0
 map_add : ∀ g g', toFun (g + g') = toFun g + toFun g'

instance [AddMonoid G] [AddMonoid H] : CoeFun (AddMonoidHom₁ G H) (fun _ ↦ G → H) where
 coe := AddMonoidHom₁.toFun

attribute [coe] AddMonoidHom₁.toFun

@[ext]
structure RingHom₁ (R S : Type) [Ring R] [Ring S] extends MonoidHom₁ R S, AddMonoidHom₁ R S

```

하지만 이 접근에는 몇 가지 문제가 있습니다.
작은 문제로는 `coe` 속성을 어디에 붙일지가 애매하다는 점입니다.
`RingHom₁.toFun`은 실제로 존재하지 않고,
실제 함수는 `MonoidHom₁.toFun ∘ RingHom₁.toMonoidHom₁`이기 때문입니다.
이것은 속성을 붙일 수 있는 선언(declaration)이 아닙니다.
(물론 `CoeFun (RingHom₁ R S) (fun _ ↦ R → S)` 인스턴스를 따로 정의할 수는 있습니다.)
더 중요한 문제는,
모노이드 사상에 대한 보조정리들이 환 사상에 바로 적용되지 않는다는 점입니다.
그때마다 `RingHom₁.toMonoidHom₁`를 끼워 넣어야 하거나,
모노이드 사상 정리를 환 사상용으로 전부 다시 써야 합니다.
어느 쪽도 매력적이지 않으므로,
Mathlib은 여기서 새로운 계층 기법을 사용합니다.
핵심 아이디어는
“적어도 모노이드 사상인 객체들(objects that are at least monoid morphisms)”을 위한 타입 클래스를 하나 정의하고,
모노이드 사상과 환 사상 모두를 그 클래스의 인스턴스로 만든 다음,
모든 정리를 그 클래스에 대해 서술하는 것입니다.
아래 정의에서 `F`는 `MonoidHom₁ M N`일 수도 있고,
`M`, `N`이 환 구조를 가지면 `RingHom₁ M N`일 수도 있습니다.

```
class MonoidHomClass₁ (F : Type) (M N : Type) [Monoid M] [Monoid N] where
 toFun : F → M → N
 map_one : ∀ f : F, toFun f 1 = 1
 map_mul : ∀ f g g', toFun f (g * g') = toFun f g * toFun f g'

```

하지만 위 구현에는 문제가 있습니다.
아직 함수 강제 형변환(`CoeFun`) 인스턴스를 등록하지 않았습니다.
이제 그걸 정의해 보려 하면 문제가 드러납니다.

```
def badInst [Monoid M] [Monoid N] [MonoidHomClass₁ F M N] : CoeFun F (fun _ ↦ M → N) where
 coe := MonoidHomClass₁.toFun

```

이것을 인스턴스로 만드는 것은 좋지 않습니다.
`f x`처럼 `f`의 타입이 함수 타입이 아닐 때,
Lean은 `CoeFun` 인스턴스를 찾아 `f`를 함수로 바꾸려 합니다.
그런데 위 선언의 타입은
`{M N F : Type} → [Monoid M] → [Monoid N] → [MonoidHomClass₁ F M N] → CoeFun F (fun x ↦ M → N)`입니다.
따라서 이를 적용하려고 할 때,
미지의 타입 `M`, `N`, `F`를 어떤 순서로 추론해야 하는지가 분명하지 않습니다.
이것은 이전에 본 나쁜 인스턴스와는 조금 다른 종류의 문제지만,
본질적으로는 같습니다.
`M`을 모르면 Lean은 미지의 타입에 대한 모노이드 인스턴스를 찾기 위해
데이터베이스의 *모든* 모노이드 인스턴스를 시도해야 하기 때문입니다.
궁금하다면 `set_option synthInstance.checkSynthOrder false in`을 위 선언 앞에 쓰고,
`def badInst`를 `instance`로 바꾼 뒤 이 파일에서 발생하는 이상한 실패들을 관찰해 볼 수 있습니다.

여기서 해결책은 쉽습니다.
먼저 `F`가 무엇인지 찾고,
그다음 `M`, `N`을 거기서 읽어 내라고 Lean에 알려 주면 됩니다.
이를 위해 `outParam` 함수를 사용합니다.
이 함수는 정의상 항등 함수(identity function)이지만,
타입 클래스 기계(type class machinery)가 특별히 인식하여 원하는 탐색 순서를 유도합니다.
따라서 클래스를 다시 정의하되,
`outParam`에 주의합니다.

```
class MonoidHomClass₂ (F : Type) (M N : outParam Type) [Monoid M] [Monoid N] where
 toFun : F → M → N
 map_one : ∀ f : F, toFun f 1 = 1
 map_mul : ∀ f g g', toFun f (g * g') = toFun f g * toFun f g'

instance [Monoid M] [Monoid N] [MonoidHomClass₂ F M N] : CoeFun F (fun _ ↦ M → N) where
 coe := MonoidHomClass₂.toFun

attribute [coe] MonoidHomClass₂.toFun

```

이제 원래 계획대로 이 클래스를 구체적 타입들에 대해 인스턴스화할 수 있습니다.

```
instance (M N : Type) [Monoid M] [Monoid N] : MonoidHomClass₂ (MonoidHom₁ M N) M N where
 toFun := MonoidHom₁.toFun
 map_one := fun f ↦ f.map_one
 map_mul := fun f ↦ f.map_mul

instance (R S : Type) [Ring R] [Ring S] : MonoidHomClass₂ (RingHom₁ R S) R S where
 toFun := fun f ↦ f.toMonoidHom₁.toFun
 map_one := fun f ↦ f.toMonoidHom₁.map_one
 map_mul := fun f ↦ f.toMonoidHom₁.map_mul

```

약속한 대로,
`MonoidHomClass₂ F M N` 인스턴스를 가정하고 `f : F`에 대해 증명한 모든 정리는
모노이드 사상과 환 사상 모두에 적용됩니다.
예를 하나 보겠습니다.

```
lemma map_inv_of_inv [Monoid M] [Monoid N] [MonoidHomClass₂ F M N] (f : F) {m m' : M} (h : m*m' = 1) :
 f m * f m' = 1 := by
 rw [← MonoidHomClass₂.map_mul, h, MonoidHomClass₂.map_one]

example [Monoid M] [Monoid N] (f : MonoidHom₁ M N) {m m' : M} (h : m*m' = 1) : f m * f m' = 1 :=
map_inv_of_inv f h

example [Ring R] [Ring S] (f : RingHom₁ R S) {r r' : R} (h : r*r' = 1) : f r * f r' = 1 :=
map_inv_of_inv f h

```

겉보기에는 이것이 다시 `MonoidHom₁`을 클래스로 만드는 나쁜 생각으로 되돌아간 것처럼 보일 수도 있습니다.
하지만 그렇지 않습니다.
모든 것이 한 단계 위의 추상화(level of abstraction)로 이동했을 뿐입니다.
타입 클래스 탐색은 함수 자체를 찾으려 하지 않고,
`MonoidHom₁`이나 `RingHom₁` 같은 번들 객체를 찾으려 하기 때문입니다.

이 접근에 아직 남아 있는 문제 하나는,
`toFun` 필드와 그에 대응하는 `CoeFun` 인스턴스,
그리고 `coe` 속성 주변에 반복 코드(repetitive code)가 많다는 점입니다.
또 이 패턴이 “추가 성질(extra property)을 가진 함수”에만 쓰인다는 사실,
즉 함수로의 강제 형변환이 단사(injective)여야 한다는 사실도 기록해 두는 편이 좋습니다.
그래서 Mathlib은 한 단계 더 추상화를 도입해
기본 클래스 `DFunLike`(여기서 DFun은 dependent function)를 사용합니다.
이제 이 바탕 위에 `MonoidHomClass`를 다시 정의해 봅시다.

```
class MonoidHomClass₃ (F : Type) (M N : outParam Type) [Monoid M] [Monoid N] extends
 DFunLike F M (fun _ ↦ N) where
 map_one : ∀ f : F, f 1 = 1
 map_mul : ∀ (f : F) g g', f (g * g') = f g * f g'

instance (M N : Type) [Monoid M] [Monoid N] : MonoidHomClass₃ (MonoidHom₁ M N) M N where
 coe := MonoidHom₁.toFun
 coe_injective' _ _ := MonoidHom₁.ext
 map_one := MonoidHom₁.map_one
 map_mul := MonoidHom₁.map_mul

```

물론 사상의 계층은 여기서 끝나지 않습니다.
계속해서 `MonoidHomClass₃`를 확장하는 `RingHomClass₃`를 정의하고,
그것을 `RingHom`, 더 나아가 `AlgebraHom` 등에 인스턴스화할 수도 있습니다.
하지만 사상을 형식화할 때 Mathlib이 사용하는 핵심 아이디어는 이미 모두 살펴보았습니다.
이제 Mathlib의 사상 정의를 읽어도 이해할 준비가 된 셈입니다.

연습문제로,
순서가 있는 타입들 사이의 순서 보존 함수(order-preserving function)에 대한 번들 클래스를 정의해 보고,
이어 순서 보존 모노이드 사상(order-preserving monoid morphism)도 정의해 보세요.
이는 훈련용 연습입니다.
연속 함수와 마찬가지로,
Mathlib에서는 순서 보존 함수도 주로 번들되지 않은 `Monotone` 술어로 다룹니다.
물론 아래 클래스 정의를 완성해야 합니다.

```
@[ext]
structure OrderPresHom (α β : Type) [LE α] [LE β] where
 toFun : α → β
 le_of_le : ∀ a a', a ≤ a' → toFun a ≤ toFun a'

@[ext]
structure OrderPresMonoidHom (M N : Type) [Monoid M] [LE M] [Monoid N] [LE N] extends
MonoidHom₁ M N, OrderPresHom M N

class OrderPresHomClass (F : Type) (α β : outParam Type) [LE α] [LE β]

instance (α β : Type) [LE α] [LE β] : OrderPresHomClass (OrderPresHom α β) α β where

instance (α β : Type) [LE α] [Monoid α] [LE β] [Monoid β] :
 OrderPresHomClass (OrderPresMonoidHom α β) α β where

instance (α β : Type) [LE α] [Monoid α] [LE β] [Monoid β] :
 MonoidHomClass₃ (OrderPresMonoidHom α β) α β
 := sorry

```

## 8.3. 부분 객체(Sub-objects)

어떤 대수적 구조와 그 사상들을 정의한 다음 단계는,
부분군(subgroup), 부분환(subring)처럼 그 구조를 물려받는 부분집합을 다루는 것입니다.
이는 사실 앞 절의 주제와 많이 겹칩니다.
왜냐하면 `X`의 부분집합은 `X → Prop` 함수로 구현되므로,
부분 객체(sub-object)는 어떤 조건을 만족하는 함수라고 볼 수 있기 때문입니다.
따라서 `DFunLike` 클래스와 그 후손들을 만들었던 아이디어를 상당 부분 재사용할 수 있습니다.
다만 `Set X`와 `X → Prop` 사이의 추상화 경계(abstraction barrier)를 깨고 싶지 않으므로,
`DFunLike` 자체를 그대로 쓰지는 않습니다.
대신 `SetLike` 클래스가 있습니다.
이 클래스는 어떤 타입을 `Set` 타입으로의 단사(injection)와 함께 다루고,
그에 대응하는 강제 형변환(coercion)과 `Membership` 인스턴스를 정의합니다.

```
@[ext]
structure Submonoid₁ (M : Type) [Monoid M] where
 /-- 부분 모노이드(submonoid)의 바탕집합(carrier). -/
 carrier : Set M
 /-- 부분 모노이드의 두 원소의 곱은 다시 그 부분 모노이드에 속한다. -/
 mul_mem {a b} : a ∈ carrier → b ∈ carrier → a * b ∈ carrier
 /-- 단위원(unit element)은 부분 모노이드에 속한다. -/
 one_mem : 1 ∈ carrier

/-- `M` 안의 부분 모노이드(submonoid)는 `M`의 집합(set)으로 볼 수 있다. -/
instance [Monoid M] : SetLike (Submonoid₁ M) M where
 coe := Submonoid₁.carrier
 coe_injective' _ _ := Submonoid₁.ext

```

위 `SetLike` 인스턴스 덕분에,
부분모노이드 `N`이 `1`을 포함한다는 사실을 `N.carrier`를 거치지 않고 자연스럽게 쓸 수 있습니다.
또 `N`을 `M` 안의 집합으로 조용히 간주한 뒤,
어떤 함수 아래의 직접상(direct image)도 취할 수 있습니다.

```
example [Monoid M] (N : Submonoid₁ M) : 1 ∈ N := N.one_mem

example [Monoid M] (N : Submonoid₁ M) (α : Type) (f : M → α) := f '' N

```

또 `Subtype`를 이용하는 타입으로의 강제 형변환도 있습니다.
따라서 부분모노이드 `N`이 주어지면,
`(x : N)`처럼 쓸 수 있고,
이를 다시 `M`의 원소로 강제 형변환할 수 있으며,
동시에 `x`가 `N`에 속한다는 사실도 얻습니다.

```
example [Monoid M] (N : Submonoid₁ M) (x : N) : (x : M) ∈ N := x.property

```

이 타입 강제 형변환을 이용하면,
부분모노이드 자체에 모노이드 구조를 주는 일도 할 수 있습니다.
앞서 본 `N`에 대응하는 타입에서 `M`으로의 강제 형변환과,
그 강제 형변환의 단사성을 말하는 `SetCoe.ext`를 사용합니다.
이 둘 모두 `SetLike` 인스턴스가 제공합니다.

```
instance SubMonoid₁Monoid [Monoid M] (N : Submonoid₁ M) : Monoid N where
 mul := fun x y ↦ ⟨x*y, N.mul_mem x.property y.property⟩
 mul_assoc := fun x y z ↦ SetCoe.ext (mul_assoc (x : M) y z)
 one := ⟨1, N.one_mem⟩
 one_mul := fun x ↦ SetCoe.ext (one_mul (x : M))
 mul_one := fun x ↦ SetCoe.ext (mul_one (x : M))

```

위 인스턴스에서 `M`으로의 강제 형변환과 `property` 필드를 직접 쓰는 대신,
다음처럼 구조 분해 바인더(destructuring binder)를 사용할 수도 있습니다.

```
example [Monoid M] (N : Submonoid₁ M) : Monoid N where
 mul := fun ⟨x, hx⟩ ⟨y, hy⟩ ↦ ⟨x*y, N.mul_mem hx hy⟩
 mul_assoc := fun ⟨x, _⟩ ⟨y, _⟩ ⟨z, _⟩ ↦ SetCoe.ext (mul_assoc x y z)
 one := ⟨1, N.one_mem⟩
 one_mul := fun ⟨x, _⟩ ↦ SetCoe.ext (one_mul x)
 mul_one := fun ⟨x, _⟩ ↦ SetCoe.ext (mul_one x)

```

부분모노이드에 대한 정리를 부분군, 부분환에도 적용하려면,
사상에서와 마찬가지로 클래스가 필요합니다.
이 클래스는 `SetLike` 인스턴스를 매개변수로 받기 때문에,
따로 carrier 필드를 두지 않아도 되고,
필드 안에서 바로 멤버십 표기(membership notation)를 쓸 수 있습니다.

```
class SubmonoidClass₁ (S : Type) (M : Type) [Monoid M] [SetLike S M] : Prop where
 mul_mem : ∀ (s : S) {a b : M}, a ∈ s → b ∈ s → a * b ∈ s
 one_mem : ∀ s : S, 1 ∈ s

instance [Monoid M] : SubmonoidClass₁ (Submonoid₁ M) M where
 mul_mem := Submonoid₁.mul_mem
 one_mem := Submonoid₁.one_mem

```

연습문제로 `Subgroup₁` 구조를 정의하고,
`SetLike` 인스턴스와 `SubmonoidClass₁` 인스턴스를 부여해 보세요.
또 `Subgroup₁`에 대응하는 subtype 위에 `Group` 인스턴스를 주고,
`SubgroupClass₁` 클래스도 정의해 보세요.

또 한 가지 매우 중요한 사실은,
Mathlib에서 주어진 대수적 객체의 부분 객체들은 항상 완비 격자(complete lattice)를 이룬다는 점입니다.
이 구조는 실제로 매우 자주 사용됩니다.
예를 들어 “부분모노이드의 교집합은 다시 부분모노이드”라는 정리를 찾고 싶을 수 있지만,
그것은 별도의 정리가 아니라 아래로부터의 합(infimum) 구성입니다.
두 부분모노이드의 경우를 해 봅시다.

```
instance [Monoid M] : Min (Submonoid₁ M) :=
 ⟨fun S₁ S₂ ↦
 { carrier := S₁ ∩ S₂
 one_mem := ⟨S₁.one_mem, S₂.one_mem⟩
 mul_mem := fun ⟨hx, hx'⟩ ⟨hy, hy'⟩ ↦ ⟨S₁.mul_mem hx hy, S₂.mul_mem hx' hy'⟩ }⟩

```

이를 통해 두 부분모노이드의 교집합을 부분모노이드로 얻을 수 있습니다.

```
example [Monoid M] (N P : Submonoid₁ M) : Submonoid₁ M := N ⊓ P

```

위 예제에서 교집합 기호 `∩` 대신 아래합 기호 `⊓`를 써야 한다는 점이 아쉽게 느껴질 수도 있습니다.
하지만 윗합(supremum)을 생각해 보면 오히려 이 표기가 자연스럽습니다.
두 부분모노이드의 합집합(union)은 일반적으로 부분모노이드가 아닙니다.
그럼에도 부분모노이드들은 격자, 더 정확히는 완비 격자를 이룹니다.
실제 `N ⊔ P`는 `N`과 `P`의 합집합이 생성하는 부분모노이드이고,
이를 `N ∪ P`라고 쓰면 오히려 혼란스럽습니다.
따라서 `N ⊓ P`라는 표기가 훨씬 일관적입니다.
이런 일관성은 여러 대수적 구조에 걸쳐 특히 중요합니다.
처음에는 두 벡터 부분공간 `E`, `F`의 합을 `E + F` 대신 `E ⊔ F`로 쓰는 것이 낯설 수 있습니다.
하지만 곧 익숙해질 것입니다.
그리고 나면 `E + F` 표기가 오히려,
`E ⊔ F`의 원소가 `E`의 원소와 `F`의 원소의 합으로 쓸 수 있다는 부수적 사실만 강조하고,
둘을 모두 포함하는 가장 작은 부분공간(smallest vector subspace)이라는 본질을 덜 드러낸다고 느끼게 될 것입니다.

이 장의 마지막 주제는 몫(quotient)입니다.
여기서도 Mathlib은 편리한 표기와 코드 재사용을 위해 공통 장치를 씁니다.
핵심은 `HasQuotient` 클래스이며,
이를 통해 `M ⧸ N` 같은 표기를 사용할 수 있습니다.
여기서 몫 기호 `⧸`는 일반 ASCII 나눗셈 기호가 아니라 별도의 유니코드 문자라는 점에 주의하세요.

예시로 가환 모노이드(commutative monoid)를 부분모노이드로 나눈 몫을 구성해 보겠습니다.
증명은 여러분에게 맡깁니다.
마지막 예제에서는 `Setoid.refl`을 쓸 수 있지만,
적절한 `Setoid` 구조를 자동으로 고르지 못할 수도 있습니다.
이 경우 `@` 문법으로 모든 인수를 명시해,
예를 들어 `@Setoid.refl M N.Setoid`처럼 쓰면 됩니다.

```
def Submonoid.Setoid [CommMonoid M] (N : Submonoid M) : Setoid M where
 r := fun x y ↦ ∃ w ∈ N, ∃ z ∈ N, x*w = y*z
 iseqv := {
 refl := fun x ↦ ⟨1, N.one_mem, 1, N.one_mem, rfl⟩
 symm := fun ⟨w, hw, z, hz, h⟩ ↦ ⟨z, hz, w, hw, h.symm⟩
 trans := by
 sorry
 }

instance [CommMonoid M] : HasQuotient M (Submonoid M) where
 quotient' := fun N ↦ Quotient N.Setoid

def QuotientMonoid.mk [CommMonoid M] (N : Submonoid M) : M → M ⧸ N := Quotient.mk N.Setoid

instance [CommMonoid M] (N : Submonoid M) : Monoid (M ⧸ N) where
 mul := Quotient.map₂ (· * ·) (by
 sorry
 )
 mul_assoc := by
 sorry
 one := QuotientMonoid.mk N 1
 one_mul := by
 sorry
 mul_one := by
 sorry

```


# 9. 군과 환(Groups and Rings)

우리는 [2.2절](C02_Basics.html#proving-identities-in-algebraic-structures)에서
군(group)과 환(ring)의 연산에 대해 어떻게 추론하는지 보았습니다.
이후 [7.2절](C07_Structures.html#section-algebraic-structures)에서는
군 구조(group structure) 같은 추상적 대수 구조(abstract algebraic structure)를 정의하는 법과,
가우스 정수(Gaussian integers) 위의 환 구조처럼 구체적인 인스턴스(instance)를 만드는 법을 보았습니다.
[8장](C08_Hierarchies.html#hierarchies)은
이러한 추상 구조들의 계층(hierarchy)을 Mathlib에서 어떻게 다루는지 설명했습니다.

이 장에서는 군과 환을 조금 더 자세히 다룹니다.
물론 Mathlib이 계속 성장하고 있기 때문에,
이 주제들에 대한 Mathlib의 처리를 모두 다 살펴볼 수는 없습니다.
하지만 라이브러리에 들어가는 입구(entry point)를 제시하고,
핵심 개념이 실제로 어떻게 쓰이는지 보여 주겠습니다.
[8장](C08_Hierarchies.html#hierarchies)의 설명과 일부 겹치는 부분도 있지만,
여기서는 이 주제들이 왜 그렇게 설계되었는지보다
Mathlib을 어떻게 사용하는지에 초점을 맞출 것입니다.
따라서 몇몇 예제를 제대로 이해하려면
[8장](C08_Hierarchies.html#hierarchies)의 배경을 다시 훑어보아야 할 수도 있습니다.

## 9.1. 모노이드와 군(Monoids and Groups)

### 9.1.1. 모노이드와 그 준동형사상(Monoids and their morphisms)

추상대수학(abstract algebra) 강의는 보통 군(group)에서 시작한 뒤
환(ring), 체(field), 벡터 공간(vector space)으로 나아갑니다.
그런데 환에서의 곱셈(multiplication)을 논할 때는 다소 비틀린 설명이 필요합니다.
곱셈 연산은 군 구조에서 오지 않지만,
군론(group theory)에서 하던 많은 증명이 거의 그대로 새로운 맥락으로 옮겨지기 때문입니다.
종이와 펜으로 수학을 할 때 가장 흔한 해결책은 그런 증명을 연습문제로 남기는 것입니다.
하지만 더 비효율적일 수는 있어도 더 안전하고,
형식화(formalization)에도 더 잘 맞는 방법은 모노이드(monoid)를 사용하는 것입니다.
타입 `M` 위의 *모노이드(monoid)* 구조는
결합법칙(associativity)을 만족하고 항등원(neutral element)을 갖는 내부 합성법칙(internal composition law)입니다.
모노이드는 주로 군과 환의 곱셈 구조를 모두 수용하기 위해 사용됩니다.
하지만 자연스러운 예도 많습니다.
예를 들어 자연수에 덧셈을 준 구조는 모노이드입니다.

실용적인 관점에서 보면,
Mathlib을 사용할 때 모노이드를 대부분 의식하지 않아도 됩니다.
하지만 Mathlib 파일을 훑어보며 보조정리(lemma)를 찾을 때는
모노이드가 존재한다는 사실을 알고 있어야 합니다.
그렇지 않으면 어떤 명제를 군 이론 파일에서 찾다가,
실제로는 원소의 역원(inverse)을 전혀 요구하지 않기 때문에
모노이드 쪽에서 정의되어 있는 것을 놓칠 수 있습니다.

타입 `M` 위의 모노이드 구조들의 타입은 `Monoid M`입니다.
함수 `Monoid`는 타입 클래스(type class)이므로,
거의 항상 인스턴스 암시적 인자(instance implicit argument),
즉 대괄호(square bracket) 안에 나타납니다.
기본적으로 `Monoid`는 연산에 곱셈 표기(multiplicative notation)를 사용합니다.
덧셈 표기(additive notation)를 쓰려면 `AddMonoid`를 사용하면 됩니다.
이 구조들의 가환(commutative) 버전은 앞에 `Comm` 접두사를 붙입니다.

```
example {M : Type*} [Monoid M] (x : M) : x * 1 = x := mul_one x

example {M : Type*} [AddCommMonoid M] (x y : M) : x + y = y + x := add_comm x y

```

비록 `AddMonoid`도 라이브러리에 있기는 하지만,
비가환(non-commutative) 연산에 덧셈 표기를 쓰는 것은 대체로 혼란스럽다는 점에 유의하세요.

모노이드 `M`, `N` 사이의 준동형사상(morphism) 타입은 `MonoidHom M N`이고,
`M →* N`으로 씁니다.
Lean은 이런 준동형사상을 `M`에서 `N`으로 가는 함수(function)로 자동 인식하므로,
`M`의 원소에 그대로 적용할 수 있습니다.
가법 버전(additive version)은 `AddMonoidHom`이며 `M →+ N`으로 씁니다.

```
example {M N : Type*} [Monoid M] [Monoid N] (x y : M) (f : M →* N) : f (x * y) = f x * f y :=
 f.map_mul x y

example {M N : Type*} [AddMonoid M] [AddMonoid N] (f : M →+ N) : f 0 = 0 :=
 f.map_zero

```

이러한 준동형사상은 번들된 사상(bundled map)입니다.
즉, 함수와 그 함수가 만족하는 성질 일부를 한데 묶어 둔 것입니다.
[8.2절](C08_Hierarchies.html#section-hierarchies-morphisms)에서 번들된 사상을 설명했는데,
여기서는 다만 그에 따른 약간 아쉬운 결과 하나만 짚고 넘어가겠습니다.
사상을 합성(compose)할 때 보통의 함수 합성(function composition)을 바로 쓸 수는 없습니다.
대신 `MonoidHom.comp`와 `AddMonoidHom.comp`를 사용해야 합니다.

```
example {M N P : Type*} [AddMonoid M] [AddMonoid N] [AddMonoid P]
 (f : M →+ N) (g : N →+ P) : M →+ P := g.comp f

```

### 9.1.2. 군과 그 준동형사상(Groups and their morphisms)

이제 모든 원소가 역원(inverse)을 가진다는 추가 성질을 더한 모노이드인 군(group)에 대해
더 많은 이야기를 하겠습니다.

```
example {G : Type*} [Group G] (x : G) : x * x⁻¹ = 1 := mul_inv_cancel x

```

앞서 본 `ring` 전술(tactic)과 비슷하게,
군에서 성립하는 항등식(identity)을 증명해 주는 `group` 전술도 있습니다.
(동등하게 말하면 자유군(free group)에서 성립하는 항등식을 증명합니다.)

```
example {G : Type*} [Group G] (x y z : G) : x * (y * z) * (x * z)⁻¹ * (x * y * x⁻¹)⁻¹ = 1 := by
 group

```

가환 가법군(commutative additive group)에서의 항등식을 위한 `abel` 전술도 있습니다.

```
example {G : Type*} [AddCommGroup G] (x y z : G) : z + x + (y - z - x) = y := by
 abel

```

흥미롭게도 군 준동형사상(group morphism)은
군 사이의 모노이드 준동형사상(monoid morphism)에 지나지 않습니다.
따라서 앞의 예제를 그대로 복사해서 `Monoid`만 `Group`으로 바꾸면 됩니다.

```
example {G H : Type*} [Group G] [Group H] (x y : G) (f : G →* H) : f (x * y) = f x * f y :=
 f.map_mul x y

```

물론 다음과 같은 새 성질도 얻습니다.

```
example {G H : Type*} [Group G] [Group H] (x : G) (f : G →* H) : f (x⁻¹) = (f x)⁻¹ :=
 f.map_inv x

```

군 준동형사상을 구성할 때,
모노이드 준동형사상의 정의가 항등원을 항등원으로 보내는 조건까지 요구하므로
불필요한 일을 더 해야 하는 것은 아닌지 걱정할 수도 있습니다.
군 준동형의 경우 이 성질은 자동으로 따라오기 때문입니다.
실제로는 그 추가 작업이 그리 어렵지 않지만,
그마저 피하려면 합성법칙과 양립하는 함수로부터
군 준동형사상을 만들어 주는 함수가 있습니다.

```
example {G H : Type*} [Group G] [Group H] (f : G → H) (h : ∀ x y, f (x * y) = f x * f y) :
 G →* H :=
 MonoidHom.mk' f h

```

군(또는 모노이드) 동형(isomorphism)의 타입 `MulEquiv`도 있습니다.
표기는 `≃*`이고,
가법 버전은 `AddEquiv`이며 `≃+`로 씁니다.
`f : G ≃* H`의 역은 `MulEquiv.symm f : H ≃* G`,
`f`와 `g`의 합성은 `MulEquiv.trans f g`,
`G`의 항등 동형(identity isomorphism)은 `MulEquiv.refl G`입니다.
익명 투영 표기(anonymous projector notation)를 쓰면 앞의 둘은 각각
`f.symm`, `f.trans g`라고 쓸 수 있습니다.
이 타입의 원소는 필요할 때 자동으로 준동형사상이나 함수로 강제 변환(coerce)됩니다.

```
example {G H : Type*} [Group G] [Group H] (f : G ≃* H) :
 f.trans f.symm = MulEquiv.refl G :=
 f.self_trans_symm

```

`MulEquiv.ofBijective`를 사용하면 전단사(bijective) 준동형사상에서 동형을 만들 수 있습니다.
이 경우 역함수는 비계산적(noncomputable)이 됩니다.

```
noncomputable example {G H : Type*} [Group G] [Group H]
 (f : G →* H) (h : Function.Bijective f) :
 G ≃* H :=
 MulEquiv.ofBijective f h

```

### 9.1.3. 부분군(Subgroups)

군 준동형사상이 번들된 구조인 것과 마찬가지로,
`G`의 부분군(subgroup)도 적절한 닫힘 성질(closure property)을 갖는
`G`의 부분집합을 함께 묶어 놓은 번들 구조입니다.

```
example {G : Type*} [Group G] (H : Subgroup G) {x y : G} (hx : x ∈ H) (hy : y ∈ H) :
 x * y ∈ H :=
 H.mul_mem hx hy

example {G : Type*} [Group G] (H : Subgroup G) {x : G} (hx : x ∈ H) :
 x⁻¹ ∈ H :=
 H.inv_mem hx

```

위 예제에서 중요한 점은
`Subgroup G`가 `G`의 부분군들의 타입(type)이라는 것이지,
`H`가 `Set G`의 원소일 때의 술어(predicate) `IsSubgroup H`가 아니라는 것입니다.
`Subgroup G`에는 `Set G`로의 강제 변환(coercion)과
`G` 위의 멤버십 술어(membership predicate)가 주어져 있습니다.
왜 이런 방식을 쓰는지는 [8.3절](C08_Hierarchies.html#section-hierarchies-subobjects)을 참고하세요.

물론 두 부분군이 같다는 것은 정확히 같은 원소를 가진다는 것과 동치입니다.
이 사실은 `ext` 전술과 함께 사용할 수 있도록 등록되어 있어서,
두 집합이 같음을 보일 때와 같은 방식으로 두 부분군의 같음을 증명할 수 있습니다.

예를 들어 `ℤ`가 `ℚ`의 가법 부분군(additive subgroup)이라는 것을 서술하고 증명하려면,
실제로는 `AddSubgroup ℚ` 타입의 항(term) 하나를 만들어야 합니다.
그 항을 `Set ℚ`로 투영(projection)하면 `ℤ`,
더 정확히는 `ℚ` 안에 들어간 `ℤ`의 상(image)이 되어야 합니다.

```
example : AddSubgroup ℚ where
 carrier := Set.range ((↑) : ℤ → ℚ)
 add_mem' := by
 rintro _ _ ⟨n, rfl⟩ ⟨m, rfl⟩
 use n + m
 simp
 zero_mem' := by
 use 0
 simp
 neg_mem' := by
 rintro _ ⟨n, rfl⟩
 use -n
 simp

```

타입 클래스(type class)를 통해,
Mathlib은 군의 부분군이 다시 군 구조를 물려받는다는 것을 알고 있습니다.

```
example {G : Type*} [Group G] (H : Subgroup G) : Group H := inferInstance

```

이 예제는 약간 미묘합니다.
객체 `H`는 타입이 아니지만,
Lean은 이를 `G`의 부분형(subtype)으로 해석하여 자동으로 타입으로 강제 변환합니다.
따라서 위 예제는 다음과 같이 더 명시적으로 다시 쓸 수 있습니다.

```
example {G : Type*} [Group G] (H : Subgroup G) : Group {x : G // x ∈ H} := inferInstance

```

`Set G → Prop` 형태의 술어 `IsSubgroup` 대신
`Subgroup G`라는 타입을 갖는 중요한 장점은,
`Subgroup G`에 추가 구조를 쉽게 줄 수 있다는 점입니다.
특히 포함관계(inclusion)에 관해 완비 격자(complete lattice) 구조를 갖습니다.
예를 들어 `G`의 두 부분군의 교집합이 다시 부분군이라는 보조정리를 두는 대신,
우리는 격자 연산 `⊓`로 그 교집합을 구성합니다.
그리고 나서 격자에 대한 임의의 보조정리를 이 구성에 적용할 수 있습니다.

두 부분군의 하한(infimum)을 받치는 집합이 정의상 실제 교집합과 같다는 것을 확인해 봅시다.

```
example {G : Type*} [Group G] (H H' : Subgroup G) :
 ((H ⊓ H' : Subgroup G) : Set G) = (H : Set G) ∩ (H' : Set G) := rfl

```

기저 집합의 교집합에 불과해 보이는 것에 다른 표기를 쓰는 것이 이상해 보일 수 있습니다.
하지만 상한(supremum) 연산과 집합 합집합(union) 사이에는 이런 대응이 일반적으로 성립하지 않습니다.
부분군의 합집합은 보통 부분군이 아니기 때문입니다.
대신 합집합이 생성하는 부분군을 써야 하며,
이것은 `Subgroup.closure`로 표현합니다.

```
example {G : Type*} [Group G] (H H' : Subgroup G) :
 ((H ⊔ H' : Subgroup G) : Set G) = Subgroup.closure ((H : Set G) ∪ (H' : Set G)) := by
 rw [Subgroup.sup_eq_closure]

```

또 다른 미묘한 점은 `G` 자체는 `Subgroup G` 타입이 아니라는 것입니다.
따라서 `G`를 `G`의 부분군으로 본 대상을 가리킬 수 있는 방법이 필요합니다.
이 역시 격자 구조가 제공합니다.
전체 부분군(full subgroup)은 이 격자의 꼭대기 원소(top element)입니다.

```
example {G : Type*} [Group G] (x : G) : x ∈ (⊤ : Subgroup G) := trivial

```

마찬가지로 이 격자의 바닥 원소(bottom element)는
항등원(neutral element) 하나만을 원소로 갖는 부분군입니다.

```
example {G : Type*} [Group G] (x : G) : x ∈ (⊥ : Subgroup G) ↔ x = 1 := Subgroup.mem_bot

```

군과 부분군을 다루는 연습으로,
주어진 군의 원소 하나로 부분군의 켤레(conjugate)를 정의해 보세요.

```
def conjugate {G : Type*} [Group G] (x : G) (H : Subgroup G) : Subgroup G where
 carrier := {a : G | ∃ h, h ∈ H ∧ a = x * h * x⁻¹}
 one_mem' := by
 dsimp
 sorry
 inv_mem' := by
 dsimp
 sorry
 mul_mem' := by
 dsimp
 sorry

```

앞의 두 주제를 연결하면,
군 준동형사상을 통해 부분군을 전방향으로 보내거나(push forward)
역방향으로 당겨올(pull back) 수 있습니다.
Mathlib의 명명 규칙(naming convention)에서는 이를 각각 `map`과 `comap`이라 부릅니다.
수학에서 가장 흔한 말은 아니지만,
“pushforward”나 “direct image”보다 짧다는 장점이 있습니다.

```
example {G H : Type*} [Group G] [Group H] (G' : Subgroup G) (f : G →* H) : Subgroup H :=
 Subgroup.map f G'

example {G H : Type*} [Group G] [Group H] (H' : Subgroup H) (f : G →* H) : Subgroup G :=
 Subgroup.comap f H'

#check Subgroup.mem_map
#check Subgroup.mem_comap

```

특히 준동형사상 `f` 아래에서 바닥 부분군(bottom subgroup)의 원상(preimage)은
`f`의 *핵(kernel)* 이라 불리는 부분군이고,
`f`의 상(range) 역시 부분군입니다.

```
example {G H : Type*} [Group G] [Group H] (f : G →* H) (g : G) :
 g ∈ MonoidHom.ker f ↔ f g = 1 :=
 f.mem_ker

example {G H : Type*} [Group G] [Group H] (f : G →* H) (h : H) :
 h ∈ MonoidHom.range f ↔ ∃ g : G, f g = h :=
 f.mem_range

```

군 준동형사상과 부분군을 다루는 연습으로,
몇 가지 기초적인 성질을 증명해 봅시다.
이들은 이미 Mathlib에 증명되어 있으므로,
이 연습에서 얻을 것이 있다면 `exact?`를 너무 빨리 쓰지 않는 편이 좋습니다.

```
section exercises
variable {G H : Type*} [Group G] [Group H]

open Subgroup

example (φ : G →* H) (S T : Subgroup H) (hST : S ≤ T) : comap φ S ≤ comap φ T := by
 sorry

example (φ : G →* H) (S T : Subgroup G) (hST : S ≤ T) : map φ S ≤ map φ T := by
 sorry

variable {K : Type*} [Group K]

-- 부분군(subgroup)의 등식을 증명할 때 `ext` 전술(tactic)을 사용할 수 있음을 기억하자.
example (φ : G →* H) (ψ : H →* K) (U : Subgroup K) :
 comap (ψ.comp φ) U = comap φ (comap ψ U) := by
 sorry

-- 부분군을 한 준동형사상(homomorphism)을 따라 보낸 다음 다시 다른 준동형사상을 따라 보내는 것은
-- 그 준동형사상들의 합성(composite)을 따라 한 번에 보내는 것과 같다.
example (φ : G →* H) (ψ : H →* K) (S : Subgroup G) :
 map (ψ.comp φ) S = map ψ (S.map φ) := by
 sorry

end exercises

```

Mathlib에서 부분군을 소개하는 이 단락을
두 개의 아주 고전적인 결과로 마무리합시다.
라그랑주 정리(Lagrange theorem)는 유한군(finite group)의 부분군의 기수(cardinality)가
전체 군의 기수를 나눈다고 말합니다.
실로우의 제1정리(Sylow’s first theorem)는 라그랑주 정리의 유명한 부분적 역(converse)입니다.

Mathlib의 이 부분은 일부 계산(computation)이 가능하도록 구성되어 있지만,
다음 `open scoped` 명령을 사용하면
Lean에게 비구성적 논리(nonconstructive logic)를 사용하라고 지시할 수 있습니다.

```
open scoped Classical

example {G : Type*} [Group G] (G' : Subgroup G) : Nat.card G' ∣ Nat.card G :=
 ⟨G'.index, mul_comm G'.index _ ▸ G'.index_mul_card.symm⟩

open Subgroup

example {G : Type*} [Group G] [Finite G] (p : ℕ) {n : ℕ} [Fact p.Prime]
 (hdvd : p ^ n ∣ Nat.card G) : ∃ K : Subgroup G, Nat.card K = p ^ n :=
 Sylow.exists_subgroup_card_pow_prime p hdvd

```

다음 두 연습문제는 라그랑주 정리의 한 귀결(corollary)을 도출합니다.
(이 역시 이미 Mathlib에 있으므로 `exact?`를 너무 빨리 쓰지 마세요.)

```
lemma eq_bot_iff_card {G : Type*} [Group G] {H : Subgroup G} :
 H = ⊥ ↔ Nat.card H = 1 := by
 suffices (∀ x ∈ H, x = 1) ↔ ∃ x ∈ H, ∀ a ∈ H, a = x by
 simpa [eq_bot_iff_forall, Nat.card_eq_one_iff_exists]
 sorry

#check card_dvd_of_le

lemma inf_bot_of_coprime {G : Type*} [Group G] (H K : Subgroup G)
 (h : (Nat.card H).Coprime (Nat.card K)) : H ⊓ K = ⊥ := by
 sorry

```

### 9.1.4. 구체적인 군(Concrete groups)

Mathlib에서는 구체적인 군(concrete group)도 다룰 수 있지만,
보통 추상 이론을 다루는 것보다 조금 더 복잡합니다.
예를 들어 임의의 타입 `X`에 대해,
`X`의 순열(permutation) 군은 `Equiv.Perm X`입니다.
특히 대칭군(symmetric group) \(\mathfrak{S}_n\)은 `Equiv.Perm (Fin n)`입니다.
이 군에 대해 추상적인 결과를 서술할 수 있습니다.
예를 들어 `X`가 유한이면 `Equiv.Perm X`가 순환(cycle)들로 생성된다고 말할 수 있습니다.

```
open Equiv

example {X : Type*} [Finite X] : Subgroup.closure {σ : Perm X | Perm.IsCycle σ} = ⊤ :=
 Perm.closure_isCycle

```

한편 완전히 구체적으로 내려가 실제 순환들의 곱을 계산할 수도 있습니다.
아래에서는 주어진 식에 `simp` 전술을 적용하는 `#simp` 명령을 씁니다.
표기 `c[]`는 순환 치환(cyclic permutation)을 정의하는 데 사용됩니다.
이 예제의 결과는 `ℕ`의 순열입니다.
첫 번째 숫자에 `(1 : Fin 5)` 같은 타입 표기를 붙이면
`Perm (Fin 5)`에서의 계산으로 바꿀 수 있습니다.

```
#simp [mul_assoc] c[1, 2, 3] * c[2, 3, 4]

```

구체적인 군을 다루는 또 다른 방법은 자유군(free group)과 군 표현(group presentation)을 사용하는 것입니다.
타입 `α` 위의 자유군은 `FreeGroup α`이고,
포함 사상(inclusion map)은 `FreeGroup.of : α → FreeGroup α`입니다.
예를 들어 `a`, `b`, `c`라는 세 원소를 가진 타입 `S`를 정의하고,
그에 대응하는 자유군의 원소 `ab⁻¹`을 정의해 봅시다.

```
section FreeGroup

inductive S | a | b | c

open S

def myElement : FreeGroup S := (.of a) * (.of b)⁻¹

```

여기서는 정의의 기대 타입(expected type)을 명시해 두었기 때문에,
Lean은 `.of`가 `FreeGroup.of`를 뜻한다는 것을 압니다.

자유군의 보편성(universal property)은 `FreeGroup.lift` 동치(equivalence)로 구현되어 있습니다.
예를 들어 `FreeGroup S`에서 `Perm (Fin 5)`로 가는 군 준동형사상을 정의해 봅시다.
이 준동형사상은
`a`를 `c[1, 2, 3]`으로,
`b`를 `c[2, 3, 1]`으로,
`c`를 `c[2, 3]`으로 보냅니다.

```
def myMorphism : FreeGroup S →* Perm (Fin 5) :=
 FreeGroup.lift fun | .a => c[1, 2, 3]
 | .b => c[2, 3, 1]
 | .c => c[2, 3]

```

마지막 구체적 예제로,
세제곱이 1인 단일 생성원(generator) 하나로 생성되는 군을 정의해 봅시다.
(따라서 이 군은 \(\mathbb{Z}/3\)과 동형일 것입니다.)
그리고 그 군에서 `Perm (Fin 5)`로 가는 준동형사상을 만들어 봅시다.

원소가 정확히 하나뿐인 타입으로는 `Unit`를 사용하겠습니다.
유일한 원소는 `()`로 씁니다.
함수 `PresentedGroup`은 관계식(relations)의 집합,
즉 어떤 자유군의 원소들의 집합을 받아,
그 관계식들이 생성하는 정규 부분군(normal subgroup)으로 나눈 몫군(quotient group)을 돌려줍니다.
(더 일반적인 몫은 [9.1.6절](#quotient-groups)에서 다루겠습니다.)
어떤 정의 뒤에 이 과정을 감추고 있으므로,
`myGroup` 위에 군 인스턴스가 생성되도록 `deriving Group`을 사용합니다.

```
def myGroup := PresentedGroup {.of () ^ 3} deriving Group

```

제시군(presented group)의 보편성은
관계식들을 목표 군의 항등원으로 보내는 함수로부터
그 군에서 나가는 준동형사상을 만들 수 있게 해 줍니다.
따라서 그런 함수 하나와,
그 조건이 실제로 성립한다는 증명이 필요합니다.
그 뒤 `PresentedGroup.toGroup`에 이 증명을 넣으면
원하는 군 준동형사상을 얻을 수 있습니다.

```
def myMap : Unit → Perm (Fin 5)
| () => c[1, 2, 3]

lemma compat_myMap :
 ∀ r ∈ ({.of () ^ 3} : Set (FreeGroup Unit)), FreeGroup.lift myMap r = 1 := by
 rintro _ rfl
 simp
 decide

def myNewMorphism : myGroup →* Perm (Fin 5) := PresentedGroup.toGroup compat_myMap

end FreeGroup

```

### 9.1.5. 군 작용(Group actions)

군론(group theory)이 수학의 다른 분야와 만나는 중요한 방식 가운데 하나는
군 작용(group action)을 통해서입니다.
군 `G`가 어떤 타입 `X`에 작용한다는 것은
사실상 `G`에서 `Equiv.Perm X`로 가는 준동형사상 하나에 지나지 않습니다.
그런 의미에서 군 작용은 이미 앞에서 다룬 셈입니다.
하지만 우리는 그 준동형사상을 매번 들고 다니고 싶지는 않습니다.
가능한 한 Lean이 자동으로 추론해 주기를 원합니다.
그래서 이를 위한 타입 클래스가 있으며,
그것이 바로 `MulAction G X`입니다.
이 설정의 단점은 같은 군이 같은 타입에 여러 방식으로 작용할 때,
서로 다른 타입 동의어(type synonym)를 만들어 각각 다른
타입 클래스 인스턴스를 달아야 하는 등 약간의 우회가 필요하다는 점입니다.

이 덕분에 군 원소 `g`가 점 `x`에 작용하는 것을 `g • x`로 쓸 수 있습니다.

```
noncomputable section GroupActions

example {G X : Type*} [Group G] [MulAction G X] (g g': G) (x : X) :
 g • (g' • x) = (g * g') • x :=
 (mul_smul g g' x).symm

```

가법군(additive group)에 대한 버전인 `AddAction`도 있으며,
이 경우 작용 표기는 `+ᵥ`입니다.
이는 예를 들어 아핀 공간(affine space)의 정의에 쓰입니다.

```
example {G X : Type*} [AddGroup G] [AddAction G X] (g g' : G) (x : X) :
 g +ᵥ (g' +ᵥ x) = (g + g') +ᵥ x :=
 (add_vadd g g' x).symm

```

기저가 되는 군 준동형사상은 `MulAction.toPermHom`이라 불립니다.

```
open MulAction

example {G X : Type*} [Group G] [MulAction G X] : G →* Equiv.Perm X :=
 toPermHom G X

```

예시로 임의의 군 `G`를 순열군(permutation group) `Perm G` 안에 넣는
케일리 동형 삽입(Cayley isomorphism embedding)을 정의해 봅시다.

```
def CayleyIsoMorphism (G : Type*) [Group G] : G ≃* (toPermHom G G).range :=
 Equiv.Perm.subgroupOfMulAction G G

```

위 정의 이전까지는 사실 군이 아니라 모노이드(monoid)만 있어도 충분했습니다.
(정말로는 곱셈 연산만 있는 타입이어도 상당 부분 가능합니다.)

군이라는 조건이 본격적으로 중요해지는 곳은
`X`를 궤도(orbit)들로 분할하려 할 때입니다.
그에 해당하는 `X` 위의 동치관계(equivalence relation)는 `MulAction.orbitRel`이라 불립니다.
이는 전역 인스턴스(global instance)로 선언되어 있지는 않습니다.

```
example {G X : Type*} [Group G] [MulAction G X] : Setoid X := orbitRel G X

```

이를 이용하면 `X`가 `G`의 작용 아래에서 궤도들로 분할된다고 서술할 수 있습니다.
정확히는 `X`와 의존 곱(dependent product)
`(ω : orbitRel.Quotient G X) × (orbit G (Quotient.out' ω))`
사이에 전단사(bijection)가 주어집니다.
여기서 `Quotient.out' ω`는 `ω`로 사영(projection)되는 원소 하나를 택할 뿐입니다.
이 의존 곱의 원소는 `⟨ω, x⟩` 꼴의 쌍인데,
`x`의 타입 `orbit G (Quotient.out' ω)`가 `ω`에 의존한다는 점을 기억하세요.

```
example {G X : Type*} [Group G] [MulAction G X] :
 X ≃ (ω : orbitRel.Quotient G X) × (orbit G (Quotient.out ω)) :=
 MulAction.selfEquivSigmaOrbits G X

```

특히 `X`가 유한이면,
이를 `Fintype.card_congr`, `Fintype.card_sigma`와 결합하여
`X`의 기수가 각 궤도의 기수의 합(sum)이라는 것을 얻을 수 있습니다.
더 나아가 각 궤도는 안정자(stabilizer)가 왼쪽 번역(left translation)으로 작용한 몫과 동형입니다.
부분군이 왼쪽 번역으로 작용하는 이 구조는
부분군에 의한 군의 몫을 `/` 표기로 정의하는 데 쓰입니다.
따라서 다음과 같이 간결하게 말할 수 있습니다.

```
example {G X : Type*} [Group G] [MulAction G X] (x : X) :
 orbit G x ≃ G ⧸ stabilizer G x :=
 MulAction.orbitEquivQuotientStabilizer G x

```

위 두 결과를 조합한 중요한 특수한 경우는,
`X`가 군 `G` 자체이고 부분군 `H`가 번역(translation)으로 작용하는 경우입니다.
이때 모든 안정자는 자명(trivial)하므로 모든 궤도는 `H`와 동형이고,
다음을 얻습니다.

```
example {G : Type*} [Group G] (H : Subgroup G) : G ≃ (G ⧸ H) × H :=
 groupEquivQuotientProdSubgroup

```

이는 앞에서 본 라그랑주 정리의 개념적(conceptual) 변형이라 할 수 있습니다.
이 버전에는 유한성 가정(finiteness assumption)이 전혀 없다는 점에 주의하세요.

이 절의 연습문제로,
앞에서 정의한 `conjugate`를 사용해 군이 자신의 부분군들에 켤레작용(conjugation)하는 구조를 만들어 봅시다.

```
variable {G : Type*} [Group G]

lemma conjugate_one (H : Subgroup G) : conjugate 1 H = H := by
 sorry

instance : MulAction G (Subgroup G) where
 smul := conjugate
 one_smul := by
 sorry
 mul_smul := by
 sorry

end GroupActions

```

### 9.1.6. 몫군(Quotient groups)

위에서 부분군이 군에 작용하는 논의에서 `G ⧸ H`라는 몫이 등장했습니다.
일반적으로 이것은 그저 하나의 타입(type)일 뿐입니다.
그러나 `H`가 정규 부분군(normal subgroup)일 때,
몫 사상(quotient map)이 군 준동형사상이 되도록 `G ⧸ H`에 군 구조를 줄 수 있으며,
그런 군 구조는 유일합니다.

정규성(normality) 가정은 타입 클래스 `Subgroup.Normal`로 표현되어 있어서,
타입 클래스 추론(type class inference)이 이 정보를 이용해
몫 위의 군 구조를 이끌어낼 수 있습니다.

```
noncomputable section QuotientGroup

example {G : Type*} [Group G] (H : Subgroup G) [H.Normal] : Group (G ⧸ H) := inferInstance

example {G : Type*} [Group G] (H : Subgroup G) [H.Normal] : G →* G ⧸ H :=
 QuotientGroup.mk' H

```

몫군의 보편성(universal property)은 `QuotientGroup.lift`로 접근합니다.
즉, 군 준동형사상 `φ`의 핵(kernel)이 `N`을 포함하기만 하면,
`φ`는 `G ⧸ N`으로 내려갑니다(descend).

```
example {G : Type*} [Group G] (N : Subgroup G) [N.Normal] {M : Type*}
 [Group M] (φ : G →* M) (h : N ≤ MonoidHom.ker φ) : G ⧸ N →* M :=
 QuotientGroup.lift N φ h

```

위 코드 조각에서 목표 군을 `M`이라 쓴 것은,
사실 `M`에는 모노이드 구조(monoid structure)만 있어도 충분하다는 힌트입니다.

중요한 특수한 경우는 `N = ker φ`일 때입니다.
이때 내려간 준동형사상은 단사(injective)이고,
따라서 상(image)으로의 군 동형(group isomorphism)을 얻습니다.
이 결과는 흔히 제1동형정리(first isomorphism theorem)라고 불립니다.

```
example {G : Type*} [Group G] {M : Type*} [Group M] (φ : G →* M) :
 G ⧸ MonoidHom.ker φ →* MonoidHom.range φ :=
 QuotientGroup.quotientKerEquivRange φ

```

또한 준동형사상 `φ : G →* G'`와
몫군 사영 `Quotient.mk' N'`의 합성을 보며,
`G ⧸ N`에서 `G' ⧸ N'`으로 가는 준동형사상을 원할 수도 있습니다.
이를 위해 필요한 조건은 보통
“`φ`가 `N`을 `N'` 안으로 보낸다”라고 서술합니다.
하지만 이는 `φ`가 `N'`을 `N` 위로 당겨온다(pull back)는 조건과 동치이고,
후자의 형태는 존재 양화사(existential quantifier)를 포함하지 않기 때문에 다루기 더 좋습니다.

```
example {G G': Type*} [Group G] [Group G']
 {N : Subgroup G} [N.Normal] {N' : Subgroup G'} [N'.Normal]
 {φ : G →* G'} (h : N ≤ Subgroup.comap φ N') : G ⧸ N →* G' ⧸ N':=
 QuotientGroup.map N N' φ h

```

한 가지 미묘한 점은
타입 `G ⧸ N`이 정말로 `N`에 의존한다는 것입니다.
(정의적 동등성(definitional equality)까지 포함해서 말하면 그렇습니다.)
따라서 두 정규 부분군 `N`, `M`이 같다는 증명만으로는
해당 몫들을 같은 타입으로 만들 수 없습니다.
하지만 보편성(universal properties)을 사용하면 이 경우 동형(isomorphism)은 얻을 수 있습니다.

```
example {G : Type*} [Group G] {M N : Subgroup G} [M.Normal]
 [N.Normal] (h : M = N) : G ⧸ M ≃* G ⧸ N := QuotientGroup.quotientMulEquivOfEq h

```

이 절의 마지막 연습문제들에서는,
유한군 `G`의 서로소(disjoint)인 정규 부분군 `H`, `K`에 대해,
그 기수(cardinality)의 곱이 `G`의 기수와 같다면
`G`가 `H × K`와 동형임을 증명하겠습니다.
여기서 서로소라는 것은 `H ⊓ K = ⊥`를 뜻합니다.

먼저 부분군이 정규이거나 서로소라는 가정 없이,
라그랑주 정리를 조금 가지고 놀아 봅시다.

```
section
variable {G : Type*} [Group G] {H K : Subgroup G}

open MonoidHom

#check Nat.card_pos -- 부분군(subgroup)의 경우 공집합이 아님(nonempty) 가정은 자동으로 추론된다.
#check Subgroup.index_eq_card
#check Subgroup.index_mul_card
#check Nat.eq_of_mul_eq_mul_right

lemma aux_card_eq [Finite G] (h' : Nat.card G = Nat.card H * Nat.card K) :
 Nat.card (G ⧸ H) = Nat.card K := by
 sorry

```

이제부터는 부분군들이 정규이고 서로소이며,
기수 조건도 성립한다고 가정합니다.
이제 원하는 동형의 첫 번째 구성 블록(building block)을 만듭니다.

```
variable [H.Normal] [K.Normal] [Fintype G] (h : Disjoint H K)
 (h' : Nat.card G = Nat.card H * Nat.card K)

#check Nat.bijective_iff_injective_and_card
#check ker_eq_bot_iff
#check restrict
#check ker_restrict

def iso₁ : K ≃* G ⧸ H := by
 sorry

```

이제 두 번째 구성 블록을 정의할 수 있습니다.
이를 위해 `G₀`에서 `G₁ × G₂`로 가는 준동형사상을,
`G₀`에서 `G₁`, `G₂`로 가는 준동형사상들로부터 만들어 주는
`MonoidHom.prod`가 필요합니다.

```
def iso₂ : G ≃* (G ⧸ K) × (G ⧸ H) := by
 sorry

```

이제 모든 조각을 합칠 준비가 되었습니다.

```
#check MulEquiv.prodCongr

def finalIso : G ≃* H × K :=
 sorry

```

## 9.2. 환(Rings)

### 9.2.1. 환, 단원, 준동형사상, 부분환(Rings, their units, morphisms and subrings)

타입 `R` 위의 환 구조들의 타입은 `Ring R`입니다.
곱셈이 가환(commutative)이라고 가정한 버전은 `CommRing R`입니다.
우리는 이미 `ring` 전술이 가환환(commutative ring)의 공리로부터 따라오는 임의의 등식(equality)을
증명한다는 것을 보았습니다.

```
example {R : Type*} [CommRing R] (x y : R) : (x + y) ^ 2 = x ^ 2 + y ^ 2 + 2 * x * y := by ring

```

보다 일반적인 버전에서는 `R`의 덧셈이 군(group)을 이루는 대신
가법 모노이드(additive monoid)만 이루도록 가정합니다.
이에 해당하는 타입 클래스는 `Semiring R`과 `CommSemiring R`입니다.
자연수 타입은 `CommSemiring R`의 중요한 인스턴스이고,
자연수 값을 갖는 함수들의 타입도 마찬가지입니다.
또 다른 중요한 예는 환의 아이디얼(ideal)들의 타입인데,
이는 아래에서 논의합니다.
`ring` 전술이라는 이름은 두 겹으로 오해의 소지가 있습니다.
가환성을 가정하지만,
실제로는 세미링(semiring)에서도 작동하기 때문입니다.
즉, 아무 `CommSemiring`에서나 사용할 수 있습니다.

```
example (x y : ℕ) : (x + y) ^ 2 = x ^ 2 + y ^ 2 + 2 * x * y := by ring

```

곱셈 단위원(multiplicative unit)의 존재나
곱셈의 결합법칙(associativity)조차 가정하지 않는 버전도 있습니다.
하지만 여기서는 다루지 않겠습니다.

환론 입문에서 전통적으로 배우는 개념 가운데 일부는
사실 그 바탕에 있는 곱셈 모노이드(multiplicative monoid)에 관한 것입니다.
대표적인 예가 환의 단원(unit) 정의입니다.
모든 (곱셈) 모노이드 `M`에는
양쪽 역원(two-sided inverse)의 존재를 나타내는 술어(predicate) `IsUnit : M → Prop`,
단원들의 타입 `Units M` (표기 `Mˣ`),
그리고 `M`으로의 강제 변환(coercion)이 있습니다.
타입 `Units M`은 가역 원소(invertible element)와 그 역원,
그리고 둘이 실제로 서로의 역원이라는 성질들을 함께 번들합니다.
이 구현 세부 사항은 주로 계산 가능한 함수를 정의할 때 중요합니다.
대부분의 상황에서는
`IsUnit.unit {x : M} : IsUnit x → Mˣ`를 사용해 단원을 만들면 됩니다.
가환 경우(commutative case)에는
`Units.mkOfMulEqOne (x y : M) : x * y = 1 → Mˣ`도 있어서,
`x`를 단원으로 볼 수 있게 해 줍니다.

```
example (x : ℤˣ) : x = 1 ∨ x = -1 := Int.units_eq_one_or x

example {M : Type*} [Monoid M] (x : Mˣ) : (x : M) * x⁻¹ = 1 := Units.mul_inv x

example {M : Type*} [Monoid M] : Group Mˣ := inferInstance

```

두 (세미)환 `(semi)ring` `R`, `S` 사이의 환 준동형사상(ring morphism) 타입은 `RingHom R S`이고,
표기는 `R →+* S`입니다.

```
example {R S : Type*} [Ring R] [Ring S] (f : R →+* S) (x y : R) :
 f (x + y) = f x + f y := f.map_add x y

example {R S : Type*} [Ring R] [Ring S] (f : R →+* S) : Rˣ →* Sˣ :=
 Units.map f

```

그 동형(isomorphism) 버전은 `RingEquiv`이며,
표기는 `≃+*`입니다.

부분모노이드(submonoid)와 부분군(subgroup)에서와 마찬가지로,
환 `R`의 부분환(subring) 타입 `Subring R`도 있습니다.
하지만 이 타입은 부분군 타입만큼 유용하지는 않습니다.
환을 부분환으로 나누는 몫을 만들 수 없기 때문입니다.

```
example {R : Type*} [Ring R] (S : Subring R) : Ring S := inferInstance

```

또한 `RingHom.range`가 부분환을 만든다는 점도 알아 두세요.

### 9.2.2. 아이디얼과 몫(Ideals and quotients)

역사적 이유로,
Mathlib에는 가환환(commutative ring)에 대해서만 아이디얼(ideal) 이론이 있습니다.
(환 라이브러리는 원래 현대 대수기하학(modern algebraic geometry)의 기초로
빨리 나아가기 위해 개발되었습니다.)
따라서 이 절에서는 가환 (세미)환(commutative (semi)ring)을 다루겠습니다.
`R`의 아이디얼은 `R`을 `R`-모듈(module)로 본 것의 부분모듈(submodule)로 정의됩니다.
모듈은 뒤의 선형대수(linear algebra) 장에서 다루겠지만,
이 구현 세부 사항은 대부분 무시해도 괜찮습니다.
관련 보조정리 대부분(전부는 아니지만)이 아이디얼의 특수한 맥락으로 다시 서술되어 있기 때문입니다.
다만 익명 투영 표기(anonymous projection notation)는 늘 기대한 대로 작동하지는 않습니다.
예를 들어 아래 코드에서
`Ideal.Quotient.mk I`를 `I.Quotient.mk`로 바꿀 수는 없습니다.
점(`.`)이 두 개라서 `(Ideal.Quotient I).mk`로 해석되기 때문인데,
`Ideal.Quotient` 자체는 그렇게 존재하지 않습니다.

```
example {R : Type*} [CommRing R] (I : Ideal R) : R →+* R ⧸ I :=
 Ideal.Quotient.mk I

example {R : Type*} [CommRing R] {a : R} {I : Ideal R} :
 Ideal.Quotient.mk I a = 0 ↔ a ∈ I :=
 Ideal.Quotient.eq_zero_iff_mem

```

몫환(quotient ring)의 보편성(universal property)은 `Ideal.Quotient.lift`입니다.

```
example {R S : Type*} [CommRing R] [CommRing S] (I : Ideal R) (f : R →+* S)
 (H : I ≤ RingHom.ker f) : R ⧸ I →+* S :=
 Ideal.Quotient.lift I f H

```

특히 이로부터 환의 제1동형정리(first isomorphism theorem)를 얻습니다.

```
example {R S : Type*} [CommRing R] [CommRing S](f : R →+* S) :
 R ⧸ RingHom.ker f ≃+* f.range :=
 RingHom.quotientKerEquivRange f

```

아이디얼은 포함관계(inclusion)에 대한 완비 격자(complete lattice) 구조를 이루며,
동시에 세미링(semiring) 구조도 이룹니다.
이 두 구조는 서로 잘 어울립니다.

```
variable {R : Type*} [CommRing R] {I J : Ideal R}

example : I + J = I ⊔ J := rfl

example {x : R} : x ∈ I + J ↔ ∃ a ∈ I, ∃ b ∈ J, a + b = x := by
 simp [Submodule.mem_sup]

example : I * J ≤ J := Ideal.mul_le_left

example : I * J ≤ I := Ideal.mul_le_right

example : I * J ≤ I ⊓ J := Ideal.mul_le_inf

```

환 준동형사상을 사용하여 아이디얼을 전방향으로 보내거나 뒤로 당겨올 수 있습니다.
각각 `Ideal.map`, `Ideal.comap`입니다.
평소와 마찬가지로,
후자는 존재 양화사(existential quantifier)를 포함하지 않기 때문에 쓰기 더 편합니다.
그래서 몫환 사이의 준동형사상을 만들 수 있는 조건도 이 형식으로 표현됩니다.

```
example {R S : Type*} [CommRing R] [CommRing S] (I : Ideal R) (J : Ideal S) (f : R →+* S)
 (H : I ≤ Ideal.comap f J) : R ⧸ I →+* S ⧸ J :=
 Ideal.quotientMap J f H

```

한 가지 미묘한 점은 `R ⧸ I`라는 타입이 정말로 `I`에 의존한다는 것입니다.
(정의적 동등성까지 고려하면 그렇습니다.)
따라서 두 아이디얼 `I`, `J`가 같다는 증명만으로는
해당 몫들을 같은 타입으로 만들 수 없습니다.
하지만 보편성(universal properties)은 이 경우 동형을 제공합니다.

```
example {R : Type*} [CommRing R] {I J : Ideal R} (h : I = J) : R ⧸ I ≃+* R ⧸ J :=
 Ideal.quotEquivOfEq h

```

이제 중국인의 나머지 정리(Chinese remainder theorem)를 예제로 제시할 수 있습니다.
인덱스된 하한 기호 `⨅`와 타입의 큰 곱 기호 `Π`의 차이에 주의하세요.
글꼴에 따라 둘이 꽤 비슷하게 보일 수 있습니다.

```
example {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] (f : ι → Ideal R)
 (hf : ∀ i j, i ≠ j → IsCoprime (f i) (f j)) : (R ⧸ ⨅ i, f i) ≃+* Π i, R ⧸ f i :=
 Ideal.quotientInfRingEquivPiQuotient f hf

```

중국인의 나머지 정리의 초등적인 버전,
즉 `ZMod`에 관한 명제는 위 결과에서 쉽게 따라옵니다.

```
open BigOperators PiNotation

example {ι : Type*} [Fintype ι] (a : ι → ℕ) (coprime : ∀ i j, i ≠ j → (a i).Coprime (a j)) :
 ZMod (∏ i, a i) ≃+* Π i, ZMod (a i) :=
 ZMod.prodEquivPi a coprime

```

이제 연습문제 시리즈로,
중국인의 나머지 정리를 일반적인 경우에 다시 증명해 보겠습니다.

먼저 정리에 등장하는 사상을
몫환의 보편성(universal property)을 사용해 환 준동형사상으로 정의해야 합니다.

```
variable {ι R : Type*} [CommRing R]
open Ideal Quotient Function

#check Pi.ringHom
#check ker_Pi_Quotient_mk

/-- 중국인의 나머지 정리(Chinese Remainder Theorem)에 등장하는 ``R ⧸ ⨅ i, I i``에서 ``Π i, R ⧸ I i``로 가는 준동형사상(homomorphism).
 -/
def chineseMap (I : ι → Ideal R) : (R ⧸ ⨅ i, I i) →+* Π i, R ⧸ I i :=
 sorry

```

다음 두 보조정리가 `rfl`로 증명되는지 확인해 보세요.

```
lemma chineseMap_mk (I : ι → Ideal R) (x : R) :
 chineseMap I (Quotient.mk _ x) = fun i : ι ↦ Ideal.Quotient.mk (I i) x :=
 sorry

lemma chineseMap_mk' (I : ι → Ideal R) (x : R) (i : ι) :
 chineseMap I (mk _ x) i = mk (I i) x :=
 sorry

```

다음 보조정리는 아이디얼 족(family)에 아무 가정도 두지 않고,
중국인의 나머지 정리의 쉬운 방향을 증명합니다.
증명은 한 줄도 채 되지 않습니다.

```
#check injective_lift_iff

lemma chineseMap_inj (I : ι → Ideal R) : Injective (chineseMap I) := by
 sorry

```

이제 정리의 핵심부인,
`chineseMap`의 전사성(surjectivity)을 보일 준비가 되었습니다.
먼저 서로소(coprimality)
(또는 코맥시멀(co-maximality) 가정이라고도 부르는 것)을 표현하는 여러 방법을 알아야 합니다.
아래에서는 처음 두 개만 사용하면 됩니다.

```
#check IsCoprime
#check isCoprime_iff_add
#check isCoprime_iff_exists
#check isCoprime_iff_sup_eq
#check isCoprime_iff_codisjoint

```

이 기회에 `Finset`에 대한 귀납(induction on `Finset`)도 사용해 봅시다.
관련 보조정리들은 아래와 같습니다.
`ring` 전술은 세미링(semiring)에서도 작동하며,
환의 아이디얼이 세미링을 이룬다는 점을 기억하세요.

```
#check Finset.mem_insert_of_mem
#check Finset.mem_insert_self

theorem isCoprime_Inf {I : Ideal R} {J : ι → Ideal R} {s : Finset ι}
 (hf : ∀ j ∈ s, IsCoprime I (J j)) : IsCoprime I (⨅ j ∈ s, J j) := by
 classical
 simp_rw [isCoprime_iff_add] at *
 induction s using Finset.induction with
 | empty =>
 simp
 | @insert i s _ hs =>
 rw [Finset.iInf_insert, inf_comm, one_eq_top, eq_top_iff, ← one_eq_top]
 set K := ⨅ j ∈ s, J j
 calc
 1 = I + K := sorry
 _ = I + K * (I + J i) := sorry
 _ = (1 + K) * I + K * J i := sorry
 _ ≤ I + K ⊓ J i := sorry

```

이제 중국인의 나머지 정리에 등장하는 사상의 전사성을 증명할 수 있습니다.

```
lemma chineseMap_surj [Fintype ι] {I : ι → Ideal R}
 (hI : ∀ i j, i ≠ j → IsCoprime (I i) (I j)) : Surjective (chineseMap I) := by
 classical
 intro g
 choose f hf using fun i ↦ Ideal.Quotient.mk_surjective (g i)
 have key : ∀ i, ∃ e : R, mk (I i) e = 1 ∧ ∀ j, j ≠ i → mk (I j) e = 0 := by
 intro i
 have hI' : ∀ j ∈ ({i} : Finset ι)ᶜ, IsCoprime (I i) (I j) := by
 sorry
 sorry
 choose e he using key
 use mk _ (∑ i, f i * e i)
 sorry

```

이제 모든 조각이 다음 결과로 합쳐집니다.

```
noncomputable def chineseIso [Fintype ι] (f : ι → Ideal R)
 (hf : ∀ i j, i ≠ j → IsCoprime (f i) (f j)) : (R ⧸ ⨅ i, f i) ≃+* Π i, R ⧸ f i :=
 { Equiv.ofBijective _ ⟨chineseMap_inj f, chineseMap_surj hf⟩,
 chineseMap f with }

```

### 9.2.3. 대수와 다항식(Algebras and polynomials)

가환 (세미)환(commutative (semi)ring) `R`가 주어졌을 때,
`R` *위의 대수(algebra over `R`)* 란
세미링 `A`와,
그 상(image)이 `A`의 모든 원소와 가환하는 환 준동형사상(ring morphism)으로 이루어진 구조입니다.
이는 타입 클래스 `Algebra R A`로 표현됩니다.
`R`에서 `A`로 가는 이 준동형사상은 구조 사상(structure map)이라 불리며,
Lean에서는 `algebraMap R A : R →+* A`로 씁니다.
`a : A`와 `r : R`에 대해 `algebraMap R A r`로 `a`를 곱하는 것을
`r`에 의한 `a`의 스칼라 곱(scalar multiplication)이라 하고,
`r • a`로 씁니다.
이 대수 개념이 때때로
*결합적 단위원 대수(associative unital algebra)* 라고도 불린다는 점에 유의하세요.
이는 보다 일반적인 대수 개념들이 존재하기 때문입니다.

`algebraMap R A`가 환 준동형사상이라는 사실은
스칼라 곱의 여러 성질을 한꺼번에 담고 있습니다.
예를 들면 다음과 같습니다.

```
example {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (r r' : R) (a : A) :
 (r + r') • a = r • a + r' • a :=
 add_smul r r' a

example {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (r r' : R) (a : A) :
 (r * r') • a = r • r' • a :=
 mul_smul r r' a

```

두 `R`-대수 `A`, `B` 사이의 사상은
`R`의 원소에 대한 스칼라 곱과 가환하는 환 준동형사상입니다.
이들은 번들된 준동형사상(bundled morphism)이며,
타입은 `AlgHom R A B`, 표기는 `A →ₐ[R] B`입니다.

비가환 대수(non-commutative algebra)의 중요한 예로는
자기준동형(endomorphism) 대수와 정사각 행렬(square matrix) 대수가 있습니다.
이 둘은 선형대수 장에서 다룰 것입니다.
이 장에서는 가환 대수(commutative algebra)의 가장 중요한 예 중 하나인
다항식 대수(polynomial algebra)를 다루겠습니다.

계수(coefficients)가 `R`에 있는 일변수 다항식(univariate polynomial) 대수는 `Polynomial R`이고,
`Polynomial` 네임스페이스(namespace)를 열면 `R[X]`라고 쓸 수 있습니다.
`R`에서 `R[X]`로 가는 대수 구조 사상은 `C`로 쓰는데,
이는 대응하는 다항식 함수(polynomial function)가 언제나 상수(constant)이기 때문입니다.
미정원(indeterminate)은 `X`로 씁니다.

```
open Polynomial

example {R : Type*} [CommRing R] : R[X] := X

example {R : Type*} [CommRing R] (r : R) := X - C r

```

첫 번째 예제에서는 기대 타입(expected type)을 명시하는 것이 중요합니다.
정의 본문만으로는 Lean이 타입을 결정할 수 없기 때문입니다.
둘째 예제에서는 `C r`를 사용했기 때문에,
`r`의 타입을 통해 목표 다항식 대수(target polynomial algebra)를 추론할 수 있습니다.

`C`가 `R`에서 `R[X]`로 가는 환 준동형사상이므로,
`R[X]` 안에서 계산하기 전에
`map_zero`, `map_one`, `map_mul`, `map_pow` 같은
모든 환 준동형사상 보조정리를 사용할 수 있습니다.
예를 들어:

```
example {R : Type*} [CommRing R] (r : R) : (X + C r) * (X - C r) = X ^ 2 - C (r ^ 2) := by
 rw [C.map_pow]
 ring

```

계수는 `Polynomial.coeff`로 꺼낼 수 있습니다.

```
example {R : Type*} [CommRing R] (r:R) : (C r).coeff 0 = r := by simp

example {R : Type*} [CommRing R] : (X ^ 2 + 2 * X + C 3 : R[X]).coeff 1 = 2 := by simp

```

다항식의 차수(degree)를 정의하는 일은
영다항식(zero polynomial)이라는 특수한 경우 때문에 늘 까다롭습니다.
Mathlib에는 두 가지 버전이 있습니다.
`Polynomial.natDegree : R[X] → ℕ`는 영다항식에 차수 `0`을 주고,
`Polynomial.degree : R[X] → WithBot ℕ`는 `⊥`를 줍니다.
후자의 `WithBot ℕ`는 `ℕ ∪ {-∞}`처럼 생각할 수 있는데,
여기서 `-∞`는 `⊥`로 표기합니다.
이는 완비 격자(complete lattice)의 바닥 원소(bottom element)와 같은 기호입니다.
이 특별한 값은 영다항식의 차수로 사용되며,
덧셈에 대해 흡수적(absorbent)입니다.
(곱셈에 대해서는 거의 흡수적이지만 `⊥ * 0 = 0`이라는 예외가 있습니다.)

개념적으로는 `degree` 버전이 더 올바른 버전입니다.
예를 들어 기저 환(base ring)에 영인자(zero divisor)가 없다고 가정하면,
곱의 차수에 대한 기대되는 공식을 바로 말할 수 있습니다.

```
example {R : Type*} [Semiring R] [NoZeroDivisors R] {p q : R[X]} :
 degree (p * q) = degree p + degree q :=
 Polynomial.degree_mul

```

반면 `natDegree` 버전에서는 다항식이 0이 아님을 따로 가정해야 합니다.

```
example {R : Type*} [Semiring R] [NoZeroDivisors R] {p q : R[X]} (hp : p ≠ 0) (hq : q ≠ 0) :
 natDegree (p * q) = natDegree p + natDegree q :=
 Polynomial.natDegree_mul hp hq

```

하지만 `WithBot ℕ`보다 `ℕ`가 훨씬 다루기 쉽기 때문에,
Mathlib은 두 버전을 모두 제공하고 서로 변환하는 보조정리도 갖추고 있습니다.
또한 합성(composition)의 차수를 계산할 때는 `natDegree`가 더 편리합니다.
다항식의 합성은 `Polynomial.comp`이고,
다음을 갖습니다.

```
example {R : Type*} [Semiring R] [NoZeroDivisors R] {p q : R[X]} :
 natDegree (comp p q) = natDegree p * natDegree q :=
 Polynomial.natDegree_comp

```

다항식은 다항식 함수(polynomial function)를 정의합니다.
임의의 다항식은 `Polynomial.eval`로 `R` 위에서 평가할 수 있습니다.

```
example {R : Type*} [CommRing R] (P: R[X]) (x : R) := P.eval x

example {R : Type*} [CommRing R] (r : R) : (X - C r).eval r = 0 := by simp

```

특히 다항식이 사라지는(vanish) `R`의 원소 `r`을 나타내는 술어(predicate)
`IsRoot`가 있습니다.

```
example {R : Type*} [CommRing R] (P : R[X]) (r : R) : IsRoot P r ↔ P.eval r = 0 := Iff.rfl

```

`R`에 영인자가 없다고 가정하면,
다항식의 근(root)을 중복도(multiplicity)를 포함해 셀 때
그 개수는 차수보다 많지 않다고 말하고 싶습니다.
하지만 שוב 영다항식 경우가 문제가 됩니다.
그래서 Mathlib은 `Polynomial.roots`를 정의해
다항식 `P`를 멀티집합(multiset)으로 보냅니다.
즉, `P = 0`이면 빈 멀티집합(empty multiset)을,
그렇지 않으면 중복도를 포함한 근들의 멀티집합을 줍니다.
이 정의는 기저 환이 정역(domain)일 때만 주어집니다.
그렇지 않으면 좋은 성질을 갖지 못하기 때문입니다.

```
example {R : Type*} [CommRing R] [IsDomain R] (r : R) : (X - C r).roots = {r} :=
 roots_X_sub_C r

example {R : Type*} [CommRing R] [IsDomain R] (r : R) (n : ℕ):
 ((X - C r) ^ n).roots = n • {r} :=
 by simp

```

`Polynomial.eval`과 `Polynomial.roots`는
둘 다 계수환(coefficient ring)만을 봅니다.
따라서 `X ^ 2 - 2 : ℚ[X]`가 `ℝ`에서 근을 갖는다거나,
`X ^ 2 + 1 : ℝ[X]`가 `ℂ`에서 근을 갖는다고 말할 수는 없습니다.
이를 위해 `Polynomial.aeval`이 필요합니다.
이는 `P : R[X]`를 임의의 `R`-대수에서 평가합니다.
더 정확히는 세미링 `A`와 `Algebra R A` 인스턴스가 주어지면,
`Polynomial.aeval`은 `a`에서의 평가에 해당하는 `R`-대수 준동형사상을 만듭니다.
`AlgHom`에는 함수로의 강제 변환(coercion)이 있으므로,
그 결과를 다항식에 적용할 수 있습니다.
하지만 `aeval`은 다항식을 인자로 받지 않으므로,
위의 `P.eval`처럼 점 표기(dot notation)는 사용할 수 없습니다.

```
example : aeval Complex.I (X ^ 2 + 1 : ℝ[X]) = 0 := by simp

```

이 맥락에서 `roots`에 해당하는 함수는 `aroots`입니다.
이는 다항식과 대수(algebra)를 받아 멀티집합을 돌려줍니다.
(영다항식에 관해서는 `roots`와 같은 주의점이 있습니다.)

```
open Complex Polynomial

example : aroots (X ^ 2 + 1 : ℝ[X]) ℂ = {Complex.I, -I} := by
 suffices roots (X ^ 2 + 1 : ℂ[X]) = {I, -I} by simpa [aroots_def]
 have factored : (X ^ 2 + 1 : ℂ[X]) = (X - C I) * (X - C (-I)) := by
 have key : (C I * C I : ℂ[X]) = -1 := by simp [← C_mul]
 rw [C_neg]
 linear_combination key
 have p_ne_zero : (X - C I) * (X - C (-I)) ≠ 0 := by
 intro H
 apply_fun eval 0 at H
 simp [eval] at H
 simp only [factored, roots_mul p_ne_zero, roots_X_sub_C]
 rfl

-- Mathlib은 달랑베르-가우스 정리(D'Alembert-Gauss theorem)를 알고 있다: ``ℂ``는 대수적으로 닫혀 있다.
example : IsAlgClosed ℂ := inferInstance

```

더 일반적으로,
환 준동형사상 `f : R →+* S`가 주어지면
`Polynomial.eval₂`를 사용해 `R[X]`의 다항식을 `S`의 점에서 평가할 수 있습니다.
이는 `Algebra R S` 인스턴스의 존재를 가정하지 않으므로,
실제로 `R[X]`에서 `S`로 가는 함수를 만들어 줍니다.
따라서 점 표기(dot notation)도 예상대로 쓸 수 있습니다.

```
#check (Complex.ofRealHom : ℝ →+* ℂ)

example : (X ^ 2 + 1 : ℝ[X]).eval₂ Complex.ofRealHom Complex.I = 0 := by simp

```

마지막으로 다변수 다항식(multivariate polynomial)을 짧게 언급하겠습니다.
가환 세미링 `R`와 타입 `σ`가 주어지면,
계수가 `R`이고 미정원이 `σ`로 인덱싱되는 다항식들의 `R`-대수는 `MVPolynomial σ R`입니다.
`i : σ`에 대응하는 다항식은 `MvPolynomial.X i`입니다.
(평소처럼 `MVPolynomial` 네임스페이스를 열면 간단히 `X i`라고 쓸 수 있습니다.)
예를 들어 미정원 두 개가 필요하면
`σ`로 `Fin 2`를 사용해서,
\(\mathbb{R}^2\)의 단위원(unit circle)을 정의하는 다항식을 다음과 같이 쓸 수 있습니다.

```
open MvPolynomial

def circleEquation : MvPolynomial (Fin 2) ℝ := X 0 ^ 2 + X 1 ^ 2 - 1

```

함수 적용(function application)의 우선순위가 매우 높다는 점을 기억하세요.
따라서 위 식은
`(X 0) ^ 2 + (X 1) ^ 2 - 1`로 읽힙니다.
이를 평가해서 좌표가 \(1, 0\)인 점이 실제로 원 위에 있음을 확인할 수 있습니다.
`![...]` 표기는 어떤 자연수 `n`에 대해 `Fin n → X`의 원소를 뜻한다는 점도 기억하세요.
여기서 `n`은 인자의 개수로,
`X`는 인자들의 타입으로 결정됩니다.

```
example : MvPolynomial.eval ![1, 0] circleEquation = 0 := by simp [circleEquation]

```


# 10. 선형대수(Linear Algebra)

## 10.1. 벡터 공간과 선형사상(Vector spaces and linear maps)

### 10.1.1. 벡터 공간(Vector spaces)

바로 추상적 선형대수(abstract linear algebra)부터 시작하겠습니다.
즉, 임의의 체(field) 위의 벡터 공간(vector space)에서 전개되는 이론입니다.
하지만 행렬(matrix)에 대한 정보는
[10.4.1절](#matrices)에서도 찾을 수 있고,
그 부분은 논리적으로 이 추상 이론에 의존하지 않습니다.
사실 Mathlib은 “벡터 공간”보다 더 일반적인 “모듈(module)”이라는 말을 사용하는
보다 일반적인 선형대수 이론을 다루지만,
당장은 그것을 단지 조금 괴상한 철자 습관 정도로 여기고 넘어가겠습니다.

“`K`를 체라 하고 `V`를 `K` 위의 벡터 공간이라 하자”를
(그리고 이것들을 이후 결과들의 암시적 인자(implicit argument)로 삼는 것을)
Lean에서 표현하는 방법은 다음과 같습니다.

```
variable {K : Type*} [Field K] {V : Type*} [AddCommGroup V] [Module K V]

```

왜 `[AddCommGroup V] [Module K V]`라는 두 개의 타입 클래스(type class)가 따로 필요한지는
[8장](C08_Hierarchies.html#hierarchies)에서 설명했습니다.
짧게 요약하면 다음과 같습니다.
수학적으로는 `K`-벡터 공간 구조가 있으면
자동으로 가환 가법군(additive commutative group) 구조도 있다고 말하고 싶습니다.
Lean에게도 그렇게 말해 줄 수는 있습니다.
하지만 그러면 Lean이 어떤 타입 `V` 위의 그런 군 구조를 찾을 때마다,
`V`만 보고는 전혀 추론할 수 없는 *미지의* 체 `K`를 두고
벡터 공간 구조를 사방으로 뒤지게 됩니다.
이것은 타입 클래스 합성(type class synthesis) 시스템에 매우 좋지 않습니다.

벡터 `v`에 스칼라 `a`를 곱하는 연산은 `a • v`로 표기합니다.
다음 예제에서는 이 연산이 덧셈(addition)과 어떻게 상호작용하는지 보여 주는
몇 가지 대수 규칙(algebraic rule)을 나열합니다.
물론 `simp`나 `apply?`도 이런 증명을 찾아낼 수 있습니다.
또한 벡터 공간과 체의 공리로부터 따라오는 목표를 해결하는
`module` 전술(tactic)도 있습니다.
이는 가환환에서의 `ring`, 군에서의 `group` 전술과 비슷합니다.
하지만 보조정리 이름에서 스칼라 곱(scalar multiplication)이
`smul`로 축약된다는 사실은 기억해 둘 만합니다.

```
example (a : K) (u v : V) : a • (u + v) = a • u + a • v :=
 smul_add a u v

example (a b : K) (u : V) : (a + b) • u = a • u + b • u :=
 add_smul a b u

example (a b : K) (u : V) : a • b • u = b • a • u :=
 smul_comm a b u

```

조금 더 익숙한 독자를 위해 덧붙이면,
용어가 암시하듯 Mathlib의 선형대수(linear algebra)는
(반드시 가환일 필요는 없는) 환(ring) 위의 모듈(module)도 다룹니다.
사실 세미링(semi-ring) 위의 세미모듈(semi-module)까지 포괄합니다.
이 정도 일반성(generality)이 필요 없다고 생각한다면,
다음 예제가 어떻게 아이디얼(ideal)이 부분모듈(submodule)에 작용할 때의
여러 대수 규칙을 한꺼번에 담아내는지 천천히 생각해 보세요.

```
example {R M : Type*} [CommSemiring R] [AddCommMonoid M] [Module R M] :
 Module (Ideal R) (Submodule R M) :=
 inferInstance

```

### 10.1.2. 선형사상(Linear maps)

이제 선형사상(linear map)이 필요합니다.
군 준동형사상(group morphism)과 마찬가지로,
Mathlib의 선형사상은 번들된 사상(bundled map)입니다.
즉, 함수와 선형성(linearity)을 나타내는 증명들을 함께 담은 패키지(package)입니다.
이 번들된 사상은 적용될 때 보통 함수로 자동 강제 변환(coercion)됩니다.
이 설계에 대한 자세한 내용은 [8장](C08_Hierarchies.html#hierarchies)을 참고하세요.

두 `K`-벡터 공간 `V`, `W` 사이의 선형사상 타입은
`V →ₗ[K] W`로 표기합니다.
아래첨자 `l`은 linear를 뜻합니다.
처음에는 이 표기에서 `K`를 명시하는 것이 이상하게 느껴질 수 있습니다.
하지만 여러 체(field)가 동시에 등장할 때는 이것이 매우 중요합니다.
예를 들어 `ℂ`에서 `ℂ`로 가는 실수-선형(real-linear) 사상은
모든 꼴의 `z ↦ az + b\bar{z}`이고,
복소수-선형(complex-linear)인 것은 `z ↦ az`뿐입니다.
이 차이는 복소해석(complex analysis)에서 핵심적입니다.

```
variable {W : Type*} [AddCommGroup W] [Module K W]

variable (φ : V →ₗ[K] W)

example (a : K) (v : V) : φ (a • v) = a • φ v :=
 map_smul φ a v

example (v w : V) : φ (v + w) = φ v + φ w :=
 map_add φ v w

```

`V →ₗ[K] W` 자체가 흥미로운 대수 구조(algebraic structure)를 갖는다는 점도 중요합니다.
(사상을 번들로 만드는 동기 중 하나가 바로 이것입니다.)
이 타입은 `K`-벡터 공간이므로,
선형사상을 더할 수도 있고 스칼라를 곱할 수도 있습니다.

```
variable (ψ : V →ₗ[K] W)

#check (2 • φ + ψ : V →ₗ[K] W)

```

번들된 사상을 쓰는 단점 중 하나는
보통의 함수 합성(function composition)을 그대로 쓸 수 없다는 점입니다.
대신 `LinearMap.comp`나 표기 `∘ₗ`를 사용해야 합니다.

```
variable (θ : W →ₗ[K] V)

#check (φ.comp θ : W →ₗ[K] W)
#check (φ ∘ₗ θ : W →ₗ[K] W)

```

선형사상을 만드는 방법은 크게 두 가지입니다.
첫째는 함수와 선형성 증명을 직접 제공하여 구조(structure)를 만드는 것입니다.
여느 때처럼 구조 코드 액션(structure code action)이 이를 도와줍니다.
예를 들어 `example : V →ₗ[K] V := _`라고 쓴 뒤,
밑줄에 붙는 “Generate a skeleton” 코드 액션을 사용하면 됩니다.

```
example : V →ₗ[K] V where
 toFun v := 3 • v
 map_add' _ _ := smul_add ..
 map_smul' _ _ := smul_comm ..

```

`LinearMap`의 증명 필드 이름이 왜 끝에 프라임(prime)을 붙이는지 궁금할 수 있습니다.
이는 함수로의 강제 변환이 정의되기 전에 이 필드들이 먼저 정의되기 때문입니다.
따라서 이 필드들은 `LinearMap.toFun`을 기준으로 서술됩니다.
그 뒤 함수 강제 변환을 기준으로 한 `LinearMap.map_add`, `LinearMap.map_smul`이 따로 제공됩니다.
하지만 이야기는 여기서 끝이 아닙니다.
덧셈을 보존하는 모든 번들된 사상,
예를 들어 가법군 준동형사상(additive group morphism), 선형사상,
연속 선형사상(continuous linear map), `K`-대수 준동형사상 등에도 적용되는
`map_add` 버전이 또 필요합니다.
이것이 루트 네임스페이스(root namespace)의 `map_add`입니다.
중간 버전인 `LinearMap.map_add`는 조금 중복적으로 보이지만,
점 표기(dot notation)를 쓸 수 있게 해 주므로 때로는 꽤 편합니다.
`map_smul`도 마찬가지이고,
이 일반적 틀(general framework)은 [8장](C08_Hierarchies.html#hierarchies)에서 설명했습니다.

```
#check (φ.map_add' : ∀ x y : V, φ.toFun (x + y) = φ.toFun x + φ.toFun y)
#check (φ.map_add : ∀ x y : V, φ (x + y) = φ x + φ y)
#check (map_add φ : ∀ x y : V, φ (x + y) = φ x + φ y)

```

이미 Mathlib에 정의되어 있는 사상들로부터
여러 조합기(combinator)를 이용해 선형사상을 만들 수도 있습니다.
예를 들어 위 예제는 이미 `LinearMap.lsmul K V 3`으로 알려져 있습니다.
여기서 `K`와 `V`가 명시적 인자(explicit argument)라는 데에는 몇 가지 이유가 있습니다.
가장 직접적인 이유는 `LinearMap.lsmul 3`만으로는
Lean이 `V`, 심지어 `K`조차 추론할 수 없기 때문입니다.
그뿐 아니라 `LinearMap.lsmul K V` 자체도 흥미로운 객체입니다.
이는 `K →ₗ[K] V →ₗ[K] V` 타입을 가지는데,
즉 `K`를 자기 자신 위의 벡터 공간으로 본 것에서
`V`의 자기 선형사상 공간으로 가는 `K`-선형사상입니다.

```
#check (LinearMap.lsmul K V 3 : V →ₗ[K] V)
#check (LinearMap.lsmul K V : K →ₗ[K] V →ₗ[K] V)

```

선형 동형(linear isomorphism)의 타입 `LinearEquiv`도 있으며,
표기는 `V ≃ₗ[K] W`입니다.
`f : V ≃ₗ[K] W`의 역은 `f.symm : W ≃ₗ[K] V`,
`f`와 `g`의 합성은 `f.trans g` 또는 `f ≪≫ₗ g`,
`V`의 항등 동형(identity isomorphism)은 `LinearEquiv.refl K V`입니다.
이 타입의 원소는 필요할 때 자동으로 준동형사상이나 함수로 강제 변환됩니다.

```
example (f : V ≃ₗ[K] W) : f ≪≫ₗ f.symm = LinearEquiv.refl K V :=
 f.self_trans_symm

```

`LinearEquiv.ofBijective`를 사용하면
전단사 선형사상(bijective linear map)에서 선형 동형을 만들 수 있습니다.
이 경우 역함수는 비계산적(noncomputable)입니다.

```
noncomputable example (f : V →ₗ[K] W) (h : Function.Bijective f) : V ≃ₗ[K] W :=
 .ofBijective f h

```

위 예제에서 Lean은 선언된 타입을 보고
`.ofBijective`가 `LinearEquiv.ofBijective`를 뜻한다고 이해합니다.
따라서 어떤 네임스페이스도 열 필요가 없습니다.

### 10.1.3. 벡터 공간의 합과 곱(Sums and products of vector spaces)

직합(direct sum)과 직곱(direct product)을 사용하면
기존 벡터 공간으로부터 새로운 벡터 공간을 만들 수 있습니다.
먼저 두 벡터 공간의 경우부터 시작합시다.
이 경우에는 합(sum)과 곱(product)이 구별되지 않으므로,
그냥 곱 타입(product type)을 쓰면 됩니다.
아래 코드 조각에서는 모든 구조 사상(structure map),
즉 포함(inclusion)과 사영(projection)을 선형사상으로 얻는 방법과,
곱으로 들어가는 사상과 합에서 나오는 사상의 보편성(universal property)을 보여 줍니다.
(범주론(category theory)에서 말하는 sum과 product의 차이에 익숙하지 않다면,
보편성이라는 말은 잠시 무시하고 아래 예제들의 타입에 집중해도 괜찮습니다.)

```
section binary_product

variable {W : Type*} [AddCommGroup W] [Module K W]
variable {U : Type*} [AddCommGroup U] [Module K U]
variable {T : Type*} [AddCommGroup T] [Module K T]

-- 첫 번째 사영사상(projection map)
example : V × W →ₗ[K] V := LinearMap.fst K V W

-- 두 번째 사영사상(projection map)
example : V × W →ₗ[K] W := LinearMap.snd K V W

-- 곱(product)의 보편 성질(universal property)
example (φ : U →ₗ[K] V) (ψ : U →ₗ[K] W) : U →ₗ[K] V × W := LinearMap.prod φ ψ

-- 곱 사상(product map)은 예상한 대로 작동한다. 먼저 첫 번째 성분(component)
example (φ : U →ₗ[K] V) (ψ : U →ₗ[K] W) : LinearMap.fst K V W ∘ₗ LinearMap.prod φ ψ = φ := rfl

-- 곱 사상(product map)은 예상한 대로 작동한다. 이제 두 번째 성분(component)
example (φ : U →ₗ[K] V) (ψ : U →ₗ[K] W) : LinearMap.snd K V W ∘ₗ LinearMap.prod φ ψ = ψ := rfl

-- 사상(map)들을 병렬(parallel)로 결합할 수도 있다.
example (φ : V →ₗ[K] U) (ψ : W →ₗ[K] T) : (V × W) →ₗ[K] (U × T) := φ.prodMap ψ

-- 이는 사영사상(projection)과 보편 성질(universal property)을 결합해 간단히 얻어진다.
example (φ : V →ₗ[K] U) (ψ : W →ₗ[K] T) :
 φ.prodMap ψ = (φ ∘ₗ .fst K V W).prod (ψ ∘ₗ .snd K V W) := rfl

-- 첫 번째 포함사상(inclusion map)
example : V →ₗ[K] V × W := LinearMap.inl K V W

-- 두 번째 포함사상(inclusion map)
example : W →ₗ[K] V × W := LinearMap.inr K V W

-- 합(sum), 즉 쌍대곱(coproduct)의 보편 성질(universal property)
example (φ : V →ₗ[K] U) (ψ : W →ₗ[K] U) : V × W →ₗ[K] U := φ.coprod ψ

-- 쌍대곱 사상(coproduct map)은 예상한 대로 작동한다. 먼저 첫 번째 성분(component)
example (φ : V →ₗ[K] U) (ψ : W →ₗ[K] U) : φ.coprod ψ ∘ₗ LinearMap.inl K V W = φ :=
 LinearMap.coprod_inl φ ψ

-- 쌍대곱 사상(coproduct map)은 예상한 대로 작동한다. 이제 두 번째 성분(component)
example (φ : V →ₗ[K] U) (ψ : W →ₗ[K] U) : φ.coprod ψ ∘ₗ LinearMap.inr K V W = ψ :=
 LinearMap.coprod_inr φ ψ

-- 쌍대곱 사상(coproduct map)은 예상한 방식으로 정의된다.
example (φ : V →ₗ[K] U) (ψ : W →ₗ[K] U) (v : V) (w : W) :
 φ.coprod ψ (v, w) = φ v + ψ w :=
 rfl

end binary_product

```

이제 임의의 벡터 공간 족(family of vector spaces)의 합과 곱으로 넘어갑시다.
여기서는 벡터 공간 족을 정의하는 방법과,
직합(direct sum)과 직곱(direct product)의 보편성을 어떻게 꺼내 쓰는지만 살펴보겠습니다.
직합 표기법은 `DirectSum` 네임스페이스에 한정되어 있다는 점,
그리고 직합의 보편성에는 인덱스 타입(indexing type)에 대한 결정 가능한 동등성(decidable equality)이 필요하다는 점을 주의하세요.
(이것은 구현상 우연에 가까운 요구입니다.)

```
section families
open DirectSum

variable {ι : Type*} [DecidableEq ι]
 (V : ι → Type*) [∀ i, AddCommGroup (V i)] [∀ i, Module K (V i)]

-- 직접합(direct sum)의 보편 성질은 각 가산항(summand)에서 오는 사상들을 조합해
-- 직접합에서 나가는 사상을 만든다.
example (φ : Π i, (V i →ₗ[K] W)) : (⨁ i, V i) →ₗ[K] W :=
 DirectSum.toModule K ι W φ

-- 직접곱(direct product)의 보편 성질은 각 인자(factor)로 들어가는 사상들을 조합해
-- 직접곱으로 들어가는 사상을 만든다.
example (φ : Π i, (W →ₗ[K] V i)) : W →ₗ[K] (Π i, V i) :=
 LinearMap.pi φ

-- 곱(product)에서 나오는 사영사상(projection map)들
example (i : ι) : (Π j, V j) →ₗ[K] V i := LinearMap.proj i

-- 합(sum)으로 들어가는 포함사상(inclusion map)들
example (i : ι) : V i →ₗ[K] (⨁ i, V i) := DirectSum.lof K ι V i

-- 곱(product)으로 들어가는 포함사상(inclusion map)들
example (i : ι) : V i →ₗ[K] (Π i, V i) := LinearMap.single K V i

-- `ι`가 유한형(finite type)인 경우 합(sum)과 곱(product) 사이에 동형사상(isomorphism)이 있다.
example [Fintype ι] : (⨁ i, V i) ≃ₗ[K] (Π i, V i) :=
 linearEquivFunOnFintype K ι V

end families

```

## 10.2. 부분공간과 몫(Subspaces and quotients)

### 10.2.1. 부분공간(Subspaces)

선형사상이 번들된 구조인 것과 마찬가지로,
`V`의 선형 부분공간(linear subspace)도
적절한 닫힘 성질(closure property)을 만족하는 `V`의 부분집합을 담은 번들 구조입니다.
Mathlib이 실제로는 더 일반적인 맥락의 선형대수를 사용하기 때문에,
여기서도 “벡터 공간” 대신 “모듈(module)”이라는 말이 등장합니다.

```
variable {K : Type*} [Field K] {V : Type*} [AddCommGroup V] [Module K V]

example (U : Submodule K V) {x y : V} (hx : x ∈ U) (hy : y ∈ U) :
 x + y ∈ U :=
 U.add_mem hx hy

example (U : Submodule K V) {x : V} (hx : x ∈ U) (a : K) :
 a • x ∈ U :=
 U.smul_mem a hx

```

위 예제에서 중요한 점은
`Submodule K V`가 `V`의 `K`-선형 부분공간들의 타입이라는 것이지,
`U`가 `Set V`의 원소일 때의 술어(predicate) `IsSubmodule U`가 아니라는 것입니다.
`Submodule K V`에는 `Set V`로의 강제 변환(coercion)과
`V` 위의 멤버십 술어(membership predicate)가 주어져 있습니다.
왜 이렇게 하는지는 [8.3절](C08_Hierarchies.html#section-hierarchies-subobjects)을 참고하세요.

물론 두 부분공간이 같다는 것은 정확히 같은 원소를 가진다는 것과 동치입니다.
이 사실은 `ext` 전술과 함께 사용할 수 있도록 등록되어 있어서,
두 집합의 같음을 증명할 때와 같은 방식으로 두 부분공간의 같음을 증명할 수 있습니다.

예를 들어 `ℝ`이 `ℂ`의 `ℝ`-선형 부분공간이라는 것을 말하고 증명하려면,
실제로는 `Submodule ℝ ℂ` 타입의 항(term) 하나를 구성해야 합니다.
그 항을 `Set ℂ`로 투영하면 `ℝ`,
더 정확히는 `ℂ` 안으로 들어간 `ℝ`의 상(image)이 되어야 합니다.

```
noncomputable example : Submodule ℝ ℂ where
 carrier := Set.range ((↑) : ℝ → ℂ)
 add_mem' := by
 rintro _ _ ⟨n, rfl⟩ ⟨m, rfl⟩
 use n + m
 simp
 zero_mem' := by
 use 0
 simp
 smul_mem' := by
 rintro c - ⟨a, rfl⟩
 use c*a
 simp

```

`Submodule`의 증명 필드 이름 끝에 붙은 프라임(prime)은
`LinearMap`에서의 경우와 같은 이유입니다.
이 필드들은 `Membership` 인스턴스가 정의되기 전에 먼저 정의되므로,
`carrier` 필드를 기준으로 서술됩니다.
그 뒤 위에서 본 `Submodule.add_mem`, `Submodule.zero_mem`, `Submodule.smul_mem`이
이를 대체합니다.

부분공간과 선형사상을 다루는 연습으로,
선형사상에 의한 부분공간의 원상(pre-image)을 정의해 보겠습니다.
(물론 아래에서 보겠지만 Mathlib은 이미 이를 알고 있습니다.)
멤버십과 원상(preimage)이 들어간 명제를 다시 쓸 때
`Set.mem_preimage`를 사용할 수 있다는 점을 기억하세요.
이 문제에서는 그 보조정리와,
위에서 본 `LinearMap`과 `Submodule`에 대한 보조정리만 있으면 충분합니다.

```
def preimage {W : Type*} [AddCommGroup W] [Module K W] (φ : V →ₗ[K] W) (H : Submodule K W) :
 Submodule K V where
 carrier := φ ⁻¹' H
 zero_mem' := by
 sorry
 add_mem' := by
 sorry
 smul_mem' := by
 sorry

```

타입 클래스(type class)를 사용하면,
Mathlib은 벡터 공간의 부분공간이 다시 벡터 공간 구조를 물려받는다는 것을 알고 있습니다.

```
example (U : Submodule K V) : Module K U := inferInstance

```

이 예제도 약간 미묘합니다.
객체 `U`는 타입이 아니지만,
Lean은 이를 `V`의 부분형(subtype)으로 해석하여 자동으로 타입으로 강제 변환합니다.
따라서 위 예제는 좀 더 명시적으로 다음과 같이 다시 쓸 수 있습니다.

```
example (U : Submodule K V) : Module K {x : V // x ∈ U} := inferInstance

```

### 10.2.2. 완비 격자 구조와 내부 직합(Complete lattice structure and internal direct sums)

`Set V → Prop` 형태의 술어 `IsSubmodule` 대신
`Submodule K V`라는 타입을 두는 중요한 장점은,
`Submodule K V`에 추가 구조를 쉽게 줄 수 있다는 점입니다.
특히 포함관계(inclusion)에 대한 완비 격자(complete lattice) 구조를 갖습니다.
예를 들어 `V`의 두 부분공간의 교집합이 다시 부분공간이라는 보조정리를 두는 대신,
우리는 격자 연산 `⊓`로 그 교집합을 구성합니다.
그리고 나서 격자에 대한 임의의 보조정리를 적용할 수 있습니다.

두 부분공간의 하한(infimum)을 받치는 집합이
정의상 실제 교집합과 같다는 것을 확인해 봅시다.

```
example (H H' : Submodule K V) :
 ((H ⊓ H' : Submodule K V) : Set V) = (H : Set V) ∩ (H' : Set V) := rfl

```

기저 집합들의 교집합과 같은 것에 다른 기호를 쓰는 것이 이상해 보일 수 있습니다.
하지만 상한(supremum) 연산과 집합 합집합(union) 사이에는 그런 대응이 일반적으로 성립하지 않습니다.
부분공간의 합집합은 보통 부분공간이 아니기 때문입니다.
대신 합집합이 생성하는 부분공간을 써야 하며,
이는 `Submodule.span`으로 표현합니다.

```
example (H H' : Submodule K V) :
 ((H ⊔ H' : Submodule K V) : Set V) = Submodule.span K ((H : Set V) ∪ (H' : Set V)) := by
 simp [Submodule.span_union]

```

또 다른 미묘한 점은 `V` 자체는 `Submodule K V` 타입이 아니라는 것입니다.
따라서 `V`를 `V`의 부분공간으로 본 대상을 가리킬 방법이 필요합니다.
이 역시 격자 구조가 제공합니다.
전체 부분공간(full subspace)은 이 격자의 꼭대기 원소(top element)입니다.

```
example (x : V) : x ∈ (⊤ : Submodule K V) := trivial

```

마찬가지로 바닥 원소(bottom element)는
영벡터(zero vector) 하나만을 원소로 갖는 부분공간입니다.

```
example (x : V) : x ∈ (⊥ : Submodule K V) ↔ x = 0 := Submodule.mem_bot K

```

특히 이제 부분공간들이 (내부) 직합((internal) direct sum)에 있는 경우를 논할 수 있습니다.
두 부분공간의 경우에는
임의의 bounded partially ordered type에 대해 의미를 갖는 일반 술어 `IsCompl`를 사용합니다.
일반적인 부분공간 족에 대해서는 `DirectSum.IsInternal`을 사용합니다.

```
-- 두 부분공간(subspace)이 직접합(direct sum)이면 전체 공간을 생성(span)한다.
example (U V : Submodule K V) (h : IsCompl U V) :
 U ⊔ V = ⊤ := h.sup_eq_top

-- 두 부분공간이 직접합이면 교집합(intersection)은 영벡터(zero vector)만 가진다.
example (U V : Submodule K V) (h : IsCompl U V) :
 U ⊓ V = ⊥ := h.inf_eq_bot

section
open DirectSum
variable {ι : Type*} [DecidableEq ι]

-- 부분공간들이 직접합이면 전체 공간을 생성(span)한다.
example (U : ι → Submodule K V) (h : DirectSum.IsInternal U) :
 ⨆ i, U i = ⊤ := h.submodule_iSup_eq_top

-- 부분공간들이 직접합이면 서로 다른 두 부분공간의 교집합은 영벡터만 가진다.
example {ι : Type*} [DecidableEq ι] (U : ι → Submodule K V) (h : DirectSum.IsInternal U)
 {i j : ι} (hij : i ≠ j) : U i ⊓ U j = ⊥ :=
 (h.submodule_iSupIndep.pairwiseDisjoint hij).eq_bot

-- 이러한 조건들이 직접합(direct sum)을 특징짓는다.
#check DirectSum.isInternal_submodule_iff_independent_and_iSup_eq_top

-- 외적 직접합(external direct sum)과의 관계: 부분공간 족(family of subspaces)이
-- 내적 직접합(internal direct sum)을 이루면, 그 외적 직접합에서 `V`로 가는 사상은
-- 선형 동형(linear isomorphism)이다.
noncomputable example {ι : Type*} [DecidableEq ι] (U : ι → Submodule K V)
 (h : DirectSum.IsInternal U) : (⨁ i, U i) ≃ₗ[K] V :=
 LinearEquiv.ofBijective (coeLinearMap U) h
end

```

### 10.2.3. 집합이 생성하는 부분공간(Subspace spanned by a set)

기존 부분공간들로부터 새 부분공간을 만드는 것 말고도,
임의의 집합 `s`로부터 `Submodule.span K s`를 사용해 부분공간을 만들 수 있습니다.
이는 `s`를 포함하는 가장 작은 부분공간(smallest subspace)입니다.
종이 위의 수학에서는 이것이 `s`의 원소들의 모든 선형 결합(linear combination)으로 이루어진 공간이라고 말하는 것이 흔합니다.
하지만 실제로는 `Submodule.span_le`로 표현되는 보편성(universal property)과,
갈루아 연결(Galois connection) 이론 전체를 직접 쓰는 편이 더 효율적일 때가 많습니다.

```
example {s : Set V} (E : Submodule K V) : Submodule.span K s ≤ E ↔ s ⊆ E :=
 Submodule.span_le

example : GaloisInsertion (Submodule.span K) ((↑) : Submodule K V → Set V) :=
 Submodule.gi K V

```

이것만으로 부족할 때는
관련 귀납 원리(induction principle) `Submodule.span_induction`을 사용할 수 있습니다.
이 원리는 `s`의 생성공간(span)의 모든 원소에 대해 어떤 성질이 성립함을 보이려면,
그 성질이 `zero`와 `s`의 원소들에 대해 성립하고,
덧셈(sum)과 스칼라 곱(scalar multiplication)에 대해 안정적이면 된다고 말해 줍니다.

연습문제로,
`Submodule.mem_sup`의 한 방향을 다시 증명해 봅시다.
`V` 위의 여러 대수 연산들이 만족하는 공리로부터 따라오는 목표는
`module` 전술로 닫을 수 있다는 점을 기억하세요.

```
example {S T : Submodule K V} {x : V} (h : x ∈ S ⊔ T) :
 ∃ s ∈ S, ∃ t ∈ T, x = s + t := by
 rw [← S.span_eq, ← T.span_eq, ← Submodule.span_union] at h
 induction h using Submodule.span_induction with
 | mem y h =>
 sorry
 | zero =>
 sorry
 | add x y hx hy hx' hy' =>
 sorry
 | smul a x hx hx' =>
 sorry

```

### 10.2.4. 부분공간의 밀어올림과 당겨옴(Pushing and pulling subspaces)

앞서 예고했듯이,
이제 선형사상을 따라 부분공간을 전방향으로 보내고(push) 역방향으로 당겨오는(pull)
방법을 설명하겠습니다.
Mathlib에서는 평소처럼 이를 `map`과 `comap`이라 부릅니다.

```
section

variable {W : Type*} [AddCommGroup W] [Module K W] (φ : V →ₗ[K] W)

variable (E : Submodule K V) in
#check (Submodule.map φ E : Submodule K W)

variable (F : Submodule K W) in
#check (Submodule.comap φ F : Submodule K V)

```

이들은 `Submodule` 네임스페이스에 있으므로,
점 표기(dot notation)를 써서 `Submodule.map φ E` 대신 `E.map φ`라고 쓸 수도 있습니다.
하지만 읽기에는 다소 어색합니다.
(그래도 일부 Mathlib 기여자들은 이 표기를 선호합니다.)

특히 선형사상의 상(range)과 핵(kernel)은 부분공간입니다.
이 특수한 경우들은 중요하므로 별도 선언이 있습니다.

```
example : LinearMap.range φ = .map φ ⊤ := LinearMap.range_eq_map φ

example : LinearMap.ker φ = .comap φ ⊥ := Submodule.comap_bot φ -- 또는 `rfl`

```

여기서 `LinearMap.ker`는 더 많은 구조를 보존하는 사상들에도 적용되므로,
`φ.ker`처럼 점 표기로 쓸 수 없다는 점에 유의하세요.
즉, `LinearMap.ker`는 타입이 `LinearMap`으로 시작하는 인자를 기대하는 것이 아니므로
점 표기가 작동하지 않습니다.
반면 오른쪽에서는 다른 의미의 점 표기를 쓸 수 있었습니다.
왼쪽을 전개하고 나면 Lean이 `Submodule K V` 타입의 항을 기대하기 때문에,
`.comap`을 `Submodule.comap`으로 해석하는 것입니다.

다음 보조정리들은 이러한 부분공간들과 `φ`의 성질 사이의 핵심 관계를 제공합니다.

```
open Function LinearMap

example : Injective φ ↔ ker φ = ⊥ := ker_eq_bot.symm

example : Surjective φ ↔ range φ = ⊤ := range_eq_top.symm

```

연습문제로,
`map`과 `comap`의 갈루아 연결(Galois connection) 성질을 증명해 봅시다.
아래 보조정리들을 써도 되지만,
정의상 참이기 때문에 꼭 필요하지는 않습니다.

```
#check Submodule.mem_map_of_mem
#check Submodule.mem_map
#check Submodule.mem_comap

example (E : Submodule K V) (F : Submodule K W) :
 Submodule.map φ E ≤ F ↔ E ≤ Submodule.comap φ F := by
 sorry

```

### 10.2.5. 몫공간(Quotient spaces)

몫 벡터 공간(quotient vector space)은 일반 몫 표기 `⧸`을 사용합니다.
(보통의 `/`가 아니라 `\quot`로 입력하는 그 기호입니다.)
몫공간으로의 사영(projection)은 `Submodule.mkQ`,
보편성(universal property)은 `Submodule.liftQ`입니다.

```
variable (E : Submodule K V)

example : Module K (V ⧸ E) := inferInstance

example : V →ₗ[K] V ⧸ E := E.mkQ

example : ker E.mkQ = E := E.ker_mkQ

example : range E.mkQ = ⊤ := E.range_mkQ

example (hφ : E ≤ ker φ) : V ⧸ E →ₗ[K] W := E.liftQ φ hφ

example (F : Submodule K W) (hφ : E ≤ .comap φ F) : V ⧸ E →ₗ[K] W ⧸ F := E.mapQ F φ hφ

noncomputable example : (V ⧸ LinearMap.ker φ) ≃ₗ[K] range φ := φ.quotKerEquivRange

```

연습문제로,
몫공간의 부분공간들에 대한 대응 정리(correspondence theorem)를 증명해 봅시다.
Mathlib에는 이보다 조금 더 정밀한 버전 `Submodule.comapMkQRelIso`가 이미 있습니다.

```
open Submodule

#check Submodule.map_comap_eq
#check Submodule.comap_map_eq

example : Submodule K (V ⧸ E) ≃ { F : Submodule K V // E ≤ F } where
 toFun := sorry
 invFun := sorry
 left_inv := sorry
 right_inv := sorry

```

## 10.3. 자기준동형(Endomorphisms)

선형사상의 중요한 특수한 경우가 자기준동형(endomorphism),
즉 벡터 공간에서 자기 자신으로 가는 선형사상입니다.
이들은 `K`-대수(`K`-algebra)를 이루기 때문에 중요합니다.
특히 계수가 `K`인 다항식을 이들 위에서 평가할 수 있고,
고유값(eigenvalue)과 고유벡터(eigenvector)도 논할 수 있습니다.

Mathlib은 `Module.End K V := V →ₗ[K] V`라는 축약을 사용합니다.
이것은 이런 사상을 많이 다룰 때 특히 편리합니다.
(`Module` 네임스페이스를 열어 두면 더 그렇습니다.)

```
variable {K : Type*} [Field K] {V : Type*} [AddCommGroup V] [Module K V]

variable {W : Type*} [AddCommGroup W] [Module K W]

open Polynomial Module LinearMap End

example (φ ψ : End K V) : φ * ψ = φ ∘ₗ ψ :=
 End.mul_eq_comp φ ψ -- 여기서도 `rfl`이 작동한다.

-- `φ`에서 다항식 `P`를 평가(evaluate)한다.
example (P : K[X]) (φ : End K V) : V →ₗ[K] V :=
 aeval φ P

-- `φ`에서 `X`를 평가하면 다시 `φ`가 나온다.
example (φ : End K V) : aeval φ (X : K[X]) = φ :=
 aeval_X φ

```

자기준동형, 부분공간, 다항식을 함께 다루는 연습문제로,
이항 커널 보조정리(binary kernels lemma)를 증명해 봅시다.
즉, 임의의 자기준동형 `φ`와 서로소(relatively prime)인 두 다항식 `P`, `Q`에 대해
\(\ker P(φ) ⊕ \ker Q(φ) = \ker \big(PQ(φ)\big)\)가 성립함을 보이겠습니다.

`IsCoprime x y`가 `∃ a b, a * x + b * y = 1`로 정의된다는 점을 기억하세요.

```
#check Submodule.eq_bot_iff
#check Submodule.mem_inf
#check LinearMap.mem_ker

example (P Q : K[X]) (h : IsCoprime P Q) (φ : End K V) : ker (aeval φ P) ⊓ ker (aeval φ Q) = ⊥ := by
 sorry

#check Submodule.add_mem_sup
#check map_mul
#check End.mul_apply
#check LinearMap.ker_le_ker_comp

example (P Q : K[X]) (h : IsCoprime P Q) (φ : End K V) :
 ker (aeval φ P) ⊔ ker (aeval φ Q) = ker (aeval φ (P*Q)) := by
 sorry

```

이제 고유공간(eigenspace)과 고유값(eigenvalue)으로 넘어가겠습니다.
자기준동형 `φ`와 스칼라 `a`에 대응하는 고유공간은 `φ - aId`의 커널(kernel)입니다.
고유공간은 모든 `a`에 대해 정의되지만,
0이 아닌 경우에만 흥미롭습니다.
반면 고유벡터(eigenvector)는 정의상
0이 아닌 고유공간의 원소입니다.
이에 대응하는 술어는 `End.HasEigenvector`입니다.

```
example (φ : End K V) (a : K) : φ.eigenspace a = LinearMap.ker (φ - a • 1) :=
 End.eigenspace_def

```

이어 `End.HasEigenvalue`라는 술어와,
그에 대응하는 부분형(subtype) `End.Eigenvalues`도 있습니다.

```
example (φ : End K V) (a : K) : φ.HasEigenvalue a ↔ φ.eigenspace a ≠ ⊥ :=
 Iff.rfl

example (φ : End K V) (a : K) : φ.HasEigenvalue a ↔ ∃ v, φ.HasEigenvector a v :=
 ⟨End.HasEigenvalue.exists_hasEigenvector, fun ⟨_, hv⟩ ↦ φ.hasEigenvalue_of_hasEigenvector hv⟩

example (φ : End K V) : φ.Eigenvalues = {a // φ.HasEigenvalue a} :=
 rfl

-- 고유값(eigenvalue)은 최소다항식(minimal polynomial)의 근(root)이다.
example (φ : End K V) (a : K) : φ.HasEigenvalue a → (minpoly K φ).IsRoot a :=
 φ.isRoot_of_hasEigenvalue

-- 유한 차원(finite dimension)에서는 역도 성립한다. 차원(dimension)은 아래에서 다룬다.
example [FiniteDimensional K V] (φ : End K V) (a : K) :
 φ.HasEigenvalue a ↔ (minpoly K φ).IsRoot a :=
 φ.hasEigenvalue_iff_isRoot

-- 케일리-해밀턴 정리(Cayley-Hamilton theorem)
example [FiniteDimensional K V] (φ : End K V) : aeval φ φ.charpoly = 0 :=
 φ.aeval_self_charpoly

```

## 10.4. 행렬, 기저, 차원(Matrices, bases and dimension)

### 10.4.1. 행렬(Matrices)

추상 벡터 공간의 기저(basis)를 도입하기 전에,
어떤 체 `K`에 대한 \(K^n\)에서의 훨씬 초등적인 선형대수로 돌아가 봅시다.
여기서 중심 대상은 벡터(vector)와 행렬(matrix)입니다.
구체적인 벡터는 성분(component)을 쉼표로 나눈 `![…]` 표기를 사용할 수 있습니다.
구체적인 행렬은 `!![…]` 표기를 사용할 수 있는데,
행(row)은 세미콜론으로,
한 행 안의 성분은 콜론으로 구분합니다.
성분(entry)이 `ℕ`이나 `ℚ`처럼 계산 가능한 타입(computable type)일 때는
기본 연산을 시험해 보기 위해 `#eval` 명령을 사용할 수 있습니다.

```
section matrices

-- 벡터(vector) 더하기
#eval ![1, 2] + ![3, 4] -- ![4, 6]

-- 행렬(matrix) 더하기
#eval !![1, 2; 3, 4] + !![3, 4; 5, 6] -- !![4, 6; 8, 10]

-- 행렬(matrix) 곱하기
#eval !![1, 2; 3, 4] * !![3, 4; 5, 6] -- !![13, 16; 29, 36]

```

여기서 `#eval`을 쓰는 것은 탐색(exploration)을 위한 것일 뿐이라는 점을 이해하는 것이 중요합니다.
Sage 같은 컴퓨터 대수 시스템(computer algebra system)을 대신하려는 것이 아닙니다.
여기서 사용되는 행렬의 데이터 표현(data representation)은
계산 효율(computational efficiency)을 전혀 고려하지 않습니다.
배열(array) 대신 함수를 사용하며,
계산이 아니라 증명(proving)에 최적화되어 있습니다.
`#eval`이 사용하는 가상 머신(virtual machine) 역시 이런 용도에 최적화되어 있지 않습니다.

행렬 표기는 행을 나열하지만,
벡터 표기는 행벡터(row vector)도 열벡터(column vector)도 아니라는 점을 주의하세요.
왼쪽(또는 오른쪽)에서 행렬을 벡터에 곱할 때,
벡터를 각각 열벡터(또는 행벡터)로 해석합니다.
이는 `Matrix.mulVec`과 `Matrix.vecMul` 연산에 해당하며,
표기는 각각 `*ᵥ`, `ᵥ*`입니다.
이 표기들은 `Matrix` 네임스페이스 안에 있으므로,
우리는 그 네임스페이스를 열어야 합니다.

```
open Matrix

-- 행렬(matrix)이 왼쪽에서 벡터(vector)에 작용하는 경우
#eval !![1, 2; 3, 4] *ᵥ ![1, 1] -- ![3, 7]

-- 행렬이 왼쪽에서 벡터에 작용해 크기 1의 행렬이 되는 경우
#eval !![1, 2] *ᵥ ![1, 1] -- ![3]

-- 행렬이 오른쪽에서 벡터에 작용하는 경우
#eval ![1, 1, 1] ᵥ* !![1, 2; 3, 4; 5, 6] -- ![9, 12]

```

어떤 벡터로 모든 행(row) 또는 모든 열(column)이 같은 행렬을 만들려면,
행이나 열의 인덱스 타입(indexing type)과 벡터를 인자로 받는
`Matrix.replicateRow`, `Matrix.replicateCol`을 사용합니다.
예를 들어 행 또는 열이 `Fin 1`로 인덱싱되는 단일 행렬(single row/column matrix)을 얻을 수 있습니다.

```
#eval replicateRow (Fin 1) ![1, 2] -- !![1, 2]

#eval replicateCol (Fin 1) ![1, 2] -- !![1; 2]

```

그 밖에도 익숙한 연산으로
벡터 내적(dot product), 전치(transpose),
그리고 정사각 행렬(square matrix)에 대해서는 행렬식(determinant)과 자취(trace)가 있습니다.

```
-- 벡터 내적(dot product)
#eval ![1, 2] ⬝ᵥ ![3, 4] -- `11`

-- 행렬 전치(transpose)
#eval !![1, 2; 3, 4]ᵀ -- `!![1, 3; 2, 4]`

-- 행렬식(determinant)
#eval !![(1 : ℤ), 2; 3, 4].det -- `-2`

-- 대각합(trace)
#eval !![(1 : ℤ), 2; 3, 4].trace -- `5`

```

성분이 계산 가능한 타입이 아닐 때,
예를 들어 실수(real number)일 때는 `#eval`에 기대할 수 없습니다.
또한 이런 종류의 평가는 증명에서 그대로 사용할 수 없습니다.
그렇게 하려면 신뢰해야 하는 Lean의 코드 기반(trusted code base),
즉 증명 검사를 위해 신뢰해야 하는 핵심 부분이 크게 늘어나기 때문입니다.

따라서 증명에서는 `simp`, `norm_num` 전술이나,
빠른 실험을 위한 그 명령 버전(command counterpart)을 함께 쓰는 것이 좋습니다.

```
#simp !![(1 : ℝ), 2; 3, 4].det -- `4 - 2*3`

#norm_num !![(1 : ℝ), 2; 3, 4].det -- `-2`

#norm_num !![(1 : ℝ), 2; 3, 4].trace -- `5`

variable (a b c d : ℝ) in
#simp !![a, b; c, d].det -- `a * d – b * c`

```

정사각 행렬(square matrix)에서 다음으로 중요한 연산은 역행렬(inversion)입니다.
수의 나눗셈이 항상 정의되고 0으로 나누면 인위적인 값 0을 돌려주는 것처럼,
행렬의 역연산도 모든 행렬에 대해 정의되며,
가역(invertible)하지 않은 행렬에 대해서는 영행렬(zero matrix)을 돌려줍니다.

더 정확히는,
임의의 환(ring)에 대해 `Ring.inverse`라는 일반 함수가 있고,
임의의 행렬 `A`에 대해 `A⁻¹`은 `Ring.inverse A.det • A.adjugate`로 정의됩니다.
크래머 공식(Cramer’s rule)에 따르면,
행렬식(determinant)이 0이 아닐 때 이것은 באמת `A`의 역입니다.

```
#norm_num [Matrix.inv_def] !![(1 : ℝ), 2; 3, 4]⁻¹ -- !![-2, 1; 3 / 2, -(1 / 2)]

```

물론 이 정의는 가역 행렬(invertible matrix)에 대해서만 진짜로 유용합니다.
이를 기록하는 일반 타입 클래스 `Invertible`가 있습니다.
예를 들어 다음 예제에서 `simp`는
`Invertible` 타입 클래스 가정을 갖는 `inv_mul_of_invertible` 보조정리를 사용할 것입니다.
따라서 타입 클래스 합성(type class synthesis) 시스템이 이 사실을 찾을 수 있을 때만 작동합니다.
여기서는 `have` 문으로 그 사실을 제공하고 있습니다.

```
example : !![(1 : ℝ), 2; 3, 4]⁻¹ * !![(1 : ℝ), 2; 3, 4] = 1 := by
 have : Invertible !![(1 : ℝ), 2; 3, 4] := by
 apply Matrix.invertibleOfIsUnitDet
 norm_num
 simp

```

완전히 구체적인 경우에는 `norm_num` 기계도 사용할 수 있고,
마지막 줄은 `apply?`가 찾아줍니다.

```
example : !![(1 : ℝ), 2; 3, 4]⁻¹ * !![(1 : ℝ), 2; 3, 4] = 1 := by
 norm_num [Matrix.inv_def]
 exact one_fin_two.symm

```

위의 구체적 행렬들은 모두 어떤 `n`에 대해 `Fin n`으로 행과 열이 인덱싱됩니다.
(행과 열의 `n`이 같을 필요는 없습니다.)
하지만 때로는 임의의 유한 타입(finite type)으로 행렬을 인덱싱하는 편이 더 자연스럽습니다.
예를 들어 유한 그래프(finite graph)의 인접 행렬(adjacency matrix)은
행과 열을 그래프의 꼭짓점(vertices)으로 인덱싱하는 것이 자연스럽습니다.

사실 행렬에 연산을 정의하지 않고 그저 행렬 자체만 정의하려 한다면,
인덱스 타입의 유한성도 필요 없고,
성분 타입에도 어떤 대수 구조(algebraic structure)도 필요 없습니다.
그래서 Mathlib은 단순히 `Matrix m n α`를 `m → n → α`로 정의합니다.
따라서 지금까지 사용한 행렬들은 사실
`Matrix (Fin 2) (Fin 2) ℝ` 같은 타입이었습니다.
물론 대수 연산을 하려면 `m`, `n`, `α`에 대해 더 많은 가정이 필요합니다.

우리가 `m → n → α`를 직접 쓰지 않는 주된 이유는,
타입 클래스 시스템(type class system)이 우리가 무엇을 원하는지 이해하게 하려는 데 있습니다.
예를 들어 환 `R`에 대해 타입 `n → R`에는 점별 곱셈(point-wise multiplication)이 주어져 있고,
마찬가지로 `m → n → R`에도 그런 점별 곱셈이 주어집니다.
하지만 이것은 우리가 행렬에서 원하는 곱셈이 아닙니다.

아래 첫 번째 예제에서는
Lean이 `Matrix`의 정의를 꿰뚫어 보고 문장을 의미 있는 것으로 받아들이게 한 뒤,
모든 성분을 검사해서 증명합니다.

그 다음 두 예제는 Lean이 `Fin 2 → Fin 2 → ℤ`에는 점별 곱셈을,
`Matrix (Fin 2) (Fin 2) ℤ`에는 행렬 곱셈을 쓴다는 사실을 보여 줍니다.

```
section

example : (fun _ ↦ 1 : Fin 2 → Fin 2 → ℤ) = !![1, 1; 1, 1] := by
 ext i j
 fin_cases i <;> fin_cases j <;> rfl

example : (fun _ ↦ 1 : Fin 2 → Fin 2 → ℤ) * (fun _ ↦ 1 : Fin 2 → Fin 2 → ℤ) = !![1, 1; 1, 1] := by
 ext i j
 fin_cases i <;> fin_cases j <;> rfl

example : !![1, 1; 1, 1] * !![1, 1; 1, 1] = !![2, 2; 2, 2] := by
 norm_num

```

함수로서 행렬을 정의하면서도,
타입 클래스 합성에 대한 `Matrix`의 장점을 잃지 않으려면,
함수와 행렬 사이의 동치 `Matrix.of`를 사용할 수 있습니다.
이 동치는 내부적으로 `Equiv.refl`을 이용해 정의되어 있습니다.

예를 들어 벡터 `v`에 대응하는 반데르몽드 행렬(Vandermonde matrix)을 정의할 수 있습니다.

```
example {n : ℕ} (v : Fin n → ℝ) :
 Matrix.vandermonde v = Matrix.of (fun i j : Fin n ↦ v i ^ (j : ℕ)) :=
 rfl
end
end matrices

```

### 10.4.2. 기저(Bases)

이제 벡터 공간의 기저(basis)를 논하고자 합니다.
비형식적으로는 이 개념을 정의하는 방식이 여럿 있습니다.
보편성(universal property)으로 정의할 수도 있고,
선형 독립(linearly independent)이면서 생성(span)하는 벡터들의 족이라고 말할 수도 있습니다.
또는 이 성질들을 합쳐,
모든 벡터가 기저 벡터들의 선형 결합(linear combination)으로
유일하게 표현된다고 직접 말할 수도 있습니다.
또 다른 방식으로는,
기저가 기저체(base field) `K`의 어떤 거듭제곱(power)과의 선형 동형(linear isomorphism)을 제공한다고 말할 수 있습니다.

실제로 Mathlib이 내부적으로 사용하는 정의는 이 동형(isomorphism) 버전이며,
다른 특징짓기(characterization)들은 거기서 증명됩니다.
단, 기저가 무한할 수 있다는 점에서
“`K`의 거듭제곱”이라는 말을 조금 조심해서 써야 합니다.
이 대수적 맥락에서는 유한 선형 결합(finite linear combination)만 의미가 있기 때문입니다.
따라서 기준이 되는 모형 벡터 공간(reference vector space)으로는
`K`의 복사본들의 직곱(product)이 아니라 직합(sum)을 써야 합니다.
어떤 인덱스 타입 `ι`에 대해 `⨁ i : ι, K`를 사용할 수도 있지만,
대신 더 특화된 표기 `ι →₀ K`를 사용합니다.
이는 *유한 지지(finite support)를 가진 함수*를 뜻합니다.
즉, `ι`에서 `K`로 가는 함수들 가운데,
0이 아닌 값을 갖는 곳이 유한한 함수입니다.
(그 유한 집합은 함수마다 달라집니다.)
기저 `B`에서 벡터 `v`의 표현을 나타내는 함수를 `i : ι`에서 평가하면,
`i`번째 기저 벡터에 대한 `v`의 성분(component), 즉 좌표(coordinate)를 얻습니다.

인덱스 타입 `ι`로 주어진 `K`-벡터 공간 `V`의 기저 타입은 `Basis ι K V`입니다.
이 선형 동형은 `Basis.repr`이라 불립니다.

```
variable {K : Type*} [Field K] {V : Type*} [AddCommGroup V] [Module K V]

section

variable {ι : Type*} (B : Basis ι K V) (v : V) (i : ι)

-- 인덱스 ``i``에 대응하는 기저 벡터(basis vector)
#check (B i : V)

-- ``B``가 주는 모형 공간(model space)과의 선형 동형(linear isomorphism)
#check (B.repr : V ≃ₗ[K] ι →₀ K)

-- ``v``의 성분 함수(component function)
#check (B.repr v : ι →₀ K)

-- 인덱스 ``i``에 대응하는 ``v``의 성분(component)
#check (B.repr v i : K)

```

이런 동형에서 출발하는 대신,
벡터 족 `b`가 선형 독립(linearly independent)이고 생성(span)한다는 가정으로부터
기저를 만들 수도 있습니다.
이를 위해 `Basis.mk`를 사용합니다.

여기서 족이 생성한다는 가정은
`⊤ ≤ Submodule.span K (Set.range b)`로 표현됩니다.
`⊤`는 `V`를 자기 자신의 부분공간으로 본 꼭대기 부분공간(top submodule)입니다.
이 표기는 약간 우회적으로 보이지만,
아래 코드 조각에서 밑줄들이 나타내듯
더 읽기 쉬운 `∀ v, v ∈ Submodule.span K (Set.range b)`와 정의상 거의 같은 말입니다.

```
noncomputable example (b : ι → V) (b_indep : LinearIndependent K b)
 (b_spans : ∀ v, v ∈ Submodule.span K (Set.range b)) : Basis ι K V :=
 Basis.mk b_indep (fun v _ ↦ b_spans v)

-- 위 기저(basis)의 바탕이 되는 벡터 족(family of vectors)은 실제로 ``b``이다.
example (b : ι → V) (b_indep : LinearIndependent K b)
 (b_spans : ∀ v, v ∈ Submodule.span K (Set.range b)) (i : ι) :
 Basis.mk b_indep (fun v _ ↦ b_spans v) i = b i :=
 Basis.mk_apply b_indep (fun v _ ↦ b_spans v) i

```

특히 모형 벡터 공간 `ι →₀ K`에는 이른바 표준 기저(canonical basis)가 있습니다.
이 기저의 `repr` 함수를 어떤 벡터에 적용하면 항등 동형(identity isomorphism)이 됩니다.
이 기저는 `Finsupp.basisSingleOne`이라 부르는데,
`Finsupp`는 유한 지지 함수(function with finite support)를 뜻하고,
`basisSingleOne`은 기저 벡터가 입력 한 곳을 제외하면 모두 0이 되는 함수임을 뜻합니다.
더 정확히는 `i : ι`에 대응하는 기저 벡터는 `Finsupp.single i 1`입니다.
이는 `i`에서만 값 `1`을 갖고 나머지에서는 `0`인 유한 지지 함수입니다.

```
variable [DecidableEq ι]

```

```
example : Finsupp.basisSingleOne.repr = LinearEquiv.refl K (ι →₀ K) :=
 rfl

example (i : ι) : Finsupp.basisSingleOne i = Finsupp.single i 1 :=
 rfl

```

인덱스 타입이 유한할 때는 이런 유한 지지 함수 이야기가 필요 없습니다.
이 경우 훨씬 단순한 `Pi.basisFun`을 쓸 수 있으며,
이는 전체 함수공간 `ι → K`의 기저를 줍니다.

```
example [Finite ι] (x : ι → K) (i : ι) : (Pi.basisFun K ι).repr x i = x i := by
 simp

```

이제 일반적인 추상 벡터 공간의 기저 이야기로 돌아가 봅시다.
모든 벡터는 기저 벡터들의 선형 결합으로 표현됩니다.
먼저 기저가 유한한 쉬운 경우를 봅시다.

```
example [Fintype ι] : ∑ i : ι, B.repr v i • (B i) = v :=
 B.sum_repr v

```

`ι`가 유한하지 않으면 위 문장은 애초에 뜻이 없습니다.
`ι` 전체에 대해 합(sum)을 취할 수 없기 때문입니다.
하지만 실제로 합해지는 함수의 지지집합(support)은 유한합니다.
즉, 그것은 `B.repr v`의 지지집합입니다.
따라서 이 정보를 고려하는 별도의 구성이 필요합니다.
여기서 Mathlib은 적응하는 데 시간이 좀 걸리는 특수 목적 함수
`Finsupp.linearCombination`을 사용합니다.
(이는 더 일반적인 `Finsupp.sum` 위에 세워져 있습니다.)
타입 `ι`에서 기저체 `K`로 가는 유한 지지 함수 `c`와
임의의 함수 `f : ι → V`가 주어지면,
`Finsupp.linearCombination K f c`는
`c`의 지지집합 위에서 `c i • f i`를 더한 값입니다.
따라서 `c`의 지지집합을 포함하는 아무 유한 집합 위의 합으로 바꿔 쓸 수도 있습니다.

```
example (c : ι →₀ K) (f : ι → V) (s : Finset ι) (h : c.support ⊆ s) :
 Finsupp.linearCombination K f c = ∑ i ∈ s, c i • f i :=
 Finsupp.linearCombination_apply_of_mem_supported K h

```

`f` 자체가 유한 지지라고 가정해도 역시 잘 정의된 합을 얻을 수 있습니다.
하지만 `Finsupp.linearCombination`이 택한 방식은
기저 논의에 특히 적합합니다.
`Basis.sum_repr`의 일반화를 바로 서술할 수 있기 때문입니다.

```
example : Finsupp.linearCombination K B (B.repr v) = v :=
 B.linearCombination_repr v

```

`K`가 명시적 인자(explicit argument)라는 점이 의아할 수 있습니다.
`c`의 타입에서 추론할 수 있기 때문입니다.
하지만 부분적으로 적용한 `Finsupp.linearCombination K f` 자체가 흥미로운 객체라는 점이 중요합니다.
이는 단순한 함수 `ι →₀ K → V`가 아니라,
`K`-선형사상입니다.

```
variable (f : ι → V) in
#check (Finsupp.linearCombination K f : (ι →₀ K) →ₗ[K] V)

```

수학적인 이야기로 돌아가면,
형식화된 수학(formalized mathematics)에서는
기저에 대한 좌표표현(representation)이 생각보다 덜 유용하다는 점을 이해하는 것이 중요합니다.
대개는 기저의 더 추상적인 성질을 직접 쓰는 편이 효율적입니다.
특히 기저와 대수학의 다른 자유 대상(free object)을 이어 주는 보편성은,
기저 벡터들의 상(image)을 지정하여 선형사상을 구성하게 해 줍니다.
이것이 `Basis.constr`입니다.
임의의 `K`-벡터 공간 `W`에 대해,
기저 `B`는 `ι → W`에서 `V →ₗ[K] W`로 가는 선형 동형
`Basis.constr B K`를 줍니다.
이 동형은 임의의 함수 `u : ι → W`를,
각 `i : ι`에 대해 기저 벡터 `B i`를 `u i`로 보내는 선형사상으로 보낸다는 사실로 특징지어집니다.

```
section

variable {W : Type*} [AddCommGroup W] [Module K W]
 (φ : V →ₗ[K] W) (u : ι → W)

#check (B.constr K : (ι → W) ≃ₗ[K] (V →ₗ[K] W))

#check (B.constr K u : V →ₗ[K] W)

example (i : ι) : B.constr K u (B i) = u i :=
 B.constr_basis K u i

```

이 성질은 실제로도 특징적입니다.
선형사상은 기저 위의 값으로 결정되기 때문입니다.

```
example (φ ψ : V →ₗ[K] W) (h : ∀ i, φ (B i) = ψ (B i)) : φ = ψ :=
 B.ext h

```

목표 공간에도 기저 `B'`가 있다면,
선형사상을 행렬(matrix)과 동일시할 수 있습니다.
이 동일시는 `K`-선형 동형입니다.

```
variable {ι' : Type*} (B' : Basis ι' K W) [Fintype ι] [DecidableEq ι] [Fintype ι'] [DecidableEq ι']

open LinearMap

#check (toMatrix B B' : (V →ₗ[K] W) ≃ₗ[K] Matrix ι' ι K)

open Matrix -- 행렬(matrix)과 벡터(vector) 사이의 곱셈을 나타내는 ``*ᵥ`` 표기를 사용하기 위함이다.

example (φ : V →ₗ[K] W) (v : V) : (toMatrix B B' φ) *ᵥ (B.repr v) = B'.repr (φ v) :=
 toMatrix_mulVec_repr B B' φ v

variable {ι'' : Type*} (B'' : Basis ι'' K W) [Fintype ι''] [DecidableEq ι'']

example (φ : V →ₗ[K] W) : (toMatrix B B'' φ) = (toMatrix B' B'' .id) * (toMatrix B B' φ) := by
 simp

end

```

이 주제에 대한 연습문제로,
자기준동형(endomorphism)의 행렬식(determinant)이 잘 정의된다는 정리의 일부를 증명해 보겠습니다.
즉, 두 기저가 같은 타입으로 인덱싱될 때,
어떤 자기준동형에 대응하는 두 행렬의 행렬식이 같음을 보이려는 것입니다.
전체 정리를 얻으려면 모든 기저의 인덱스 타입들이 서로 동형이라는 사실을 더 결합해야 합니다.

물론 Mathlib은 이 결과를 이미 알고 있고,
`simp`만으로도 목표를 바로 닫을 수 있습니다.
하지만 너무 빨리 그렇게 하지 말고,
아래에 제시된 보조정리들을 활용해 보세요.

```
open Module LinearMap Matrix

-- `LinearMap.toMatrix`가 대수 준동형사상(algebra morphism)이라는 사실에서 오는 보조정리들
#check toMatrix_comp
#check id_comp
#check comp_id
#check toMatrix_id

-- ``Matrix.det``가 곱셈 모노이드 준동형사상(multiplicative monoid morphism)이라는 사실에서 오는 보조정리들
#check Matrix.det_mul
#check Matrix.det_one

example [Fintype ι] (B' : Basis ι K V) (φ : End K V) :
 (toMatrix B B φ).det = (toMatrix B' B' φ).det := by
 set M := toMatrix B B φ
 set M' := toMatrix B' B' φ
 set P := (toMatrix B B') LinearMap.id
 set P' := (toMatrix B' B) LinearMap.id
 sorry
end

```

### 10.4.3. 차원(Dimension)

다시 하나의 벡터 공간으로 돌아와 보면,
기저는 차원(dimension) 개념을 정의하는 데도 유용합니다.
여기서도 먼저 유한 차원(finite-dimensional)인 벡터 공간의 초등적인 경우가 있습니다.
이 경우 우리가 기대하는 차원은 자연수(natural number)이며,
Mathlib에서는 `Module.finrank`입니다.
이 함수는 기저체(base field)를 명시적 인자로 받습니다.
같은 아벨 군(abelian group)도 서로 다른 체 위의 벡터 공간이 될 수 있기 때문입니다.

```
section
#check (Module.finrank K V : ℕ)

-- `Fin n → K`는 `K` 위에서 차원 `n`을 갖는 전형적인 공간(archetypical space)이다.
example (n : ℕ) : Module.finrank K (Fin n → K) = n :=
 Module.finrank_fin_fun K

-- `ℂ`를 자기 자신 위의 벡터 공간(vector space)으로 보면 차원은 1이다.
example : Module.finrank ℂ ℂ = 1 :=
 Module.finrank_self ℂ

-- 그러나 실수 벡터 공간(real vector space)으로 보면 차원은 2이다.
example : Module.finrank ℝ ℂ = 2 :=
 Complex.finrank_real_complex

```

`Module.finrank`는 모든 벡터 공간에 대해 정의된다는 점에 유의하세요.
무한 차원(infinite-dimensional) 공간에 대해서는 0을 돌려줍니다.
이는 0으로 나누는 경우에 0을 돌려주는 것과 비슷합니다.

물론 많은 보조정리는 유한 차원 가정(finite dimensionality assumption)을 요구합니다.
이를 담당하는 것이 `FiniteDimensional` 타입 클래스입니다.
예를 들어 다음 명제가 왜 이 가정 없이 실패하는지 생각해 보세요.

```
example [FiniteDimensional K V] : 0 < Module.finrank K V ↔ Nontrivial V :=
 Module.finrank_pos_iff

```

위 명제에서 `Nontrivial V`는 `V`가 서로 다른 두 원소를 적어도 가진다는 뜻입니다.
또한 `Module.finrank_pos_iff`에는 명시적 인자가 없다는 점에도 주의하세요.
왼쪽에서 오른쪽으로 사용할 때는 괜찮지만,
오른쪽에서 왼쪽으로 사용할 때는 `Nontrivial V`라는 문장만 보고
Lean이 `K`를 추측할 방법이 없습니다.
그럴 때는 보조정리가 `R`이라는 이름의 환 위에서 서술되었는지 확인한 뒤,
이름 있는 인자(name argument) 문법을 사용하는 것이 유용합니다.
그래서 다음과 같이 쓸 수 있습니다.

```
example [FiniteDimensional K V] (h : 0 < Module.finrank K V) : Nontrivial V := by
 apply (Module.finrank_pos_iff (R := K)).1
 exact h

```

이미 `h`를 가정으로 가지고 있으니 이런 표기는 다소 이상해 보일 수 있습니다.
실제로는 `Module.finrank_pos_iff.1 h`라고 해도 됩니다.
하지만 더 복잡한 경우를 위해 이런 문법도 알아 둘 만합니다.

정의상 `FiniteDimensional K V`는 임의의 기저로부터 읽어낼 수 있습니다.

```
variable {ι : Type*} (B : Basis ι K V)

example [Finite ι] : FiniteDimensional K V := FiniteDimensional.of_fintype_basis B

example [FiniteDimensional K V] : Finite ι :=
 (FiniteDimensional.fintypeBasisIndex B).finite
end

```

부분공간(subspace)에 대응하는 부분형(subtype)이 벡터 공간 구조를 갖기 때문에,
부분공간의 차원도 말할 수 있습니다.

```
section
variable (E F : Submodule K V) [FiniteDimensional K V]

open Module

example : finrank K (E ⊔ F : Submodule K V) + finrank K (E ⊓ F : Submodule K V) =
 finrank K E + finrank K F :=
 Submodule.finrank_sup_add_finrank_inf_eq E F

example : finrank K E ≤ finrank K V := Submodule.finrank_le E

```

첫 번째 명제에서의 타입 표기(type ascription)는,
`Type*`로의 강제 변환이 너무 이르게 일어나지 않도록 하려는 것입니다.

이제 `finrank`와 부분공간에 관한 연습문제를 풀 준비가 되었습니다.

```
example (h : finrank K V < finrank K E + finrank K F) :
 Nontrivial (E ⊓ F : Submodule K V) := by
 sorry
end

```

이제 차원 이론(dimension theory)의 일반적인 경우로 넘어갑시다.
이 경우 `finrank`는 쓸모가 없지만,
같은 벡터 공간의 임의의 두 기저에 대해
그 인덱스 타입들 사이에 전단사(bijection)가 있다는 사실은 여전히 성립합니다.
따라서 차원을 기수(cardinal),
즉 “전단사의 존재라는 동치관계 아래에서 타입들의 모임을 몫으로 나눈 것”의 원소로
정의할 수 있을 것 같습니다.

기수를 논할 때는,
이 책의 다른 곳에서는 거의 무시했던 러셀의 역설(Russell’s paradox) 같은
기초론적 문제(foundational issue)를 더 이상 완전히 무시하기 어렵습니다.
모든 타입의 타입(type of all types)은 존재할 수 없습니다.
그렇게 하면 논리적 모순(logical inconsistency)이 생기기 때문입니다.
이 문제는 우주(universe)의 계층(hierarchy)으로 해결합니다.
우리는 보통 이를 무시하려고 하지만 말입니다.

각 타입은 어떤 우주 수준(universe level)을 갖고,
이 수준들은 자연수처럼 동작합니다.
특히 0번째 수준이 있고,
이에 대응하는 우주 `Type 0`은 그냥 `Type`이라고 씁니다.
이 우주는 고전 수학(classical mathematics)의 거의 모든 대상을 담기에 충분합니다.
예를 들어 `ℕ`, `ℝ`는 `Type`입니다.
각 수준 `u`에는 후속자(successor) `u + 1`이 있고,
`Type u`의 타입은 `Type (u+1)`입니다.

하지만 우주 수준은 자연수가 아닙니다.
성격이 전혀 다르며 타입조차 없습니다.
따라서 Lean 안에서 `u ≠ u + 1` 같은 문장을 쓸 수 없습니다.
그런 명제가 살아갈 타입이 애초에 없기 때문입니다.
심지어 `Type u ≠ Type (u+1)`도 말이 되지 않습니다.
`Type u`와 `Type (u+1)`는 서로 다른 타입을 갖기 때문입니다.

우리가 `Type*`라고 쓸 때마다,
Lean은 `u_n`이라는 이름의 우주 수준 변수를 자동으로 넣습니다.
이를 통해 정의와 명제가 모든 우주에서 살아갈 수 있습니다.

어떤 우주 수준 `u`가 주어지면,
`Type u` 위에 두 타입 `α`, `β` 사이에 전단사가 존재할 때 동치라고 보는
동치관계(equivalence relation)를 정의할 수 있습니다.
이 몫 타입은 `Cardinal.{u}`라고 하며 `Type (u+1)`에 놓입니다.
중괄호는 우주 변수를 뜻합니다.
`α : Type u`의 상(image)은 `Cardinal.mk α : Cardinal.{u}`입니다.

하지만 서로 다른 우주의 기수(cardinal)를 직접 비교할 수는 없습니다.
그래서 기술적으로는
벡터 공간 `V`의 차원을 “`V`의 기저를 인덱싱하는 모든 타입의 기수”로 바로 정의할 수 없습니다.
대신 `V` 안의 모든 선형 독립 집합(linearly independent set)의 기수들의 상한(supremum)으로
`Module.rank K V`를 정의합니다.
`V`의 우주 수준이 `u`이면,
그 랭크(rank)는 `Cardinal.{u}` 타입을 가집니다.

```
#check V -- Type u_2
#check Module.rank K V -- Cardinal.{u_2}

```

이 정의를 기저와 다시 연결할 수는 있습니다.
우주 수준에는 가환적인 `max` 연산도 있고,
두 우주 수준 `u`, `v`에 대해
`Cardinal.lift.{u, v} : Cardinal.{v} → Cardinal.{max v u}`라는 연산이 있습니다.
이것을 이용해 기수를 공통 우주로 올려 보낸 뒤,
차원 정리(dimension theorem)를 서술할 수 있습니다.

```
universe u v -- `u`와 `v`는 우주 수준(universe level)을 나타낸다.

variable {ι : Type u} (B : Basis ι K V)
 {ι' : Type v} (B' : Basis ι' K V)

example : Cardinal.lift.{v, u} (.mk ι) = Cardinal.lift.{u, v} (.mk ι') :=
 mk_eq_mk_of_basis B B'

```

마지막으로,
유한 차원인 경우를 이 논의와 연결하려면
자연수에서 유한 기수(finite cardinal)로의 강제 변환을 사용하면 됩니다.
(더 정확히는 `V`의 우주 수준에 놓인 `Cardinal.{v}` 안의 유한 기수입니다.)

```
example [FiniteDimensional K V] :
 (Module.finrank K V : Cardinal) = Module.rank K V :=
 Module.finrank_eq_rank K V

```


# 11. 위상수학(Topology)

미적분학(calculus)은 함수(function) 개념에 바탕을 둡니다.
함수는 서로 의존하는 양(quantity)을 모델링하는 데 쓰입니다.
예를 들어 시간에 따라 변하는 양을 연구하는 일은 매우 흔합니다.
또한 *극한(limit)* 개념도 핵심적입니다.
함수 `f(x)`의 극한이,
`x`가 어떤 값 `a`에 가까워질 때 값 `b`라고 말할 수 있습니다.
또는 `x`가 `a`로 갈 때 `f(x)`가 `b`에 *수렴한다(converges to)* 고 말할 수도 있습니다.
동등하게,
`x`가 `a`에 가까워질 때 `f(x)`가 `b`에 가까워진다거나,
`x`가 `a`로 *간다(tends to)* 고 할 때 `f(x)`가 `b`로 간다고 말할 수도 있습니다.
우리는 이미 [3.6절](C03_Logic.html#sequences-and-convergence)에서
이런 개념들을 다루기 시작했습니다.

*위상수학(topology)* 은 극한과 연속성(continuity)을 추상적으로 연구하는 분야입니다.
[2장](C02_Basics.html#basics)부터 [7장](C07_Structures.html#structures)까지에서
형식화(formalization)의 기본기를 다루었으므로,
이 장에서는 위상적 개념(topological notion)이 Mathlib에서 어떻게 형식화되는지 설명하겠습니다.
위상적 추상화(topological abstraction)는 훨씬 더 일반적인 맥락에 적용될 뿐 아니라,
역설적으로 보일 수도 있지만,
구체적인 경우에 극한과 연속성을 더 쉽게 다루게 해 주기도 합니다.

위상적 개념은 꽤 여러 층의 수학적 구조(mathematical structure) 위에 세워집니다.
첫 번째 층은 [4장](C04_Sets_and_Functions.html#sets-and-functions)에서 다룬
소박한 집합론(naive set theory)입니다.
그 다음 층은 [11.1절](#filters)에서 설명할 *필터(filter)* 이론입니다.
그 위에 *위상 공간(topological space)*,
*거리 공간(metric space)*,
그리고 그 중간쯤 되는 조금 더 낯선 개념인 *균등 공간(uniform space)* 이론이 놓입니다.

앞선 장들은 아마 여러분에게 익숙한 수학 개념들에 기대고 있었겠지만,
필터(filter)라는 개념은 현업 수학자들 가운데에서도 익숙하지 않은 경우가 많습니다.
그럼에도 이 개념은 수학을 효과적으로 형식화하는 데 본질적입니다.
왜 그런지 설명해 봅시다.
임의의 함수 `f : ℝ → ℝ`를 생각합시다.
우리는 `x`가 어떤 값 `x₀`에 가까워질 때 `f x`의 극한을 생각할 수 있습니다.
하지만 `x`가 양의 무한대(positive infinity)나 음의 무한대(negative infinity)로 갈 때의 극한도 생각할 수 있습니다.
또한 `x`가 `x₀`의 오른쪽에서 `x₀⁺`로 가거나,
왼쪽에서 `x₀⁻`로 갈 때의 극한도 생각할 수 있습니다.
더 나아가 `x`가 `x₀`, `x₀⁺`, `x₀⁻`로 가되,
값 `x₀` 자체는 취하지 못하도록 제한할 수도 있습니다.
이렇게만 해도 `x`가 무엇에 “가까워지는지”에 대한 경우가 적어도 여덟 가지나 됩니다.
여기에 `x`를 유리수 값으로 제한하거나,
정의역(domain)에 다른 제약을 더할 수도 있지만,
일단은 이 여덟 가지 경우만 생각합시다.

공역(codomain) 쪽에도 비슷한 선택지가 있습니다.
`f x`가 어떤 값을 왼쪽이나 오른쪽에서 향하는지,
양의 무한대나 음의 무한대로 향하는지 등을 지정할 수 있습니다.
예를 들어 `x`가 `x₀`의 오른쪽에서 `x₀`와 같지 않게 접근할 때,
`f x`가 `+∞`로 간다고 말하고 싶을 수 있습니다.
이렇게만 해도 서로 다른 극한 진술(limit statement)이 64가지가 됩니다.
게다가 아직 [3.6절](C03_Logic.html#sequences-and-convergence)에서 했던 수열(sequence)의 극한조차 다루지 않았습니다.

문제는 이를 뒷받침하는 보조정리(supporting lemma)에서도 더 심해집니다.
예를 들어 극한은 합성(compose)됩니다.
즉, `x`가 `x₀`로 갈 때 `f x`가 `y₀`로 가고,
`y`가 `y₀`로 갈 때 `g y`가 `z₀`로 간다면,
`x`가 `x₀`로 갈 때 `g ∘ f x`는 `z₀`로 갑니다.
여기에는 “간다(tends to)”라는 개념이 세 번 등장하고,
각각은 앞 문단에서 말한 여덟 가지 방식으로 구체화될 수 있습니다.
그러면 무려 512개의 보조정리가 필요합니다.
라이브러리에 넣기에는 너무 많습니다.
비형식적 수학에서는 보통 이런 것 가운데 두세 개만 증명하고,
나머지는 “같은 방식으로 증명된다”고 한마디 하고 넘어갑니다.
형식화된 수학(formalized mathematics)에서는
이 “같다”는 개념을 명시적으로 드러내야 하는데,
바로 그 일을 해 주는 것이 부르바키(Bourbaki)의 필터 이론입니다.

## 11.1. 필터(Filters)

타입 `X` 위의 *필터(filter)* 란
아래에서 설명할 세 조건을 만족하는 `X`의 부분집합들의 모임(collection)입니다.
이 개념은 서로 관련된 두 가지 생각을 뒷받침합니다.

* *극한(limit)*: 앞에서 이야기한 모든 종류의 극한,
  즉 수열의 유한 극한과 무한 극한,
  한 점이나 무한대에서의 함수의 유한 극한과 무한 극한 등을 모두 포괄합니다.

* *충분히 나중에 성립하는 것(things happening eventually)*:
  충분히 큰 `n : ℕ`에 대해 성립하는 성질,
  어떤 점 `x`에 충분히 가까운 점들에서 성립하는 성질,
  서로 충분히 가까운 두 점의 쌍에 대해 성립하는 성질,
  또는 측도론(measure theory)의 의미에서 거의 모든 곳(almost everywhere)에서 성립하는 성질 등을 포함합니다.
  쌍대적으로 필터는 *자주 일어나는 것(things happening often)* 도 표현합니다.
  임의로 큰 `n`에 대해,
  어떤 점의 임의의 근방(neighborhood) 안의 점에 대해,
  같은 식입니다.

이 설명에 해당하는 필터들은 뒤에서 정의하겠지만,
일단 이름만 먼저 적어 두겠습니다.

* `(atTop : Filter ℕ)`: 어떤 `N`에 대해 `{n | n ≥ N}`을 포함하는 `ℕ`의 부분집합들로 이루어진 필터

* `𝓝 x`: 위상 공간(topological space)에서 `x`의 근방(neighborhood)들로 이루어진 필터

* `𝓤 X`: 균등 공간(uniform space)의 entourage들로 이루어진 필터
  (균등 공간은 거리 공간과 위상군(topological group)을 일반화합니다)

* `μ.ae`: 측도 `μ`에 대해 그 여집합(complement)이 측도 0인 집합들로 이루어진 필터

일반적인 정의는 다음과 같습니다.
필터 `F : Filter X`는
다음 조건을 만족하는 집합족 `F.sets : Set (Set X)`입니다.

* `F.univ_sets : univ ∈ F.sets`

* `F.sets_of_superset : ∀ {U V}, U ∈ F.sets → U ⊆ V → V ∈ F.sets`

* `F.inter_sets : ∀ {U V}, U ∈ F.sets → V ∈ F.sets → U ∩ V ∈ F.sets`.

첫 번째 조건은 `X`의 전체 집합이 `F.sets`에 속한다는 말입니다.
두 번째 조건은 `U`가 `F.sets`에 속하면,
`U`를 포함하는 모든 집합도 `F.sets`에 속한다는 말입니다.
세 번째 조건은 `F.sets`가 유한 교집합(finite intersection)에 대해 닫혀 있다는 말입니다.
Mathlib에서는 필터 `F`를 `F.sets`와 그 세 성질을 묶은 구조체(structure)로 정의합니다.
하지만 그 성질들은 추가적인 데이터를 담고 있지 않고,
실제로는 `F`와 `F.sets`를 거의 같은 것으로 생각하는 편이 편리합니다.
그래서 `U ∈ F`를 `U ∈ F.sets`의 뜻으로 정의합니다.
이 때문에 `U ∈ F`를 포함하는 보조정리 이름들에
`sets`라는 말이 들어갑니다.

필터를 “충분히 큰(sufficiently large)” 집합의 개념을 정하는 것으로 생각하면 도움이 될 수 있습니다.
그러면 첫 번째 조건은 `univ`가 충분히 크다는 말이고,
두 번째 조건은 충분히 큰 집합을 포함하는 집합도 충분히 크다는 말이며,
세 번째 조건은 충분히 큰 두 집합의 교집합도 충분히 크다는 말입니다.

어쩌면 타입 `X` 위의 필터를
`Set X`의 일반화된 원소(generalized element)로 생각하는 편이 더 유익할 수도 있습니다.
예를 들어 `atTop`은 “매우 큰 수들의 집합”이고,
`𝓝 x₀`는 “`x₀`에 매우 가까운 점들의 집합”입니다.
이 관점의 한 표현으로,
임의의 `s : Set X`에 대해
`s`를 포함하는 모든 집합으로 이루어진 *주필터(principal filter)* 를 대응시킬 수 있습니다.
이 정의는 이미 Mathlib에 있고,
`Filter` 네임스페이스에 한정된 표기 `𝓟`를 갖습니다.
연습 삼아 이를 직접 정의해 보겠습니다.

```
def principal {α : Type*} (s : Set α) : Filter α
 where
 sets := { t | s ⊆ t }
 univ_sets := sorry
 sets_of_superset := sorry
 inter_sets := sorry

```

두 번째 예제로 `atTop : Filter ℕ`를 정의해 보겠습니다.
(`ℕ` 대신 preorder를 가진 아무 타입을 써도 됩니다.)

```
example : Filter ℕ :=
 { sets := { s | ∃ a, ∀ b, a ≤ b → b ∈ s }
 univ_sets := sorry
 sets_of_superset := sorry
 inter_sets := sorry }

```

실수 `x : ℝ`의 근방 필터 `𝓝 x`도 직접 정의할 수 있습니다.
실수에서 `x`의 근방은
Mathlib에서 `Ioo (x₀ - ε) (x₀ + ε)`로 쓰는 열린구간(open interval)
\((x₀ - \varepsilon, x₀ + \varepsilon)\) 하나를 포함하는 집합입니다.
(물론 Mathlib에서는 이것도 더 일반적인 근방 개념의 특수한 경우일 뿐입니다.)

이제 이 예제들만으로도,
함수 `f : X → Y`가 어떤 필터 `F : Filter X`를 따라
어떤 필터 `G : Filter Y`로 수렴(converge)한다는 것이 무슨 뜻인지 정의할 수 있습니다.

```
def Tendsto₁ {X Y : Type*} (f : X → Y) (F : Filter X) (G : Filter Y) :=
 ∀ V ∈ G, f ⁻¹' V ∈ F

```

`X = ℕ`, `Y = ℝ`이면
`Tendsto₁ u atTop (𝓝 x)`는 수열 `u : ℕ → ℝ`가 실수 `x`로 수렴한다는 말과 같습니다.
`X`, `Y`가 둘 다 `ℝ`이면
`Tendsto f (𝓝 x₀) (𝓝 y₀)`는 익숙한 극한 개념
\(\lim_{x \to x₀} f(x) = y₀\)과 동치입니다.
도입부에서 언급한 다른 모든 형태의 극한도,
원천(source)과 목표(target)에 적절한 필터를 택한 `Tendsto₁`의 인스턴스로 표현할 수 있습니다.

위의 `Tendsto₁`는 Mathlib에 정의되어 있는 `Tendsto`와 정의상 동등(definitionally equivalent)합니다.
하지만 Mathlib의 `Tendsto`는 더 추상적으로 정의됩니다.
`Tendsto₁`의 문제점은
양화사 `∀ V`와 `G`의 원소들을 드러내고 있다는 점입니다.
반면 필터를 일반화된 집합처럼 보는 직관은 숨겨져 버립니다.
필터에 대한 보다 대수적(algebraic)이고 집합론적인 장치를 사용하면,
양화사 `∀ V`를 감추고 이 직관을 더 두드러지게 만들 수 있습니다.
첫 번째 재료는 임의의 함수 `f : X → Y`에 대응하는 *밀어올림(pushforward)* 연산 `f_*`입니다.
Mathlib에서는 `Filter.map f`라고 씁니다.
`X` 위의 필터 `F`가 주어지면,
`Filter.map f F : Filter Y`는
정의상 `V ∈ Filter.map f F ↔ f ⁻¹' V ∈ F`가 성립하도록 정의됩니다.
예제 파일에서는 `Filter` 네임스페이스를 열어 두었기 때문에
`Filter.map`을 그냥 `map`이라고 쓸 수 있습니다.
그러면 `Tendsto`의 정의를 `Filter Y` 위의 순서(order relation)로 다시 쓸 수 있습니다.
이 순서는 멤버 집합들의 역포함(reversed inclusion)입니다.
즉, `G H : Filter Y`에 대해
`G ≤ H ↔ ∀ V : Set Y, V ∈ H → V ∈ G`가 됩니다.

```
def Tendsto₂ {X Y : Type*} (f : X → Y) (F : Filter X) (G : Filter Y) :=
 map f F ≤ G

example {X Y : Type*} (f : X → Y) (F : Filter X) (G : Filter Y) :
 Tendsto₂ f F G ↔ Tendsto₁ f F G :=
 Iff.rfl

```

필터 위의 순서가 뒤집혀 있는 것처럼 느껴질 수 있습니다.
하지만 `𝓟 : Set X → Filter X`가 어떤 집합 `s`를 그에 대응하는 주필터(principal filter)로 보내는 포함으로 작용한다고 보고,
필터를 `Set X`의 일반화된 원소로 생각해 보세요.
이 포함은 순서를 보존하므로,
`Filter`의 순서도 일반화된 집합 사이의 자연스러운 포함 관계로 볼 수 있습니다.
이 비유에서 `map`은 직접상(direct image)에 해당합니다.
실제로 `map f (𝓟 s) = 𝓟 (f '' s)`입니다.

이제 수열 `u : ℕ → ℝ`가 점 `x₀`로 수렴한다는 것이
`map u atTop ≤ 𝓝 x₀`와 동치인 이유를 직관적으로 이해할 수 있습니다.
이 부등식은
“매우 큰 자연수들의 집합”의 `u`에 의한 “직접상”이
“`x₀`에 매우 가까운 점들의 집합” 안에 포함된다는 말입니다.

약속한 대로 `Tendsto₂`의 정의는 양화사나 집합을 전혀 드러내지 않습니다.
또한 `map` 연산의 대수적 성질을 활용합니다.
첫째, 모든 `Filter.map f`는 단조(monotone)입니다.
둘째, `Filter.map`은 합성(composition)과 양립합니다.

```
#check (@Filter.map_mono : ∀ {α β} {m : α → β}, Monotone (map m))

#check
 (@Filter.map_map :
 ∀ {α β γ} {f : Filter α} {m : α → β} {m' : β → γ}, map m' (map m f) = map (m' ∘ m) f)

```

이 두 성질을 합치면,
도입부에서 말한 합성 극한 보조정리의 512개 변형을 한꺼번에,
그리고 그 이상까지 한 방에 얻을 수 있습니다.
아래 명제를 증명하는 연습을 해 보세요.
`Tendsto₁`의 전칭 양화사 정의를 써도 되고,
대수적 정의와 위의 두 보조정리를 함께 써도 됩니다.

```
example {X Y Z : Type*} {F : Filter X} {G : Filter Y} {H : Filter Z} {f : X → Y} {g : Y → Z}
 (hf : Tendsto₁ f F G) (hg : Tendsto₁ g G H) : Tendsto₁ (g ∘ f) F H :=
 sorry

```

밀어올림(pushforward)은 함수의 정의역(source)에서 공역(target)으로 필터를 보냅니다.
반대로 가는 *당겨옴(pullback)* 연산 `Filter.comap`도 있습니다.
이는 집합의 원상(preimage)을 일반화한 것입니다.
임의의 함수 `f`에 대해,
`Filter.map f`와 `Filter.comap f`는 *갈루아 연결(Galois connection)* 을 이룹니다.
즉, 모든 `F`, `G`에 대해 다음을 만족합니다.

> 
> `Filter.map_le_iff_le_comap : Filter.map f F ≤ G ↔ F ≤ Filter.comap f G`
> 
> 

이 연산을 사용하면
Mathlib의 `Tendsto`와 증명 가능(provably)하게는 동치이지만
정의상(definitionally)은 동치가 아닌 또 다른 `Tendsto` 정식을 줄 수도 있습니다.

`comap`은 필터를 부분형(subtype)으로 제한(restrict)하는 데에도 쓸 수 있습니다.
예를 들어 `f : ℝ → ℝ`, `x₀ : ℝ`, `y₀ : ℝ`가 있고,
`x`가 유리수 안에서 `x₀`로 갈 때 `f x`가 `y₀`로 간다고 서술하고 싶다고 합시다.
그러면 포함 사상 `(↑) : ℚ → ℝ`을 사용해
`𝓝 x₀`를 `ℚ`로 당겨온 뒤,
`Tendsto (f ∘ (↑) : ℚ → ℝ) (comap (↑) (𝓝 x₀)) (𝓝 y₀)`라고 쓰면 됩니다.

```
variable (f : ℝ → ℝ) (x₀ y₀ : ℝ)

#check comap ((↑) : ℚ → ℝ) (𝓝 x₀)

#check Tendsto (f ∘ (↑)) (comap ((↑) : ℚ → ℝ) (𝓝 x₀)) (𝓝 y₀)

```

당겨옴 연산도 합성과 양립하지만,
이는 *반공변적(contravariant)* 입니다.
즉, 인자의 순서를 뒤집습니다.

```
section
variable {α β γ : Type*} (F : Filter α) {m : γ → β} {n : β → α}

#check (comap_comap : comap m (comap n F) = comap (n ∘ m) F)

end

```

이제 평면 `ℝ × ℝ`로 시선을 옮겨,
점 `(x₀, y₀)`의 근방(neighborhood)들이 `𝓝 x₀`, `𝓝 y₀`와 어떻게 관련되는지 살펴봅시다.
이에 답하는 연산이 곱(product) 연산
`Filter.prod : Filter X → Filter Y → Filter (X × Y)`이고,
표기는 `×ˢ`입니다.

```
example : 𝓝 (x₀, y₀) = 𝓝 x₀ ×ˢ 𝓝 y₀ :=
 nhds_prod_eq

```

이 곱 연산은 `comap`과 `inf` 연산으로 정의됩니다.

> 
> `F ×ˢ G = (comap Prod.fst F) ⊓ (comap Prod.snd G)`.
> 
> 

여기서 `inf`는 임의의 타입 `X`에 대한 `Filter X`의 격자(lattice) 구조에서의 하한입니다.
즉, `F ⊓ G`는 `F`, `G` 둘보다 작으면서도 가장 큰 필터입니다.
따라서 `inf`는 집합 교집합(intersection)을 일반화합니다.

Mathlib의 많은 증명은
이처럼 `map`, `comap`, `inf`, `sup`, `prod` 구조를 모두 사용하여,
필터의 원소를 직접 언급하지 않고도 수렴(convergence)에 대한 대수적 증명을 전개합니다.
필요하면 `Tendsto`와 `Filter.prod`의 정의를 전개(unfold)하면서,
다음 보조정리를 그런 식으로 증명해 보세요.

```
#check le_inf_iff

example (f : ℕ → ℝ × ℝ) (x₀ y₀ : ℝ) :
 Tendsto f atTop (𝓝 (x₀, y₀)) ↔
 Tendsto (Prod.fst ∘ f) atTop (𝓝 x₀) ∧ Tendsto (Prod.snd ∘ f) atTop (𝓝 y₀) :=
 sorry

```

순서화된 타입 `Filter X`는 사실 *완비 격자(complete lattice)* 입니다.
즉, 바닥 원소(bottom element), 꼭대기 원소(top element)가 있고,
`X` 위의 필터들의 모든 집합에 대해 `Inf`, `Sup`가 존재합니다.

필터 정의의 두 번째 성질
(어떤 집합 `U`가 `F`에 속하면 `U`보다 큰 집합도 모두 `F`에 속한다는 성질)을 생각해 보면,
첫 번째 성질
(`X`의 전체 집합이 `F`에 속한다는 성질)은
`F`가 공집합인 집합족(empty collection of sets)이 아니라는 것과 동치입니다.
하지만 이것은 공집합 `∅`가 `F`의 *원소*인지와는 다른 문제입니다.
필터의 정의는 `∅ ∈ F`를 금지하지 않습니다.
하지만 공집합이 `F`에 들어가면,
모든 집합이 `F`에 들어갑니다.
즉, `∀ U : Set X, U ∈ F`가 됩니다.
이 경우 `F`는 아주 자명한(trivial) 필터인데,
완비 격자 `Filter X`의 바닥 원소가 바로 이것입니다.
이 점은 부르바키의 필터 정의와 다릅니다.
부르바키는 공집합을 포함하는 필터를 허용하지 않습니다.

우리는 정의에 자명한 필터를 포함시키기 때문에,
일부 보조정리에서는 비자명성(nontriviality)을 명시적으로 가정해야 합니다.
그 대가로 전체 이론의 전역적 성질(global property)은 더 좋아집니다.
자명한 필터를 포함시키면 바닥 원소를 갖게 된다는 것은 이미 보았습니다.
또 `principal : Set X → Filter X`를 정의할 수 있게 됩니다.
이 함수는 `∅`를 아무 추가 가정 없이 `⊥`로 보냅니다.
`comap`을 아무 추가 가정 없이 정의할 수 있게 되는 것도 같은 이유입니다.
실제로 `F ≠ ⊥`인데도 `comap f F = ⊥`가 될 수 있습니다.
예를 들어 `x₀ : ℝ`, `s : Set ℝ`가 주어졌을 때,
`𝓝 x₀`를 `s`에 대응하는 부분형(subtype)으로의 포함 사상 아래로 당겨오면,
그 필터가 비자명할 필요충분조건은 `x₀`가 `s`의 폐포(closure)에 속하는 것입니다.

어떤 필터가 비자명하다는 가정이 필요한 보조정리들을 다루기 위해,
Mathlib은 `Filter.NeBot`라는 타입 클래스를 갖고 있습니다.
라이브러리에는 `(F : Filter X) [F.NeBot]`를 가정하는 보조정리들이 있습니다.
예를 들어 인스턴스 데이터베이스(instance database)는 `(atTop : Filter ℕ).NeBot`를 알고 있고,
비자명한 필터를 밀어올리면(push forward) 여전히 비자명하다는 것도 알고 있습니다.
따라서 `[F.NeBot]`를 가정하는 보조정리는
임의의 수열 `u`에 대해 `map u atTop`에도 자동으로 적용됩니다.

필터의 대수적 성질과 극한과의 관계에 대한 설명은 이제 거의 끝났습니다.
하지만 아직 우리가 정말로 익숙한 극한 개념을 되찾았다는 점을 정당화하지는 못했습니다.
겉으로 보면 `Tendsto u atTop (𝓝 x₀)`는
[3.6절](C03_Logic.html#sequences-and-convergence)에서 정의한 수렴보다 더 강해 보일 수 있습니다.
왜냐하면 `x₀`의 *모든* 근방이 `atTop`에 속하는 원상을 가져야 한다고 요구하기 때문입니다.
반면 보통의 정의는 표준 근방(standard neighborhood)
`Ioo (x₀ - ε) (x₀ + ε)`에 대해서만 요구합니다.
핵심은 모든 근방이 정의상 이런 표준 근방 하나를 포함한다는 점입니다.
이 관찰이 *필터 기저(filter basis)* 개념으로 이어집니다.

`F : Filter X`가 주어졌을 때,
집합족 `s : ι → Set X`가 `F`의 기저(basis)라는 것은,
모든 집합 `U`에 대해
`U ∈ F`가 `s i` 중 하나를 포함한다는 것과 동치라는 뜻입니다.
즉, 형식적으로는
`∀ U : Set X, U ∈ F ↔ ∃ i, s i ⊆ U`를 만족해야 합니다.
인덱스 타입 `ι`의 일부 값들만 고르는 술어(predicate)를 함께 두면 더 유연합니다.
`𝓝 x₀`의 경우에는 `ι = ℝ`로 두고,
`i`를 `ε`라고 쓰며,
양의 실수들만 고르는 술어를 사용하면 됩니다.
그래서
집합들 `Ioo  (x₀ - ε) (x₀ + ε)`이
`ℝ`에서의 근방 필터의 기저를 이룬다는 사실은 다음과 같이 서술됩니다.

```
example (x₀ : ℝ) : HasBasis (𝓝 x₀) (fun ε : ℝ ↦ 0 < ε) fun ε ↦ Ioo (x₀ - ε) (x₀ + ε) :=
 nhds_basis_Ioo_pos x₀

```

필터 `atTop`에도 좋은 기저가 있습니다.
보조정리 `Filter.HasBasis.tendsto_iff`를 사용하면,
`F`와 `G`의 기저가 주어졌을 때
`Tendsto f F G`를 그 기저로 다시 표현할 수 있습니다.
이것을 합치면 [3.6절](C03_Logic.html#sequences-and-convergence)에서 쓴 수렴 정의를 사실상 다시 얻습니다.

```
example (u : ℕ → ℝ) (x₀ : ℝ) :
 Tendsto u atTop (𝓝 x₀) ↔ ∀ ε > 0, ∃ N, ∀ n ≥ N, u n ∈ Ioo (x₀ - ε) (x₀ + ε) := by
 have : atTop.HasBasis (fun _ : ℕ ↦ True) Ici := atTop_basis
 rw [this.tendsto_iff (nhds_basis_Ioo_pos x₀)]
 simp

```

이제 필터가 “충분히 큰 수”나 “어떤 점에 충분히 가까운 점”에서 성립하는 성질을
어떻게 편리하게 다루게 해 주는지 보겠습니다.
[3.6절](C03_Logic.html#sequences-and-convergence)에서는 자주 다음과 같은 상황을 만났습니다.
어떤 성질 `P n`이 충분히 큰 `n`에 대해 성립하고,
다른 성질 `Q n`도 충분히 큰 `n`에 대해 성립한다고 합시다.
`cases`를 두 번 쓰면
`∀ n ≥ N_P, P n`과 `∀ n ≥ N_Q, Q n`을 만족하는 `N_P`, `N_Q`를 얻습니다.
그리고 `set N := max N_P N_Q`를 두면,
마침내 `∀ n ≥ N, P n ∧ Q n`을 증명할 수 있습니다.
이 과정을 반복하는 것은 금방 지루해집니다.

이를 더 잘 다루려면,
“`P n`과 `Q n`이 충분히 큰 `n`에 대해 성립한다”는 것이
각각 `{n | P n} ∈ atTop`, `{n | Q n} ∈ atTop`와 같다는 점을 보면 됩니다.
`atTop`이 필터이므로,
`atTop`의 두 원소의 교집합도 다시 `atTop`에 속합니다.
따라서 `{n | P n ∧ Q n} ∈ atTop`입니다.
하지만 `{n | P n} ∈ atTop`라고 쓰는 것은 불편합니다.
보다 암시적인 표기 `∀ᶠ n in atTop, P n`를 쓸 수 있습니다.
여기 위첨자 `f`는 “Filter”를 뜻합니다.
이 표기는 “매우 큰 수들의 집합” 안의 모든 `n`에 대해 `P n`이 성립한다고 생각하면 됩니다.
`∀ᶠ` 표기는 `Filter.Eventually`를 뜻하고,
보조정리 `Filter.Eventually.and`는 필터의 교집합 성질을 이용해 방금 설명한 것을 해 줍니다.

```
example (P Q : ℕ → Prop) (hP : ∀ᶠ n in atTop, P n) (hQ : ∀ᶠ n in atTop, Q n) :
 ∀ᶠ n in atTop, P n ∧ Q n :=
 hP.and hQ

```

이 표기는 너무 직관적이고 편리해서,
`P`가 등식(equality)이나 부등식(inequality)일 때의 특수화(specialization)도 있습니다.
예를 들어 `u`, `v`가 실수 수열이라 하고,
충분히 큰 `n`에 대해 `u n`과 `v n`이 같다면,
`u`가 `x₀`로 수렴할 필요충분조건은 `v`가 `x₀`로 수렴하는 것임을 보이겠습니다.
먼저 일반 `Eventually`를 쓰고,
그다음 등식 술어에 특화된 `EventuallyEq`를 써 보겠습니다.
두 명제는 정의상 동등하므로,
같은 증명이 그대로 작동합니다.

```
example (u v : ℕ → ℝ) (h : ∀ᶠ n in atTop, u n = v n) (x₀ : ℝ) :
 Tendsto u atTop (𝓝 x₀) ↔ Tendsto v atTop (𝓝 x₀) :=
 tendsto_congr' h

example (u v : ℕ → ℝ) (h : u =ᶠ[atTop] v) (x₀ : ℝ) :
 Tendsto u atTop (𝓝 x₀) ↔ Tendsto v atTop (𝓝 x₀) :=
 tendsto_congr' h

```

`Eventually`를 사용해 필터 정의를 다시 바라보는 것도 유익합니다.
`F : Filter X`와 `X` 위의 술어 `P`, `Q`에 대해,

* `univ ∈ F`는 `(∀ x, P x) → ∀ᶠ x in F, P x`를 보장하고,

* `U ∈ F → U ⊆ V → V ∈ F`는 `(∀ᶠ x in F, P x) → (∀ x, P x → Q x) → ∀ᶠ x in F, Q x`를 보장하며,

* `U ∈ F → V ∈ F → U ∩ V ∈ F`는 `(∀ᶠ x in F, P x) → (∀ᶠ x in F, Q x) → ∀ᶠ x in F, P x ∧ Q x`를 보장합니다.

```
#check Eventually.of_forall
#check Eventually.mono
#check Eventually.and

```

이 가운데 두 번째 항목, 즉 `Eventually.mono`는
특히 `Eventually.and`와 결합했을 때 필터를 다루는 아주 좋은 방식을 제공합니다.
`filter_upwards` 전술이 바로 이를 자동으로 처리해 줍니다.
다음을 비교해 보세요.

```
example (P Q R : ℕ → Prop) (hP : ∀ᶠ n in atTop, P n) (hQ : ∀ᶠ n in atTop, Q n)
 (hR : ∀ᶠ n in atTop, P n ∧ Q n → R n) : ∀ᶠ n in atTop, R n := by
 apply (hP.and (hQ.and hR)).mono
 rintro n ⟨h, h', h''⟩
 exact h'' ⟨h, h'⟩

example (P Q R : ℕ → Prop) (hP : ∀ᶠ n in atTop, P n) (hQ : ∀ᶠ n in atTop, Q n)
 (hR : ∀ᶠ n in atTop, P n ∧ Q n → R n) : ∀ᶠ n in atTop, R n := by
 filter_upwards [hP, hQ, hR] with n h h' h''
 exact h'' ⟨h, h'⟩

```

측도론을 아는 독자라면,
여집합이 측도 0인 집합들의 필터 `μ.ae`
(즉 “거의 모든 점들로 이루어진 집합”)은
`Tendsto`의 원천(source)이나 목표(target)로서는 그리 쓸모가 없다는 것을 눈치챌 것입니다.
하지만 `Eventually`와 함께 쓰면 어떤 성질이 거의 모든 점에서 성립한다고 말하기에 아주 편리합니다.

`∀ᶠ x in F, P x`의 쌍대적인 표기 `∃ᶠ x in F, P x`도 가끔 유용합니다.
이는 `{x | ¬P x} ∉ F`를 뜻합니다.
예를 들어 `∃ᶠ n in atTop, P n`은
`P n`이 성립하는 arbitrarily large한 `n`이 있다는 말입니다.
`∃ᶠ` 표기는 `Filter.Frequently`를 뜻합니다.

조금 더 세련된 예제로,
수열 `u`, 집합 `M`, 값 `x`에 대한 다음 명제를 생각해 봅시다.

> 
> `u`가 `x`로 수렴하고,
> 충분히 큰 `n`에 대해 `u n`이 `M`에 속하면,
> `x`는 `M`의 폐포(closure)에 속한다.
> 
> 

이를 형식화하면 다음과 같습니다.

> 
> `Tendsto u atTop (𝓝 x) → (∀ᶠ n in atTop, u n ∈ M) → x ∈ closure M`.
> 
> 

이는 위상 라이브러리의 정리 `mem_closure_of_tendsto`의 특수한 경우입니다.
인용한 보조정리들을 사용해 이를 증명해 보세요.
`ClusterPt x F`가 `(𝓝 x ⊓ F).NeBot`를 뜻한다는 점과,
정의상 `∀ᶠ n in atTop, u n ∈ M`이 `M ∈ map u atTop`를 뜻한다는 점을 이용하면 됩니다.

```
#check mem_closure_iff_clusterPt
#check le_principal_iff
#check neBot_of_le

example (u : ℕ → ℝ) (M : Set ℝ) (x : ℝ) (hux : Tendsto u atTop (𝓝 x))
 (huM : ∀ᶠ n in atTop, u n ∈ M) : x ∈ closure M :=
 sorry

```

## 11.2. 거리 공간(Metric spaces)

앞 절의 예제는 실수 수열(sequence of real numbers)에 초점을 맞추었습니다.
이 절에서는 일반성을 조금 높여
거리 공간(metric space)에 초점을 맞추겠습니다.
거리 공간은 거리 함수(distance function)
`dist : X → X → ℝ`가 주어진 타입 `X`입니다.
이는 `X = ℝ`일 때의 함수 `fun x y ↦ |x - y|`를 일반화한 것입니다.

이런 공간을 도입하는 것은 쉽고,
거리 함수가 만족해야 할 성질들도 모두 확인해 볼 수 있습니다.

```
variable {X : Type*} [MetricSpace X] (a b c : X)

#check (dist a b : ℝ)
#check (dist_nonneg : 0 ≤ dist a b)
#check (dist_eq_zero : dist a b = 0 ↔ a = b)
#check (dist_comm a b : dist a b = dist b a)
#check (dist_triangle a b c : dist a c ≤ dist a b + dist b c)

```

거리값이 무한대가 될 수 있거나,
`dist a b = 0`이더라도 `a = b`일 필요가 없거나,
또는 두 현상이 모두 허용되는 변형들도 있습니다.
각각 `EMetricSpace`, `PseudoMetricSpace`, `PseudoEMetricSpace`라고 부릅니다.
(여기서 “e”는 extended를 뜻합니다.)

또한 `ℝ`에서 거리 공간으로 넘어오면서,
선형대수(linear algebra)를 더 요구하는 노름 공간(normed space)이라는 특수한 경우를 건너뛰었다는 점도 기억하세요.
그 부분은 미분적분(calculus) 장에서 설명합니다.

### 11.2.1. 수렴과 연속성(Convergence and continuity)

거리 함수만 있으면,
수렴하는 수열(convergent sequence)과 거리 공간 사이의 연속 함수(continuous function)를 정의할 수 있습니다.
이들은 실제로 다음 절에서 다룰 더 일반적인 맥락에서 정의되지만,
거리로 다시 서술해 주는 보조정리들이 있습니다.

```
example {u : ℕ → X} {a : X} :
 Tendsto u atTop (𝓝 a) ↔ ∀ ε > 0, ∃ N, ∀ n ≥ N, dist (u n) a < ε :=
 Metric.tendsto_atTop

example {X Y : Type*} [MetricSpace X] [MetricSpace Y] {f : X → Y} :
 Continuous f ↔
 ∀ x : X, ∀ ε > 0, ∃ δ > 0, ∀ x', dist x' x < δ → dist (f x') (f x) < ε :=
 Metric.continuous_iff

```

연속성 가정(continuity assumption)이 들어가는 보조정리는 *매우* 많기 때문에,
연속성을 증명하는 일도 매우 자주 등장합니다.
이를 위한 전용 `continuity` 전술이 있습니다.
아래 연습문제에 필요할 연속성 명제를 하나 먼저 증명해 봅시다.
Lean은 두 거리 공간의 곱(product)을 다시 거리 공간으로 보는 방법을 알고 있으므로,
`X × X`에서 `ℝ`로 가는 연속 함수를 생각하는 것이 자연스럽습니다.
특히 거리 함수의 언커리화된(uncurried) 버전이 바로 그런 함수입니다.

```
example {X Y : Type*} [MetricSpace X] [MetricSpace Y] {f : X → Y} (hf : Continuous f) :
 Continuous fun p : X × X ↦ dist (f p.1) (f p.2) := by continuity

```

이 전술은 조금 느리므로,
이를 손으로 하는 방법도 알아 둘 필요가 있습니다.
먼저 `fun p : X × X ↦ f p.1`이 연속이라는 것을 써야 합니다.
이는 가정 `hf`로부터 연속인 `f`와,
연속성이 `continuous_fst`에 담긴 사영 `prod.fst`의 합성이기 때문입니다.
합성에 해당하는 성질은 `Continuous.comp`인데,
이것은 `Continuous` 네임스페이스에 있으므로
`Continuous.comp hf continuous_fst`를 `hf.comp continuous_fst`로 줄일 수 있습니다.
이 편이 오히려 더 읽기 좋기도 합니다.
같은 식으로 두 번째 성분의 연속성도 얻으면,
`fun p : X × X ↦ (f p.1, f p.2)`의 연속성을 만들기 위해
`Continuous.prod_mk`를 사용할 수 있습니다.
그리고 마지막으로 한 번 더 합성하면 원하는 결론을 얻습니다.

```
example {X Y : Type*} [MetricSpace X] [MetricSpace Y] {f : X → Y} (hf : Continuous f) :
 Continuous fun p : X × X ↦ dist (f p.1) (f p.2) :=
 continuous_dist.comp ((hf.comp continuous_fst).prodMk (hf.comp continuous_snd))

```

이 증명에서 `Continuous.prod_mk`와 `continuous_dist`를 `Continuous.comp`로 연결하는 방식은,
점 표기를 많이 쓴다 해도 다소 번거롭게 느껴집니다.
더 심각한 문제는,
이 깔끔한 증명에는 많은 사전 계획(planning)이 필요하다는 점입니다.
Lean이 위의 증명항(proof term)을 받아들이는 이유는,
그것이 목표와 정의상 같은 문장을 증명하는 완전한 항이기 때문입니다.
여기서 핵심적으로 전개되는 정의는 함수 합성의 정의입니다.
실제로 우리 목표 함수 `fun p : X × X ↦ dist (f p.1) (f p.2)`는
합성으로 제시되어 있지 않습니다.
우리가 준 증명항은
`dist ∘ (fun p : X × X ↦ (f p.1, f p.2))`의 연속성을 증명하고 있는데,
이 함수가 우연히 목표 함수와 정의상 동일합니다.
하지만 전술(tactic)로 점진적으로 증명을 만들면서
처음에 `apply continuous_dist.comp`를 시도하면,
Lean의 정교화기(elaborator)는 이를 합성으로 인식하지 못해서
이 보조정리를 적용하지 못합니다.
특히 타입의 곱(product)이 들어가면 이런 인식이 더 잘 되지 않습니다.

이 경우 더 좋은 보조정리는
`Continuous.dist {f g : X → Y} : Continuous f → Continuous g → Continuous (fun x ↦ dist (f x) (g x))`입니다.
이것은 Lean의 정교화기에도 더 친절하고,
완전한 증명항을 직접 쓸 때도 더 짧은 증명을 제공합니다.
다음 두 가지 새 증명을 보세요.

```
example {X Y : Type*} [MetricSpace X] [MetricSpace Y] {f : X → Y} (hf : Continuous f) :
 Continuous fun p : X × X ↦ dist (f p.1) (f p.2) := by
 apply Continuous.dist
 exact hf.comp continuous_fst
 exact hf.comp continuous_snd

example {X Y : Type*} [MetricSpace X] [MetricSpace Y] {f : X → Y} (hf : Continuous f) :
 Continuous fun p : X × X ↦ dist (f p.1) (f p.2) :=
 (hf.comp continuous_fst).dist (hf.comp continuous_snd)

```

합성 때문에 생기는 정교화 문제만 없다면,
`Continuous.prod_map`을 써서
`continuous_dist.comp (hf.prod_map hf)`라는 더 짧은 증명항도 만들 수 있습니다.
이것도 때로는 유용합니다.

정교화에 더 잘 맞는 버전과 더 짧은 버전 사이에서 선택해야 하는 것이 아쉽기 때문에,
마지막으로 `Continuous.fst'`를 사용한 압축도 보여 드리겠습니다.
이를 사용하면 `hf.comp continuous_fst`를 `hf.fst'`로,
`hf.comp continuous_snd`를 `hf.snd'`로 줄일 수 있습니다.
그러면 다음과 같은, 거의 난독화(obfuscation)에 가까운 최종 버전을 얻습니다.

```
example {X Y : Type*} [MetricSpace X] [MetricSpace Y] {f : X → Y} (hf : Continuous f) :
 Continuous fun p : X × X ↦ dist (f p.1) (f p.2) :=
 hf.fst'.dist hf.snd'

```

이제 여러분 차례입니다.
연속성 정리를 하나 증명해 보세요.
`continuity` 전술을 써 본 뒤,
손으로 하려면 `Continuous.add`, `continuous_pow`, `continuous_id`가 필요합니다.

```
example {f : ℝ → X} (hf : Continuous f) : Continuous fun x : ℝ ↦ f (x ^ 2 + x) :=
 sorry

```

지금까지는 연속성을 전역적(global) 개념으로 보았지만,
한 점에서의 연속성(continuity at a point)도 정의할 수 있습니다.

```
example {X Y : Type*} [MetricSpace X] [MetricSpace Y] (f : X → Y) (a : X) :
 ContinuousAt f a ↔ ∀ ε > 0, ∃ δ > 0, ∀ {x}, dist x a < δ → dist (f x) (f a) < ε :=
 Metric.continuousAt_iff

```

### 11.2.2. 공, 열린 집합, 닫힌 집합(Balls, open sets and closed sets)

거리 함수가 있으면,
가장 중요한 기하학적 정의는 열린공(open ball)과 닫힌공(closed ball)입니다.

```
variable (r : ℝ)

example : Metric.ball a r = { b | dist b a < r } :=
 rfl

example : Metric.closedBall a r = { b | dist b a ≤ r } :=
 rfl

```

여기서 `r`에는 부호(sign) 제한이 전혀 없다는 점에 주의하세요.
물론 어떤 명제들은 반지름(radius)에 대한 가정을 요구합니다.

```
example (hr : 0 < r) : a ∈ Metric.ball a r :=
 Metric.mem_ball_self hr

example (hr : 0 ≤ r) : a ∈ Metric.closedBall a r :=
 Metric.mem_closedBall_self hr

```

공(ball)이 있으면 열린 집합(open set)을 정의할 수 있습니다.
이 역시 다음 절에서 다룰 더 일반적 맥락에서 정의되지만,
공으로 다시 서술하는 보조정리가 있습니다.

```
example (s : Set X) : IsOpen s ↔ ∀ x ∈ s, ∃ ε > 0, Metric.ball x ε ⊆ s :=
 Metric.isOpen_iff

```

그러면 닫힌 집합(closed set)은 여집합(complement)이 열린 집합인 집합으로 정의됩니다.
닫힌 집합의 중요한 성질은 극한(limit)에 대해 닫혀 있다는 것입니다.
집합의 폐포(closure)는 그 집합을 포함하는 가장 작은 닫힌 집합입니다.

```
example {s : Set X} : IsClosed s ↔ IsOpen (sᶜ) :=
 isOpen_compl_iff.symm

example {s : Set X} (hs : IsClosed s) {u : ℕ → X} (hu : Tendsto u atTop (𝓝 a))
 (hus : ∀ n, u n ∈ s) : a ∈ s :=
 hs.mem_of_tendsto hu (Eventually.of_forall hus)

example {s : Set X} : a ∈ closure s ↔ ∀ ε > 0, ∃ b ∈ s, a ∈ Metric.ball b ε :=
 Metric.mem_closure_iff

```

다음 연습문제는 `mem_closure_iff_seq_limit`를 사용하지 않고 풀어 보세요.

```
example {u : ℕ → X} (hu : Tendsto u atTop (𝓝 a)) {s : Set X} (hs : ∀ n, u n ∈ s) :
 a ∈ closure s := by
 sorry

```

필터 절에서 보았듯이,
근방 필터(neighborhood filter)는 Mathlib에서 아주 중요한 역할을 합니다.
거리 공간 맥락에서는 공(ball)이 그 필터의 기저(basis)를 제공한다는 것이 핵심입니다.
여기서 중요한 보조정리는
양의 반지름을 갖는 열린공과 닫힌공에 대해 각각
`Metric.nhds_basis_ball`, `Metric.nhds_basis_closedBall`입니다.
중심점(center point)은 암시적 인자이므로,
다음과 같이 `Filter.HasBasis.mem_iff`를 호출할 수 있습니다.

```
example {x : X} {s : Set X} : s ∈ 𝓝 x ↔ ∃ ε > 0, Metric.ball x ε ⊆ s :=
 Metric.nhds_basis_ball.mem_iff

example {x : X} {s : Set X} : s ∈ 𝓝 x ↔ ∃ ε > 0, Metric.closedBall x ε ⊆ s :=
 Metric.nhds_basis_closedBall.mem_iff

```

### 11.2.3. 콤팩트성(Compactness)

콤팩트성(compactness)은 중요한 위상적 개념입니다.
이는 거리 공간의 부분집합 가운데,
실수에서 선분(segment)이 다른 구간(interval)에 비해 갖는 좋은 성질을 공유하는 것들을 가려냅니다.

* 콤팩트 집합(compact set) 안의 값을 갖는 모든 수열은
  그 집합 안에서 수렴하는 부분수열(subsequence)을 갖습니다.

* 실수값 연속 함수(continuous function)는
  공집합이 아닌 콤팩트 집합 위에서 유계(bounded)이고,
  최대값과 최소값을 실제로 어딘가에서 가집니다.
  (이를 극값 정리(extreme value theorem)라고 합니다.)

* 콤팩트 집합은 닫힌 집합입니다.

먼저 실수에서 단위구간(unit interval)이 정말 콤팩트인지 확인한 뒤,
일반 거리 공간의 콤팩트 집합에 대해 위 성질들을 확인해 보겠습니다.
두 번째 명제에서는 집합 위에서의 연속성만 필요하므로,
전역 연속성 `Continuous` 대신 `ContinuousOn`을 사용합니다.
또 최소값과 최대값에 대해서는 따로 진술하겠습니다.
물론 이 결과들은 더 일반적인 정리들에서 따라오며,
그중 일부는 뒤 절에서 다시 보게 될 것입니다.

```
example : IsCompact (Set.Icc 0 1 : Set ℝ) :=
 isCompact_Icc

example {s : Set X} (hs : IsCompact s) {u : ℕ → X} (hu : ∀ n, u n ∈ s) :
 ∃ a ∈ s, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 a) :=
 hs.tendsto_subseq hu

example {s : Set X} (hs : IsCompact s) (hs' : s.Nonempty) {f : X → ℝ}
 (hfs : ContinuousOn f s) :
 ∃ x ∈ s, ∀ y ∈ s, f x ≤ f y :=
 hs.exists_isMinOn hs' hfs

example {s : Set X} (hs : IsCompact s) (hs' : s.Nonempty) {f : X → ℝ}
 (hfs : ContinuousOn f s) :
 ∃ x ∈ s, ∀ y ∈ s, f y ≤ f x :=
 hs.exists_isMaxOn hs' hfs

example {s : Set X} (hs : IsCompact s) : IsClosed s :=
 hs.isClosed

```

거리 공간이 전역적으로 콤팩트하다고 말하는 것도 가능합니다.
이를 위해 `Prop` 값을 갖는 추가 타입 클래스(type class) `CompactSpace`를 사용합니다.

```
example {X : Type*} [MetricSpace X] [CompactSpace X] : IsCompact (univ : Set X) :=
 isCompact_univ

```

콤팩트 거리 공간(compact metric space)에서는 모든 닫힌 집합이 콤팩트하며,
이것이 `IsClosed.isCompact`입니다.

### 11.2.4. 균등 연속 함수(Uniformly continuous functions)

이제 거리 공간에서의 균등성(uniformity) 개념,
즉 균등 연속 함수(uniformly continuous function), 코시 수열(Cauchy sequence), 완비성(completeness)으로 넘어가겠습니다.
이들도 실제로는 더 일반적인 맥락에서 정의되지만,
`Metric` 네임스페이스 안에는 그 초등적 정의에 접근하는 보조정리들이 있습니다.
먼저 균등 연속성부터 봅시다.

```
example {X : Type*} [MetricSpace X] {Y : Type*} [MetricSpace Y] {f : X → Y} :
 UniformContinuous f ↔
 ∀ ε > 0, ∃ δ > 0, ∀ {a b : X}, dist a b < δ → dist (f a) (f b) < ε :=
 Metric.uniformContinuous_iff

```

이제 이 모든 정의를 다루는 연습으로,
콤팩트 거리 공간에서 거리 공간으로 가는 연속 함수는 균등 연속이라는 것을 증명해 보겠습니다.
(뒤에서 더 일반적인 버전도 보게 됩니다.)

먼저 비형식적인 증명 스케치를 적어 보겠습니다.
`f : X → Y`가 콤팩트 거리 공간에서 거리 공간으로 가는 연속 함수라고 합시다.
`ε > 0`을 하나 고정하고,
그에 맞는 `δ`를 찾기 시작합니다.

`φ : X × X → ℝ := fun p ↦ dist (f p.1) (f p.2)`와
`K := { p : X × X | ε ≤ φ p }`를 둡니다.
`f`와 거리 함수가 연속이므로 `φ`는 연속입니다.
그리고 `K`는 분명 닫힌 집합(closed set)이므로
(`isClosed_le`를 사용하면 됩니다),
`X`가 콤팩트하다는 사실로부터 `K`도 콤팩트입니다.

이제 `eq_empty_or_nonempty`를 사용해 두 경우를 나눕니다.
만약 `K`가 비어 있다면 당연히 끝입니다.
(예를 들어 `δ = 1`이라 두면 됩니다.)
따라서 `K`가 비어 있지 않다고 가정하고,
극값 정리(extreme value theorem)를 사용해 거리 함수가 `K`에서 최소를 취하는 점 `(x₀, x₁)`를 택합니다.
그 다음 `δ = dist x₀ x₁`로 두고,
이 값이 잘 작동함을 확인하면 됩니다.

```
example {X : Type*} [MetricSpace X] [CompactSpace X]
 {Y : Type*} [MetricSpace Y] {f : X → Y}
 (hf : Continuous f) : UniformContinuous f := by
 sorry

```

### 11.2.5. 완비성(Completeness)

거리 공간에서 코시 수열(Cauchy sequence)이란,
그 항(term)들이 서로 점점 가까워지는 수열입니다.
이 아이디어를 표현하는 방법은 여러 가지 동치인 형태가 있습니다.
특히 수렴하는 수열은 코시 수열입니다.
반대로 모든 코시 수열이 수렴하는 것은 *완비(complete)* 공간에서만 참입니다.

```
example (u : ℕ → X) :
 CauchySeq u ↔ ∀ ε > 0, ∃ N : ℕ, ∀ m ≥ N, ∀ n ≥ N, dist (u m) (u n) < ε :=
 Metric.cauchySeq_iff

example (u : ℕ → X) :
 CauchySeq u ↔ ∀ ε > 0, ∃ N : ℕ, ∀ n ≥ N, dist (u n) (u N) < ε :=
 Metric.cauchySeq_iff'

example [CompleteSpace X] (u : ℕ → X) (hu : CauchySeq u) :
 ∃ x, Tendsto u atTop (𝓝 x) :=
 cauchySeq_tendsto_of_complete hu

```

이제 한 가지 편리한 판정 기준을 증명하며 이 정의를 연습해 보겠습니다.
이는 Mathlib에 있는 기준의 특수한 경우입니다.
또한 기하학적 맥락에서 큰 합(big sum)을 다루는 연습도 됩니다.
필터 절에서의 설명 외에,
`tendsto_pow_atTop_nhds_zero_of_lt_one`, `Tendsto.mul`, `dist_le_range_sum_dist`가 아마 필요할 것입니다.

```
theorem cauchySeq_of_le_geometric_two' {u : ℕ → X}
 (hu : ∀ n : ℕ, dist (u n) (u (n + 1)) ≤ (1 / 2) ^ n) : CauchySeq u := by
 rw [Metric.cauchySeq_iff']
 intro ε ε_pos
 obtain ⟨N, hN⟩ : ∃ N : ℕ, 1 / 2 ^ N * 2 < ε := by sorry
 use N
 intro n hn
 obtain ⟨k, rfl : n = N + k⟩ := le_iff_exists_add.mp hn
 calc
 dist (u (N + k)) (u N) = dist (u (N + 0)) (u (N + k)) := sorry
 _ ≤ ∑ i ∈ range k, dist (u (N + i)) (u (N + (i + 1))) := sorry
 _ ≤ ∑ i ∈ range k, (1 / 2 : ℝ) ^ (N + i) := sorry
 _ = 1 / 2 ^ N * ∑ i ∈ range k, (1 / 2 : ℝ) ^ i := sorry
 _ ≤ 1 / 2 ^ N * 2 := sorry
 _ < ε := sorry

```

이제 이 절의 마지막 보스(final boss),
완비 거리 공간에 대한 베르(Baire) 정리를 볼 준비가 되었습니다.
아래 증명 스켈레톤은 여러 흥미로운 기법을 보여 줍니다.
`choose` 전술의 느낌표 버전(`choose!`)을 사용하고,
(느낌표를 지워 보며 차이를 실험해 보세요)
증명 도중에 `Nat.rec_on`을 이용해 귀납적으로 무언가를 정의하는 방법도 보여 줍니다.

```
open Metric

example [CompleteSpace X] (f : ℕ → Set X) (ho : ∀ n, IsOpen (f n)) (hd : ∀ n, Dense (f n)) :
 Dense (⋂ n, f n) := by
 let B : ℕ → ℝ := fun n ↦ (1 / 2) ^ n
 have Bpos : ∀ n, 0 < B n
 sorry
 /- 조밀성(density) 가정을,
 임의의 `n`, `x`, `δ`, `δpos`에 대해 중심 `center`와 양의 반지름 `radius`를 대응시키는
 두 함수로 바꾸자.
 이렇게 하면 `closedBall center radius`가 `f n`과 `closedBall x δ` 둘 다에 포함되도록 할 수 있다.
 나중에 코시 수열(Cauchy sequence)을 얻기 위해 `radius ≤ (1/2)^(n+1)`도 함께 요구할 수 있다. -/
 have :
 ∀ (n : ℕ) (x : X),
 ∀ δ > 0, ∃ y : X, ∃ r > 0, r ≤ B (n + 1) ∧ closedBall y r ⊆ closedBall x δ ∩ f n :=
 by sorry
 choose! center radius Hpos HB Hball using this
 intro x
 rw [mem_closure_iff_nhds_basis nhds_basis_closedBall]
 intro ε εpos
 /- `ε`는 양수이므로, `x`를 중심으로 하고 반지름이 `ε`인 공(ball) 안에 있으면서
 모든 `f n`에 속하는 점을 찾아야 한다.
 이를 위해 귀납적으로 수열 `F n = (c n, r n)`을 구성한다.
 이때 닫힌공 `closedBall (c n) (r n)`은 이전 공 안에 들어가고 `f n`에도 포함되며,
 `r n`은 `c n`이 코시 수열(Cauchy sequence)이 되도록 충분히 작다.
 그러면 `c n`은 모든 `f n`에 속하는 어떤 극한(limit)으로 수렴한다. -/
 let F : ℕ → X × ℝ := fun n ↦
 Nat.recOn n (Prod.mk x (min ε (B 0)))
 fun n p ↦ Prod.mk (center n p.1 p.2) (radius n p.1 p.2)
 let c : ℕ → X := fun n ↦ (F n).1
 let r : ℕ → ℝ := fun n ↦ (F n).2
 have rpos : ∀ n, 0 < r n := by sorry
 have rB : ∀ n, r n ≤ B n := by sorry
 have incl : ∀ n, closedBall (c (n + 1)) (r (n + 1)) ⊆ closedBall (c n) (r n) ∩ f n := by
 sorry
 have cdist : ∀ n, dist (c n) (c (n + 1)) ≤ B n := by sorry
 have : CauchySeq c := cauchySeq_of_le_geometric_two' cdist
 -- 수열 `c n`은 완비 공간(complete space)에서 코시(Cauchy)이므로 어떤 극한 `y`로 수렴한다.
 rcases cauchySeq_tendsto_of_complete this with ⟨y, ylim⟩
 -- 이 점 `y`가 원하는 점이다. 이제 이것이 모든
 -- `f n`과 `ball x ε`에 속함을 확인하자.
 use y
 have I : ∀ n, ∀ m ≥ n, closedBall (c m) (r m) ⊆ closedBall (c n) (r n) := by sorry
 have yball : ∀ n, y ∈ closedBall (c n) (r n) := by sorry
 sorry

```

## 11.3. 위상 공간(Topological spaces)

### 11.3.1. 기본 개념(Fundamentals)

이제 더 일반적인 위상 공간(topological space)으로 올라가겠습니다.
먼저 위상 공간을 정의하는 두 가지 주된 관점을 살펴보고,
그다음 왜 위상 공간의 범주(category of topological spaces)가
거리 공간의 범주보다 훨씬 잘 behaved되는지 설명하겠습니다.
여기서는 Mathlib의 범주론(category theory) 라이브러리를 직접 쓰지는 않지만,
조금은 범주론적인 관점으로 바라보게 될 것입니다.

거리 공간에서 위상 공간으로 넘어가는 것을 이해하는 첫 번째 방법은,
열린 집합(open set)의 개념만 기억한다고 생각하는 것입니다.
(동등하게 말하면 닫힌 집합(closed set)의 개념만 기억해도 됩니다.)
이 관점에서 위상 공간은
열린 집합이라 부르는 집합들의 모임(collection of sets)이 주어진 타입입니다.
이 모임은 아래의 몇 가지 공리를 만족해야 합니다.
(이 공리계는 약간 중복적이지만 여기서는 신경 쓰지 않겠습니다.)

```
section
variable {X : Type*} [TopologicalSpace X]

example : IsOpen (univ : Set X) :=
 isOpen_univ

example : IsOpen (∅ : Set X) :=
 isOpen_empty

example {ι : Type*} {s : ι → Set X} (hs : ∀ i, IsOpen (s i)) : IsOpen (⋃ i, s i) :=
 isOpen_iUnion hs

example {ι : Type*} [Fintype ι] {s : ι → Set X} (hs : ∀ i, IsOpen (s i)) :
 IsOpen (⋂ i, s i) :=
 isOpen_iInter_of_finite hs

```

그러면 닫힌 집합은 여집합이 열린 집합인 집합으로 정의됩니다.
위상 공간 사이의 함수가 (전역적으로) 연속(global continuous)이라는 것은,
모든 열린 집합의 원상(preimage)이 열린 집합이라는 뜻입니다.

```
variable {Y : Type*} [TopologicalSpace Y]

example {f : X → Y} : Continuous f ↔ ∀ s, IsOpen s → IsOpen (f ⁻¹' s) :=
 continuous_def

```

이 정의만 봐도,
위상 공간은 거리 공간에 비해 연속 함수(continuous function)를 말하는 데 필요한 정보만 남긴다는 것을 알 수 있습니다.
어떤 타입 위의 두 위상 구조(topological structure)가 같다는 것은
정확히 같은 연속 함수를 가진다는 것과 동치입니다.
실제로는 항등함수(identity function)가 양방향으로 연속일 필요충분조건이
두 구조가 같은 열린 집합을 갖는 것이라는 말입니다.

하지만 한 점에서의 연속성(continuity at a point)으로 가는 순간,
열린 집합만으로 보는 접근의 한계가 드러납니다.
Mathlib에서는 위상 공간을 자주
각 점 `x`에 근방 필터 `𝓝 x`가 붙은 타입으로 생각합니다.
(해당 함수 `X → Filter X`는 뒤에서 설명할 몇 가지 조건을 만족합니다.)
필터 절에서 보았듯이,
이 객체들은 서로 관련된 두 역할을 합니다.
첫째, `𝓝 x`는 `x`에 가까운 점들의 일반화된 집합으로 보입니다.
둘째, 임의의 술어 `P : X → Prop`에 대해
“`x`에 충분히 가까운 점에서 `P`가 성립한다”는 말을 하게 해 줍니다.
이제 `f : X → Y`가 `x`에서 연속이라고 말해 봅시다.
순전히 필터 관점에서는,
`x`에 가까운 점들의 일반화된 집합을 `f`로 보낸 직접상(direct image)이
`f x`에 가까운 점들의 일반화된 집합 안에 들어간다고 말하면 됩니다.
이는 `map f (𝓝 x) ≤ 𝓝 (f x)` 또는 `Tendsto f (𝓝 x) (𝓝 (f x))`로 씁니다.

```
example {f : X → Y} {x : X} : ContinuousAt f x ↔ map f (𝓝 x) ≤ 𝓝 (f x) :=
 Iff.rfl

```

또 다른 표현으로,
두 근방을 ordinary set처럼 보고,
근방 필터를 generalized set처럼 보아
“`f x`의 임의의 근방 `U`에 대해,
`x`에 충분히 가까운 모든 점이 `U`로 보내진다”고 말할 수도 있습니다.
이 관점도 이전 관점과 정의상 동등하기 때문에,
증명은 다시 `Iff.rfl`입니다.

```
example {f : X → Y} {x : X} : ContinuousAt f x ↔ ∀ U ∈ 𝓝 (f x), ∀ᶠ x in 𝓝 x, f x ∈ U :=
 Iff.rfl

```

이제 두 관점 사이를 어떻게 오가는지 설명하겠습니다.
열린 집합 관점에서 보면,
`𝓝 x`의 원소는 `x`를 포함하는 열린 집합 하나를 포함하는 집합으로 정의할 수 있습니다.

```
example {x : X} {s : Set X} : s ∈ 𝓝 x ↔ ∃ t, t ⊆ s ∧ IsOpen t ∧ x ∈ t :=
 mem_nhds_iff

```

반대로 가려면,
함수 `𝓝 : X → Filter X`가 위상의 근방 함수(neighborhood function)가 되기 위해
어떤 조건을 만족해야 하는지 논의해야 합니다.

첫 번째 제약은,
일반화된 집합으로 본 `𝓝 x`가
점집합 `{x}`를 일반화한 `pure x`를 포함해야 한다는 것입니다.
(왜 이런 이름을 쓰는지 설명하려면 너무 멀리 돌아가야 하므로,
여기서는 그냥 받아들이겠습니다.)
다른 말로 하면,
어떤 술어가 `x`에 충분히 가까운 점에서 성립하면,
그 술어는 `x` 자체에서도 성립해야 합니다.

```
example (x : X) : pure x ≤ 𝓝 x :=
 pure_le_nhds x

example (x : X) (P : X → Prop) (h : ∀ᶠ y in 𝓝 x, P y) : P x :=
 h.self_of_nhds

```

그다음의 더 미묘한 요구는,
임의의 술어 `P : X → Prop`와 점 `x`에 대해,
`P y`가 `x`에 가까운 `y`에서 성립한다면,
`x`에 가까운 `y`에 대해 그리고 `y`에 가까운 `z`에 대해 `P z`가 성립해야 한다는 것입니다.
보다 정확히는 다음과 같습니다.

```
example {P : X → Prop} {x : X} (h : ∀ᶠ y in 𝓝 x, P y) : ∀ᶠ y in 𝓝 x, ∀ᶠ z in 𝓝 y, P z :=
 eventually_eventually_nhds.mpr h

```

이 두 결과는
어떤 함수 `X → Filter X`가 위상 구조의 근방 함수가 되기 위한 특성(characterization)을 줍니다.
물론 `TopologicalSpace.mkOfNhds : (X → Filter X) → TopologicalSpace X`라는 함수도 여전히 있습니다.
하지만 이 함수는 입력으로 준 근방 함수가 위의 두 제약을 만족할 때에만
그 입력을 그대로 근방 함수로 돌려줍니다.
좀 더 정확히는,
`TopologicalSpace.nhds_mkOfNhds`라는 보조정리가 이 사실을 다른 방식으로 말해 주며,
다음 연습문제는 그 다른 진술을 방금의 형태에서 도출하도록 요구합니다.

```
example {α : Type*} (n : α → Filter α) (H₀ : ∀ a, pure a ≤ n a)
 (H : ∀ a : α, ∀ p : α → Prop, (∀ᶠ x in n a, p x) → ∀ᶠ y in n a, ∀ᶠ x in n y, p x) :
 ∀ a, ∀ s ∈ n a, ∃ t ∈ n a, t ⊆ s ∧ ∀ a' ∈ t, s ∈ n a' := by
 sorry
end

```

`TopologicalSpace.mkOfNhds`는 그리 자주 쓰이지는 않지만,
위상 구조에서 근방 필터(neighborhood filter)가 정확히 어떤 의미로 “전부”인지 아는 것은 유익합니다.

Mathlib에서 위상 공간을 효율적으로 사용하기 위해 다음으로 알아야 할 점은,
우리가 `TopologicalSpace : Type u → Type u`의 형식적 성질(formal property)을 매우 많이 활용한다는 것입니다.
순수하게 수학적인 관점에서 보면,
이 형식적 성질들은 왜 위상 공간이 거리 공간의 문제점을 해결하는지 아주 깔끔하게 보여 줍니다.
즉, 거리 공간은 함자성(functoriality)이 거의 없고,
일반적으로 범주론적 성질(categorical property)도 매우 나쁩니다.
이는 이미 말한 대로,
거리 공간이 위상적으로는 중요하지 않은 기하학적 정보를 많이 담고 있다는 사실에 더해지는 문제입니다.

먼저 함자성(functoriality)부터 보겠습니다.
거리 공간 구조는 부분집합(subset)에 유도(induce)하거나,
동치로 말해 단사 함수(injective map)를 따라 당겨올(pull back) 수는 있습니다.
하지만 그게 거의 전부입니다.
일반 함수로는 당겨올 수도 없고,
전사 함수(surjective map)로도 밀어낼(push forward) 수 없습니다.

특히 거리 공간의 몫(quotient)이나 비가산(un-countable) 곱(product)에 넣을 만한 sensible한 거리는 없습니다.
예를 들어 타입 `ℝ → ℝ`를,
`ℝ`로 인덱싱된 `ℝ`들의 곱으로 생각해 봅시다.
함수들의 점별 수렴(pointwise convergence)이 존중할 만한 수렴 개념이라고 말하고 싶습니다.
하지만 이를 주는 거리는 `ℝ → ℝ` 위에 존재하지 않습니다.
마찬가지로,
`f : X → (ℝ → ℝ)`가 연속이라는 것이
모든 `t : ℝ`에 대해 `fun x ↦ f x t`가 연속이라는 것과 동치가 되게 하는 거리도 없습니다.

이제 이런 문제를 해결하는 데 쓰이는 데이터를 살펴봅시다.
먼저 임의의 함수 `f : X → Y`를 따라
한쪽에서 다른 쪽으로 위상(topology)을 밀어내거나 당겨올 수 있습니다.
이 두 연산은 갈루아 연결(Galois connection)을 이룹니다.

```
variable {X Y : Type*}

example (f : X → Y) : TopologicalSpace X → TopologicalSpace Y :=
 TopologicalSpace.coinduced f

example (f : X → Y) : TopologicalSpace Y → TopologicalSpace X :=
 TopologicalSpace.induced f

example (f : X → Y) (T_X : TopologicalSpace X) (T_Y : TopologicalSpace Y) :
 TopologicalSpace.coinduced f T_X ≤ T_Y ↔ T_X ≤ TopologicalSpace.induced f T_Y :=
 coinduced_le_iff_le_induced

```

이 연산들은 함수 합성(composition of functions)과도 양립합니다.
평소처럼 밀어내기는 공변적(covariant)이고,
당겨오기는 반공변적(contravariant)입니다.
`coinduced_compose`, `induced_compose`를 보세요.
종이 위에서는 각각 `TopologicalSpace.coinduced f T`와
`TopologicalSpace.induced f T`를
\(f_*T\), \(f^*T\)로 쓰겠습니다.

다음으로 중요한 조각은,
임의의 타입 `X`에 대해 `TopologicalSpace X`가 완비 격자(complete lattice)를 이룬다는 사실입니다.
위상을 주로 열린 집합(open set)의 정보로 생각한다면,
`TopologicalSpace X`의 순서는 `Set (Set X)`에서 오는 것으로 기대할 수 있습니다.
즉, `u`가 `t'`에 대해 열려 있으면 `t`에 대해서도 열린 것일 때 `t ≤ t'`를 기대하게 됩니다.
하지만 우리는 Mathlib이 열린 집합보다 근방(neighborhood)에 더 초점을 맞춘다는 것을 이미 보았습니다.
따라서 각 `x : X`에 대해
`fun T : TopologicalSpace X ↦ @nhds X T x`가 순서를 보존하길 원합니다.
그리고 `Filter X` 위의 순서는
`principal : Set X → Filter X`가 순서를 보존하도록 설계되어 있습니다.
즉, 필터를 일반화된 집합으로 볼 수 있게 하기 위해서입니다.
따라서 Mathlib이 실제로 사용하는 `TopologicalSpace X`의 순서는
`Set (Set X)`에서 오는 순서와 반대입니다.

```
example {T T' : TopologicalSpace X} : T ≤ T' ↔ ∀ s, T'.IsOpen s → T.IsOpen s :=
 Iff.rfl

```

이제 밀어내기(push-forward)와 순서 관계를 결합하여 연속성(continuity)을 되찾을 수 있습니다.

```
example (T_X : TopologicalSpace X) (T_Y : TopologicalSpace Y) (f : X → Y) :
 Continuous f ↔ TopologicalSpace.coinduced f T_X ≤ T_Y :=
 continuous_iff_coinduced_le

```

이 정의와 밀어내기와 합성의 양립성을 사용하면,
임의의 위상 공간 `Z`에 대해,
함수 `g : Y → Z`가 `f_*T_X`에 대해 연속일 필요충분조건이
`g ∘ f`가 연속이라는 것임을 자동으로 얻습니다.

\[\begin{split}g \text{ continuous } &⇔ g_*(f_*T_X) ≤ T_Z \\
&⇔ (g ∘ f)_* T_X ≤ T_Z \\
&⇔ g ∘ f \text{ continuous}\end{split}\]

```
example {Z : Type*} (f : X → Y) (T_X : TopologicalSpace X) (T_Z : TopologicalSpace Z)
 (g : Y → Z) :
 @Continuous Y Z (TopologicalSpace.coinduced f T_X) T_Z g ↔
 @Continuous X Z T_X T_Z (g ∘ f) := by
 rw [continuous_iff_coinduced_le, coinduced_compose, continuous_iff_coinduced_le]

```

따라서 이미 몫 위상(quotient topology)을 얻습니다.
사영(projection) 함수를 `f`로 쓰면 됩니다.
이 과정에서는 `TopologicalSpace X`가 완비 격자라는 사실은 쓰지 않았습니다.
이제 그 구조를 사용해,
왜 곱 위상(product topology)이 추상적 일반론(abstract nonsense)만으로 존재하는지 보겠습니다.
앞에서는 `ℝ → ℝ`의 경우를 생각했지만,
이제 일반적인 `Π i, X i`를 생각합시다.
여기서 `ι : Type*`, `X : ι → Type*`입니다.
우리는 임의의 위상 공간 `Z`와 함수 `f : Z → Π i, X i`에 대해,
`f`가 연속일 필요충분조건이
모든 `i`에 대해 `(fun x ↦ x i) ∘ f`가 연속이 되도록 하는 위상을 원합니다.
이를 종이 위에서 탐색해 봅시다.
사영 `fun (x : Π i, X i) ↦ x i`를 `p_i`라고 쓰면,

\[\begin{split}(∀ i, p_i ∘ f \text{ continuous}) &⇔ ∀ i, (p_i ∘ f)_* T_Z ≤ T_{X_i} \\
&⇔ ∀ i, (p_i)_* f_* T_Z ≤ T_{X_i}\\
&⇔ ∀ i, f_* T_Z ≤ (p_i)^*T_{X_i}\\
&⇔ f_* T_Z ≤ \inf \left[(p_i)^*T_{X_i}\right]\end{split}\]
즉, 우리가 원하는 위상이 무엇인지 보입니다.

```
example (ι : Type*) (X : ι → Type*) (T_X : ∀ i, TopologicalSpace (X i)) :
 (Pi.topologicalSpace : TopologicalSpace (∀ i, X i)) =
 ⨅ i, TopologicalSpace.induced (fun x ↦ x i) (T_X i) :=
 rfl

```

이로써 위상 공간 이론이
거리 공간 이론의 문제점들을 어떻게 고치는지에 대한 설명을 마칩니다.
즉, 더 함자적(functorial)이고,
각 고정된 타입에 대해 완비 격자 구조를 갖는 이론이라는 점이 핵심입니다.

### 11.3.2. 분리와 가산성(Separation and countability)

위상 공간의 범주(category of topological spaces)가 아주 좋은 성질을 가진다는 것을 보았습니다.
그 대가로 다소 병적인(pathological) 위상 공간도 존재하게 됩니다.
위상 공간이 거리 공간에 더 가깝게 행동하도록 만드는 여러 추가 가정이 있습니다.
가장 중요한 것은 `T2Space`, 즉 *하우스도르프(Hausdorff)* 조건입니다.
이 조건은 극한이 유일(unique)하다는 것을 보장합니다.
더 강한 분리 공리(separation property)로는 `T3Space`가 있는데,
이는 `RegularSpace` 성질까지 보장합니다.
즉, 각 점은 닫힌 근방(closed neighborhood)의 기저를 가집니다.

```
example [TopologicalSpace X] [T2Space X] {u : ℕ → X} {a b : X} (ha : Tendsto u atTop (𝓝 a))
 (hb : Tendsto u atTop (𝓝 b)) : a = b :=
 tendsto_nhds_unique ha hb

example [TopologicalSpace X] [RegularSpace X] (a : X) :
 (𝓝 a).HasBasis (fun s : Set X ↦ s ∈ 𝓝 a ∧ IsClosed s) id :=
 closed_nhds_basis a

```

모든 위상 공간에서 각 점이 열린 근방(open neighborhood)의 기저를 갖는다는 사실도 기억하세요.
이는 정의상 그렇습니다.

```
example [TopologicalSpace X] {x : X} :
 (𝓝 x).HasBasis (fun t : Set X ↦ t ∈ 𝓝 x ∧ IsOpen t) id :=
 nhds_basis_opens' x

```

이제 우리의 주요 목표는
연속성에 의한 확장(extension by continuity)을 가능하게 하는 기본 정리를 증명하는 것입니다.
부르바키의 일반위상 책 I.8.5, 정리 1에서,
비자명한 방향만 가져오면 다음과 같습니다.

`X`를 위상 공간(topological space), `A`를 `X`의 조밀한(dense) 부분집합,
`f : A → Y`를 `A`에서 `T_3` 공간 `Y`로 가는 연속 함수라고 합시다.
만약 `X`의 각 점 `x`에 대해,
`A` 안에 머물면서 `y`가 `x`로 갈 때 `f(y)`가 `Y` 안에서 어떤 극한을 가진다면,
`f`는 `X` 전체로 연속적으로 확장됩니다.

사실 Mathlib에는 이보다 더 일반적인 보조정리
`IsDenseInducing.continuousAt_extend`가 이미 있습니다.
하지만 여기서는 부르바키의 버전에 머물겠습니다.

`A : Set X`가 주어졌을 때,
`↥A`는 그에 대응하는 부분형(subtype)이고,
Lean은 필요할 때 이 특이한 위쪽 화살표를 자동으로 넣어 줍니다.
포함 강제 변환(coercion map)은 `(↑) : A → X`입니다.
“`A` 안에 머물면서 `x`로 간다”는 가정은
끌어온 필터(pullback filter) `comap (↑) (𝓝 x)`에 해당합니다.

먼저 문맥을 단순화하기 위해 보조정리 하나를 증명합시다.
(특히 여기서는 `Y`가 위상 공간일 필요조차 없습니다.)

```
theorem aux {X Y A : Type*} [TopologicalSpace X] {c : A → X}
 {f : A → Y} {x : X} {F : Filter Y}
 (h : Tendsto f (comap c (𝓝 x)) F) {V' : Set Y} (V'_in : V' ∈ F) :
 ∃ V ∈ 𝓝 x, IsOpen V ∧ c ⁻¹' V ⊆ f ⁻¹' V' := by
 sorry

```

이제 연속성에 의한 확장 정리의 본증명으로 갑시다.

Lean이 `↥A` 위의 위상을 필요로 할 때는
유도 위상(induced topology)을 자동으로 사용합니다.
여기서 핵심 보조정리는
`nhds_induced (↑) : ∀ a : ↥A, 𝓝 a = comap (↑) (𝓝 ↑a)`입니다.
(사실 이는 유도 위상에 대한 일반 보조정리입니다.)

증명 개요는 다음과 같습니다.

주된 가정과 선택 공리(axiom of choice)를 사용하면,
`∀ x, Tendsto f (comap (↑) (𝓝 x)) (𝓝 (φ x))`를 만족하는 함수 `φ`를 얻습니다.
(`Y`가 하우스도르프이므로 `φ`는 사실 완전히 결정되지만,
`φ`가 באמת `f`를 확장한다는 것을 보일 때까지는 이 사실이 필요하지 않습니다.)

먼저 `φ`가 연속임을 보입시다.
`x : X`를 하나 고정합니다.
`Y`가 regular이므로,
`φ x`의 *닫힌* 근방(closed neighborhood) `V'`마다
`φ ⁻¹' V' ∈ 𝓝 x`임을 보이면 충분합니다.
극한 가정은 (위의 보조정리를 통해)
`V ∈ 𝓝 x`이면서
`IsOpen V ∧ (↑) ⁻¹' V ⊆ f ⁻¹' V'`를 만족하는 `V`를 줍니다.
`V ∈ 𝓝 x`이므로,
`V ⊆ φ ⁻¹' V'`, 즉 `∀ y ∈ V, φ y ∈ V'`만 보이면 충분합니다.
이제 `V` 안의 `y`를 하나 고정합시다.
`V`가 *열린* 집합이므로 `y`의 근방입니다.
따라서 `(↑) ⁻¹' V ∈ comap (↑) (𝓝 y)`이고,
그러면 `f ⁻¹' V' ∈ comap (↑) (𝓝 y)`도 됩니다.
또한 `A`가 조밀하므로 `comap (↑) (𝓝 y) ≠ ⊥`입니다.
그리고 `Tendsto f (comap (↑) (𝓝 y)) (𝓝 (φ y))`를 알고 있으므로,
`φ y ∈ closure V'`를 얻습니다.
`V'`는 닫혀 있으니 결국 `φ y ∈ V'`입니다.

이제 `φ`가 정말로 `f`를 확장한다는 것만 남았습니다.
여기서 `f`의 연속성과 `Y`가 하우스도르프라는 사실이 사용됩니다.

```
example [TopologicalSpace X] [TopologicalSpace Y] [T3Space Y] {A : Set X}
 (hA : ∀ x, x ∈ closure A) {f : A → Y} (f_cont : Continuous f)
 (hf : ∀ x : X, ∃ c : Y, Tendsto f (comap (↑) (𝓝 x)) (𝓝 c)) :
 ∃ φ : X → Y, Continuous φ ∧ ∀ a : A, φ a = f a := by
 sorry

#check HasBasis.tendsto_right_iff

```

분리 공리(separation property) 외에도,
위상 공간을 거리 공간에 더 가깝게 만드는 또 다른 중요한 가정은 가산성(countability) 조건입니다.
그중 핵심은 제1가산성(first countability)으로,
각 점이 가산 개(countable)의 근방 기저(neighborhood basis)를 갖는다는 뜻입니다.
특히 이 조건이 있으면 집합의 폐포(closure)를 수열(sequence)만으로 이해할 수 있습니다.

```
example [TopologicalSpace X] [FirstCountableTopology X]
 {s : Set X} {a : X} :
 a ∈ closure s ↔ ∃ u : ℕ → X, (∀ n, u n ∈ s) ∧ Tendsto u atTop (𝓝 a) :=
 mem_closure_iff_seq_limit

```

### 11.3.3. 콤팩트성(Compactness)

이제 위상 공간에서 콤팩트성(compactness)이 어떻게 정의되는지 보겠습니다.
평소처럼 이를 이해하는 방식은 여러 가지가 있지만,
Mathlib은 필터(filter) 버전을 택합니다.

먼저 필터의 집적점(cluster point)을 정의해야 합니다.
위상 공간 `X` 위의 필터 `F`가 주어졌을 때,
점 `x : X`가 `F`의 집적점이라는 것은,
일반화된 집합으로 본 `F`가
`x`에 가까운 점들의 일반화된 집합과 공집합이 아닌 교집합을 가진다는 뜻입니다.

그러면 집합 `s`가 콤팩트라는 것은,
`s` 안에 포함된 모든 비공(empty가 아닌) generalized set `F`,
즉 `F ≤ 𝓟 s`를 만족하는 모든 비자명한 필터 `F`가
`s` 안에 집적점을 하나 가진다는 뜻입니다.

```
variable [TopologicalSpace X]

example {F : Filter X} {x : X} : ClusterPt x F ↔ NeBot (𝓝 x ⊓ F) :=
 Iff.rfl

example {s : Set X} :
 IsCompact s ↔ ∀ (F : Filter X) [NeBot F], F ≤ 𝓟 s → ∃ a ∈ s, ClusterPt a F :=
 Iff.rfl

```

예를 들어 `F = map u atTop`라고 합시다.
즉, 수열 `u : ℕ → X`에 의해 “매우 큰 자연수들의 일반화된 집합”을 `X`로 옮긴 것입니다.
그때 `F ≤ 𝓟 s`라는 가정은
충분히 큰 `n`에 대해 `u n`이 `s`에 속한다는 말입니다.
또 `x`가 `map u atTop`의 집적점이라는 것은,
매우 큰 수들의 상(image)이 `x`에 가까운 점들의 집합과 만난다는 뜻입니다.
`𝓝 x`가 가산 기저를 가지는 경우,
이는 `u`가 `x`로 수렴하는 부분수열(subsequence)을 가진다는 말로 해석할 수 있습니다.
따라서 거리 공간에서 보았던 콤팩트성의 모습을 다시 얻게 됩니다.

```
example [FirstCountableTopology X] {s : Set X} {u : ℕ → X} (hs : IsCompact s)
 (hu : ∀ n, u n ∈ s) : ∃ a ∈ s, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 a) :=
 hs.tendsto_subseq hu

```

집적점(cluster point)은 연속 함수 아래에서 잘 행동합니다.

```
variable [TopologicalSpace Y]

example {x : X} {F : Filter X} {G : Filter Y} (H : ClusterPt x F) {f : X → Y}
 (hfx : ContinuousAt f x) (hf : Tendsto f F G) : ClusterPt (f x) G :=
 ClusterPt.map H hfx hf

```

연습문제로,
연속 함수 아래에서 콤팩트 집합의 상(image)이 콤팩트임을 증명해 봅시다.
지금까지 본 것 외에 `Filter.push_pull`, `NeBot.of_map`을 사용해야 합니다.

```
example [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) {s : Set X} (hs : IsCompact s) :
 IsCompact (f '' s) := by
 intro F F_ne F_le
 have map_eq : map f (𝓟 s ⊓ comap f F) = 𝓟 (f '' s) ⊓ F := by sorry
 have Hne : (𝓟 s ⊓ comap f F).NeBot := by sorry
 have Hle : 𝓟 s ⊓ comap f F ≤ 𝓟 s := inf_le_left
 sorry

```

콤팩트성은 열린 덮개(open cover)로도 표현할 수 있습니다.
즉, `s`가 콤팩트라는 것은 `s`를 덮는 임의의 열린 집합족이
유한 부분덮개(finite subcover)를 가진다는 뜻입니다.

```
example {ι : Type*} {s : Set X} (hs : IsCompact s) (U : ι → Set X) (hUo : ∀ i, IsOpen (U i))
 (hsU : s ⊆ ⋃ i, U i) : ∃ t : Finset ι, s ⊆ ⋃ i ∈ t, U i :=
 hs.elim_finite_subcover U hUo hsU

```


# 12. 미분법(Differential Calculus)

이제 *해석학(analysis)* 의 개념들을 형식화(formalization)하는 방법을 살펴보겠습니다.
이 장에서는 미분(differentiation)부터 시작하고,
다음 장에서는 적분(integration)과 측도론(measure theory)으로 넘어갑니다.
[12.1절](#121-초등-미분법elementary-differential-calculus)에서는
실수(real number)에서 실수로 가는 함수(function)를 다루는 익숙한 환경에 머뭅니다.
이는 초급 미적분학(calculus) 수업에서 흔히 접하는 설정입니다.
그 다음 [12.2절](#122-노름-공간에서의-미분법differential-calculus-in-normed-spaces)에서는
훨씬 더 넓은 맥락에서 도함수(derivative)의 개념을 다룹니다.

## 12.1. 초등 미분법(Elementary Differential Calculus)

`f`를 실수에서 실수로 가는 함수라고 합시다.
`f`의 한 점(point)에서의 도함수를 말하는 것과
도함수 함수(derivative function) 전체를 말하는 것은 구별해야 합니다.
Mathlib에서 첫 번째 개념은 다음과 같이 표현됩니다.

```
open Real

/-- 사인 함수(sin function)는 0에서 도함수(derivative)가 1이다. -/
example : HasDerivAt sin 1 0 := by simpa using hasDerivAt_sin 0

```

어떤 점에서 `f`가 미분 가능(differentiable)하다는 사실만 말하고
그 점에서의 도함수 값을 따로 명시하지 않을 수도 있습니다.
그때는 `DifferentiableAt ℝ`를 사용합니다.
여기서 `ℝ`를 명시하는 이유는,
약간 더 일반적인 맥락에서 `ℂ`에서 `ℂ`로 가는 함수를 다룰 때,
실수 의미의 미분 가능성과 복소 도함수(complex derivative) 의미의 미분 가능성을
구별하고 싶기 때문입니다.

```
example (x : ℝ) : DifferentiableAt ℝ sin x :=
 (hasDerivAt_sin x).differentiableAt

```

도함수(derivative)를 언급할 때마다
매번 미분 가능성(differentiability)의 증명을 제공해야 한다면 불편할 것입니다.
그래서 Mathlib은 모든 함수 `f : ℝ → ℝ`에 대해 정의되는
함수 `deriv f : ℝ → ℝ`를 제공합니다.
다만 `f`가 어떤 점에서 미분 가능하지 않으면,
그 점에서 `deriv`의 값은 `0`으로 정해집니다.

```
example {f : ℝ → ℝ} {x a : ℝ} (h : HasDerivAt f a x) : deriv f x = a :=
 h.deriv

example {f : ℝ → ℝ} {x : ℝ} (h : ¬DifferentiableAt ℝ f x) : deriv f x = 0 :=
 deriv_zero_of_not_differentiableAt h

```

물론 `deriv`에 관한 보조정리(lemma) 가운데에는
미분 가능성 가정이 꼭 필요한 것들이 많습니다.
예를 들어 다음 정리는,
미분 가능성 가정을 빼면 반례(counterexample)를 생각해 볼 수 있어야 합니다.

```
example {f g : ℝ → ℝ} {x : ℝ} (hf : DifferentiableAt ℝ f x) (hg : DifferentiableAt ℝ g x) :
 deriv (f + g) x = deriv f x + deriv g x :=
 deriv_add hf hg

```

흥미롭게도,
어떤 명제들은 미분 가능성 가정을 전혀 쓰지 않고도 서술할 수 있습니다.
이는 함수가 미분 가능하지 않을 때
`deriv` 값이 기본적으로 `0`이 되도록 정의되어 있다는 사실을 이용하기 때문입니다.
따라서 다음 명제를 이해하려면
`deriv`의 정확한 정의(definition)를 알고 있어야 합니다.

```
example {f : ℝ → ℝ} {a : ℝ} (h : IsLocalMin f a) : deriv f a = 0 :=
 h.deriv_eq_zero

```

심지어 롤의 정리(Rolle’s theorem)도
어떤 미분 가능성 가정 없이 진술할 수 있습니다.
이 역시 다소 이상하게 느껴질 수 있습니다.

```
open Set

example {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hfc : ContinuousOn f (Icc a b)) (hfI : f a = f b) :
 ∃ c ∈ Ioo a b, deriv f c = 0 :=
 exists_deriv_eq_zero hab hfc hfI

```

물론 이런 방식은 일반적인 평균값 정리(mean value theorem)에는 통하지 않습니다.

```
example (f : ℝ → ℝ) {a b : ℝ} (hab : a < b) (hf : ContinuousOn f (Icc a b))
 (hf' : DifferentiableOn ℝ f (Ioo a b)) : ∃ c ∈ Ioo a b, deriv f c = (f b - f a) / (b - a) :=
 exists_deriv_eq_slope f hab hf hf'

```

Lean은 `simp` 전술(tactic)을 사용해
간단한 도함수들을 자동으로 계산할 수 있습니다.

```
example : deriv (fun x : ℝ ↦ x ^ 5) 6 = 5 * 6 ^ 4 := by simp

example : deriv sin π = -1 := by simp

```

## 12.2. 노름 공간에서의 미분법(Differential Calculus in Normed Spaces)

### 12.2.1. 노름 공간(Normed spaces)

미분(differentiation)은
방향(direction)과 거리(distance)를 모두 담는
*노름 벡터 공간(normed vector space)* 개념을 사용하여
`ℝ` 바깥으로 일반화될 수 있습니다.
우선 *노름 가군(normed group)* 의 개념부터 시작합시다.
이는 실수값 노름 함수(real-valued norm function)가 주어진
가법 가환군(additive commutative group)이며,
그 노름은 다음 조건들을 만족합니다.

```
variable {E : Type*} [NormedAddCommGroup E]

example (x : E) : 0 ≤ ‖x‖ :=
 norm_nonneg x

example {x : E} : ‖x‖ = 0 ↔ x = 0 :=
 norm_eq_zero

example (x y : E) : ‖x + y‖ ≤ ‖x‖ + ‖y‖ :=
 norm_add_le x y

```

모든 노름 공간(normed space)은 거리 함수(distance function)
\(d(x, y) = \| x - y \|\)를 갖는 거리 공간(metric space)이며,
따라서 위상 공간(topological space)이기도 합니다.
Lean과 Mathlib은 이 사실을 알고 있습니다.

```
example : MetricSpace E := by infer_instance

example {X : Type*} [TopologicalSpace X] {f : X → E} (hf : Continuous f) :
 Continuous fun x ↦ ‖f x‖ :=
 hf.norm

```

노름(norm) 개념을 선형대수(linear algebra)의 개념들과 함께 사용하기 위해,
`NormedAddGroup E` 위에 `NormedSpace ℝ E` 가정을 추가합니다.
이는 `E`가 `ℝ` 위의 벡터 공간(vector space)이며,
스칼라 곱(scalar multiplication)이 다음 조건을 만족한다는 뜻입니다.

```
variable [NormedSpace ℝ E]

example (a : ℝ) (x : E) : ‖a • x‖ = |a| * ‖x‖ :=
 norm_smul a x

```

완비(complete)인 노름 공간은 *바나흐 공간(Banach space)* 이라고 합니다.
모든 유한 차원(finite-dimensional) 벡터 공간은 완비입니다.

```
example [FiniteDimensional ℝ E] : CompleteSpace E := by infer_instance

```

앞선 예들에서는 모두 실수(real number)를 바탕 체(base field)로 사용했습니다.
더 일반적으로는,
임의의 *비자명 노름체(nontrivially normed field)* 위의 벡터 공간에 대해서도
미적분학(calculus)을 전개할 수 있습니다.
이런 체(field)는 실수값 노름을 갖고,
그 노름이 곱셈적(multiplicative)이며,
모든 원소의 노름이 `0` 또는 `1`만 되는 퇴화적 경우가 아님을 뜻합니다.
동치적으로 말하면,
노름이 `1`보다 큰 원소가 하나라도 존재합니다.

```
example (𝕜 : Type*) [NontriviallyNormedField 𝕜] (x y : 𝕜) : ‖x * y‖ = ‖x‖ * ‖y‖ :=
 norm_mul x y

example (𝕜 : Type*) [NontriviallyNormedField 𝕜] : ∃ x : 𝕜, 1 < ‖x‖ :=
 NormedField.exists_one_lt_norm 𝕜

```

비자명 노름체 위의 유한 차원 벡터 공간은,
그 체 자체가 완비이기만 하면 완비입니다.

```
example (𝕜 : Type*) [NontriviallyNormedField 𝕜] (E : Type*) [NormedAddCommGroup E]
 [NormedSpace 𝕜 E] [CompleteSpace 𝕜] [FiniteDimensional 𝕜 E] : CompleteSpace E :=
 FiniteDimensional.complete 𝕜 E

```

### 12.2.2. 연속 선형 사상(Continuous linear maps)

이제 노름 공간의 범주(category)에서의 사상(morphism),
즉 연속 선형 사상(continuous linear map)을 봅시다.
Mathlib에서 노름 공간 `E`, `F` 사이의 `𝕜`-선형 연속 사상 타입은
`E →L[𝕜] F`로 씁니다.
이것들은 *번들 사상(bundled map)* 으로 구현되어 있습니다.
즉 이 타입의 원소는 함수 자체뿐 아니라,
선형성(linearity)과 연속성(continuity)이라는 성질까지 함께 담은 구조체(structure)입니다.
Lean은 강제 형변환(coercion)을 삽입하여
연속 선형 사상을 보통 함수처럼 다루게 해 줍니다.

```
variable {𝕜 : Type*} [NontriviallyNormedField 𝕜] {E : Type*} [NormedAddCommGroup E]
 [NormedSpace 𝕜 E] {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]

example : E →L[𝕜] E :=
 ContinuousLinearMap.id 𝕜 E

example (f : E →L[𝕜] F) : E → F :=
 f

example (f : E →L[𝕜] F) : Continuous f :=
 f.cont

example (f : E →L[𝕜] F) (x y : E) : f (x + y) = f x + f y :=
 f.map_add x y

example (f : E →L[𝕜] F) (a : 𝕜) (x : E) : f (a • x) = a • f x :=
 f.map_smul a x

```

연속 선형 사상에는 연산자 노름(operator norm)이 있으며,
다음 성질들로 특징지어집니다.

```
variable (f : E →L[𝕜] F)

example (x : E) : ‖f x‖ ≤ ‖f‖ * ‖x‖ :=
 f.le_opNorm x

example {M : ℝ} (hMp : 0 ≤ M) (hM : ∀ x, ‖f x‖ ≤ M * ‖x‖) : ‖f‖ ≤ M :=
 f.opNorm_le_bound hMp hM

```

또한 번들된 연속 선형 *동형사상(isomorphism)* 의 개념도 있습니다.
그 타입은 `E ≃L[𝕜] F`입니다.

도전적인 연습문제로,
바나흐-슈타인하우스 정리(Banach-Steinhaus theorem),
즉 균등 유계 원리(Uniform Boundedness Principle)를 증명해 볼 수 있습니다.
이 원리는 바나흐 공간에서 노름 공간으로 가는 연속 선형 사상족(family of continuous linear maps)이
점별(pointwise)로 유계이면,
그 선형 사상들의 노름 역시 균등하게 유계(uniformly bounded)라는 것을 말합니다.
주요 재료는 베르(Baire) 정리
`nonempty_interior_of_iUnion_of_closed`입니다.
(위상수학(topology) 장에서 이의 한 버전을 증명했습니다.)
보조 재료로는
`continuous_linear_map.opNorm_le_of_shell`,
`interior_subset`, `interior_iInter_subset`, `isClosed_le`
등이 있습니다.

```
variable {𝕜 : Type*} [NontriviallyNormedField 𝕜] {E : Type*} [NormedAddCommGroup E]
 [NormedSpace 𝕜 E] {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]

open Metric

example {ι : Type*} [CompleteSpace E] {g : ι → E →L[𝕜] F} (h : ∀ x, ∃ C, ∀ i, ‖g i x‖ ≤ C) :
 ∃ C', ∀ i, ‖g i‖ ≤ C' := by
 -- `‖g i x‖`의 노름(norm)이 `n`으로 제한되는 `x : E`들로 이루어진 부분집합들의 수열(sequence)
 let e : ℕ → Set E := fun n ↦ ⋂ i : ι, { x : E | ‖g i x‖ ≤ n }
 -- 이 집합들 각각은 닫힌집합(closed set)이다.
 have hc : ∀ n : ℕ, IsClosed (e n)
 sorry
 -- 이들의 합집합(union)은 전체 공간이다. 여기서 `h`를 사용한다.
 have hU : (⋃ n : ℕ, e n) = univ
 sorry
 /- 베르 범주 정리(Baire category theorem)를 적용하면,
 어떤 `m : ℕ`에 대해 `e m`이 어떤 `x`를 포함함을 얻는다. -/
 obtain ⟨m, x, hx⟩ : ∃ m, ∃ x, x ∈ interior (e m) := sorry
 obtain ⟨ε, ε_pos, hε⟩ : ∃ ε > 0, ball x ε ⊆ interior (e m) := sorry
 obtain ⟨k, hk⟩ : ∃ k : 𝕜, 1 < ‖k‖ := sorry
 -- 임의의 `g i`를 적용한 뒤에도 공(ball) 안의 모든 원소의 노름이 `m`으로 제한됨을 보인다.
 have real_norm_le : ∀ z ∈ ball x ε, ∀ (i : ι), ‖g i z‖ ≤ m
 sorry
 have εk_pos : 0 < ε / ‖k‖ := sorry
 refine ⟨(m + m : ℕ) / (ε / ‖k‖), fun i ↦ ContinuousLinearMap.opNorm_le_of_shell ε_pos ?_ hk ?_⟩
 sorry
 sorry

```

### 12.2.3. 점근 비교(Asymptotic comparisons)

미분 가능성(differentiability)을 정의하려면
점근적 비교(asymptotic comparison)도 필요합니다.
Mathlib에는 big O와 little o 관계를 다루는 방대한 라이브러리가 있으며,
그 정의는 아래와 같습니다.
`asymptotics` 로케일(locale)을 열면
해당 표기법(notation)을 사용할 수 있습니다.
여기서는 미분 가능성을 정의하기 위해 little o만 사용하겠습니다.

```
open Asymptotics

example {α : Type*} {E : Type*} [NormedGroup E] {F : Type*} [NormedGroup F] (c : ℝ)
 (l : Filter α) (f : α → E) (g : α → F) : IsBigOWith c l f g ↔ ∀ᶠ x in l, ‖f x‖ ≤ c * ‖g x‖ :=
 isBigOWith_iff

example {α : Type*} {E : Type*} [NormedGroup E] {F : Type*} [NormedGroup F]
 (l : Filter α) (f : α → E) (g : α → F) : f =O[l] g ↔ ∃ C, IsBigOWith C l f g :=
 isBigO_iff_isBigOWith

example {α : Type*} {E : Type*} [NormedGroup E] {F : Type*} [NormedGroup F]
 (l : Filter α) (f : α → E) (g : α → F) : f =o[l] g ↔ ∀ C > 0, IsBigOWith C l f g :=
 isLittleO_iff_forall_isBigOWith

example {α : Type*} {E : Type*} [NormedAddCommGroup E] (l : Filter α) (f g : α → E) :
 f ~[l] g ↔ (f - g) =o[l] g :=
 Iff.rfl

```

### 12.2.4. 미분 가능성(Differentiability)

이제 노름 공간 사이의 미분 가능 함수(differentiable function)를 논할 준비가 되었습니다.
초등적인 일변수(one-dimensional) 경우와 비슷하게,
Mathlib은 술어(predicate) `HasFDerivAt`와 함수 `fderiv`를 정의합니다.
여기서 글자 “f”는 *프레셰(Fréchet)* 를 뜻합니다.

```
open Topology

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜] {E : Type*} [NormedAddCommGroup E]
 [NormedSpace 𝕜 E] {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]

example (f : E → F) (f' : E →L[𝕜] F) (x₀ : E) :
 HasFDerivAt f f' x₀ ↔ (fun x ↦ f x - f x₀ - f' (x - x₀)) =o[𝓝 x₀] fun x ↦ x - x₀ :=
 hasFDerivAtFilter_iff_isLittleO ..

example (f : E → F) (f' : E →L[𝕜] F) (x₀ : E) (hff' : HasFDerivAt f f' x₀) : fderiv 𝕜 f x₀ = f' :=
 hff'.fderiv

```

또한 다중선형 사상(multilinear map) 타입
`E [×n]→L[𝕜] F` 값을 갖는 반복 도함수(iterated derivative)도 있고,
연속적으로 미분 가능한 함수(continuously differentiable function)도 있습니다.
타입 `ℕ∞`는 `ℕ`에 추가 원소 `∞`를 붙인 것으로,
모든 자연수보다 큰 원소를 갖습니다.
따라서 \(\mathcal{C}^\infty\) 함수는
`ContDiff 𝕜 ⊤ f`를 만족하는 함수 `f`입니다.

```
example (n : ℕ) (f : E → F) : E → E[×n]→L[𝕜] F :=
 iteratedFDeriv 𝕜 n f

example (n : ℕ∞) {f : E → F} :
 ContDiff 𝕜 n f ↔
 (∀ m : ℕ, (m : WithTop ℕ) ≤ n → Continuous fun x ↦ iteratedFDeriv 𝕜 m f x) ∧
 ∀ m : ℕ, (m : WithTop ℕ) < n → Differentiable 𝕜 fun x ↦ iteratedFDeriv 𝕜 m f x :=
 contDiff_iff_continuous_differentiable

```

`ContDiff`의 미분 차수(parameter)는
해석적 함수(analytic function)를 나타내기 위해
`ω : WithTop ℕ∞` 값을 취할 수도 있습니다.

더 강한 미분 가능성 개념으로 `HasStrictFDerivAt`가 있습니다.
이는 역함수 정리(inverse function theorem)와
암시적 함수 정리(implicit function theorem)의 진술에 사용되며,
둘 다 Mathlib에 들어 있습니다.
`ℝ` 또는 `ℂ` 위에서는,
연속적으로 미분 가능한 함수는 엄격 미분 가능(strictly differentiable)합니다.

```
example {𝕂 : Type*} [RCLike 𝕂] {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕂 E] {F : Type*}
 [NormedAddCommGroup F] [NormedSpace 𝕂 F] {f : E → F} {x : E} {n : WithTop ℕ∞}
 (hf : ContDiffAt 𝕂 n f x) (hn : 1 ≤ n) : HasStrictFDerivAt f (fderiv 𝕂 f x) x :=
 hf.hasStrictFDerivAt hn

```

국소 역함수 정리(local inverse theorem)는,
함수(function)가 한 점 `a`에서 엄격 미분 가능하고
그 도함수(derivative)가 동형사상(isomorphism)이라는 가정 아래,
역함수(inverse function)를 만들어 내는 연산으로 서술됩니다.

아래 첫 번째 예제는 이 국소 역함수(local inverse)를 얻습니다.
다음 예제들은 그것이 실제로 좌우에서의 국소 역함수임을 말하고,
또 엄격 미분 가능함도 말해 줍니다.

```
section LocalInverse
variable [CompleteSpace E] {f : E → F} {f' : E ≃L[𝕜] F} {a : E}

example (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) a) : F → E :=
 HasStrictFDerivAt.localInverse f f' a hf

example (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) a) :
 ∀ᶠ x in 𝓝 a, hf.localInverse f f' a (f x) = x :=
 hf.eventually_left_inverse

example (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) a) :
 ∀ᶠ x in 𝓝 (f a), f (hf.localInverse f f' a x) = x :=
 hf.eventually_right_inverse

example {f : E → F} {f' : E ≃L[𝕜] F} {a : E}
 (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) a) :
 HasStrictFDerivAt (HasStrictFDerivAt.localInverse f f' a hf) (f'.symm : F →L[𝕜] E) (f a) :=
 HasStrictFDerivAt.to_localInverse hf

end LocalInverse

```

지금까지는 Mathlib의 미분법(differential calculus)을 아주 짧게 둘러본 것에 불과합니다.
라이브러리에는 여기서 다루지 않은 다양한 변형(variation)이 더 많이 들어 있습니다.
예를 들어 일변수 상황(one-dimensional setting)에서는
편측 도함수(one-sided derivative)를 쓰고 싶을 수 있습니다.
이를 위한 도구는 더 일반적인 맥락에서 Mathlib에 마련되어 있으며,
`HasFDerivWithinAt` 또는 더 일반적인 `HasFDerivAtFilter`를 보면 됩니다.


# 13. 적분과 측도론(Integration and Measure Theory)

## 13.1. 초등 적분(Elementary Integration)

먼저 `ℝ`의 유한 구간(finite interval) 위에서 정의된 함수의 적분(integration)에 집중하겠습니다.
우리는 초등 함수(elementary function)를 적분할 수 있습니다.

```
open MeasureTheory intervalIntegral

open Interval
-- 이는 `min a b`에서 `max a b`까지의 선분(segment)을 나타내는 표기 `[[a, b]]`를 도입한다.

example (a b : ℝ) : (∫ x in a..b, x) = (b ^ 2 - a ^ 2) / 2 :=
 integral_id

example {a b : ℝ} (h : (0 : ℝ) ∉ [[a, b]]) : (∫ x in a..b, 1 / x) = Real.log (b / a) :=
 integral_one_div h

```

미적분학의 기본정리(fundamental theorem of calculus)는
적분(integration)과 미분(differentiation)을 연결합니다.
아래에서는 이 정리의 두 부분을 단순화한 형태로 제시합니다.
첫 번째 부분은 적분이 미분의 역연산(inverse) 역할을 한다는 것을 말하고,
두 번째 부분은 도함수의 적분을 어떻게 계산하는지 알려 줍니다.
(이 두 부분은 서로 매우 밀접하지만,
여기서 제시하지 않은 최적 형태(optimal version)에서는 동치가 아닙니다.)

```
example (f : ℝ → ℝ) (hf : Continuous f) (a b : ℝ) : deriv (fun u ↦ ∫ x : ℝ in a..u, f x) b = f b :=
 (integral_hasStrictDerivAt_right (hf.intervalIntegrable _ _) (hf.stronglyMeasurableAtFilter _ _)
 hf.continuousAt).hasDerivAt.deriv

example {f : ℝ → ℝ} {a b : ℝ} {f' : ℝ → ℝ} (h : ∀ x ∈ [[a, b]], HasDerivAt f (f' x) x)
 (h' : IntervalIntegrable f' volume a b) : (∫ y in a..b, f' y) = f b - f a :=
 integral_eq_sub_of_hasDerivAt h h'

```

합성곱(convolution)도 Mathlib에 정의되어 있으며,
그 기본 성질들이 증명되어 있습니다.

```
open Convolution

example (f : ℝ → ℝ) (g : ℝ → ℝ) : f ⋆ g = fun x ↦ ∫ t, f t * g (x - t) :=
 rfl

```

## 13.2. 측도론(Measure Theory)

Mathlib에서 적분을 다루는 일반적 맥락은 측도론(measure theory)입니다.
사실 앞 절의 초등 적분들조차 보흐너 적분(Bochner integral)입니다.
보흐너 적분은 르베그 적분(Lebesgue integration)의 일반화로,
값이 유한 차원 공간일 필요 없이
임의의 바나흐 공간(Banach space)에 값을 갖는 함수를 적분할 수 있게 합니다.

측도론 전개의 첫 구성 요소는
집합들의 \(\sigma\)-대수(sigma-algebra) 개념이며,
이 집합들을 *가측(measurable)* 집합이라 부릅니다.
타입 클래스(type class) `MeasurableSpace`는
어떤 타입(type)에 이런 구조를 부여하는 역할을 합니다.
공집합 `empty`와 전체집합 `univ`는 가측이고,
가측 집합의 여집합(complement)도 가측이며,
가산 합집합(countable union)과 가산 교집합(countable intersection)도 가측입니다.
이 공리(axiom)들 사이에는 중복이 있다는 점에 유의하세요.
`#print MeasurableSpace`를 해 보면
Mathlib이 실제로 채택한 공리들을 볼 수 있습니다.
아래 예제가 보여 주듯이,
가산성(countability) 가정은 `Encodable` 타입 클래스로 표현할 수 있습니다.

```
variable {α : Type*} [MeasurableSpace α]

example : MeasurableSet (∅ : Set α) :=
 MeasurableSet.empty

example : MeasurableSet (univ : Set α) :=
 MeasurableSet.univ

example {s : Set α} (hs : MeasurableSet s) : MeasurableSet (sᶜ) :=
 hs.compl

example : Encodable ℕ := by infer_instance

example (n : ℕ) : Encodable (Fin n) := by infer_instance

variable {ι : Type*} [Encodable ι]

example {f : ι → Set α} (h : ∀ b, MeasurableSet (f b)) : MeasurableSet (⋃ b, f b) :=
 MeasurableSet.iUnion h

example {f : ι → Set α} (h : ∀ b, MeasurableSet (f b)) : MeasurableSet (⋂ b, f b) :=
 MeasurableSet.iInter h

```

어떤 타입이 가측 공간(measurable space)이 되면,
이제 그 위에 측도(measure)를 줄 수 있습니다.
종이 위 수학에서는,
\(\sigma\)-대수가 주어진 집합(또는 타입) 위의 측도는
가측 집합에서 확장 비음수 실수(extended nonnegative real)로 가는 함수로서,
가산 개의 서로소(disjoint) 합집합에 대해 가법적(additive)입니다.
Mathlib에서는 매번 측도를 집합에 적용할 때마다
가측성(measurability) 가정을 함께 들고 다니고 싶지 않습니다.
그래서 측도를 임의의 집합 `s`에 대해,
` s `를 포함하는 가측 집합들의 측도 하한(infimum)으로 확장합니다.
물론 여전히 많은 보조정리(lemma)는
가측성 가정을 필요로 하지만,
항상 그런 것은 아닙니다.

```
open MeasureTheory Function
variable {μ : Measure α}

example (s : Set α) : μ s = ⨅ (t : Set α) (_ : s ⊆ t) (_ : MeasurableSet t), μ t :=
 measure_eq_iInf s

example (s : ι → Set α) : μ (⋃ i, s i) ≤ ∑' i, μ (s i) :=
 measure_iUnion_le s

example {f : ℕ → Set α} (hmeas : ∀ i, MeasurableSet (f i)) (hdis : Pairwise (Disjoint on f)) :
 μ (⋃ i, f i) = ∑' i, μ (f i) :=
 μ.m_iUnion hmeas hdis

```

어떤 타입에 측도(measure)가 주어지면,
성질(property) `P`가 *거의 어디서나(almost everywhere)* 성립한다고 말할 수 있습니다.
이는 `P`가 실패하는 원소들의 집합이 측도 `0`을 가진다는 뜻입니다.
거의 어디서나 성립하는 성질들의 모임은 필터(filter)를 이루지만,
Mathlib은 이를 표현하기 위한 특수 표기법을 도입합니다.

```
example {P : α → Prop} : (∀ᵐ x ∂μ, P x) ↔ ∀ᶠ x in ae μ, P x :=
 Iff.rfl

```

## 13.3. 적분(Integration)

이제 가측 공간(measurable space)과 측도(measure)를 갖추었으니 적분을 논할 수 있습니다.
앞서 설명했듯이,
Mathlib은 적분(integration)에 대해 매우 일반적인 개념을 사용하며,
이는 임의의 바나흐 공간(Banach space)을 공역(target)으로 허용합니다.
언제나 그렇듯이,
표기법(notation)에 지나치게 많은 가정을 싣고 싶지 않으므로,
Mathlib은 함수가 적분 가능(integrable)하지 않으면
그 적분값을 `0`으로 정의합니다.
그래서 적분에 관한 보조정리 대부분은
적분 가능성(integrability) 가정을 동반합니다.

```
section
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] {f : α → E}

example {f g : α → E} (hf : Integrable f μ) (hg : Integrable g μ) :
 ∫ a, f a + g a ∂μ = ∫ a, f a ∂μ + ∫ a, g a ∂μ :=
 integral_add hf hg

```

여러 규약(convention)이 어떻게 복합적으로 상호작용하는지 보여 주는 예로,
상수 함수(constant function)의 적분을 생각해 봅시다.
측도 `μ`는 확장 비음수 실수 타입 `ℝ≥0∞` 값을 가진다는 점을 기억하세요.
여기에는 `ENNReal.toReal : ℝ≥0∞ → ℝ`라는 함수가 있어서,
무한대 점 `⊤`를 `0`으로 보냅니다.
임의의 `s : Set α`에 대해,
만약 `μ s = ⊤`이면 `s` 위의 영이 아닌 상수 함수는 적분 가능하지 않습니다.
그 경우 그 적분은 정의에 의해 `0`이 되며,
`(μ s).toReal`도 역시 `0`입니다.
따라서 모든 경우에 대해 다음 보조정리가 성립합니다.

```
example {s : Set α} (c : E) : ∫ x in s, c ∂μ = (μ s).toReal • c :=
 setIntegral_const c

```

이제 적분 이론(integration theory)의 중요한 정리들에 접근하는 방법을 간단히 설명하겠습니다.
먼저 지배 수렴 정리(dominated convergence theorem)부터 시작합니다.
Mathlib에는 이 정리의 여러 버전이 있으며,
여기서는 가장 기본적인 것만 보여 줍니다.

```
open Filter

example {F : ℕ → α → E} {f : α → E} (bound : α → ℝ) (hmeas : ∀ n, AEStronglyMeasurable (F n) μ)
 (hint : Integrable bound μ) (hbound : ∀ n, ∀ᵐ a ∂μ, ‖F n a‖ ≤ bound a)
 (hlim : ∀ᵐ a ∂μ, Tendsto (fun n : ℕ ↦ F n a) atTop (𝓝 (f a))) :
 Tendsto (fun n ↦ ∫ a, F n a ∂μ) atTop (𝓝 (∫ a, f a ∂μ)) :=
 tendsto_integral_of_dominated_convergence bound hmeas hint hbound hlim

```

그다음에는 곱 타입(product type) 위 적분에 대한 푸비니 정리(Fubini’s theorem)가 있습니다.

```
example {α : Type*} [MeasurableSpace α] {μ : Measure α} [SigmaFinite μ] {β : Type*}
 [MeasurableSpace β] {ν : Measure β} [SigmaFinite ν] (f : α × β → E)
 (hf : Integrable f (μ.prod ν)) : ∫ z, f z ∂ μ.prod ν = ∫ x, ∫ y, f (x, y) ∂ν ∂μ :=
 integral_prod f hf

```

합성곱(convolution)에 대해서도,
임의의 연속 쌍선형 형식(continuous bilinear form)에 적용되는 매우 일반적인 버전이 있습니다.

```
open Convolution

variable {𝕜 : Type*} {G : Type*} {E : Type*} {E' : Type*} {F : Type*} [NormedAddCommGroup E]
 [NormedAddCommGroup E'] [NormedAddCommGroup F] [NontriviallyNormedField 𝕜] [NormedSpace 𝕜 E]
 [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [MeasurableSpace G] [NormedSpace ℝ F] [CompleteSpace F]
 [Sub G]

example (f : G → E) (g : G → E') (L : E →L[𝕜] E' →L[𝕜] F) (μ : Measure G) :
 f ⋆[L, μ] g = fun x ↦ ∫ t, L (f t) (g (x - t)) ∂μ :=
 rfl

```

마지막으로 Mathlib에는 변수변환 공식(change-of-variables formula)의 매우 일반적인 버전도 있습니다.
아래 진술에서 `BorelSpace E`는
`E` 위의 \(\sigma\)-대수가 `E`의 열린집합(open set)들로 생성된다는 뜻이고,
`IsAddHaarMeasure μ`는 측도 `μ`가 좌불변(left-invariant)이고,
콤팩트 집합(compact set)에 유한한 질량(mass)을 부여하며,
열린집합에는 양의 질량을 준다는 뜻입니다.

```
example {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
 [MeasurableSpace E] [BorelSpace E] (μ : Measure E) [μ.IsAddHaarMeasure] {F : Type*}
 [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {s : Set E} {f : E → E}
 {f' : E → E →L[ℝ] E} (hs : MeasurableSet s)
 (hf : ∀ x : E, x ∈ s → HasFDerivWithinAt f (f' x) s x) (h_inj : InjOn f s) (g : E → F) :
 ∫ x in f '' s, g x ∂μ = ∫ x in s, |(f' x).det| • g (f x) ∂μ :=
 integral_image_eq_integral_abs_det_fderiv_smul μ hs hf h_inj g

```
