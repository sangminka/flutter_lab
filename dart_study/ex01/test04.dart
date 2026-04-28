// dart 생성자자
class Dog {
  String name;
  int age;
  String color;
  int thirsty;

  Dog(this.name, this.age, this.color, this.thirsty);
}

void main() {
  Dog d1 = Dog("toto", 13, "white", 100);
  Dog d2 = Dog("mango", 2, "white", 50);

  print("d1의 이름은 ${d1.name}입니다.");
  print("d2의 이름은 ${d2.name}입니다.");
}
