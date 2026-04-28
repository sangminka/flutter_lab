// 창고 데이터
import 'package:flutter_riverpod/legacy.dart';

String data = "사과";

// FruitStore는 창고이고, String은 창고 데이터 타입이다.
final fruitProvider = StateNotifierProvider<FruitStore, String>((ref) {
  return FruitStore(data);
});

class FruitStore extends StateNotifier<String> {
  FruitStore(super.state);

  void changeData() {
    state = "딸기";
  }
}
