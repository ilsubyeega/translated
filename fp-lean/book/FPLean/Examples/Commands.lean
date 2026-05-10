import FPLean.Examples.Commands.Env
import FPLean.Examples.Commands.ShLex
import Lean.Elab
import Verso.FS

namespace FPLean.Commands
open Lean

variable {m : _} [Monad m] [MonadEnv m] [MonadLiftT IO m] [MonadLiftT BaseIO m] [MonadError m]

def ensureContainer (container : Ident) : m Container := do
  let name := container.getId
  if let some c := (containersExt.getState (← getEnv)).find? name then return c
  let tmp ← IO.FS.createTempDir
  let c : Container := ⟨tmp, {}⟩
  let projectRoot : System.FilePath := ".."
  let copyErrors : IO.Ref (Array String) ← IO.mkRef #[]
  Verso.FS.copyRecursively (fun s => copyErrors.modify (·.push s)) projectRoot tmp shouldCopy
  let errs ← (copyErrors.get : IO _)
  unless errs.isEmpty do
    throwErrorAt container "프로젝트를 컨테이너(container) {name}(으)로 복사하는 중 오류가 발생했습니다: {indentD <| MessageData.joinSep (errs.toList.map toMessageData) Format.line}"
  modifyEnv (containersExt.modifyState · (·.insert name c))
  return c
where
  shouldCopy (path : System.FilePath) : IO Bool := do
    let some x := path.fileName
      | return true
    return !(x.startsWith ".") && !(x == "site-packages") && !(x == "_out") && !(x == "static")

def requireContainer (container : Ident) : m Container := do
  let name := container.getId
  if let some c := (containersExt.getState (← getEnv)).find? name then return c
  else throwErrorAt container "찾지 못했습니다: '{name}'"

private def localeVars : Array String :=
  #["LANG", "LC_ALL"]

private def lakeVars : Array String :=
  #["ELAN_TOOLCHAIN", "LEAN_SYSROOT", "LEAN", "LAKE", "LAKE_HOME", "LEAN_PATH", "LAKE_CACHE_DIR", "LEAN_AR", "LEAN_CC", "DYLD_LIBRARY_PATH"]

private def fixPath (path : String) :=
  System.SearchPath.parse path
    |>.iter
    |>.map (·.toString)
    |>.filter (fun p => ((p.find? ".elan").isNone || (p.find? "toolchains").isNone))
    |>.toList
    |> System.SearchPath.separator.toString.intercalate


def command (container : Ident) (dir : System.FilePath) (command : StrLit) (viaShell := false) : m IO.Process.Output := do
  let c ← ensureContainer container
  unless dir.isRelative do
    throwError "상대 경로 디렉터리(relative directory)를 기대했지만 '{dir}'을(를) 받았습니다"
  let dir := c.workingDirectory / "examples" / dir
  IO.FS.createDirAll dir
  let (cmd, args) ← if viaShell then pure ("bash", #["-c", command.getString]) else cmdAndArgs
  let extraPath := (← IO.currentDir) / ".." / "examples" / ".lake" / "build" / "bin" |>.toString
  let extraPath := if extraPath.contains ' ' || extraPath.contains '"' || extraPath.contains '\'' then extraPath.quote else extraPath
  let path := (← IO.getEnv "PATH").map (System.SearchPath.separator.toString ++ ·) |>.getD ""
  let out ← IO.Process.output {
    cmd := cmd,
    args := args,
    cwd := dir,
    env := #[("PATH", some (extraPath ++ fixPath path))] ++ lakeVars.map (·, none) ++ localeVars.map (·, some "C.UTF-8")
  }
  if out.exitCode != 0 then
    let stdout := m!"표준 출력(stdout): {indentD out.stdout}"
    let stderr := m!"표준 오류(stderr): {indentD out.stderr}"
    throwErrorAt command "'{command.getString}' 명령의 종료 코드(exit code)가 0이 아닙니다 ({out.exitCode}).\n{indentD stdout}\n{indentD stderr}"
  modifyEnv (containersExt.modifyState · (·.insert container.getId { c with outputs := c.outputs.insert command.getString.trimAscii.copy out.stdout }))
  return out

where
  cmdAndArgs : m (String × Array String) := do
    match Shell.shlex command.getString with
    | .error e => throwErrorAt command e
    | .ok components =>
      if h : components.size = 0 then
        throwErrorAt command "명령(command)이 제공되지 않았습니다"
      else
        return (components[0], components.extract 1)


def commandOut (container : Ident) (command : StrLit) : m String := do
  let c ← requireContainer container
  if let some out := c.outputs[command.getString.trimAscii.copy]? then
    return out
  else throwErrorAt command "출력을 찾지 못했습니다: {indentD command}"

def fileContents (container : Ident) (file : StrLit) : m String := do
  let c ← requireContainer container
  let filename := c.workingDirectory / "examples" / file.getString
  unless (← filename.pathExists) do
    throwErrorAt file "{filename}이(가) 존재하지 않습니다"
  if (← filename.isDir) then
    throwErrorAt file "{filename}은(는) 디렉터리(directory)입니다"
  IO.FS.readFile filename


end Commands
