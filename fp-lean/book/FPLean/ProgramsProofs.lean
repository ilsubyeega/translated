import VersoManual
import FPLean.Examples

import FPLean.ProgramsProofs.TailRecursion
import FPLean.ProgramsProofs.TailRecursionProofs
import FPLean.ProgramsProofs.ArraysTermination
import FPLean.ProgramsProofs.Inequalities
import FPLean.ProgramsProofs.Fin
import FPLean.ProgramsProofs.InsertionSort
import FPLean.ProgramsProofs.SpecialTypes
import FPLean.ProgramsProofs.Summary


open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.TODO"

#doc (Manual) "프로그래밍, 증명, 그리고 성능" =>

이 장은 프로그래밍(programming)에 관한 장이다.
프로그램은 올바른 결과(correct result)를 계산해야 할 뿐 아니라, 그것을 효율적(efficient)으로 계산해야 한다.
효율적인 함수형 프로그램(functional program)을 작성하려면, 데이터 구조(data structure)를 적절히 사용하는 방법과 프로그램을 실행하는 데 필요한 시간(time)과 공간(space)에 대해 생각하는 방법을 모두 아는 것이 중요하다.

이 장은 또한 증명(proof)에 관한 장이기도 하다.
Lean에서 효율적인 프로그래밍을 위해 가장 중요한 데이터 구조 가운데 하나는 배열(array)인데, 배열을 안전하게 사용하려면 인덱스(index)가 범위 안(bound)이라는 것을 증명해야 한다.
게다가 배열 위의 흥미로운 알고리즘 대부분은 구조적 재귀(structural recursion) 패턴을 따르지 않는다. 대신 배열을 반복(iterate)한다.
이 알고리즘들은 실제로는 종료(terminate)하지만, Lean이 이를 자동으로 검사할 수 있는 것은 아니다.
프로그램이 왜 종료하는지 보이기 위해 증명을 사용할 수 있다.

프로그램을 더 빠르게 만들기 위해 다시 작성(rewrite)하면, 종종 코드는 이해하기가 더 어려워진다.
증명은 두 프로그램이 서로 다른 알고리즘(algorithm)이나 구현 기법(implementation technique)을 쓰더라도 언제나 같은 답을 계산한다는 것도 보여 줄 수 있다.
이런 식으로 느리지만 직관적인 프로그램이 빠르지만 복잡한 버전의 명세(specification) 역할을 할 수 있다.

증명과 프로그래밍을 결합하면 프로그램은 안전하면서도 효율적일 수 있다.
증명은 실행 시점 범위 검사(run-time bounds check)를 생략(elision)하게 해 주고, 많은 테스트(test)를 불필요하게 만들며, 실행 성능 오버헤드(runtime performance overhead)를 전혀 도입하지 않으면서도 프로그램에 대해 매우 높은 수준의 신뢰(confidence)를 제공한다.
하지만 프로그램에 대한 정리(theorem)를 증명하는 일은 시간과 비용이 많이 들 수 있으므로, 다른 도구가 더 경제적(economical)인 경우도 많다.

상호작용 정리 증명(interactive theorem proving)은 깊은 주제다.
이 장은 Lean으로 프로그래밍할 때 실제로 마주치는 증명에 초점을 맞춘 아주 작은 맛보기만 제공한다.
대부분의 흥미로운 정리는 프로그래밍과 밀접하게 연결되어 있지 않다.
더 많이 배우기 위한 자료 목록은 {ref "next-steps"}[다음 단계(Next Steps)]를 참고하라.
하지만 프로그래밍을 배울 때와 마찬가지로, 증명을 쓰는 법을 배우는 데도 직접 손으로 해 보는 경험(hands-on experience)을 대신할 수 있는 것은 없다. 이제 시작할 시간이다.

{include 1 FPLean.ProgramsProofs.TailRecursion}

{include 1 FPLean.ProgramsProofs.TailRecursionProofs}

{include 1 FPLean.ProgramsProofs.ArraysTermination}

{include 1 FPLean.ProgramsProofs.Inequalities}

{include 1 FPLean.ProgramsProofs.Fin}

{include 1 FPLean.ProgramsProofs.InsertionSort}

{include 1 FPLean.ProgramsProofs.SpecialTypes}

{include 1 FPLean.ProgramsProofs.Summary}
