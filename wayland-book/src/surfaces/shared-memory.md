# 공유 메모리 버퍼

클라이언트에서 컴포지터로 픽셀을 보내는 가장 단순한 방법이자 `wayland.xml`에 포함된 유일한 방법은 `wl_shm`, 즉 공유 메모리입니다. 간단히 말해, 컴포지터가 `MAP_SHARED`로 `mmap`할 수 있는 파일 디스크립터를 전달하면, 그 풀에서 픽셀 버퍼를 공유할 수 있습니다. 여기에 각 버퍼를 두고 서로 충돌하지 않게 하는 단순한 동기화 기본 요소 몇 가지를 더하면, 작동 가능하고 이식성 있는 해법이 됩니다.

## `wl_shm`에 바인딩하기

5.1장에서 설명한 레지스트리 글로벌 리스너는 사용 가능할 때 `wl_shm` 글로벌을 알립니다. 여기에 바인딩하는 일은 꽤 간단합니다. 5.1장에서 제시한 예제를 확장하면 다음과 같습니다.

```
struct our_state {
    // ...
    struct wl_shm *shm;
    // ...
};

static void
registry_handle_global(void *data, struct wl_registry *registry,
		uint32_t name, const char *interface, uint32_t version)
{
    struct our_state *state = data;
    if (strcmp(interface, wl_shm_interface.name) == 0) {
        state->shm = wl_registry_bind(
            wl_registry, name, &wl_shm_interface, 1);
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

바인딩한 뒤에는 선택적으로 `wl_shm_add_listener`를 통해 리스너를 추가할 수 있습니다. 컴포지터는 이 리스너를 통해 지원하는 픽셀 형식을 알립니다. 가능한 픽셀 형식의 전체 목록은 `wayland.xml`에 나와 있습니다. 반드시 지원되어야 하는 두 형식은 `ARGB8888`과 `XRGB8888`이며, 각각 알파 채널이 있는 24비트 색상과 없는 24비트 색상입니다.

## 공유 메모리 풀 할당하기

POSIX `shm_open`과 무작위 파일 이름의 조합을 사용해 이 목적에 적합한 파일을 만들 수 있고, `ftruncate`를 사용해 적절한 크기로 늘릴 수 있습니다. 다음 보일러플레이트는 퍼블릭 도메인 또는 CC0 조건으로 자유롭게 사용할 수 있습니다.

```
#define _POSIX_C_SOURCE 200112L
#include <errno.h>
#include <fcntl.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>

static void
randname(char *buf)
{
	struct timespec ts;
	clock_gettime(CLOCK_REALTIME, &ts);
	long r = ts.tv_nsec;
	for (int i = 0; i < 6; ++i) {
		buf[i] = 'A'+(r&15)+(r&16)*2;
		r >>= 5;
	}
}

static int
create_shm_file(void)
{
	int retries = 100;
	do {
		char name[] = "/wl_shm-XXXXXX";
		randname(name + sizeof(name) - 7);
		--retries;
		int fd = shm_open(name, O_RDWR | O_CREAT | O_EXCL, 0600);
		if (fd >= 0) {
			shm_unlink(name);
			return fd;
		}
	} while (retries > 0 && errno == EEXIST);
	return -1;
}

int
allocate_shm_file(size_t size)
{
	int fd = create_shm_file();
	if (fd < 0)
		return -1;
	int ret;
	do {
		ret = ftruncate(fd, size);
	} while (ret < 0 && errno == EINTR);
	if (ret < 0) {
		close(fd);
		return -1;
	}
	return fd;
}
```

코드가 충분히 자명하기를 바랍니다. 물론 “마지막으로 남긴 유명한 말”일 수도 있습니다. 이를 갖추면 클라이언트는 공유 메모리 풀을 꽤 쉽게 만들 수 있습니다. 예를 들어 1920x1080 창을 표시하고 싶다고 가정합니다. 더블 버퍼링을 위해 두 개의 버퍼가 필요하므로 4,147,200픽셀이 됩니다. 픽셀 형식이 `WL_SHM_FORMAT_XRGB8888`이라고 가정하면 픽셀당 4바이트이므로 전체 풀 크기는 16,588,800바이트입니다. 5.1장에서 설명한 대로 레지스트리에서 `wl_shm` 글로벌에 바인딩한 뒤, 다음과 같이 사용해 이 버퍼들을 담을 수 있는 shm 풀을 만듭니다.

```
const int width = 1920, height = 1080;
const int stride = width * 4;
const int shm_pool_size = height * stride * 2;

