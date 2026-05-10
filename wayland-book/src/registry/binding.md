# 글로벌에 바인딩하기

레지스트리 객체를 만들면 서버는 서버에서 사용 가능한 각 글로벌에 대해 `global` 이벤트를 내보냅니다. 그러면 필요한 글로벌에 바인딩할 수 있습니다.

*바인딩*은 알려진 객체를 가져와 ID를 할당하는 과정입니다. 클라이언트가 이렇게 레지스트리에 바인딩하면, 서버는 자신이 어떤 인터페이스를 지원하는지 알리기 위해 `global` 이벤트를 여러 번 내보냅니다. 각 글로벌에는 부호 없는 정수인 고유한 `name`이 할당됩니다. `interface` 문자열은 프로토콜에서 찾을 수 있는 인터페이스 이름에 매핑됩니다. 위 XML의 `wl_display`가 그런 이름의 예입니다. 버전 번호도 여기서 정의됩니다. 인터페이스 버전 관리에 대한 자세한 내용은 부록 C를 참조하십시오.

이 인터페이스들 중 어느 것에든 바인딩하려면 `bind` 요청을 사용합니다. 이는 우리가 `wl_registry`에 바인딩했던 마법 같은 과정과 비슷하게 동작합니다. 예를 들어 다음 와이어 프로토콜 교환을 살펴보십시오.

```
C->S    00000001 000C0001 00000002            .... .... ....

S->C    00000002 001C0000 00000001 00000007   .... .... .... ....
        776C5f73 686d0000 00000001            wl_s hm.. ....
        [...]

C->S    00000002 00100000 00000001 00000003   .... .... .... ....
```

첫 번째 메시지는 이미 해부한 메시지와 동일합니다. 두 번째 메시지는 서버에서 온 이벤트입니다. 객체 2(첫 번째 메시지에서 클라이언트가 `wl_registry`에 할당한 객체)에서 opcode 0(“global”)이며, 인자는 각각 1, “wl_shm”, 1입니다. 즉 이 글로벌의 이름, 인터페이스, 버전입니다. 클라이언트는 객체 ID 2(`wl_registry::bind`)에서 opcode 0을 호출하고, 글로벌 이름 `1`에 객체 ID `3`을 할당하여 `wl_shm` 글로벌에 *바인딩*합니다. 이후 이 객체에 대한 이벤트와 요청은 `wayland.xml`에서 찾을 수 있는 `wl_shm` 프로토콜에 의해 정의됩니다.

이 객체를 만든 뒤에는 그 인터페이스를 활용해 여러 작업을 수행할 수 있습니다. `wl_shm`의 경우 클라이언트와 서버 사이의 공유 메모리를 관리하는 일입니다. 이 책의 남은 대부분은 이러한 각 글로벌의 사용법을 설명하는 데 할애됩니다.

이 정보를 갖추었으니, 첫 번째로 유용한 Wayland 클라이언트를 작성할 수 있습니다. 서버에서 사용 가능한 모든 글로벌을 단순히 출력하는 클라이언트입니다.

```c
#include <stdint.h>
#include <stdio.h>
#include <wayland-client.h>

static void
registry_handle_global(void *data, struct wl_registry *registry,
		uint32_t name, const char *interface, uint32_t version)
{
	printf("interface: '%s', version: %d, name: %d\n",
			interface, version, name);
}

static void
registry_handle_global_remove(void *data, struct wl_registry *registry,
		uint32_t name)
{
	// This space deliberately left blank
}

static const struct wl_registry_listener
registry_listener = {
	.global = registry_handle_global,
	.global_remove = registry_handle_global_remove,
};

int
main(int argc, char *argv[])
{
	struct wl_display *display = wl_display_connect(NULL);
	struct wl_registry *registry = wl_display_get_registry(display);
	wl_registry_add_listener(registry, &registry_listener, NULL);
	wl_display_roundtrip(display);
	return 0;
}
```

이 프로그램을 해석하기 위해 이전 장들을 참고해도 좋습니다. 디스플레이에 연결하고(4.1장), 레지스트리를 얻고(이 장), 리스너를 추가한 뒤(3.4장), 라운드트립을 수행하면서 `global` 이벤트를 처리해 이 컴포지터에서 사용 가능한 글로벌을 출력합니다. 직접 실행해 보십시오.

```c
$ cc -o globals -lwayland-client globals.c
```

**참고**: 이 장은 16진수 와이어 프로토콜 덤프를 보여 주는 마지막 장이며, 아마 일반적으로도 여러분이 이를 보게 될 마지막 순간일 것입니다. Wayland 클라이언트나 서버를 추적하는 더 나은 방법은 프로그램을 실행하기 전에 환경의 `WAYLAND_DEBUG` 변수를 `1`로 설정하는 것입니다. 지금 `globals` 프로그램으로 실행해 보십시오.
