import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_sliver_app/main.dart';

void main() {
  testWidgets('renders the sliver app', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    expect(find.byType(MyApp), findsOneWidget);
  });
}
