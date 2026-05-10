# 5. 초등 정수론(Elementary Number Theory)

이 장에서는 정수론(number theory)의 몇 가지 초등적인 결과를
어떻게 형식화(formalization)하는지 보여 줍니다.
수학적 내용이 더 실질적(substantive)으로 바뀌면서,
증명도 더 길어지고 더 복잡해지며,
지금까지 익힌 기술들을 바탕으로 전개됩니다.

## 5.1. 무리수인 제곱근(Irrational Roots)

고대 그리스인들도 알고 있던 사실,
즉 `√2`가 무리수(irrational number)라는 명제부터 시작합시다.
만약 그렇지 않다고 가정하면,
\(\sqrt{2} = a / b\)를 기약분수(lowest terms)로 쓸 수 있습니다.
양변을 제곱하면 \(a^2 = 2 b^2\)가 되고,
따라서 `a`는 짝수(even)임을 알 수 있습니다.
`a = 2c`라고 쓰면 \(4c^2 = 2b^2\)이므로
결국 \(b^2 = 2c^2\)를 얻습니다.
이로부터 `b`도 짝수임을 알 수 있는데,
이는 `a / b`가 이미 기약분수라고 가정한 것과 모순입니다.

`a / b`가 기약분수라는 것은
`a`와 `b`가 공통 인수(common factor)를 갖지 않는다는 뜻이며,
다시 말해 둘이 *서로소(coprime)* 라는 뜻입니다.
Mathlib은 술어(predicate) `Nat.Coprime m n`를 `Nat.gcd m n = 1`로 정의합니다.
Lean의 익명 투영 표기(anonymous projection notation)를 사용하면,
`s`, `t`가 `Nat` 타입의 식이라 할 때
`Nat.Coprime s t` 대신 `s.Coprime t`라고 쓸 수 있고,
`Nat.gcd`도 마찬가지입니다.
평소처럼 Lean은 필요할 때 `Nat.Coprime`의 정의를 자동으로 펼치지만,
`Nat.Coprime` 식별자를 사용해 재작성하거나 단순화해서
수동으로 전개할 수도 있습니다.
`norm_num` 전술은 구체적인 값을 계산하는 데에도 충분히 똑똑합니다.

```
#print Nat.Coprime

example (m n : Nat) (h : m.Coprime n) : m.gcd n = 1 :=
 h

example (m n : Nat) (h : m.Coprime n) : m.gcd n = 1 := by
 rw [Nat.Coprime] at h
 exact h

example : Nat.Coprime 12 7 := by norm_num

example : Nat.gcd 12 8 = 4 := by norm_num

```

