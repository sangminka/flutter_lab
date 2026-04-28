void main() {
  var d1 = 1; // 타입 추론(int box)
  // d1 = true; 타입이 int로 변경되어서 오류 발생

  // 타입이 가지고 있는 함수 사용 가능
  // d1.isOdd

  // 자바을 오브젝트 타입이기 떄문에에
  dynamic d2 = 1;

  // 타입이 가지고 있는 함수 사용 불가능
  // d2.

  d2 = true;

  final int d3 = 1; // 상수
  final d4 = 1;

  print(d4.runtimeType);
  print(d2.runtimeType);
  print(d1.runtimeType);
  print(d3.runtimeType);
}
