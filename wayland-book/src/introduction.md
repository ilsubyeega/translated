# 소개

Wayland는 Unix 계열 시스템을 위한 차세대 디스플레이 서버입니다. 유서 깊은 Xorg 서버 출신 개발자들이 설계하고 만든 것으로, 애플리케이션 창을 사용자의 화면에 올리는 가장 좋은 방법입니다. 예전에 X11을 다뤄 본 독자라면 Wayland가 이룬 개선에 기분 좋게 놀랄 것이고, Unix 그래픽을 처음 접하는 독자라면 그래픽 애플리케이션과 데스크톱을 만들기 위한 유연하고 강력한 시스템이라는 점을 알게 될 것입니다.

이 책은 Wayland의 개념, 설계, 구현을 탄탄하게 이해하도록 돕고, 직접 Wayland 클라이언트와 서버 애플리케이션을 만들 수 있는 도구를 제공합니다. 읽어 나가는 동안 Wayland에 대한 머릿속 모델을 만들고, 그 설계에 들어간 근거를 세워 보겠습니다. Wayland의 직관적인 설계 선택이 분명해지는 순간마다 이 페이지들 안에서 여러 번 “아하!” 하는 순간을 만나게 될 것이며, 이는 계속 읽어 나가는 데 도움이 될 것입니다. 오픈 소스 그래픽의 미래에 오신 것을 환영합니다!

**알림**: 이 문서는 *초안*입니다. 1장부터 10장까지는 대체로 완성되어 있지만 나중에 갱신될 수 있습니다. 11장 이후는 상당 부분 아직 작성되어야 합니다.

**TODO**

- 2.4장에서 리소스 수명과 경쟁 상태 회피에 관해 더 설명하기
- linux-dmabuf 세부 내용을 부록으로 옮기고, wl_drm과 Mesa에 관한 주석 추가하기
- 소개 글 다시 쓰기
- 시리얼(serial) 사용을 보여 주기 위해 대화형 이동 예제 코드 추가하기
- PDF와 EPUB 준비하기

## 이 책에 대하여

이 저작물은 <a rel="license"
href="http://creativecommons.org/licenses/by-sa/4.0/">Creative Commons
Attribution-ShareAlike 4.0 International License</a>에 따라 라이선스됩니다. 소스 코드는
[여기에서 볼 수 있습니다][source].

<a rel="license" href="http://creativecommons.org/licenses/by-sa/4.0/"><img alt="Creative Commons License" style="border-width:0" src="https://i.creativecommons.org/l/by-sa/4.0/88x31.png" /></a>

[source]: https://git.sr.ht/~sircmpwn/wayland-book

## 저자에 대하여

<small>
  Drew의 가까운 협력자인 Preston Carpenter의 말을 빌리면 다음과 같습니다.
</small>

Drew DeVault는 인기 있는 타일링 창 관리자 i3의 클론인 sway를 만들면서 Wayland 세계에 발을 들였습니다. sway는 이제 사용자 수, 커밋 수, 영향력 등 어떤 기준으로 보아도 가장 인기 있는 타일링 Wayland 컴포지터입니다. 그 성공 이후 Drew는 Wayland 컴포지터를 만들기 위한, 특정 방식을 강요하지 않는 조합 가능한 모듈인 wlroots를 시작하여 Wayland 커뮤니티에 기여했습니다. 오늘날 wlroots는 수십 개의 독립 컴포지터의 기반이며, Drew는 Wayland 분야의 손꼽히는 전문가 중 한 명입니다.
