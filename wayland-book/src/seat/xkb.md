# XKB 간단히 보기

다음 입력 장치는 키보드이지만, 이를 논의하기 전에 멈춰서 추가 맥락을 제공해야 합니다. 키맵은 키보드 입력에 관련된 필수 세부 사항이며, Wayland에서는 XKB가 이를 처리하는 권장 방식입니다.

키보드의 키를 누르면 키보드는 컴퓨터에 *스캔코드*를 보냅니다. 이는 단순히 그 물리 키에 할당된 숫자입니다. 제 키보드에서는 스캔코드 1이 Escape 키이고, '1' 키는 스캔코드 2, 'a'는 30, Shift는 42입니다. 저는 US ANSI 키보드 레이아웃을 사용하지만, 다른 레이아웃도 많고 그 스캔코드는 다릅니다. 제 친구의 독일어 키보드에서 스캔코드 12는 'ß'를 생성하지만, 제 키보드에서는 '-'를 생성합니다.

이 문제를 해결하기 위해 “xkbcommon”이라는 라이브러리를 사용합니다. 이 이름은 XKB(X KeyBoard)에서 공통 코드를 추출해 독립 라이브러리로 만든 역할에서 온 것입니다. XKB는 XKB_KEY_A, XKB_KEY_ssharp(독일어의 ß), XKB_KEY_kana_WO(일본어의 を) 같은 매우 많은 키 *심벌*을 정의합니다.

하지만 이런 키를 식별하고 이런 식으로 키 심벌과 연결하는 것은 문제의 일부일 뿐입니다. Shift 키를 누르고 있으면 'a'는 'A'를 만들 수 있고, 'を'는 가타카나 모드에서는 'ヲ'로 쓰이며, 'ß'에도 엄밀히 말하면 대문자 버전이 있지만 거의 사용되지 않고 확실히 타이핑되는 일도 없습니다. Shift 같은 키는 *수식자(modifier)*라고 부르고, 히라가나와 가타카나 같은 묶음은 *그룹*이라고 부릅니다. 일부 수식자는 Caps Lock처럼 *래치*될 수 있습니다. XKB는 이 모든 경우를 다루는 기본 요소를 가지고 있으며, 키보드가 무엇을 하고 있는지 추적하고 사용자가 정확히 어떤 *Unicode 코드포인트*를 입력하려고 하는지 알아내는 상태 머신를 유지합니다.

## XKB 사용하기

그렇다면 xkbcommon은 실제로 어떻게 사용될까요? 첫 번째 단계는 이에 링크하고 헤더 `xkbcommon/xkbcommon.h`를 가져오는 것입니다.[^1] xkbcommon을 사용하는 대부분의 프로그램은 세 객체를 관리해야 합니다.

- xkb_context: 다른 XKB 리소스를 구성하는 데 사용되는 핸들
- xkb_keymap: 스캔코드에서 키 심벌로 가는 매핑
- xkb_state: 키 심벌을 UTF-8 문자열로 바꾸는 상태 머신

이를 설정하는 과정은 보통 다음과 같습니다.

1. `xkb_context_new`를 사용해 새 xkb_context를 만듭니다. 이상한 일을 하는 것이 아니라면 `XKB_CONTEXT_NO_FLAGS`를 전달합니다.
2. 키맵을 문자열로 얻습니다.*
3. `xkb_keymap_new_from_string`을 사용해 이 키맵에 대한 `xkb_keymap`을 만듭니다. 키맵 형식은 `XKB_KEYMAP_FORMAT_TEXT_V1` 하나뿐이며, 이를 format 매개변수로 전달합니다. 다시 말해 이상한 일을 하는 것이 아니라면 flags에는 `XKB_KEYMAP_COMPILE_NO_FLAGS`를 사용합니다.
4. `xkb_state_new`를 사용해 키맵과 함께 xkb_state를 만듭니다. 상태는 키맵의 참조 횟수를 증가시키므로, 직접 키맵 사용을 마쳤다면 `xkb_keymap_unref`를 사용하세요.
5. 키보드에서 스캔코드를 얻습니다.*
5. 스캔코드를 `xkb_state_key_get_one_sym`에 넣어 keysym을 얻고, `xkb_state_key_get_utf8`에 넣어 UTF-8 문자열을 얻습니다. 짜잔!

<div style="text-align: right">
  <em>* 이 단계들은 다음 절에서 논의합니다.</em>
</div>

코드로 표현하면 과정은 다음과 같습니다.

```c
#include <xkbcommon/xkbcommon.h> // -lxkbcommon
/* ... */

const char *keymap_str = /* ... */;

/* Create an XKB context */
struct xkb_context *context = xkb_context_new(XKB_CONTEXT_NO_FLAGS);

/* Use it to parse a keymap string */
struct xkb_keymap *keymap = xkb_keymap_new_from_string(
    xkb_context, keymap_str, XKB_KEYMAP_FORMAT_TEXT_V1,
    XKB_KEYMAP_COMPILE_NO_FLAGS);

/* Create an XKB state machine */
struct xkb_state *state = xkb_state_new(keymap);
```

그런 다음 스캔코드를 처리하려면 다음과 같습니다.

```c
int scancode = /* ... */;

xkb_keysym_t sym = xkb_state_key_get_one_sym(xkb_state, scancode);
if (sym == XKB_KEY_F1) {
    /* Do the thing you do when the user presses F1 */
}

char buf[128];
xkb_state_key_get_utf8(xkb_state, scancode, buf, sizeof(buf));
printf("UTF-8 input: %s\n", buf);
```

이 세부 사항을 갖추었으니, 키보드 입력 처리를 다룰 준비가 되었습니다.

[^1]: xkbcommon은 pkg-config용 `.pc` 파일과 함께 제공됩니다. `pkgconf --cflags xkbcommon`과 `pkgconf --libs xkbcommon`을 사용하거나, 사용 중인 빌드 시스템에서 선호하는 `.pc` 파일 사용 방식을 따르세요.
