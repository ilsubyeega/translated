# 이벤트 루프 통합하기

libwayland는 Wayland 서버가 활용할 수 있는 자체 이벤트 루프 구현을 제공하지만, 유지관리자들은 이를 설계상 선을 넘은 부분으로 인정했습니다. 클라이언트에는 이에 해당하는 것이 없습니다. 그렇더라도 Wayland 서버 이벤트 루프는 범위를 벗어나 있더라도 충분히 유용합니다.

## Wayland 서버 이벤트 루프

libwayland-server가 만든 각 `wl_display`에는 대응하는 `wl_event_loop`가 있으며, `wl_display_get_event_loop`로 그 참조를 얻을 수 있습니다. 새 Wayland 컴포지터를 작성하고 있다면, 이 이벤트 루프 하나만 사용하는 것이 좋을 가능성이 큽니다. `wl_event_loop_add_fd`로 파일 디스크립터를 추가하고, `wl_event_loop_add_timer`로 타이머를 추가할 수 있습니다. 또한 `wl_event_loop_add_signal`을 통해 시그널도 처리하는데, 이는 꽤 편리할 수 있습니다.

컴포지터가 응답해야 하는 모든 이벤트를 감시하도록 이벤트 루프를 원하는 대로 구성했다면, `wl_display_run`을 호출하여 이벤트를 처리하고 Wayland 클라이언트를 한꺼번에 디스패치할 수 있습니다. 이 호출은 이벤트 루프를 처리하며 디스플레이가 종료될 때까지(`wl_display_terminate`를 통해) 대기합니다. Wayland를 염두에 두고 처음부터 만들어진 대부분의 Wayland 컴포지터(X11에서 포팅된 것과는 반대)는 이 접근 방식을 사용합니다.

그러나 직접 제어권을 쥐고 Wayland 디스플레이를 자신의 이벤트 루프에 통합하는 것도 가능합니다. `wl_display`는 클라이언트 처리를 위해 내부적으로 이벤트 루프를 사용하며, 여러분은 Wayland 이벤트 루프를 직접 감시하다가 필요할 때 디스패치할 수도 있고, 완전히 무시하고 클라이언트 갱신을 수동으로 처리할 수도 있습니다. Wayland 이벤트 루프가 스스로를 돌보도록 두되 여러분의 이벤트 루프에 종속된 것으로 취급하고 싶다면, `wl_event_loop_get_fd`를 사용해 [poll][poll]할 수 있는 파일 디스크립터를 얻고, 해당 파일 디스크립터에 활동이 발생했을 때 `wl_event_loop_dispatch`를 호출해 이벤트를 처리하면 됩니다. 클라이언트에 써야 할 데이터가 있을 때는 `wl_display_flush_clients`도 호출해야 합니다.

[poll]: https://pubs.opengroup.org/onlinepubs/009695399/functions/poll.html

## Wayland 클라이언트 이벤트 루프

반면 libwayland-client에는 자체 이벤트 루프가 없습니다. 그러나 일반적으로 파일 디스크립터가 하나뿐이므로 없이 관리하기가 더 쉽습니다. 프로그램이 기대하는 이벤트가 Wayland 이벤트뿐이라면 다음과 같은 단순한 루프로 충분합니다.

```c
while (wl_display_dispatch(display) != -1) {
    /* This space deliberately left blank */
}
```

그러나 더 정교한 애플리케이션이 있다면 원하는 방식으로 자체 이벤트 루프를 만들고, `wl_display_get_fd`로 Wayland 디스플레이의 파일 디스크립터를 얻을 수 있습니다. `POLLIN` 이벤트가 발생하면 `wl_display_dispatch`를 호출해 들어오는 이벤트를 처리합니다. 나가는 요청을 플러시하려면 `wl_display_flush`를 호출합니다.

## 거의 다 왔습니다!

이 시점에서 Wayland 디스플레이를 설정하고 이벤트와 요청을 처리하는 데 필요한 모든 맥락을 갖추었습니다. 남은 유일한 단계는 연결의 반대편과 대화할 객체를 할당하는 것입니다. 이를 위해 레지스트리를 사용합니다. 다음 장의 끝에서는 처음으로 유용한 Wayland 클라이언트를 갖게 될 것입니다!
