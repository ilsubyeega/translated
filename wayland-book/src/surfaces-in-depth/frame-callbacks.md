# 프레임 콜백

서피스를 갱신하는 가장 단순한 방법은 변경이 필요할 때 새 프레임을 렌더링하고 붙이는 것입니다. 이 접근 방식은 예를 들어 이벤트 기반 애플리케이션과 잘 맞습니다. 사용자가 키를 누르면 텍스트 상자를 다시 렌더링해야 하므로, 즉시 다시 렌더링하고 적절한 영역을 대미지로 표시한 뒤 다음 프레임에 제시할 새 버퍼를 붙이면 됩니다.

그러나 어떤 애플리케이션은 프레임을 계속 렌더링하고 싶을 수 있습니다. 비디오 게임의 프레임을 렌더링하거나, 비디오를 재생하거나, 애니메이션을 렌더링하는 경우입니다. 디스플레이에는 본질적인 *새로 고침 빈도*가 있습니다. 이는 디스플레이가 갱신 내용을 표시할 수 있는 가장 빠른 속도이며, 보통 60 Hz, 144 Hz 같은 숫자입니다. 이보다 빠르게 프레임을 렌더링하는 것은 의미가 없고 리소스 낭비입니다. CPU, GPU, 심지어 사용자의 배터리까지 낭비합니다. 각 디스플레이 새로 고침 사이에 여러 프레임을 보내면 마지막 프레임을 제외한 나머지는 버려지고, 헛되이 렌더링된 셈이 됩니다.

게다가 컴포지터가 여러분을 위해 새 프레임을 보여 주고 싶지 않을 수도 있습니다. 애플리케이션이 화면 밖에 있거나, 최소화되어 있거나, 다른 창 뒤에 숨겨져 있을 수 있습니다. 또는 애플리케이션의 작은 썸네일만 표시되고 있어 리소스를 절약하기 위해 더 낮은 프레임레이트로 렌더링하고 싶을 수도 있습니다. 이런 이유로 Wayland 클라이언트에서 프레임을 계속 렌더링하는 가장 좋은 방법은 컴포지터가 새 프레임을 받을 준비가 되었을 때 알려 주도록 하는 것입니다. 바로 *프레임 콜백*을 사용하는 것입니다.

```xml
<interface name="wl_surface" version="4">
  <!-- ... -->

  <request name="frame">
    <arg name="callback" type="new_id" interface="wl_callback" />
  </request>

  <!-- ... -->
</interface>
```

이 요청은 꽤 단순한 인터페이스를 가진 `wl_callback` 객체를 할당합니다.

```xml
<interface name="wl_callback" version="1">
  <event name="done">
    <arg name="callback_data" type="uint" />
  </event>
</interface>
```

서피스에 대해 프레임 콜백을 요청하면, 컴포지터는 이 서피스에 대한 새 프레임을 받을 준비가 되었을 때 콜백 객체로 `done` 이벤트를 보냅니다. `frame` 이벤트의 경우 `callback_data`는 지정되지 않은 epoch에서 시작한 현재 시간(밀리초)으로 설정됩니다. 이를 마지막 프레임과 비교해 애니메이션의 진행 정도를 계산하거나 입력 이벤트를 스케일할 수 있습니다.[^1]

프레임 콜백을 도구 상자에 넣었으니, 7.3장의 애플리케이션이 매 프레임 조금씩 스크롤되도록 갱신해 보지 않을 이유가 없습니다. 먼저 `client_state` 구조체에 약간의 상태를 추가합니다.

```diff
--- a/client.c
+++ b/client.c
@@ -71,6 +71,8 @@ struct client_state {
 	struct xdg_surface *xdg_surface;
 	struct xdg_toplevel *xdg_toplevel;
+	/* State */
+	float offset;
+	uint32_t last_frame;
 };
 
 static void wl_buffer_release(void *data, struct wl_buffer *wl_buffer) {
```

그런 다음 `draw_frame` 함수가 오프셋을 고려하도록 갱신합니다.

