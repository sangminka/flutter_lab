class PersonDto {
  final String name;
  final int age;
  final String email;
  final String city;

  PersonDto({
    required this.name,
    required this.age,
    required this.email,
    required this.city,
  });

  // TODO: JSON(Map) -> DTO 변환
  factory PersonDto.fromJson(Map<String, dynamic> json) {
    return PersonDto(
      name: json['name'],
      age: json['age'],
      email: json['email'],
      city: json['city'],
    );
  }

  // TODO: DTO → JSON(Map) 변환
  Map<String, dynamic> toJson() {
    return {
      'name': this.name,
      'age': this.age,
      'email': this.email,
      'city': this.city,
    };
  }
}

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

  // TODO: DTO → Person (도메인 객체) 변환
  factory Person.fromDto(PersonDto dto) {
    return Person(
      name: dto.name,
      age: dto.age,
      email: dto.email,
      city: dto.city,
    );
  }
  // TODO: Person → DTO 변환
  PersonDto toDto() {
    return PersonDto(
      name: this.name,
      age: this.age,
      email: this.email,
      city: this.city,
    );
  }
}

void main() {
  // 요구사항:
  // 1) 아래 json을 받아 PersonDto로 만들고, 이를 Person으로 변환하기
  // 2) 변환된 Person을 다시 DTO로, 그리고 JSON으로 되돌려 출력하기
  final json = {
    'name': '김영희',
    'age': 28,
    'email': 'kim@test.com',
    'city': '대전',
  };
  // TODO: 테스트 코드 작성
  // JSON → DTO
  var personDto = PersonDto.fromJson(json);
  print(
    "DTO: ${personDto.name}, ${personDto.age}, ${personDto.email}, ${personDto.city}",
  );

  // DTO → Person
  var person = Person.fromDto(personDto);
  print("Person: $person");

  print("======================================================");

  // Person → DTO
  var newDto = person.toDto();
  print(
    "DTO again: ${newDto.name}, ${newDto.age}, ${newDto.email}, ${newDto.city}",
  );

  // DTO → JSON
  var newJson = newDto.toJson();
  print("JSON again: $newJson");
}
