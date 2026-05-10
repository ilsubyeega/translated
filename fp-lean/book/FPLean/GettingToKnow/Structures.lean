import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

example_module Examples.Intro

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Intro"

#doc (Manual) "구조체" =>
%%%
tag := "structures"
%%%

프로그램을 작성하는 첫 단계는 보통 문제 도메인(problem domain)의 개념(concept)을 식별하고, 그에 맞는 표현(representation)을 코드에서 찾는 일이다.
때로는 도메인 개념이 더 단순한 다른 개념들의 모음인 경우가 있다.
그럴 때는 이 단순한 구성 요소(component)를 하나의 “꾸러미(package)”로 묶고, 거기에 의미 있는 이름(name)을 붙이는 것이 편리하다.
Lean에서는 이를 _구조체(structure)_ 로 수행하며, 이는 C나 Rust의 {c}`struct`, C#의 {CSharp}`record`와 유사하다.

구조체를 정의하면 Lean에는 다른 어떤 타입으로도 환원(reduce)될 수 없는 완전히 새로운 타입(type)이 도입된다.
이는 여러 구조체가 서로 다른 개념을 나타내면서도 같은 데이터를 담을 수 있기 때문에 유용하다.
예를 들어 한 점(point)은 데카르트 좌표(Cartesian coordinate)로도, 극좌표(polar coordinate)로도 표현할 수 있으며, 두 경우 모두 부동소수점 수(floating-point number) 두 개의 쌍(pair)일 수 있다.
서로 다른 구조체를 정의하면 API 사용자가 둘을 혼동하는 일을 막을 수 있다.

Lean의 부동소수점 수 타입은 {anchorName zeroFloat}`Float`라고 하며, 부동소수점 수는 일반적인 표기로 적는다.

```anchorTerm onePointTwo
#check 1.2
```


```anchorInfo onePointTwo
1.2 : Float
```


```anchorTerm negativeLots
#check -454.2123215
```


```anchorInfo negativeLots
-454.2123215 : Float
```


```anchorTerm zeroPointZero
#check 0.0
```


```anchorInfo zeroPointZero
0.0 : Float
```

소수점(decimal point)을 포함해 부동소수점 수를 적으면 Lean은 타입을 {anchorName zeroFloat}`Float`로 추론(infer)한다. 소수점 없이 적는다면 타입 주석(type annotation)이 필요할 수도 있다.

```anchorTerm zeroNat
#check 0
```


```anchorInfo zeroNat
0 : Nat
```



```anchorTerm zeroFloat
#check (0 : Float)
```


```anchorInfo zeroFloat
0 : Float
```



데카르트 평면의 한 점은 {anchorName zeroFloat}`Float` 필드(field) 두 개를 갖는 구조체이며, 그 필드 이름은 {anchorName Point}`x`와 {anchorName Point}`y`이다.
이는 {kw}`structure` 키워드로 선언한다.


```anchor Point
structure Point where
  x : Float
  y : Float
```

이 선언 이후 {anchorName Point}`Point`는 새로운 구조체 타입이 된다.
구조체 타입의 값을 만드는 전형적인 방법은 중괄호 안에 모든 필드의 값을 제공하는 것이다.
데카르트 평면의 원점(origin)은 {anchorName Point}`x`와 {anchorName Point}`y`가 모두 0인 점이다.

```anchor origin
def origin : Point := { x := 0.0, y := 0.0 }
```

{anchorTerm originEval}`#eval origin`의 결과는 {anchorName origin}`origin`의 정의와 매우 비슷하게 보인다.

```anchorInfo originEval
{ x := 0.000000, y := 0.000000 }
```


구조체는 데이터 모음을 “묶어(bundle up)” 이름 붙이고 하나의 단위(unit)로 다루기 위해 존재하므로, 구조체의 개별 필드를 꺼낼 수 있는 것도 중요하다.
이는 C, Python, Rust, JavaScript와 마찬가지로 점 표기법(dot notation)을 통해 수행한다.

```anchorTerm originx
#eval origin.x
```

```anchorInfo originx
0.000000
```


```anchorTerm originy
#eval origin.y
```

```anchorInfo originy
0.000000
```

:::paragraph
이 표기법은 구조체를 인수(argument)로 받는 함수를 정의하는 데에도 사용할 수 있다.
예를 들어 점의 덧셈(addition of points)은 대응하는 좌표(coordinate) 값을 더하여 수행한다.
다음이 성립해야 한다.

```anchorTerm addPointsEx
#eval addPoints { x := 1.5, y := 32 } { x := -8, y := 0.2 }
```

의 결과는

```anchorInfo addPointsEx
{ x := -6.500000, y := 32.200000 }
```

이다.
:::

