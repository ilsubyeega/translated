import VersoManual
import TPiL.Examples

open Verso.Genre Manual
open TPiL

#doc (Manual) "구조체와 레코드(Structures and Records)" =>
%%%
tag := "structures-and-records"
%%%

우리는 Lean의 기초 체계(foundational system)에 귀납적 타입(inductive types)이 포함되어 있음을 이미 보았습니다. 더 나아가, 타입 우주(type universes), 의존 화살표 타입(dependent arrow types), 귀납적 타입만을 바탕으로도 방대한 수학 체계(mathematics)를 구축할 수 있다는 것이 놀라운 사실임을 지적했습니다. 나머지 모든 것은 거기에서 따라 나옵니다. Lean 표준 라이브러리(standard library)에는 귀납적 타입의 많은 사례들(예: `Nat`, `Prod`, `List`)이 있으며, 심지어 논리 연결사(logical connectives)도 귀납적 타입을 사용해 정의됩니다.

재귀적이지 않은(non-recursive) 귀납적 타입 가운데 생성자(constructor)가 하나뿐인 것을 _구조체(structure)_ 또는 _레코드(record)_ 라고 부릅니다. 곱 타입(product type)은 구조체이며, 의존 곱(dependent product, Sigma) 타입도 구조체입니다. 일반적으로 구조체 `S`를 정의할 때는, `S`의 각 인스턴스(instance)를 “분해(destruct)”하여 그 필드(fields)에 저장된 값을 꺼낼 수 있도록 _사영(projection)_ 함수들을 함께 정의합니다. 한 쌍(pair)의 첫째 요소와 둘째 요소를 반환하는 `Prod.fst`와 `Prod.snd`가 그러한 사영의 예입니다.

프로그램을 작성하거나 수학을 형식화(formalizing)할 때는 많은 필드를 포함하는 구조체를 정의하는 일이 흔합니다. Lean이 제공하는 `structure` 명령(command)은 이런 과정을 지원하는 기반(infrastructure)을 제공합니다. 이 명령을 사용해 구조체를 정의하면 Lean은 모든 사영 함수를 자동으로 생성합니다. 또한 `structure` 명령은 이미 정의된 구조체를 바탕으로 새로운 구조체를 정의할 수 있게 합니다. 나아가 Lean은 주어진 구조체의 인스턴스를 정의하기 위한 편리한 표기법(notation)도 제공합니다.

# 구조체 선언하기(Declaring Structures)
%%%
tag := "declaring-structures"
%%%

`structure` 명령은 본질적으로 귀납적 데이터 타입(inductive data types)을 정의하기 위한 “프런트엔드(front end)”입니다. 모든 `structure` 선언은 같은 이름을 가진 이름공간(namespace)을 도입합니다. 일반적인 형태는 다음과 같습니다.

```
    structure <name> <parameters> <parent-structures> where
      <constructor> :: <fields>
```

대부분의 부분은 선택적(optional)입니다. 예를 하나 보겠습니다.

```lean
structure Point (α : Type u) where
  mk ::
  x : α
  y : α
```

```
structure Point (α : Type u) where
  mk ::
  x : α
  y : α
variable (p : Point α) (a b : α)
```

`Point` 타입의 값(values)은 `Point.mk a b`를 사용해 만들고, 점(point) `p`의 필드에는 `Point.x p`, `Point.y p`로 접근합니다. (`p.x`, `p.y`도 가능합니다. 이는 아래에서 설명합니다.) `structure` 명령은 유용한 재귀자(recursors)와 정리(theorems)도 함께 생성합니다. 위 선언에 대해 생성되는 구성물(constructions) 몇 가지는 다음과 같습니다.

```lean
structure Point (α : Type u) where
  mk ::
  x : α
  y : α

-- a Type
#check Point

-- the eliminator
#check @Point.rec

-- the constructor
#check @Point.mk -- @Point.mk : {α : Type u_1} → α → α → Point α

-- a projection
#check @Point.x -- @Point.x : {α : Type u_1} → Point α → α

-- a projection
#check @Point.y -- @Point.y : {α : Type u_1} → Point α → α
```

생성자 이름을 따로 지정하지 않으면 기본적으로 `mk`라는 이름이 붙습니다.

