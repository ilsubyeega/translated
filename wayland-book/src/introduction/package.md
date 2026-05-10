# Wayland 패키지에 포함된 것

Linux 배포판에서 `wayland`를 설치하면, 대개 freedesktop.org에서 배포하는 libwayland-client, libwayland-server, wayland-scanner, wayland.xml을 얻게 됩니다. 이들은 보통 각각 `/usr/lib`와 `/usr/include`, `/usr/bin`, `/usr/share/wayland/`에 있습니다. 이 패키지는 Wayland 프로토콜의 가장 인기 있는 *구현*을 나타내지만, 유일한 구현은 아닙니다. 3장에서는 이 Wayland 구현을 자세히 다룹니다. 책의 나머지 내용은 어떤 구현에도 동일하게 적용됩니다.

## wayland.xml

Wayland 프로토콜은 XML 파일로 정의됩니다. 선호하는 텍스트 편집기에서 `wayland.xml`을 찾아 열어 보면 “핵심” Wayland 프로토콜에 대한 XML 명세를 볼 수 있습니다. 이것은 고수준 프로토콜입니다. 다음 장에서 다룰 와이어 프로토콜 위에 구축되어 있습니다. 이 책의 대부분은 이 파일을 설명하는 데 할애됩니다.

## wayland-scanner

`wayland-scanner` 도구는 이러한 XML 파일을 처리하고 그로부터 코드를 생성하는 데 사용됩니다. 가장 흔한 구현은 지금 살펴보고 있는 구현이며, wayland.xml 같은 XML 파일로부터 C 헤더와 글루 코드를 생성하는 데 사용할 수 있습니다. 다른 프로그래밍 언어를 위한 스캐너도 있습니다. 대표적으로 wayland-rs(Rust), waymonad-scanner(Haskell) 등이 있습니다.

## libwayland

두 라이브러리인 libwayland-client와 libwayland-server는 연결의 양쪽 끝을 위한 와이어 프로토콜 구현을 포함합니다. Wayland 자료 구조를 다루기 위한 몇 가지 공통 유틸리티, 단순한 이벤트 루프 등이 제공됩니다. 또한 이 라이브러리들은 `wayland-scanner`가 생성한 핵심 Wayland 프로토콜의 미리 컴파일된 사본을 포함합니다.
