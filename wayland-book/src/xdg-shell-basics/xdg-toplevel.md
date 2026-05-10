# 애플리케이션 창

여기까지 오기 위해 꽤 많은 사전 작업을 거쳤습니다. 하지만 이제 때가 되었습니다. XDG 톱레벨(`xdg_toplevel`)은 마침내 애플리케이션 창을 표시하는 데 사용할 인터페이스입니다. XDG 톱레벨 인터페이스에는 애플리케이션 창을 관리하기 위한 많은 요청과 이벤트가 있으며, 여기에는 최소화 및 최대화 상태 처리, 창 제목 설정 등이 포함됩니다. 각 부분은 이후 장들에서 자세히 논의할 것이므로, 지금은 기본에만 집중하겠습니다.

지난 장에서 얻은 지식을 바탕으로, `wl_surface`로부터 `xdg_surface`를 얻을 수 있다는 것을 압니다. 하지만 이는 첫 단계일 뿐입니다. 즉 서피스를 XDG 셸의 영역 안으로 들여오는 일입니다. 다음 단계는 그 XDG 서피스를 XDG 톱레벨, 즉 “최상위” 애플리케이션 창으로 바꾸는 것입니다. 이렇게 이름 붙은 이유는 XDG 셸로 결국 만들게 될 창과 팝업 메뉴 계층에서 최상위 위치를 차지하기 때문입니다. 이를 만들려면 `xdg_surface` 인터페이스의 적절한 요청을 사용할 수 있습니다.

```xml
<request name="get_toplevel">
  <arg name="id" type="new_id" interface="xdg_toplevel"/>
</request>
```

이 새 `xdg_toplevel` 인터페이스는 애플리케이션 창의 생명주기를 관리하기 위한 여러 요청과 이벤트를 제공합니다. 10장에서 이를 깊이 살펴보겠지만, 지금은 무언가를 화면에 띄우고 싶을 것입니다. 이전 장에서 논의한 XDG 서피스의 `configure`와 `ack_configure` 연결을 처리하고, `wl_buffer`를 `wl_surface`에 붙이고 커밋하면 애플리케이션 창이 나타나 사용자에게 버퍼의 내용을 보여 줍니다. 바로 이를 수행하는 예제 코드는 다음 장에서 제공합니다. 이 예제는 아직 다루지 않은 XDG 톱레벨 요청도 하나 더 활용합니다.

```xml
<request name="set_title">
  <arg name="title" type="string"/>
</request>
```

이는 꽤 자명할 것입니다. 예제 코드에서는 사용하지 않지만 애플리케이션에 적절할 수 있는 비슷한 요청도 있습니다.

```xml
<request name="set_app_id">
  <arg name="app_id" type="string"/>
</request>
```

제목은 보통 창 장식, 작업 표시줄 등에 표시되고, app ID는 애플리케이션을 식별하거나 창들을 함께 묶는 데 사용됩니다. 예를 들어 창 제목을 “Application windows — The Wayland Protocol — Firefox”로, app ID를 “firefox”로 설정하는 식으로 이를 활용할 수 있습니다.

요약하면, 다음 단계를 통해 빈 상태에서 화면의 창까지 갈 수 있습니다.

1. `wl_compositor`에 바인딩하고 이를 사용해 `wl_surface`를 만듭니다.
1. `xdg_wm_base`에 바인딩하고 이를 사용해 `wl_surface`와 함께 `xdg_surface`를 만듭니다.
1. `xdg_surface.get_toplevel`로 `xdg_surface`에서 `xdg_toplevel`을 만듭니다.
1. `xdg_surface`에 대한 리스너를 구성하고 `configure` 이벤트를 기다립니다.
1. 원하는 버퍼 할당 메커니즘(예: `wl_shm`)에 바인딩하고 공유 버퍼를 할당한 뒤, 그 안에 내용을 렌더링합니다.
1. `wl_surface.attach`를 사용해 `wl_buffer`를 `wl_surface`에 붙입니다.
1. `configure`에서 받은 시리얼을 전달해 `xdg_surface.ack_configure`를 사용하고, 적절한 프레임을 준비했음을 확인합니다.
1. `wl_surface.commit` 요청을 보냅니다.

이 단계들이 실제로 동작하는 모습은 다음 페이지에서 확인할 수 있습니다.
