# XDG 서피스

xdg-shell 영역의 서피스는 `xdg_surfaces`라고 불리며, 이 인터페이스는 두 종류의 XDG 서피스, 즉 톱레벨(toplevel)과 팝업(popup)에 공통인 일부 기능을 제공합니다. 하지만 각 XDG 서피스 종류의 의미론은 여전히 충분히 다르기 때문에, 추가 역할을 통해 명시적으로 지정되어야 합니다.

`xdg_surface` 인터페이스는 서피스에 팝업 또는 톱레벨이라는 더 구체적인 역할을 할당하기 위한 추가 요청을 제공합니다. 객체를 `xdg_wm_base` 전역 객체에 바인딩한 뒤에는 `get_xdg_surface` 요청을 사용해 `wl_surface`에 대한 XDG 서피스를 얻을 수 있습니다.

```xml
<request name="get_xdg_surface">
  <arg name="id" type="new_id" interface="xdg_surface"/>
  <arg name="surface" type="object" interface="wl_surface"/>
</request>
```

`xdg_surface` 인터페이스에는 서피스에 톱레벨 또는 팝업이라는 더 구체적인 역할을 할당하는 요청 외에도, 두 역할에 공통인 중요한 기능이 포함되어 있습니다. 톱레벨 및 팝업 고유 의미론으로 넘어가기 전에 이를 검토합니다.

```xml
<event name="configure">
  <arg name="serial" type="uint" summary="serial of the configure event"/>
</event>

<request name="ack_configure">
  <arg name="serial" type="uint" summary="the serial from the configure event"/>
</request>
```

xdg-surface의 가장 중요한 API는 이 쌍입니다. `configure`와 `ack_configure`입니다. Wayland의 목표가 모든 프레임을 완벽하게 만드는 것이라는 점을 기억할 것입니다. 이는 상태 변경이 반쯤 적용된 프레임이 보이지 않는다는 뜻입니다. 이를 달성하려면 클라이언트와 서버 사이에서 이러한 변경을 동기화해야 합니다. XDG 서피스에서는 이 메시지 쌍이 이를 지원하는 메커니즘입니다.

지금은 기초만 다루고 있으므로, 이 두 이벤트의 중요성을 이렇게 요약하겠습니다. 서버에서 오는 이벤트가 서피스의 구성(또는 재구성)을 알려 주면 이를 대기 중인 상태에 적용합니다. `configure` 이벤트가 도착하면 대기 중인 변경 사항을 적용하고, `ack_configure`를 사용해 그렇게 했음을 확인한 뒤, 새 프레임을 렌더링하고 커밋합니다. 다음 장에서 이를 실제로 보여 주고, 8.1장에서 자세히 설명하겠습니다.

```xml
<request name="set_window_geometry">
  <arg name="x" type="int"/>
  <arg name="y" type="int"/>
  <arg name="width" type="int"/>
  <arg name="height" type="int"/>
</request>
```

`set_window_geometry` 요청은 주로 클라이언트 측 장식을 사용하는 애플리케이션에서, 서피스의 어떤 부분이 창의 일부로 간주되고 어떤 부분이 그렇지 않은지 구분하는 데 사용됩니다. 가장 흔하게는 창 뒤에 렌더링된 클라이언트 측 그림자(drop-shadow)가 창의 일부로 간주되지 않도록 제외하는 데 사용됩니다. 컴포지터는 이 정보를 적용해 창 배치와 상호작용에 대한 자신의 동작을 제어할 수 있습니다.
