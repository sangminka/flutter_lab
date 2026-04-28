void main() {
  var chobab = ["새우 초밥", "광어 초밥", "연어 초밥"];
  var chobabChange = chobab.where((i) => i != "광어 초밥");
  print(chobabChange);
}
