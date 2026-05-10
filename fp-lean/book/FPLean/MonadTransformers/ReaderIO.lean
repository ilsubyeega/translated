import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "DirTree"

#doc (Manual) "IO와 Reader 결합하기" =>
%%%
tag := "io-reader"
%%%

리더 모나드(reader monad)가 유용한 경우 가운데 하나는, 애플리케이션(application)의 “현재 설정(current configuration)” 같은 것이 많은 재귀 호출(recursive call)을 거쳐 아래로 전달될 때다.
이런 프로그램의 한 예가 {lit}`tree`인데, 이는 현재 디렉터리(directory)와 그 하위 디렉터리들의 파일을 재귀적으로 출력하면서, 트리 구조(tree structure)를 문자(character)로 표시한다.
이 장에서 사용할 {lit}`tree` 버전은 북미 서해안을 장식하는 장대한 Douglas Fir 나무의 이름을 따서 {lit}`doug`라고 부르며, 디렉터리 구조를 표시할 때 유니코드 상자 그리기 문자(box-drawing character)나 그 ASCII 대응물을 선택할 수 있게 한다.

예를 들어 다음 명령(command)들은 {lit}`doug-demo`라는 디렉터리 안에 디렉터리 구조와 몇 개의 빈 파일(empty file)을 만든다.
```commands doug "doug-demo"
$$ cd doug-demo
$ mkdir -p a/b/c
$ mkdir -p a/d
$ mkdir -p a/e/f
$ touch a/b/hello
$ touch a/d/another-file
$ touch a/e/still-another-file-again
```
그 뒤 {lit}`doug`를 실행하면 다음과 같은 결과가 나온다.
```commands doug "doug-demo"
$ doug
├── doug-demo/
│   ├── a/
│   │   ├── b/
│   │   │   ├── c/
│   │   │   ├── hello
│   │   ├── d/
│   │   │   ├── another-file
│   │   ├── e/
│   │   │   ├── f/
│   │   │   ├── still-another-file-again
```

# 구현(implementation)
%%%
tag := "reader-io-implementation"
%%%

내부적으로 {lit}`doug`는 디렉터리 구조를 재귀적으로 순회(traverse)하면서 설정 값을 아래로 전달한다.
이 설정(configuration)은 두 개의 필드(field)를 가진다. {anchorName Config}`useASCII`는 구조를 표시할 때 유니코드 상자 그리기 문자를 쓸지, 아니면 ASCII 수직선과 대시 문자를 쓸지를 결정하고, {anchorName Config}`currentPrefix`는 출력(output)의 각 줄 앞에 붙일 문자열(string)을 담는다.
현재 디렉터리가 더 깊어질수록 이 접두사(prefix) 문자열은 디렉터리 안에 있다는 표시를 차곡차곡 쌓아 간다.
설정은 구조체(structure)다.

```anchor Config
structure Config where
  useASCII : Bool := false
  currentPrefix : String := ""
```
이 구조체는 두 필드 모두에 대한 기본 정의(default definition)를 가진다.
기본 {anchorName Config}`Config`는 접두사가 없는 유니코드 표시를 사용한다.

:::paragraph
{lit}`doug`를 호출하는 사용자는 명령행 인수(command-line argument)를 제공할 수 있어야 한다.
사용법(usage) 정보는 다음과 같다.

```anchor usage
def usage : String :=
  "Usage: doug [--ascii]
Options:
\t--ascii\tUse ASCII characters to display the directory structure"
```
이에 따라 명령행 인수 목록(list)을 검사해 설정을 만들 수 있다.

```anchor configFromArgs
def configFromArgs : List String → Option Config
  | [] => some {} -- both fields default
  | ["--ascii"] => some {useASCII := true}
  | _ => none
```
:::

