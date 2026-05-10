import Lake
open Lake DSL


package «earlyreturn» {
  -- 여기에 패키지(package) 설정 옵션(configuration options)을 추가하세요
}


@[default_target]
lean_exe «earlyreturn» {
  root := `EarlyReturn
}
