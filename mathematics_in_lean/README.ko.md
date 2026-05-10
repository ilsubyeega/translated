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
