# 예제 코드 확장하기

이전 장들에서는 자신의 서피스를 디스플레이에 제시할 수 있는 단순한 클라이언트를 만들었습니다. 이제 이 코드를 조금 확장해 입력 이벤트를 받을 수 있는 클라이언트를 만들어 보겠습니다. 단순함을 위해 입력 이벤트를 stderr에 기록하기만 하겠습니다.

지금까지 다룬 것보다 훨씬 많은 코드가 필요합니다. 먼저 해야 할 일은 시트를 설정하는 것입니다.

## 시트 설정하기

먼저 시트에 대한 참조가 필요합니다. 이를 `client_state` 구조체에 추가하고, 나중에 사용할 키보드, 포인터, 터치 객체도 추가하겠습니다.

```diff
        struct wl_shm *wl_shm;
        struct wl_compositor *wl_compositor;
        struct xdg_wm_base *xdg_wm_base;
+       struct wl_seat *wl_seat;
        /* Objects */
        struct wl_surface *wl_surface;
        struct xdg_surface *xdg_surface;
+       struct wl_keyboard *wl_keyboard;
+       struct wl_pointer *wl_pointer;
+       struct wl_touch *wl_touch;
        /* State */
        float offset;
        uint32_t last_frame;
        int width, height;
```

또한 해당 시트에 대한 리스너를 등록하도록 `registry_global`을 갱신해야 합니다.

```diff
                                wl_registry, name, &xdg_wm_base_interface, 1);
                xdg_wm_base_add_listener(state->xdg_wm_base,
                                &xdg_wm_base_listener, state);
+       } else if (strcmp(interface, wl_seat_interface.name) == 0) {
+               state->wl_seat = wl_registry_bind(
+                               wl_registry, name, &wl_seat_interface, 7);
+               wl_seat_add_listener(state->wl_seat,
+                               &wl_seat_listener, state);
        }
 }
```

시트 인터페이스의 최신 버전인 버전 7에 바인딩한다는 점에 주목하십시오. 이 리스너도 연결합니다.

```diff
+static void
+wl_seat_capabilities(void *data, struct wl_seat *wl_seat, uint32_t capabilities)
+{
+       struct client_state *state = data;
+       /* TODO */
+}
+
+static void
+wl_seat_name(void *data, struct wl_seat *wl_seat, const char *name)
+{
+       fprintf(stderr, "seat name: %s\n", name);
+}
+
+static const struct wl_seat_listener wl_seat_listener = {
+       .capabilities = wl_seat_capabilities,
+       .name = wl_seat_name,
+};
```

이제 컴파일(`cc -o client client.c xdg-shell-protocol.c`)하고 실행하면, 시트의 이름이 stderr에 출력되는 것을 볼 수 있을 것입니다.

## 포인터 이벤트 연결하기

포인터 이벤트로 넘어갑시다. 기억하겠지만 Wayland 서버에서 오는 포인터 이벤트는 하나의 논리적 이벤트로 누적되어야 합니다. 이 때문에 이를 저장할 구조체를 정의해야 합니다.

```diff
+enum pointer_event_mask {
+       POINTER_EVENT_ENTER = 1 << 0,
+       POINTER_EVENT_LEAVE = 1 << 1,
+       POINTER_EVENT_MOTION = 1 << 2,
+       POINTER_EVENT_BUTTON = 1 << 3,
+       POINTER_EVENT_AXIS = 1 << 4,
+       POINTER_EVENT_AXIS_SOURCE = 1 << 5,
+       POINTER_EVENT_AXIS_STOP = 1 << 6,
+       POINTER_EVENT_AXIS_DISCRETE = 1 << 7,
+};
+
+struct pointer_event {
+       uint32_t event_mask;
+       wl_fixed_t surface_x, surface_y;
+       uint32_t button, state;
+       uint32_t time;
+       uint32_t serial;
+       struct {
+               bool valid;
+               wl_fixed_t value;
+               int32_t discrete;
+       } axes[2];
+       uint32_t axis_source;
+};
```

여기서는 단일 포인터 프레임에 대해 어떤 이벤트를 받았는지 식별하기 위해 비트마스크를 사용하고, 각 이벤트의 관련 정보를 해당 필드에 저장하겠습니다. 이를 상태 구조체에도 추가합니다.

```diff
        /* State */
        float offset;
        uint32_t last_frame;
        int width, height;
        bool closed;
+       struct pointer_event pointer_event;
 };
```

