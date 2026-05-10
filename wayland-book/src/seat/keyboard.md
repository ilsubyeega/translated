# 키보드 입력

XKB를 사용하는 방법을 이해했으니, 이제 Wayland 코드를 확장해 XKB에 넣을 키 이벤트를 제공해 보겠습니다. `wl_pointer` 리소스를 얻었던 방식과 비슷하게, `wl_seat.get_keyboard` 요청을 사용해 `WL_SEAT_CAPABILITY_KEYBOARD` 기능(capability)을 포함하는 시트에 대한 `wl_keyboard`를 만들 수 있습니다. 사용을 마치면 `release` 요청을 보내야 합니다.

```
<request name="release" type="destructor" since="3">
</request>
```

그러면 서버가 이 키보드와 연결된 리소스를 정리할 수 있습니다.

하지만 실제로는 어떻게 사용할까요? 기초부터 시작하겠습니다.

## 키맵

`wl_keyboard`에 바인딩하면, 서버가 보낼 가능성이 높은 첫 이벤트는 `keymap`입니다.

```
<enum name="keymap_format">
  <entry name="no_keymap" value="0" />
  <entry name="xkb_v1" value="1" />
</enum>

<event name="keymap">
  <arg name="format" type="uint" enum="keymap_format" />
  <arg name="fd" type="fd" />
  <arg name="size" type="uint" />
</event>
```

`keymap_format` enum은 우리가 키맵을 위한 새 형식을 생각해 낼 경우를 대비해 이벤트에 제공됩니다. 하지만 이 글을 쓰는 시점에는 XKB 키맵이 서버가 보낼 가능성이 있는 유일한 형식입니다.

이와 같은 대량 데이터는 파일 디스크립터를 통해 전송됩니다. 파일 디스크립터에서 단순히 읽을 수도 있지만, 일반적으로는 대신 mmap하는 것이 권장됩니다. C에서는 다음 코드와 비슷하게 보일 수 있습니다.

```
#include <sys/mman.h>
// ...

static void wl_keyboard_keymap(void *data, struct wl_keyboard *wl_keyboard,
        uint32_t format, int32_t fd, uint32_t size) {
    assert(format == WL_KEYBOARD_KEYMAP_FORMAT_XKB_V1);
    struct my_state *state = (struct my_state *)data;

    char *map_shm = mmap(NULL, size, PROT_READ, MAP_PRIVATE, fd, 0);
    assert(map_shm != MAP_FAILED);

    struct xkb_keymap *keymap = xkb_keymap_new_from_string(
        state->xkb_context, map_shm, XKB_KEYMAP_FORMAT_TEXT_V1,
        XKB_KEYMAP_COMPILE_NO_FLAGS);
    munmap(map_shm, size);
    close(fd);

    // ...do something with keymap...
}
```

키맵을 얻으면 이후 이 `wl_keyboard`에 대한 키 입력 이벤트를 해석할 수 있습니다. 서버는 언제든 새 키맵을 보낼 수 있으며, 이후 모든 키 이벤트는 그 관점에서 해석해야 한다는 점에 유의하세요.

## 키보드 포커스

```
<event name="enter">
  <arg name="serial" type="uint" />
  <arg name="surface" type="object" interface="wl_surface" />
  <arg name="keys" type="array" />
</event>

<event name="leave">
  <arg name="serial" type="uint" />
  <arg name="surface" type="object" interface="wl_surface" />
</event>
```

포인터가 여러분의 서피스 위로 이동할 때 `wl_pointer`의 “enter”와 “leave” 이벤트가 발생하듯, 서버는 서피스가 키보드 포커스를 받으면 `wl_keyboard.enter`를 보내고, 잃으면 `wl_keyboard.leave`를 보냅니다. 많은 애플리케이션은 이러한 조건에서 외형을 바꿉니다. 예를 들어 깜박이는 캐럿을 그리기 시작할 수 있습니다.

“enter” 이벤트에는 현재 눌려 있는 키 배열도 포함됩니다. 이는 32비트 부호 없는 정수 배열이며, 각 정수는 눌려 있는 키의 스캔코드를 나타냅니다.

## 입력 이벤트

키보드가 서피스에 진입하면 입력 이벤트를 받기 시작할 수 있습니다.

```
<enum name="key_state">
  <entry name="released" value="0" />
  <entry name="pressed" value="1" />
</enum>

<event name="key">
  <arg name="serial" type="uint" />
  <arg name="time" type="uint" />
  <arg name="key" type="uint" />
  <arg name="state" type="uint" enum="key_state" />
</event>

<event name="modifiers">
  <arg name="serial" type="uint" />
  <arg name="mods_depressed" type="uint" />
  <arg name="mods_latched" type="uint" />
  <arg name="mods_locked" type="uint" />
  <arg name="group" type="uint" />
</event>
```

`key` 이벤트는 사용자가 키를 누르거나 놓을 때 전송됩니다. 많은 입력 이벤트와 마찬가지로 시리얼이 포함되어 있으며, 이를 사용해 이후 요청을 이 입력 이벤트와 연결할 수 있습니다. `key`는 눌리거나 놓인 키의 스캔코드이고, `state`는 그 키의 눌림 또는 놓임 상태입니다.

**중요**: 이 이벤트의 스캔코드는 Linux evdev 스캔코드입니다. 이를 XKB 스캔코드로 변환하려면 evdev 스캔코드에 8을 더해야 합니다.

`modifiers` 이벤트에는 비슷한 시리얼과 함께 눌린(depressed), 래치된(latched), 잠긴(locked) 수식자 마스크, 그리고 현재 사용 중인 입력 그룹의 인덱스가 포함됩니다. 예를 들어 Shift를 누르고 있는 동안 수식자는 depressed 상태입니다. 고정 키(sticky keys)가 활성화된 상태에서 Shift를 누르는 것처럼 수식자는 latched 상태가 될 수 있습니다. 다음 비수식자 키가 눌린 뒤에는 효과가 멈춥니다. Caps Lock이 켜지거나 꺼지는 것처럼 수식자는 locked 상태가 될 수도 있습니다. 입력 그룹은 ISO와 ANSI 레이아웃 사이를 전환하는 것처럼 여러 키보드 레이아웃 사이를 전환하거나, 언어별 기능을 제공하는 데 사용됩니다.

수식자의 해석은 키맵에 따라 다릅니다. 이들을 모두 XKB로 넘겨 처리하게 해야 합니다. 대부분의 `modifiers` 이벤트 구현은 직관적입니다.

```
static void wl_keyboard_modifiers(void *data, struct wl_keyboard *wl_keyboard,
        uint32_t serial, uint32_t depressed, uint32_t latched,
        uint32_t locked, uint32_t group) {
    struct my_state *state = (struct my_state *)data;
    xkb_state_update_mask(state->xkb_state,
        depressed, latched, locked, 0, 0, group);
}
```

## 키 반복

마지막으로 고려할 이벤트는 `repeat_info` 이벤트입니다.

```
<event name="repeat_info" since="4">
  <arg name="rate" type="int" />
  <arg name="delay" type="int" />
</event>
```

Wayland에서는 “키 반복”을 구현할 책임이 클라이언트에 있습니다. 즉 키를 누르고 있는 동안 문자가 계속 입력되는 기능입니다. 이 이벤트는 키 반복 설정에 대한 사용자의 선호를 클라이언트에 알리기 위해 전송됩니다. “delay”는 키 반복이 시작되기 전까지 키를 누르고 있어야 하는 밀리초 수이고, “rate”는 키가 놓일 때까지 초당 반복할 문자 수입니다.
