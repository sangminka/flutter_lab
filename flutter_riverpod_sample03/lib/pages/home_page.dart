import 'package:flutter/material.dart';
import 'package:flutter_riverpod_sample03/components/bottom_detail.dart';
import 'package:flutter_riverpod_sample03/components/selector_header.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appbar(),
      body: Column(
        children: [
          SelectorHeader(),
          Expanded(
            child: BottomDetail(),
          ),
        ],
      ),
    );
  }
}

AppBar _appbar() {
  return AppBar(
    leading: IconButton(
      onPressed: () {},
      icon: Icon(Icons.arrow_back),
    ),
    actions: [IconButton(onPressed: () {}, icon: Icon(Icons.shopping_cart))],
  );
}
