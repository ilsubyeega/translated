import VersoManual

import FPLean.Examples

import FPLean.MonadTransformers.ReaderIO
import FPLean.MonadTransformers.Transformers
import FPLean.MonadTransformers.Order
import FPLean.MonadTransformers.Do
import FPLean.MonadTransformers.Conveniences
import FPLean.MonadTransformers.Summary

open Verso.Genre Manual
open Verso Code External

open FPLean


set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.Monads"

#doc (Manual) "모나드 변환기" =>

모나드(monad)는 순수 언어(pure language)에서 어떤 부수 효과(side effect)들의 집합을 인코딩(encode)하는 방법이다.
서로 다른 모나드는 상태(state)와 오류 처리(error handling) 같은 서로 다른 효과를 제공한다.
많은 모나드는 대부분의 언어에서는 사용할 수 없는 유용한 효과, 예를 들어 비결정적 탐색(nondeterministic search), 리더(reader), 심지어 continuation까지도 제공한다.

전형적인 애플리케이션(application)은 모나드 없이 작성된, 테스트하기 쉬운 핵심 함수들의 집합과 필요한 애플리케이션 로직을 인코딩하기 위해 모나드를 사용하는 바깥 래퍼(wrapper)로 이루어진다.
이런 모나드는 잘 알려진 구성 요소(component)들로부터 만들어진다.
예를 들면 다음과 같다.
 * 가변 상태(mutable state)는 타입이 같은 함수 매개변수(function parameter)와 반환값(return value)으로 인코딩되고,
 * 오류 처리(error handling)는 성공과 실패를 위한 생성자(constructor)를 갖는 {moduleName}`Except`와 비슷한 반환 타입(return type)으로 인코딩되며,
 * 로깅(logging)은 반환값에 로그(log)를 짝지음(pairing)으로써 인코딩된다.

하지만 각 모나드를 손으로 작성하는 일은 지루하며, 여러 타입 클래스(type class)에 대한 상용구(boilerplate) 정의를 필요로 한다.
이들 각 구성 요소는 다른 모나드를 수정해 추가 효과를 더하는 정의(definition)로도 추출할 수 있다.
이런 정의를 _모나드 변환기(monad transformer)_ 라고 부른다.
구체적 모나드(concrete monad)는 여러 모나드 변환기의 모음으로부터 만들 수 있으며, 이는 훨씬 더 많은 코드 재사용(code re-use)을 가능하게 한다.

{include 1 FPLean.MonadTransformers.ReaderIO}

{include 1 FPLean.MonadTransformers.Transformers}

{include 1 FPLean.MonadTransformers.Order}

{include 1 FPLean.MonadTransformers.Do}

{include 1 FPLean.MonadTransformers.Conveniences}

{include 1 FPLean.MonadTransformers.Summary}
