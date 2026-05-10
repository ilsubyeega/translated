import Lake
open Lake DSL

require subverso from git "https://github.com/leanprover/subverso.git"@"main"


package greeting {
  -- 여기에 패키지(package) 설정 옵션(configuration options)을 추가하세요
}

@[default_target]
lean_lib Greeting

@[default_target]
lean_lib Aux

@[default_target]
lean_exe greeting {
  root := `Main
}
