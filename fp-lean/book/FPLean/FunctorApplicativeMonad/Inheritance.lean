import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso Code External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.FunctorApplicativeMonad"

#doc (Manual) "구조체와 상속" =>
%%%
tag := "structure-inheritance"
%%%

{anchorName ApplicativeLaws}`Functor`, {anchorName ApplicativeLaws}`Applicative`, {anchorName ApplicativeLaws}`Monad`의 전체 정의를 이해하려면 Lean의 또 다른 기능(feature), 즉 구조체 상속(structure inheritance)이 필요하다.
구조체 상속은 한 구조체 타입(structure type)이 다른 구조체의 인터페이스(interface)를 추가 필드(field)와 함께 제공하도록 해 준다.
이는 분류학적 관계(taxonomic relationship)가 분명한 개념을 모델링(modeling)할 때 유용하다.
예를 들어 신화적 생물(mythical creature)을 모델링한다고 하자.
이들 가운데는 큰 것도 있고, 작은 것도 있다.

```anchor MythicalCreature
structure MythicalCreature where
  large : Bool
deriving Repr
```
배후에서, {anchorName MythicalCreature}`MythicalCreature` 구조체를 정의하면 {anchorName MythicalCreatureMore}`mk`라는 단일 생성자(single constructor)를 가진 귀납적 타입(inductive type)이 만들어진다.
```anchor MythicalCreatureMk
#check MythicalCreature.mk
```
```anchorInfo MythicalCreatureMk
MythicalCreature.mk (large : Bool) : MythicalCreature
```
마찬가지로 생성자(constructor)에서 실제로 필드를 꺼내는 함수(function) {anchorName MythicalCreatureLarge}`MythicalCreature.large`도 만들어진다.
```anchor MythicalCreatureLarge
#check MythicalCreature.large
```
```anchorInfo MythicalCreatureLarge
MythicalCreature.large (self : MythicalCreature) : Bool
```

대부분의 옛 이야기에서 각 괴물(monster)은 어떤 방식으로든 물리칠 수 있다.
괴물에 대한 설명(description)에는 그것이 큰지 여부와 더불어 이런 정보도 포함되어야 한다.

```anchor Monster
structure Monster extends MythicalCreature where
  vulnerability : String
deriving Repr
```
헤더의 {anchorTerm Monster}`extends MythicalCreature`는 모든 괴물이 곧 신화적 생물이기도 하다는 뜻이다.
{anchorName Monster}`Monster`를 정의하려면 {anchorName Monster}`MythicalCreature`의 필드와 {anchorName Monster}`Monster`의 필드를 모두 제공해야 한다.
트롤(troll)은 큰 괴물이며 햇빛에 약하다.

```anchor troll
def troll : Monster where
  large := true
  vulnerability := "sunlight"
```

배후에서 상속은 합성(composition)을 사용해 구현된다.
생성자 {anchorName MonsterMk}`Monster.mk`는 {anchorName Monster}`MythicalCreature`를 인수(argument)로 받는다.
```anchor MonsterMk
#check Monster.mk
```
```anchorInfo MonsterMk
Monster.mk (toMythicalCreature : MythicalCreature) (vulnerability : String) : Monster
```
새 필드 각각의 값을 추출하는 함수를 정의하는 것에 더해, 타입이 {anchorTerm MonsterToCreature}`Monster → MythicalCreature`인 함수 {anchorTerm MonsterToCreature}`Monster.toMythicalCreature`도 정의된다.
이는 기반이 되는 생물(creature)을 꺼내는 데 사용할 수 있다.

Lean에서 상속 계층(inheritance hierarchy)을 따라 위로 올라가는 일은 객체지향 언어(object-oriented language)에서의 업캐스팅(upcasting)과 같지 않다.
업캐스트 연산자(upcast operator)는 파생 클래스(derived class)의 값을 부모 클래스(parent class)의 인스턴스(instance)로 취급하게 하지만, 값은 원래의 정체성과 구조를 유지한다.
그러나 Lean에서 상속 계층을 따라 위로 올라가면 실제로는 밑바탕 정보(underlying information)가 지워진다.
이를 확인하려면 {anchorTerm evalTrollCast}`troll.toMythicalCreature`를 평가한 결과를 보라.
```anchor evalTrollCast
#eval troll.toMythicalCreature
```
```anchorInfo evalTrollCast
{ large := true }
```
{anchorName MythicalCreature}`MythicalCreature`의 필드만 남는다.

