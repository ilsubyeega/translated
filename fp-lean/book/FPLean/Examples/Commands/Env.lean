import Lean.Environment
import Std.Data.HashMap
import SubVerso.Highlighting.Highlighted
import SubVerso.Module


open Lean Std

open SubVerso Highlighting Module Highlighted

namespace FPLean

structure Container where
  /-- 컨테이너(container)의 임시 작업 디렉터리(working directory) -/
  workingDirectory : System.FilePath
  /-- 컨테이너(container)에서 실행한 각 명령(command)의 저장된 출력(output) -/
  outputs : HashMap String String := {}

initialize containersExt : (EnvExtension (NameMap Container)) ← registerEnvExtension (pure {})
