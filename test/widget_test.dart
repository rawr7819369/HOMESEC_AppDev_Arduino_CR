// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:namer_app/main.dart';

void main() {
  testWidgets('Namer app shows prompt text', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const HomeSecApp());

    // Verify the splash content is shown.
    expect(find.text('HomeSec'), findsOneWidget);

    // Let the splash timer complete (2.5s) and allow route transition.
    await tester.pump(const Duration(milliseconds: 3000));
    await tester.pump();

    // We should be on the next screen (WelcomeScreen).
    expect(find.text('Secure Your Home.\nAnywhere.'), findsOneWidget);
  });
}
