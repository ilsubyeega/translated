# 포인터 입력

`wl_seat.get_pointer` 요청을 사용하면 클라이언트는 `wl_pointer` 객체를 얻을 수 있습니다. 사용자가 포인터를 움직이거나, 마우스 버튼을 누르거나, 스크롤 휠을 사용하는 등의 동작을 하고 포인터가 여러분의 서피스 중 하나 위에 있을 때마다, 서버는 이 객체로 이벤트를 보냅니다. 이 조건이 충족되었는지는 `wl_pointer.enter` 이벤트로 판단할 수 있습니다.

```xml
<event name="enter">
  <arg name="serial" type="uint" />
  <arg name="surface" type="object" interface="wl_surface" />
  <arg name="surface_x" type="fixed" />
  <arg name="surface_y" type="fixed" />
</event>
```

서버는 포인터가 우리의 서피스 중 하나 위로 이동할 때 이 이벤트를 보내며, “진입한” 서피스와 포인터가 위치한 서피스 로컬 좌표(왼쪽 위 모서리를 기준)를 모두 지정합니다. 여기서 좌표는 “fixed” 타입으로 지정됩니다. 2.1장에서 기억하겠지만 이는 24.8비트 고정소수점 수를 나타냅니다(`wl_fixed_to_double`을 사용하면 이를 C의 `double` 타입으로 변환할 수 있습니다).

포인터가 서피스에서 벗어나면 대응하는 이벤트는 더 짧습니다.

```xml
<event name="leave">
  <arg name="serial" type="uint" />
  <arg name="surface" type="object" interface="wl_surface" />
</event>
```

포인터가 서피스에 진입하면 이후 그에 대한 추가 이벤트를 받기 시작합니다. 이는 곧 논의하겠습니다. 하지만 먼저 해야 할 일은 커서 이미지를 제공하는 것입니다. 과정은 다음과 같습니다.

1. `wl_compositor`로 새 `wl_surface`를 만듭니다.
2. `wl_pointer.set_cursor`를 사용해 그 서피스를 포인터에 붙입니다.
3. 커서 이미지 `wl_buffer`를 서피스에 붙이고 커밋합니다.

여기서 새로 소개되는 API는 `wl_pointer.set_cursor`뿐입니다.

```xml
<request name="set_cursor">
  <arg name="serial" type="uint" />
  <arg name="surface" type="object" interface="wl_surface" allow-null="true" />
  <arg name="hotspot_x" type="int" />
  <arg name="hotspot_y" type="int" />
</request>
```

여기서 `serial`은 `enter` 이벤트에서 온 것이어야 합니다. `hotspot_x`와 `hotspot_y` 인자는 커서 서피스 로컬 좌표에서 “핫스팟”, 즉 커서 이미지 안에서 포인터의 유효 위치(예: 화살표 끝)를 지정합니다. 서피스는 null일 수도 있습니다. 이를 사용하면 커서를 완전히 숨길 수 있습니다.

커서 이미지의 좋은 출처를 찾고 있다면, libwayland에는 디스크에서 X 커서 테마를 불러와 `wl_buffers`를 만들 수 있는 별도 라이브러리인 `wayland-cursor`가 포함되어 있습니다. 자세한 내용은 `wayland-cursor.h`를 보거나 9.5장의 예제 클라이언트 갱신을 참고하세요.

<small>
  <em>
    참고: wayland-cursor에는 애니메이션 커서를 다루는 코드가 포함되어 있는데,
    애니메이션 커서는 1998년에도 멋지지 않았습니다. 저라면 신경 쓰지 않겠습니다.
    제 Wayland 클라이언트들이 애니메이션 커서를 지원하지 않는다고 불평한 사람은 아무도 없었습니다.
  </em>
</small>

커서가 서피스에 진입했고 적절한 커서를 붙였다면, 이제 입력 이벤트 처리를 시작할 준비가 되었습니다. 여기에는 `motion`, `button`, `axis` 이벤트가 있습니다.

## 포인터 프레임

서버에서의 한 프레임 입력 처리는 많은 변경 정보를 담을 수 있습니다. 예를 들어 마우스를 한 번 폴링했을 때 하나의 패킷 안에 갱신된 위치와 버튼 해제가 함께 반환될 수 있습니다. 서버는 이러한 변경을 별도의 *Wayland* 이벤트로 보내고, `frame` 이벤트를 사용해 이들을 묶습니다.

