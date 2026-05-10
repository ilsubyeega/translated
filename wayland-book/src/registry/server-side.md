# 글로벌 등록하기

libwayland-server로 글로벌을 등록하는 방식은 다소 다릅니다. wayland-scanner로 “server-code”를 생성하면, 인터페이스(리스너와 유사한 것)와 이벤트를 보내기 위한 글루 코드가 만들어집니다. 첫 번째 작업은 글로벌이 바인딩될 때 *리소스*[^1]를 연결해 줄 함수와 함께 글로벌을 등록하는 것입니다. 코드 관점에서 결과는 대략 다음과 같습니다.

```c
static void
wl_output_handle_bind(struct wl_client *client, void *data,
    uint32_t version, uint32_t id)
{
    struct my_state *state = data;
    // TODO
}

int
main(int argc, char *argv[])
{
    struct wl_display *display = wl_display_create();
    struct my_state state = { ... };
    // ...
    wl_global_create(wl_display, &wl_output_interface,
        1, &state, wl_output_handle_bind);
    // ...
}
```

이 코드를 가져와 예를 들어 4.1장의 서버 예제에 패치하면, 지난번에 작성한 “globals” 프로그램에서 `wl_output` 글로벌이 보이게 됩니다[^2]. 그러나 이 글로벌에 바인딩하려는 시도는 모두 우리의 TODO에 부딪힙니다. 이를 채우려면 `wl_output` 인터페이스의 *구현*도 제공해야 합니다.

```c
static void
wl_output_handle_resource_destroy(struct wl_resource *resource)
{
    struct my_output *client_output = wl_resource_get_user_data(resource);

    // TODO: Clean up resource

    remove_to_list(client_output->state->client_outputs, client_output);
}

static void
wl_output_handle_release(struct wl_client *client, struct wl_resource *resource)
{
    wl_resource_destroy(resource);
}

static const struct wl_output_interface
wl_output_implementation = {
    .release = wl_output_handle_release,
};

static void
wl_output_handle_bind(struct wl_client *client, void *data,
    uint32_t version, uint32_t id)
{
    struct my_state *state = data;

    struct my_output *client_output = calloc(1, sizeof(struct client_output));

    struct wl_resource *resource = wl_resource_create(
        client, &wl_output_interface, wl_output_interface.version, id);

    wl_resource_set_implementation(resource, &wl_output_implementation,
        client_output, wl_output_handle_resource_destroy);

    client_output->resource = resource;
    client_output->state = state;

    // TODO: Send geometry event, et al

    add_to_list(state->client_outputs, client_output);
}
```

한꺼번에 이해하기에는 많은 내용이므로, 한 조각씩 설명하겠습니다. 아래쪽에서는 `bind` 핸들러를 확장하여 클라이언트가 할당한 ID를 사용해 이 객체의 서버 측 상태를 추적할 `wl_resource`를 만들었습니다. 이때 `wl_resource_create`에는 이 파일의 상수 정적 구조체인 `wl_output_implementation`이라는 인터페이스 구현 포인터를 제공합니다. 타입(`struct wl_output_interface`)은 `wayland-scanner`가 생성하며, 이 인터페이스가 지원하는 각 요청에 대한 함수 포인터를 하나씩 포함합니다. 또한 libwayland가 대신 처리하지 않는 추가 상태를 저장할 작은 컨테이너를 할당할 기회로 삼습니다. 그 구체적인 성격은 프로토콜마다 다릅니다.

**참고:** 여기에는 같은 이름을 공유하는 서로 다른 두 가지가 있습니다. `struct wl_output_interface`는 인터페이스의 인스턴스이고, `wl_output_interface`는 `wayland-scanner`가 생성한 전역 상수 변수로 구현과 관련된 메타데이터(위 예제에서 사용한 버전 등)를 포함합니다.

클라이언트가 `release` 요청을 보내 이 리소스가 더 이상 필요 없음을 나타내면 `wl_output_handle_release` 함수가 호출됩니다. 그래서 우리는 이를 파괴합니다. 이는 다시 `wl_output_handle_resource_destroy` 함수를 트리거하며, 이 함수는 나중에 앞서 할당한 상태를 해제하도록 확장할 것입니다. 이 함수는 `wl_resource_create`에 소멸자로도 전달되며, 클라이언트가 `release` 요청을 명시적으로 보내지 않고 종료된 경우에도 호출됩니다.

코드에 남아 있는 다른 `TODO`는 `name` 이벤트와 몇 가지 다른 이벤트를 보내는 것입니다. `wayland.xml`을 검토해 보면 이 인터페이스에 다음 이벤트가 보입니다.

```xml
<event name="geometry">
  <description summary="properties of the output">
The geometry event describes geometric properties of the output.
The event is sent when binding to the output object and whenever
any of the properties change.

The physical size can be set to zero if it doesn't make sense for this
output (e.g. for projectors or virtual outputs).
  </description>
  <arg name="x" type="int" />
  <arg name="y" type="int" />
  <arg name="physical_width" type="int" />
  <arg name="physical_height" type="int" />
  <arg name="subpixel" type="int" enum="subpixel" />
  <arg name="make" type="string" />
  <arg name="model" type="string" />
  <arg name="transform" type="int" enum="transform" />
</event>
```

출력이 바인딩될 때 이 이벤트를 보내는 것이 우리의 책임인 듯합니다. 추가하기는 간단합니다.

```c
static void
wl_output_handle_bind(struct wl_client *client, void *data,
    uint32_t version, uint32_t id)
{
    struct my_state *state = data;

    struct my_output *client_output = calloc(1, sizeof(struct client_output));

    struct wl_resource *resource = wl_resource_create(
        client, &wl_output_implementation, wl_output_interface.version, id);

    wl_resource_set_implementation(resource, wl_output_implementation,
        client_output, wl_output_handle_resource_destroy);

    client_output->resource = resource;
    client_output->state = state;

    wl_output_send_geometry(resource, 0, 0, 1920, 1080,
        WL_OUTPUT_SUBPIXEL_UNKNOWN, "Foobar, Inc",
        "Fancy Monitor 9001 4K HD 120 FPS Noscope",
        WL_OUTPUT_TRANSFORM_NORMAL);

    add_to_list(state->client_outputs, client_output);
}
```

**참고**: 여기서 `wl_output::geometry`는 설명 목적으로 보여 주었지만, 실제로는 그 사용에 몇 가지 특별한 고려사항이 있습니다. 클라이언트나 서버에서 이 이벤트를 구현하기 전에 프로토콜 XML을 검토하십시오.

[^1]: 리소스는 각 클라이언트가 가진 객체 인스턴스의 서버 측 상태를 나타냅니다.

[^2]: 더 견고한 것에 관심이 있다면 Weston 프로젝트에서 제공하는 `weston-info`라는, 우리의 “globals” 프로그램보다 약간 더 정교한 버전을 사용할 수 있습니다.