{anchorName OldMain}`main` 함수는 {anchorName OldMain}`dirTree`라는 내부 작업자(worker)를 감싸는 래퍼(wrapper)다. {anchorName OldMain}`dirTree`는 설정을 사용해 디렉터리 내용을 보여 준다.
{anchorName OldMain}`main`은 {anchorName OldMain}`dirTree`를 호출하기 전에 명령행 인수를 처리할 책임이 있다.
또한 운영체제(operating system)에 적절한 종료 코드(exit code)를 반환해야 한다.

```anchor OldMain
def main (args : List String) : IO UInt32 := do
  match configFromArgs args with
  | some config =>
    dirTree config (← IO.currentDir)
    pure 0
  | none =>
    IO.eprintln s!"Didn't understand argument(s) {" ".separate args}\n"
    IO.eprintln usage
    pure 1
```
{anchorName OldMain}`IO.eprintln`은 표준 오류(standard error)로 출력하는 {anchorName OldShowFile}`IO.println` 버전이다.

모든 경로(path)가 디렉터리 트리에 표시되어야 하는 것은 아니다.
특히 {lit}`.` 또는 {lit}`..`라는 이름의 파일은 실제 파일 그 자체라기보다 탐색(navigation)을 위한 기능이므로 건너뛰어야 한다.
표시해야 하는 파일들 가운데는 보통 파일(ordinary file)과 디렉터리라는 두 종류가 있다.

```anchor Entry
inductive Entry where
  | file : String → Entry
  | dir : String → Entry
```
어떤 파일을 보여 주어야 하는지, 그리고 그것이 어떤 종류의 항목(entry)인지 판정하기 위해 {lit}`doug`는 {anchorName toEntry}`toEntry`를 사용한다.

```anchor toEntry
def toEntry (path : System.FilePath) : IO (Option Entry) := do
  match path.components.getLast? with
  | none => pure (some (.dir ""))
  | some "." | some ".." => pure none
  | some name =>
    pure (some (if (← path.isDir) then .dir name else .file name))
```
{anchorName names}`System.FilePath.components`는 경로를 디렉터리 구분자(separator)에서 나누어 경로 구성요소(path component)의 리스트로 바꾼다.
마지막 구성요소가 없으면 그 경로는 루트 디렉터리(root directory)다.
마지막 구성요소가 특별한 탐색 파일({lit}`.` 또는 {lit}`..`})이면 그 파일은 제외되어야 한다.
그 밖의 경우에는 디렉터리와 파일을 соответств하는 생성자에 감싼다.

Lean의 논리(logic)는 디렉터리 트리가 유한(finite)하다는 것을 알 방법이 없다.
실제로 어떤 시스템은 순환(circular) 디렉터리 구조를 만들 수 있게 허용한다.
따라서 {anchorName OldDirTree}`dirTree`는 {kw}`partial`로 선언된다.

