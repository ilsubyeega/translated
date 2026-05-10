import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Intro"


#doc (Manual) "추가 편의 기능" =>
%%%
tag := "getting-to-know-conveniences"
%%%

Lean에는 프로그램을 훨씬 더 간결하게 만들어 주는 다양한 편의 기능(convenience feature)이 들어 있다.

# 자동 암시적 매개변수
%%%
tag := "automatic-implicit-parameters"
%%%

:::paragraph
Lean에서 다형적(polymorphic) 함수를 작성할 때는 보통 모든 암시적 매개변수(implicit parameter)를 일일이 나열할 필요가 없다.
대신 그저 언급만 해 두면 된다.
Lean이 그 타입(type)을 결정할 수 있다면, 이를 자동으로 암시적 매개변수로 삽입한다.
즉, 앞서의 {anchorName lengthImp}`length` 정의는

```anchor lengthImp
def length {α : Type} (xs : List α) : Nat :=
  match xs with
  | [] => 0
  | y :: ys => Nat.succ (length ys)
```

{anchorTerm lengthImp}`{α : Type}` 없이도 다음처럼 쓸 수 있다.

```anchor lengthImpAuto
def length (xs : List α) : Nat :=
  match xs with
  | [] => 0
  | y :: ys => Nat.succ (length ys)
```

이 기능은 많은 암시적 매개변수를 받는 고도로 다형적인 정의를 크게 단순화할 수 있다.

:::

# 패턴 매칭 정의
%%%
tag := "pattern-matching-definitions"
%%%

{kw}`def`로 함수를 정의할 때는 인수(argument)에 이름을 붙인 뒤 곧바로 패턴 매칭(pattern matching)에 사용하는 경우가 아주 흔하다.
예를 들어 {anchorName lengthImpAuto}`length`에서 인수 {anchorName lengthImpAuto}`xs`는 {kw}`match`에서만 사용된다.
이런 상황에서는 {kw}`match` 식(expression)의 경우들을 인수 이름 없이 바로 적을 수 있다.

:::paragraph
첫 단계는 인수들의 타입을 콜론 오른쪽으로 옮겨, 반환 타입(return type)이 함수 타입(function type)이 되게 하는 것이다.
예를 들어 {anchorName lengthMatchDef}`length`의 타입은 {anchorTerm lengthMatchDef}`List α → Nat`가 된다.
그다음 {lit}`:=`를 패턴 매칭의 각 경우로 바꾸면 된다.

```anchor lengthMatchDef
def length : List α → Nat
  | [] => 0
  | y :: ys => Nat.succ (length ys)
```

이 문법은 인수를 둘 이상 받는 함수 정의에도 사용할 수 있다.
이 경우 각 패턴은 쉼표로 구분한다.
예를 들어 {anchorName drop}`drop`은 수 $`n`과 리스트를 받아 처음 $`n`개의 항목을 제거한 뒤의 리스트를 돌려준다.

```anchor drop
def drop : Nat → List α → List α
  | Nat.zero, xs => xs
  | _, [] => []
  | Nat.succ n, x :: xs => drop n xs
```

:::

:::paragraph

이름 붙은 인수와 패턴을 같은 정의 안에서 함께 사용할 수도 있다.
예를 들어 기본값(default value)과 선택값(optional value)을 받아, 선택값이 {anchorName fromOption}`none`일 때 기본값을 돌려주는 함수는 다음처럼 쓸 수 있다.

```anchor fromOption
def fromOption (default : α) : Option α → α
  | none => default
  | some x => x
```

표준 라이브러리(standard library)에서 이 함수는 {anchorTerm fragments}`Option.getD`라고 부르며, 점 표기법(dot notation)으로 호출할 수 있다.

```anchor getD
#eval (some "salmonberry").getD ""
```


```anchorInfo getD
"salmonberry"
```


```anchor getDNone
#eval none.getD ""
```


```anchorInfo getDNone
""
```

:::

# 지역 정의
%%%
tag := "local-definitions"
%%%

계산(computation)의 중간 단계를 이름 붙여 두는 것이 유용한 경우가 많다.
많은 경우 중간값(intermediate value)은 그 자체로도 의미 있는 개념을 나타내며, 이를 명시적으로 이름 붙이면 프로그램을 더 읽기 쉬워진다.
또 다른 경우에는 중간값이 두 번 이상 사용된다.
대부분의 다른 언어와 마찬가지로, Lean에서 같은 코드를 두 번 쓰면 두 번 계산되지만, 결과를 변수(variable)에 저장하면 계산 결과를 저장해 재사용할 수 있다.

