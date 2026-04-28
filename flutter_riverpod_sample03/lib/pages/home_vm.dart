import 'package:flutter_riverpod/flutter_riverpod.dart';

class SelectorModel {
  final List<String> images;
  final int selectedId;

  SelectorModel(this.images, this.selectedId);

  SelectorModel copyWith({
    List<String>? images,
    int? selectedId,
  }) {
    return SelectorModel(
      images ?? this.images,
      selectedId ?? this.selectedId,
    );
  }

  String selectedImage() {
    return images[selectedId];
  }

  bool isSelected(int id) {
    return selectedId == id;
  }
}

class HomeVm extends Notifier<SelectorModel> {
  @override
  SelectorModel build() {
    return SelectorModel([
      "assets/p1.jpeg",
      "assets/p2.jpeg",
      "assets/p3.jpeg",
      "assets/p4.jpeg",
    ], 0);
  }

  void onClick(int id) {
    print(id);
    state = state.copyWith(selectedId: id);
  }
}

final homeProvider = NotifierProvider<HomeVm, SelectorModel>(
  () {
    return HomeVm();
  },
);
