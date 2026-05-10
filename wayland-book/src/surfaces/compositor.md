# `wl_compositor` 사용하기

컴퓨터 과학에서 가장 어려운 문제 중 하나가 이름 짓기라고들 하는데, 여기에도 그 증거가 있습니다. `wl_compositor` 글로벌은 Wayland 컴포지터의, 말 그대로, 컴포지터입니다. 이 인터페이스를 통해 서버에 창을 보내 표시하게 하고, 옆에 표시되는 다른 창들과 함께 *합성*되도록 할 수 있습니다. 컴포지터에는 두 가지 일이 있습니다. 서피스와 영역을 만드는 것입니다.

명세를 인용하자면, Wayland *서피스*는 0개 이상의 출력 장치에 표시될 수 있고, 버퍼를 제시하고, 사용자 입력을 받고, 로컬 좌표계를 정의할 수 있는 직사각형 영역을 가집니다. 이 모든 것은 나중에 자세히 분해해 보겠지만, 우선 기초부터 시작하겠습니다. 서피스를 얻고 버퍼를 붙이는 일입니다. 서피스를 얻으려면 먼저 `wl_compositor` 글로벌에 바인딩합니다. 5.1장의 예제를 확장하면 다음과 같습니다.

```
struct our_state {
    // ...
    struct wl_compositor *compositor;
    // ...
};

static void
registry_handle_global(void *data, struct wl_registry *wl_registry,
		uint32_t name, const char *interface, uint32_t version)
{
    struct our_state *state = data;
    if (strcmp(interface, wl_compositor_interface.name) == 0) {
        state->compositor = wl_registry_bind(
            wl_registry, name, &wl_compositor_interface, 4);
    }
}

int
main(int argc, char *argv[])
{
    struct our_state state = { 0 };
    // ...
    wl_registry_add_listener(registry, &registry_listener, &state);
    // ...
}
```

`wl_registry_bind`를 호출할 때 버전 4를 지정했다는 점에 주목하세요. 이 글을 쓰는 시점의 최신 버전입니다. 이 참조를 확보했으니 `wl_surface`를 만들 수 있습니다.

```
struct wl_surface *surface = wl_compositor_create_surface(state.compositor);
```

이를 표시하려면 먼저 픽셀의 출처, 즉 `wl_buffer`를 붙여야 합니다.