함수 자체는 {anchorName Point}`Point` 두 개를 인수로 받으며, 그 이름은 {anchorName addPoints}`p1`, {anchorName addPoints}`p2`이다.
결과 점은 {anchorName addPoints}`p1`과 {anchorName addPoints}`p2` 각각의 {anchorName addPoints}`x`, {anchorName addPoints}`y` 필드를 바탕으로 만들어진다.

```anchor addPoints
def addPoints (p1 : Point) (p2 : Point) : Point :=
  { x := p1.x + p2.x, y := p1.y + p2.y }
```


마찬가지로 두 점 사이의 거리(distance)는 각 {anchorName Point}`x`, {anchorName Point}`y` 성분(component) 차이의 제곱(square) 합의 제곱근(square root)이므로, 다음처럼 쓸 수 있다.

```anchor distance
def distance (p1 : Point) (p2 : Point) : Float :=
  Float.sqrt (((p2.x - p1.x) ^ 2.0) + ((p2.y - p1.y) ^ 2.0))
```

예를 들어 $`(1, 2)`와 $`(5, -1)` 사이의 거리는 $`5`이다.

```anchorTerm evalDistance
#eval distance { x := 1.0, y := 2.0 } { x := 5.0, y := -1.0 }
```

```anchorInfo evalDistance
5.000000
```



여러 구조체는 같은 이름의 필드를 가질 수 있다.
3차원 점 데이터형(datatype)은 {anchorName Point3D}`x`, {anchorName Point3D}`y` 필드를 공유할 수 있으며, 같은 필드 이름으로 값을 만들 수도 있다.

```anchor Point3D
structure Point3D where
  x : Float
  y : Float
  z : Float
```

```anchor origin3D
def origin3D : Point3D := { x := 0.0, y := 0.0, z := 0.0 }
```

이는 중괄호 구문(curly-brace syntax)을 사용하려면 기대되는 구조체 타입(expected type)이 알려져 있어야 한다는 뜻이다.
타입이 알려져 있지 않으면 Lean은 어떤 구조체를 만들지 알 수 없다.
예를 들어,

```anchorTerm originNoType
#check { x := 0.0, y := 0.0 }
```

은 다음 오류를 낸다.

```anchorError originNoType
잘못된 {...} 표기(notation)입니다. 기대 타입(expected type)을 알 수 없습니다
```


평소처럼 타입 주석을 제공하면 이 상황을 해결할 수 있다.

```anchorTerm originWithAnnot
#check ({ x := 0.0, y := 0.0 } : Point)
```


```anchorInfo originWithAnnot
{ x := 0.0, y := 0.0 } : Point
```


프로그램을 더 간결하게 만들기 위해 Lean은 중괄호 안에 구조체 타입 주석을 쓰는 것도 허용한다.

```anchorTerm originWithAnnot2
#check { x := 0.0, y := 0.0 : Point}
```


```anchorInfo originWithAnnot2
{ x := 0.0, y := 0.0 } : Point
```


# 구조체 갱신하기
%%%
tag := "updating-structures"
%%%

함수 {anchorName zeroXBad}`zeroX`가 {anchorName zeroXBad}`Point`의 {anchorName zeroXBad}`x` 필드를 {anchorTerm zeroX}`0`으로 바꾼다고 상상해 보자.
대부분의 프로그래밍 언어 공동체에서는 이 문장을, {anchorName Point}`x`가 가리키는 메모리 위치(memory location)를 새 값으로 덮어쓴다는 뜻으로 이해할 것이다.
하지만 Lean은 함수형 프로그래밍 언어(functional programming language)이다.
함수형 프로그래밍 공동체에서 이런 문장은 거의 항상, 새 {anchorName Point}`Point`를 할당(allocate)하되 그 {anchorName Point}`x` 필드가 새 값을 가리키고 다른 모든 필드는 입력의 원래 값을 가리키도록 만든다는 뜻이다.
{anchorName zeroXBad}`zeroX`를 작성하는 한 가지 방법은 이 설명을 문자 그대로 따르는 것이다. 즉, {anchorName Point}`x`의 새 값을 채워 넣고 {anchorName Point}`y`를 손으로 옮긴다.

```anchor zeroXBad
def zeroX (p : Point) : Point :=
  { x := 0, y := p.y }
```

하지만 이 스타일에는 단점이 있다.
첫째, 구조체에 새 필드가 추가되면 어떤 필드든 갱신(update)하는 모든 곳을 함께 수정해야 하므로 유지보수가 어려워진다.
둘째, 구조체에 같은 타입의 필드가 여러 개 있으면 복사-붙여넣기(copy-paste) 코딩 때문에 필드 내용이 중복되거나 뒤바뀔 위험이 크다.
마지막으로 프로그램이 길고 관료적(bureaucratic)으로 변한다.

