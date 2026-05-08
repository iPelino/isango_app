import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isango_app/app.dart';
import 'package:isango_app/main.dart';

void main() {
  testWidgets('Sign In navigates to verify email screen', (tester) async {
    await tester.pumpWidget(const IsangoApp());

    await tester.pumpAndSettle();

    final loginBtn = find.byKey(const Key('login_button'));
    expect(loginBtn, findsOneWidget);

    await tester.tap(loginBtn);
    await tester.pumpAndSettle();

    expect(find.textContaining('Verify'), findsWidgets);
  });
}
