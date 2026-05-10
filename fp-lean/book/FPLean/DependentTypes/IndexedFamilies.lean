import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.DependentTypes"

#doc (Manual) "색인된 패밀리(indexed families)" =>
%%%
tag := "indexed-families"
%%%

다형적(polymorphic) 귀납 타입(inductive type)은 타입 인수(type argument)를 받는다.
예를 들어 {moduleName}`List`는 리스트 항목(entry)의 타입을 결정하는 인수를 받고, {moduleName}`Except`는 예외(exception)나 값(value)의 타입을 결정하는 인수들을 받는다.
이처럼 데이터형(datatype)의 모든 생성자(constructor)에서 동일한 타입 인수를 _매개변수(parameter)_ 라고 부른다.

하지만 귀납 타입의 인수가 모든 생성자에서 반드시 같아야 하는 것은 아니다.
생성자의 선택에 따라 타입의 인수가 달라지는 귀납 타입을 _색인된 패밀리(indexed family)_ 라고 하고, 이렇게 달라지는 인수를 _인덱스(index)_ 라고 한다.
색인된 패밀리의 대표적인 입문 예제는 항목의 타입뿐 아니라 리스트 길이까지 담고 있는 리스트 타입이며, 관례적으로 이를 “벡터(vector)”라고 부른다.

```anchor Vect
inductive Vect (α : Type u) : Nat → Type u where
   | nil : Vect α 0
   | cons : α → Vect α n → Vect α (n + 1)
```

세 개의 {anchorName vect3}`String`을 담는 벡터의 타입에는, 그것이 세 개의 {anchorName vect3}`String`을 담고 있다는 사실이 포함된다.

```anchor vect3
example : Vect String 3 :=
  .cons "one" (.cons "two" (.cons "three" .nil))
```

함수 선언(function declaration)은 콜론 앞에 일부 인수를 두어 정의 전체에서 사용 가능하다고 밝힐 수 있고, 콜론 뒤에 일부 인수를 두어 그 인수들에 대해 패턴 매칭(pattern matching)하며 경우별로 함수를 정의하겠다는 뜻을 나타낼 수 있다.
귀납 데이터형도 비슷한 원리를 가진다.
인수 {anchorName Vect}`α`는 데이터형 선언의 맨 위, 즉 콜론 앞에서 이름이 붙어 있으며, 이는 이 인수가 매개변수여서 정의 안에 나타나는 모든 {anchorName Vect}`Vect`에서 첫 번째 인수로 반드시 제공되어야 함을 뜻한다.
반면 {anchorName Vect}`Nat` 인수는 콜론 뒤에 나타나며, 이는 이 인수가 달라질 수 있는 인덱스임을 뜻한다.
실제로 {anchorName Vect}`nil`과 {anchorName Vect}`cons` 생성자 선언 안에 있는 세 개의 {anchorName Vect}`Vect`는 모두 첫 번째 인수로 {anchorName Vect}`α`를 일관되게 사용하지만, 두 번째 인수는 각 경우마다 다르다.

{anchorName Vect}`nil`의 선언은 그것이 타입 {anchorTerm Vect}`Vect α 0`의 생성자라고 말한다.
이는 {anchorName nilNotLengthThree}`Vect.nil`을 {anchorTerm nilNotLengthThree}`Vect String 3`가 기대되는 맥락(context)에서 쓰는 것이 타입 오류(type error)라는 뜻이다.
이는 {anchorTerm otherEx}`[1, 2, 3]`을 {anchorTerm otherEx}`List String`을 기대하는 맥락에서 사용하는 것이 타입 오류인 것과 정확히 같은 종류의 문제다.
```anchor nilNotLengthThree
example : Vect String 3 := Vect.nil
```
```anchorError nilNotLengthThree
타입 불일치(Type mismatch)
  Vect.nil
다음 타입을 가집니다
  Vect ?m.3 0
하지만 기대되는 타입은 다음과 같습니다
  Vect String 3
```
이 예시에서 {anchorTerm Vect}`0`과 {anchorTerm nilNotLengthThree}`3` 사이의 불일치(mismatch)는, 이 둘이 타입 자체가 아님에도 불구하고, 다른 어떤 타입 불일치와도 정확히 같은 역할을 한다.
메시지에 있는 메타변수(metavariable)는 무시해도 되는데, 이는 {anchorName otherEx}`Vect.nil`이 어떤 원소 타입(element type)이든 가질 수 있음을 뜻할 뿐이기 때문이다.