아래는 자동 생성된 구성물을 사용하는 간단한 정리들과 표현식들입니다. 평소처럼 `open Point` 명령을 사용하면 `Point` 접두사를 피할 수 있습니다.

```lean
structure Point (α : Type u) where
  x : α
  y : α

#eval Point.x (Point.mk 10 20) -- 10

#eval Point.y (Point.mk 10 20) -- 20

open Point

example (a b : α) : x (mk a b) = a :=
  rfl

example (a b : α) : y (mk a b) = b :=
  rfl
```

```
structure Point (α : Type u) where
  x : α
  y : α
variable (p : Point Nat)
```

`p : Point Nat`가 주어졌을 때 점 표기법(dot notation) `p.x`는 `Point.x p`의 축약형(shorthand)입니다. 이것은 구조체의 필드에 접근하는 편리한 방법을 제공합니다.

```lean
structure Point (α : Type u) where
 x : α
 y : α

def p := Point.mk 10 20

#check p.x  -- p.x : Nat
#eval p.x   -- 10
#eval p.y   -- 20
```

점 표기법은 레코드(record)의 사영(projections)에 접근할 때뿐 아니라, 같은 이름의 이름공간(namespace)에 정의된 함수를 적용할 때에도 편리합니다. 앞서 논리곱(Conjunction) 절에서 보았듯이, `p`가 `Point` 타입을 가지면 표현식 `p.foo`는 `foo`의 첫 번째 비암묵적(non-implicit) 인자가 `Point` 타입일 때 `Point.foo p`로 해석됩니다. 따라서 아래 예제에서 `p.add q`는 `Point.add p q`의 축약형입니다.

```lean
structure Point (α : Type u) where
  x : α
  y : α
deriving Repr

def Point.add (p q : Point Nat) :=
  mk (p.x + q.x) (p.y + q.y)

def p : Point Nat := Point.mk 1 2
def q : Point Nat := Point.mk 3 4

#eval p.add q  -- { x := 4, y := 6 }
```

```
structure Point (α : Type u) where
  x : α
  y : α
deriving Repr

variable {α : Type u}
```

다음 장에서는 `α`에 덧셈(addition) 연산이 있다는 가정 아래, `add`와 같은 함수를 `Point Nat`에만이 아니라 더 일반적으로 `Point α`의 원소들에 대해 작동하도록 정의하는 방법을 배우게 됩니다.

더 일반적으로, `p : Point`일 때 표현식 `p.foo x y z`가 주어지면, Lean은 `Point.foo`의 인자들 가운데 타입이 `Point`인 첫 번째 위치에 `p`를 삽입합니다. 예를 들어 아래의 스칼라 곱(scalar multiplication) 정의에서 `p.smul 3`은 `Point.smul 3 p`로 해석됩니다.

```lean
structure Point (α : Type u) where
 x : α
 y : α
 deriving Repr

def Point.smul (n : Nat) (p : Point Nat) :=
  Point.mk (n * p.x) (n * p.y)

def p : Point Nat := Point.mk 1 2

#eval p.smul 3  -- { x := 3, y := 6 }

example {p : Point Nat} : p.smul 3 = Point.smul 3 p := rfl
```

`List.map` 함수도 비슷한 방식으로 자주 사용됩니다. 이 함수는 리스트를 두 번째 비암묵적 인자로 받습니다.

```lean
#check @List.map

def xs : List Nat := [1, 2, 3]
def f : Nat → Nat := fun x => x * x

#eval xs.map f  -- [1, 4, 9]

example {xs : List α} {f : α → β} :
    xs.map f = List.map f xs :=
  rfl
```

여기서 `xs.map f`는 `List.map f xs`로 해석됩니다.

# 객체(Objects)
%%%
tag := "objects"
%%%

우리는 지금까지 구조체 타입(structure type)의 원소(elements)를 만들기 위해 생성자(constructor)를 사용해 왔습니다. 하지만 필드가 많은 구조체에서는, 필드가 정의된 순서를 기억해야 하므로 이것이 불편할 때가 많습니다. 그래서 Lean은 구조체 타입의 원소를 정의하기 위한 다음과 같은 대안 표기법을 제공합니다.

