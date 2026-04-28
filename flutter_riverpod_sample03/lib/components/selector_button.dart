import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod_sample03/pages/home_vm.dart';

class SelectorButton extends ConsumerWidget {
  final int id;

  const SelectorButton({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    HomeVm vm = ref.read(homeProvider.notifier);
    SelectorModel model = ref.watch(homeProvider);

    return InkWell(
      onTap: () {
        vm.onClick(id);
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          color: model.isSelected(id) ? Colors.orange : Colors.grey,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(Icons.directions_bike),
      ),
    );
  }
}