int fd = allocate_shm_file(shm_pool_size);
uint8_t *pool_data = mmap(NULL, shm_pool_size,
    PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);

struct wl_shm *shm = ...; // Bound from registry
struct wl_shm_pool *pool = wl_shm_create_pool(shm, fd, shm_pool_size);
```

## 풀에서 버퍼 만들기

이 사실이 컴포지터에 전달되면 컴포지터도 이 파일 디스크립터를 `mmap`합니다. 하지만 Wayland는 비동기적이므로 우리는 곧바로 이 풀에서 버퍼를 할당하기 시작할 수 있습니다. 두 버퍼를 위한 공간을 할당했으므로, 각 버퍼에 인덱스를 부여하고 그 인덱스를 풀 안의 바이트 오프셋으로 변환할 수 있습니다. 이 정보를 갖추면 `wl_buffer`를 만들 수 있습니다.

```
int index = 0;
int offset = height * stride * index;
struct wl_buffer *buffer = wl_shm_pool_create_buffer(pool, offset,
    width, height, stride, WL_SHM_FORMAT_XRGB8888);
```

이제 이 버퍼에 이미지를 쓸 수도 있습니다. 예를 들어 단색 흰색으로 설정하려면 다음과 같습니다.

```
uint32_t *pixels = (uint32_t *)&pool_data[offset];
memset(pixels, 0, width * height * 4);
```

또는 조금 더 흥미롭게 체커보드 패턴을 만들 수도 있습니다.

```
uint32_t *pixels = (uint32_t *)&pool_data[offset];
for (int y = 0; y < height; ++y) {
  for (int x = 0; x < width; ++x) {
    if ((x + y / 8 * 8) % 16 < 8) {
      pixels[y * width + x] = 0xFF666666;
    } else {
      pixels[y * width + x] = 0xFFEEEEEE;
    }
  }
}
```

무대가 준비되었으니, 버퍼를 서피스에 붙이고 전체 서피스를 대미지로 표시한 뒤[^1] 커밋합니다.

```c
wl_surface_attach(surface, buffer, 0, 0);
wl_surface_damage(surface, 0, 0, UINT32_MAX, UINT32_MAX);
wl_surface_commit(surface);
```

이 새 지식을 모두 적용해 직접 Wayland 클라이언트를 작성했다면, 이 시점에서 버퍼가 화면에 표시되지 않아 혼란스러울 수 있습니다. 아직 중요한 마지막 단계가 빠져 있습니다. 바로 서피스에 역할을 부여하는 일입니다.

[^1]: “대미지로 표시했다(damaged)”는 “이 영역을 다시 그려야 한다”는 뜻입니다.

## 서버에서의 `wl_shm`

하지만 그 전에 서버 측 부분도 언급할 가치가 있습니다. libwayland는 `wl_shm`을 더 쉽게 사용할 수 있도록 몇 가지 헬퍼를 제공합니다. 디스플레이에 이를 구성하려면 다음만 있으면 됩니다.

```
int
wl_display_init_shm(struct wl_display *display);

uint32_t *
wl_display_add_shm_format(struct wl_display *display, uint32_t format);
```

앞의 것은 글로벌을 만들고 내부 구현을 연결하며, 뒤의 것은 지원되는 픽셀 형식을 추가합니다(ARGB8888과 XRGB8888은 적어도 추가해야 한다는 점을 기억해야 합니다). 클라이언트가 버퍼를 자신의 서피스 중 하나에 붙이면, 버퍼 리소스를 `wl_shm_buffer_get`에 넘겨 `wl_shm_buffer` 참조를 얻고 다음과 같이 활용할 수 있습니다.

```
void
wl_shm_buffer_begin_access(struct wl_shm_buffer *buffer);

void
wl_shm_buffer_end_access(struct wl_shm_buffer *buffer);

void *
wl_shm_buffer_get_data(struct wl_shm_buffer *buffer);

int32_t
wl_shm_buffer_get_stride(struct wl_shm_buffer *buffer);

uint32_t
wl_shm_buffer_get_format(struct wl_shm_buffer *buffer);

int32_t
wl_shm_buffer_get_width(struct wl_shm_buffer *buffer);

int32_t
wl_shm_buffer_get_height(struct wl_shm_buffer *buffer);
```

버퍼 데이터 접근을 `begin_access`와 `end_access`로 감싸면 libwayland가 잠금을 처리해 줍니다.
