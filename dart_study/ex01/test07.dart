void main() {
  // record 타입 벡터
  final user = ("코스", 10);
  print(user.$1);
  print(user.$2);

  // 타입을 미리 정할 수 있음 다른 타입을 넣으면 오류 발생
  (String, int) user2 = ("모스", 20);
  print(user2.$1);
  print(user2.$2);

  // key 값으로 사용가능
  ({String name, int age}) user3 = (name: "좋아", age: 30);
  print(user3.name);
  print(user3.age);

  // 타입 추론 key 값 사용
  var user4 = (name: "싫어", age: 40);
  print(user4.name);
  print(user4.age);
}