색인된 패밀리를 _패밀리_ 라고 부르는 이유는, 서로 다른 인덱스 값(index value)에 따라 사용할 수 있는 생성자가 달라질 수 있기 때문이다.
어떤 의미에서는 색인된 패밀리는 하나의 타입이라기보다 서로 연관된 타입들의 모음(collection of related types)이며, 인덱스 값을 고르는 일은 그 모음에서 하나의 타입을 고르는 일과도 같다.
{anchorName Vect}`Vect`에 인덱스 {anchorTerm otherEx}`5`를 선택하면 생성자 {anchorName Vect}`cons`만 사용할 수 있고, 인덱스 {anchorTerm Vect}`0`을 선택하면 {anchorName Vect}`nil`만 사용할 수 있다.

인덱스가 아직 알려지지 않았다면(예를 들어 변수를 통해 주어졌다면), 그 값이 알려질 때까지는 어떤 생성자도 사용할 수 없다.
길이에 {anchorName nilNotLengthN}`n`을 사용하면 {anchorName otherEx}`Vect.nil`도 {anchorName consNotLengthN}`Vect.cons`도 쓸 수 없다.
변수 {anchorName nilNotLengthN}`n`이 {anchorTerm Vect}`0`과 맞는 {anchorName Vect}`Nat`을 뜻하는지, 아니면 {anchorTerm Vect}`n + 1`과 맞는 값을 뜻하는지 알 방법이 없기 때문이다.
```anchor nilNotLengthN
example : Vect String n := Vect.nil
```
```anchorError nilNotLengthN
타입 불일치(Type mismatch)
  Vect.nil
다음 타입을 가집니다
  Vect ?m.2 0
하지만 기대되는 타입은 다음과 같습니다
  Vect String n
```
```anchor consNotLengthN
example : Vect String n := Vect.cons "Hello" (Vect.cons "world" Vect.nil)
```
```anchorError consNotLengthN
타입 불일치(Type mismatch)
  Vect.cons "Hello" (Vect.cons "world" Vect.nil)
다음 타입을 가집니다
  Vect String (0 + 1 + 1)
하지만 기대되는 타입은 다음과 같습니다
  Vect String n
```

리스트 길이가 타입의 일부가 되면 타입이 더 많은 정보를 담게 된다.
예를 들어 {anchorName replicateStart}`Vect.replicate`는 주어진 값의 복사본 여러 개를 담은 {anchorName replicateStart}`Vect`를 만드는 함수다.
이를 정확히 표현하는 타입은 다음과 같다.
```anchor replicateStart
def Vect.replicate (n : Nat) (x : α) : Vect α n := _
```
인수 {anchorName replicateStart}`n`이 결과의 길이로 나타난다.
밑줄 플레이스홀더(underscore placeholder)와 함께 출력되는 메시지는 지금 해결해야 할 과제를 보여 준다.
```anchorError replicateStart
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
α : Type u_1
n : Nat
x : α
⊢ Vect α n
```

