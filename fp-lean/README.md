# Lean에서의 함수형 프로그래밍

이 저장소는 David Thrane Christiansen이 집필한 *Functional Programming in Lean*의 소스 코드(source code)를 담고 있습니다.

이 책의 원본은 Microsoft Corporation이 2023년에 Creative Commons Attribution 4.0 International License로 공개했습니다. 현재 버전은 저자가 최신 Lean 버전의 변경 사항과 Verso 사용을 반영하기 위해 원본을 수정한 것이며, 이 변경분의 저작권은 2023–2025 Lean FRO, LLC에 있습니다. 변경 사항의 자세한 내역은 책의 [소스 코드 저장소](https://github.com/leanprover/fp-lean/)에서 확인할 수 있습니다.

이 책의 빌드는 다음 환경에서 테스트되었습니다.

1. Lean 4 (`examples/lean-toolchain`에 명시된 버전 참조)
2. `expect` (v5.45.4에서 테스트했으며, 지난 10년 사이의 버전이라면 대체로 동작해야 함)

책을 빌드하려면 `book` 디렉터리로 이동한 뒤 `lake exe fp-lean`을 실행하세요. 그러면 `book/out/html-multi`에 여러 페이지로 이루어진 웹 버전(Web version)의 책이 생성됩니다.