그런 다음 포인터 입력이 가능한 시트에 대해 포인터 객체를 설정하도록 `wl_seat_capabilities`를 갱신해야 합니다.

```diff
 static void
 wl_seat_capabilities(void *data, struct wl_seat *wl_seat, uint32_t capabilities)
 {
        struct client_state *state = data;
-       /* TODO */
+
+       bool have_pointer = capabilities & WL_SEAT_CAPABILITY_POINTER;
+
+       if (have_pointer && state->wl_pointer == NULL) {
+               state->wl_pointer = wl_seat_get_pointer(state->wl_seat);
+               wl_pointer_add_listener(state->wl_pointer,
+                               &wl_pointer_listener, state);
+       } else if (!have_pointer && state->wl_pointer != NULL) {
+               wl_pointer_release(state->wl_pointer);
+               state->wl_pointer = NULL;
+       }
 }
```

여기에는 약간의 설명이 필요합니다. `capabilities`가 이 시트가 지원하는 장치 종류의 비트마스크라는 점을 떠올리면 됩니다. 특정 기능(capability)과 비트 AND(&)를 수행했을 때 해당 기능이 지원된다면 0이 아닌 값이 나옵니다. 그러므로 포인터가 있고 아직 구성하지 *않았다면*, 첫 번째 분기로 들어가 `wl_seat_get_pointer`를 사용해 포인터 참조를 얻고 상태에 저장합니다. 시트가 포인터를 지원하지 *않지만* 이미 하나를 구성했다면, `wl_pointer_release`를 사용해 이를 제거합니다. 예를 들어 사용자가 마우스를 뽑았다가 다시 꽂을 때처럼, 시트의 기능은 런타임에 바뀔 수 있다는 점을 기억해야 합니다.

또한 포인터에 대한 리스너도 구성했습니다. 이를 위한 구조체도 추가합니다.

```diff
+static const struct wl_pointer_listener wl_pointer_listener = {
+       .enter = wl_pointer_enter,
+       .leave = wl_pointer_leave,
+       .motion = wl_pointer_motion,
+       .button = wl_pointer_button,
+       .axis = wl_pointer_axis,
+       .frame = wl_pointer_frame,
+       .axis_source = wl_pointer_axis_source,
+       .axis_stop = wl_pointer_axis_stop,
+       .axis_discrete = wl_pointer_axis_discrete,
+};
```

포인터에는 많은 이벤트가 있습니다. 한번 살펴봅시다.

```diff
+static void
+wl_pointer_enter(void *data, struct wl_pointer *wl_pointer,
+               uint32_t serial, struct wl_surface *surface,
+               wl_fixed_t surface_x, wl_fixed_t surface_y)
+{
+       struct client_state *client_state = data;
+       client_state->pointer_event.event_mask |= POINTER_EVENT_ENTER;
+       client_state->pointer_event.serial = serial;
+       client_state->pointer_event.surface_x = surface_x,
+               client_state->pointer_event.surface_y = surface_y;
+}
+
+static void
+wl_pointer_leave(void *data, struct wl_pointer *wl_pointer,
+               uint32_t serial, struct wl_surface *surface)
+{
+       struct client_state *client_state = data;
+       client_state->pointer_event.serial = serial;
+       client_state->pointer_event.event_mask |= POINTER_EVENT_LEAVE;
+}
```

`enter`와 `leave` 이벤트는 꽤 직관적이며, 나머지 구현을 위한 바탕을 마련합니다. 이벤트 마스크를 갱신해 적절한 이벤트를 포함시키고, 제공받은 데이터로 이를 채웁니다. `motion`과 `button` 이벤트도 상당히 비슷합니다.

```diff
+static void
+wl_pointer_motion(void *data, struct wl_pointer *wl_pointer, uint32_t time,
+               wl_fixed_t surface_x, wl_fixed_t surface_y)
+{
+       struct client_state *client_state = data;
+       client_state->pointer_event.event_mask |= POINTER_EVENT_MOTION;
+       client_state->pointer_event.time = time;
+       client_state->pointer_event.surface_x = surface_x,
+               client_state->pointer_event.surface_y = surface_y;
+}
+
+static void
+wl_pointer_button(void *data, struct wl_pointer *wl_pointer, uint32_t serial,
+               uint32_t time, uint32_t button, uint32_t state)
+{
+       struct client_state *client_state = data;
+       client_state->pointer_event.event_mask |= POINTER_EVENT_BUTTON;
+       client_state->pointer_event.time = time;
+       client_state->pointer_event.serial = serial;
+       client_state->pointer_event.button = button,
+               client_state->pointer_event.state = state;
+}
```

