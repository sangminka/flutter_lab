// 1. 함수
int add(int a, int b) {
  return a + b;
}

// 2. 익명 함수
final add2 = (a, b) {
  return a + b;
};
// 3. 람다표현식
final add3 = (n1, n2) => n1 + n2;

// 4. 메서드
class Car {
  int x = 0;

  void run() {
    x++;
  }
}

void main() {
  int sum1 = add(1, 2);
  print(sum1);
  int sum2 = add2(3, 5);
  print(sum2);
  int sum3 = add3(6, 7);
  print(sum3);

  var car = Car();
  print(car.x);

  car.run();
  print(car.x);
}
