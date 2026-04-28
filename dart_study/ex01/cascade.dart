class Chef {
  String name;

  Chef(this.name);
  void cook() {
    print("요리를 시작합니다.");
  }
}

void main() {
  Chef chef = Chef("홍길동")..cook();
  print(chef.name);
}
