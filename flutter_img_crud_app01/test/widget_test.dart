import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_img_crud_app01/main.dart';

void main() {
  testWidgets('renders the image CRUD app', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(MyApp), findsOneWidget);
  });
}
