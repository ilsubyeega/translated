# Wayland 디스플레이

지금까지는 Wayland 프로토콜이 클라이언트와 서버 사이에서 객체의 공동 소유권을 어떻게 관리하는지 설명하면서 중요한 세부 사항 하나를 빼놓았습니다. 애초에 그런 객체들이 어떻게 만들어지는가 하는 점입니다. Wayland 디스플레이, 즉 `wl_display`는 모든 Wayland 연결에 암묵적으로 존재합니다. 이 객체는 다음 인터페이스를 가집니다.

```xml
<interface name="wl_display" version="1">
  <request name="sync">
    <arg name="callback" type="new_id" interface="wl_callback"
       summary="callback object for the sync request"/>
  </request>

  <request name="get_registry">
    <arg name="registry" type="new_id" interface="wl_registry"
      summary="global registry object"/>
  </request>

  <event name="error">
    <arg name="object_id" type="object" summary="object where the error occurred"/>
    <arg name="code" type="uint" summary="error code"/>
    <arg name="message" type="string" summary="error description"/>
  </event>

  <enum name="error">
    <entry name="invalid_object" value="0" />
    <entry name="invalid_method" value="1" />
    <entry name="no_memory" value="2" />
    <entry name="implementation" value="3" />
  </enum>

  <event name="delete_id">
    <arg name="id" type="uint" summary="deleted object ID"/>
  </event>
</interface>
```

일반적인 Wayland 사용자에게 이 중 가장 흥미로운 것은 `get_registry`입니다. 이는 다음 장에서 자세히 이야기하겠습니다. 간단히 말해 레지스트리는 다른 객체를 할당하는 데 사용됩니다. 인터페이스의 나머지 부분은 연결을 관리하기 위한 잡무에 쓰이며, 직접 libwayland 대체 구현을 작성하는 것이 아니라면 일반적으로 중요하지 않습니다.

대신 이 장에서는 Wayland 연결을 성립하고 유지하기 위해 libwayland가 `wl_display` 객체와 연결해 제공하는 여러 함수에 초점을 맞춥니다. 이 함수들은 와이어 프로토콜의 요청과 이벤트에 직접 관련되기보다는 libwayland의 내부 상태를 조작하는 데 사용됩니다.

이 함수들 중 가장 중요한 것, 즉 디스플레이를 성립하는 일부터 시작하겠습니다. 클라이언트의 경우 서버에 실제로 연결하는 과정을 다루고, 서버의 경우 클라이언트가 연결할 수 있도록 디스플레이를 구성하는 과정을 다룹니다.
