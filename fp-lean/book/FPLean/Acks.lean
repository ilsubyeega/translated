import VersoManual
import FPLean.Examples

open Verso.Genre Manual
open Verso.Code.External

open FPLean

set_option verso.exampleProject "../examples"
set_option verso.exampleModule "Examples.TODO"

#doc (Manual) "감사의 말" =>
%%%
number := false
%%%


이 무료 온라인 서적은 Microsoft Research의 아낌없는 지원 덕분에 가능했습니다. Microsoft Research는 이 책이 집필되고 무료로 배포될 수 있도록 비용을 지원했습니다.
집필 과정에서 그들은 제가 던지는 질문에 답해 주고 Lean을 더 쉽게 사용할 수 있도록 Lean 개발 팀의 전문성(expertise)을 아낌없이 제공했습니다.
특히 Leonardo de Moura는 이 프로젝트를 시작하고 제가 첫발을 뗄 수 있도록 도와주었고, Chris Lovett은 CI와 배포 자동화(deployment automation)를 구축하고 시험 독자(test reader)로서 훌륭한 피드백(feedback)을 주었으며, Gabriel Ebner는 기술 검토(technical review)를 맡아 주었습니다. Sarah Smith는 행정 측면이 원활히 돌아가도록 힘써 주었고, Vanessa Rodriguez는 소스 코드 하이라이팅(source-code highlighting) 라이브러리와 iOS의 특정 Safari 버전 사이의 까다로운 상호작용(interaction)을 진단하는 데 도움을 주었습니다.

이 책을 쓰는 데에는 정상 근무 시간 바깥의 많은 시간이 들어갔습니다.
제 아내 Ellie Thrane Christiansen은 평소보다 훨씬 더 큰 몫으로 가정을 돌보는 일을 떠맡아 주었고, 그녀가 그렇게 해 주지 않았다면 이 책은 존재할 수 없었을 것입니다.
매주 하루의 추가 업무는 우리 가족에게 결코 쉬운 일이 아니었습니다. 제가 집필하는 동안 보여 준 인내와 지원에 감사드립니다.

Lean을 둘러싼 온라인 공동체(community)는 이 프로젝트에 기술적으로나 정서적으로나 열정적인 지원을 보내 주었습니다.
특히 Sebastian Ullrich는 Lean의 메타프로그래밍 시스템(metaprogramming system)을 배우는 과정에서 결정적인 도움을 주었습니다. 덕분에 오류 메시지(error message)의 텍스트를 CI에서 검사하면서도 책 본문에 손쉽게 포함할 수 있게 해 주는 보조 코드(supporting code)를 작성할 수 있었습니다.
새 개정판(revision)을 올린 지 몇 시간도 되지 않아, 열정적인 독자들은 실수를 찾아내고 제안을 보내 주었으며 저에게 아낌없는 친절을 보여 주었습니다.
특히 Arien Malec, Asta Halkjær From, Bulhwi Cha, Craig Stuntz, Daniel Fabian, Evgenia Karunus, eyelash, Floris van Doorn, František Silváši, Henrik Böving, Ian Young, Jeremy Salwen, Jireh Loreaux, Kevin Buzzard, Lars Ericson, Liu Yuxi, Mac Malone, Malcolm Langfield, Mario Carneiro, Newell Jensen, Patrick Massot, Paul Chisholm, Pietro Monticone, Tomas Puverle, Yaël Dillies, Zhiyuan Bao, 그리고 Zyad Hassan에게 문체적(stylistic)·기술적(technical) 측면 모두에서 수많은 제안을 보내 준 것에 깊이 감사드립니다.