{kw}`where` 문법(syntax)과 마찬가지로, 필드 이름을 적는 중괄호(curly brace) 표기 역시 구조체 상속과 함께 사용할 수 있다.

```anchor troll2
def troll : Monster := {large := true, vulnerability := "sunlight"}
```
하지만 기반 생성자(underlying constructor)에 위임하는 익명 꺾쇠 괄호(anonymous angle-bracket) 표기는 내부 세부 사항(internal detail)을 드러낸다.
```anchor wrongTroll1
def troll : Monster := ⟨true, "sunlight"⟩
```
```anchorError wrongTroll1
적용(application) 타입이 맞지 않습니다. 인수(argument)
  true
의 타입은
  Bool
이지만 기대되는 타입은
  MythicalCreature
입니다. 다음 적용에서:
  Monster.mk true
```
{anchorName MythicalCreatureMk}`MythicalCreature.mk`를 {anchorName troll3}`true`에 적용하기 위해서는 꺾쇠 괄호 한 겹이 더 필요하다.

```anchor troll3
def troll : Monster := ⟨⟨true⟩, "sunlight"⟩
```

Lean의 점 표기(dot notation)는 상속을 고려할 수 있다.
다르게 말하면, 기존의 {anchorName trollLargeNoDot}`MythicalCreature.large`를 {anchorName Monster}`Monster`에도 사용할 수 있으며, Lean은 {anchorName trollLargeNoDot}`MythicalCreature.large`를 호출하기 전에 {anchorTerm MonsterToCreature}`Monster.toMythicalCreature` 호출을 자동으로 삽입한다.
하지만 이는 점 표기를 사용할 때만 일어나며, 필드 조회 함수(field lookup function)를 일반 함수 호출 문법으로 적용하면 타입 오류(type error)가 발생한다.
```anchor trollLargeNoDot
#eval MythicalCreature.large troll
```
```anchorError trollLargeNoDot
적용(application) 타입이 맞지 않습니다. 인수(argument)
  troll
의 타입은
  Monster
이지만 기대되는 타입은
  MythicalCreature
입니다. 다음 적용에서:
  MythicalCreature.large troll
```
점 표기는 사용자 정의 함수(user-defined function)에서도 상속을 고려할 수 있다.
작은 생물(small creature)은 크지 않은 생물이다.

```anchor small
def MythicalCreature.small (c : MythicalCreature) : Bool := !c.large
```
{anchorTerm smallTroll}`troll.small`을 평가하면 {anchorTerm smallTroll}`false`가 나오지만, {anchorTerm smallTrollWrong}`MythicalCreature.small troll`을 평가하려고 하면 다음과 같은 결과가 나온다.
```anchorError smallTrollWrong
적용(application) 타입이 맞지 않습니다. 인수(argument)
  troll
의 타입은
  Monster
이지만 기대되는 타입은
  MythicalCreature
입니다. 다음 적용에서:
  MythicalCreature.small troll
```

# 다중 상속(multiple inheritance)
%%%
tag := "multiple-structure-inheritance"
%%%

도우미(helper)는 올바른 대가(payment)를 받으면 도움을 제공할 수 있는 신화적 생물이다.

```anchor Helper
structure Helper extends MythicalCreature where
  assistance : String
  payment : String
deriving Repr
```
예를 들어 _nisse_ 는 작은 엘프(elf)의 한 종류로, 맛있는 죽(porridge)을 주면 집안일을 도와주는 것으로 알려져 있다.

```anchor elf
def nisse : Helper where
  large := false
  assistance := "household tasks"
  payment := "porridge"
```

