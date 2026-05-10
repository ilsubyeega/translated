# 서피스 영역

우리는 이미 `wl_compositor` 인터페이스를 사용해 `wl_compositor.create_surface`로 `wl_surfaces`를 만들었습니다. 하지만 이 인터페이스에는 두 번째 요청인 `create_region`도 있다는 점에 주목하세요.

```xml
<interface name="wl_compositor" version="4">
  <request name="create_surface">
    <arg name="id" type="new_id" interface="wl_surface" />
  </request>

  <request name="create_region">
    <arg name="id" type="new_id" interface="wl_region" />
  </request>
</interface>
```

`wl_region` 인터페이스는 사각형들의 집합을 정의하며, 이 사각형들은 함께 임의 모양의 기하 영역을 이룹니다. 이 인터페이스의 요청을 사용하면 사각형을 추가하거나 빼서 그 인터페이스가 정의하는 기하 영역에 대해 비트 단위 연산을 수행할 수 있습니다.

```xml
<interface name="wl_region" version="1">
  <request name="destroy" type="destructor" />

  <request name="add">
    <arg name="x" type="int" />
    <arg name="y" type="int" />
    <arg name="width" type="int" />
    <arg name="height" type="int" />
  </request>

  <request name="subtract">
    <arg name="x" type="int" />
    <arg name="y" type="int" />
    <arg name="width" type="int" />
    <arg name="height" type="int" />
  </request>
</interface>
```

예를 들어 구멍이 있는 사각형을 만들려면 다음을 할 수 있습니다.

1. `wl_compositor.create_region`을 보내 `wl_region` 객체를 할당합니다.
2. `wl_region.add(0, 0, 512, 512)`를 보내 512x512 사각형을 만듭니다.
3. `wl_region.subtract(128, 128, 256, 256)`를 보내 영역 가운데에서 256x256 사각형을 제거합니다.

이 영역들은 서로 떨어져 있어도 됩니다. 하나의 연속된 폴리곤일 필요는 없습니다. 이러한 영역 중 하나를 만든 뒤에는 `wl_surface` 인터페이스, 구체적으로는 `set_opaque_region`과 `set_input_region` 요청에 전달할 수 있습니다.

```xml
<interface name="wl_surface" version="4">
  <request name="set_opaque_region">
    <arg name="region" type="object" interface="wl_region" allow-null="true" />
  </request>

  <request name="set_input_region">
    <arg name="region" type="object" interface="wl_region" allow-null="true" />
  </request>
</interface>
```

불투명 영역은 서피스의 어떤 부분이 불투명하다고 간주되는지 컴포지터에 알려 주는 힌트입니다. 컴포지터는 이 정보를 바탕으로 렌더링 과정을 최적화할 수 있습니다. 예를 들어 서피스가 완전히 불투명하고 그 아래의 다른 창을 가린다면, 컴포지터는 아래 창을 다시 그리는 데 시간을 낭비하지 않을 것입니다. 기본적으로 이 영역은 비어 있으며, 이는 서피스의 어느 부분이든 투명할 수 있다고 가정합니다. 그래서 기본 경우는 가장 비효율적이지만 가장 정확합니다.

입력 영역은 서피스의 어떤 부분이 포인터와 터치 입력 이벤트를 받는지 나타냅니다. 예를 들어 서피스 아래에 그림자(drop-shadow)를 그릴 수 있지만, 이 영역에서 발생한 입력 이벤트는 아래의 클라이언트로 전달되어야 할 수 있습니다. 또는 창이 특이한 모양이라면 그 모양에 맞는 입력 영역을 만들 수 있습니다. 대부분의 서피스 타입에서는 기본적으로 전체 서피스가 입력을 받습니다.

두 요청 모두 `wl_region` 객체 대신 null을 전달하여 빈 영역을 설정하는 데 사용할 수 있습니다. 둘 다 이중 버퍼링됩니다. 따라서 변경 사항을 유효하게 만들려면 `wl_surface.commit`을 보내야 합니다. `set_opaque_region` 또는 `set_input_region` 요청과 함께 `wl_region` 객체를 보낸 직후에는 리소스를 해제하기 위해 그 객체를 파괴해도 됩니다. 이러한 요청을 보낸 뒤 영역을 갱신해도 서피스의 상태는 갱신되지 않습니다.
