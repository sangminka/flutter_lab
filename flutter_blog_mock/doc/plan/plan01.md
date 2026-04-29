# Plan 01: Router 기반 페이지 이동 전환

## 목표

현재 `ListTile` 클릭 시 위젯 내부에서 `MaterialPageRoute`를 직접 생성해 상세 페이지로 이동한다.
이 방식을 프로젝트 라우터 설정 기반으로 바꿔서, 페이지 이동 규칙을 한 곳에서 관리한다.

## 문제 정의

- 현재 이동 코드가 `lib/ui/list/components/post_list_body.dart` 안에 직접 들어가 있다.
- 화면이 늘어나면 각 위젯마다 `MaterialPageRoute` 생성 코드가 반복될 수 있다.
- 라우트 이름, 화면 연결, 이동 방식이 흩어지면 유지보수가 어려워진다.

## 결정한 방향

Flutter 기본 `Navigator`와 `MaterialApp.routes`를 사용한다.
외부 라우팅 패키지(`go_router`, `auto_route` 등)는 아직 도입하지 않는다.

현재 앱 규모에서는 기본 라우터가 충분하고, 학습 및 유지보수 비용이 낮다.
나중에 인증, 딥링크, 중첩 라우팅, URL 파라미터가 필요해지면 `go_router` 도입을 다시 검토한다.

## 라우팅 컨벤션

앞으로 페이지 이동은 아래 규칙을 따른다.

1. 화면 위젯 안에서 `MaterialPageRoute`를 직접 생성하지 않는다.
2. 페이지 이동은 `Navigator.pushNamed(context, routeName)`을 기본으로 사용한다.
3. 라우트 이름은 문자열을 직접 쓰지 않고 상수로 관리한다.
4. 라우트 등록은 앱 진입점 근처에서 한 곳에 모은다.
5. 뒤로가기는 `Navigator.pop(context)`을 사용한다.
6. 상세 데이터가 필요해지는 시점에는 `arguments` 또는 라우트 파라미터 전략을 별도 계획으로 정한다.

## 제안 라우트

| 화면 | 라우트 이름 | 파일 |
| --- | --- | --- |
| 목록 | `/` | `lib/ui/list/post_list_page.dart` |
| 상세 | `/detail` | `lib/ui/detail/post_detail_page.dart` |
| 작성 | `/write` | `lib/ui/write/post_write_page.dart` |

## 구현 계획

### 1. 라우트 이름 상수 추가

새 파일을 만든다.

```text
lib/core/routes.dart
```

예상 구조:

```dart
class Routes {
  static const postList = '/';
  static const postDetail = '/detail';
  static const postWrite = '/write';
}
```

### 2. `MaterialApp`에 routes 등록

`lib/main.dart`에서 `home` 대신 `initialRoute`와 `routes`를 사용한다.

예상 방향:

```dart
MaterialApp(
  debugShowCheckedModeBanner: false,
  title: 'Blog Mock',
  initialRoute: Routes.postList,
  routes: {
    Routes.postList: (context) => const PostListPage(),
    Routes.postDetail: (context) => const PostDetailPage(),
    Routes.postWrite: (context) => const PostWritePage(),
  },
)
```

### 3. 목록 페이지 이동 코드 변경

`lib/ui/list/components/post_list_body.dart`에서 직접 `PostDetailPage`를 import하지 않는다.

변경 전:

```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => const PostDetailPage(),
  ),
);
```

변경 후:

```dart
Navigator.pushNamed(context, Routes.postDetail);
```

### 4. 작성 페이지 이동 연결

`PostListPage`의 `FloatingActionButton`은 현재 비어 있다.
작성 페이지 라우트가 등록되면 아래처럼 연결한다.

```dart
Navigator.pushNamed(context, Routes.postWrite);
```

### 5. 뒤로가기 동작 정리

상세 페이지와 작성 페이지의 AppBar 뒤로가기 버튼은 `Navigator.pop(context)`으로 통일한다.
기본 AppBar back button을 쓸 수 있는 구조라면 커스텀 `leading`을 줄이는 것도 검토한다.

## 범위

이번 작업에 포함한다.

- 라우트 이름 상수 파일 추가
- `MaterialApp.routes` 설정
- 목록에서 상세 페이지로 `pushNamed` 이동
- 작성 페이지 라우트 등록
- 작성 페이지 FloatingActionButton 이동 연결
- 상세/작성 페이지 뒤로가기 동작 정리

이번 작업에 포함하지 않는다.

- 게시글별 id 전달
- 실제 게시글 데이터 모델 연결
- `go_router` 도입
- 딥링크 또는 브라우저 URL 전략 설정
- 상세 페이지 UI 개선

## 엣지 케이스

- 등록되지 않은 라우트 이름으로 이동하면 런타임 오류가 날 수 있다.
- 라우트 이름 문자열을 직접 쓰면 오타를 컴파일 타임에 잡기 어렵다.
- 상세 페이지가 나중에 데이터를 요구하게 되면 현재 `/detail` 단일 라우트만으로는 부족할 수 있다.
- `PostWritePage`에 현재 기존 린트 및 데드코드가 있으므로, 라우팅 작업 중 같이 정리할지 여부를 정해야 한다.

## 검증 계획

1. `dart format` 실행
2. `flutter analyze` 실행
3. `flutter build web` 실행
4. 수동 확인
   - 앱 시작 시 목록 페이지가 보인다.
   - 목록의 `ListTile` 클릭 시 상세 페이지로 이동한다.
   - 상세 페이지 뒤로가기 클릭 시 목록 페이지로 돌아온다.
   - FloatingActionButton 클릭 시 작성 페이지로 이동한다.
   - 작성 페이지 뒤로가기 클릭 시 목록 페이지로 돌아온다.

## 완료 기준

- [x] 페이지 이동 코드에서 직접 `MaterialPageRoute` 생성이 제거된다.
- [x] 라우트 이름이 상수로 관리된다.
- [x] `MaterialApp`에서 목록/상세/작성 라우트가 등록된다.
- [x] 목록에서 상세로 `pushNamed` 이동이 동작한다.
- [x] 목록에서 작성으로 `pushNamed` 이동이 동작한다.
- [x] 상세/작성 페이지에서 뒤로가기가 동작한다.
- [x] `flutter build web`이 성공한다.

## 실행 결과

- `lib/core/routes.dart`를 추가해 라우트 이름을 상수로 관리한다.
- `lib/main.dart`에서 `initialRoute`와 `routes`를 등록했다.
- 목록에서 상세 페이지 이동은 `Navigator.pushNamed(context, Routes.postDetail)`로 변경했다.
- 목록의 `FloatingActionButton`에서 작성 페이지로 이동하도록 연결했다.
- 상세/작성 페이지의 뒤로가기 버튼은 `Navigator.pop(context)`으로 통일했다.
- `flutter analyze` 결과 이슈 없음.
- `flutter build web` 성공.
- `flutter test`는 `test` 폴더에 `_test.dart` 파일이 없어 실행 대상 없음.

## 상태

Plan 01 구현 완료.
