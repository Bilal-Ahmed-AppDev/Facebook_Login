import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:facebooklogin/main.dart';

void main() {
  testWidgets('Facebook login UI test', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    // Check login button
    expect(find.text('Log In'), findsOneWidget);

    // Check email field text
    expect(find.text('Mobile number or email address'), findsOneWidget);

    // Check password field text
    expect(find.text('Password'), findsOneWidget);
  });
}