우리는 이미 [2.4절](C02_Basics.html#more-on-order-and-divisibility)에서
`gcd` 함수를 본 적이 있습니다.
정수(integer)에 대한 `gcd` 버전도 있으며,
서로 다른 수 체계(number system) 사이의 관계는 뒤에서 다시 논의하겠습니다.
더 나아가 일반적인 `gcd` 함수와,
보다 넓은 대수 구조(algebraic structure)에서 의미를 갖는
일반적인 `Prime`, `Coprime` 개념도 있습니다.
Lean이 이런 일반성(generality)을 어떻게 관리하는지는
다음 장에서 이해하게 될 것입니다.
그 전까지는 이 절에서 자연수(natural number)에만 집중하겠습니다.

또 소수(prime number)의 개념인 `Nat.Prime`도 필요합니다.
정리 `Nat.prime_def_lt`는 익숙한 특징짓기 하나를 제공하고,
`Nat.Prime.eq_one_or_self_of_dvd`는 또 다른 특징짓기를 제공합니다.

```
#check Nat.prime_def_lt

example (p : ℕ) (prime_p : Nat.Prime p) : 2 ≤ p ∧ ∀ m : ℕ, m < p → m ∣ p → m = 1 := by
 rwa [Nat.prime_def_lt] at prime_p

#check Nat.Prime.eq_one_or_self_of_dvd

example (p : ℕ) (prime_p : Nat.Prime p) : ∀ m : ℕ, m ∣ p → m = 1 ∨ m = p :=
 prime_p.eq_one_or_self_of_dvd

example : Nat.Prime 17 := by norm_num

-- 자주 사용된다.
example : Nat.Prime 2 :=
 Nat.prime_two

example : Nat.Prime 3 :=
 Nat.prime_three

```

자연수에서 소수는
비자명한 인수(nontrivial factor)들의 곱으로 쓸 수 없다는 성질을 가집니다.
보다 넓은 수학적 맥락에서는,
이 성질을 가진 환(ring)의 원소를 *기약(irreducible)* 이라고 부릅니다.
한편 어떤 원소가 곱을 나누면 그 인수 중 하나를 나눈다는 성질을 가지면
그 원소를 *소(prime)* 라고 합니다.
자연수에서는 이 두 개념이 일치한다는 것이 중요한 사실이며,
그 결과 정리 `Nat.Prime.dvd_mul`이 성립합니다.

이 사실을 이용하면 위 논증의 핵심 성질,
즉 어떤 수의 제곱이 짝수이면 그 수 자체도 짝수라는 명제를 얻을 수 있습니다.
Mathlib은 술어 `Even`을 `Algebra.Group.Even`에서 정의하지만,
곧 분명해질 이유 때문에 여기서는 단순히 `2 ∣ m`으로
`m`이 짝수임을 표현하겠습니다.

```
#check Nat.Prime.dvd_mul
#check Nat.Prime.dvd_mul Nat.prime_two
#check Nat.prime_two.dvd_mul

theorem even_of_even_sqr {m : ℕ} (h : 2 ∣ m ^ 2) : 2 ∣ m := by
 rw [pow_two, Nat.prime_two.dvd_mul] at h
 cases h <;> assumption

example {m : ℕ} (h : 2 ∣ m ^ 2) : 2 ∣ m :=
 Nat.Prime.dvd_of_dvd_pow Nat.prime_two h

```

앞으로 진행하면서 필요한 사실을 찾아내는 능숙함이 점점 중요해집니다.
정리 이름의 접두사(prefix)를 어느 정도 추측할 수 있고,
관련 라이브러리를 import 해 두었다면,
탭 완성(tab completion)
(때로는 `ctrl-tab`)을 사용해 원하는 것을 찾을 수 있다는 점을 기억하세요.
또 어떤 식별자(identifier)에서든 `ctrl-click`을 사용하면
그것이 정의된 파일로 이동할 수 있으므로,
주변의 정의와 정리를 둘러볼 수 있습니다.
Lean 공동체 웹페이지의 검색 엔진이나,
정말 필요하면 Zulip도 활용할 수 있습니다.

```
example (a b c : Nat) (h : a * b = a * c) (h' : a ≠ 0) : b = c :=
 -- `apply?`는 다음을 제안한다:
 (mul_right_inj' h').mp h

```

`√2`의 무리성(irrationality)에 대한 증명의 핵심은
다음 정리에 들어 있습니다.
`even_of_even_sqr`와 `Nat.dvd_gcd`를 사용해
증명 스케치를 완성해 보세요.

```
example {m n : ℕ} (coprime_mn : m.Coprime n) : m ^ 2 ≠ 2 * n ^ 2 := by
 intro sqr_eq
 have : 2 ∣ m := by
 sorry
 obtain ⟨k, meq⟩ := dvd_iff_exists_eq_mul_left.mp this
 have : 2 * (2 * k ^ 2) = 2 * n ^ 2 := by
 rw [← sqr_eq, meq]
 ring
 have : 2 * k ^ 2 = n ^ 2 :=
 sorry
 have : 2 ∣ n := by
 sorry
 have : 2 ∣ m.gcd n := by
 sorry
 have : 2 ∣ 1 := by
 sorry
 norm_num at this

```

사실 아주 조금만 바꾸면 `2`를 임의의 소수(prime)로 대체할 수 있습니다.
다음 예제에서 직접 시도해 보세요.
증명 마지막에는 `p ∣ 1`로부터 모순(contradiction)을 도출해야 합니다.
이를 위해
모든 소수는 `2` 이상이라는 `Nat.Prime.two_le`와
`Nat.le_of_dvd`를 사용할 수 있습니다.

```
example {m n p : ℕ} (coprime_mn : m.Coprime n) (prime_p : p.Prime) : m ^ 2 ≠ p * n ^ 2 := by
 sorry

```

이제 다른 접근을 생각해 봅시다.
`p`가 소수이면 `m^2 ≠ p n^2`라는 빠른 증명은 다음과 같습니다.
`m^2 = p n^2`라고 가정하고 `m`과 `n`의 소인수분해(prime factorization)를 보면,
방정식의 왼쪽에서는 `p`가 짝수 번 나타나고,
오른쪽에서는 홀수 번 나타나므로 모순입니다.
이 논증은 `n`, 따라서 `m`이 `0`이 아니어야 한다는 점에 유의하세요.
아래 형식화는 이 가정이 충분하다는 것을 보여 줍니다.

소인수분해의 유일성 정리(unique factorization theorem)는
`0`이 아닌 모든 자연수가 소수들의 곱으로 유일하게 표현된다고 말합니다.
Mathlib에는 이 정리의 형식 버전이 있으며,
이는 수의 소인수들을 오름차순(nondecreasing order)으로 반환하는 함수
`Nat.primeFactorsList`를 통해 표현됩니다.
라이브러리는 `Nat.primeFactorsList n`의 모든 원소가 소수이고,
`n > 0`이면 `n`이 그 인수들의 곱과 같으며,
다른 소수 리스트의 곱이 `n`이라면
그 리스트가 `Nat.primeFactorsList n`의 순열(permutation)이라는 사실을 증명해 둡니다.

```
#check Nat.primeFactorsList
#check Nat.prime_of_mem_primeFactorsList
#check Nat.prod_primeFactorsList
#check Nat.primeFactorsList_unique

```

아직 리스트 소속(list membership), 곱(product), 순열(permutation)을 다루지 않았더라도,
이 정리들과 그 주변 정리들을 둘러볼 수 있습니다.
하지만 현재 목표에는 그런 내용이 필요하지 않습니다.
대신 Mathlib에는 같은 데이터를 함수 형태로 나타내는
`Nat.factorization`이 있습니다.
구체적으로 `Nat.factorization n p`, 또는 `n.factorization p`는,
`n`의 소인수분해에서 `p`의 중복도(multiplicity)를 반환합니다.
우리는 다음 세 사실을 사용하겠습니다.

```
theorem factorization_mul' {m n : ℕ} (mnez : m ≠ 0) (nnez : n ≠ 0) (p : ℕ) :
 (m * n).factorization p = m.factorization p + n.factorization p := by
 rw [Nat.factorization_mul mnez nnez]
 rfl

theorem factorization_pow' (n k p : ℕ) :
 (n ^ k).factorization p = k * n.factorization p := by
 rw [Nat.factorization_pow]
 rfl

theorem Nat.Prime.factorization' {p : ℕ} (prime_p : p.Prime) :
 p.factorization p = 1 := by
 rw [prime_p.factorization]
 simp

```

사실 Lean에서 `n.factorization`은 유한 지지(finite support)를 가진 함수로 정의되므로,
위 증명을 따라가다 보면 다소 낯선 표기법을 보게 됩니다.
지금은 신경 쓰지 않아도 됩니다.
여기서는 위 세 정리를 블랙박스(black box)처럼 사용하면 충분합니다.

다음 예제는 단순화기(simplifier)가
`n^2 ≠ 0`을 `n ≠ 0`으로 대체할 만큼 영리하다는 것을 보여 줍니다.
전술 `simpa`는 `simp`를 호출한 뒤 `assumption`을 수행할 뿐입니다.

위 항등식들을 사용해 증명의 빈칸을 채워 보세요.

```
example {m n p : ℕ} (nnz : n ≠ 0) (prime_p : p.Prime) : m ^ 2 ≠ p * n ^ 2 := by
 intro sqr_eq
 have nsqr_nez : n ^ 2 ≠ 0 := by simpa
 have eq1 : Nat.factorization (m ^ 2) p = 2 * m.factorization p := by
 sorry
 have eq2 : (p * n ^ 2).factorization p = 2 * n.factorization p + 1 := by
 sorry
 have : 2 * m.factorization p % 2 = (2 * n.factorization p + 1) % 2 := by
 rw [← eq1, sqr_eq, eq2]
 rw [add_comm, Nat.add_mul_mod_self_left, Nat.mul_mod_right] at this
 norm_num at this

```

이 증명의 좋은 점은 자연스럽게 일반화된다는 것입니다.
`2`는 특별하지 않습니다.
약간만 바꾸면,
`m^k = r * n^k`라고 썼을 때 임의의 소수 `p`에 대해
`r` 안에서의 `p`의 중복도가 반드시 `k`의 배수(multiple)여야 함을 보일 수 있습니다.

`r * n^k`에 `Nat.count_factors_mul_of_pos`를 사용하려면,
`r`이 양수(positive)라는 사실이 필요합니다.
하지만 `r = 0`이면 아래 정리는 자명하고,
단순화기만으로 쉽게 증명됩니다.
그래서 증명은 경우 분석(cases)으로 진행됩니다.
`rcases r with _ | r` 줄은 목표를 두 경우로 나눕니다.
하나는 `r`을 `0`으로 바꾼 경우이고,
다른 하나는 `r`을 `r + 1`로 바꾼 경우입니다.
두 번째 경우에서는 `r.succ_ne_zero`를 사용할 수 있는데,
이는 `r + 1 ≠ 0`임을 말합니다.
(`succ`는 successor를 뜻합니다.)

또 `have : npow_nz`로 시작하는 줄이
`n^k ≠ 0`의 짧은 증명항(proof term) 증명을 제공한다는 점도 주목하세요.
이 작동 방식을 이해하려면,
이를 전술 스타일의 증명으로 바꿔 본 뒤,
전술이 어떻게 증명항을 기술하는지 생각해 보면 좋습니다.

다음 증명의 빈칸도 채워 보세요.
마지막에는 `Nat.dvd_sub'`와 `Nat.dvd_mul_right`를 사용해 마무리할 수 있습니다.

이 예제는 `p`가 소수라고 가정하지 않지만,
`p`가 소수가 아니면 정의상 `r.factorization p = 0`이므로 결론이 자명합니다.
그럼에도 이 증명은 모든 경우에 대해 그대로 작동합니다.

```
example {m n k r : ℕ} (nnz : n ≠ 0) (pow_eq : m ^ k = r * n ^ k) {p : ℕ} :
 k ∣ r.factorization p := by
 rcases r with _ | r
 · simp
 have npow_nz : n ^ k ≠ 0 := fun npowz ↦ nnz (pow_eq_zero npowz)
 have eq1 : (m ^ k).factorization p = k * m.factorization p := by
 sorry
 have eq2 : ((r + 1) * n ^ k).factorization p =
 k * n.factorization p + (r + 1).factorization p := by
 sorry
 have : r.succ.factorization p = k * m.factorization p - k * n.factorization p := by
 rw [← eq1, pow_eq, eq2, add_comm, Nat.add_sub_cancel]
 rw [this]
 sorry

```

이 결과들을 더 개선하고 싶은 방향은 여러 가지가 있습니다.
우선 `√2`가 무리수라는 증명은
실수(real number)나 복소수(complex number)의 원소로 이해되는
`√2` 자체에 대해 무엇인가를 말해야 합니다.
또 그것이 무리수라고 말하려면,
어떤 유리수(rational number)도 그것과 같지 않다는 내용을 담아야 합니다.
더 나아가 이 절의 정리들을 정수(integer)로 확장하는 것도 자연스럽습니다.
`√2`를 두 정수의 몫으로 쓸 수 있다면
두 자연수의 몫으로도 쓸 수 있다는 것은 수학적으로 자명해 보이지만,
이를 형식적으로 증명하려면 꽤 노력이 필요합니다.

Mathlib에서는 자연수, 정수, 유리수, 실수, 복소수가
각기 별도의 데이터 타입(data type)으로 표현됩니다.
때로는 서로 다른 영역(domain)을 분리해서 다루는 것이 도움이 됩니다.
자연수에 대한 귀납(induction)은 쉽고,
실수가 섞이지 않는 상황에서는 정수의 나눗셈 가능성(divisibility)을 다루는 것이 훨씬 쉽기 때문입니다.
하지만 서로 다른 영역 사이를 중재(mediate)해야 한다는 점은 골칫거리이며,
결국 마주해야 하는 문제입니다.
이 장의 뒤에서 다시 돌아오겠습니다.

또 마지막 정리의 결론을 강화하여,
`r`이 실제로 어떤 `k`제곱수(k-th power)라고 말할 수도 있어야 할 것입니다.
`r`의 `k`제곱근은,
`r`을 나누는 각 소수(prime)를
그 중복도를 `k`로 나눈 만큼만 거듭제곱하여 곱한 것이기 때문입니다.
이를 다루려면 유한 집합 위의 곱(product)과 합(sum)을 더 잘 다루는 수단이 필요하며,
이 역시 나중에 다시 다룰 주제입니다.

사실 이 절의 결과들은 모두 Mathlib의 `Data.Real.Irrational`에서
훨씬 더 일반적으로 확립되어 있습니다.
`multiplicity` 개념은 임의의 가환 모노이드(commutative monoid)에 대해 정의되어 있고,
그 값은 자연수에 무한대를 추가한 확장 자연수 `enat`에 속합니다.
다음 장에서는 Lean이 이런 종류의 일반성(generality)을 어떻게 지원하는지 이해할 수 있는 도구를 갖추기 시작할 것입니다.

## 5.2. 귀납과 재귀(Induction and Recursion)

자연수 집합 \(\mathbb{N} = \{ 0, 1, 2, \ldots \}\)은
그 자체로도 근본적으로 중요할 뿐 아니라,
새로운 수학적 객체(mathematical object)를 구성하는 데에도 중심적 역할을 합니다.
Lean의 기초는 *귀납적 타입(inductive type)* 을 선언할 수 있게 해 주는데,
이는 주어진 *생성자(constructor)* 목록으로부터 귀납적으로 생성되는 타입입니다.
Lean에서 자연수는 다음과 같이 선언됩니다.

```
inductive Nat where
 | zero : Nat
 | succ (n : Nat) : Nat

```

라이브러리에서 `#check Nat`를 쓰고
식별자 `Nat`에 `ctrl-click`을 하면 이것을 확인할 수 있습니다.
이 명령은 `Nat`가 두 생성자 `zero : Nat`와 `succ : Nat → Nat`로부터
자유롭게(freely) 그리고 귀납적으로(inductively) 생성되는 데이터 타입(datatype)임을 말합니다.
물론 라이브러리는 `Nat`, `zero`에 대해
각각 `ℕ`, `0` 표기법을 도입합니다.
(숫자 표기는 이진 표현(binary representation)으로 번역되지만,
지금은 그 세부 사항을 신경 쓸 필요가 없습니다.)

실제로 수학하는 사람의 관점에서 “자유롭게(freely)”란,
타입 `Nat`에 원소 `zero`가 있고,
단사적인 후속 함수(successor function) `succ`가 있으며,
그 상(image)에 `zero`가 포함되지 않는다는 뜻입니다.

```
example (n : Nat) : n.succ ≠ Nat.zero :=
 Nat.succ_ne_zero n

example (m n : Nat) (h : m.succ = n.succ) : m = n :=
 Nat.succ.inj h

```

또 수학자의 관점에서 “귀납적으로(inductively)”란,
자연수에 대해 귀납법(induction)으로 증명하는 원리와
재귀(recursion)로 정의하는 원리가 함께 주어진다는 뜻입니다.
이 절에서는 그것들을 어떻게 사용하는지 보여 줍니다.

다음은 팩토리얼(factorial) 함수의 재귀적 정의(recursive definition) 예입니다.

```
def fac : ℕ → ℕ
 | 0 => 1
 | n + 1 => (n + 1) * fac n

```

이 구문은 익숙해지는 데 약간 시간이 걸립니다.
첫 줄에 `:=`가 없다는 점에 주목하세요.
그다음 두 줄이 각각 재귀 정의의 기저(base) 경우와 귀납 단계(inductive step)를 제공합니다.
이 방정식들은 정의적으로(definitional) 성립하지만,
`fac`라는 이름을 `simp`나 `rw`에 넘겨 수동으로 사용할 수도 있습니다.

```
example : fac 0 = 1 :=
 rfl

example : fac 0 = 1 := by
 rw [fac]

example : fac 0 = 1 := by
 simp [fac]

example (n : ℕ) : fac (n + 1) = (n + 1) * fac n :=
 rfl

example (n : ℕ) : fac (n + 1) = (n + 1) * fac n := by
 rw [fac]

example (n : ℕ) : fac (n + 1) = (n + 1) * fac n := by
 simp [fac]

```

팩토리얼 함수는 사실 Mathlib에 이미 `Nat.factorial`로 정의되어 있습니다.
다시 말해 `#check Nat.factorial`을 친 뒤 `ctrl-click`을 하면 그 정의로 이동할 수 있습니다.
예제 설명을 위해 여기서는 계속 `fac`를 사용하겠습니다.
`Nat.factorial` 정의 앞의 주석 `@[simp]`는
정의 방정식을 단순화기(simplifier)가 기본적으로 쓰는 항등식 데이터베이스에 넣으라는 뜻입니다.

귀납 원리(induction principle)는,
자연수에 관한 일반 명제를 증명하려면
그 명제가 `0`에서 성립함을 보이고,
임의의 자연수 `n`에 대해 성립한다고 가정했을 때 `n + 1`에서도 성립함을 보이면 된다고 말합니다.
따라서 아래 증명에서 `induction' n with n ih`는 두 개의 목표(goal)를 만듭니다.
첫 번째에서는 `0 < fac 0`을 증명해야 하고,
두 번째에서는 추가 가정 `ih : 0 < fac n`이 주어진 상태에서
`0 < fac (n + 1)`을 증명해야 합니다.
`with n ih` 부분은 귀납 변수와 귀납 가설(inductive hypothesis)의 이름을 붙이는 역할을 하며,
원하는 이름을 자유롭게 선택할 수 있습니다.

```
theorem fac_pos (n : ℕ) : 0 < fac n := by
 induction' n with n ih
 · rw [fac]
 exact zero_lt_one
 rw [fac]
 exact mul_pos n.succ_pos ih

```

`induction'` 전술은 귀납 변수에 의존하는 가정도
귀납 가설의 일부로 적절히 포함할 만큼 똑똑합니다.
다음 예제를 한 단계씩 따라가며 무슨 일이 일어나는지 보세요.

```
theorem dvd_fac {i n : ℕ} (ipos : 0 < i) (ile : i ≤ n) : i ∣ fac n := by
 induction' n with n ih
 · exact absurd ipos (not_lt_of_ge ile)
 rw [fac]
 rcases Nat.of_le_succ ile with h | h
 · apply dvd_mul_of_dvd_right (ih h)
 rw [h]
 apply dvd_mul_right

```

다음 예제는 팩토리얼 함수에 대한 거친 하한(lower bound)을 제공합니다.
여기서는 먼저 경우 분석(proof by cases)으로 시작하는 편이 더 쉬워서,
나머지 증명이 `n = 1`인 경우부터 출발하게 됩니다.
`pow_succ` 또는 `pow_succ'`를 써서 귀납 증명으로 논증을 완성해 보세요.

```
theorem pow_two_le_fac (n : ℕ) : 2 ^ (n - 1) ≤ fac n := by
 rcases n with _ | n
 · simp [fac]
 sorry

```

귀납법은 유한 합(finite sum)과 유한 곱(finite product)에 관한 항등식을 증명할 때도 자주 사용됩니다.
Mathlib은 `Finset.sum s f`라는 식을 정의하는데,
여기서 `s : Finset α`는 타입 `α`의 원소로 이루어진 유한 집합(finite set)이고,
`f`는 `α` 위에 정의된 함수입니다.
`f`의 공역(codomain)은
영원소(zero element)를 가진 가환적(commutative)이고 결합적(associative)인 덧셈을 지원하는 어떤 타입이어도 됩니다.
`Algebra.BigOperators.Ring`을 import 하고 `open BigOperators`를 선언하면,
보다 직관적인 표기법 `∑ x ∈ s, f x`를 사용할 수 있습니다.
물론 유한 곱에 대해서도 대응되는 연산과 표기법이 있습니다.

`Finset` 타입과 그 연산은 다음 절과 나중 장에서 다시 다룹니다.
지금은 `Finset.range n`만 사용하겠습니다.
이는 `n`보다 작은 자연수들로 이루어진 유한 집합입니다.

```
variable {α : Type*} (s : Finset ℕ) (f : ℕ → ℕ) (n : ℕ)

#check Finset.sum s f
#check Finset.prod s f

open BigOperators
open Finset

example : s.sum f = ∑ x ∈ s, f x :=
 rfl

example : s.prod f = ∏ x ∈ s, f x :=
 rfl

example : (range n).sum f = ∑ x ∈ range n, f x :=
 rfl

example : (range n).prod f = ∏ x ∈ range n, f x :=
 rfl

```

사실 `Finset.sum_range_zero`와 `Finset.sum_range_succ`는
`n`까지의 합에 대한 재귀적 설명(recursive description)을 제공하고,
곱에 대해서도 마찬가지입니다.

```
example (f : ℕ → ℕ) : ∑ x ∈ range 0, f x = 0 :=
 Finset.sum_range_zero f

example (f : ℕ → ℕ) (n : ℕ) : ∑ x ∈ range n.succ, f x = ∑ x ∈ range n, f x + f n :=
 Finset.sum_range_succ f n

example (f : ℕ → ℕ) : ∏ x ∈ range 0, f x = 1 :=
 Finset.prod_range_zero f

example (f : ℕ → ℕ) (n : ℕ) : ∏ x ∈ range n.succ, f x = (∏ x ∈ range n, f x) * f n :=
 Finset.prod_range_succ f n

```

각 쌍의 첫 번째 항등식은 정의적으로 성립하므로,
증명을 `rfl`로 바꾸어도 됩니다.

다음은 우리가 정의한 팩토리얼 함수를 유한 곱으로 표현한 것입니다.

```
example (n : ℕ) : fac n = ∏ i ∈ range n, (i + 1) := by
 induction' n with n ih
 · simp [fac, prod_range_zero]
 simp [fac, ih, prod_range_succ, mul_comm]

```

여기서 `mul_comm`을 단순화 규칙으로 포함하는 이유는 설명이 필요합니다.
보통 `x * y = y * x` 같은 항등식으로 단순화하는 것은,
무한히 반복될 수 있어 위험해 보입니다.
하지만 Lean의 단순화기는 이를 알아서 처리하며,
일정하지만 임의적인 항들의 순서(order)에서 결과 식이 더 작아지는 경우에만 이 규칙을 적용합니다.
다음 예제는 `mul_assoc`, `mul_comm`, `mul_left_comm` 세 규칙으로 단순화했을 때,
괄호의 위치와 변수의 순서만 다른 곱들을 동일하게 식별할 수 있음을 보여 줍니다.

```
example (a b c d e f : ℕ) : a * (b * c * f * (d * e)) = d * (a * f * e) * (c * b) := by
 simp [mul_assoc, mul_comm, mul_left_comm]

```

대략적으로 말하면,
이 규칙들은 괄호를 오른쪽으로 밀어 넣고,
양변의 식들이 같은 정준 순서(canonical order)를 따르도록 재배열하는 방식으로 작동합니다.
이 규칙들과 덧셈에 대한 대응 규칙들로 단순화하는 것은 꽤 유용한 요령입니다.

다시 합의 항등식으로 돌아가 보면,
`0`부터 `n`까지 자연수의 합이
\(n (n + 1) / 2\)라는 사실을 증명하는 아래 논증을 한 단계씩 따라가 보기를 권합니다.
증명의 첫 단계는 분모(denominator)를 없애는 것입니다.
형식화할 때 이는 일반적으로 유용합니다.
나눗셈(division)이 들어간 계산은 보통 부가 조건(side condition)을 동반하기 때문입니다.
(마찬가지로 자연수 위에서는 가능하면 뺄셈(subtraction)을 피하는 것도 유용합니다.)

```
theorem sum_id (n : ℕ) : ∑ i ∈ range (n + 1), i = n * (n + 1) / 2 := by
 symm; apply Nat.div_eq_of_eq_mul_right (by norm_num : 0 < 2)
 induction' n with n ih
 · simp
 rw [Finset.sum_range_succ, mul_add 2, ← ih]
 ring

```

제곱의 합(sum of squares)에 대한 유사한 항등식이나,
웹에서 찾을 수 있는 다른 항등식들도 직접 증명해 보길 권합니다.

```
theorem sum_sqr (n : ℕ) : ∑ i ∈ range (n + 1), i ^ 2 = n * (n + 1) * (2 * n + 1) / 6 := by
 sorry

```

Lean의 핵심 라이브러리(core library)에서는 덧셈(addition)과 곱셈(multiplication) 자체도
재귀적 정의로 주어지고,
그 기본 성질들은 귀납법으로 증명됩니다.
이런 기초적인 주제에 흥미가 있다면,
아래 개요를 따라 자연수의 복사본(copy) 위에서
덧셈과 곱셈의 교환법칙(commutativity), 결합법칙(associativity),
그리고 곱셈의 덧셈에 대한 분배법칙(distributivity)을 증명해 보는 것도 좋습니다.
`MyNat`에 대해서도 `induction` 전술을 사용할 수 있다는 점에 주목하세요.
Lean은 관련된 귀납 원리(induction principle)를 스스로 알아봅니다.
(물론 그것은 `Nat`의 경우와 같은 원리입니다.)

우선 덧셈의 교환법칙부터 시작합니다.
좋은 경험칙(rule of thumb)은,
덧셈과 곱셈이 두 번째 인자(second argument)에 대한 재귀로 정의되기 때문에,
일반적으로 그 자리에 오는 변수를 기준으로 귀납하는 것이 유리하다는 것입니다.
결합법칙을 증명할 때는 어느 변수를 고를지 약간 까다로울 수 있습니다.

또 흔히 쓰는 `0`, `1`, 덧셈, 곱셈 기호 없이 쓰는 것은 혼란스러울 수 있습니다.
이런 표기법을 정의하는 방법은 나중에 배우게 됩니다.
`MyNat` 네임스페이스(namespace) 안에서는
`MyNat.zero`, `MyNat.succ` 대신 `zero`, `succ`라고 쓸 수 있고,
이 해석이 다른 것보다 우선합니다.
네임스페이스 밖에서는,
아래에서 정의하는 `add`의 전체 이름(full name)은 `MyNat.add`입니다.

이런 종류의 작업을 *정말* 좋아한다면,
잘린 뺄셈(truncated subtraction)과 거듭제곱(exponentiation)을 정의하고,
그 성질도 증명해 볼 수 있습니다.
잘린 뺄셈은 `0` 아래로 내려가지 않는다는 점을 기억하세요.
이를 정의하려면,
`0`이 아닌 수에서 `1`을 빼고 `0`은 그대로 두는
전임자 함수(predecessor function) `pred`를 정의하는 것이 유용합니다.
`pred`는 간단한 재귀의 예로 정의할 수 있습니다.

```
inductive MyNat where
 | zero : MyNat
 | succ : MyNat → MyNat

namespace MyNat

def add : MyNat → MyNat → MyNat
 | x, zero => x
 | x, succ y => succ (add x y)

def mul : MyNat → MyNat → MyNat
 | x, zero => zero
 | x, succ y => add (mul x y) x

theorem zero_add (n : MyNat) : add zero n = n := by
 induction' n with n ih
 · rfl
 rw [add, ih]

theorem succ_add (m n : MyNat) : add (succ m) n = succ (add m n) := by
 induction' n with n ih
 · rfl
 rw [add, ih]
 rfl

theorem add_comm (m n : MyNat) : add m n = add n m := by
 induction' n with n ih
 · rw [zero_add]
 rfl
 rw [add, succ_add, ih]

theorem add_assoc (m n k : MyNat) : add (add m n) k = add m (add n k) := by
 sorry
theorem mul_add (m n k : MyNat) : mul m (add n k) = add (mul m n) (mul m k) := by
 sorry
theorem zero_mul (n : MyNat) : mul zero n = zero := by
 sorry
theorem succ_mul (m n : MyNat) : mul (succ m) n = add (mul m n) n := by
 sorry
theorem mul_comm (m n : MyNat) : mul m n = mul n m := by
 sorry
end MyNat

```

## 5.3. 무한히 많은 소수(Infinitely Many Primes)

귀납과 재귀에 대한 탐구를 이어 가며,
이번에는 수학의 또 다른 고전(classic),
즉 소수가 무한히 많다는 증명을 다루겠습니다.
이를 표현하는 한 가지 방법은,
모든 자연수 `n`에 대해 `n`보다 큰 소수(prime number)가 존재한다는 것입니다.
이를 보이기 위해,
`n! + 1`의 어떤 소인수(prime factor) `p`를 잡습니다.
만약 `p ≤ n`이라면 `p`는 `n!`을 나눕니다.
그런데 `p`는 `n! + 1`도 나누므로 `1`도 나누어야 합니다.
이는 모순입니다.
따라서 `p > n`입니다.

이 증명을 형식화하려면,
`2` 이상인 모든 수가 소인수를 갖는다는 사실을 보여야 합니다.
이를 위해서는 `0`도 `1`도 아닌 자연수는 `2` 이상이라는 명제가 필요합니다.
그리고 여기서 형식화(formalization)의 다소 기묘한 특징이 드러납니다.
이처럼 사소해 보이는 명제들이 오히려 형식화하기 가장 성가신 경우가 많다는 점입니다.
여기서는 그것을 처리하는 몇 가지 방법을 살펴봅니다.

우선 `cases` 전술과,
후속 함수(successor function)가 자연수의 순서(order)를 보존한다는 사실을 사용해 볼 수 있습니다.

```
theorem two_le {m : ℕ} (h0 : m ≠ 0) (h1 : m ≠ 1) : 2 ≤ m := by
 cases m; contradiction
 case succ m =>
 cases m; contradiction
 repeat apply Nat.succ_le_succ
 apply zero_le

```

또 다른 전략은 `interval_cases` 전술을 사용하는 것입니다.
이 전술은 변수가 자연수나 정수의 구간(interval)에 속할 때,
목표를 자동으로 경우들로 나누어 줍니다.
문서는 전술 위에 마우스를 올려 확인할 수 있습니다.

```
example {m : ℕ} (h0 : m ≠ 0) (h1 : m ≠ 1) : 2 ≤ m := by
 by_contra h
 push_neg at h
 interval_cases m <;> contradiction

```

`interval_cases m` 뒤의 세미콜론은,
그 다음 전술이 생성된 모든 경우에 적용된다는 뜻이라는 점을 기억하세요.
또 다른 방법으로는 `decide` 전술이 있습니다.
이는 해당 문제를 해결할 결정 절차(decision procedure)를 찾으려 시도합니다.
Lean은 `∀ x, x < n → ...` 또는 `∃ x, x < n ∧ ...`처럼
유계 한정자(bounded quantifier)로 시작하는 명제의 진릿값을,
유한하게 많은 경우를 각각 판정함으로써 결정할 수 있다는 것을 알고 있습니다.

```
example {m : ℕ} (h0 : m ≠ 0) (h1 : m ≠ 1) : 2 ≤ m := by
 by_contra h
 push_neg at h
 revert h0 h1
 revert h m
 decide

```

이제 정리 `two_le`를 얻었으니,
모든 `2` 이상의 자연수가 소인수(prime divisor)를 갖는다는 사실부터 보겠습니다.
Mathlib에는 가장 작은 소인수(smallest prime divisor)를 반환하는 함수 `Nat.minFac`가 있지만,
라이브러리의 새로운 부분을 익히기 위해 여기서는 그것을 쓰지 않고 직접 증명하겠습니다.

여기서는 보통의 귀납법으로는 충분하지 않습니다.
우리는 *강한 귀납법(strong induction)* 을 사용하고 싶습니다.
즉 모든 자연수 `n`이 어떤 성질 `P`를 가진다는 것을 보이기 위해,
각 `n`에 대해 `n`보다 작은 모든 값에서 `P`가 성립한다고 가정했을 때
`n`에서도 성립함을 보이는 방식입니다.
Lean에서는 이 원리를 `Nat.strong_induction_on`이라고 하며,
`using` 키워드로 귀납 전술이 이것을 사용하도록 지시할 수 있습니다.
이 경우에는 별도의 기저(base) 경우가 없다는 점에 주목하세요.
그것은 일반 귀납 단계 안에 포함되어 있습니다.

논증은 간단합니다.
`n ≥ 2`라고 가정합니다.
`n`이 소수이면 끝입니다.
그렇지 않다면,
소수의 특징짓기 중 하나에 의해 `n`은 비자명한 인수(nontrivial factor) `m`을 가지며,
귀납 가설(inductive hypothesis)을 그 `m`에 적용할 수 있습니다.
다음 증명을 한 단계씩 따라가 보세요.

```
theorem exists_prime_factor {n : Nat} (h : 2 ≤ n) : ∃ p : Nat, p.Prime ∧ p ∣ n := by
 by_cases np : n.Prime
 · use n, np
 induction' n using Nat.strong_induction_on with n ih
 rw [Nat.prime_def_lt] at np
 push_neg at np
 rcases np h with ⟨m, mltn, mdvdn, mne1⟩
 have : m ≠ 0 := by
 intro mz
 rw [mz, zero_dvd_iff] at mdvdn
 linarith
 have mgt2 : 2 ≤ m := two_le this mne1
 by_cases mp : m.Prime
 · use m, mp
 · rcases ih m mltn mgt2 mp with ⟨p, pp, pdvd⟩
 use p, pp
 apply pdvd.trans mdvdn

```

이제 다음과 같은 정리 형태를 증명할 수 있습니다.
아래 스케치를 완성해 보세요.
`Nat.factorial_pos`, `Nat.dvd_factorial`, `Nat.dvd_sub'`를 사용할 수 있습니다.

```
theorem primes_infinite : ∀ n, ∃ p > n, Nat.Prime p := by
 intro n
 have : 2 ≤ Nat.factorial n + 1 := by
 sorry
 rcases exists_prime_factor this with ⟨p, pp, pdvd⟩
 refine ⟨p, ?_, pp⟩
 show p > n
 by_contra ple
 push_neg at ple
 have : p ∣ Nat.factorial n := by
 sorry
 have : p ∣ 1 := by
 sorry
 show False
 sorry

```

이제 위 증명의 변형을 생각해 봅시다.
팩토리얼(factorial) 함수 대신,
유한 집합(finite set) \(\{ p_1, \ldots, p_n \}\)이 주어졌다고 하고
\(\prod_{i = 1}^n p_i + 1\)의 소인수를 생각합니다.
그 소인수는 각각의 \(p_i\)와 달라야 하므로,
모든 소수를 담는 유한 집합은 존재할 수 없다는 결론이 나옵니다.

이 논증을 형식화하려면 유한 집합에 대해 추론해야 합니다.
Lean에서 임의의 타입 `α`에 대해 `Finset α`는
타입 `α`의 원소들로 이루어진 유한 집합을 나타냅니다.
유한 집합을 계산적으로 다루려면
`α` 위의 동등성(equality)을 판정하는 절차가 필요하기 때문에,
아래 코드에는 `[DecidableEq α]` 가정이 들어갑니다.
`ℕ`, `ℤ`, `ℚ` 같은 구체적 데이터 타입에 대해서는
이 가정이 자동으로 만족됩니다.
실수를 다룰 때에는 고전 논리(classical logic)를 사용하고,
계산적 해석(computational interpretation)을 포기함으로써 이를 만족시킬 수 있습니다.

`open Finset` 명령은 관련 정리들의 더 짧은 이름을 쓰기 위해 사용합니다.
집합(set)의 경우와 달리,
`finset`에 관한 동치의 대부분은 정의적으로 성립하지 않으므로,
`Finset.subset_iff`, `Finset.mem_union`, `Finset.mem_inter`, `Finset.mem_sdiff` 같은 동치를 사용해
수동으로 펼쳐야 합니다.
`ext` 전술은 여전히 사용 가능하며,
두 유한 집합의 원소 소속을 비교해 둘이 같음을 보일 수 있습니다.

```
open Finset

section
variable {α : Type*} [DecidableEq α] (r s t : Finset α)

example : r ∩ (s ∪ t) ⊆ r ∩ s ∪ r ∩ t := by
 rw [subset_iff]
 intro x
 rw [mem_inter, mem_union, mem_union, mem_inter, mem_inter]
 tauto

example : r ∩ (s ∪ t) ⊆ r ∩ s ∪ r ∩ t := by
 simp [subset_iff]
 intro x
 tauto

example : r ∩ s ∪ r ∩ t ⊆ r ∩ (s ∪ t) := by
 simp [subset_iff]
 intro x
 tauto

example : r ∩ s ∪ r ∩ t = r ∩ (s ∪ t) := by
 ext x
 simp
 tauto

end

```

여기서 새로운 요령 하나를 썼습니다.
`tauto` 전술(그리고 고전 논리를 사용하는 강화판 `tauto!`)은
명제 논리의 항진명제(propositional tautology)를 처리하는 데 사용할 수 있습니다.
이 방법들을 이용해 다음 두 예제도 증명해 보세요.

```
example : (r ∪ s) ∩ (r ∪ t) = r ∪ s ∩ t := by
 sorry
example : (r \ s) \ t = r \ (s ∪ t) := by
 sorry

```

정리 `Finset.dvd_prod_of_mem`은,
자연수 `n`이 유한 집합 `s`의 원소이면
`n`이 `∏ i ∈ s, i`를 나눈다고 말합니다.

```
example (s : Finset ℕ) (n : ℕ) (h : n ∈ s) : n ∣ ∏ i ∈ s, i :=
 Finset.dvd_prod_of_mem _ h

```

또 `n`이 소수이고 `s`가 소수들의 집합인 경우에는
그 역(converse)도 성립한다는 사실이 필요합니다.
이를 보이려면 다음 보조정리가 필요하며,
`Nat.Prime.eq_one_or_self_of_dvd`를 사용해 증명할 수 있을 것입니다.

```
theorem _root_.Nat.Prime.eq_of_dvd_of_prime {p q : ℕ}
 (prime_p : Nat.Prime p) (prime_q : Nat.Prime q) (h : p ∣ q) :
 p = q := by
 sorry

```

이 보조정리를 사용하면,
소수 `p`가 유한한 소수 집합의 곱을 나누면
그 집합의 원소 중 하나와 같다는 것을 보일 수 있습니다.
Mathlib은 유한 집합에 대한 유용한 귀납 원리(induction principle)를 제공합니다.
임의의 유한 집합 `s`에 대해 어떤 성질이 성립함을 보이려면,
공집합에서 성립함을 보이고,
새 원소 `a ∉ s` 하나를 추가했을 때도 성질이 보존됨을 보이면 됩니다.
이 원리는 `Finset.induction_on`이라고 합니다.
귀납 전술이 이것을 사용하도록 지시할 때,
귀납 단계에서 원소 `a`, 집합 `s`, 가정 `a ∉ s`, 귀납 가설의 이름도 함께 지정할 수 있습니다.
식 `Finset.insert a s`는 `s`와 한 원소 집합 `{a}`의 합집합을 뜻합니다.
또 `Finset.prod_empty`, `Finset.prod_insert`가
곱에 대한 재작성 규칙을 제공합니다.
아래 증명에서는 첫 번째 `simp`가 `Finset.prod_empty`를 적용합니다.
증명 앞부분을 따라가며 귀납이 어떻게 펼쳐지는지 확인하고,
그다음 마무리해 보세요.

```
theorem mem_of_dvd_prod_primes {s : Finset ℕ} {p : ℕ} (prime_p : p.Prime) :
 (∀ n ∈ s, Nat.Prime n) → (p ∣ ∏ n ∈ s, n) → p ∈ s := by
 intro h₀ h₁
 induction' s using Finset.induction_on with a s ans ih
 · simp at h₁
 linarith [prime_p.two_le]
 simp [Finset.prod_insert ans, prime_p.dvd_mul] at h₀ h₁
 rw [mem_insert]
 sorry

```

유한 집합에 대한 성질이 하나 더 필요합니다.
[4장](C04_Sets_and_Functions.html#sets-and-functions)에서,
`α` 위의 집합 `s : Set α`와 술어(predicate) `P`가 주어지면
`{ x ∈ s | P x }`로 `s` 안에서 `P`를 만족하는 원소들의 집합을 나타냈습니다.
`Finset α`의 경우 이에 대응하는 개념은 `s.filter P`로 씁니다.

```
example (s : Finset ℕ) (x : ℕ) : x ∈ s.filter Nat.Prime ↔ x ∈ s ∧ x.Prime :=
 mem_filter

```

이제 소수가 무한히 많다는 명제의 다른 형태를 증명하겠습니다.
즉 임의의 `s : Finset ℕ`가 주어졌을 때,
그 안에 들어 있지 않은 소수 `p`가 존재한다는 것입니다.
모순을 목표로,
모든 소수가 `s` 안에 있다고 가정합니다.
그 뒤 `s`를 잘라서
모든 소수를 포함하고 소수만 포함하는 집합 `s'`를 만듭니다.
그 집합의 곱에 `1`을 더하고,
그 결과의 소인수를 찾으면 원하는 모순이 나옵니다.
아래 스케치를 완성해 보세요.
첫 번째 `have`의 증명에서는 `Finset.prod_pos`를 사용할 수 있습니다.

```
theorem primes_infinite' : ∀ s : Finset Nat, ∃ p, Nat.Prime p ∧ p ∉ s := by
 intro s
 by_contra h
 push_neg at h
 set s' := s.filter Nat.Prime with s'_def
 have mem_s' : ∀ {n : ℕ}, n ∈ s' ↔ n.Prime := by
 intro n
 simp [s'_def]
 apply h
 have : 2 ≤ (∏ i ∈ s', i) + 1 := by
 sorry
 rcases exists_prime_factor this with ⟨p, pp, pdvd⟩
 have : p ∣ ∏ i ∈ s', i := by
 sorry
 have : p ∣ 1 := by
 convert Nat.dvd_sub pdvd this
 simp
 show False
 sorry

```

이렇게 해서 우리는 소수가 무한히 많다는 것을 말하는 두 가지 방식을 보았습니다.
임의의 `n`보다 큰 소수가 존재한다고 말하는 방식과,
어떤 유한 집합 `s`도 모든 소수를 담을 수 없다고 말하는 방식입니다.
아래 두 증명은 이 두 형식이 서로 동치(equivalent)임을 보여 줍니다.
두 번째 증명에서 `s.filter Q`를 만들려면,
`Q`의 성립 여부를 판정할 절차(decidable procedure)가 있어야 합니다.
Lean은 `Nat.Prime`에 대해서는 그런 절차가 있음을 알고 있습니다.
더 일반적으로는 `open Classical`을 써서 고전 논리를 사용하면
그 가정을 없앨 수 있습니다.

Mathlib에서 `Finset.sup s f`는,
`x`가 `s`를 돌 때 `f x`들의 상한(supremum)을 뜻하며,
`ℕ` 공역(codomain)에서는 `s`가 공집합일 때 `0`을 반환합니다.
첫 번째 증명에서는 `s.sup id`를 사용해 `s`의 최대값(maximum value)을 가리킵니다.

```
theorem bounded_of_ex_finset (Q : ℕ → Prop) :
 (∃ s : Finset ℕ, ∀ k, Q k → k ∈ s) → ∃ n, ∀ k, Q k → k < n := by
 rintro ⟨s, hs⟩
 use s.sup id + 1
 intro k Qk
 apply Nat.lt_succ_of_le
 show id k ≤ s.sup id
 apply le_sup (hs k Qk)

theorem ex_finset_of_bounded (Q : ℕ → Prop) [DecidablePred Q] :
 (∃ n, ∀ k, Q k → k ≤ n) → ∃ s : Finset ℕ, ∀ k, Q k ↔ k ∈ s := by
 rintro ⟨n, hn⟩
 use (range (n + 1)).filter Q
 intro k
 simp [Nat.lt_succ_iff]
 exact hn k

```

두 번째 증명의 작은 변형은,
`4`로 나누었을 때 나머지가 `3`인 소수도 무한히 많다는 것을 보여 줍니다.
논증은 다음과 같습니다.
먼저 두 수 `m`, `n`의 곱이 `4`로 나누어 `3`이 남는다면,
둘 중 하나는 `4`로 나누어 `3`이 남아야 합니다.
실제로 둘 다 홀수(odd)여야 하고,
둘 다 `4`로 나누어 `1`이 남는다면
곱도 역시 그렇기 때문입니다.
이 관찰을 이용하면,
어떤 수가 `2`보다 크고 `4`로 나누어 `3`이 남는다면,
그 수도 같은 성질을 가진 소인수를 가진다는 것을 보일 수 있습니다.

이제 `4`로 나누어 `3`이 남는 소수가 유한 개뿐이라고 가정합시다.
이를 \(p_1, \ldots, p_k\)라 하겠습니다.
일반성을 잃지 않고 `p_1 = 3`이라 해도 됩니다.
그 다음 수
\(4 \prod_{i = 2}^k p_i + 3\)를 생각합니다.
이 수는 `4`로 나누어 `3`이 남는 것이 분명하므로,
같은 성질을 가진 소인수 `p`를 가집니다.
`p = 3`일 수는 없습니다.
왜냐하면 `p`가
\(4 \prod_{i = 2}^k p_i + 3\)을 나누고 `p = 3`이라면,
`p`는 \(\prod_{i = 2}^k p_i\)도 나누게 되므로,
`p`는 `i = 2, \ldots, k`에 대한 어떤 \(p_i\)와 같아야 합니다.
그런데 우리는 이 목록에서 `3`을 제외했습니다.
따라서 `p`는 다른 \(p_i\) 중 하나여야 합니다.
그러면 `p`는
\(4 \prod_{i = 2}^k p_i\)를 나누고,
따라서 `3`도 나누게 됩니다.
이는 `p`가 `3`이 아니라는 사실과 모순입니다.

Lean에서 표기 `n % m`은 “`n` modulo `m`”로 읽으며,
`n`을 `m`으로 나누었을 때의 나머지(remainder)를 뜻합니다.

```
example : 27 % 4 = 3 := by norm_num

```

따라서 “`n`이 `4`로 나누어 `3`과 합동(congruent)이다”를
`n % 4 = 3`으로 표현할 수 있습니다.
다음 예제와 정리들은 아래에서 사용할
이 함수에 관한 사실들을 요약합니다.
첫 번째 이름 붙은 정리는,
적은 수의 경우를 나누어 추론하는 또 하나의 예입니다.
두 번째 이름 붙은 정리에서는,
세미콜론이 앞선 전술이 만든 모든 목표들에 이어지는 전술 블록이 적용된다는 뜻임을 기억하세요.

```
example (n : ℕ) : (4 * n + 3) % 4 = 3 := by
 rw [add_comm, Nat.add_mul_mod_self_left]

theorem mod_4_eq_3_or_mod_4_eq_3 {m n : ℕ} (h : m * n % 4 = 3) : m % 4 = 3 ∨ n % 4 = 3 := by
 revert h
 rw [Nat.mul_mod]
 have : m % 4 < 4 := Nat.mod_lt m (by norm_num)
 interval_cases m % 4 <;> simp [-Nat.mul_mod_mod]
 have : n % 4 < 4 := Nat.mod_lt n (by norm_num)
 interval_cases n % 4 <;> simp

theorem two_le_of_mod_4_eq_3 {n : ℕ} (h : n % 4 = 3) : 2 ≤ n := by
 apply two_le <;>
 · intro neq
 rw [neq] at h
 norm_num at h

```

또한 다음 사실도 필요합니다.
이는 `m`이 `n`의 비자명한 약수(nontrivial divisor)라면,
`n / m` 역시 그런 약수라는 것을 말합니다.
`Nat.div_dvd_of_dvd`와 `Nat.div_lt_self`를 사용해 증명을 완성해 보세요.

```
theorem aux {m n : ℕ} (h₀ : m ∣ n) (h₁ : 2 ≤ m) (h₂ : m < n) : n / m ∣ n ∧ n / m < n := by
 sorry

```

이제 모든 조각을 합쳐,
`4`로 나누어 `3`이 남는 모든 수가
같은 성질을 가진 소인수를 가진다는 것을 증명해 보겠습니다.

```
theorem exists_prime_factor_mod_4_eq_3 {n : Nat} (h : n % 4 = 3) :
 ∃ p : Nat, p.Prime ∧ p ∣ n ∧ p % 4 = 3 := by
 by_cases np : n.Prime
 · use n
 induction' n using Nat.strong_induction_on with n ih
 rw [Nat.prime_def_lt] at np
 push_neg at np
 rcases np (two_le_of_mod_4_eq_3 h) with ⟨m, mltn, mdvdn, mne1⟩
 have mge2 : 2 ≤ m := by
 apply two_le _ mne1
 intro mz
 rw [mz, zero_dvd_iff] at mdvdn
 linarith
 have neq : m * (n / m) = n := Nat.mul_div_cancel' mdvdn
 have : m % 4 = 3 ∨ n / m % 4 = 3 := by
 apply mod_4_eq_3_or_mod_4_eq_3
 rw [neq, h]
 rcases this with h1 | h1
 . sorry
 . sorry

```

이제 거의 다 왔습니다.
소수들의 집합 `s`가 주어졌을 때,
그 안에 `3`이 있으면 제거한 결과를 말해야 합니다.
함수 `Finset.erase`가 바로 이 일을 합니다.

```
example (m n : ℕ) (s : Finset ℕ) (h : m ∈ erase s n) : m ≠ n ∧ m ∈ s := by
 rwa [mem_erase] at h

example (m n : ℕ) (s : Finset ℕ) (h : m ∈ erase s n) : m ≠ n ∧ m ∈ s := by
 simp at h
 assumption

```

이제 `4`로 나누어 `3`이 남는 소수가 무한히 많다는 것을 증명할 준비가 되었습니다.
아래 빈칸을 채워 보세요.
우리 풀이에서는 도중에 `Nat.dvd_add_iff_left`와 `Nat.dvd_sub'`를 사용합니다.

```
theorem primes_mod_4_eq_3_infinite : ∀ n, ∃ p > n, Nat.Prime p ∧ p % 4 = 3 := by
 by_contra h
 push_neg at h
 rcases h with ⟨n, hn⟩
 have : ∃ s : Finset Nat, ∀ p : ℕ, p.Prime ∧ p % 4 = 3 ↔ p ∈ s := by
 apply ex_finset_of_bounded
 use n
 contrapose! hn
 rcases hn with ⟨p, ⟨pp, p4⟩, pltn⟩
 exact ⟨p, pltn, pp, p4⟩
 rcases this with ⟨s, hs⟩
 have h₁ : ((4 * ∏ i ∈ erase s 3, i) + 3) % 4 = 3 := by
 sorry
 rcases exists_prime_factor_mod_4_eq_3 h₁ with ⟨p, pp, pdvd, p4eq⟩
 have ps : p ∈ s := by
 sorry
 have pne3 : p ≠ 3 := by
 sorry
 have : p ∣ 4 * ∏ i ∈ erase s 3, i := by
 sorry
 have : p ∣ 3 := by
 sorry
 have : p = 3 := by
 sorry
 contradiction

```

여기까지 증명을 완성했다면 축하합니다.
이것은 꽤 본격적인 형식화(formalization) 작업입니다.

## 5.4. 더 많은 귀납(More Induction)

[5.2절](#52-귀납과-재귀induction-and-recursion)에서
우리는 자연수에 대한 재귀(recursion)로 팩토리얼 함수를 정의하는 방법을 보았습니다.

```
def fac : ℕ → ℕ
 | 0 => 1
 | n + 1 => (n + 1) * fac n

```

또 `induction'` 전술을 사용해 정리를 증명하는 방법도 보았습니다.

```
theorem fac_pos (n : ℕ) : 0 < fac n := by
 induction' n with n ih
 · rw [fac]
 exact zero_lt_one
 rw [fac]
 exact mul_pos n.succ_pos ih

```

프라임 기호가 없는 `induction` 전술은
좀 더 구조화된 구문(structured syntax)을 허용합니다.

```
example (n : ℕ) : 0 < fac n := by
 induction n
 case zero =>
 rw [fac]
 exact zero_lt_one
 case succ n ih =>
 rw [fac]
 exact mul_pos n.succ_pos ih

example (n : ℕ) : 0 < fac n := by
 induction n with
 | zero =>
 rw [fac]
 exact zero_lt_one
 | succ n ih =>
 rw [fac]
 exact mul_pos n.succ_pos ih

```

언제나 그렇듯 `induction` 키워드 위에 마우스를 올리면 문서(documentation)를 읽을 수 있습니다.
`zero`, `succ`라는 경우(case)의 이름은 타입 `ℕ`의 정의에서 온 것입니다.
`succ` 경우에서는 귀납 변수와 귀납 가설(inductive hypothesis)의 이름을
여기처럼 `n`, `ih`로 자유롭게 정할 수 있다는 점에도 주목하세요.
심지어 재귀 함수를 정의할 때 썼던 것과 같은 표기법으로 정리를 증명할 수도 있습니다.

```
theorem fac_pos' : ∀ n, 0 < fac n
 | 0 => by
 rw [fac]
 exact zero_lt_one
 | n + 1 => by
 rw [fac]
 exact mul_pos n.succ_pos (fac_pos' n)

```

여기에서는 `:=`가 없고,
콜론 뒤에 `∀ n`이 있으며,
각 경우마다 `by` 키워드가 있고,
귀납 단계에서는 `fac_pos' n`이라는 귀납적 호출(inductive call)을 사용한다는 점에 주목하세요.
마치 이 정리가 `n`에 대한 재귀 함수인 것처럼 보이고,
귀납 단계에서는 재귀 호출을 하는 셈입니다.

이런 스타일의 정의는 놀랄 만큼 유연합니다.
Lean의 설계자들은 재귀 함수(recursive function)를 정의하는 정교한 수단을 기본 제공했고,
이 수단들은 귀납적 증명에도 그대로 확장됩니다.
예를 들어 여러 개의 기저 경우(base case)를 가진 피보나치 함수(Fibonacci function)를 정의할 수 있습니다.

```
@[simp] def fib : ℕ → ℕ
 | 0 => 0
 | 1 => 1
 | n + 2 => fib n + fib (n + 1)

```

`@[simp]` 주석은 단순화기가 정의 방정식을 사용하라는 뜻입니다.
`rw [fib]`라고 써서 직접 적용할 수도 있습니다.
아래에서는 `n + 2` 경우에 이름을 붙여 두는 것이 도움이 됩니다.

```
theorem fib_add_two (n : ℕ) : fib (n + 2) = fib n + fib (n + 1) := rfl

example (n : ℕ) : fib (n + 2) = fib n + fib (n + 1) := by rw [fib]

```

Lean의 재귀 함수 표기법을 사용하면,
자연수에 대한 귀납 증명을 `fib`의 재귀 정의와 나란히 진행할 수 있습니다.
다음 예제는 n번째 피보나치 수를
황금비(golden ratio) `φ`와 그 켤레(conjugate) `φ'`로 표현하는 명시적 공식(explicit formula)을 제공합니다.
실수 위의 산술 연산(arithmetic operation)은 계산 가능(computable)하지 않으므로,
우리는 정의가 코드를 생성할 것을 기대하지 않는다고 Lean에게 알려야 합니다.

```
noncomputable section

def phi : ℝ := (1 + √5) / 2
def phi' : ℝ := (1 - √5) / 2

theorem phi_sq : phi^2 = phi + 1 := by
 field_simp [phi, add_sq]; ring

theorem phi'_sq : phi'^2 = phi' + 1 := by
 field_simp [phi', sub_sq]; ring

theorem fib_eq : ∀ n, fib n = (phi^n - phi'^n) / √5
 | 0 => by simp
 | 1 => by field_simp [phi, phi']
 | n+2 => by field_simp [fib_eq, pow_add, phi_sq, phi'_sq]; ring

end

```

피보나치 함수에 대한 귀납 증명이 꼭 이런 형태일 필요는 없습니다.
아래에는 연속한 피보나치 수가 서로소(coprime)라는 `Mathlib`의 증명을 재현해 두었습니다.

```
theorem fib_coprime_fib_succ (n : ℕ) : Nat.Coprime (fib n) (fib (n + 1)) := by
 induction n with
 | zero => simp
 | succ n ih =>
 simp only [fib, Nat.coprime_add_self_right]
 exact ih.symm

```

Lean의 계산적 해석(computational interpretation)을 사용하면
피보나치 수를 실제로 계산할 수 있습니다.

```
#eval fib 6
#eval List.range 20 |>.map fib

```

직접적인 `fib` 구현은 계산적으로 비효율적입니다.
실제로 실행 시간은 인자(argument)에 대해 지수적(exponential)입니다.
(왜 그런지 생각해 보세요.)
Lean에서는 다음과 같은 꼬리 재귀(tail-recursive) 버전을 구현할 수 있고,
그 실행 시간이 `n`에 선형(linear)임을 기대할 수 있으며,
동시에 이것이 같은 함수를 계산한다는 것도 증명할 수 있습니다.

```
def fib' (n : Nat) : Nat :=
 aux n 0 1
where aux
 | 0, x, _ => x
 | n+1, x, y => aux n y (x + y)

theorem fib'.aux_eq (m n : ℕ) : fib'.aux n (fib m) (fib (m + 1)) = fib (n + m) := by
 induction n generalizing m with
 | zero => simp [fib'.aux]
 | succ n ih => rw [fib'.aux, ←fib_add_two, ih, add_assoc, add_comm 1]

theorem fib'_eq_fib : fib' = fib := by
 ext n
 erw [fib', fib'.aux_eq 0 n]; rfl

#eval fib' 10000

```

`fib'.aux_eq`의 증명에 있는 `generalizing` 키워드에 주목하세요.
이는 귀납 가설 앞에 `∀ m`을 삽입하여,
귀납 단계에서 `m`이 다른 값도 가질 수 있게 합니다.
이 경우 귀납 단계에서 그 한정자를 `m + 1`에 대해 인스턴스화해야 한다는 것을,
증명을 따라가며 확인해 볼 수 있습니다.

또 `rw` 대신 `erw`(extended rewrite)를 사용한 점에도 주목하세요.
목표를 `fib'.aux_eq`로 재작성하려면,
`fib 0`, `fib 1`을 각각 `0`, `1`로 축약해야 하기 때문입니다.
`erw`는 정의를 펼쳐 매개변수(parameters)를 맞추는 데 있어 `rw`보다 더 공격적입니다.
항상 좋은 것은 아니며,
경우에 따라 시간을 많이 낭비할 수 있으므로 아껴 쓰는 것이 좋습니다.

다음은 `Mathlib`에 있는 또 다른 항등식의 증명에서
`generalizing` 키워드가 사용되는 예입니다.
비형식적 증명은 ProofWiki에서 찾을 수 있습니다.
여기서는 형식적 증명의 두 가지 버전을 제공합니다.

```
theorem fib_add (m n : ℕ) : fib (m + n + 1) = fib m * fib n + fib (m + 1) * fib (n + 1) := by
 induction n generalizing m with
 | zero => simp
 | succ n ih =>
 specialize ih (m + 1)
 rw [add_assoc m 1 n, add_comm 1 n] at ih
 simp only [fib_add_two, Nat.succ_eq_add_one, ih]
 ring

theorem fib_add' : ∀ m n, fib (m + n + 1) = fib m * fib n + fib (m + 1) * fib (n + 1)
 | _, 0 => by simp
 | m, n + 1 => by
 have := fib_add' (m + 1) n
 rw [add_assoc m 1 n, add_comm 1 n] at this
 simp only [fib_add_two, Nat.succ_eq_add_one, this]
 ring

```

연습문제로 `fib_add`를 사용해 다음을 증명해 보세요.

```
example (n : ℕ): (fib n) ^ 2 + (fib (n + 1)) ^ 2 = fib (2 * n + 1) := by sorry

```

Lean의 재귀 함수 정의 메커니즘은 충분히 유연해서,
인자들의 복잡도(complexity)가 어떤 잘기초된 척도(well-founded measure)에 따라 감소하기만 하면
임의의 재귀 호출(arbitrary recursive call)도 허용합니다.
다음 예제에서는 `n ≠ 1`인 모든 자연수 `n`이 소인수를 가진다는 것을 보입니다.
이는 `n`이 `0`이 아니고 소수가 아니면,
더 작은 약수(divisor)를 가진다는 사실을 사용한 것입니다.
(`Nat` 네임스페이스에 같은 이름의 정리가 있다는 것도 확인할 수 있지만,
거기서는 우리가 여기서 제시하는 것과는 다른 증명을 사용합니다.)

```
#check (@Nat.not_prime_iff_exists_dvd_lt :
 ∀ {n : ℕ}, 2 ≤ n → (¬Nat.Prime n ↔ ∃ m, m ∣ n ∧ 2 ≤ m ∧ m < n))

theorem ne_one_iff_exists_prime_dvd : ∀ {n}, n ≠ 1 ↔ ∃ p : ℕ, p.Prime ∧ p ∣ n
 | 0 => by simpa using Exists.intro 2 Nat.prime_two
 | 1 => by simp [Nat.not_prime_one]
 | n + 2 => by
 have hn : n+2 ≠ 1 := by omega
 simp only [Ne, not_false_iff, true_iff, hn]
 by_cases h : Nat.Prime (n + 2)
 · use n+2, h
 · have : 2 ≤ n + 2 := by omega
 rw [Nat.not_prime_iff_exists_dvd_lt this] at h
 rcases h with ⟨m, mdvdn, mge2, -⟩
 have : m ≠ 1 := by omega
 rw [ne_one_iff_exists_prime_dvd] at this
 rcases this with ⟨p, primep, pdvdm⟩
 use p, primep
 exact pdvdm.trans mdvdn

```

`rw [ne_one_iff_exists_prime_dvd] at this` 줄은 마치 마술처럼 보입니다.
우리가 지금 증명하고 있는 바로 그 정리를,
그 증명 안에서 다시 사용하고 있기 때문입니다.
이것이 가능한 이유는,
귀납 호출이 `m`에 대해 인스턴스화되고,
현재 경우가 `n + 2`이며,
문맥(context)에 `m < n + 2`가 있기 때문입니다.
Lean은 이 가설을 이용해 귀납이 잘기초됨(well-founded) 을 보여 줄 수 있습니다.
Lean은 무엇이 감소하는지 꽤 잘 알아내며,
이 경우에는 정리의 진술에 등장하는 `n`과 less-than 관계가 분명합니다.
더 복잡한 경우에는,
Lean이 이 정보를 명시적으로 받도록 하는 메커니즘도 제공합니다.
Lean Reference Manual의 well-founded recursion 절을 참고하면 됩니다.

때로는 증명 중에,
자연수 `n`이 `0`인지 후속수(successor)인지에 따라 경우를 나누고 싶지만,
후속수 경우에서 귀납 가설은 필요하지 않을 수 있습니다.
이때는 `cases`, `rcases` 전술을 사용할 수 있습니다.

```
theorem zero_lt_of_mul_eq_one (m n : ℕ) : n * m = 1 → 0 < n ∧ 0 < m := by
 cases n <;> cases m <;> simp

example (m n : ℕ) : n*m = 1 → 0 < n ∧ 0 < m := by
 rcases m with (_ | m); simp
 rcases n with (_ | n) <;> simp

```

이 역시 유용한 요령입니다.
자연수 `n`에 대한 정리에서 `0`인 경우가 쉬운 경우가 많습니다.
그때 `cases`로 `0`인 경우를 먼저 처리하면,
남는 것은 원래 목표에서 `n`이 `n + 1`로 바뀐 경우가 됩니다.