길들여진 트롤은 훌륭한 도우미가 된다.
이들은 하룻밤 만에 밭 전체를 갈아엎을 만큼 강하지만, 현재 처지에 만족하게 하려면 모형 염소(model goat)가 필요하다.
괴물 조수(monstrous assistant)는 괴물이면서 동시에 도우미이기도 한 존재다.

```anchor MonstrousAssistant
structure MonstrousAssistant extends Monster, Helper where
deriving Repr
```
이 구조체 타입(structure type)의 값은 두 부모 구조체(parent structure)의 필드를 모두 채워야 한다.

```anchor domesticatedTroll
def domesticatedTroll : MonstrousAssistant where
  large := true
  assistance := "heavy labor"
  payment := "toy goats"
  vulnerability := "sunlight"
```

부모 구조체 타입 둘 다 {anchorName MythicalCreature}`MythicalCreature`를 확장한다.
다중 상속을 순진하게 구현한다면, 이는 “다이아몬드 문제(diamond problem)”로 이어질 수 있다. 즉, 주어진 {anchorName MonstrousAssistant}`MonstrousAssistant`에서 {anchorName MythicalCreature}`large`에 도달할 때 어느 경로(path)를 택해야 하는지가 불분명해진다.
포함된 {anchorName Monster}`Monster`에서 {lit}`large`를 가져와야 할까, 아니면 포함된 {anchorName Helper}`Helper`에서 가져와야 할까?
Lean에서는 조부모 구조체(grandparent structure)로 가는 경로 가운데 처음 명시된 경로가 선택되고, 추가 부모 구조체의 필드는 새로운 구조체가 부모 둘을 직접 포함하도록 두는 대신 복사된다.

이는 {anchorName MonstrousAssistant}`MonstrousAssistant`의 생성자 시그니처(signature)를 살펴보면 알 수 있다.
```anchor checkMonstrousAssistantMk
#check MonstrousAssistant.mk
```
```anchorInfo checkMonstrousAssistantMk
MonstrousAssistant.mk (toMonster : Monster) (assistance payment : String) : MonstrousAssistant
```
이 생성자는 {anchorName Monster}`Monster`와, {anchorName Helper}`Helper`가 {anchorName MythicalCreature}`MythicalCreature` 위에 추가한 두 필드를 인수로 받는다.
마찬가지로, {anchorName MonstrousAssistantMore}`MonstrousAssistant.toMonster`는 생성자에서 {anchorName Monster}`Monster`를 단순히 꺼내지만, {anchorName printMonstrousAssistantToHelper}`MonstrousAssistant.toHelper`는 꺼낼 {anchorName Helper}`Helper` 자체를 갖고 있지 않다.
{kw}`#print` 명령(command)을 사용하면 그 구현(implementation)이 드러난다.
```anchor printMonstrousAssistantToHelper
#print MonstrousAssistant.toHelper
```
```anchorInfo printMonstrousAssistantToHelper
@[reducible] def MonstrousAssistant.toHelper : MonstrousAssistant → Helper :=
fun self => { toMythicalCreature := self.toMythicalCreature, assistance := self.assistance, payment := self.payment }
```
이 함수는 {anchorName MonstrousAssistant}`MonstrousAssistant`의 필드들로부터 {anchorName Helper}`Helper`를 구성한다.
{lit}`@[reducible]` 속성(attribute)은 {kw}`abbrev`를 쓰는 것과 같은 효과를 낸다.

## 기본 선언(default declaration)
%%%
tag := "inheritance-defaults"
%%%

한 구조체가 다른 구조체를 상속할 때는, 자식 구조체(child structure)의 필드를 바탕으로 부모 구조체(parent structure)의 필드를 인스턴스화(instantiate)하기 위해 기본 필드 정의(default field definition)를 사용할 수 있다.
생물이 큰지 여부보다 더 세밀한 크기 구분(size specificity)이 필요하다면, 크기를 설명하는 전용 데이터형(dedicated datatype)을 상속과 함께 사용할 수 있다.
그러면 {anchorName MythicalCreature}`large` 필드가 {anchorName SizedCreature}`size` 필드의 내용으로부터 계산되는 구조체를 얻을 수 있다.

