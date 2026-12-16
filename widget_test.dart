// test/widget_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:campus_news_app/main.dart';

void main() {
  testWidgets('App launches without error', (WidgetTester tester) async {
    // Build app
    await tester.pumpWidget(const MyApp());

    // Verify app launches (no specific checks)
    expect(true, true);
  });
}