```
<event name="frame"></event>
```

클라이언트는 수신한 모든 `wl_pointer` 이벤트를 누적한 뒤, `frame` 이벤트를 받으면 대기 중인 입력들을 하나의 포인터 이벤트로 처리해야 합니다.

## 모션 이벤트

모션 이벤트는 `enter` 이벤트가 사용하는 것과 같은 좌표 공간에서 지정되며, 직관적입니다.

```xml
<event name="motion">
  <arg name="time" type="uint" />
  <arg name="surface_x" type="fixed" />
  <arg name="surface_y" type="fixed" />
</event>
```

타임스탬프를 포함하는 모든 입력 이벤트와 마찬가지로, `time` 값은 이 입력 이벤트와 연결된 단조 증가 밀리초 정밀도 타임스탬프입니다.

## 버튼 이벤트

버튼 이벤트는 대부분 자명합니다.

```xml
<enum name="button_state">
  <entry name="released" value="0" />
  <entry name="pressed" value="1" />
</enum>

<event name="button">
  <arg name="serial" type="uint" />
  <arg name="time" type="uint" />
  <arg name="button" type="uint" />
  <arg name="state" type="uint" enum="button_state" />
</event>
```

하지만 `button` 인자는 약간의 추가 설명이 필요합니다. 이 숫자는 플랫폼별 입력 이벤트입니다. 다만 FreeBSD도 Linux 값을 재사용한다는 점에 유의하십시오. Linux에서는 이 값을 `linux/input-event-codes.h`에서 찾을 수 있으며, 가장 유용한 값들은 아마 `BTN_LEFT`, `BTN_RIGHT`, `BTN_MIDDLE` 상수로 표현되어 있을 것입니다. 더 많은 값이 있으므로, 필요할 때 해당 헤더를 살펴보십시오.

## 축 이벤트

축 이벤트는 스크롤 휠을 돌리거나 좌우로 기울이는 등의 스크롤 동작에 사용됩니다. 가장 기본적인 형태는 다음과 같습니다.

```xml
<enum name="axis">
  <entry name="vertical_scroll" value="0" />
  <entry name="horizontal_scroll" value="1" />
</enum>

<event name="axis">
  <arg name="time" type="uint" />
  <arg name="axis" type="uint" enum="axis" />
  <arg name="value" type="fixed" />
</event>
```

하지만 축 이벤트는 복잡하며, `wl_pointer` 인터페이스 중 여러 해 동안 가장 많은 관심을 받은 부분입니다. 축 이벤트의 구체성을 높이는 추가 이벤트가 여러 개 있습니다.

```xml
<enum name="axis_source">
  <entry name="wheel" value="0" />
  <entry name="finger" value="1" />
  <entry name="continuous" value="2" />
  <entry name="wheel_tilt" value="3" />
</enum>

<event name="axis_source" since="5">
  <arg name="axis_source" type="uint" enum="axis_source" />
</event>
```

axis_source 이벤트는 어떤 종류의 축이 작동했는지를 알려 줍니다. 스크롤 휠인지, 터치패드 위의 손가락인지, 로커 스위치(rocker)를 움직인 것인지, 또는 더 새로운 무언가인지 말입니다. 이 이벤트는 단순하지만, 나머지는 덜 단순합니다.

```xml
<event name="axis_stop" since="5">
  <arg name="time" type="uint" />
  <arg name="axis" type="uint" enum="axis" />
</event>

<event name="axis_discrete" since="5">
  <arg name="axis" type="uint" enum="axis" />
  <arg name="discrete" type="int" />
</event>
```

이 두 이벤트의 정확한 의미론은 복잡합니다. 활용하려면 `wayland.xml`의 요약을 주의 깊게 읽기를 권합니다. 간단히 말해 `axis_discrete` 이벤트는 임의 스케일의 축 이벤트를, 예를 들어 휠의 각 “클릭”이 축 값의 단일 이산 변화를 나타내는 스크롤 휠 같은 이산 단계와 구분하는 데 사용됩니다. `axis_stop` 이벤트는 이산적인 사용자 동작이 완료되었음을 알리며, 여러 프레임에 걸쳐 발생하는 스크롤 이벤트를 처리할 때 사용됩니다. 이후의 이벤트는 별개의 동작으로 해석해야 합니다.
