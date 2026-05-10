import VersoManual
import FPLean.Examples


open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples/second-lake/greeting"
set_option verso.exampleModule "Main"

#doc (Manual) "프로젝트 시작하기" =>
%%%
tag := "starting-a-project"
%%%

Lean으로 작성한 프로그램이 더 본격적(serious)이 될수록, 실행 파일(executable)을 산출하는 사전 컴파일(ahead-of-time compilation) 기반 워크플로(workflow)가 더 매력적이 된다.
다른 언어와 마찬가지로 Lean에도 여러 파일로 이루어진 패키지(package)를 빌드하고 의존성(dependency)을 관리하는 도구가 있다.
Lean의 표준 빌드 도구(build tool)는 Lake이며, 이는 “Lean Make”의 줄임말이다.
Lake는 보통 TOML 파일을 사용해 설정되며, 이 파일은 의존성을 선언적(declarative)으로 명시하고 무엇을 빌드할지 설명한다.
고급 사용 사례(advanced use case)에서는 Lake를 Lean 자체로 설정할 수도 있다.

# 첫 단계
%%%
tag := "lake-new"
%%%


Lake를 사용하는 프로젝트를 시작하려면, 아직 {lit}`greeting`이라는 파일이나 디렉터리가 없는 디렉터리에서 {command lake "first-lake"}`lake new greeting` 명령을 사용하라.
이 명령은 {lit}`greeting`이라는 디렉터리를 만들고, 그 안에 다음 파일들을 생성한다.

 * {lit}`Main.lean`은 Lean 컴파일러가 {lit}`main` 액션을 찾는 파일이다.
 * {lit}`Greeting.lean`과 {lit}`Greeting/Basic.lean`은 이 프로그램을 지원하는 라이브러리(support library)의 뼈대(scaffolding)이다.
 * {lit}`lakefile.toml`은 {lit}`lake`가 애플리케이션(application)을 빌드하는 데 필요한 설정(configuration)을 담고 있다.
 * {lit}`lean-toolchain`은 이 프로젝트에 사용되는 특정 Lean 버전(version)을 식별하는 정보를 담고 있다.

또한 {lit}`lake new`는 프로젝트를 Git 저장소(repository)로 초기화하고, 중간 빌드 산출물(intermediate build product)을 무시하도록 {lit}`.gitignore` 파일을 설정한다.
일반적으로 애플리케이션 로직(application logic)의 대부분은 프로그램용 라이브러리들의 모음에 들어가고, {lit}`Main.lean`은 명령행 파싱(parsing)과 핵심 애플리케이션 로직의 실행 같은 일을 담당하는 얇은 래퍼(wrapper)를 담는다.
이미 존재하는 디렉터리에서 프로젝트를 만들려면 {lit}`lake new` 대신 {lit}`lake init`을 실행하라.

기본적으로 라이브러리 파일 {lit}`Greeting/Basic.lean`에는 정의 하나가 들어 있다.
```file lake "first-lake/greeting/Greeting/Basic.lean" "Greeting/Basic.lean"
def hello := "world"
```

라이브러리 파일 {lit}`Greeting.lean`은 {lit}`Greeting/Basic.lean`을 import한다.
```file lake "first-lake/greeting/Greeting.lean" "Greeting.lean"
-- 이 모듈(module)은 `Greeting` 라이브러리(library)의 루트(root) 역할을 합니다.
-- 라이브러리의 일부로 빌드되어야 하는 모듈(module)을 여기에서 import 하세요.
import Greeting.Basic
```

이는 {lit}`Greeting/Basic.lean`에서 정의된 모든 것이 {lit}`Greeting.lean`을 import하는 파일에서도 사용 가능하다는 뜻이다.
{kw}`import` 문에서는 점(dot)을 디스크의 디렉터리(directory)로 해석한다.