축 이벤트는 조금 더 복잡합니다. 축이 수평과 수직 두 개이기 때문입니다. 따라서 `pointer_event` 구조체에는 두 그룹의 축 이벤트를 담은 배열이 포함되어 있습니다. 이를 처리하는 코드는 대략 다음과 같습니다.

```diff
+static void
+wl_pointer_axis(void *data, struct wl_pointer *wl_pointer, uint32_t time,
+               uint32_t axis, wl_fixed_t value)
+{
+       struct client_state *client_state = data;
+       client_state->pointer_event.event_mask |= POINTER_EVENT_AXIS;
+       client_state->pointer_event.time = time;
+       client_state->pointer_event.axes[axis].valid = true;
+       client_state->pointer_event.axes[axis].value = value;
+}
+
+static void
+wl_pointer_axis_source(void *data, struct wl_pointer *wl_pointer,
+               uint32_t axis_source)
+{
+       struct client_state *client_state = data;
+       client_state->pointer_event.event_mask |= POINTER_EVENT_AXIS_SOURCE;
+       client_state->pointer_event.axis_source = axis_source;
+}
+
+static void
+wl_pointer_axis_stop(void *data, struct wl_pointer *wl_pointer,
+               uint32_t time, uint32_t axis)
+{
+       struct client_state *client_state = data;
+       client_state->pointer_event.time = time;
+       client_state->pointer_event.event_mask |= POINTER_EVENT_AXIS_STOP;
+       client_state->pointer_event.axes[axis].valid = true;
+}
+
+static void
+wl_pointer_axis_discrete(void *data, struct wl_pointer *wl_pointer,
+               uint32_t axis, int32_t discrete)
+{
+       struct client_state *client_state = data;
+       client_state->pointer_event.event_mask |= POINTER_EVENT_AXIS_DISCRETE;
+       client_state->pointer_event.axes[axis].valid = true;
+       client_state->pointer_event.axes[axis].discrete = discrete;
+}
```

영향을 받은 축을 갱신한다는 주된 차이를 제외하면 마찬가지로 직관적입니다. `valid` 불리언 사용에도 주목하십시오. 한 축은 갱신하지만 다른 축은 갱신하지 않는 포인터 프레임을 받을 수 있으므로, 이 `valid` 값을 사용해 `frame` 이벤트에서 어떤 축이 갱신되었는지 판단합니다.

말이 나온 김에, 이제 주인공인 “frame” 핸들러를 볼 시간입니다.

```diff
+static void
+wl_pointer_frame(void *data, struct wl_pointer *wl_pointer)
+{
+       struct client_state *client_state = data;
+       struct pointer_event *event = &client_state->pointer_event;
+       fprintf(stderr, "pointer frame @ %d: ", event->time);
+
+       if (event->event_mask & POINTER_EVENT_ENTER) {
+               fprintf(stderr, "entered %f, %f ",
+                               wl_fixed_to_double(event->surface_x),
+                               wl_fixed_to_double(event->surface_y));
+       }
+
+       if (event->event_mask & POINTER_EVENT_LEAVE) {
+               fprintf(stderr, "leave");
+       }
+
+       if (event->event_mask & POINTER_EVENT_MOTION) {
+               fprintf(stderr, "motion %f, %f ",
+                               wl_fixed_to_double(event->surface_x),
+                               wl_fixed_to_double(event->surface_y));
+       }
+
+       if (event->event_mask & POINTER_EVENT_BUTTON) {
+               char *state = event->state == WL_POINTER_BUTTON_STATE_RELEASED ?
+                       "released" : "pressed";
+               fprintf(stderr, "button %d %s ", event->button, state);
+       }
+
+       uint32_t axis_events = POINTER_EVENT_AXIS
+               | POINTER_EVENT_AXIS_SOURCE
+               | POINTER_EVENT_AXIS_STOP
+               | POINTER_EVENT_AXIS_DISCRETE;
+       char *axis_name[2] = {
+               [WL_POINTER_AXIS_VERTICAL_SCROLL] = "vertical",
+               [WL_POINTER_AXIS_HORIZONTAL_SCROLL] = "horizontal",
+       };
+       char *axis_source[4] = {
+               [WL_POINTER_AXIS_SOURCE_WHEEL] = "wheel",
+               [WL_POINTER_AXIS_SOURCE_FINGER] = "finger",
+               [WL_POINTER_AXIS_SOURCE_CONTINUOUS] = "continuous",
+               [WL_POINTER_AXIS_SOURCE_WHEEL_TILT] = "wheel tilt",
+       };
+       if (event->event_mask & axis_events) {
+               for (size_t i = 0; i < 2; ++i) {
+                       if (!event->axes[i].valid) {
+                               continue;
+                       }
+                       fprintf(stderr, "%s axis ", axis_name[i]);
+                       if (event->event_mask & POINTER_EVENT_AXIS) {
+                               fprintf(stderr, "value %f ", wl_fixed_to_double(
+                                                       event->axes[i].value));
+                       }
+                       if (event->event_mask & POINTER_EVENT_AXIS_DISCRETE) {
+                               fprintf(stderr, "discrete %d ",
+                                               event->axes[i].discrete);
+                       }
+                       if (event->event_mask & POINTER_EVENT_AXIS_SOURCE) {
+                               fprintf(stderr, "via %s ",
+                                               axis_source[event->axis_source]);
+                       }
+                       if (event->event_mask & POINTER_EVENT_AXIS_STOP) {
+                               fprintf(stderr, "(stopped) ");
+                       }
+               }
+       }
+
+       fprintf(stderr, "\n");
+       memset(event, 0, sizeof(*event));
+}
```