색인된 패밀리를 다룰 때는, Lean이 생성자의 인덱스와 기대 타입(expected type)의 인덱스가 일치함을 볼 수 있을 때만 생성자를 적용할 수 있다.
하지만 여기서 두 생성자 중 어느 것도 {anchorName replicateStart}`n`과 일치하는 인덱스를 갖지 않는다.
{anchorName Vect}`nil`은 {anchorName otherEx}`Nat.zero`와 맞고, {anchorName Vect}`cons`는 {anchorName otherEx}`Nat.succ`와 맞는다.
앞선 타입 오류 예제와 마찬가지로, 변수 {anchorName Vect}`n`은 함수 인수로 어떤 {anchorName Vect}`Nat`이 주어지느냐에 따라 둘 중 어느 쪽이든 될 수 있다.
해결책은 패턴 매칭을 사용해 가능한 두 경우를 모두 고려하는 것이다.
```anchor replicateMatchOne
def Vect.replicate (n : Nat) (x : α) : Vect α n :=
  match n with
  | 0 => _
  | k + 1 => _
```
{anchorName replicateStart}`n`이 기대 타입 안에 나타나므로, {anchorName replicateStart}`n`에 대한 패턴 매칭은 매치(match)의 두 가지 경우에서 기대 타입을 _정제(refine)_ 한다.
첫 번째 밑줄에서 기대 타입은 {lit}`Vect α 0`이 된다.
```anchorError replicateMatchOne
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
α : Type u_1
n : Nat
x : α
⊢ Vect α 0
```
두 번째 밑줄에서는 {lit}`Vect α (k + 1)`이 된다.
```anchorError replicateMatchTwo
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
α : Type u_1
n : Nat
x : α
k : Nat
⊢ Vect α (k + 1)
```
패턴 매칭이 값의 구조를 밝혀낼 뿐 아니라 프로그램의 타입도 정제할 때, 이를 _의존적 패턴 매칭(dependent pattern matching)_ 이라고 부른다.

정제된 타입 덕분에 생성자를 적용할 수 있게 된다.
첫 번째 밑줄은 {anchorName otherEx}`Vect.nil`과 맞고, 두 번째는 {anchorName consNotLengthN}`Vect.cons`와 맞는다.
```anchor replicateMatchFour
def Vect.replicate (n : Nat) (x : α) : Vect α n :=
  match n with
  | 0 => .nil
  | k + 1 => .cons _ _
```
{anchorName replicateMatchFour}`.cons` 아래 첫 번째 밑줄은 타입 {anchorName replicateMatchFour}`α`여야 한다.
사용 가능한 {anchorName replicateMatchFour}`α`가 하나 있는데, 바로 {anchorName replicateMatchFour}`x`다.
```anchorError replicateMatchFour
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
α : Type u_1
n : Nat
x : α
k : Nat
⊢ α
```
두 번째 밑줄은 {lit}`Vect α k`여야 하며, 이는 {anchorName replicate}`replicate`에 대한 재귀 호출(recursive call)로 만들 수 있다.
```anchorError replicateMatchFive
플레이스홀더(placeholder)를 합성하는 방법을 알 수 없습니다
문맥(context):
α : Type u_1
n : Nat
x : α
k : Nat
⊢ Vect α k
```
여기 최종 정의가 있다.

```anchor replicate
def Vect.replicate (n : Nat) (x : α) : Vect α n :=
  match n with
  | 0 => .nil
  | k + 1 => .cons x (replicate k x)
```

함수를 작성하는 동안 도움을 줄 뿐 아니라, {anchorName replicate}`Vect.replicate`의 정보량 많은 타입은 클라이언트 코드(client code)가 소스 코드를 읽지 않고도 여러 예상 밖의 함수 구현을 배제할 수 있게 해 준다.
리스트용 {anchorName listReplicate}`replicate` 버전은 잘못된 길이의 리스트를 만들어도 될 수 있다.

