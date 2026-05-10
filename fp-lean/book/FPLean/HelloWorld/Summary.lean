import VersoManual
import FPLean.Examples


open Verso.Genre Manual
open Verso Code External


open FPLean


set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.HelloWorld"

#doc (Manual) "요약" =>
%%%
tag := "hello-world-summary"
%%%

# 평가와 실행
%%%
tag := none
%%%

부수 효과(side effect)는 파일 읽기, 예외(exception) 던지기, 산업용 기계 작동시키기처럼 수학적 식의 평가를 넘어서는 프로그램 실행(program execution)의 측면을 말한다.
대부분의 언어는 평가 중에 부수 효과가 발생하도록 허용하지만, Lean은 그렇지 않다.
대신 Lean에는 부수 효과를 사용하는 프로그램의 _설명(description)_ 을 나타내는 {moduleName}`IO`라는 타입(type)이 있다.
이 설명들은 언어의 실행 시간 시스템(run-time system)에 의해 실행되며, 이 시스템은 특정 계산을 수행하기 위해 Lean 식 평가기(expression evaluator)를 호출한다.
타입 {moduleTerm}`IO α`의 값은 _{moduleName}`IO` 액션(action)_ 이라고 부른다.
가장 단순한 것은 {moduleName}`pure`인데, 이는 자신의 인수를 돌려주며 실제 부수 효과는 전혀 없다.

{moduleName}`IO` 액션은 세계 전체를 인수(argument)로 받아, 부수 효과가 발생한 새로운 세계와 함께 값을 돌려주는 함수(function)로 이해할 수도 있다.
내부적으로 {moduleName}`IO` 라이브러리는 세계가 결코 복제되거나, 생성되거나, 파괴되지 않도록 보장한다.
이 부수 효과 모델은 실제로 구현할 수는 없는데, 우주 전체가 메모리에 들어가기에는 너무 크기 때문이다.
대신 실제 세계는 프로그램 안을 돌아다니는 토큰(token)으로 표현할 수 있다.

프로그램이 시작되면 {moduleName}`IO` 액션 {anchorName MainTypes}`main`이 실행된다.
{anchorName MainTypes}`main`은 세 가지 타입 가운데 하나를 가질 수 있다.
 * {anchorTerm MainTypes}`main : IO Unit`은 명령행 인수(command-line argument)를 읽을 수 없고 언제나 종료 코드(exit code) {anchorTerm MainTypes}`0`을 반환하는 단순 프로그램에 사용되고,
 * {anchorTerm MainTypes}`main : IO UInt32`는 인수 없이 실행되지만 성공(success) 또는 실패(failure)를 신호할 수 있는 프로그램에 사용되며,
 * {anchorTerm MainTypes}`main : List String → IO UInt32`는 명령행 인수를 받고 성공 또는 실패를 신호하는 프로그램에 사용된다.


# {lit}`do` 표기법
%%%
tag := none
%%%

Lean 표준 라이브러리(standard library)는 파일 읽기/쓰기와 표준 입력/표준 출력 상호작용 같은 효과(effect)를 나타내는 기본 {moduleName}`IO` 액션 여러 개를 제공한다.
이 기본 {moduleName}`IO` 액션들은 부수 효과가 있는 프로그램의 설명을 쓰기 위한 내장 도메인 특화 언어(domain-specific language)인 {kw}`do` 표기법(notation)을 사용해 더 큰 {moduleName}`IO` 액션으로 합성(composition)된다.
{kw}`do` 식(expression)은 _문장(statement)_ 의 나열을 포함하며, 각 문장은 다음 가운데 하나일 수 있다.
 * {moduleName}`IO` 액션을 나타내는 식,
 * {kw}`let`과 {lit}`:=`를 사용하는 일반 지역 정의(local definition)로서, 정의된 이름이 주어진 식의 값을 가리키는 경우, 또는
 * {kw}`let`과 {lit}`←`를 사용하는 지역 정의로서, 정의된 이름이 주어진 식의 값을 _실행한 결과_ 를 가리키는 경우.

{kw}`do`로 작성된 {moduleName}`IO` 액션은 한 번에 한 문장씩 실행된다.

또한 {kw}`do` 바로 아래에 오는 {kw}`if` 및 {kw}`match` 식은 각 분기(branch) 안에 자기 자신의 {kw}`do`가 암묵적으로 있다고 간주된다.
{kw}`do` 식 안에서 _중첩 액션(nested action)_ 은 괄호 바로 아래에 왼쪽 화살표가 오는 식을 말한다.
Lean 컴파일러는 이를 가장 가까운 바깥 {kw}`do`로 암묵적으로 끌어올리고(lift), 고유한 이름(unique name)을 붙인다.
그다음 이 고유한 이름이 원래 중첩 액션이 있던 자리를 대체한다.


# 프로그램 컴파일과 실행
%%%
tag := none
%%%

{moduleName}`main` 정의를 가진 단일 파일(single file)로 이루어진 Lean 프로그램은 {lit}`lean --run FILE`을 사용해 실행할 수 있다.
이는 단순한 프로그램을 빠르게 시작하는 좋은 방법이 될 수 있지만, 대부분의 프로그램은 결국 여러 파일(multiple file)로 구성된 프로젝트(project)로 발전하며, 실행 전에 컴파일되어야 한다.

Lean 프로젝트는 _패키지(package)_ 로 조직되는데, 이는 의존성(dependency) 정보와 빌드 설정(build configuration)과 함께 라이브러리(library)와 실행 파일(executable)을 모아 둔 것이다.
패키지는 Lean 빌드 도구인 Lake를 사용해 기술한다.
새 디렉터리에서 Lake 패키지를 만들려면 {lit}`lake new`를 사용하고, 현재 디렉터리에서 만들려면 {lit}`lake init`을 사용한다.
Lake 패키지 설정(package configuration) 역시 또 하나의 도메인 특화 언어다.
프로젝트를 빌드하려면 {lit}`lake build`를 사용한다.

# 부분성
%%%
tag := none
%%%

식 평가(expression evaluation)의 수학적 모델을 따른다는 것의 한 결과는, 모든 식(expression)이 반드시 값을 가져야 한다는 점이다.
이는 데이터형(datatype)의 모든 생성자(constructor)를 다루지 못하는 불완전한 패턴 매치(incomplete pattern match)와 무한 루프(infinite loop)에 빠질 수 있는 프로그램을 모두 배제한다.
Lean은 모든 {kw}`match` 식이 모든 경우를 다루도록 보장하고, 모든 재귀 함수(recursive function)가 구조적 재귀(structural recursion)이거나 종료성(termination)에 대한 명시적 증명(proof)을 갖도록 요구한다.

하지만 일부 실제 프로그램은 POSIX 스트림(stream)처럼 잠재적으로 무한한 데이터(infinite data)를 다루기 때문에, 무한히 반복할 가능성이 필요하다.
Lean은 이를 위한 탈출구(escape hatch)를 제공한다. 정의에 {kw}`partial` 표시가 붙은 함수는 종료할 필요가 없다.
하지만 대가가 따른다.
타입(type)은 Lean 언어의 일급(first-class) 구성 요소이므로, 함수가 타입을 반환할 수 있다.
그러나 부분 함수(partial function)는 타입 검사(type checking) 중에 평가되지 않는다. 함수 안의 무한 루프가 타입 검사기를 무한 루프에 빠뜨릴 수 있기 때문이다.
또한 수학적 증명은 부분 함수의 정의를 들여다볼 수 없으므로, 부분 함수를 사용하는 프로그램은 형식적 증명(formal proof)에 훨씬 덜 적합하다.
