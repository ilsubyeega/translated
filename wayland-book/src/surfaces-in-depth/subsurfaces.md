# 서브서피스

핵심 Wayland 프로토콜인 `wayland.xml`에는 서피스 역할이 하나만[^1] 정의되어 있습니다. 바로 서브서피스입니다. 서브서피스는 부모 서피스를 기준으로 한 X, Y 위치를 가지며, 이 위치는 부모 서피스의 경계에 제한될 필요가 없습니다. 또한 형제 서피스 및 부모 서피스와의 상대적인 Z 순서를 가집니다.

이 기능의 사용 사례에는 네이티브 픽셀 형식으로 비디오 서피스를 재생하면서 RGBA 사용자 인터페이스나 자막을 그 위에 표시하는 것, 주 애플리케이션 인터페이스에는 OpenGL 서피스를 사용하고 창 장식은 서브서피스로 소프트웨어 렌더링하는 것, 클라이언트에서 다시 그리지 않고 UI 일부를 이동하는 것 등이 있습니다. 하드웨어 플레인의 도움을 받으면 컴포지터 역시 서브서피스를 갱신하기 위해 아무것도 다시 그릴 필요가 없을 수도 있습니다. 특히 임베디드 시스템에서는 사용 사례에 맞을 때 매우 유용할 수 있습니다. 영리하게 설계된 애플리케이션은 서브서피스를 활용해 매우 효율적으로 동작할 수 있습니다.

이를 관리하는 인터페이스는 `wl_subcompositor` 인터페이스입니다. `get_subsurface` 요청은 서브컴포지터의 주요 진입점입니다.

```xml
<request name="get_subsurface">
  <arg name="id" type="new_id" interface="wl_subsurface" />
  <arg name="surface" type="object" interface="wl_surface" />
  <arg name="parent" type="object" interface="wl_surface" />
</request>
```

`wl_surface`와 연결된 `wl_subsurface` 객체를 얻으면, 그 서피스는 해당 서피스의 자식이 됩니다. 서브서피스도 다시 서브서피스를 가질 수 있으므로, 어떤 최상위 서피스 아래에 정렬된 서피스 트리가 만들어집니다. 이 자식들을 조작하는 일은 `wl_subsurface` 인터페이스를 통해 이루어집니다.

```xml
<request name="set_position">
  <arg name="x" type="int" summary="x coordinate in the parent surface"/>
  <arg name="y" type="int" summary="y coordinate in the parent surface"/>
</request>

<request name="place_above">
  <arg name="sibling" type="object" interface="wl_surface" />
</request>

<request name="place_below">
  <arg name="sibling" type="object" interface="wl_surface" />
</request>

<request name="set_sync" />
<request name="set_desync" />
```

서브서피스의 z 순서는 같은 부모를 공유하는 형제 서피스 또는 부모 서피스 자체의 위나 아래에 배치하여 바꿀 수 있습니다.

`wl_subsurface`의 여러 속성 동기화에는 약간의 설명이 필요합니다. 위치와 z 순서 속성은 부모 서피스의 수명 주기와 동기화됩니다. 주 서피스에 대해 `wl_surface.commit` 요청이 전송되면, 그 모든 서브서피스는 위치와 z 순서 변경 사항을 함께 적용받습니다.

그러나 이 서브서피스와 연결된 `wl_surface` 상태, 예를 들어 버퍼 연결과 대미지 누적은 부모 서피스의 수명 주기와 연결될 필요가 없습니다. 이것이 `set_sync`와 `set_desync` 요청의 목적입니다. 부모 서피스와 동기화된 서브서피스는 부모 서피스가 커밋될 때 자신의 모든 상태를 커밋합니다. 비동기화된 서피스는 다른 서피스처럼 자체 커밋 수명 주기를 관리합니다.

요약하면, sync와 desync 요청은 버퍼링되지 않고 즉시 적용됩니다. 위치와 z 순서 요청은 버퍼링되며, 서피스의 sync/desync 속성에 영향을 받지 않습니다. 이들은 항상 부모 서피스와 함께 커밋됩니다. 연결된 `wl_surface`의 나머지 서피스 상태는 서브서피스의 sync/desync 상태에 따라 커밋됩니다.

[^1]: 폐기 예정인 `wl_shell` 인터페이스는 제외합니다.