```anchor OldDirTree
partial def dirTree (cfg : Config) (path : System.FilePath) : IO Unit := do
  match ← toEntry path with
  | none => pure ()
  | some (.file name) => showFileName cfg name
  | some (.dir name) =>
    showDirName cfg name
    let contents ← path.readDir
    let newConfig := cfg.inDirectory
    doList (contents.qsort dirLT).toList fun d =>
      dirTree newConfig d.path
```
{anchorName OldDirTree}`toEntry` 호출은 {ref "nested-actions"}[중첩 액션(nested action)]이다. 괄호(parenthesis)는 화살표가 다른 의미를 가질 수 없는 자리, 예를 들어 {kw}`match`에서는 생략 가능하다.
파일 이름이 트리 안의 항목과 대응하지 않으면(예를 들어 {lit}`..`인 경우) {anchorName OldDirTree}`dirTree`는 아무 일도 하지 않는다.
파일 이름이 일반 파일을 가리키면 {anchorName OldDirTree}`dirTree`는 현재 설정으로 그것을 표시하는 보조 함수(helper)를 호출한다.
파일 이름이 디렉터리를 가리키면, 먼저 보조 함수로 그 디렉터리를 표시한 뒤, 새로운 디렉터리에 들어갔다는 점을 반영하도록 접두사를 확장한 새 설정(new configuration)에서 그 내용(contents)을 재귀적으로 표시한다.
디렉터리 내용은 출력(output)을 결정적(deterministic)으로 만들기 위해 {anchorName compareEntries'}`dirLT`에 따라 정렬된다.
```anchor compareEntries'
def dirLT (e1 : IO.FS.DirEntry) (e2 : IO.FS.DirEntry) : Bool :=
  e1.fileName < e2.fileName
```

파일과 디렉터리 이름을 보여 주는 일은 {anchorName OldShowFile}`showFileName`과 {anchorName OldShowFile}`showDirName`으로 수행된다.

```anchor OldShowFile
def showFileName (cfg : Config) (file : String) : IO Unit := do
  IO.println (cfg.fileName file)

def showDirName (cfg : Config) (dir : String) : IO Unit := do
  IO.println (cfg.dirName dir)
```
이 두 보조 함수는 모두 ASCII 대 유니코드 설정을 고려하는 {anchorName filenames}`Config`의 함수들에게 작업을 위임한다.

```anchor filenames
def Config.preFile (cfg : Config) :=
  if cfg.useASCII then "|--" else "├──"

def Config.preDir (cfg : Config) :=
  if cfg.useASCII then "|  " else "│  "

def Config.fileName (cfg : Config) (file : String) : String :=
  s!"{cfg.currentPrefix}{cfg.preFile} {file}"

def Config.dirName (cfg : Config) (dir : String) : String :=
  s!"{cfg.currentPrefix}{cfg.preFile} {dir}/"
```
마찬가지로 {anchorName inDirectory}`Config.inDirectory`는 디렉터리 표시를 접두사에 덧붙인다.

```anchor inDirectory
def Config.inDirectory (cfg : Config) : Config :=
  {cfg with currentPrefix := cfg.preDir ++ " " ++ cfg.currentPrefix}
```

IO 액션(action)을 디렉터리 내용 리스트 전체에 반복 적용하는 일은 {anchorName doList}`doList`를 사용해 이뤄진다.
{anchorName doList}`doList`는 리스트에 있는 모든 액션을 수행하지만, 어떤 액션의 반환값(return value)에 따라 제어 흐름(control flow)을 바꾸지는 않는다. 따라서 {anchorName ConfigIO}`Monad`의 모든 힘이 필요하지 않으며, 임의의 {anchorName doList}`Applicative`에서 동작할 수 있다.

```anchor doList
def doList [Applicative f] : List α → (α → f Unit) → f Unit
  | [], _ => pure ()
  | x :: xs, action =>
    action x *>
    doList xs action
```


# 사용자 정의 모나드(custom monad) 사용하기
%%%
tag := "reader-io-custom-monad"
%%%

이 {lit}`doug` 구현은 동작하지만, 설정을 손으로 전달하는 것은 장황하고 오류가 생기기 쉽다.
예를 들어 잘못된 설정을 아래로 전달해도 타입 시스템(type system)은 이를 잡아내지 못한다.
리더 효과(reader effect)를 사용하면 수동으로 덮어쓰지 않는 한 모든 재귀 호출에 같은 설정이 전달되도록 보장할 수 있고, 코드를 덜 장황하게 만드는 데도 도움이 된다.

{anchorName ConfigIO}`Config`를 읽는 리더이기도 한 {anchorName ConfigIO}`IO` 버전을 만들려면, 먼저 {ref "custom-environments"}[평가기 예제]의 방법을 따라 타입과 그 {anchorName ConfigIO}`Monad` 인스턴스를 정의한다.

```anchor ConfigIO
def ConfigIO (α : Type) : Type :=
  Config → IO α

instance : Monad ConfigIO where
  pure x := fun _ => pure x
  bind result next := fun cfg => do
    let v ← result cfg
    next v cfg
```
이 {anchorName ConfigIO}`Monad` 인스턴스와 {anchorName Reader (module := Examples.Monads.Class)}`Reader`에 대한 인스턴스의 차이는, 이쪽은 {anchorName ConfigIO}`bind`가 반환하는 함수 본문(body)에서 {anchorName ConfigIO}`IO` 모나드 안의 {kw}`do` 표기를 사용한다는 점이다. 반면 {anchorName Reader (module := Examples.Monads.Class)}`Reader` 쪽은 {anchorName ConfigIO}`result`가 반환한 값을 곧바로 {anchorName ConfigIO}`next`에 적용한다.
{anchorName ConfigIO}`result`가 수행하는 어떤 {anchorName ConfigIO}`IO` 효과도 {anchorName ConfigIO}`next`가 호출되기 전에 일어나야 하며, 이는 {anchorName ConfigIO}`IO` 모나드의 {anchorName ConfigIO}`bind` 연산자가 보장한다.
{anchorName ConfigIO}`ConfigIO`는 우주 다형적(universe polymorphic)이지 않은데, 이는 기반이 되는 {anchorName ConfigIO}`IO` 타입 역시 우주 다형적이지 않기 때문이다.

{anchorName ConfigIO}`ConfigIO` 액션을 실행(run)하려면 설정을 제공하여 그것을 {anchorName ConfigIO}`IO` 액션으로 바꾸면 된다.

```anchor ConfigIORun
def ConfigIO.run (action : ConfigIO α) (cfg : Config) : IO α :=
  action cfg
```
이 함수는 엄밀히 말해 꼭 필요하지는 않다. 호출자가 그냥 직접 설정을 제공해도 되기 때문이다.
하지만 이 연산에 이름을 붙이면, 코드의 어느 부분이 어떤 모나드에서 실행되도록 의도되었는지 더 쉽게 볼 수 있다.

다음 단계는 현재 설정(current configuration)에 {anchorName ConfigIO}`ConfigIO`의 일부로 접근하는 수단을 정의하는 것이다.

```anchor currentConfig
def currentConfig : ConfigIO Config :=
  fun cfg => pure cfg
```
이는 {ref "custom-environments"}[평가기 예제]에 나온 {anchorName Reader (module := Examples.Monads.Class)}`read`와 똑같지만, 값을 직접 반환하지 않고 {anchorName ConfigIO}`IO`의 {anchorName ConfigIO}`pure`를 사용해 값을 돌려준다는 점이 다르다.
디렉터리에 들어가면 한 재귀 호출의 범위(scope)에서 현재 설정을 수정하므로, 설정을 덮어쓸 방법도 필요하다.

```anchor locally
def locally (change : Config → Config) (action : ConfigIO α) : ConfigIO α :=
  fun cfg => action (change cfg)
```

{lit}`doug`에서 사용하는 코드의 상당 부분은 설정을 전혀 필요로 하지 않으며, {lit}`doug`는 설정이 필요 없는 표준 라이브러리의 일반 Lean {anchorName ConfigIO}`IO` 액션도 호출한다.
일반 {anchorName ConfigIO}`IO` 액션은 설정 인수를 무시하는 {anchorName runIO}`runIO`를 사용해 실행할 수 있다.

```anchor runIO
def runIO (action : IO α) : ConfigIO α :=
  fun _ => action
```

이 구성 요소(component)들을 사용하면 {anchorName MedShowFileDir}`showFileName`과 {anchorName MedShowFileDir}`showDirName`은 설정 인수를 명시적으로 받지 않고, {anchorName ConfigIO}`ConfigIO` 모나드를 통해 암묵적으로 받도록 바꿀 수 있다.
이 함수들은 {ref "nested-actions"}[중첩 액션]을 사용해 설정을 꺼내고, 실제 {anchorName MedShowFileDir}`IO.println` 호출을 실행하기 위해 {anchorName runIO}`runIO`를 사용한다.

```anchor MedShowFileDir
def showFileName (file : String) : ConfigIO Unit := do
  runIO (IO.println ((← currentConfig).fileName file))

def showDirName (dir : String) : ConfigIO Unit := do
  runIO (IO.println ((← currentConfig).dirName dir))
```

{anchorName MedDirTree}`dirTree`의 새 버전에서는 {anchorName MedDirTree}`toEntry`와 {anchorName MedDirTree}`readDir` 호출을 {anchorName runIO}`runIO`로 감싼다.
또한 새 설정을 만들고 그 설정을 어떤 재귀 호출에 넘겨야 하는지 프로그래머가 직접 추적하게 하는 대신, {anchorName MedDirTree}`locally`를 사용해 수정된 설정이 프로그램의 작은 영역(region)에서만 자연스럽게 유효하도록 제한한다. 그 영역에서는 그 설정만이 _유일하게_ 올바른 설정이다.

```anchor MedDirTree
partial def dirTree (path : System.FilePath) : ConfigIO Unit := do
  match ← runIO (toEntry path) with
    | none => pure ()
    | some (.file name) => showFileName name
    | some (.dir name) =>
      showDirName name
      let contents ← runIO path.readDir
      locally (·.inDirectory)
        (doList (contents.qsort dirLT).toList fun d =>
          dirTree d.path)
```

새로운 {anchorName MedMain}`main` 버전은 {anchorName ConfigIORun}`ConfigIO.run`을 사용해 초기 설정(initial configuration)과 함께 {anchorName MedMain}`dirTree`를 호출한다.

```anchor MedMain
def main (args : List String) : IO UInt32 := do
    match configFromArgs args with
    | some config =>
      (dirTree (← IO.currentDir)).run config
      pure 0
    | none =>
      IO.eprintln s!"Didn't understand argument(s) {" ".separate args}\n"
      IO.eprintln usage
      pure 1
```

이 사용자 정의 모나드는 수동으로 설정을 전달하는 것에 비해 여러 장점을 가진다.

 1. 변경이 필요할 때를 제외하면, 설정이 바뀌지 않은 채 아래로 전달되도록 더 쉽게 보장할 수 있다.
 2. 설정을 계속 전달하는 관심사(concern)와 디렉터리 내용을 출력하는 관심사가 더 분명하게 분리된다.
 3. 프로그램이 커질수록 설정을 가지고는 아무 일도 하지 않고 그저 전달만 하는 중간 계층(intermediate layer)이 많아지는데, 설정 로직이 바뀌더라도 그런 계층은 다시 작성할 필요가 없다.

하지만 분명한 단점도 있다.

 1. 프로그램이 발전하면서 모나드가 더 많은 기능을 요구하게 되면, {anchorName locally}`locally`나 {anchorName currentConfig}`currentConfig` 같은 기본 연산자들을 모두 갱신해야 한다.
 2. 일반 {anchorName ConfigIO}`IO` 액션을 {anchorName runIO}`runIO`로 감싸는 것은 장황하고 프로그램의 흐름(flow)에서 주의를 빼앗는다.
 3. 모나드 인스턴스(instance)를 손으로 작성하는 것은 반복적이며, 다른 모나드에 리더 효과를 더하는 기법은 문서화와 커뮤니케이션 비용을 요구하는 설계 패턴(design pattern)이다.

_모나드 변환자(monad transformer)_ 라는 기법을 사용하면 이 모든 단점을 해결할 수 있다.
모나드 변환자는 모나드를 인수로 받아 새로운 모나드를 반환한다.
모나드 변환자는 다음으로 이루어진다.
 1. 보통 타입에서 타입으로 가는 함수로 작성되는 변환자 자체의 정의(definition)
 2. 내부 타입(inner type)이 이미 모나드라고 가정하는 {anchorName ConfigIO}`Monad` 인스턴스
 3. {anchorName runIO}`runIO`와 비슷하게, 내부 모나드(inner monad)의 액션을 변환된 모나드(transformed monad)로 “들어올리는(lift)” 연산자(operator)

# 임의의 모나드에 Reader 추가하기
%%%
tag := "ReaderT"
%%%

{anchorName ConfigIO}`IO`에 리더 효과를 추가하는 일은 {anchorName ConfigIO}`ConfigIO`에서 {anchorTerm ConfigIO}`IO α`를 함수 타입(function type)으로 감싸는 방식으로 이루어졌다.
Lean 표준 라이브러리에는 이것을 _어떤_ 다형 타입(polymorphic type)에 대해서도 할 수 있는 함수가 있으며, 이름은 {anchorName MyReaderT}`ReaderT`다.

```anchor MyReaderT
def ReaderT (ρ : Type u) (m : Type u → Type v) (α : Type u) :
    Type (max u v) :=
  ρ → m α
```
각 인수의 의미는 다음과 같다.
 * {anchorName MyReaderT}`ρ`는 리더가 접근할 수 있는 환경(environment)이다.
 * {anchorName MyReaderT}`m`은 변환되는 모나드이며, 예를 들어 {anchorName ConfigIO}`IO`가 될 수 있다.
 * {anchorName MyReaderT}`α`는 모나드 계산(monadic computation)이 반환하는 값의 타입이다.
{anchorName MyReaderT}`α`와 {anchorName MyReaderT}`ρ`는 같은 우주(universe)에 있는데, 환경을 꺼내는 연산자의 타입이 {anchorTerm MyReaderTread}`m ρ`이기 때문이다.

:::paragraph
{anchorName MyReaderT}`ReaderT`를 사용하면 {anchorName ConfigIO}`ConfigIO`는 다음과 같이 된다.

```anchor ReaderTConfigIO
abbrev ConfigIO (α : Type) : Type := ReaderT Config IO α
```
이 정의를 {kw}`abbrev`로 하는 이유는, {anchorName ReaderTConfigIO}`ReaderT`에 대해 표준 라이브러리 안에 정의된 유용한 기능이 많고, 축약 불가능한(non-reducible) 정의를 사용하면 그것들이 가려지기 때문이다.
이 기능들이 {anchorName ConfigIO}`ConfigIO`에서도 직접 잘 작동하도록 책임지는 대신, {anchorName ReaderTConfigIO}`ConfigIO`가 그냥 {anchorTerm ReaderTConfigIO}`ReaderT Config IO`와 동일하게 동작하게 두는 편이 더 쉽다.
:::

:::paragraph
손으로 작성한 {anchorName currentConfig}`currentConfig`는 리더에서 환경을 꺼내는 역할을 했다.
이 효과(effect)는 {anchorName MyReaderTread}`ReaderT`의 모든 사용에 대해 일반적인 형태로 정의할 수 있으며, 이름은 {anchorName MonadReader}`read`다.

```anchor MyReaderTread
def read [Monad m] : ReaderT ρ m ρ :=
   fun env => pure env
```
하지만 리더 효과를 제공하는 모든 모나드가 {anchorName MyReaderT}`ReaderT`로 만들어지는 것은 아니다.
타입 클래스 {anchorName MonadReader}`MonadReader`는 어떤 모나드든 {anchorName MonadReader}`read` 연산자를 제공할 수 있게 한다.

```anchor MonadReader
class MonadReader (ρ : outParam (Type u)) (m : Type u → Type v) :
    Type (max (u + 1) v) where
  read : m ρ

instance [Monad m] : MonadReader ρ (ReaderT ρ m) where
  read := fun env => pure env

export MonadReader (read)
```
타입 {anchorName MonadReader}`ρ`는 출력 매개변수(output parameter)다. 주어진 모나드는 보통 하나의 환경 타입만 리더를 통해 제공하므로, 모나드가 알려졌을 때 그 환경을 자동으로 선택하면 프로그램을 더 편하게 작성할 수 있기 때문이다.
:::

{anchorName MyReaderT}`ReaderT`에 대한 {anchorName ConfigIO}`Monad` 인스턴스는 본질적으로 {anchorName ConfigIO}`ConfigIO`에 대한 {anchorName ConfigIO}`Monad` 인스턴스와 같지만, {anchorName ConfigIO}`IO`가 임의의 모나드 인수 {anchorName MonadMyReaderT}`m`으로 대체되어 있다.

```anchor MonadMyReaderT
instance [Monad m] : Monad (ReaderT ρ m) where
  pure x := fun _ => pure x
  bind result next := fun env => do
    let v ← result env
    next v env
```

다음 단계는 {anchorName runIO}`runIO`의 사용을 없애는 것이다.
Lean은 모나드 타입(monad type)이 맞지 않는 것을 만나면, 실제 모나드를 기대한 모나드로 바꾸기 위해 {anchorName MyMonadLift}`MonadLift`라는 타입 클래스를 자동으로 사용하려고 시도한다.
이 과정은 강제 변환(coercion)을 사용하는 것과 비슷하다.
{anchorName MyMonadLift}`MonadLift`는 다음처럼 정의된다.

```anchor MyMonadLift
class MonadLift (m : Type u → Type v) (n : Type u → Type w) where
  monadLift : {α : Type u} → m α → n α
```
메서드 {anchorName MyMonadLift}`monadLift`는 모나드 {anchorName MyMonadLift}`m`에서 모나드 {anchorName MyMonadLift}`n`으로 번역(translate)한다.
이 과정을 “리프팅(lifting)”이라고 부르는 이유는, 안쪽 모나드(embedded monad)의 액션을 바깥쪽 모나드(surrounding monad)의 액션으로 끌어올리기 때문이다.
여기서는 {anchorName ConfigIO}`IO`에서 {anchorTerm ReaderTConfigIO}`ReaderT Config IO`로 “리프트”하는 데 사용되지만, 이 인스턴스는 _어떤_ 내부 모나드 {anchorName MonadLiftReaderT}`m`에 대해서도 동작한다.

```anchor MonadLiftReaderT
instance : MonadLift m (ReaderT ρ m) where
  monadLift action := fun _ => action
```
{anchorName MonadLiftReaderT}`monadLift`의 구현은 {anchorName runIO}`runIO`의 구현과 매우 비슷하다.
실제로 이것만으로도 {anchorName showFileAndDir}`showFileName`과 {anchorName showFileAndDir}`showDirName`을 {anchorName runIO}`runIO` 없이 정의하기에 충분하다.

```anchor showFileAndDir
def showFileName (file : String) : ConfigIO Unit := do
  IO.println s!"{(← read).currentPrefix} {file}"

def showDirName (dir : String) : ConfigIO Unit := do
  IO.println s!"{(← read).currentPrefix} {dir}/"
```

원래 {anchorName ConfigIO}`ConfigIO`가 제공하던 연산 가운데 아직 {anchorName MyReaderT}`ReaderT` 사용으로 옮기지 않은 마지막 연산은 {anchorName locally}`locally`다.
이 정의는 {anchorName MyReaderT}`ReaderT`로 직접 옮길 수 있지만, Lean 표준 라이브러리는 더 일반적인 버전을 제공한다.
표준 버전의 이름은 {anchorName MyMonadWithReader}`withReader`이며, {anchorName MyMonadWithReader}`MonadWithReader`라는 타입 클래스의 일부다.

```anchor MyMonadWithReader
class MonadWithReader (ρ : outParam (Type u)) (m : Type u → Type v) where
  withReader {α : Type u} : (ρ → ρ) → m α → m α
```
{anchorName MonadReader}`MonadReader`와 마찬가지로, 환경 {anchorName MyMonadWithReader}`ρ`는 {anchorName MyMonadWithReader}`outParam`이다.
{anchorName exportWithReader}`withReader` 연산은 export되므로, 타입 클래스 이름을 앞에 붙이지 않고도 쓸 수 있다.

```anchor exportWithReader
export MonadWithReader (withReader)
```
{anchorName ReaderTWithReader}`ReaderT`에 대한 인스턴스는 본질적으로 {anchorName locally}`locally` 정의와 같다.

```anchor ReaderTWithReader
instance : MonadWithReader ρ (ReaderT ρ m) where
  withReader change action :=
    fun cfg => action (change cfg)
```

이 정의들을 갖추고 나면, {anchorName readerTDirTree}`dirTree`의 새 버전은 다음처럼 쓸 수 있다.

```anchor readerTDirTree
partial def dirTree (path : System.FilePath) : ConfigIO Unit := do
  match ← toEntry path with
    | none => pure ()
    | some (.file name) => showFileName name
    | some (.dir name) =>
      showDirName name
      let contents ← path.readDir
      withReader (·.inDirectory)
        (doList (contents.qsort dirLT).toList fun d =>
          dirTree d.path)
```
{anchorName locally}`locally`를 {anchorName readerTDirTree}`withReader`로 바꾼 것 외에는 이전과 동일하다.

사용자 정의 {anchorName ConfigIO}`ConfigIO` 타입을 {anchorName MonadMyReaderT}`ReaderT`로 바꾼다고 해서, 이 절에서 코드 줄 수가 크게 줄어든 것은 아니다.
하지만 표준 라이브러리의 구성 요소를 사용하도록 코드를 다시 쓰는 일은 장기적(long-term) 이점을 가진다.
첫째, {anchorName MyReaderT}`ReaderT`를 아는 독자는 {anchorName ConfigIO}`ConfigIO`에 대한 {anchorName ConfigIO}`Monad` 인스턴스를 이해하기 위해 시간을 들이며, 거기서 다시 모나드 자체의 의미를 거꾸로 추적할 필요가 없다.
대신 처음 이해한 바에 자신감을 가질 수 있다.
다음으로, 모나드에 추가 효과(예를 들어 각 디렉터리의 파일 수를 세고 마지막에 그 개수를 출력하기 위한 상태 효과)를 더할 때 코드 수정량이 훨씬 적어진다. 라이브러리가 제공하는 모나드 변환자와 {anchorName MonadLiftReaderT}`MonadLift` 인스턴스가 서로 잘 맞물려 작동하기 때문이다.
마지막으로, 표준 라이브러리에 포함된 타입 클래스 집합을 사용하면, 모나드 변환자가 어떤 순서로 적용되었는지 같은 세부 사항(detail)을 신경 쓰지 않고도 다양한 모나드에서 동작하는 다형 코드(polymorphic code)를 쓸 수 있다.
어떤 함수는 임의의 모나드에서 동작하듯이, 다른 함수는 특정 종류의 상태나 특정 종류의 예외를 제공하는 임의의 모나드에서 동작할 수 있다. 이때 어떤 구체적인 모나드(concrete monad)가 상태나 예외를 _어떤 방식으로_ 제공하는지를 굳이 설명할 필요는 없다.

# 연습문제(exercise)
%%%
tag := "reader-io-exercises"
%%%

## 점파일(dotfile) 표시 제어하기
%%%
tag := none
%%%

이름이 점 문자({lit}`'.'`)로 시작하는 파일은 보통 소스 제어 메타데이터(source-control metadata)나 설정 파일(configuration file)처럼 일반적으로 숨겨 두어야 하는 파일을 나타낸다.
점으로 시작하는 파일 이름을 보여 줄지 숨길지를 선택할 수 있는 옵션을 {lit}`doug`에 추가하라.
이 옵션은 명령행 옵션 {lit}`-a`로 제어되어야 한다.

## 시작 디렉터리를 인수로 받기
%%%
tag := none
%%%

시작 디렉터리(starting directory)를 추가 명령행 인수로 받도록 {lit}`doug`를 수정하라.
