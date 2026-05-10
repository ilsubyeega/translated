import SubVerso.Examples
import Lean.Data.NameMap
import Std.Data.HashMap
import VersoManual
import Lean.DocString.Syntax

open Lean (NameMap MessageSeverity)
open Lean.Doc.Syntax
open Std

namespace FPLean


open Verso Doc Elab Genre.Manual ArgParse Code Highlighted WebAssets Output Html
open SubVerso.Highlighting
open Lean

-- TODO C#, TypeScript, Python 등의 구문 강조(syntax highlighting)를 추가하기 (매뉴얼에서 C에 사용한 것과 같은 기법 사용)

@[code_block_expander CSharp]
def CSharp : CodeBlockExpander
  | _args, code => do
    return #[← ``(Block.code $(quote code.getString))]

@[role_expander CSharp]
def inlineCSharp : RoleExpander
  | _args, code => do
    let #[code] := code
      | throwErrorAt (mkNullNode code) "정확히 하나의 코드 인자(code argument)를 기대했습니다"
    let `(inline|code($code)) := code
      | throwErrorAt code "코드(code)를 기대했습니다"
    return #[← ``(Inline.code $(quote code.getString))]

@[code_block_expander Kotlin]
def Kotlin : CodeBlockExpander
  | _args, code => do
    return #[← ``(Block.code $(quote code.getString))]

@[role_expander Kotlin]
def inlineKotlin : RoleExpander
  | _args, code => do
    let #[code] := code
      | throwErrorAt (mkNullNode code) "정확히 하나의 코드 인자(code argument)를 기대했습니다"
    let `(inline|code($code)) := code
      | throwErrorAt code "코드(code)를 기대했습니다"
    return #[← ``(Inline.code $(quote code.getString))]

@[code_block_expander cpp]
def cpp : CodeBlockExpander
  | _args, code => do
    return #[← ``(Block.code $(quote code.getString))]

@[role_expander cpp]
def inlineCpp : RoleExpander
  | _args, code => do
    let #[code] := code
      | throwErrorAt (mkNullNode code) "정확히 하나의 코드 인자(code argument)를 기대했습니다"
    let `(inline|code($code)) := code
      | throwErrorAt code "코드(code)를 기대했습니다"
    return #[← ``(Inline.code $(quote code.getString))]


@[code_block_expander typescript]
def typescript : CodeBlockExpander
  | _args, code => do
    return #[← ``(Block.code $(quote code.getString))]

@[role_expander typescript]
def inlineTypescript : RoleExpander
  | _args, code => do
    let #[code] := code
      | throwErrorAt (mkNullNode code) "정확히 하나의 코드 인자(code argument)를 기대했습니다"
    let `(inline|code($code)) := code
      | throwErrorAt code "코드(code)를 기대했습니다"
    return #[← ``(Inline.code $(quote code.getString))]

@[role_expander c]
def c : RoleExpander
  | _args, code => do
    let #[code] := code
      | throwErrorAt (mkNullNode code) "정확히 하나의 코드 인자(code argument)를 기대했습니다"
    let `(inline|code($code)) := code
      | throwErrorAt code "코드(code)를 기대했습니다"
    return #[← ``(Inline.code $(quote code.getString))]

@[role_expander java]
def java : RoleExpander
  | _args, code => do
    let #[code] := code
      | throwErrorAt (mkNullNode code) "정확히 하나의 코드 인자(code argument)를 기대했습니다"
    let `(inline|code($code)) := code
      | throwErrorAt code "코드(code)를 기대했습니다"
    return #[← ``(Inline.code $(quote code.getString))]

@[role_expander rust]
def rust : RoleExpander
  | _args, code => do
    let #[code] := code
      | throwErrorAt (mkNullNode code) "정확히 하나의 코드 인자(code argument)를 기대했습니다"
    let `(inline|code($code)) := code
      | throwErrorAt code "코드(code)를 기대했습니다"
    return #[← ``(Inline.code $(quote code.getString))]

@[code_block_expander python]
def python : CodeBlockExpander
  | _args, code => do
    return #[← ``(Block.code $(quote code.getString))]

@[role_expander python]
def inlinePython : RoleExpander
  | _args, code => do
    let #[code] := code
      | throwErrorAt (mkNullNode code) "정확히 하나의 코드 인자(code argument)를 기대했습니다"
    let `(inline|code($code)) := code
      | throwErrorAt code "코드(code)를 기대했습니다"
    return #[← ``(Inline.code $(quote code.getString))]

