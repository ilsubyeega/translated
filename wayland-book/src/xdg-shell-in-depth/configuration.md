# 구성과 수명 주기

앞서 우리는 원하는 고정 크기인 640x480으로 창을 만들었습니다. 그러나 컴포지터는 종종 우리의 창이 어떤 크기를 가져야 하는지에 대해 의견을 가지고 있으며, 우리도 선호를 전달하고 싶을 수 있습니다. 이를 하지 않으면 바람직하지 않은 동작으로 이어지는 경우가 많습니다. 예를 들어 컴포지터가 서피스를 더 작게 만들라고 알려 주려 하는데, 창의 일부가 잘려 나갈 수 있습니다.

컴포지터는 애플리케이션이 어떤 맥락에서 표시되고 있는지에 대해 추가 단서를 제공할 수 있습니다. 애플리케이션이 최대화되었는지 또는 전체 화면인지, 다른 창이나 디스플레이 가장자리에 맞닿아 한쪽 이상에서 타일링되었는지, 포커스를 받았는지 또는 유휴 상태인지 등을 알려 줄 수 있습니다. `wl_surface`가 클라이언트에서 서버로 서피스 변경을 원자적으로 전달하는 데 사용되듯, `xdg_surface` 인터페이스는 컴포지터가 변경을 제안하고 클라이언트가 이를 확인하기 위한 다음 두 메시지를 제공합니다.

```xml
<request name="ack_configure">
  <arg name="serial" type="uint" />
</request>

<event name="configure">
  <arg name="serial" type="uint" />
</event>
```

이 메시지들 자체만으로는 의미가 거의 없습니다. 그러나 `xdg_surface`의 각 하위 클래스(`xdg_toplevel`과 `xdg_popup`)에는 서버가 “configure”에 앞서 보낼 수 있는 추가 이벤트가 있습니다. 이를 통해 지금까지 언급한 각각의 제안이 이루어집니다. 서버는 최대화 여부, 포커스 여부, 제안 크기 같은 모든 상태를 보낸 뒤 시리얼이 포함된 `configure` 이벤트를 보냅니다. 클라이언트가 이러한 제안과 일관된 상태를 취하면, 같은 시리얼을 가진 `ack_configure` 요청을 보내 이를 나타냅니다. 연결된 `wl_surface`의 다음 커밋 시점에 컴포지터는 상태가 일관되다고 간주합니다.

## XDG 최상위 수명 주기

7장의 예제 코드는 동작하지만, 지금은 데스크톱의 훌륭한 구성원이라고 보기 어렵습니다. 컴포지터가 권장하는 크기를 따르지 않으며, 사용자가 창을 닫으려고 해도 사라지지 않습니다. 컴포지터가 제공하는 이러한 이벤트에 응답하려면 두 Wayland 이벤트, `configure`와 `close`를 다뤄야 합니다.

```xml
<event name="configure">
  <arg name="width" type="int"/>
  <arg name="height" type="int"/>
  <arg name="states" type="array"/>
</event>

<event name="close" />
```

`width`와 `height`는 창에 대해 컴포지터가 선호하는 크기이며[^1], `states`는 다음 값들의 배열입니다.

```xml
<enum name="state">
  <entry name="maximized" />
  <entry name="fullscreen" />
  <entry name="resizing" />
  <entry name="activated" />
  <entry name="tiled_left" />
  <entry name="tiled_right" />
  <entry name="tiled_top" />
  <entry name="tiled_bottom" />
</enum>
```

`close` 이벤트는 무시할 수도 있습니다. 대표적인 이유는 저장하지 않은 작업을 저장할지 확인하는 대화 상자를 사용자에게 보여 주기 위해서입니다. 7장의 예제 코드는 이러한 이벤트를 지원하도록 꽤 쉽게 갱신할 수 있습니다.