Lean은 구조체의 일부 필드만 바꾸고 나머지는 그대로 두는 편리한 문법을 제공한다.
이는 구조체 초기화(initialization) 안에서 {kw}`with` 키워드를 사용하여 수행한다.
바뀌지 않는 필드의 출처(source)는 {kw}`with` 앞에 오고, 새 필드는 뒤에 온다.
예를 들어 {anchorName zeroX}`zeroX`는 새 {anchorName Point}`x` 값만 써서 다음처럼 작성할 수 있다.

```anchor zeroX
def zeroX (p : Point) : Point :=
  { p with x := 0 }
```

이 구조체 갱신 문법이 기존 값을 수정(modify)하는 것이 아니라, 이전 값과 일부 필드를 공유하는 새 값(new value)을 만든다는 점을 기억하라.
점 {anchorName fourAndThree}`fourAndThree`가 주어졌다고 하자.

```anchor fourAndThree
def fourAndThree : Point :=
  { x := 4.3, y := 3.4 }
```

이를 평가하고, 이어서 {anchorName zeroX}`zeroX`를 이용해 갱신한 값을 평가한 뒤, 다시 원래 값을 평가하면 처음 값이 그대로 남아 있음을 볼 수 있다.

```anchorTerm fourAndThreeEval
#eval fourAndThree
```


```anchorInfo fourAndThreeEval
{ x := 4.300000, y := 3.400000 }
```


```anchorTerm zeroXFourAndThreeEval
#eval zeroX fourAndThree
```


```anchorInfo zeroXFourAndThreeEval
{ x := 0.000000, y := 3.400000 }
```


```anchorTerm fourAndThreeEval
#eval fourAndThree
```


```anchorInfo fourAndThreeEval
{ x := 4.300000, y := 3.400000 }
```


원래 구조체를 바꾸지 않는다는 사실의 한 가지 결과는, 새 값을 옛 값으로부터 계산하는 경우를 더 쉽게 추론(reason)할 수 있다는 점이다.
예전 구조체를 가리키는 모든 참조(reference)는 새 값들 속에서도 여전히 같은 필드 값을 가리킨다.




# 내부 동작
%%%
tag := "behind-the-scenes"
%%%

모든 구조체는 _생성자(constructor)_ 를 가진다.
여기서 “생성자”라는 용어는 혼동의 원인이 될 수 있다.
Java나 Python 같은 언어의 생성자와 달리, Lean의 생성자는 데이터형(datatype)이 초기화될 때 실행되는 임의의 코드(arbitrary code)가 아니다.
대신 생성자는 새로 할당된 데이터 구조(data structure)에 저장할 데이터를 단순히 모을 뿐이다.
데이터를 전처리(pre-process)하거나 잘못된 인수를 거부하는 사용자 정의 생성자(custom constructor)는 제공할 수 없다.
이는 사실상 “생성자”라는 단어가 두 맥락(context)에서 서로 다르지만 관련된 의미를 갖는 경우이다.


기본적으로 {lit}`S`라는 이름의 구조체 생성자는 {lit}`S.mk`라고 불린다.
여기서 {lit}`S`는 네임스페이스 한정자(namespace qualifier)이고, {lit}`mk`는 생성자 자체의 이름이다.
중괄호 초기화 구문 대신 생성자를 직접 적용(application)할 수도 있다.

```anchorTerm checkPointMk
#check Point.mk 1.5 2.8
```

하지만 이것은 일반적으로 좋은 Lean 스타일(style)로 여겨지지 않으며, Lean도 피드백을 줄 때 표준 구조체 초기화 구문을 사용한다.

```anchorInfo checkPointMk
{ x := 1.5, y := 2.8 } : Point
```


생성자는 함수 타입(function type)을 가지므로, 함수가 기대되는 어디서든 사용할 수 있다.
예를 들어 {anchorName Pointmk}`Point.mk`는 {anchorName Point}`Float` 두 개({anchorName Point}`x`, {anchorName Point}`y`에 해당)를 받아 새 {anchorName Point}`Point`를 반환하는 함수이다.

```anchorTerm Pointmk
#check (Point.mk)
```

```anchorInfo Pointmk
Point.mk : Float → Float → Point
```

구조체의 생성자 이름을 바꾸려면, 이름 앞에 콜론 두 개를 쓴다.
예를 들어 {anchorName Pointmk}`Point.mk` 대신 {anchorName PointCtorNameName}`Point.point`를 사용하려면 다음과 같이 쓴다.

```anchor PointCtorName
structure Point where
  point ::
  x : Float
  y : Float
```

생성자 외에도, 구조체의 각 필드마다 접근자 함수(accessor function)가 하나씩 정의된다.
이 함수들은 구조체의 네임스페이스 안에서 필드와 같은 이름을 가진다.
{anchorName Point}`Point`에 대해서는 접근자 함수 {anchorName Pointx}`Point.x`, {anchorName Pointy}`Point.y`가 생성된다.