```anchor listReplicate
def List.replicate (n : Nat) (x : α) : List α :=
  match n with
  | 0 => []
  | k + 1 => x :: x :: replicate k x
```
하지만 {anchorName replicateOops}`Vect.replicate`에서 같은 실수를 하면 타입 오류가 된다.
```anchor replicateOops
def Vect.replicate (n : Nat) (x : α) : Vect α n :=
  match n with
  | 0 => .nil
  | k + 1 => .cons x (.cons x (replicate k x))
```
```anchorError replicateOops
적용(application) 타입이 일치하지 않습니다: 인수(argument)
  cons x (replicate k x)
다음 타입을 가집니다
  Vect α (k + 1)
하지만 기대되는 타입은 다음과 같습니다
  Vect α k
다음 적용(application)에서
  cons x (cons x (replicate k x))
```

함수 {anchorName otherEx}`List.zip`은 두 리스트를 결합하여, 첫 번째 리스트의 첫 항목과 두 번째 리스트의 첫 항목을 짝짓고, 그다음 둘째 항목끼리 짝짓는 식으로 진행한다.
{anchorName otherEx}`List.zip`은 미국 오리건주(Oregon)의 가장 높은 산 세 개와 덴마크(Denmark)의 가장 높은 산 세 개를 짝짓는 데 사용할 수 있다.
```anchorTerm zip1
["Mount Hood",
 "Mount Jefferson",
 "South Sister"].zip ["Møllehøj", "Yding Skovhøj", "Ejer Bavnehøj"]
```
결과는 세 쌍(pair)으로 이루어진 리스트다.
```anchorTerm zip1
[("Mount Hood", "Møllehøj"),
 ("Mount Jefferson", "Yding Skovhøj"),
 ("South Sister", "Ejer Bavnehøj")]
```
리스트 길이가 서로 다를 때는 어떻게 해야 하는지가 다소 불분명하다.
많은 언어와 마찬가지로 Lean은 한쪽 리스트의 남는 항목을 무시하기로 선택한다.
예를 들어 오리건의 가장 높은 산 다섯 개의 높이와 덴마크의 가장 높은 산 세 개의 높이를 결합하면 세 쌍이 나온다.
즉,
```anchorTerm zip2
[3428.8, 3201, 3158.5, 3075, 3064].zip [170.86, 170.77, 170.35]
```
을 평가하면
```anchorTerm zip2
[(3428.8, 170.86), (3201, 170.77), (3158.5, 170.35)]
```
가 된다.

이 접근법은 항상 답을 돌려준다는 점에서 편리하지만, 리스트 길이가 의도치 않게 다를 때 데이터를 버릴 위험이 있다.
F#은 다른 접근을 취한다.
F#의 {fsharp}`List.zip`은 길이가 맞지 않으면 예외(exception)를 던진다. 이는 다음 {lit}`fsi` 세션에서 볼 수 있다.
```fsharp
> List.zip [3428.8; 3201.0; 3158.5; 3075.0; 3064.0] [170.86; 170.77; 170.35];;
```
```fsharpError
System.ArgumentException: The lists had different lengths.
list2 is 2 elements shorter than list1 (Parameter 'list2')
   at Microsoft.FSharp.Core.DetailedExceptions.invalidArgDifferentListLength[?](String arg1, String arg2, Int32 diff) in /builddir/build/BUILD/dotnet-v3.1.424-SDK/src/fsharp.3ef6f0b514198c0bfa6c2c09fefe41a740b024d5/src/fsharp/FSharp.Core/local.fs:line 24
   at Microsoft.FSharp.Primitives.Basics.List.zipToFreshConsTail[a,b](FSharpList`1 cons, FSharpList`1 xs1, FSharpList`1 xs2) in /builddir/build/BUILD/dotnet-v3.1.424-SDK/src/fsharp.3ef6f0b514198c0bfa6c2c09fefe41a740b024d5/src/fsharp/FSharp.Core/local.fs:line 918
   at Microsoft.FSharp.Primitives.Basics.List.zip[T1,T2](FSharpList`1 xs1, FSharpList`1 xs2) in /builddir/build/BUILD/dotnet-v3.1.424-SDK/src/fsharp.3ef6f0b514198c0bfa6c2c09fefe41a740b024d5/src/fsharp/FSharp.Core/local.fs:line 929
   at Microsoft.FSharp.Collections.ListModule.Zip[T1,T2](FSharpList`1 list1, FSharpList`1 list2) in /builddir/build/BUILD/dotnet-v3.1.424-SDK/src/fsharp/FSharp.Core/list.fs:line 466
   at <StartupCode$FSI_0006>.$FSI_0006.main@()
