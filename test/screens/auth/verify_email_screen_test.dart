import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isango_app/app.dart';
import 'package:isango_app/main.dart';

void main() {
  testWidgets('Verify Email screen renders correctly', (tester) async {
    await tester.pumpWidget(const IsangoApp());
    await tester.pumpAndSettle();

    expect(find.textContaining('verify'), findsWidgets);
  });

  testWidgets('Resend button exists', (tester) async {
    await tester.pumpWidget(const IsangoApp());
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('resend_button')), findsOneWidget);
  });
}