:::paragraph

예를 들어 {anchorName unzipBad}`unzip`은 쌍(pair)의 리스트를 리스트의 쌍으로 바꾸는 함수다.
쌍의 리스트가 비어 있으면 {anchorName unzipBad}`unzip`의 결과는 빈 리스트 두 개로 이루어진 쌍이다.
쌍의 리스트 머리(head)에 쌍이 있으면, 그 쌍의 두 필드를 나머지 리스트를 {anchorName unzipBad}`unzip`한 결과에 각각 추가한다.
다음 {anchorName unzipBad}`unzip` 정의는 그 설명을 정확히 따른다.

```anchor unzipBad
def unzip : List (α × β) → List α × List β
  | [] => ([], [])
  | (x, y) :: xys =>
    (x :: (unzip xys).fst, y :: (unzip xys).snd)
```

안타깝게도 문제가 하나 있다. 이 코드는 필요 이상으로 느리다.
리스트의 각 항목마다 재귀 호출(recursive call)이 두 번 일어나므로, 이 함수는 지수 시간(exponential time)이 걸린다.
하지만 두 재귀 호출의 결과는 서로 같으므로, 같은 재귀 호출을 두 번 할 이유가 없다.
:::

:::paragraph
Lean에서는 재귀 호출의 결과에 {kw}`let`을 사용해 이름을 붙여 저장할 수 있다.
{kw}`let`을 이용한 지역 정의(local definition)는 {kw}`def`를 이용한 최상위 정의(top-level definition)와 닮았다.
즉, 지역적으로 정의할 이름, 필요하다면 인수, 타입 시그니처(type signature), 그리고 {lit}`:=` 뒤의 본문(body)을 적는다.
지역 정의 뒤에는 그 정의를 사용할 수 있는 식(expression)이 와야 하는데, 이를 {kw}`let`-식의 _본문(body)_이라 부른다.
이 본문은 새 줄에서 시작해야 하며, 파일에서의 시작 열(column)은 {kw}`let` 키워드의 열보다 작거나 같아야 한다.
{anchorName unzip}`unzip`에서 {kw}`let`을 이용한 지역 정의는 다음과 같다.

```anchor unzip
def unzip : List (α × β) → List α × List β
  | [] => ([], [])
  | (x, y) :: xys =>
    let unzipped : List α × List β := unzip xys
    (x :: unzipped.fst, y :: unzipped.snd)
```

{kw}`let`을 한 줄에서 쓰려면, 지역 정의와 본문을 세미콜론으로 구분하면 된다.
:::

:::paragraph
{kw}`let`을 이용한 지역 정의도 데이터형(datatype)의 모든 경우를 하나의 패턴으로 다룰 수 있을 때 패턴 매칭을 사용할 수 있다.
{anchorName unzip}`unzip`의 경우 재귀 호출의 결과는 쌍(pair)이다.
쌍은 생성자(constructor)가 하나뿐이므로, {anchorName unzip}`unzipped`라는 이름을 쌍 패턴(pair pattern)으로 바꿀 수 있다.

```anchor unzipPat
def unzip : List (α × β) → List α × List β
  | [] => ([], [])
  | (x, y) :: xys =>
    let (xs, ys) : List α × List β := unzip xys
    (x :: xs, y :: ys)
```

{kw}`let`과 함께 패턴을 적절히 사용하면 접근자(accessor)를 손으로 써 넣는 것보다 코드를 더 읽기 쉽게 만들 수 있다.
:::

:::paragraph
{kw}`let`과 {kw}`def`의 가장 큰 차이는, 재귀적인 {kw}`let` 정의는 반드시 {kw}`let rec`라고 명시해야 한다는 점이다.
예를 들어 리스트를 뒤집는 한 가지 방법은 재귀 보조 함수(helper function)를 쓰는 것으로, 다음 정의와 같다.

```anchor reverse
def reverse (xs : List α) : List α :=
  let rec helper : List α → List α → List α
    | [], soFar => soFar
    | y :: ys, soFar => helper ys (y :: soFar)
  helper xs []
```

이 보조 함수는 입력 리스트를 따라 내려가며 한 번에 한 항목씩 {anchorName reverse}`soFar`로 옮긴다.
입력 리스트의 끝에 도달하면 {anchorName reverse}`soFar`에는 입력의 역순(reversed) 버전이 들어 있다.
:::

# 타입 추론
%%%
tag := "type-inference"
%%%

