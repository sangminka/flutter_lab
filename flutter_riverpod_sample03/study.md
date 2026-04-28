# Riverpod 따라치기 교재

목표: 이 저장소의 예제를 처음부터 똑같이 따라 만들면서 Riverpod 흐름을 익힙니다.

완성 결과:

- 상품 이미지 4개가 있다.
- 아래 버튼 4개 중 하나를 누르면 위 이미지가 바뀐다.
- 선택된 버튼은 주황색으로 표시된다.
- 상태 관리는 Riverpod `NotifierProvider`로 한다.

## 1. 프로젝트 준비

새 Flutter 프로젝트를 만들었다고 가정합니다.

```bash
flutter create flutter_shop
cd flutter_shop
```

`pubspec.yaml`에 Riverpod을 추가합니다.

```yaml
dependencies:
  flutter:
    sdk: flutter

  cupertino_icons: ^1.0.8
  flutter_riverpod: ^2.6.1
```

이미지 파일을 넣기 위해 `assets` 폴더를 만들고 이미지 4개를 넣습니다.

```text
assets/
  p1.jpeg
  p2.jpeg
  p3.jpeg
  p4.jpeg
```

`pubspec.yaml` 아래쪽에 assets 설정을 추가합니다.

```yaml
flutter:
  uses-material-design: true

  assets:
    - assets/
```

패키지를 받습니다.

```bash
flutter pub get
```

## 2. 폴더 구조 만들기

`lib` 폴더 안에 다음 구조를 만듭니다.

```text
lib/
  main.dart
  page/
    home_page.dart
    home_vm.dart
  component/
    bottom_detail.dart
    color_icon.dart
    selector_button.dart
    selector_header.dart
```

이제 파일을 하나씩 작성합니다.

## 3. main.dart 작성

파일:

```text
lib/main.dart
```

코드:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'page/home_page.dart';

