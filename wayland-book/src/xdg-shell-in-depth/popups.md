# 팝업

애플리케이션 창을 사용하는 소프트웨어를 설계할 때는 더 작은 보조 서피스가 여러 목적에 사용되는 경우가 많습니다. 예를 들어 오른쪽 클릭 시 나타나는 컨텍스트 메뉴, 여러 옵션 중 값을 선택하는 드롭다운 상자, UI 요소 위에 마우스를 올렸을 때 표시되는 문맥 힌트, 창의 위쪽과 아래쪽에 있는 메뉴와 툴바 등이 있습니다. 종종 이들은 중첩됩니다. 예를 들어 “File → Recent Documents → Example.odt” 같은 경로를 따라가는 방식입니다.

Wayland에서 XDG 셸은 이러한 창을 관리하기 위한 기능을 제공합니다. 바로 팝업입니다. 앞서 최상위 애플리케이션 창을 만들기 위해 `xdg_surface`의 “`get_toplevel`” 요청을 살펴보았습니다. 팝업의 경우에는 대신 “`get_popup`” 요청을 사용합니다.

```xml
<request name="get_popup">
  <arg name="id" type="new_id" interface="xdg_popup"/>
  <arg name="parent" type="object" interface="xdg_surface" allow-null="true"/>
  <arg name="positioner" type="object" interface="xdg_positioner"/>
</request>
```

첫 번째와 두 번째 인자는 충분히 자명하지만, 세 번째 인자는 새 개념인 포지셔너(positioner)를 도입합니다. 이름에서 짐작할 수 있듯 포지셔너의 목적은 새 팝업의 *위치를 정하는* 것입니다. 이는 예를 들어 팝업이 디스플레이 가장자리 밖으로 나가지 않도록 하기 위해, 컴포지터가 자신의 특권적인 정보를 사용해 팝업 위치 지정에 참여할 수 있게 하는 데 사용됩니다. 포지셔너는 10.4장에서 논의하겠습니다. 지금은 적절한 `xdg_wm_base` 요청을 사용해 하나를 만들고 추가 구성 없이 전달하기만 해도 꽤 괜찮은 기본 동작을 얻을 수 있다고 생각하면 됩니다.

```xml
<request name="create_positioner">
  <arg name="id" type="new_id" interface="xdg_positioner"/>
</request>
```

요약하면 다음을 할 수 있습니다.

1. 새 `wl_surface`를 만듭니다.
2. 이에 대한 `xdg_surface`를 얻습니다.
3. 새 `xdg_positioner`를 만들고, 그 구성은 10.4장에 남겨 둡니다.
4. 우리의 XDG 서피스와 XDG 포지셔너로부터 `xdg_popup`을 만들고, 그 부모를 앞서 만든 `xdg_toplevel`로 지정합니다.

그 다음에는 앞서 논의한 것과 같은 수명 주기로 팝업 서피스에 렌더링하고 버퍼를 붙일 수 있습니다. 또한 몇 가지 팝업 고유 기능에도 접근할 수 있습니다.

## 구성

XDG 톱레벨 `configure` 이벤트와 마찬가지로, 컴포지터에는 팝업이 가질 크기를 제안하는 데 사용할 수 있는 이벤트가 있습니다. 그러나 톱레벨과 달리 여기에는 위치 지정 이벤트도 포함되며, 이는 부모 서피스를 기준으로 한 팝업의 위치를 클라이언트에 알려 줍니다.

```xml
<event name="configure">
  <arg name="x" type="int"
 summary="x position relative to parent surface window geometry"/>
  <arg name="y" type="int"
 summary="y position relative to parent surface window geometry"/>
  <arg name="width" type="int" summary="window geometry width"/>
  <arg name="height" type="int" summary="window geometry height"/>
</event>
```

클라이언트는 XDG 포지셔너를 사용해 이 값에 영향을 줄 수 있으며, 이는 10.4장에서 논의합니다.

## 팝업 그랩

팝업 서피스는 종종 모든 입력을 “그랩(grab)”하고 싶어 합니다. 예를 들어 사용자가 화살표 키로 서로 다른 메뉴 항목을 선택할 수 있게 하기 위해서입니다. 이는 `grab` 요청을 통해 가능해집니다.

```xml
<request name="grab">
  <arg name="seat" type="object" interface="wl_seat" />
  <arg name="serial" type="uint" />
</request>
```

이 요청의 전제 조건은 오른쪽 클릭 같은 적격 입력 이벤트를 받은 적이 있어야 한다는 것입니다. 이 입력 이벤트의 시리얼을 이 요청에 사용해야 합니다. 이러한 의미론은 9장에서 자세히 다룹니다. 컴포지터는 나중에 이 그랩을 취소할 수 있습니다. 예를 들어 사용자가 Escape 키를 누르거나 팝업 바깥을 클릭하는 경우입니다.

## 해제

Escape 키를 눌렀을 때처럼 컴포지터가 팝업을 해제하는 경우에는 다음 이벤트가 전송됩니다.

```xml
<event name="popup_done" />
```

경쟁 조건를 피하기 위해 컴포지터는 팝업이 해제된 뒤에도 팝업 구조를 메모리에 유지하고 그에 대한 요청을 처리합니다. 객체 수명과 경쟁 조건에 대한 더 자세한 내용은 2.4장을 참조하십시오.

## 팝업 파괴하기

클라이언트가 시작한 팝업 파괴는 상당히 직관적입니다.

```xml
<request name="destroy" type="destructor" />
```

그러나 언급할 가치가 있는 세부 사항이 하나 있습니다. 모든 팝업은 위에서 아래로 파괴해야 합니다. 어느 순간이든 파괴할 수 있는 팝업은 가장 위에 있는 팝업뿐입니다. 그렇지 않으면 프로토콜 오류로 연결이 끊어집니다.