:::paragraph
많은 상황에서 Lean은 식(expression)의 타입을 자동으로 결정할 수 있다.
이 경우 최상위 정의({kw}`def`)와 지역 정의({kw}`let`) 모두에서 명시적 타입(explicit type)을 생략할 수 있다.
예를 들어 {anchorName unzipNT}`unzip`의 재귀 호출에는 주석(annotation)이 필요 없다.

```anchor unzipNT
def unzip : List (α × β) → List α × List β
  | [] => ([], [])
  | (x, y) :: xys =>
    let unzipped := unzip xys
    (x :: unzipped.fst, y :: unzipped.snd)
```

:::

대체로 문자열(string)이나 숫자(number) 같은 리터럴 값(literal value)의 타입을 생략해도 잘 동작하지만, Lean이 의도한 타입보다 더 구체적인 숫자 타입을 고를 수도 있다.
Lean은 이미 인수 타입과 반환 타입을 알고 있으므로 함수 적용(function application)의 타입은 보통 결정할 수 있다.
함수 정의에서 반환 타입을 생략해도 흔히 잘 되지만, 함수 매개변수(parameter)에는 대개 주석(annotation)이 필요하다.
예제의 {anchorName unzipNT}`unzipped`처럼 함수가 아닌 정의는, 그 본문(body)에 타입 주석이 필요하지 않고 그 본문이 함수 적용이라면 타입 주석이 필요 없다.

:::paragraph
명시적인 {kw}`match` 식을 사용할 때는 {anchorName unzipNRT}`unzip`의 반환 타입을 생략할 수 있다.

```anchor unzipNRT
def unzip (pairs : List (α × β)) :=
  match pairs with
  | [] => ([], [])
  | (x, y) :: xys =>
    let unzipped := unzip xys
    (x :: unzipped.fst, y :: unzipped.snd)
```

:::

:::paragraph

일반적으로는 타입 주석이 너무 적기보다 너무 많은 편이 낫다.
첫째, 명시적 타입은 코드에 대한 가정(assumption)을 독자에게 전달한다.
Lean이 스스로 타입을 알아낼 수 있더라도, 매번 Lean에게 타입 정보를 물어보지 않고도 코드를 읽을 수 있으면 더 읽기 쉬울 때가 많다.
둘째, 명시적 타입은 오류(error)를 더 국소화(localize)하는 데 도움이 된다.
프로그램이 자신의 타입을 더 명시적으로 드러낼수록 오류 메시지(error message)가 더 유익해질 수 있다.
이는 특히 표현력이 매우 강한 타입 시스템(type system)을 가진 Lean 같은 언어에서 중요하다.
셋째, 명시적 타입은 애초에 프로그램을 작성하기도 더 쉽게 해 준다.
타입은 명세(specification)이며, 컴파일러의 피드백(feedback)은 그 명세를 만족하는 프로그램을 작성하는 데 유용한 도구가 될 수 있다.
마지막으로 Lean의 타입 추론(type inference)은 최선 노력(best-effort) 시스템이다.
Lean의 타입 시스템은 매우 표현력이 강하므로, 모든 식에 대해 찾을 수 있는 “최선(best)” 또는 “가장 일반적인(most general)” 타입이 존재하지 않는다.
즉, 어떤 타입을 얻었다고 해도 그것이 특정 응용(application)에 대해 _올바른(right)_ 타입이라는 보장은 없다.
예를 들어 {anchorTerm fourteenNat}`14`는 {anchorName length1}`Nat`일 수도 있고 {anchorName fourteenInt}`Int`일 수도 있다.

```anchor fourteenNat
#check 14
```


```anchorInfo fourteenNat
14 : Nat
```


```anchor fourteenInt
#check (14 : Int)
```

```anchorInfo fourteenInt
14 : Int
```

:::

:::paragraph
타입 주석이 빠지면 혼란스러운 오류 메시지가 나올 수 있다.
{anchorName unzipNoTypesAtAll}`unzip` 정의에서 모든 타입을 생략하면

```anchor unzipNoTypesAtAll
def unzip pairs :=
  match pairs with
  | [] => ([], [])
  | (x, y) :: xys =>
    let unzipped := unzip xys
    (x :: unzipped.fst, y :: unzipped.snd)
```

{kw}`match` 식에 관한 다음 메시지가 나타난다.

```anchorError unzipNoTypesAtAll
잘못된 match 식입니다: 이 패턴은 메타변수(metavariable)를 포함합니다:
  []
```

이는 {kw}`match`가 검사할 값의 타입을 알아야 하는데, 그 타입을 알 수 없었기 때문이다.
“메타변수(metavariable)”는 프로그램의 미지(unknown) 부분으로, 오류 메시지에서는 {lit}`?m.XYZ`처럼 적힌다. 자세한 내용은 {ref "polymorphism"}[다형성(Polymorphism) 절]에서 설명한다.
이 프로그램에서는 인수의 타입 주석이 필수다.
:::

