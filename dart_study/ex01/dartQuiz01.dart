// 아래 Person 클래스가 주어졌을 때, 원본 객체는 그대로 두고 특정 필드만 변경한 새로운 객체를 반환하는
// copyWith 메서드를 구현하세요

class Person {
  final String name;
  final int age;
  final String email;
  final String city;

  Person({
    required this.name,
    required this.age,
    required this.email,
    required this.city,
  });

  // TODO copyWith 메서드를 구현하세요.
  // 힌트: 각 파라미터를 nullalble로 받고, null 이면 기존 값을 사용합니다.

  Person copyWith({String? name, int? age, String? email, String? city}) {
    return Person(
      name: name ?? this.name,
      age: age ?? this.age,
      email: email ?? this.email,
      city: city ?? this.city,
    );
  }

  @override
  String toString() {
    return 'Person{name: $name, age: $age, email: $email, city: $city}';
  }
}

void main() {
  final person = Person(
    name: '홍길동',
    age: 25,
    city: "서울",
    email: 'hong@gmail.com',
  );

  var p2 = person.copyWith(age: 30);
  var p3 = person.copyWith(city: "부산", email: 'hong@busan.com');

  print(person.toString());
  print(p2.toString());
  print(p3.toString());
}
