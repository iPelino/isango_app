import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isango_app/app.dart';
import 'package:isango_app/main.dart';

void main() {
  testWidgets('Sign Up screen renders correctly', (tester) async {
    await tester.pumpWidget(const IsangoApp());
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('signup_button')), findsOneWidget);
  });

  testWidgets('Create Account button triggers tap', (tester) async {
    await tester.pumpWidget(const IsangoApp());
    await tester.pumpAndSettle();

    final btn = find.byKey(const Key('signup_button'));
    await tester.tap(btn);
    await tester.pumpAndSettle();
  });

  testWidgets('Shows validation errors when form is empty', (tester) async {
    await tester.pumpWidget(const IsangoApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('signup_button')));
    await tester.pumpAndSettle();

    expect(find.textContaining('required'), findsWidgets);
  });
}