:::paragraph
아주 단순한 프로그램조차 타입 주석이 필요한 경우가 있다.
예를 들어 항등 함수(identity function)는 자신이 받은 인수를 그대로 돌려준다.
인수와 타입 주석을 붙이면 다음과 같다.

```anchor idA
def id (x : α) : α := x
```

Lean은 반환 타입을 스스로 결정할 수 있다.

```anchor idB
def id (x : α) := x
```

하지만 인수 타입을 생략하면 오류가 발생한다.

```anchor identNoTypes
def id x := x
```


```anchorError identNoTypes
바인더(binder) `x`의 타입을 추론하지 못했습니다
```
:::

일반적으로 “failed to infer”와 비슷한 메시지나 메타변수를 언급하는 메시지는 더 많은 타입 주석이 필요하다는 신호인 경우가 많다.
특히 아직 Lean을 배우는 중이라면, 대부분의 타입을 명시적으로 적어 두는 것이 유익하다.

# 동시 매칭
%%%
tag := "simultaneous-matching"
%%%

:::paragraph

패턴 매칭 식은 패턴 매칭 정의와 마찬가지로 여러 값을 한꺼번에 매칭(match)할 수 있다.
검사할 식들과 그에 대응하는 패턴들은 정의 문법에서와 비슷하게 쉼표로 구분해 적는다.
다음은 동시 매칭(simultaneous matching)을 사용하는 {anchorName dropMatch}`drop`의 한 버전이다.

```anchor dropMatch
def drop (n : Nat) (xs : List α) : List α :=
  match n, xs with
  | Nat.zero, ys => ys
  | _, [] => []
  | Nat.succ n , y :: ys => drop n ys
```

:::

:::paragraph

동시 매칭은 쌍(pair)에 대한 매칭과 비슷해 보이지만 중요한 차이가 있다.
Lean은 매칭되는 식(expression)과 패턴 사이의 연결(connection)을 추적하며, 이 정보는 종료성(termination) 검사와 정적 타입 정보(static type information)의 전파(propagation)를 비롯한 여러 목적에 사용된다.
그 결과, 쌍을 매칭하는 {anchorName sameLengthPair}`sameLength` 버전은 종료성 검사기(termination checker)에게 거부된다.
그 이유는 {anchorName sameLengthPair}`xs`와 {anchorTerm sameLengthPair}`x :: xs'` 사이의 연결이 중간의 쌍 때문에 가려지기 때문이다.

```anchor sameLengthPair
def sameLength (xs : List α) (ys : List β) : Bool :=
  match (xs, ys) with
  | ([], []) => true
  | (x :: xs', y :: ys') => sameLength xs' ys'
  | _ => false
```

```anchorError sameLengthPair
sameLength의 종료성을 보이지 못했습니다
오류:
구조적 재귀(structural recursion)를 추론하지 못했습니다:
sameLength의 매개변수 α는 고려하지 않습니다:
  재귀 호출에서 바뀌지 않기 때문입니다
sameLength의 매개변수 β는 고려하지 않습니다:
  재귀 호출에서 바뀌지 않기 때문입니다
매개변수 xs를 사용할 수 없습니다:
  재귀 적용(recursive application)을 제거하지 못했습니다
    sameLength xs' ys'
매개변수 ys를 사용할 수 없습니다:
  재귀 적용(recursive application)을 제거하지 못했습니다
    sameLength xs' ys'

감소하는 측정값(decreasing measure)을 찾지 못했습니다.
기본 측정값은 각 재귀 호출에서 다음과 같은 관계를 가집니다:
(<, ≤, =: 관계가 증명됨, ? 모든 증명 실패, _: 증명 시도 없음)
              xs ys
1) 1748:28-46  ?  ?
감소하는 측정값을 지정하려면 `termination_by`를 사용하세요.
```

두 리스트를 동시에 매칭하면 받아들여진다.

```anchor sameLengthOk2
def sameLength (xs : List α) (ys : List β) : Bool :=
  match xs, ys with
  | [], [] => true
  | x :: xs', y :: ys' => sameLength xs' ys'
  | _, _ => false
```

:::

# 자연수 패턴
%%%
tag := "natural-number-patterns"
%%%

:::paragraph

{ref "datatypes-and-patterns"}[데이터형(datatype)과 패턴(pattern)] 절에서 {anchorName even}`even`은 다음처럼 정의되었다.

