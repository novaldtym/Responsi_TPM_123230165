// This is a basic Flutter widget test.

import 'package:flutter_test/flutter_test.dart';

import 'package:responsi_123230165/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp(isLoggedIn: false));
    expect(find.text('Login'), findsWidgets);
  });
}
