void main() {
  //1. null 에 안전한 객체의 사용 가능한 속성 접근
  String? maybeName;
  int length = maybeName?.length ?? 0;
  // 문자열 값이 null 아니면 문자열 길이를 리턴하고 null 이면 0을 리턴한다.
  print("length : $length");

  // 2. null 에 안전한 객체 메서드 접근
  String? name = getName(); // null 또는 문자열을 반환 가능
  String returnName = name?.toLowerCase() ?? "HONG"; // ?? null 병힙 연산자 사용 가능
  print("returnName : $returnName");

  // 3.
  String displayName = name ?? "unKnow";
  print("displayName : $displayName");
}

String? getName() {
  return null;
}
