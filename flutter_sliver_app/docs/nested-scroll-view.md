# NestedScrollView 정리

## NestedScrollView란?

`NestedScrollView`는 바깥 스크롤 영역과 안쪽 스크롤 영역을 하나의 자연스러운 스크롤 흐름처럼 연결해주는 Flutter 위젯이다.

일반 `CustomScrollView`는 하나의 스크롤 영역 안에 `SliverAppBar`, `SliverPersistentHeader`, `SliverList`를 순서대로 배치한다. 반면 `NestedScrollView`는 상단 헤더 영역과 본문 리스트 영역을 분리한다.

## 구조

`NestedScrollView`는 크게 두 부분으로 나뉜다.

- `headerSliverBuilder`: 바깥 스크롤 영역에 들어갈 sliver들
- `body`: 안쪽 스크롤 영역에 들어갈 실제 본문

이번 앱에서는 다음처럼 나눌 수 있다.

- 외부 영역: `SliverAppBar`, `SliverPersistentHeader`
- 내부 영역: 리스트 아이템을 보여주는 `ListView.builder`

## 왜 필요한가?

현재 구조는 `CustomScrollView` 하나가 전체 스크롤을 모두 처리한다. 그래서 `SliverList`가 별도의 자체 스크롤을 갖지 않는다.

요구사항은 다음과 같다.

1. 전체 스크롤이 가장 아래까지 내려간다.
2. 다시 위로 올리기 시작하면 `SliverPersistentHeader`는 고정된다.
3. 먼저 리스트 자체가 `index 0`까지 스크롤된다.
4. 리스트가 맨 위에 도달하면 persistent header 고정이 해제되고 외부 스크롤이 다시 움직인다.

이 동작은 외부 스크롤과 내부 스크롤이 분리되어 있어야 자연스럽게 만들 수 있다. `NestedScrollView`는 이 두 스크롤 영역 사이의 handoff를 Flutter 기본 방식으로 처리한다.

## 적용 방향

현재:

```text
CustomScrollView
- SliverAppBar
- SliverPersistentHeader
- SliverList
```

변경 후:

```text
NestedScrollView
- headerSliverBuilder
  - SliverAppBar
  - SliverPersistentHeader
- body
  - ListView.builder
```

## 주의점

`SliverAppBar`의 `floating`, `snap` 옵션은 `NestedScrollView`에서 일반 `CustomScrollView`와 다르게 동작할 수 있다. 필요하면 `floatHeaderSlivers` 옵션을 함께 검토해야 한다.

내부 리스트는 persistent header 아래 남은 화면 전체를 사용한다.

테스트는 다음을 확인한다.

- 앱이 정상 렌더링되는지
- persistent header가 표시되는지
- 리스트가 아래까지 이동 가능한지
- 아래에서 위로 스크롤할 때 리스트가 먼저 `index 0`까지 복귀하는지
