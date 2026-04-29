# Plan 02: PostListBody를 ListView.separated 기반 목록으로 전환

## 목표

`PostListBody`를 고정 `ListView(children: [...])` 구조에서 게시글 데이터 기반 `ListView.separated` 구조로 바꾼다.
목록 아이템 사이에는 `Divider`를 넣고, 각 아이템 클릭 시 기존 라우터 컨벤션에 맞춰 상세 페이지로 이동한다.

## 문제 정의

- 현재 `PostListBody`는 동일한 샘플 타일을 직접 5번 작성한다.
- 게시글 데이터가 `lib/data/db.dart`와 `PostRepository`에 생겼지만 목록 UI가 아직 그 데이터를 사용하지 않는다.
- 이전 Plan 01에서 라우팅 컨벤션을 `Navigator.pushNamed`로 정했으므로, 새 목록 코드도 직접 `MaterialPageRoute`를 만들면 안 된다.
- 사용자가 제시한 예시는 `ListView.builder`와 `separatorBuilder`를 함께 쓰려는 의도인데, Flutter에서는 이 목적에 `ListView.separated`가 더 정확하다.

## 결정한 방향

`PostRepository().findall()`로 게시글 목록을 가져오고, `ListView.separated`로 렌더링한다.

목록 아이템은 아래 정보를 표시한다.

- `leading`: 게시글 id
- `title`: 게시글 제목
- `subtitle`: 필요하면 게시글 내용 일부
- `trailing`: 상세 이동 아이콘

상세 이동은 Plan 01 컨벤션에 따라 아래 방식으로 한다.

```dart
Navigator.pushNamed(context, Routes.postDetail);
```

## 구현 계획

### 1. `PostListBody` 데이터 소스 연결

`lib/ui/list/components/post_list_body.dart`에서 `PostRepository`를 import한다.

예상 방향:

```dart
final posts = PostRepository().findall();
```

현재 앱은 상태 관리가 없으므로 `build` 안에서 단순 조회한다.
나중에 서버 통신이나 상태 변경이 들어오면 `StatefulWidget`, `FutureBuilder`, Provider 같은 구조를 별도 계획으로 검토한다.

### 2. `ListView`를 `ListView.separated`로 변경

변경 전:

```dart
return ListView(
  children: [
    postListTile(context, "제목", "내용"),
    postListTile(context, "제목", "내용"),
  ],
);
```

변경 후:

```dart
return ListView.separated(
  itemCount: posts.length,
  separatorBuilder: (context, index) => const Divider(height: 1),
  itemBuilder: (context, index) {
    final post = posts[index];
    return ListTile(...);
  },
);
```

### 3. 목록 좌우 여백 적용

사용자가 제시한 예시처럼 목록 전체에 좌우 여백을 둔다.

```dart
return Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16),
  child: ListView.separated(...),
);
```

### 4. 상세 이동 방식 유지

Plan 01에서 정한 라우팅 컨벤션을 유지한다.

하지 않을 것:

```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => PostDetailPage(),
  ),
);
```

할 것:

```dart
Navigator.pushNamed(context, Routes.postDetail);
```

### 5. `postListTile` helper 정리

선택지는 두 가지다.

1. `itemBuilder` 안에 `ListTile`을 바로 작성한다.
2. `postListTile(BuildContext context, Post post)` helper로 분리한다.

현재 화면이 단순하므로 1번을 우선한다.
ListTile이 복잡해지면 별도 위젯으로 분리한다.

## 범위

이번 작업에 포함한다.

- `PostListBody`를 `ListView.separated`로 전환
- `PostRepository().findall()` 데이터 사용
- `Divider` separator 적용
- 목록 좌우 padding 적용
- 상세 페이지 이동을 `Navigator.pushNamed`로 유지

이번 작업에 포함하지 않는다.

- 상세 페이지에 게시글 id 전달
- 상세 페이지에서 실제 게시글 데이터 조회
- 게시글 추가/삭제/수정 후 목록 자동 갱신
- 상태 관리 패키지 도입
- `go_router` 도입

## 엣지 케이스

- 게시글이 0개일 때 빈 화면이 나온다. 이번 범위에서는 별도 empty UI를 만들지 않는다.
- `PostRepository().findall()`이 현재는 동기 메서드라 바로 사용할 수 있다. 비동기 통신으로 바뀌면 구조 변경이 필요하다.
- trailing의 `IconButton`만 클릭 가능하게 할지, 전체 `ListTile` 클릭도 상세 이동으로 볼지 결정이 필요하다.

## 권장 UX 결정

전체 `ListTile`을 누르면 상세 페이지로 이동하게 한다.
`trailing`은 `Icon(Icons.arrow_forward_ios)`만 표시하고 별도 `IconButton`으로 만들지 않는다.

이유:

- 목록 항목 전체가 터치 영역이 되어 모바일에서 누르기 쉽다.
- `IconButton`과 `ListTile.onTap`이 중복 클릭 영역을 만들지 않는다.
- Flutter 목록 UI에서 자연스러운 패턴이다.

## 검증 계획

1. `dart format` 실행
2. `flutter analyze` 실행
3. `flutter build web` 실행
4. 수동 확인
   - 목록에 `fakePosts`의 게시글 3개가 표시된다.
   - 각 게시글 사이에 `Divider`가 표시된다.
   - 목록 좌우에 16px 여백이 적용된다.
   - 목록 아이템을 누르면 상세 페이지로 이동한다.
   - 상세 페이지 뒤로가기를 누르면 목록으로 돌아온다.

## 완료 기준

- [x] `PostListBody`가 `ListView.separated`를 사용한다.
- [x] 목록 데이터가 하드코딩 5개 타일이 아니라 repository 데이터에서 나온다.
- [x] 게시글 사이에 separator가 표시된다.
- [x] 상세 이동은 `Navigator.pushNamed`를 사용한다.
- [x] 코드 안에 직접 `MaterialPageRoute` 생성이 없다.
- [x] `flutter analyze`가 성공한다.
- [x] `flutter build web`이 성공한다.

## 실행 결과

- `PostListBody`에서 `PostRepository().findall()`을 사용하도록 변경했다.
- 목록 렌더링을 `ListView.separated`로 전환했다.
- `Divider(height: 1)` separator를 적용했다.
- 목록 좌우에 `EdgeInsets.symmetric(horizontal: 16)` padding을 적용했다.
- 상세 이동은 `Navigator.pushNamed(context, Routes.postDetail)`을 유지했다.
- `flutter analyze` 결과 이슈 없음.
- `flutter build web` 성공.

## 상태

Plan 02 구현 완료.
