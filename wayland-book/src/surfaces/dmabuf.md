# Linux dmabuf

<!-- TODO: Move me to an appendix -->

대부분의 Wayland 컴포지터는 GPU에서 렌더링을 수행하며, 많은 Wayland 클라이언트도 GPU에서 렌더링을 수행합니다. 이런 경우 공유 메모리 접근 방식으로 클라이언트에서 컴포지터로 버퍼를 보내는 것은 매우 비효율적입니다. 클라이언트가 GPU에서 CPU로 데이터를 읽어 와야 하고, 그런 다음 컴포지터가 렌더링을 위해 CPU에서 다시 GPU로 이를 읽어야 하기 때문입니다.

Linux DRM(Direct Rendering Manager) 인터페이스(일부 BSD에서도 구현되어 있습니다)는 GPU 리소스에 대한 핸들을 내보낼 수단을 제공합니다. 사용자 공간 Linux 그래픽 드라이버의 지배적인 구현인 Mesa는 EGL 사용자가 데이터를 CPU로 복사하지 않고도 클라이언트에서 컴포지터로 GPU 버퍼 핸들을 전달해 렌더링할 수 있게 하는 프로토콜을 구현합니다.

이 프로토콜이 내부적으로 어떻게 동작하는지는 이 책의 범위를 벗어나며, 특히 Mesa나 Linux DRM에 초점을 맞춘 자료에서 다루는 편이 더 적절합니다. 다만 사용법의 짧은 요약은 제공할 수 있습니다.

1. `eglGetPlatformDisplayEXT`를 `EGL_PLATFORM_WAYLAND_KHR`와 함께 사용해 EGL 디스플레이를 만듭니다.
2. 상황에 맞는 config를 선택하되 `EGL_SURFACE_TYPE`을 `EGL_WINDOW_BIT`로 설정해 디스플레이를 평소처럼 구성합니다.
3. 주어진 `wl_surface`에 대해 `wl_egl_window_create`를 사용해 `wl_egl_window`를 만듭니다.
4. `eglCreatePlatformWindowSurfaceEXT`를 사용해 `wl_egl_window`에 대한 `EGLSurface`를 만듭니다.
5. 평소처럼 EGL을 사용합니다. 예를 들어 `eglMakeCurrent`로 서피스에 대한 EGL 컨텍스트를 현재 컨텍스트로 만들고, `eglSwapBuffers`로 최신 버퍼를 컴포지터에 보내고 서피스를 커밋합니다.

나중에 `wl_egl_window`의 크기를 바꿔야 한다면 `wl_egl_window_resize`를 사용하세요.

## 하지만 저는 정말 내부를 알고 싶습니다

libwayland를 사용하지 않는 일부 Wayland 프로그래머들은 이 접근 방식이 Mesa와 libwayland를 단단히 묶어 버린다고 불평하는데, 이는 사실입니다. 하지만 둘을 풀어내는 일이 불가능한 것은 아닙니다. 단지 여러분이 `linux-dmabuf`를 직접 구현해야 하므로 많은 작업이 필요할 뿐입니다. 프로토콜에 대한 자세한 내용은 Wayland 확장 XML과 Mesa의 구현(`src/egl/drivers/dri2/platform_wayland.c`, 이 글을 쓰는 시점 기준)을 참조하십시오. 행운과 건투를 빕니다.

## 서버의 경우

안타깝게도 컴포지터에 필요한 세부 내용은 복잡하고 이 책의 범위를 벗어납니다. 그래도 올바른 방향은 제시할 수 있습니다. wlroots 구현(이 글을 쓰는 시점에는 `types/wlr_linux_dmabuf_v1.c`에서 찾을 수 있습니다)은 직관적이며 출발점으로 적합합니다.
