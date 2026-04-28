void main() {
  var list = [
    {"id": 1},
    {"id": 2},
  ];
  var newList = list.map((i) => {...i}).toList();

  newList[0]["id"] = 500;
  print(list);
  print(newList);
}
