import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod_sample02/fruit_store.dart';

void main() {
  runApp(
    ProviderScope(
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FruitePage(),
    );
  }
}

class FruitePage extends ConsumerWidget {
  const FruitePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String data = ref.watch(fruitProvider);
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "data:$data",
              style: TextStyle(fontSize: 30),
            ),
            ElevatedButton(
              onPressed: () {
                FruitStore fruitStore = ref.read(fruitProvider.notifier);
                fruitStore.changeData();
              },
              child: Text("변경"),
            ),
          ],
        ),
      ),
    );
  }
}
