# 디스플레이 만들기

텍스트 편집기를 여세요. 첫 코드를 작성할 시간입니다.

## Wayland 클라이언트의 경우

Wayland 서버에 연결하고 연결 상태를 관리할 `wl_display`를 만드는 일은 꽤 쉽습니다.

```c
#include <stdio.h>
#include <wayland-client.h>

int
main(int argc, char *argv[])
{
    struct wl_display *display = wl_display_connect(NULL);
    if (!display) {
        fprintf(stderr, "Failed to connect to Wayland display.\n");
        return 1;
    }
    fprintf(stderr, "Connection established!\n");

    wl_display_disconnect(display);
    return 0;
}
```

이 프로그램을 컴파일하고 실행해 보겠습니다. 이 글을 읽는 동안 Wayland 컴포지터를 사용 중이라고 가정하면 결과는 다음과 비슷할 것입니다.

```sh
$ cc -o client client.c -lwayland-client
$ ./client
Connection established!
```

`wl_display_connect`는 클라이언트가 Wayland 연결을 성립하는 가장 일반적인 방법입니다. 시그니처는 다음과 같습니다.

```c
struct wl_display *wl_display_connect(const char *name);
```

“name” 인자는 Wayland 디스플레이의 이름이며, 일반적으로 `"wayland-0"`입니다. 테스트 클라이언트에서 `NULL` 대신 이를 넣고 직접 시도해 볼 수 있습니다. 아마 동작할 것입니다. 이는 `$XDG_RUNTIME_DIR` 안의 Unix 소켓 이름에 대응합니다. 그러나 `NULL`이 선호됩니다. 이 경우 libwayland는 다음을 수행합니다.

1. `$WAYLAND_DISPLAY`가 설정되어 있으면 `$XDG_RUNTIME_DIR/$WAYLAND_DISPLAY`에 연결을 시도합니다.
2. 그렇지 않으면 `$XDG_RUNTIME_DIR/wayland-0`에 연결을 시도합니다.
3. 그렇지 않으면 실패합니다 :(

이를 통해 사용자는 `$WAYLAND_DISPLAY`를 원하는 디스플레이로 설정하여 클라이언트를 실행할 Wayland 디스플레이를 지정할 수 있습니다. 더 복잡한 요구사항이 있다면 연결을 직접 성립한 뒤 파일 디스크립터로부터 Wayland 디스플레이를 만들 수도 있습니다.

```c
struct wl_display *wl_display_connect_to_fd(int fd);
```

디스플레이를 어떻게 만들었든 `wl_display_get_fd`를 통해 `wl_display`가 사용 중인 파일 디스크립터를 얻을 수도 있습니다.

```c
int wl_display_get_fd(struct wl_display *display);
```

## Wayland 서버의 경우

서버에서도 과정은 꽤 단순합니다. 디스플레이 생성과 소켓 바인딩은 분리되어 있는데, 이는 클라이언트가 연결할 수 있기 전에 디스플레이를 구성할 시간을 주기 위해서입니다. 다음은 또 다른 최소 예제 프로그램입니다.

```c
#include <stdio.h>
#include <wayland-server.h>

int
main(int argc, char *argv[])
{
    struct wl_display *display = wl_display_create();
    if (!display) {
        fprintf(stderr, "Unable to create Wayland display.\n");
        return 1;
    }

    const char *socket = wl_display_add_socket_auto(display);
    if (!socket) {
        fprintf(stderr, "Unable to add socket to Wayland display.\n");
        return 1;
    }

    fprintf(stderr, "Running Wayland display on %s\n", socket);
    wl_display_run(display);

    wl_display_destroy(display);
    return 0;
}
```

이것도 컴파일하고 실행해 보겠습니다.

```sh
$ cc -o server server.c -lwayland-server
$ ./server &
Running Wayland display on wayland-1
$ WAYLAND_DISPLAY=wayland-1 ./client
Connection established!
```

`wl_display_add_socket_auto`를 사용하면 libwayland가 디스플레이 이름을 자동으로 결정합니다. 기본값은 `wayland-0`이거나, `$XDG_RUNTIME_DIR` 안에 다른 Wayland 컴포지터의 소켓이 있는지에 따라 `wayland-$n`이 됩니다. 하지만 클라이언트에서와 마찬가지로 디스플레이를 구성하는 다른 선택지도 있습니다.

```c
int wl_display_add_socket(struct wl_display *display, const char *name);

int wl_display_add_socket_fd(struct wl_display *display, int sock_fd);
```

소켓을 추가한 뒤 `wl_display_run`을 호출하면 libwayland의 내부 이벤트 루프가 실행되고, `wl_display_terminate`가 호출될 때까지 대기합니다. 이 이벤트 루프는 무엇일까요? 다음 페이지에서 확인하겠습니다.
