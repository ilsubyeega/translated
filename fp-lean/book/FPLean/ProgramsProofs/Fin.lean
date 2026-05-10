import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.ProgramsProofs.Fin"

#doc (Manual) "유계 수(Bounded Numbers)" =>
%%%
tag := "Fin"
%%%

{anchorName sundries}`Array`와 {anchorName sundries}`Nat`에 대한 {anchorTerm sundries}`GetElem` 인스턴스는, 주어진 {anchorName sundries}`Nat`가 배열보다 작다는 증명(proof)을 요구한다.
실제로는 이런 증명들이 인덱스(index)와 함께 함수에 전달되는 경우가 많다.
인덱스와 증명을 따로 넘기는 대신, {anchorName Fin}`Fin`이라는 타입을 사용하면 인덱스와 증명을 하나의 값(value)으로 묶을 수 있다.
이렇게 하면 코드가 더 읽기 쉬워질 수 있다.

타입 {anchorTerm sundries}`Fin n`은 {anchorName sundries}`n`보다 엄격하게 작은 자연수(natural number)를 나타낸다.
즉, {anchorTerm sundries}`Fin 3`은 {anchorTerm sundries}`0`, {anchorTerm sundries}`1`, {anchorTerm sundries}`2`를 표현하고, {anchorTerm sundries}`Fin 0`에는 값이 전혀 없다.
{anchorName Fin}`Fin`의 정의는 {anchorName sundries}`Subtype`와 비슷한데, {anchorTerm sundries}`Fin n`은 {anchorName Fin}`Nat`와 그것이 {anchorName sundries}`n`보다 작다는 증명을 담는 구조체(structure)다.

```anchor Fin
structure Fin (n : Nat) where
  val  : Nat
  isLt : LT.lt val n
```

Lean은 {anchorName sundries}`ToString`, {anchorName sundries}`OfNat`의 인스턴스를 제공하므로 {anchorName Fin}`Fin` 값을 숫자처럼 편리하게 사용할 수 있다.
다시 말해, {anchorTerm fiveFinEight}`#eval (5 : Fin 8)`의 출력은 {anchorInfo fiveFinEight}`5`이며, {lit}`{val := 5, isLt := _}` 같은 형태가 아니다.

제공된 숫자가 경계를 초과했을 때 오류로 실패하는 대신, {anchorName sundries}`Fin`에 대한 {anchorName sundries}`OfNat` 인스턴스는 경계(bound)를 기준으로 한 모듈러(modulo) 값을 돌려준다.
따라서 {anchorTerm finOverflow}`#eval (45 : Fin 10)`은 컴파일 시점 오류 대신 {anchorInfo finOverflow}`5`가 된다.

반환 타입(return type)에서 {anchorName Fin}`Fin`을 “찾아낸 인덱스(found index)”로 사용하면, 그 인덱스가 어떤 자료구조(data structure)와 연결되어 있는지가 더 분명해진다.
이전 절 {ref "proving-termination"}[종료성 증명]의 {anchorName ArrayFind}`Array.find`는 호출자(caller)가 곧바로 배열 조회(lookup)에 쓸 수 없는 인덱스를 반환한다. 유효성(validity)에 대한 정보가 사라졌기 때문이다.
좀 더 구체적인 타입을 사용하면 프로그램을 크게 복잡하게 만들지 않으면서도 바로 사용할 수 있는 값을 얻을 수 있다.

```anchor ArrayFindHelper
def findHelper (arr : Array α) (p : α → Bool) (i : Nat) :
    Option (Fin arr.size × α) :=
  if h : i < arr.size then
    let x := arr[i]
    if p x then
      some (⟨i, h⟩, x)
    else findHelper arr p (i + 1)
  else none
```

```anchor ArrayFind
def Array.find (arr : Array α) (p : α → Bool) : Option (Fin arr.size × α) :=
  findHelper arr p 0
```

# 연습문제(Exercise)
%%%
tag := "Fin-exercises"
%%%

경계 안에 있을 때는 다음으로 큰 {anchorName nextThreeFin}`Fin`을 반환하고, 그렇지 않으면 {anchorName ArrayFindHelper}`none`을 반환하는 함수 {anchorTerm exercise}`Fin.next? : Fin n → Option (Fin n)`를 작성하라.
다음이
```anchor nextThreeFin
#eval (3 : Fin 8).next?
```
출력으로
```anchorInfo nextThreeFin
some 4
```
를 내고,
```anchor nextSevenFin
#eval (7 : Fin 8).next?
```
는
```anchorInfo nextSevenFin
none
```
를 내는지 확인하라.
