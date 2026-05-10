# 글로벌과 레지스트리

2.1장에서 보았듯이 각 요청과 이벤트는 객체 ID와 연결되어 있지만, 지금까지는 객체가 어떻게 생성되는지 이야기하지 않았습니다. Wayland 메시지를 받으면, 이를 디코딩하기 위해 그 객체 ID가 어떤 인터페이스를 나타내는지 알아야 합니다. 또한 사용 가능한 객체를 협상하고, 새 객체를 만들고, 그 객체에 ID를 할당하는 일을 어떤 방식으로든 수행해야 합니다. Wayland에서는 이 두 문제를 한꺼번에 해결합니다. 객체 ID를 *바인딩*할 때, 이후 모든 메시지에서 그 객체에 사용할 인터페이스에 합의하고, 로컬 상태 안에 객체 ID에서 인터페이스로 가는 매핑을 저장합니다.

이를 부트스트랩하기 위해 서버는 *글로벌* 객체 목록을 제공합니다. 이러한 글로벌은 그 자체로 정보와 기능을 제공하는 경우도 많지만, 대개는 애플리케이션 창 생성처럼 다양한 목적을 달성하기 위해 추가 객체를 중개하는 데 사용됩니다. 이 글로벌 자체도 고유한 객체 ID와 인터페이스를 가지며, 우리는 이것들도 어떻게든 할당하고 합의해야 합니다.

닭과 달걀 문제가 떠오르기 시작했을 테니, 여기서 핵심 요령을 설명하겠습니다. 연결을 만들 때 객체 ID 1은 이미 `wl_display` 인터페이스에 암묵적으로 할당되어 있습니다. 그 인터페이스를 떠올리고 `wl_display::get_registry` 요청에 주목하십시오.

```xml
<interface name="wl_display" version="1">
  <request name="sync">
    <arg name="callback" type="new_id" interface="wl_callback" />
  </request>

  <request name="get_registry">
    <arg name="registry" type="new_id" interface="wl_registry" />
  </request>

  <!-- ... -->
</interface>
```

`wl_display::get_registry` 요청은 객체 ID를 `wl_registry` 인터페이스에 바인딩하는 데 사용할 수 있으며, 이 인터페이스는 `wayland.xml`에서 다음으로 발견되는 인터페이스입니다. `wl_display`가 항상 객체 ID 1을 가진다는 점을 고려하면, 다음 와이어 메시지는 이해될 것입니다(빅 엔디언).

```
C->S    00000001 000C0001 00000002            .... .... ....
```

이를 분해하면 첫 번째 숫자는 객체 ID입니다. 두 번째 숫자의 최상위 16비트는 메시지의 총 길이(바이트 단위)이고, 최하위 비트들은 요청 opcode입니다. 나머지 워드(하나뿐입니다)는 인자입니다. 요약하면 이는 객체 ID 1(`wl_display`)에서 요청 1(0부터 시작)을 호출하는 것이며, 이 요청은 하나의 인자, 즉 새 객체를 위한 생성된 ID를 받습니다. XML 문서에서 이 새 ID가 `wl_registry` 인터페이스의 지배를 받도록 미리 정의되어 있다는 점에 주목하세요.

```xml
<interface name="wl_registry" version="1">
  <request name="bind">
    <arg name="name" type="uint" />
    <arg name="id" type="new_id" />
  </request>

  <event name="global">
    <arg name="name" type="uint" />
    <arg name="interface" type="string" />
    <arg name="version" type="uint" />
  </event>

  <event name="global_remove">
    <arg name="name" type="uint" />
  </event>
</interface>
```

다음 장들에서 논의할 인터페이스가 바로 이것입니다.
