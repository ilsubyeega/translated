# 인터페이스와 리스너

마침내 libwayland 추상화의 최상위 계층인 인터페이스와 리스너에 도달했습니다. 이전 장에서 논의한 개념들—`wl_proxy`와 `wl_resource`, 그리고 기본 요소들—은 libwayland 안에 존재하는 단일 구현이며, 이 계층을 지원하기 위해 존재합니다. XML 파일을 `wayland-scanner`에 넘기면, 고수준 프로토콜의 각 인터페이스에 특정한 *인터페이스*와 *리스너*, 그리고 이들과 저수준 와이어 프로토콜 인터페이스 사이의 글루 코드가 생성됩니다.

Wayland 연결의 각 행위자는 메시지를 받을 수도 있고 보낼 수도 있다는 점을 떠올리면 됩니다. 클라이언트는 이벤트를 듣고 요청을 보내며, 서버는 요청을 듣고 이벤트를 보냅니다. 각 쪽은 적절하게 이름 붙은 `wl_listener`를 사용해 상대방의 메시지를 듣습니다. 다음은 이 인터페이스의 예입니다.

```c
struct wl_surface_listener {
	/** surface enters an output */
	void (*enter)(void *data,
		      struct wl_surface *wl_surface,
		      struct wl_output *output);

	/** surface leaves an output */
	void (*leave)(void *data,
		      struct wl_surface *wl_surface,
		      struct wl_output *output);
};
```

이것은 `wl_surface`에 대한 클라이언트 측 리스너입니다. `wayland-scanner`가 이를 생성하는 데 사용하는 XML은 다음과 같습니다.

```xml
<interface name="wl_surface" version="4">
  <event name="enter">
    <arg name="output"
      type="object"
      interface="wl_output"/>
  </event>

  <event name="leave">
    <arg name="output"
      type="object"
      interface="wl_output"/>
  </event>
  <!-- additional details omitted for brevity -->
</interface>
```

이 이벤트들이 어떻게 리스너 인터페이스가 되는지는 꽤 분명할 것입니다. 각 함수 포인터는 임의의 사용자 데이터, 이벤트가 관련된 리소스에 대한 참조, 그리고 그 이벤트의 인자를 받습니다. 리스너는 다음과 같이 `wl_surface`에 바인딩할 수 있습니다.

```c
static void wl_surface_enter(void *data,
        struct wl_surface *wl_surface, struct wl_output *output) {
    // ...
}

static void wl_surface_leave(void *data,
        struct wl_surface *wl_surface, struct wl_output *output) {
    // ...
}

static const struct wl_surface_listener surface_listener = {
    .enter = wl_surface_enter,
    .leave = wl_surface_leave,
};

// ...

struct wl_surface *surf;
wl_surface_add_listener(surf, &surface_listener, NULL);
```

`wl_surface` 인터페이스는 클라이언트가 해당 서피스에 대해 보낼 수 있는 몇 가지 요청도 정의합니다.

```xml
<interface name="wl_surface" version="4">
  <request name="attach">
    <arg name="buffer"
      type="object"
      interface="wl_buffer"
      allow-null="true"/>
    <arg name="x" type="int"/>
    <arg name="y" type="int"/>
  </request>
  <!-- additional details omitted for brevity -->
</interface>
```

`wayland-scanner`는 다음 프로토타입과 함께 이 메시지를 마샬링하는 글루 코드를 생성합니다.

```c
void wl_surface_attach(struct wl_surface *wl_surface,
    struct wl_buffer *buffer, int32_t x, int32_t y);
```

인터페이스와 리스너에 대한 서버 측 코드는 동일하지만 방향이 반대입니다. 요청에 대한 리스너와 이벤트를 위한 글루 코드가 생성됩니다. libwayland가 메시지를 받으면 객체 ID와 그 인터페이스를 조회하고, 이를 사용해 메시지의 나머지를 디코딩합니다. 그런 다음 이 객체에 등록된 리스너를 찾아 메시지의 인자와 함께 여러분의 함수를 호출합니다.

그게 전부입니다! 여기까지 오는 데 몇 계층의 추상화를 거쳤지만, 이제 서버 코드에서 시작된 이벤트가 어떻게 와이어 위의 메시지가 되고, 클라이언트가 이를 이해하고, 클라이언트 코드로 디스패치되는지 이해했을 것입니다. 그러나 아직 답하지 않은 질문이 하나 남아 있습니다. 이 모든 것은 이미 Wayland 객체에 대한 참조를 가지고 있다고 전제합니다. 그런 참조는 어떻게 얻을까요?