확실히 이 무리 중 가장 길지요? 그래도 너무 혼란스럽지는 않기를 바랍니다. 여기서 하는 일은 이 프레임에 대해 누적된 상태를 보기 좋게 stderr에 출력하는 것뿐입니다. 지금 다시 컴파일하고 실행하면, 창 위에서 마우스를 움직이며 입력 이벤트가 출력되는 것을 볼 수 있을 것입니다!

## 키보드 이벤트 연결하기

XKB 상태를 저장할 필드를 `client_state` 구조체에 추가합니다.

```diff
@@ -105,6 +107,9 @@ struct client_state {
        int width, height;
        bool closed;
        struct pointer_event pointer_event;
+       struct xkb_state *xkb_state;
+       struct xkb_context *xkb_context;
+       struct xkb_keymap *xkb_keymap;
};
```

이를 정의하려면 xkbcommon 헤더가 필요합니다. 하는 김에 `assert.h`도 포함하겠습니다.

```diff
@@ -1,4 +1,5 @@
 #define _POSIX_C_SOURCE 200112L
+#include <assert.h>
 #include <errno.h>
 #include <fcntl.h>
 #include <limits.h>
@@ -9,6 +10,7 @@
 #include <time.h>
 #include <unistd.h>
 #include <wayland-client.h>
+#include <xkbcommon/xkbcommon.h>
 #include "xdg-shell-client-protocol.h"
```

`main` 함수에서 xkb_context도 초기화해야 합니다.

```diff
@@ -603,6 +649,7 @@ main(int argc, char *argv[])
        state.height = 480;
        state.wl_display = wl_display_connect(NULL);
        state.wl_registry = wl_display_get_registry(state.wl_display);
+       state.xkb_context = xkb_context_new(XKB_CONTEXT_NO_FLAGS);
        wl_registry_add_listener(state.wl_registry, &wl_registry_listener, &state);
        wl_display_roundtrip(state.wl_display);
```

다음으로 키보드 리스너도 연결하도록 시트 기능(capability) 함수를 갱신합니다.

```diff
        } else if (!have_pointer && state->wl_pointer != NULL) {
                wl_pointer_release(state->wl_pointer);
                state->wl_pointer = NULL;
        }
+
+       bool have_keyboard = capabilities & WL_SEAT_CAPABILITY_KEYBOARD;
+
+       if (have_keyboard && state->wl_keyboard == NULL) {
+               state->wl_keyboard = wl_seat_get_keyboard(state->wl_seat);
+               wl_keyboard_add_listener(state->wl_keyboard,
+                               &wl_keyboard_listener, state);
+       } else if (!have_keyboard && state->wl_keyboard != NULL) {
+               wl_keyboard_release(state->wl_keyboard);
+               state->wl_keyboard = NULL;
+       }
 }
```

여기서 사용하는 `wl_keyboard_listener`도 정의해야 합니다.