Stopped due to error
```
이 방식은 정보를 실수로 버리는 일은 막아 주지만, 프로그램을 충돌(crash)시키는 데에는 또 다른 어려움이 따른다.
Lean에서 이에 대응하는 방식은 {anchorName otherEx}`Option` 또는 {anchorName otherEx}`Except` 모나드(monad)를 사용하는 것일 텐데, 그 안전성이 그만한 부담을 정당화하지 못할 수도 있다.

:::paragraph
하지만 {anchorName Vect}`Vect`를 사용하면, 두 인수가 같은 길이를 가져야 한다는 사실을 타입으로 요구하는 {anchorName VectZip}`zip` 버전을 작성할 수 있다.

```anchor VectZip
def Vect.zip : Vect α n → Vect β n → Vect (α × β) n
  | .nil, .nil => .nil
  | .cons x xs, .cons y ys => .cons (x, y) (zip xs ys)
```

이 정의에는 두 인수가 모두 {anchorName otherEx}`Vect.nil`인 경우와, 둘 다 {anchorName consNotLengthN}`Vect.cons`인 경우만 패턴으로 들어 있다.
그런데 Lean은 이를, {anchorName otherEx}`List`에 대해 비슷한 정의를 내렸을 때 생기는 “빠진 경우(missing cases)” 오류 없이 받아들인다.
```anchor zipMissing
def List.zip : List α → List β → List (α × β)
  | [], [] => []
  | x :: xs, y :: ys => (x, y) :: zip xs ys
```
```anchorError zipMissing
빠진 경우(cases):
(List.cons _ _), []
[], (List.cons _ _)
```
:::

이는 첫 번째 패턴에서 사용한 생성자, 즉 {anchorName Vect}`nil`이나 {anchorName Vect}`cons`가 타입 검사기(type checker)의 길이 {anchorName VectZip}`n`에 대한 지식을 _정제(refine)_ 하기 때문이다.
첫 번째 패턴이 {anchorName Vect}`nil`이면, 타입 검사기는 길이가 {anchorTerm VectZipLen}`0`이었다는 사실까지 알아낼 수 있으므로 두 번째 패턴은 {anchorName Vect}`nil`일 수밖에 없다.
마찬가지로 첫 번째 패턴이 {anchorName Vect}`cons`이면, 타입 검사기는 길이가 어떤 {anchorName VectZipLen}`Nat` {anchorName VectZipLen}`k`에 대해 {anchorTerm VectZipLen}`k+1`이었다고 알 수 있으므로, 두 번째 패턴도 {anchorName Vect}`cons`일 수밖에 없다.
실제로 {anchorName Vect}`nil`과 {anchorName Vect}`cons`를 함께 쓰는 경우를 추가하면 타입 오류가 나는데, 이는 길이가 맞지 않기 때문이다.
```anchor zipExtraCons
def Vect.zip : Vect α n → Vect β n → Vect (α × β) n
  | .nil, .nil => .nil
  | .nil, .cons y ys => .nil
  | .cons x xs, .cons y ys => .cons (x, y) (zip xs ys)
```
```anchorError zipExtraCons
타입 불일치(Type mismatch)
  Vect.cons y ys
다음 타입을 가집니다
  Vect ?m.10 (?m.16 + 1)
하지만 기대되는 타입은 다음과 같습니다
  Vect β 0