```
    { (<field-name> := <expr>)* : structure-type }
    or
    { (<field-name> := <expr>)* }
```

구조체 이름을 기대 타입(expected type)으로부터 추론할 수 있다면 `: structure-type` 접미사는 생략할 수 있습니다. 예를 들어 우리는 이 표기법을 사용하여 “점(points)”을 정의할 수 있습니다. 필드들이 지정되는 순서는 중요하지 않으므로, 아래 표현식들은 모두 같은 점을 정의합니다.

```lean
structure Point (α : Type u) where
  x : α
  y : α

#check { x := 10, y := 20 : Point Nat }  -- { x := 10, y := 20 } : Point Nat

#check { y := 20, x := 10 : Point _ } -- { x := 10, y := 20 } : Point Nat

#check ({ x := 10, y := 20 } : Point Nat) -- { x := 10, y := 20 } : Point Nat

example : Point Nat :=
  { y := 20, x := 10 }
```

필드는 중괄호를 사용해 암묵적(implicit)으로 표시할 수 있습니다. 암묵적 필드(implicit fields)는 생성자(constructor)의 암묵적 매개변수(implicit parameters)가 됩니다.

필드의 값을 지정하지 않으면 Lean은 그것을 추론하려고 시도합니다. 지정하지 않은 필드를 추론할 수 없으면, 대응하는 자리표시자(placeholder)를 합성(synthesize)할 수 없다는 오류를 표시합니다.

```lean
structure MyStruct where
    {α : Type u}
    {β : Type v}
    a : α
    b : β

#check { a := 10, b := true : MyStruct }
```

_레코드 갱신(record update)_도 흔한 연산인데, 이는 기존 레코드 객체(old record object)의 하나 이상의 필드 값을 수정하여 새로운 레코드 객체를 만드는 것을 뜻합니다. Lean에서는, 레코드 명세(specification) 안에서 값이 할당되지 않은 필드들을 앞서 정의된 구조체 객체 `s`에서 가져오도록 지정할 수 있습니다. 이를 위해 필드 할당 앞에 `s with`를 덧붙입니다. 둘 이상의 레코드 객체가 제공되면, Lean은 지정되지 않은 필드를 포함하는 객체를 찾을 때까지 그것들을 순서대로 방문합니다. 모든 객체를 방문한 뒤에도 필드 이름 가운데 일부가 여전히 미지정 상태이면 Lean은 오류를 발생시킵니다.

```lean
structure Point (α : Type u) where
  x : α
  y : α
deriving Repr

def p : Point Nat :=
  { x := 1, y := 2 }

#eval { p with y := 3 }  -- { x := 1, y := 3 }

#eval { p with x := 4 }  -- { x := 4, y := 2 }

structure Point3 (α : Type u) where
  x : α
  y : α
  z : α

def q : Point3 Nat :=
  { x := 5, y := 5, z := 5 }

def r : Point3 Nat :=
  { p, q with x := 6 }

example : r.x = 6 := rfl
example : r.y = 2 := rfl
example : r.z = 5 := rfl
```

# 상속(Inheritance)
%%%
tag := "inheritance"
%%%

기존 구조체에 새 필드를 추가함으로써 그것을 _확장(extend)_ 할 수 있습니다. 이 기능을 사용하면 _상속(inheritance)_의 한 형태를 흉내낼 수 있습니다.

```lean
structure Point (α : Type u) where
  x : α
  y : α

inductive Color where
  | red | green | blue

structure ColorPoint (α : Type u) extends Point α where
  c : Color
```

다음 예에서는 다중 상속(multiple inheritance)을 사용해 구조체를 정의한 뒤, 부모 구조체(parent structures)의 객체들을 사용해 하나의 객체를 정의합니다.

```lean
structure Point (α : Type u) where
  x : α
  y : α
  z : α

structure RGBValue where
  red : Nat
  green : Nat
  blue : Nat

structure RedGreenPoint (α : Type u) extends Point α, RGBValue where
  no_blue : blue = 0

def p : Point Nat :=
  { x := 10, y := 10, z := 20 }

def rgp : RedGreenPoint Nat :=
  { p with red := 200, green := 40, blue := 0, no_blue := rfl }

example : rgp.x   = 10 := rfl
example : rgp.red = 200 := rfl
```