```diff
+static const struct wl_keyboard_listener wl_keyboard_listener = {
+       .keymap = wl_keyboard_keymap,
+       .enter = wl_keyboard_enter,
+       .leave = wl_keyboard_leave,
+       .key = wl_keyboard_key,
+       .modifiers = wl_keyboard_modifiers,
+       .repeat_info = wl_keyboard_repeat_info,
+};
```

이제 변경의 핵심입니다. 키맵부터 시작합니다.

```diff
+static void
+wl_keyboard_keymap(void *data, struct wl_keyboard *wl_keyboard,
+               uint32_t format, int32_t fd, uint32_t size)
+{
+       struct client_state *client_state = data;
+       assert(format == WL_KEYBOARD_KEYMAP_FORMAT_XKB_V1);
+
+       char *map_shm = mmap(NULL, size, PROT_READ, MAP_SHARED, fd, 0);
+       assert(map_shm != MAP_FAILED);
+
+       struct xkb_keymap *xkb_keymap = xkb_keymap_new_from_string(
+                       client_state->xkb_context, map_shm,
+                       XKB_KEYMAP_FORMAT_TEXT_V1, XKB_KEYMAP_COMPILE_NO_FLAGS);
+       munmap(map_shm, size);
+       close(fd);
+
+       struct xkb_state *xkb_state = xkb_state_new(xkb_keymap);
+       xkb_keymap_unref(client_state->xkb_keymap);
+       xkb_state_unref(client_state->xkb_state);
+       client_state->xkb_keymap = xkb_keymap;
+       client_state->xkb_state = xkb_state;
+}
```

이제 왜 `assert.h`를 추가했는지 알 수 있습니다. 여기서는 키맵 형식이 우리가 기대하는 형식인지 확인하는 데 사용합니다. 그런 다음 mmap을 사용해 컴포지터가 보낸 파일 디스크립터를 `xkb_keymap_new_from_string`에 전달할 수 있는 `char *` 포인터로 매핑합니다. 그 뒤 munmap과 close를 잊지 마세요. 이후 XKB 상태를 설정합니다. 또한 컴포지터가 런타임에 키맵을 바꾸는 경우에 대비해, 이 함수가 이전 호출에서 설정했던 기존 XKB 키맵이나 상태를 unref했다는 점에도 주목하세요.[^1]

```diff
+static void
+wl_keyboard_enter(void *data, struct wl_keyboard *wl_keyboard,
+               uint32_t serial, struct wl_surface *surface,
+               struct wl_array *keys)
+{
+       struct client_state *client_state = data;
+       fprintf(stderr, "keyboard enter; keys pressed are:\n");
+       uint32_t *key;
+       wl_array_for_each(key, keys) {
+               char buf[128];
+               xkb_keysym_t sym = xkb_state_key_get_one_sym(
+                               client_state->xkb_state, *key + 8);
+               xkb_keysym_get_name(sym, buf, sizeof(buf));
+               fprintf(stderr, "sym: %-12s (%d), ", buf, sym);
+               xkb_state_key_get_utf8(client_state->xkb_state,
+                               *key + 8, buf, sizeof(buf));
+               fprintf(stderr, "utf8: '%s'\n", buf);
+       }
+}
```

키보드가 우리 서피스에 “enter”하면, 우리는 키보드 포커스를 받은 것입니다. 컴포지터는 그 시점에 이미 눌려 있던 키 목록을 전달하며, 여기서는 이를 열거하고 keysym 이름과 UTF-8 대응값을 로그에 남깁니다. 키가 눌릴 때도 비슷한 일을 하겠습니다.

```diff
+static void
+wl_keyboard_key(void *data, struct wl_keyboard *wl_keyboard,
+               uint32_t serial, uint32_t time, uint32_t key, uint32_t state)
+{
+       struct client_state *client_state = data;
+       char buf[128];
+       uint32_t keycode = key + 8;
+       xkb_keysym_t sym = xkb_state_key_get_one_sym(
+                       client_state->xkb_state, keycode);
+       xkb_keysym_get_name(sym, buf, sizeof(buf));
+       const char *action =
+               state == WL_KEYBOARD_KEY_STATE_PRESSED ? "press" : "release";
+       fprintf(stderr, "key %s: sym: %-12s (%d), ", action, buf, sym);
+       xkb_state_key_get_utf8(client_state->xkb_state, keycode,
+                       buf, sizeof(buf));
+       fprintf(stderr, "utf8: '%s'\n", buf);
+}
```

마지막으로 남은 세 이벤트에 대한 작은 구현을 추가합니다.

