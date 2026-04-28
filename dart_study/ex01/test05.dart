// 선택적 매개변수
class Person {
  String? name;
  int money;

  Person({this.money = 0, this.name});
}

void main() {
  Person p1 = Person(name: "홍길동");
  Person p2 = Person(name: "임꺽정", money: 10000);

  print("${p1.name}의 잔고는 ${p1.money}원입니다.");
  print("${p2.name}의 잔고는 ${p2.money}원입니다.");
}