```diff
@@ -107,9 +109,10 @@ draw_frame(struct client_state *state)
 	close(fd);
 
 	/* Draw checkerboxed background */
+	int offset = (int)state->offset % 8;
 	for (int y = 0; y < height; ++y) {
 		for (int x = 0; x < width; ++x) {
-			if ((x + y / 8 * 8) % 16 < 8)
+			if (((x + offset) + (y + offset) / 8 * 8) % 16 < 8)
 				data[y * width + x] = 0xFF666666;
 			else
 				data[y * width + x] = 0xFFEEEEEE;
```

`main` 함수에서는 첫 새 프레임을 위한 콜백을 등록합니다.

```diff
@@ -195,6 +230,9 @@ main(int argc, char *argv[])
 	xdg_toplevel_set_title(state.xdg_toplevel, "Example client");
 	wl_surface_commit(state.wl_surface);
 
+	struct wl_callback *cb = wl_surface_frame(state.wl_surface);
+	wl_callback_add_listener(cb, &wl_surface_frame_listener, &state);
+
 	while (wl_display_dispatch(state.wl_display)) {
 		/* This space deliberately left blank */
 	}
```

그리고 다음과 같이 구현합니다.

```diff
@@ -147,6 +150,38 @@ static const struct xdg_wm_base_listener xdg_wm_base_listener = {
 	.ping = xdg_wm_base_ping,
 };
 
+static const struct wl_callback_listener wl_surface_frame_listener;
+
+static void
+wl_surface_frame_done(void *data, struct wl_callback *cb, uint32_t time)
+{
+	/* Destroy this callback */
+	wl_callback_destroy(cb);
+
+	/* Request another frame */
+	struct client_state *state = data;
+	cb = wl_surface_frame(state->wl_surface);
+	wl_callback_add_listener(cb, &wl_surface_frame_listener, state);
+
+	/* Update scroll amount at 24 pixels per second */
+	if (state->last_frame != 0) {
+		int elapsed = time - state->last_frame;
+		state->offset += elapsed / 1000.0 * 24;
+	}
+
+	/* Submit a frame for this event */
+	struct wl_buffer *buffer = draw_frame(state);
+	wl_surface_attach(state->wl_surface, buffer, 0, 0);
+	wl_surface_damage_buffer(state->wl_surface, 0, 0, INT32_MAX, INT32_MAX);
+	wl_surface_commit(state->wl_surface);
+
+	state->last_frame = time;
+}
+
+static const struct wl_callback_listener wl_surface_frame_listener = {
+	.done = wl_surface_frame_done,
+};
+
 static void
 registry_global(void *data, struct wl_registry *wl_registry,
 		uint32_t name, const char *interface, uint32_t version)
```

이제 각 프레임마다 다음을 수행합니다.

1. 이제 사용한 프레임 콜백을 파괴합니다.
2. 다음 프레임을 위한 새 콜백을 요청합니다.
3. 새 프레임을 렌더링하고 제출합니다.

세 번째 단계는 나누어 보면 다음과 같습니다.

1. 지난 프레임 이후 흐른 시간을 사용해 일정한 속도로 스크롤하도록 새 오프셋으로 상태를 갱신합니다.
2. 새 `wl_buffer`를 준비하고 그 안에 프레임을 렌더링합니다.
3. 새 `wl_buffer`를 서피스에 붙입니다.
4. 전체 서피스를 대미지로 표시합니다.
5. 서피스를 커밋합니다.

3단계와 4단계는 서피스의 *대기 중인* 상태를 갱신하여 새 버퍼를 제공하고 전체 서피스가 바뀌었음을 나타냅니다. 5단계는 이 대기 중인 상태를 커밋해 서피스의 현재 상태에 적용하고, 다음 프레임에서 사용하게 합니다. 새 버퍼를 원자적으로 적용한다는 것은 이전 프레임의 절반만 보이는 일이 없다는 뜻이며, 결과적으로 보기 좋은 찢김 없는 경험이 됩니다. 갱신된 클라이언트를 컴파일하고 실행하면 직접 확인할 수 있습니다.

[^1]: 더 정확한 정보가 필요하다면 12.1장에서 각 프레임이 사용자에게 정확히 언제 제시되었는지 나노초 해상도로 알려 주는 프로토콜 확장을 이야기합니다.