```anchor even
def even (n : Nat) : Bool :=
  match n with
  | Nat.zero => true
  | Nat.succ k => not (even k)
```

리스트 패턴을 {anchorName length1}`List.cons`와 {anchorName length1}`List.nil`을 직접 쓰는 것보다 읽기 쉽게 만드는 특별한 문법이 있듯이, 자연수도 숫자 리터럴(numeric literal)과 {anchorTerm evenFancy}`+`를 사용해 매칭할 수 있다.
예를 들어 {anchorName evenFancy}`even`은 다음처럼도 정의할 수 있다.

```anchor evenFancy
def even : Nat → Bool
  | 0 => true
  | n + 1 => not (even n)
```

이 표기법(notation)에서 {anchorTerm evenFancy}`+` 패턴의 두 인수는 서로 다른 역할을 맡는다.
내부적으로는 왼쪽 인수(위의 {anchorName evenFancy}`n`)가 어떤 개수의 {anchorName even}`Nat.succ` 패턴에 대한 인수가 되고, 오른쪽 인수(위의 {anchorTerm evenFancy}`1`)는 패턴을 몇 번의 {anchorName even}`Nat.succ`로 감쌀지를 결정한다.
나머지를 버리고 {anchorName explicitHalve}`Nat`를 2로 나누는 {anchorName explicitHalve}`halve`의 명시적 패턴은

```anchor explicitHalve
def halve : Nat → Nat
  | Nat.zero => 0
  | Nat.succ Nat.zero => 0
  | Nat.succ (Nat.succ n) => halve n + 1
```

숫자 리터럴과 {anchorTerm halve}`+`로 대체할 수 있다.

```anchor halve
def halve : Nat → Nat
  | 0 => 0
  | 1 => 0
  | n + 2 => halve n + 1
```

내부적으로는 두 정의가 완전히 동등하다.
기억하라. {anchorTerm halve}`halve n + 1`은 {anchorTerm halveParens}`halve (n + 1)`가 아니라 {anchorTerm halveParens}`(halve n) + 1`과 같다.

:::

:::paragraph

이 문법을 사용할 때 {anchorTerm halveFlippedPat}`+`의 두 번째 인수는 항상 리터럴 {anchorName halveFlippedPat}`Nat`이어야 한다.
덧셈(addition)은 교환법칙(commutativity)이 성립하지만, 패턴에서 인수의 순서를 뒤집으면 다음과 같은 오류가 날 수 있다.

```anchor halveFlippedPat
def halve : Nat → Nat
  | 0 => 0
  | 1 => 0
  | 2 + n => halve n + 1
```

```anchorError halveFlippedPat
잘못된 패턴입니다: `n`은 명시적 패턴 변수(explicit pattern variable)인데, 패턴 매칭으로 접근할 수 없는 위치에만 나타납니다:
  .(Nat.add 2 n)
```

이 제한 덕분에 Lean은 패턴에서의 {anchorTerm halveFlippedPat}`+` 표기를 모두 내부의 {anchorName even}`Nat.succ` 사용으로 변환할 수 있으며, 그 결과 내부 언어를 더 단순하게 유지할 수 있다.

:::

# 익명 함수
%%%
tag := "anonymous-functions"
%%%

:::paragraph

Lean에서 함수는 최상위 수준(top level)에서만 정의될 필요가 없다.
식으로서 함수는 {kw}`fun` 문법을 사용해 만든다.
함수 식(function expression)은 {kw}`fun` 키워드로 시작하고, 하나 이상의 매개변수(parameter)가 오며, 이들은 {lit}`=>`로 반환 식(return expression)과 구분된다.
예를 들어 숫자에 1을 더하는 함수는 다음처럼 쓸 수 있다.

```anchor incr
#check fun x => x + 1
```

```anchorInfo incr
fun x => x + 1 : Nat → Nat
```

타입 주석은 {kw}`def`에서와 같은 방식으로, 괄호와 콜론을 사용해 적는다.

```anchor incrInt
#check fun (x : Int) => x + 1
```


```anchorInfo incrInt
fun x => x + 1 : Int → Int
```

마찬가지로 암시적 매개변수는 중괄호로 적을 수 있다.

```anchor identLambda
#check fun {α : Type} (x : α) => x
```

```anchorInfo identLambda
fun {α} x => x : {α : Type} → α → α
```

