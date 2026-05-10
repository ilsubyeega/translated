# wayland-scanner

Wayland 패키지에는 하나의 바이너리인 `wayland-scanner`가 포함되어 있습니다. 이 도구는 2.3장에서 논의한 Wayland 프로토콜 XML 파일로부터 C 헤더와 글루 코드를 생성하는 데 사용됩니다. 이 도구는 “wayland” 패키지의 빌드 과정에서 핵심 프로토콜인 `wayland.xml`에 대한 헤더와 글루 코드를 미리 생성하는 데 사용됩니다. 헤더는 `wayland-client-protocol.h`와 `wayland-server-protocol.h`가 됩니다. 다만 보통은 이를 직접 포함하는 대신 `wayland-client.h`와 `wayland-server.h`를 포함합니다.

이 도구의 사용법은 상당히 단순합니다(`wayland-scanner -h`로 요약을 볼 수 있습니다). 다음과 같이 정리할 수 있습니다. 클라이언트 헤더를 생성하려면 다음을 사용합니다.

    wayland-scanner client-header < protocol.xml > protocol.h

서버 헤더를 생성하려면 다음을 사용합니다.

    wayland-scanner server-header < protocol.xml > protocol.h

그리고 글루 코드를 생성하려면 다음을 사용합니다.

    wayland-scanner private-code < protocol.xml > protocol.c

빌드 시스템마다 사용자 지정 명령을 구성하는 방식은 다릅니다. 사용하는 빌드 시스템의 문서를 참조하십시오. 일반적으로는 빌드 시점에 `wayland-scanner`를 실행한 다음, 애플리케이션을 글루 코드와 함께 컴파일하고 링크하게 됩니다.

Wayland 프로토콜 정의 파일이 하나 있다면 직접 이 작업을 실행해 보십시오. 예를 들어 `wayland.xml`은 아마 `/usr/share/wayland`에서 사용할 수 있을 것입니다. 다음 장들을 읽으면서 글루 코드와 헤더를 열어 보고, libwayland가 제공하는 기본 요소들이 생성 코드에서 실제로 어떻게 적용되는지 확인해 보십시오.
