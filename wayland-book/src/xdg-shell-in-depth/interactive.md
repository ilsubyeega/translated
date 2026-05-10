# 대화형 이동과 크기 조절

많은 애플리케이션 창에는 사용자가 창을 끌어 옮기거나 크기를 조절하는 데 사용할 수 있는 대화형 UI 요소가 있습니다. 많은 Wayland 클라이언트는 기본적으로 이러한 대화형 요소를 제공하기 위해 자신의 창 장식을 스스로 책임진다고 기대합니다. X11에서는 애플리케이션 창이 화면 어디에나 독립적으로 자신을 배치할 수 있었고, 이를 사용해 이러한 상호작용을 구현했습니다.

그러나 Wayland의 의도적인 설계 특성 하나는 애플리케이션 창이 화면에서의 정확한 위치나 다른 창과의 상대적 위치를 알지 못하게 한다는 것입니다. 이 결정은 Wayland 컴포지터에 더 큰 유연성을 제공합니다. 창은 여러 곳에 동시에 표시될 수도 있고, VR 장면의 3D 공간에 배치될 수도 있으며, 그 밖의 어떤 새로운 방식으로든 제시될 수 있습니다. Wayland는 많은 장치와 폼 팩터에 일반적이고 폭넓게 적용될 수 있도록 설계되었습니다.

이 두 설계 요구를 균형 있게 맞추기 위해 XDG 톱레벨은 컴포지터에게 대화형 이동 또는 크기 조절 작업을 시작해 달라고 요청하는 데 사용할 수 있는 두 요청을 제공합니다. 인터페이스의 관련 부분은 다음과 같습니다.

```xml
<request name="move">
  <arg name="seat" type="object" interface="wl_seat" />
  <arg name="serial" type="uint" />
</request>
```

이전 장에서 설명한 팝업 생성 요청과 마찬가지로, 대화형 작업을 시작하려면 입력 이벤트 시리얼을 제공해야 합니다. 예를 들어 마우스 버튼 `down` 이벤트를 받으면, 그 이벤트의 시리얼을 사용해 대화형 이동 작업을 시작할 수 있습니다. 그 다음부터는 컴포지터가 넘겨받아 내부 좌표 공간에서 여러분의 창에 대한 대화형 작업을 시작합니다.

크기 조절은 작업에 관련된 창의 어느 가장자리 또는 모서리인지를 지정해야 하기 때문에 조금 더 복잡합니다.

```xml
<enum name="resize_edge">
  <entry name="none" value="0"/>
  <entry name="top" value="1"/>
  <entry name="bottom" value="2"/>
  <entry name="left" value="4"/>
  <entry name="top_left" value="5"/>
  <entry name="bottom_left" value="6"/>
  <entry name="right" value="8"/>
  <entry name="top_right" value="9"/>
  <entry name="bottom_right" value="10"/>
</enum>

<request name="resize">
  <arg name="seat" type="object" interface="wl_seat" />
  <arg name="serial" type="uint" />
  <arg name="edges" type="uint" />
</request>
```

그러나 그 밖에는 거의 같은 방식으로 동작합니다. 사용자가 창의 왼쪽 아래 모서리를 클릭해 드래그한다면, 대응하는 시트와 시리얼을 사용해 대화형 크기 조절 요청을 보내고, `edges` 인자를 `bottom_left`로 설정할 수 있습니다.

클라이언트가 대화형 클라이언트 측 창 장식을 완전히 구현하기 위해 필요한 요청이 하나 더 있습니다.

```xml
<request name="show_window_menu">
  <arg name="seat" type="object" interface="wl_seat" />
  <arg name="serial" type="uint" />
  <arg name="x" type="int" />
  <arg name="y" type="int" />
</request>
```

창 닫기나 최소화 같은 창 작업을 제공하는 문맥 메뉴는 창 장식을 클릭할 때 종종 표시됩니다. 창 장식이 클라이언트에 의해 관리되는 경우, 이는 클라이언트가 주도하는 상호작용을 창 최소화 같은 컴포지터 주도 메타 작업과 연결해 줍니다. 클라이언트가 클라이언트 측 장식을 사용한다면 이 목적을 위해 이 요청을 사용할 수 있습니다.

## xdg-decoration

클라이언트 측 장식의 동작을 논의할 때 언급해야 할 마지막 세부 사항은, 애초에 그 사용 여부 협상을 관장하는 프로토콜입니다. 서로 다른 Wayland 클라이언트와 서버는 서버 측 또는 클라이언트 측 창 장식 사용에 대해 서로 다른 선호를 가질 수 있습니다. 이러한 의도를 표현하기 위해 프로토콜 확장인 `xdg-decoration`이 사용됩니다. 이는 wayland-protocols에서 찾을 수 있습니다. 프로토콜은 다음 전역 객체를 제공합니다.

```xml
<interface name="zxdg_decoration_manager_v1" version="1">
  <request name="destroy" type="destructor" />

  <request name="get_toplevel_decoration">
    <arg name="id" type="new_id" interface="zxdg_toplevel_decoration_v1"/>
    <arg name="toplevel" type="object" interface="xdg_toplevel"/>
  </request>
</interface>
```

`xdg_toplevel` 객체를 `get_toplevel_decoration` 요청에 전달하면 다음 인터페이스를 가진 객체를 얻을 수 있습니다.

```xml
<interface name="zxdg_toplevel_decoration_v1" version="1">
  <request name="destroy" type="destructor" />

  <enum name="mode">
    <entry name="client_side" value="1" />
    <entry name="server_side" value="2" />
  </enum>

  <request name="set_mode">
    <arg name="mode" type="uint" enum="mode" />
  </request>

  <request name="unset_mode" />

  <event name="configure">
    <arg name="mode" type="uint" enum="mode" />
  </event>
</interface>
```

`set_mode` 요청은 클라이언트의 선호를 표현하는 데 사용되고, `unset_mode`는 선호가 없음을 표현하는 데 사용됩니다. 그런 다음 컴포지터는 `configure` 이벤트를 사용해 클라이언트에게 클라이언트 측 장식을 사용할지 여부를 알려 줍니다. 더 자세한 내용은 전체 XML을 참조하십시오.
