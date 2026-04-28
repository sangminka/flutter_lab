void main() {
  // String? name = "John";
  String? name = null;

  String nameNotnullable = name!; // 콘솔에 경고 발생

  print("name : $name");
}