```diff
diff --git a/client.c b/client.c
--- a/client.c
+++ b/client.c
@@ -70,9 +70,10 @@ struct client_state {
 	struct xdg_surface *xdg_surface;
 	struct xdg_toplevel *xdg_toplevel;
 	/* State */
-	bool closed;
 	float offset;
 	uint32_t last_frame;
+	int width, height;
+	bool closed;
 };
 
 static void wl_buffer_release(void *data, struct wl_buffer *wl_buffer) {
@@ -86,7 +87,7 @@ static const struct wl_buffer_listener wl_buffer_listener = {
 static struct wl_buffer *
 draw_frame(struct client_state *state)
 {
-	const int width = 640, height = 480;
+	int width = state->width, height = state->height;
 	int stride = width * 4;
 	int size = stride * height;
 
@@ -124,6 +125,32 @@ draw_frame(struct client_state *state)
 	return buffer;
 }
 
+static void
+xdg_toplevel_configure(void *data,
+		struct xdg_toplevel *xdg_toplevel, int32_t width, int32_t height,
+		struct wl_array *states)
+{
+	struct client_state *state = data;
+	if (width == 0 || height == 0) {
+		/* Compositor is deferring to us */
+		return;
+	}
+	state->width = width;
+	state->height = height;
+}
+
+static void
+xdg_toplevel_close(void *data, struct xdg_toplevel *toplevel)
+{
+	struct client_state *state = data;
+	state->closed = true;
+}
+
+static const struct xdg_toplevel_listener xdg_toplevel_listener = {
+	.configure = xdg_toplevel_configure,
+	.close = xdg_toplevel_close,
+};
+
 static void
 xdg_surface_configure(void *data,
 		struct xdg_surface *xdg_surface, uint32_t serial)
@@ -163,7 +190,7 @@ wl_surface_frame_done(void *data, struct wl_callback *cb, uint32_t time)
 	cb = wl_surface_frame(state->wl_surface);
 	wl_callback_add_listener(cb, &wl_surface_frame_listener, state);
 
-	/* Update scroll amount at 8 pixels per second */
+	/* Update scroll amount at 24 pixels per second */
 	if (state->last_frame != 0) {
 		int elapsed = time - state->last_frame;
 		state->offset += elapsed / 1000.0 * 24;
@@ -217,6 +244,8 @@ int
 main(int argc, char *argv[])
 {
 	struct client_state state = { 0 };
+	state.width = 640;
+	state.height = 480;
 	state.wl_display = wl_display_connect(NULL);
 	state.wl_registry = wl_display_get_registry(state.wl_display);
 	wl_registry_add_listener(state.wl_registry, &wl_registry_listener, &state);
@@ -227,6 +256,8 @@ main(int argc, char *argv[])
 			state.xdg_wm_base, state.wl_surface);
 	xdg_surface_add_listener(state.xdg_surface, &xdg_surface_listener, &state);
 	state.xdg_toplevel = xdg_surface_get_toplevel(state.xdg_surface);
+	xdg_toplevel_add_listener(state.xdg_toplevel,
+			&xdg_toplevel_listener, &state);
 	xdg_toplevel_set_title(state.xdg_toplevel, "Example client");
 	wl_surface_commit(state.wl_surface);
 
```

이 클라이언트를 다시 컴파일하고 실행하면, 이전보다 훨씬 더 잘 동작한다는 것을 알 수 있을 것입니다.

## 상태 변경 요청하기

클라이언트도 컴포지터에게 클라이언트를 이러한 상태 중 하나로 넣어 달라고 요청하거나, 창 크기에 제약을 둘 수 있습니다.

```xml
<request name="set_max_size">
  <arg name="width" type="int"/>
  <arg name="height" type="int"/>
</request>

<request name="set_min_size">
  <arg name="width" type="int"/>
  <arg name="height" type="int"/>
</request>

<request name="set_maximized" />

<request name="unset_maximized" />

<request name="set_fullscreen" />
  <arg name="output"
    type="object"
    interface="wl_output"
    allow-null="true"/>
</request>

<request name="unset_fullscreen" />

<request name="set_minimized" />
```

컴포지터는 대응하는 `configure` 이벤트를 보내 이러한 요청에 대한 승인을 나타냅니다.

[^1]: 이는 클라이언트가 `set_window_geometry` 요청으로 보낸 창 기하를 고려합니다. 제안 크기에는 창 기하가 나타내는 공간만 포함됩니다.