이런 식의 익명 함수 식은 흔히 _람다 식(lambda expression)_이라고 부른다. 프로그래밍 언어를 수학적으로 기술할 때는 Lean의 {kw}`fun` 자리에 그리스 문자 λ(lambda)를 쓰는 표기법이 보통 사용되기 때문이다.
Lean은 실제로 {kw}`fun` 대신 {kw}`λ`를 허용하지만, 일반적으로는 {kw}`fun`을 쓰는 편이 더 흔하다.

:::

:::paragraph

익명 함수도 {kw}`def`에서 사용한 다중 패턴(multiple-pattern) 스타일을 지원한다.
예를 들어 자연수의 전임자(predecessor)가 존재하면 그것을 돌려주는 함수는 다음처럼 쓸 수 있다.

```anchor predHuh
#check fun
  | 0 => none
  | n + 1 => some n
```


```anchorInfo predHuh
fun x =>
  match x with
  | 0 => none
  | n.succ => some n : Nat → Option Nat
```

Lean이 이 함수를 설명하는 방식에는 이름 붙은 인수와 {kw}`match` 식이 들어 있다는 점에 주목하라.
Lean의 여러 편리한 문법적 축약(syntactic shorthand)은 내부적으로 더 단순한 문법으로 확장되며, 그 추상화(abstraction)가 때때로 밖으로 드러나기도 한다.

:::

:::paragraph

인수를 받는 {kw}`def` 정의는 함수 식으로 다시 쓸 수 있다.
예를 들어 인수를 두 배로 만드는 함수는 다음과 같다.

```anchor doubleLambda
def double : Nat → Nat := fun
  | 0 => 0
  | k + 1 => double k + 2
```


{anchorEvalStep incrSteps 0}`fun x => x + 1`처럼 익명 함수가 매우 단순할 때는, 함수를 만드는 문법이 다소 장황할 수 있다.
그 예에서는 공백이 아닌 문자 여섯 개를 써서 함수를 도입하지만, 본문은 공백이 아닌 문자 세 개뿐이다.
이런 단순한 경우를 위해 Lean은 축약 문법을 제공한다.
괄호로 둘러싸인 식 안에서는 가운데 점(centered dot) 문자 {anchorTerm incrSteps}`·`가 매개변수를 뜻할 수 있고, 괄호 안 식 전체가 함수의 본문이 된다.
그 함수는 {anchorEvalStep incrSteps 1}`(· + 1)`라고도 쓸 수 있다.
:::

:::paragraph

가운데 점은 항상 _가장 가까운_ 바깥 괄호 쌍을 함수로 만든다.
예를 들어 {anchorEvalStep funPair 0}`(· + 5, 3)`은 숫자 쌍을 돌려주는 함수이고, {anchorEvalStep pairFun 0}`((· + 5), 3)`은 함수 하나와 숫자 하나로 이루어진 쌍이다.
점이 여러 개 사용되면 왼쪽에서 오른쪽 순서로 매개변수가 된다.

```anchorEvalSteps twoDots
(· , ·) 1 2
===>
(1, ·) 2
===>
(1, 2)
```

익명 함수는 {kw}`def`나 {kw}`let`으로 정의한 함수와 정확히 같은 방식으로 적용(application)할 수 있다.
명령 {anchor applyLambda}`#eval (fun x => x + x) 5`의 결과는 다음과 같다.

```anchorInfo applyLambda
10
```

반면 {anchor applyCdot}`#eval (· * 2) 5`의 결과도 다음과 같다.

```anchorInfo applyCdot
10
```

:::

# 네임스페이스
%%%
tag := "namespaces"
%%%

Lean의 각 이름(name)은 _네임스페이스(namespace)_ 안에 존재하며, 네임스페이스는 이름들의 모음이다.
이름은 {lit}`.`을 사용해 네임스페이스에 배치하므로, {anchorName fragments}`List.map`은 {lit}`List` 네임스페이스 안의 {anchorName fragments}`map`이라는 이름이다.
서로 다른 네임스페이스에 있는 이름들은 그 외의 부분이 같더라도 충돌(conflict)하지 않는다.
즉 {anchorName fragments}`List.map`과 {anchorName fragments}`Array.map`은 서로 다른 이름이다.
네임스페이스는 중첩(nested)될 수 있으므로, {lit}`Project.Frontend.User.loginTime`은 중첩 네임스페이스 {lit}`Project.Frontend.User` 안의 {lit}`loginTime`이라는 이름이다.

:::paragraph
이름은 네임스페이스 안에서 직접 정의할 수 있다.
예를 들어 {anchorName fragments}`double`이라는 이름을 {anchorName even}`Nat` 네임스페이스 안에 정의할 수 있다.

```anchor NatDouble
def Nat.double (x : Nat) : Nat := x + x
```