@[code_block_expander fsharp]
def fsharp : CodeBlockExpander
  | _args, code => do
    return #[← ``(Block.code $(quote code.getString))]

@[role_expander fsharp]
def fsharpInline : RoleExpander
  | _args, code => do
    let #[code] := code
      | throwErrorAt (mkNullNode code) "정확히 하나의 코드 인자(code argument)를 기대했습니다"
    let `(inline|code($code)) := code
      | throwErrorAt code "코드(code)를 기대했습니다"
    return #[← ``(Inline.code $(quote code.getString))]


@[code_block_expander fsharpError]
def fsharpError : CodeBlockExpander
  | _args, code => do
    return #[← ``(Block.code $(quote code.getString))]


section

variable [Monad m] [MonadError m]

structure IncludePythonConfig where
  file : String
  anchor? : Option Ident

instance : FromArgs IncludePythonConfig m where
  fromArgs :=   IncludePythonConfig.mk <$> .positional' `file <*> .named' `anchor true

end

/--
어떤 줄이 앵커(anchor) 표시자(indicator)일 수 있다면, 시작은 `true`, 끝은 `false`와 함께
그 앵커의 이름(name)을 반환합니다.

앵커(anchor)는 `ANCHOR:` 또는 `ANCHOR_END:`를 포함하고, 그 뒤에 앵커의 이름(name)이
이어지는 줄로 이루어집니다.
-/
def anchor? (line : String) : Except String (String × Bool) := do
  let mut line := line.trimAscii
  line := line.dropWhile (· ≠ 'A')
  if line.startsWith "ANCHOR:" then
    line := line.dropPrefix "ANCHOR:"
    line := line.trimAsciiStart
    if line.isEmpty then throw "`ANCHOR:` 뒤에 이름(name)을 기대했습니다" else return (line.copy, true)
  else if line.startsWith "ANCHOR_END:" then
    line := line.dropPrefix "ANCHOR_END:"
    line := line.trimAsciiStart
    if line.isEmpty then throw "`ANCHOR_END:` 뒤에 이름(name)을 기대했습니다" else return (line.copy, false)
  else throw s!"`ANCHOR:` 또는 `ANCHOR_END:`를 기대했지만 {line}을(를) 받았습니다"

private def stringAnchors (s : String) : Except String (String × HashMap String String) := do
  let mut out := ""
  let mut anchors : HashMap String String := {}
  let mut openAnchors : HashMap String String := {}
  let lines := s.splitToList (· == '\n')
  for line in lines do
    if let some (a, isOpener) := anchor? line |>.toOption then
      if isOpener then
        if openAnchors.contains a then throw s!"이미 열려 있습니다: {a}"
        else openAnchors := openAnchors.insert a ""
      else
        if let some txt := openAnchors[a]? then
          anchors := anchors.insert a txt
          openAnchors := openAnchors.erase a
        else throw s!"열려 있지 않습니다: {a}"
    else
      out := out ++ line ++ "\n"
      for (k, v) in openAnchors do
        openAnchors := openAnchors.insert k (v ++ line ++ "\n")
  for a in openAnchors.keys do
    throw s!"앵커(anchor) {a}가 끝까지 닫히지 않았습니다"
  return (out, anchors)

@[code_block_expander includePython]
def includePython : CodeBlockExpander
  | args, code => do
    let {file, anchor?} ← parseThe IncludePythonConfig args
    let s ← IO.FS.readFile file
    let txt ←
      if let some a := anchor? then
        let .ok (_, as) := stringAnchors s
          | throwErrorAt a m!"앵커(anchor)를 파싱(parse)하지 못했습니다"
        let some txt := as[a.getId.eraseMacroScopes.toString]?
          | throwErrorAt a m!"{as.keys}에서 찾지 못했습니다"
        pure txt
      else
        pure s
    _ ← ExpectString.expectString "파일(file)" code txt
    return #[← ``(Block.code $(quote code.getString))]