void main() {
  runApp(
    const ProviderScope(child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
```

확인할 부분:

```dart
const ProviderScope(child: MyApp())
```

Riverpod을 쓰는 앱은 가장 바깥에 `ProviderScope`가 있어야 합니다.

## 4. home_page.dart 작성

파일:

```text
lib/page/home_page.dart
```

코드:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_shop/component/bottom_detail.dart';
import 'package:flutter_shop/component/selector_header.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appbar(),
      body: Column(
        children: [
          SelectorHeader(),
          Expanded(
            child: BottomDetail(),
          ),
        ],
      ),
    );
  }

  AppBar _appbar() {
    return AppBar(
      leading: IconButton(
        onPressed: () {},
        icon: Icon(Icons.arrow_back),
      ),
      actions: [
        IconButton(onPressed: () {}, icon: Icon(Icons.shopping_cart)),
      ],
    );
  }
}
```

여기까지는 Riverpod 코드가 없습니다.

화면을 위아래로 나누는 역할만 합니다.

```text
위쪽: SelectorHeader
아래쪽: BottomDetail
```

## 5. home_vm.dart 작성

파일:

```text
lib/page/home_vm.dart
```

코드:

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SelectorModel {
  final List<String> images;
  final int selectedId;

  SelectorModel(this.images, this.selectedId);

  SelectorModel copyWith({
    List<String>? images,
    int? selectedId,
  }) {
    return SelectorModel(
      images ?? this.images,
      selectedId ?? this.selectedId,
    );
  }

  String selectedImage() => images[selectedId];

  bool isSelected(int id) => selectedId == id;
}

class HomeVM extends Notifier<SelectorModel> {
  @override
  SelectorModel build() {
    return SelectorModel([
      "assets/p1.jpeg",
      "assets/p2.jpeg",
      "assets/p3.jpeg",
      "assets/p4.jpeg",
    ], 0);
  }

  void onClick(int id) {
    print(id);

    state = state.copyWith(selectedId: id);
  }
}

final homeProvider = NotifierProvider<HomeVM, SelectorModel>(() {
  return HomeVM();
});
```

이 파일이 가장 중요합니다.

역할은 세 부분입니다.

```text
SelectorModel
  화면 상태 데이터

HomeVM
  상태를 만들고 바꾸는 클래스

homeProvider
  위젯에서 상태와 함수를 꺼내 쓰는 통로
```

지금 상태는 이것입니다.

```dart
SelectorModel([
  "assets/p1.jpeg",
  "assets/p2.jpeg",
  "assets/p3.jpeg",
  "assets/p4.jpeg",
], 0);
```

뜻:

```text
이미지는 4개 있다.
처음 선택된 이미지는 0번이다.
```

## 6. selector_header.dart 작성

파일:

```text
lib/component/selector_header.dart
```

코드:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_shop/page/home_vm.dart';

import 'selector_button.dart';

class SelectorHeader extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    SelectorModel model = ref.watch(homeProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: AspectRatio(
              aspectRatio: 5 / 3,
              child: Image.asset("${model.selectedImage()}", fit: BoxFit.cover),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                SelectorButton(id: 0),
                SelectorButton(id: 1),
                SelectorButton(id: 2),
                SelectorButton(id: 3),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
```

확인할 부분:

```dart
class SelectorHeader extends ConsumerWidget
```

Riverpod 상태를 읽어야 하므로 `StatelessWidget`이 아니라 `ConsumerWidget`을 사용합니다.

```dart
SelectorModel model = ref.watch(homeProvider);
```

`homeProvider`의 상태를 감시합니다.

상태가 바뀌면 이 위젯이 다시 그려집니다.

```dart
Image.asset("${model.selectedImage()}", fit: BoxFit.cover)
```

현재 선택된 이미지 경로를 가져와 화면에 보여줍니다.

## 7. selector_button.dart 작성

파일:

```text
lib/component/selector_button.dart
```

코드:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_shop/page/home_vm.dart';

class SelectorButton extends ConsumerWidget {
  int id;

  SelectorButton({required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    HomeVM vm = ref.read(homeProvider.notifier);
    SelectorModel model = ref.watch(homeProvider);

    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        color: model.isSelected(id) ? Colors.orange : Colors.grey,
        borderRadius: BorderRadius.circular(20),
      ),
      child: IconButton(
        onPressed: () {
          vm.onClick(id);
        },
        icon: Icon(Icons.directions_bike),
      ),
    );
  }
}
```

확인할 부분:

```dart
HomeVM vm = ref.read(homeProvider.notifier);
```

버튼을 눌렀을 때 `onClick` 함수를 호출하기 위해 VM을 읽습니다.

```dart
SelectorModel model = ref.watch(homeProvider);
```

선택된 버튼인지 확인해서 색을 바꿔야 하므로 상태를 감시합니다.

```dart
color: model.isSelected(id) ? Colors.orange : Colors.grey,
```

현재 버튼의 `id`가 선택된 번호와 같으면 주황색, 아니면 회색입니다.

```dart
vm.onClick(id);
```

버튼을 누르면 선택 번호를 바꿉니다.

## 8. bottom_detail.dart 작성

파일:

```text
lib/component/bottom_detail.dart
```

코드:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_shop/component/color_icon.dart';

class BottomDetail extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text("Urban Soft AL 10.0"),
                Spacer(),
                Text("\$699"),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.star),
                Icon(Icons.star),
                Icon(Icons.star),
                Icon(Icons.star),
                Icon(Icons.star),
                Spacer(),
                RichText(
                  text: TextSpan(
                    style: TextStyle(fontSize: 18),
                    children: [
                      TextSpan(text: "review"),
                      TextSpan(
                        text: " (26)",
                        style: TextStyle(color: Colors.blue),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text("Color Options"),
            SizedBox(height: 20),
            Row(
              children: [
                ColorIcon(rGap: 10),
                ColorIcon(rGap: 10),
                ColorIcon(rGap: 10),
                ColorIcon(rGap: 10),
                ColorIcon(),
              ],
            ),
            SizedBox(height: 20),
            Align(
              child: SizedBox(
                width: double.infinity,
                height: 40,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                  ),
                  onPressed: () {},
                  child: Text(
                    "Add to Cart",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

이 파일은 상품 상세 UI입니다.

Riverpod 상태를 사용하지 않으므로 `StatelessWidget`입니다.

## 9. color_icon.dart 작성

파일:

```text
lib/component/color_icon.dart
```

코드:

```dart
import 'package:flutter/material.dart';

class ColorIcon extends StatelessWidget {
  double rGap;

  ColorIcon({this.rGap = 0});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: rGap),
      child: Stack(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(),
              shape: BoxShape.circle,
            ),
          ),
          Positioned(
            top: 5,
            left: 5,
            child: ClipOval(
              child: Container(
                width: 40,
                height: 40,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
```

이 파일도 Riverpod과 관계없는 UI 컴포넌트입니다.

## 10. 실행하기

앱을 실행합니다.

```bash
flutter run
```

확인할 것:

1. 앱 상단에 자전거 이미지가 보이는가?
2. 버튼 4개가 보이는가?
3. 처음에는 0번 버튼이 주황색인가?
4. 1번 버튼을 누르면 이미지가 `p2.jpeg`로 바뀌는가?
5. 2번 버튼을 누르면 이미지가 `p3.jpeg`로 바뀌는가?
6. 선택한 버튼만 주황색으로 바뀌는가?

## 11. 버튼 클릭 흐름 따라가기

코드를 작성한 뒤에는 이 순서로 흐름을 따라가면 됩니다.

```text
1. SelectorButton 클릭
2. vm.onClick(id) 실행
3. HomeVM의 state 변경
4. selectedId 값 변경
5. ref.watch(homeProvider)를 쓰는 위젯 다시 build
6. SelectorHeader 이미지 변경
7. SelectorButton 색상 변경
```

실제 코드 흐름:

```dart
onPressed: () {
  vm.onClick(id);
}
```

아래 함수로 이동:

```dart
void onClick(int id) {
  print(id);

  state = state.copyWith(selectedId: id);
}
```

상태가 바뀌면 아래 코드들이 다시 실행됩니다.

```dart
SelectorModel model = ref.watch(homeProvider);
```

이미지:

```dart
Image.asset("${model.selectedImage()}", fit: BoxFit.cover)
```

버튼 색:

```dart
color: model.isSelected(id) ? Colors.orange : Colors.grey,
```

## 12. 최소 암기 공식

이 예제를 따라 친 뒤에는 아래 공식만 기억하면 됩니다.

```text
1. 상태 클래스 만들기
2. Notifier 클래스 만들기
3. build()에서 초기 상태 반환하기
4. 함수에서 state 바꾸기
5. NotifierProvider 만들기
6. 화면에서는 ref.watch로 상태 보기
7. 버튼 이벤트에서는 ref.read(...notifier)로 함수 부르기
```

이 예제에 대입하면:

```text
상태 클래스
  SelectorModel

Notifier 클래스
  HomeVM

초기 상태
  HomeVM.build()

상태 변경 함수
  HomeVM.onClick()

Provider
  homeProvider

상태 보는 곳
  SelectorHeader, SelectorButton

함수 부르는 곳
  SelectorButton
```

## 13. 다음 연습

이 예제를 똑같이 따라 만든 뒤에는 이름만 바꿔서 다시 만들어보세요.

```text
SelectorModel -> TodoModel
HomeVM -> TodoVM
homeProvider -> todoProvider
selectedId -> selectedTodoId
onClick -> selectTodo
```

처음에는 새 기능을 추가하지 말고, 이 구조를 그대로 복사해서 이름만 바꾸는 것이 좋습니다.

Riverpod은 처음에 문법보다 흐름이 중요합니다.

```text
누가 상태를 가지고 있나?
누가 상태를 바꾸나?
누가 상태를 보고 있나?
```

이 세 질문에 답할 수 있으면 다음 단계로 CRUD를 만들 수 있습니다.
