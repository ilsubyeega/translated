import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.ProgramsProofs.InsertionSort"

#doc (Manual) "요약(Summary)" =>
%%%
tag := "programs-proofs-summary"
%%%

# 꼬리 재귀(Tail Recursion)
%%%
tag := none
%%%

꼬리 재귀(tail recursion)는 재귀 호출의 결과(result)를 다른 방식으로 사용하지 않고 즉시 반환하는 재귀를 말한다.
이런 재귀 호출을 _꼬리 호출(tail call)_ 이라고 한다.
꼬리 호출이 흥미로운 이유는, 이들이 호출 명령(call instruction)이 아니라 점프 명령(jump instruction)으로 컴파일될 수 있고, 새 스택 프레임(stack frame)을 쌓는 대신 현재 프레임을 재사용할 수 있기 때문이다.
즉, 꼬리 재귀 함수는 실제로는 루프(loop)다.

재귀 함수를 더 빠르게 만드는 흔한 방법은 이를 누산기 전달 스타일(accumulator-passing style)로 다시 쓰는 것이다.
재귀 호출의 결과로 무엇을 할지 기억하기 위해 호출 스택(call stack)을 사용하는 대신, _누산기(accumulator)_ 라는 추가 인수를 사용해 그 정보를 모은다.
예를 들어 리스트를 뒤집는 꼬리 재귀 함수의 누산기에는 이미 본 리스트 원소들이 역순(reverse order)으로 저장된다.

Lean에서는 자기 자신에 대한 꼬리 호출(self-tail-call)만 루프로 최적화된다.
즉, 서로를 꼬리 호출로 끝내는 두 함수가 있더라도, 그런 구조는 최적화되지 않는다.

# 참조 계수와 제자리 갱신(Reference Counting and In-Place Updates)
%%%
tag := none
%%%

Java, C#, 대부분의 JavaScript 구현처럼 tracing garbage collector를 사용하는 대신, Lean은 메모리 관리(memory management)에 참조 계수(reference counting)를 사용한다.
이는 메모리의 각 값(value)이 자신을 참조하는 다른 값의 개수를 추적하는 필드를 가지고 있고, 참조가 생기거나 사라질 때 런타임(run-time) 시스템이 이 계수를 유지한다는 뜻이다.
참조 계수는 Python, PHP, Swift에서도 사용된다.

새 객체(fresh object)를 할당해 달라는 요청을 받으면, Lean 런타임 시스템은 참조 계수가 0으로 떨어지는 기존 객체를 재활용(recycle)할 수 있다.
또한 {anchorName names}`Array.set`, {anchorName names}`Array.swap` 같은 배열 연산은 참조 계수가 1인 배열에 대해서는 수정된 복사본(copy)을 할당하는 대신 그 배열을 직접 수정한다(mutate).
{anchorName names}`Array.swap`이 어떤 배열에 대한 유일한 참조만 가지고 있다면, 프로그램의 다른 어떤 부분도 그 배열이 복사된 것이 아니라 변경되었다는 사실을 알아챌 수 없다.

Lean에서 효율적인 코드를 작성하려면 꼬리 재귀를 사용하고, 큰 배열이 유일하게 사용되도록 주의해야 한다.
꼬리 호출은 함수 정의를 보면 식별할 수 있지만, 어떤 값이 유일하게 참조되는지 이해하려면 프로그램 전체를 읽어야 할 수도 있다.
디버깅 도우미 {anchorName dbgTraceIfSharedSig}`dbgTraceIfShared`를 프로그램의 핵심 지점에 넣으면 값이 공유(shared)되지 않았는지 확인할 수 있다.

# 프로그램의 정당성 증명(Proving Programs Correct)
%%%
tag := none
%%%

프로그램을 누산기 전달 스타일로 다시 쓰거나, 그 밖에 실행 속도를 높이는 변환(transform)을 가하면 프로그램을 이해하기가 더 어려워질 수도 있다.
이럴 때는 더 명백하게 올바른 원래 버전(original version)을 유지해 두고, 이를 최적화된 버전(optimized version)의 실행 가능한 명세(executable specification)로 사용하는 것이 유용할 수 있다.
단위 테스트(unit test) 같은 기법도 Lean에서 다른 언어와 마찬가지로 잘 작동하지만, Lean은 수학적 증명(mathematical proof)을 통해 함수의 두 버전이 _모든 가능한_ 입력에 대해 같은 결과를 반환함을 완전히 보장할 수도 있다.

보통 두 함수가 같음을 증명할 때는 함수 외연성(function extensionality), 즉 {kw}`funext` 전술(tactic)을 사용한다. 이는 모든 입력에 대해 같은 값을 반환하면 두 함수는 같다는 원리다.
함수가 재귀적(recursive)이라면, 귀납법(induction)은 출력이 같음을 보이는 좋은 방법이다.
대개 함수의 재귀 정의는 특정 인수 하나에 대해 재귀 호출을 수행하므로, 그 인수가 귀납법을 적용하기 좋은 선택이 된다.
어떤 경우에는 귀납 가설(induction hypothesis)이 충분히 강하지 않다.
이 문제를 해결하려면 보통, 더 강한 귀납 가설을 제공할 수 있도록 정리(theorem) 진술(statement)을 더 일반적인 형태로 어떻게 만들지 고민해야 한다.
특히 어떤 함수가 누산기 전달 버전과 동등함을 증명하려면, 임의의 초기 누산기 값과 원래 함수의 최종 결과를 연결하는 정리 진술이 필요하다.

# 안전한 배열 인덱스(Safe Array Indices)
%%%
tag := none
%%%