```diff
+static void
+wl_keyboard_leave(void *data, struct wl_keyboard *wl_keyboard,
+               uint32_t serial, struct wl_surface *surface)
+{
+       fprintf(stderr, "keyboard leave\n");
+}
+
+static void
+wl_keyboard_modifiers(void *data, struct wl_keyboard *wl_keyboard,
+               uint32_t serial, uint32_t mods_depressed,
+               uint32_t mods_latched, uint32_t mods_locked,
+               uint32_t group)
+{
+       struct client_state *client_state = data;
+       xkb_state_update_mask(client_state->xkb_state,
+               mods_depressed, mods_latched, mods_locked, 0, 0, group);
+}
+
+static void
+wl_keyboard_repeat_info(void *data, struct wl_keyboard *wl_keyboard,
+               int32_t rate, int32_t delay)
+{
+       /* Left as an exercise for the reader */
+}
```

수식자에 대해서는 이를 더 디코딩할 수도 있지만, 대부분의 애플리케이션에는 필요하지 않을 것입니다. 여기서는 XKB 상태만 갱신합니다. 키 반복 처리의 경우에는 여러분의 애플리케이션에 특화된 제약이 많습니다. 텍스트 입력을 반복하고 싶나요? 키보드 단축키를 반복하고 싶나요? 이런 타이밍은 여러분의 이벤트 루프와 어떻게 상호작용하나요? 이 질문들의 답은 여러분이 결정할 몫입니다.

다시 컴파일하면, 창에 타이핑을 시작하고 입력이 로그에 출력되는 것을 볼 수 있을 것입니다. 만세!

## 터치 이벤트 연결하기

마지막으로 터치 가능 장치 지원을 추가하겠습니다. 포인터와 마찬가지로 터치 장치에도 “frame” 이벤트가 있습니다. 그러나 한 프레임 안에서 여러 터치 포인트가 갱신될 가능성이 있기 때문에 더 복잡합니다. 누적 상태를 표현할 구조체와 enum을 몇 가지 더 추가하겠습니다.

```diff
+enum touch_event_mask {
+       TOUCH_EVENT_DOWN = 1 << 0,
+       TOUCH_EVENT_UP = 1 << 1,
+       TOUCH_EVENT_MOTION = 1 << 2,
+       TOUCH_EVENT_CANCEL = 1 << 3,
+       TOUCH_EVENT_SHAPE = 1 << 4,
+       TOUCH_EVENT_ORIENTATION = 1 << 5,
+};
+
+struct touch_point {
+       bool valid;
+       int32_t id;
+       uint32_t event_mask;
+       wl_fixed_t surface_x, surface_y;
+       wl_fixed_t major, minor;
+       wl_fixed_t orientation;
+};
+
+struct touch_event {
+       uint32_t event_mask;
+       uint32_t time;
+       uint32_t serial;
+       struct touch_point points[10];
+};
```

여기서는 대부분의 사용자가 그보다 많은 손가락을 사용하지 않을 것이라고 가정하고 임의로 터치 포인트 10개를 선택했습니다. 더 큰 다중 사용자 터치스크린이라면 더 높은 한도가 필요할 수 있습니다. 또한 일부 터치 하드웨어는 동시에 10개보다 적은 터치 포인트를 지원합니다. 8개도 흔하며, 더 적게 지원하는 하드웨어도 오래된 장치에서는 흔합니다.

이 구조체를 `client_state`에 추가하겠습니다.

```diff
@@ -110,6 +135,7 @@ struct client_state {
        struct xkb_state *xkb_state;
        struct xkb_context *xkb_context;
        struct xkb_keymap *xkb_keymap;
+       struct touch_event touch_event;
 };
```

그리고 터치 지원이 가능할 때 리스너를 연결하도록 시트 기능(capability) 핸들러를 갱신하겠습니다.

```diff
        } else if (!have_keyboard && state->wl_keyboard != NULL) {
                wl_keyboard_release(state->wl_keyboard);
                state->wl_keyboard = NULL;
        }
+
+       bool have_touch = capabilities & WL_SEAT_CAPABILITY_TOUCH;
+
+       if (have_touch && state->wl_touch == NULL) {
+               state->wl_touch = wl_seat_get_touch(state->wl_seat);
+               wl_touch_add_listener(state->wl_touch,
+                               &wl_touch_listener, state);
+       } else if (!have_touch && state->wl_touch != NULL) {
+               wl_touch_release(state->wl_touch);
+               state->wl_touch = NULL;
+       }
 }
```