{anchorName even}`Nat`는 타입(type)의 이름이기도 하므로, 타입이 {anchorName even}`Nat`인 식에 대해 {anchorName fragments}`Nat.double`을 호출할 때 점 표기법(dot notation)을 사용할 수 있다.

```anchor NatDoubleFour
#eval (4 : Nat).double
```

```anchorInfo NatDoubleFour
8
```

:::

:::paragraph

네임스페이스 안에 직접 이름을 정의하는 것 외에도, {kw}`namespace`와 {kw}`end` 명령을 사용해 선언(declaration)들의 연속을 하나의 네임스페이스에 넣을 수 있다.
예를 들어 다음 코드는 {lit}`NewNamespace` 네임스페이스 안에 {anchorName NewNamespace}`triple`과 {anchorName NewNamespace}`quadruple`을 정의한다.

```anchor NewNamespace
namespace NewNamespace
def triple (x : Nat) : Nat := 3 * x
def quadruple (x : Nat) : Nat := 2 * x + 2 * x
end NewNamespace
```

이들을 참조하려면 이름 앞에 {lit}`NewNamespace.`를 붙이면 된다.

```anchor tripleNamespace
#check NewNamespace.triple
```

```anchorInfo tripleNamespace
NewNamespace.triple (x : Nat) : Nat
```


```anchor quadrupleNamespace
#check NewNamespace.quadruple
```

```anchorInfo quadrupleNamespace
NewNamespace.quadruple (x : Nat) : Nat
```

:::

:::paragraph
네임스페이스는 _열기(open)_ 할 수 있으며, 그러면 그 안의 이름들을 매번 수식(qualification)하지 않고 사용할 수 있다.
식 앞에 {kw}`open` {lit}`MyNamespace `{kw}`in`을 쓰면, 그 식 안에서 {lit}`MyNamespace`의 내용이 사용 가능해진다.
예를 들어 {anchorName quadrupleOpenDef}`timesTwelve`는 {anchorTerm NewNamespace}`NewNamespace`를 연 뒤 {anchorName quadrupleOpenDef}`quadruple`과 {anchorName quadrupleOpenDef}`triple`을 모두 사용한다.

```anchor quadrupleOpenDef
def timesTwelve (x : Nat) :=
  open NewNamespace in
  quadruple (triple x)
```

:::

:::paragraph
네임스페이스는 명령(command) 앞에서도 열 수 있다.
이렇게 하면 단일 식뿐 아니라 명령 전체의 모든 부분이 그 네임스페이스의 내용을 참조할 수 있게 된다.
그러려면 명령 앞에 {kw}`open`﻿{lit}` ... `{kw}`in`을 적으면 된다.

```anchor quadrupleNamespaceOpen
open NewNamespace in
#check quadruple
```

```anchorInfo quadrupleNamespaceOpen
NewNamespace.quadruple (x : Nat) : Nat
```

함수 시그니처(function signature)는 이름의 전체 네임스페이스를 보여 준다.
또한 파일의 나머지 모든 이후 명령에 대해 네임스페이스를 열어 둘 수도 있다.
이를 위해서는 최상위 수준(top-level)에서 {kw}`open`을 사용할 때 {kw}`in`만 생략하면 된다.

:::

# {lit}`if let`
%%%
tag := "if-let"
%%%

:::paragraph
합 타입(sum type)의 값을 소비(consume)할 때는 보통 하나의 생성자(constructor)에만 관심이 있는 경우가 많다.
예를 들어 Markdown 인라인 요소의 일부를 나타내는 다음 타입이 있다고 하자.

```anchor Inline
inductive Inline : Type where
  | lineBreak
  | string : String → Inline
  | emph : Inline → Inline
  | strong : Inline → Inline
```

문자열 요소를 인식하고 그 내용을 추출하는 함수는 다음처럼 쓸 수 있다.

```anchor inlineStringHuhMatch
def Inline.string? (inline : Inline) : Option String :=
  match inline with
  | Inline.string s => some s
  | _ => none
```

:::

:::paragraph
이 함수 본문을 쓰는 또 다른 방법은 {kw}`if`와 {kw}`let`을 함께 사용하는 것이다.

```anchor inlineStringHuh
def Inline.string? (inline : Inline) : Option String :=
  if let Inline.string s := inline then
    some s
  else none
```

이는 패턴 매칭 {kw}`let` 문법과 매우 비슷하다.
차이는 합 타입에서도 사용할 수 있다는 점인데, {kw}`else` 경우가 대체 경로(fallback)를 제공하기 때문이다.
어떤 문맥(context)에서는 {kw}`match` 대신 {kw}`if let`을 쓰는 편이 코드를 더 읽기 쉽게 만들 수 있다.