실행 파일 소스(executable source)인 {lit}`Main.lean`에는 다음이 들어 있다.
```file lake "first-lake/greeting/Main.lean" "Main.lean"
import Greeting

def main : IO Unit :=
  IO.println s!"Hello, {hello}!"
```

{lit}`Main.lean`이 {lit}`Greeting.lean`을 import하고, {lit}`Greeting.lean`이 {lit}`Greeting/Basic.lean`을 import하므로, {lit}`hello` 정의는 {lit}`main`에서 사용할 수 있다.

패키지를 빌드하려면 {command lake "first-lake/greeting"}`lake build` 명령을 실행하라.
여러 빌드 명령(build command)이 스크롤된 뒤, 결과 바이너리(binary)는 {lit}`.lake/build/bin`에 놓인다.
{command lake "first-lake/greeting"}`./.lake/build/bin/greeting`을 실행하면 {commandOut lake}`./.lake/build/bin/greeting`가 나온다.
바이너리를 직접 실행하는 대신, 필요하다면 먼저 빌드한 뒤 실행하는 {lit}`lake exe` 명령을 사용할 수도 있다.
{command lake "first-lake/greeting"}`lake exe greeting`을 실행해도 역시 {commandOut lake}`lake exe greeting`가 나온다.


# Lake 파일
%%%
tag := "lakefiles"
%%%

