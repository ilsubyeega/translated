# 기여 지침

이 프로젝트는 단일 저자(single-author) 텍스트입니다. 일반적으로 말해, 온라인 책의 본문을 수정하는 풀 리퀘스트(pull request)는 받고 싶지 않습니다. 독자에게 일관된 저자 목소리(authorial voice)와 문체(style)를 유지하고 싶기 때문입니다. 또한 이 책은 이제 완결된 것으로 간주됩니다. 시간이 지나며 Lean 4의 변화에 맞추어 최신 상태를 유지하거나 오류를 고치기 위한 업데이트는 있을 수 있지만, 의미 있는 양의 새 내용을 추가할 계획은 없습니다.

## 오류

책에서 오류를 발견하셨다면 이슈(issue)를 열어 주세요. 이 책이 정확하고 신뢰할 수 있는 자료(resource)로 남기를 바라며, 앞으로도 그렇게 유지하고 싶습니다.

Lean에 관한 질문이나 연습문제 풀이를 위해 이슈를 열지는 말아 주세요. 이런 논의는 [Lean Zulip](https://leanprover.zulipchat.com/)이 더 적합합니다.

## 책 인프라(book infrastructure)

`Examples.Support`의 Lean 메타프로그램(metaprogram)이나 예제를 본문에 추출해 넣는 Python 스크립트(script) 같은 책의 인프라는 현재로서는 “충분히 괜찮은(good enough)” 상태입니다. 즉, 코드가 더 우아할 수는 있지만, 맡은 일을 수행하기에는 충분합니다. 여러분이 자신의 책 프로젝트(book project)에서 이 코드를 재사용하다가 버그(bug)를 발견한다면 여기에서도 고치고 싶지만, 일반적으로는 문체적 개선(stylistic improvement)에는 큰 관심이 없습니다.

이 코드는 책의 렌더링된 HTML 버전을 만들기 위해 존재하며, 주된 실행 환경은 GitHub Actions이고 부차적으로는 WSL, Linux, macOS 같은 유닉스 계열(Unix-like) 시스템입니다. 다른 플랫폼(platform)이나 맥락(context)으로의 일반화(generalization)에는 관심이 없습니다. 이를 유지보수할 시간과 전문성(expertise)이 제게 없기 때문입니다.

## 풀 리퀘스트(pull request)

일반적으로 사전 합의 없는 풀 리퀘스트는 환영하지 않습니다. 풀 리퀘스트를 기여하고 싶다면 Microsoft와 [CLA](https://cla.opensource.microsoft.com/)에 서명해야 합니다. 이에 관한 질문이 있다면 Sarah Smith (smithsarah@microsoft.com) 또는 Gabriel Ebner (gabrielebner@microsoft.com)에게 연락해 주세요.