타입 {anchorTerm names}`Fin n`은 {anchorName names}`n`보다 엄격하게 작은 자연수를 나타낸다.
{anchorName names}`Fin`은 “finite”의 줄임말이다.
서브타입(subtype)과 마찬가지로 {anchorTerm names}`Fin n`은 {anchorName names}`Nat`와, 그 {anchorName names}`Nat`가 {anchorName names}`n`보다 작다는 증명을 담는 구조체(structure)다.
타입 {anchorTerm names}`Fin 0`에는 값이 없다.

{anchorName names}`arr`가 {anchorTerm names}`Array α`라면, {anchorTerm names}`Fin arr.size`는 언제나 {anchorName names}`arr`에 사용할 수 있는 적절한 인덱스를 담고 있다.

Lean은 {anchorName names}`Fin`에 대해 유용한 대부분의 숫자 타입 클래스 인스턴스를 제공한다.
{anchorName names}`Fin`에 대한 {anchorName names}`OfNat` 인스턴스는, 제공된 숫자가 그 {anchorName names}`Fin`이 수용할 수 있는 범위를 넘더라도 컴파일 시점 실패 대신 모듈러 산술(modular arithmetic)을 수행한다.

# 임시 증명(Provisional Proofs)
%%%
tag := none
%%%

때로는 어떤 명제가 실제로 증명되지 않았더라도, 마치 증명된 것처럼 잠시 가정하는 것이 유용할 수 있다.
이는 어떤 명제에 대한 증명이 다른 증명에서의 rewrite, 배열 접근의 안전성 확인, 또는 재귀 호출이 원래 인수보다 더 작은 값에 대해 이루어진다는 사실을 보이는 일 같은 작업에 적합한지 점검할 때 유용하다.
증명에 시간을 들였는데 나중에 보니 다른 형태의 증명이 더 유용했음을 깨닫는 것은 매우 답답한 일이다.

{anchorTerm names}`sorry` 전술은 Lean이 어떤 진술을 실제 증명인 것처럼 잠정적으로 받아들이게 한다.
이는 C#에서 {CSharp}`NotImplementedException`을 던지는 stub 메서드(method)에 비유할 수 있다.
{anchorTerm names}`sorry`에 의존하는 모든 증명에는 Lean 경고(warning)가 남는다.

주의하라.
{anchorTerm names}`sorry` 전술은 거짓 명제를 포함해 _어떤_ 명제든 증명할 수 있다.
예를 들어 {anchorTerm names}`3 < 2`를 증명해 버리면 범위를 벗어난 배열 접근(out-of-bounds access)이 실행 시간까지 살아남아, 프로그램을 예기치 않게 충돌(crash)시킬 수 있다.
개발 중에는 {anchorTerm names}`sorry`가 편리하지만, 그것을 코드에 남겨 두는 것은 위험하다.

# 종료성 증명(Proving Termination)
%%%
tag := none
%%%

재귀 함수(recursive function)가 구조적 재귀(structural recursion)를 사용하지 않으면, Lean은 그 종료성(termination)을 자동으로 판단할 수 없다.
이런 상황에서는 함수를 그냥 {kw}`partial`로 표시할 수도 있다.
하지만 함수가 종료한다는 증명(proof)을 제공하는 것도 가능하다.

부분 함수(partial function)에는 중요한 단점이 있다. 타입 검사(type checking)나 증명 중에 그 정의를 전개(unfold)할 수 없다는 점이다.
즉, 상호작용 정리 증명기(interactive theorem prover)로서의 Lean의 장점을 부분 함수에는 적용할 수 없다.
또한 종료해야 하는 함수가 실제로 항상 종료함을 보이면 잠재적 버그의 원천(source)을 하나 더 제거하는 셈이 된다.

함수 끝에 붙일 수 있는 {kw}`termination_by` 절(clause)은 재귀 함수가 종료하는 이유를 지정하는 데 사용된다.
이 절은 함수의 인수를, 각 재귀 호출마다 더 작아질 것으로 기대되는 식(expression)으로 대응시킨다.
감소할 수 있는 식의 예로는 배열 크기와 점점 커지는 배열 인덱스의 차이, 각 재귀 호출 때마다 절반으로 줄어드는 리스트의 길이, 혹은 두 리스트의 쌍(pair)처럼 정확히 하나만 줄어드는 구조를 들 수 있다.

Lean에는 어떤 식이 호출마다 줄어드는지를 자동으로 판단해 주는 증명 자동화(proof automation)가 들어 있지만, 흥미로운 프로그램 상당수는 수동 증명(manual proof)을 요구한다.
이 증명은 값(value)보다 증명(proof)을 지역적으로 제공하기 위해 의도된 {kw}`let`의 변형인 {kw}`have`로 제공할 수 있다.

재귀 함수를 작성하는 좋은 방법은 우선 {kw}`partial`로 선언하고, 테스트(testing)로 올바른 답을 반환하는지 디버깅(debugging)하는 것이다.
그다음 {kw}`partial`을 제거하고 {kw}`termination_by` 절로 바꾼다.
Lean은 증명이 필요한 각 재귀 호출에 오류 하이라이트를 표시하고, 그 안에는 증명해야 할 명제가 담겨 있다.
이 명제들을 각각 {kw}`have`로 옮기고, 우선 그 증명을 {anchorTerm names}`sorry`로 둘 수 있다.
Lean이 프로그램을 받아들이고 여전히 테스트를 통과한다면, 마지막 단계는 실제로 그 정리들을 증명해 Lean이 프로그램을 받아들이게 만드는 것이다.
이 접근법은 버그가 있는 프로그램의 종료성을 증명하느라 시간을 낭비하는 일을 막아 준다.