시트에서 터치 기능(capability)이 나타나고 사라지는 경우를 모두 처리하는 패턴을 다시 반복했습니다. 따라서 런타임에 장치가 나타나거나 사라져도 견고합니다. 다만 터치 장치가 핫플러그되는 일은 덜 흔합니다.

리스너 자체는 다음과 같습니다.

```diff
+static const struct wl_touch_listener wl_touch_listener = {
+       .down = wl_touch_down,
+       .up = wl_touch_up,
+       .motion = wl_touch_motion,
+       .frame = wl_touch_frame,
+       .cancel = wl_touch_cancel,
+       .shape = wl_touch_shape,
+       .orientation = wl_touch_orientation,
+};
```

여러 터치 포인트를 처리하려면 작은 헬퍼 함수를 작성해야 합니다.

```diff
+static struct touch_point *
+get_touch_point(struct client_state *client_state, int32_t id)
+{
+       struct touch_event *touch = &client_state->touch_event;
+       const size_t nmemb = sizeof(touch->points) / sizeof(struct touch_point);
+       int invalid = -1;
+       for (size_t i = 0; i < nmemb; ++i) {
+               if (touch->points[i].id == id) {
+                       return &touch->points[i];
+               }
+               if (invalid == -1 && !touch->points[i].valid) {
+                       invalid = i;
+               }
+       }
+       if (invalid == -1) {
+               return NULL;
+       }
+       touch->points[invalid].valid = true;
+       touch->points[invalid].id = id;
+       return &touch->points[invalid];
+}
```

이 함수의 기본 목적은 우리가 이벤트를 받고 있는 터치 ID를 바탕으로, `touch_event` 구조체에 추가한 배열에서 `touch_point` 하나를 고르는 것입니다. 해당 ID에 대한 기존 `touch_point`를 찾으면 그것을 반환합니다. 찾지 못하면 첫 번째 사용 가능한 터치 포인트를 반환합니다. 공간이 다 떨어지면 NULL을 반환합니다.

이제 이를 활용해 첫 번째 함수인 touch down을 구현할 수 있습니다.

```diff
+static void
+wl_touch_down(void *data, struct wl_touch *wl_touch, uint32_t serial,
+               uint32_t time, struct wl_surface *surface, int32_t id,
+               wl_fixed_t x, wl_fixed_t y)
+{
+       struct client_state *client_state = data;
+       struct touch_point *point = get_touch_point(client_state, id);
+       if (point == NULL) {
+               return;
+       }
+       point->event_mask |= TOUCH_EVENT_UP;
+       point->surface_x = wl_fixed_to_double(x),
+               point->surface_y = wl_fixed_to_double(y);
+       client_state->touch_event.time = time;
+       client_state->touch_event.serial = serial;
+}
```

포인터 이벤트와 마찬가지로, 이 상태도 나중 사용을 위해 단순히 누적하고 있습니다. 이 이벤트가 완전한 터치 프레임을 나타내는지는 아직 알 수 없습니다. `up` 터치 이벤트에 대해서도 비슷한 것을 추가합니다.

```diff
+static void
+wl_touch_up(void *data, struct wl_touch *wl_touch, uint32_t serial,
+               uint32_t time, int32_t id)
+{
+       struct client_state *client_state = data;
+       struct touch_point *point = get_touch_point(client_state, id);
+       if (point == NULL) {
+               return;
+       }
+       point->event_mask |= TOUCH_EVENT_UP;
+}
```

그리고 `motion`에 대해서도 추가합니다.

```diff
+static void
+wl_touch_motion(void *data, struct wl_touch *wl_touch, uint32_t time,
+               int32_t id, wl_fixed_t x, wl_fixed_t y)
+{
+       struct client_state *client_state = data;
+       struct touch_point *point = get_touch_point(client_state, id);
+       if (point == NULL) {
+               return;
+       }
+       point->event_mask |= TOUCH_EVENT_MOTION;
+       point->surface_x = x, point->surface_y = y;
+       client_state->touch_event.time = time;
+}
```

touch cancel 이벤트는 조금 다릅니다. 모든 활성 터치 포인트를 한 번에 “취소”하기 때문입니다. 이를 `touch_event`의 최상위 이벤트 마스크에 저장하겠습니다.

```diff
+static void
+wl_touch_cancel(void *data, struct wl_touch *wl_touch)
+{
+       struct client_state *client_state = data;
+       client_state->touch_event.event_mask |= TOUCH_EVENT_CANCEL;
+}
```