```anchorTerm Pointx
#check (Point.x)
```

```anchorInfo Pointx
Point.x : Point → Float
```

```anchorTerm Pointy
#check (Point.y)
```

```anchorInfo Pointy
Point.y : Point → Float
```


사실, 중괄호 구조체 생성 구문이 내부적으로 구조체 생성자 호출(call)로 바뀌는 것과 마찬가지로, 앞서 {anchorName addPoints}`addPoints`를 정의할 때 사용한 {anchorName addPoints}`x` 구문도 내부적으로 {anchorName addPoints}`x` 접근자 호출로 바뀐다.
즉, {anchorTerm originx}`#eval origin.x`와 {anchorTerm originx1}`#eval Point.x origin`은 모두 다음을 산출한다.

```anchorInfo originx1
0.000000
```


접근자 점 표기법(accessor dot notation)은 구조체 필드뿐 아니라 다른 함수에도 사용할 수 있다.
여러 개의 인수를 받는 함수에도 사용할 수 있다.
보다 일반적으로 접근자 표기법은 {lit}`TARGET.f ARG1 ARG2 ...` 형식을 갖는다.
{lit}`TARGET`의 타입이 {lit}`T`이면 {lit}`T.f`라는 이름의 함수가 호출된다.
{lit}`TARGET`은 타입 {lit}`T`의 가장 왼쪽 인수(leftmost argument)가 되며, 이는 흔히 첫 번째 인수이지만 반드시 그렇지는 않다. 그리고 {lit}`ARG1 ARG2 ...`는 나머지 인수로 차례로 제공된다.
예를 들어 {anchorName stringAppend}`String.append`는, {anchorName Inline}`String`이 {anchorName stringAppendDot}`append` 필드를 가진 구조체가 아님에도 불구하고, 문자열에서 접근자 표기법으로 호출할 수 있다.

```anchorTerm stringAppendDot
#eval "one string".append " and another"
```

```anchorInfo stringAppendDot
"one string and another"
```

이 예에서 {lit}`TARGET`은 {anchorTerm stringAppendDot}`"one string"`을, {lit}`ARG1`은 {anchorTerm stringAppendDot}`" and another"`를 나타낸다.

함수 {anchorName modifyBoth}`Point.modifyBoth`({lit}`Point` 네임스페이스 안에서 정의된 {anchorName modifyBothTest}`modifyBoth`)는 {anchorName Point}`Point`의 두 필드에 모두 같은 함수를 적용한다.

```anchor modifyBoth
def Point.modifyBoth (f : Float → Float) (p : Point) : Point :=
  { x := f p.x, y := f p.y }
```

{anchorName Point}`Point` 인수가 함수 인수 뒤에 오더라도, 이 함수 역시 점 표기법과 함께 사용할 수 있다.

```anchorTerm modifyBothTest
#eval fourAndThree.modifyBoth Float.floor
```

```anchorInfo modifyBothTest
{ x := 4.000000, y := 3.000000 }
```

이 경우 {lit}`TARGET`은 {anchorName fourAndThree}`fourAndThree`를, {lit}`ARG1`은 {anchorName modifyBothTest}`Float.floor`를 나타낸다.
접근자 표기법의 대상(target)은 반드시 첫 번째 인수가 아니라, 타입이 맞는 첫 번째 인수 위치에 들어가기 때문이다.

# 연습문제
%%%
tag := "structure-exercises"
%%%

 * 높이(height), 너비(width), 깊이(depth)를 각각 {anchorName RectangularPrism}`Float`로 담는 {anchorName RectangularPrism}`RectangularPrism`이라는 구조체를 정의하라.
 * 직육면체의 부피(volume)를 계산하는 함수 {anchorTerm RectangularPrism}`volume : RectangularPrism → Float`를 정의하라.
 * 양 끝점(endpoint)으로 선분(line segment)을 나타내는 {anchorName RectangularPrism}`Segment` 구조체를 정의하고, 선분의 길이(length)를 계산하는 함수 {lit}`length : Segment → Float`를 정의하라. {anchorName RectangularPrism}`Segment`는 필드를 최대 두 개만 가져야 한다.
 * {anchorName RectangularPrism}`RectangularPrism` 선언으로 어떤 이름(name)들이 도입되는가?
 * 다음 {anchorName Hamster}`Hamster`, {anchorName Book}`Book` 선언으로 어떤 이름들이 도입되는가? 그 타입은 무엇인가?

    ```anchor Hamster
    structure Hamster where
      name : String
      fluffy : Bool
    ```

    ```anchor Book
    structure Book where
      makeBook ::
      title : String
      author : String
      price : Float
    ```