{lit}`lakefile.toml`은 배포(distribution)를 위한 일관된 Lean 코드 모음이며 {lit}`npm`, {lit}`nuget` 패키지나 Rust crate와 비슷한 _패키지(package)_ 를 기술한다.
하나의 패키지에는 임의의 수의 라이브러리나 실행 파일이 들어 있을 수 있다.
Lake 설정에서 사용할 수 있는 옵션(option)은 [Lake 문서](https://lean-lang.org/doc/reference/latest/find/?domain=Verso.Genre.Manual.section&name=lake-config-toml)에 설명되어 있다.
생성된 {lit}`lakefile.toml`에는 다음이 들어 있다.
```file lake "first-lake/greeting/lakefile.toml" "lakefile.toml"
name = "greeting"
version = "0.1.0"
defaultTargets = ["greeting"]

[[lean_lib]]
name = "Greeting"

[[lean_exe]]
name = "greeting"
root = "Main"
```


이 초기 Lake 설정은 세 항목(item)으로 이루어진다.
 * 파일 맨 위의 _패키지(package)_ 설정,
 * {lit}`Greeting`이라는 이름의 _라이브러리(library)_ 선언, 그리고
 * {lit}`greeting`이라는 이름의 _실행 파일(executable)_ 이다.

각 Lake 설정 파일에는 정확히 하나의 패키지가 있지만, 의존성, 라이브러리, 실행 파일은 얼마든지 들어갈 수 있다.
관례(convention)상 패키지와 실행 파일 이름은 소문자로 시작하고, 라이브러리 이름은 대문자로 시작한다.
의존성은 다른 Lean 패키지(로컬이든 원격 Git 저장소(remote Git repository)에서 오든)를 선언하는 항목이다.
Lake 설정 파일의 각 항목은 소스 파일 위치(source file location), 모듈 계층(module hierarchy), 컴파일러 플래그(compiler flag) 같은 것을 설정할 수 있게 한다.
하지만 일반적으로 기본값(default)은 합리적이다.
Lean 형식(format)으로 작성된 Lake 설정 파일에는 추가로 _외부 라이브러리(external library)_ , 즉 결과 실행 파일에 정적으로 링크(statically link)될 비-Lean 라이브러리, _커스텀 타깃(custom target)_ , 즉 라이브러리/실행 파일 분류로는 자연스럽게 들어가지 않는 빌드 타깃, 그리고 _스크립트(script)_ 도 담을 수 있다.
스크립트는 본질적으로 {moduleName}`IO` 액션({moduleName}`main`과 비슷함)이지만, 패키지 설정에 대한 메타데이터(metadata)에도 접근할 수 있다.

라이브러리, 실행 파일, 커스텀 타깃은 모두 _타깃(target)_ 이라고 부른다.
기본적으로 {lit}`lake build`는 {lit}`defaultTargets` 목록에 지정된 타깃을 빌드한다.
기본 타깃이 아닌 타깃을 빌드하려면, {lit}`lake build` 뒤에 그 타깃의 이름을 인수로 지정하라.

# 라이브러리와 import
%%%
tag := "libraries-and-imports"
%%%

Lean 라이브러리는 이름을 import할 수 있는 계층적(hierarchical) 소스 파일 모음으로 이루어지며, 이 소스 파일들을 _모듈(module)_ 이라고 부른다.
기본적으로 라이브러리에는 그 이름과 일치하는 루트 파일(root file) 하나가 있다.
이 경우 라이브러리 {lit}`Greeting`의 루트 파일은 {lit}`Greeting.lean`이다.
{lit}`Main.lean`의 첫 줄인 {moduleTerm}`import Greeting`은 {lit}`Greeting.lean`의 내용을 {lit}`Main.lean`에서 사용할 수 있게 만든다.

라이브러리에 추가 모듈 파일(additional module file)을 더하려면 {lit}`Greeting`이라는 디렉터리를 만들고 그 안에 파일을 넣으면 된다.
이 이름들은 디렉터리 구분자(separator)를 점(dot)으로 바꾸어 import할 수 있다.
예를 들어 다음 내용을 가진 {lit}`Greeting/Smile.lean` 파일을 만들면,
```file lake "second-lake/greeting/Greeting/Smile.lean" "Greeting/Smile.lean"
def Expression.happy : String := "a big smile"
```

{lit}`Main.lean`은 이 정의를 다음처럼 사용할 수 있다.
```file lake "second-lake/greeting/Main.lean" "Main.lean"
import Greeting
import Greeting.Smile

open Expression

def main : IO Unit :=
  IO.println s!"Hello, {hello}, with {happy}!"
```


모듈 이름 계층(module name hierarchy)과 네임스페이스(namespace) 계층은 서로 결합되어 있지 않다.
Lean에서 모듈은 코드 배포(code distribution)의 단위이고, 네임스페이스는 코드 조직(code organization)의 단위다.
즉, 모듈 {lit}`Greeting.Smile`에서 정의된 이름이 자동으로 해당 네임스페이스 {lit}`Greeting.Smile` 안에 들어가는 것은 아니다.
특히 {moduleName (module:=Greeting.Smile) (show:=happy)}`Expression.happy`는 {lit}`Expression` 네임스페이스 안에 있다.
모듈은 원하는 어떤 네임스페이스에든 이름을 둘 수 있고, 이를 import하는 코드는 그 네임스페이스를 {kw}`open`할 수도 있고 하지 않을 수도 있다.
{kw}`import`는 소스 파일의 내용을 사용할 수 있게 만드는 데 쓰이고, {kw}`open`은 현재 문맥(context)에서 접두사(prefix) 없이 네임스페이스의 이름을 사용할 수 있게 만든다.

{moduleTerm}`open Expression` 줄은 {moduleName (module:=Greeting.Smile)}`Expression.happy`라는 이름에 {moduleName}`main`에서 {moduleName}`happy`라는 이름으로 접근할 수 있게 만든다.
네임스페이스는 _선택적으로(selectively)_ 열 수도 있어, 일부 이름만 명시적 접두사 없이 사용할 수 있게 만들 수 있다.
이는 원하는 이름을 괄호 안에 적어서 한다.
예를 들어 {moduleTerm (module:=Aux)}`Nat.toFloat`는 자연수(natural number)를 {moduleTerm (module:=Aux)}`Float`로 변환한다.
이는 {moduleTerm (module:=Aux)}`open Nat (toFloat)`를 사용해 {moduleName (module:=Aux)}`toFloat`라는 이름으로 사용할 수 있다.
