import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod_sample/todo.dart';

void main() {
  // ProviderScope 뭘까 MeterialApp 밖에 있는 위젯?
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: TodoPage(),
    );
  }
}

class TodoPage extends ConsumerWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: implement build
    Todo todo = ref.read(todoProvider);
    return Scaffold(
      body: Center(
        child: Text(
          // 외부 클래스에 저장된 상태 값을 접근하여 화면을 그린것을 확인 가능
          "완료 : ${todo.isCompleted}, 설명 : ${todo.description}}",
          style: TextStyle(fontSize: 30),
        ),
      ),
    );
  }
}
