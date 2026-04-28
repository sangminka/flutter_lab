// 선택적 매개변수, 시그니처 객체복사(Copy with), 이름이 있는 생성자, @Required

import 'dart:async';

mixin SoundEffect {
  void alarm() {
    print("[오디오 출력] ~~띠링");
  }
}

class Button with SoundEffect {
  String text; // 시그니처
  String color;
  int width;
  int height;
  int radius;
  Function? onClick;

  void press() {
    if (color == "red") {
      alarm();
    }

    onClick?.call();
  }

  Button(
    this.text, {
    required this.color,
    this.width = 100,
    this.height = 50,
    this.radius = 0,
    this.onClick,
  });

  // 이름이 있는 생성자
  Button.circle(
    this.text, {
    required this.color,
    required int size,
    this.onClick,
  }) : this.width = size,
       this.height = size,
       this.radius = size ~/ 2;

  void setColor(color) {
    this.color = color;
  }

  void setShape({int? width, int? height, int? radius}) {
    this.width = width ?? this.width;
    this.height = height ?? this.height;
    this.radius = radius ?? this.radius;
  }
}

void main() {
  Button b = Button("로그인", color: "red");
  // 동글한 버튼을 만들기 위해서 width,height,radius 3개를 동시에 변경해야함
  // 실수 가능성 있음
  Button b2 = Button(
    "프로필",
    color: "white",
    width: 120,
    height: 120,
    radius: 60,
  );
  // 이름이 있는 생성자를 만들어 오류 가능성을 줄임
  var b3 = Button.circle("동글", color: "blue", size: 100);
  print(b);

  var b4 = Button(
    "로그아웃",
    color: "red",
    onClick: () {
      print("로그아웃");
      print("앱꺼짐");
    },
  );

  b4.press();
  b3.press();
}
