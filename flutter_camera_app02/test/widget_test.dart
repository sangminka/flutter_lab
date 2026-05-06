import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_camera_app02/main.dart';

void main() {
  testWidgets('renders the camera app', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(MyApp), findsOneWidget);
  });
}
