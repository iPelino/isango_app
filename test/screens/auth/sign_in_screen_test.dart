import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:isango_app/core/constants/app_routes.dart';
import 'package:isango_app/core/theme/app_theme.dart';
import 'package:isango_app/screens/auth/sign_in_screen.dart';

Widget _testApp() => MaterialApp(
      theme: AppTheme.light(),
      initialRoute: AppRoutes.login,
      routes: {
        AppRoutes.login:          (_) => const SignInScreen(),
        AppRoutes.signUp:         (_) => const Scaffold(body: Center(child: Text('Sign Up Screen'))),
        AppRoutes.forgotPassword: (_) => const Scaffold(body: Center(child: Text('Forgot Password Screen'))),
        AppRoutes.home:           (_) => const Scaffold(body: Center(child: Text('Home Screen'))),
      },
    );

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('SignInScreen — inline validation', () {
    testWidgets('shows "Email is required" when submitted with empty email',
        (tester) async {
      await tester.pumpWidget(_testApp());
      await tester.tap(find.byKey(const Key('signInBtn')));
      await tester.pump();
      expect(find.text('Email is required'), findsOneWidget);
    });

    testWidgets('shows UR-format error for non-UR email address',
        (tester) async {
      await tester.pumpWidget(_testApp());
      await tester.enterText(find.byKey(const Key('emailField')), 'notvalid');
      await tester.tap(find.byKey(const Key('signInBtn')));
      await tester.pump();
      expect(find.text('Use your UR student email (name_id@stud.ur.ac.rw)'),
          findsOneWidget);
    });

    testWidgets('shows "Password is required" when password is empty',
        (tester) async {
      await tester.pumpWidget(_testApp());
      await tester.enterText(
          find.byKey(const Key('emailField')), 'student_223010001@stud.ur.ac.rw');
      await tester.tap(find.byKey(const Key('signInBtn')));
      await tester.pump();
      expect(find.text('Password is required'), findsOneWidget);
    });

    testWidgets('no validation errors shown before first submission',
        (tester) async {
      await tester.pumpWidget(_testApp());
      expect(find.text('Email is required'), findsNothing);
      expect(find.text('Password is required'), findsNothing);
    });
  });

  group('SignInScreen — auth enforcement', () {
    testWidgets('shows error banner for unregistered email', (tester) async {
      await tester.pumpWidget(_testApp());
      await tester.enterText(
          find.byKey(const Key('emailField')), 'ghost_000000001@stud.ur.ac.rw');
      await tester.enterText(
          find.byKey(const Key('passwordField')), 'Password1!');
      await tester.tap(find.byKey(const Key('signInBtn')));
      await tester.pump();
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('submitErrorBanner')), findsOneWidget);
    });

    testWidgets('navigates to home after successful login', (tester) async {
      SharedPreferences.setMockInitialValues({
        'isango_users': [
          '{"name":"Alice","email":"alice_223010694@stud.ur.ac.rw","password":"Password1!","role":"Student"}'
        ],
      });
      await tester.pumpWidget(_testApp());
      await tester.enterText(
          find.byKey(const Key('emailField')), 'alice_223010694@stud.ur.ac.rw');
      await tester.enterText(
          find.byKey(const Key('passwordField')), 'Password1!');
      await tester.tap(find.byKey(const Key('signInBtn')));
      await tester.pump();
      await tester.pumpAndSettle();
      expect(find.text('Home Screen'), findsOneWidget);
    });
  });

  group('SignInScreen — loading state', () {
    testWidgets('shows error banner after failed sign-in and re-enables button',
        (tester) async {
      await tester.pumpWidget(_testApp());
      await tester.enterText(
          find.byKey(const Key('emailField')), 'nobody_000000002@stud.ur.ac.rw');
      await tester.enterText(
          find.byKey(const Key('passwordField')), 'Password1!');
      await tester.tap(find.byKey(const Key('signInBtn')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('submitErrorBanner')), findsOneWidget);
      final btn =
          tester.widget<ElevatedButton>(find.byKey(const Key('signInBtn')));
      expect(btn.onPressed, isNotNull);
    });
  });

  group('SignInScreen — navigation', () {
    testWidgets('"Sign Up" link navigates to /signup', (tester) async {
      await tester.pumpWidget(_testApp());
      await tester.ensureVisible(find.byKey(const Key('signUpLink')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('signUpLink')));
      await tester.pumpAndSettle();
      expect(find.text('Sign Up Screen'), findsOneWidget);
    });

    testWidgets('"Forgot Password?" navigates to /forgot-password',
        (tester) async {
      await tester.pumpWidget(_testApp());
      await tester.tap(find.byKey(const Key('forgotPasswordBtn')));
      await tester.pumpAndSettle();
      expect(find.text('Forgot Password Screen'), findsOneWidget);
    });
  });
}