```
길이 정제는 {anchorName VectZipLen}`n`을 명시적 인수(explicit argument)로 바꾸면 더 분명히 관찰할 수 있다.

```anchor VectZipLen
def Vect.zip : (n : Nat) → Vect α n → Vect β n → Vect (α × β) n
  | 0, .nil, .nil => .nil
  | k + 1, .cons x xs, .cons y ys => .cons (x, y) (zip k xs ys)
```

# 연습문제
%%%
tag := "indexed-families-exercises"
%%%

의존 타입으로 프로그래밍하는 감각을 익히려면 경험이 필요하며, 이 절의 연습문제는 매우 중요하다.
각 연습문제마다, 코드를 진행해 가며 실험하면서 타입 검사기가 어떤 실수는 잡아내고 어떤 실수는 잡아내지 못하는지 살펴보라.
이것은 오류 메시지에 대한 감각을 기르는 좋은 방법이기도 하다.

 * {anchorName VectZip}`Vect.zip`이 오리건의 가장 높은 산 세 개와 덴마크의 가장 높은 산 세 개를 결합할 때 올바른 답을 내는지 다시 확인하라.
   {anchorName Vect}`Vect`에는 {anchorName otherEx}`List` 같은 문법적 설탕(syntactic sugar)이 없으므로, 먼저 {anchorTerm exerciseDefs}`oregonianPeaks : Vect String 3`와 {anchorTerm exerciseDefs}`danishPeaks : Vect String 3`를 정의해 두면 도움이 된다.

 * 타입이 {anchorTerm exerciseDefs}`(α → β) → Vect α n → Vect β n`인 함수 {anchorName exerciseDefs}`Vect.map`을 정의하라.

 * 함수(function)를 사용해 {anchorName Vect}`Vect`의 항목들을 하나씩 결합하는 함수 {anchorName exerciseDefs}`Vect.zipWith`를 정의하라.
   이 함수의 타입은 {anchorTerm exerciseDefs}`(α → β → γ) → Vect α n → Vect β n → Vect γ n`이어야 한다.

 * 쌍(pair)의 {anchorName Vect}`Vect`를 두 개의 {anchorName Vect}`Vect`로 나누는 함수 {anchorName exerciseDefs}`Vect.unzip`을 정의하라. 타입은 {anchorTerm exerciseDefs}`Vect (α × β) n → Vect α n × Vect β n`이어야 한다.

 * {anchorName Vect}`Vect`의 _끝(end)_ 에 항목 하나를 추가하는 함수 {anchorName exerciseDefs}`Vect.push`를 정의하라. 타입은 {anchorTerm exerciseDefs}`Vect α n → α → Vect α (n + 1)`이어야 하며, {anchorTerm snocSnowy}`#eval Vect.push (.cons "snowy" .nil) "peaks"`는 {anchorInfo snocSnowy}`Vect.cons "snowy" (Vect.cons "peaks" (Vect.nil))`를 산출해야 한다.

 * {anchorName Vect}`Vect`의 순서를 뒤집는 함수 {anchorName exerciseDefs}`Vect.reverse`를 정의하라.

 * 다음 타입을 갖는 함수 {anchorName exerciseDefs}`Vect.drop`을 정의하라. {anchorTerm exerciseDefs}`(n : Nat) → Vect α (k + n) → Vect α k`.
   {anchorTerm ejerBavnehoej}`#eval danishPeaks.drop 2`가 {anchorInfo ejerBavnehoej}`Vect.cons "Ejer Bavnehøj" (Vect.nil)`를 산출하는지 확인하여 제대로 동작함을 검증하라.

 * {anchorName Vect}`Vect`에서 앞의 {anchorName take}`n`개 항목을 돌려주는, 타입 {anchorTerm take}`(n : Nat) → Vect α (k + n) → Vect α n`의 함수 {anchorName take}`Vect.take`를 정의하라. 예제를 하나 골라 잘 동작하는지 확인하라.
