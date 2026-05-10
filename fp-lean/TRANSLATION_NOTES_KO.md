# 번역본 안내

이 디렉터리는 `fp-lean-master` 저장소의 한국어 번역본입니다.

원칙은 다음과 같습니다.

- 책 본문과 저장소 문서의 자연어 텍스트를 한국어로 번역합니다.
- Lean 코드, 식별자, 명령, 앵커 이름, URL, 파일 경로는 가능한 한 원문을 유지합니다.
- 학술적·기술적 용어는 가능한 범위에서 `한국어(영어)` 형식으로 병기합니다.
- 생성 산출물, 바이너리 자산, 폰트 파일, 빌드 보조 파일은 원본을 유지할 수 있습니다.
- 라이선스의 경우, 한국어 번역은 이해를 돕기 위한 참고용이며 법적 효력은 원문이 우선합니다.
- 현재까지 책 본문 기준으로 `GettingToKnow`, `HelloWorld`, `Monads`, `DependentTypes`, `FunctorApplicativeMonad`, `MonadTransformers`, `TypeClasses`, `ProgramsProofs` 장과 `PropsProofsIndexing`, `TacticsInductionProofs`를 반영했습니다.
- 이번 라운드에서는 책 지원 파일(`book/FPLean/Examples*`)과 `examples/` 디렉터리의 주석, 보조 매크로 설명, 사용자용 오류 메시지, 증명 단계 설명 문구를 추가로 한국어화했습니다.
- 다만 `examples/` 디렉터리 안에는 `#check_msgs`, `#guard_msgs` 같은 검증용 예제가 많고, 여기에는 Lean이 실제로 생성하는 영문 오류/출력 문자열이 직접 들어 있습니다. 이러한 부분은 예제 검증을 망가뜨리지 않기 위해 원문을 상당 부분 유지했습니다.
- 마지막 검수(review) 라운드에서는 책 본문에 남아 있던 영문 진단 메시지(diagnostic message) 블록(`anchorError`, `anchorWarning`)을 추가로 한국어화하고, 일부 예제 주석과 사용자 표시 문자열을 다듬어 용어와 문체를 더 일관되게 맞췄습니다.
- 특히 책 소스(`book/FPLean/*`)에서 독자가 직접 읽게 되는 순수 영문 오류/경고 블록은 최종 점검 시점 기준으로 남지 않도록 정리했습니다. 반면 `examples/` 디렉터리의 `#check_msgs`, `#guard_msgs` 검증 문자열은 Lean이 실제로 생성하는 출력과 맞춰야 하므로 영문 원문을 유지한 부분이 있습니다.
- 로컬 Lean 빌드 검증도 시도했지만, 현재 컨테이너에는 `lake` 실행 파일이 PATH에 없어 자동 검증은 완료하지 못했습니다.