shape와 orientation 이벤트는 특정 터치 포인트의 치수를 알려 준다는 점에서 up, down, move와 비슷합니다.

```diff
+static void
+wl_touch_shape(void *data, struct wl_touch *wl_touch,
+               int32_t id, wl_fixed_t major, wl_fixed_t minor)
+{
+       struct client_state *client_state = data;
+       struct touch_point *point = get_touch_point(client_state, id);
+       if (point == NULL) {
+               return;
+       }
+       point->event_mask |= TOUCH_EVENT_SHAPE;
+       point->major = major, point->minor = minor;
+}
+
+static void
+wl_touch_orientation(void *data, struct wl_touch *wl_touch,
+               int32_t id, wl_fixed_t orientation)
+{
+       struct client_state *client_state = data;
+       struct touch_point *point = get_touch_point(client_state, id);
+       if (point == NULL) {
+               return;
+       }
+       point->event_mask |= TOUCH_EVENT_ORIENTATION;
+       point->orientation = orientation;
+}
```

마지막으로 `frame` 이벤트를 받으면, 포인터 코드와 매우 비슷하게 이 모든 누적 상태를 하나의 입력 이벤트로 해석할 수 있습니다.

```diff
+static void
+wl_touch_frame(void *data, struct wl_touch *wl_touch)
+{
+       struct client_state *client_state = data;
+       struct touch_event *touch = &client_state->touch_event;
+       const size_t nmemb = sizeof(touch->points) / sizeof(struct touch_point);
+       fprintf(stderr, "touch event @ %d:\n", touch->time);
+
+       for (size_t i = 0; i < nmemb; ++i) {
+               struct touch_point *point = &touch->points[i];
+               if (!point->valid) {
+                       continue;
+               }
+               fprintf(stderr, "point %d: ", touch->points[i].id);
+
+               if (point->event_mask & TOUCH_EVENT_DOWN) {
+                       fprintf(stderr, "down %f,%f ",
+                                       wl_fixed_to_double(point->surface_x),
+                                       wl_fixed_to_double(point->surface_y));
+               }
+
+               if (point->event_mask & TOUCH_EVENT_UP) {
+                       fprintf(stderr, "up ");
+               }
+
+               if (point->event_mask & TOUCH_EVENT_MOTION) {
+                       fprintf(stderr, "motion %f,%f ",
+                                       wl_fixed_to_double(point->surface_x),
+                                       wl_fixed_to_double(point->surface_y));
+               }
+
+               if (point->event_mask & TOUCH_EVENT_SHAPE) {
+                       fprintf(stderr, "shape %fx%f ",
+                                       wl_fixed_to_double(point->major),
+                                       wl_fixed_to_double(point->minor));
+               }
+
+               if (point->event_mask & TOUCH_EVENT_ORIENTATION) {
+                       fprintf(stderr, "orientation %f ",
+                                       wl_fixed_to_double(point->orientation));
+               }
+
+               point->valid = false;
+               fprintf(stderr, "\n");
+       }
+}
```

다시 컴파일하고 실행하면, 터치 장치와 상호작용할 때 터치 이벤트가 stderr에 출력되는 것을 볼 수 있습니다(테스트할 그런 장치가 있다고 가정합니다). 이제 우리 클라이언트는 입력을 지원합니다!

## 다음은 무엇인가요?

입력 장치의 종류는 다양하므로, 이를 지원하도록 코드를 확장하는 데는 꽤 많은 작업이 필요했습니다. 이 장 하나만으로도 코드가 2.5배 커졌습니다. 하지만 이제 많은 클라이언트를 구현할 수 있을 만큼 충분한 Wayland 개념과 코드에 익숙해졌으니 보상도 꽤 크게 느껴질 것입니다.

아직 조금 더 배울 것이 남아 있습니다. 마지막 몇 장에서는 팝업 창, 컨텍스트 메뉴, 대화형 창 이동 및 크기 조절, 클립보드와 드래그 앤 드롭 지원, 그리고 나중에는 더 특수한 사용 사례를 지원하는 흥미로운 프로토콜 확장 몇 가지를 다룹니다. 직접 클라이언트를 만들기 시작하기 전에 적어도 10.1장은 꼭 읽기를 권합니다. 이 장은 컴포지터의 요청에 따라 창 크기를 조절하는 것 같은 내용을 다룹니다.

[^1]: 실제로 이런 일은 실제 환경에서 일어납니다!
