void main() {
  var user = [
    {"id": 1, "name": "홍길동"},
    {"id": 2, "name": "임꺽정"},
  ];
  var newUser = user
      .map((i) => i["id"] == 2 ? {...i, "username": "s"} : i)
      .toList();
  print(newUser);
}
