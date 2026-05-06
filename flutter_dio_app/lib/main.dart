import 'package:flutter/material.dart';
import 'package:flutter_dio_app/home_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// MVVM 은 화면에 상태를 전달하지 않는다 화면은 VM 상태를 구독하고 있다.
// VM 은 DB에 데이터와 동기화 되는 상태이다.
void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage());
  }
}