```anchor SizedCreature
inductive Size where
  | small
  | medium
  | large
deriving BEq

structure SizedCreature extends MythicalCreature where
  size : Size
  large := size == Size.large
```
하지만 이 기본 정의는 어디까지나 _기본(default)_ 정의일 뿐이다.
C#이나 Scala 같은 언어에서의 속성 상속(property inheritance)과 달리, 자식 구조체의 정의는 {anchorName MythicalCreature}`large`에 대해 특정 값이 제공되지 않았을 때만 사용되며, 따라서 말이 되지 않는 결과(nonsensical result)가 생길 수도 있다.

```anchor nonsenseCreature
def nonsenseCreature : SizedCreature where
  large := false
  size := .large
```
자식 구조체가 부모 구조체에서 벗어나지 못하게 해야 한다면, 몇 가지 선택지가 있다.

 1. {anchorName SizedCreature}`BEq`와 {anchorName MonstrousAssistantMore}`Hashable`에서 하듯이 관계를 문서화(document)한다.
 2. 필드들이 적절히 연결되어 있다는 명제(proposition)를 정의하고, 중요한 곳에서 그 명제가 참이라는 증거(evidence)를 요구하도록 API를 설계한다.
 3. 아예 상속을 사용하지 않는다.

두 번째 선택지는 다음과 같을 수 있다.

```anchor sizesMatch
abbrev SizesMatch (sc : SizedCreature) : Prop :=
  sc.large = (sc.size == Size.large)
```
단일 등호(single equality sign)는 _등식 명제(equality proposition)_ 를 나타내고, 이중 등호(double equality sign)는 동등성(equality)을 검사해 {anchorName MythicalCreature}`Bool`을 반환하는 함수를 나타낸다는 점에 유의하라.
{anchorName sizesMatch}`SizesMatch`가 {kw}`abbrev`로 정의된 이유는 증명(proof) 안에서 자동으로 펼쳐지도록 하여, {tactic}`decide`가 증명해야 할 등식을 볼 수 있게 하기 위해서다.

_huldre_ 는 중간 크기의 신화적 생물인데, 사실 인간과 같은 크기다.
{anchorName huldresize}`huldre`에 있는 두 크기 관련 필드는 서로 일치한다.

```anchor huldresize
def huldre : SizedCreature where
  size := .medium

example : SizesMatch huldre := by
  decide
```

## 타입 클래스 상속(type class inheritance)
%%%
tag := "type-class-inheritance"
%%%

배후에서 타입 클래스(type class)는 구조체(structure)다.
새 타입 클래스를 정의하면 새 구조체가 정의되고, 인스턴스(instance)를 정의하면 그 구조체 타입의 값(value)이 만들어진다.
그 뒤 이 값들은 요청이 왔을 때 Lean이 인스턴스를 찾을 수 있도록 내부 테이블(internal table)에 추가된다.
이로부터 따라오는 결과는 타입 클래스가 다른 타입 클래스를 상속할 수 있다는 점이다.

타입 클래스 상속은 정확히 같은 언어 기능(language feature)을 사용하므로, 다중 상속, 부모 타입(parent type) 메서드(method)의 기본 구현(default implementation), 다이아몬드의 자동 축소(collapsing of diamonds)를 비롯해 구조체 상속의 모든 기능을 지원한다.
이는 Java, C#, Kotlin 같은 언어에서 다중 인터페이스 상속(multiple interface inheritance)이 유용한 많은 상황에서 똑같이 유용하다.
타입 클래스 상속 계층(type class inheritance hierarchy)을 신중히 설계하면 프로그래머(programmer)는 두 세계의 장점을 모두 얻을 수 있다. 즉, 독립적으로 구현 가능한 세밀한 추상화(abstraction)들의 모음과, 더 크고 더 일반적인 추상화로부터 이런 구체적 추상화를 자동으로 구성하는 기능을 함께 얻을 수 있다.