:::

# 위치 기반 구조체 인수
%%%
tag := "positional-structure-arguments"
%%%

{ref "structures"}[구조체(structure) 절]에서는 구조체를 만드는 두 가지 방법을 소개했다.
 1. 생성자를 직접 호출할 수 있다. 예: {anchorTerm pointCtor}`Point.mk 1 2`.
 2. 중괄호 표기법을 사용할 수 있다. 예: {anchorTerm pointBraces}`{ x := 1, y := 2 }`.

어떤 문맥에서는 이름이 아니라 위치(position)로 인수를 전달하되, 생성자 이름을 직접 쓰지 않는 편이 더 편리할 수 있다.
예를 들어 서로 비슷한 구조체 타입 여러 개를 정의하면 도메인 개념(domain concept)을 구분하는 데 도움이 되지만, 코드를 자연스럽게 읽을 때는 각 타입을 사실상 튜플(tuple)처럼 보는 편이 나을 수 있다.
이런 문맥에서는 인수를 {lit}`⟨`와 {lit}`⟩` 꺾쇠괄호(angle bracket)로 둘러쌀 수 있다.
{anchorName pointBraces}`Point`는 {anchorTerm pointPos}`⟨1, 2⟩`라고 쓸 수 있다.
주의하라.
겉보기에는 작음 기호 {lit}`<`와 큼 기호 {lit}`>`처럼 보여도, 이 괄호들은 다른 문자다.
각각 {lit}`\<`와 {lit}`\>`로 입력할 수 있다.

:::paragraph
이름 붙은 생성자 인수를 위한 중괄호 표기법과 마찬가지로, 이 위치 기반 문법(positional syntax)은 Lean이 구조체의 타입을 알아낼 수 있는 문맥에서만 사용할 수 있다.
즉, 타입 주석이나 프로그램의 다른 타입 정보가 있어야 한다.
예를 들어 {anchorTerm pointPosEvalNoType}`#eval ⟨1, 2⟩`는 다음 오류를 낸다.

```anchorError pointPosEvalNoType
잘못된 `⟨...⟩` 표기입니다: 이 항(term)의 기대 타입(expected type)을 결정할 수 없습니다
```

이 오류는 사용할 수 있는 타입 정보가 없기 때문에 발생한다.
{anchorTerm pointPosWithType}`#eval (⟨1, 2⟩ : Point)`처럼 주석(annotation)을 추가하면 문제가 해결된다.

```anchorInfo pointPosWithType
{ x := 1.000000, y := 2.000000 }
```

:::

# 문자열 보간
%%%
tag := "string-interpolation"
%%%

:::paragraph
Lean에서는 문자열 앞에 {kw}`s!`를 붙이면 _보간(interpolation)_ 이 일어난다. 즉, 문자열 안의 중괄호에 들어 있는 식들이 그 값으로 치환된다.
이는 Python의 {python}`f`-문자열과 C#의 {CSharp}`$` 접두 문자열과 비슷하다.
예를 들어

```anchor interpolation
#eval s!"three fives is {NewNamespace.triple 5}"
```

의 출력은 다음과 같다.

```anchorInfo interpolation
"three fives is 15"
```

:::

:::paragraph
모든 식을 문자열 안에 보간할 수 있는 것은 아니다.
예를 들어 함수를 보간하려고 하면 오류가 발생한다.

```anchor interpolationOops
#check s!"three fives is {NewNamespace.triple}"
```

의 결과는 다음 오류다.

```anchorError interpolationOops
합성(synthesize)하지 못했습니다
  ToString (Nat → Nat)

힌트: `set_option diagnostics true` 명령을 사용하면 추가 진단 정보(diagnostic information)를 볼 수 있을 수 있습니다.
```

이는 함수를 문자열로 바꾸는 표준적인 방법이 없기 때문이다.
컴파일러가 다양한 타입의 식을 평가한 결과를 어떻게 표시할지 설명하는 표(table)를 유지하듯이, 다양한 타입의 값을 문자열로 변환하는 방법을 설명하는 표도 유지한다.
{lit}`failed to synthesize instance`라는 메시지는 Lean 컴파일러가 해당 타입에 대해 이 표의 항목(entry)을 찾지 못했다는 뜻이다.
{ref "type-classes"}[타입 클래스(type class) 장]에서는 이 메커니즘을 더 자세히 설명하며, 표에 새 항목을 추가하는 방법도 다룬다.
:::
