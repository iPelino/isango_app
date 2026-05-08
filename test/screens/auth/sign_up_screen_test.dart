import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:isango_app/core/constants/app_routes.dart';
import 'package:isango_app/core/theme/app_theme.dart';
import 'package:isango_app/screens/auth/sign_up_screen.dart';

Widget _testApp() => MaterialApp(
      theme: AppTheme.light(),
      initialRoute: AppRoutes.signUp,
      routes: {
        AppRoutes.signUp:  (_) => const SignUpScreen(),
        AppRoutes.login:   (_) => const Scaffold(body: Center(child: Text('Sign In Screen'))),
        AppRoutes.home:    (_) => const Scaffold(body: Center(child: Text('Home Screen'))),
      },
    );

Future<void> scrollTo(WidgetTester tester, Key key) async {
  await tester.ensureVisible(find.byKey(key));
  await tester.pumpAndSettle();
}

const _kEmail = 'alice_223010694@stud.ur.ac.rw';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  // ── Required-field validation ───────────────────────────────────────────────
  group('SignUpScreen — required-field validation', () {
    testWidgets('shows error when name is empty', (tester) async {
      await tester.pumpWidget(_testApp());
      await scrollTo(tester, const Key('createAccountBtn'));
      await tester.tap(find.byKey(const Key('createAccountBtn')));
      await tester.pump();
      expect(find.text('Full name is required'), findsOneWidget);
    });

    testWidgets('shows error when email is empty', (tester) async {
      await tester.pumpWidget(_testApp());
      await tester.enterText(find.byKey(const Key('nameField')), 'Alice Uwase');
      await scrollTo(tester, const Key('createAccountBtn'));
      await tester.tap(find.byKey(const Key('createAccountBtn')));
      await tester.pump();
      expect(find.text('Email is required'), findsOneWidget);
    });

    testWidgets('shows UR-format error for non-UR email', (tester) async {
      await tester.pumpWidget(_testApp());
      await tester.enterText(find.byKey(const Key('nameField')), 'Alice Uwase');
      await tester.enterText(
          find.byKey(const Key('emailField')), 'alice@gmail.com');
      await scrollTo(tester, const Key('createAccountBtn'));
      await tester.tap(find.byKey(const Key('createAccountBtn')));
      await tester.pump();
      expect(find.text('Use your UR student email (name_id@stud.ur.ac.rw)'),
          findsOneWidget);
    });

    testWidgets('shows error when password is empty', (tester) async {
      await tester.pumpWidget(_testApp());
      await tester.enterText(find.byKey(const Key('nameField')), 'Alice Uwase');
      await tester.enterText(find.byKey(const Key('emailField')), _kEmail);
      await scrollTo(tester, const Key('createAccountBtn'));
      await tester.tap(find.byKey(const Key('createAccountBtn')));
      await tester.pump();
      expect(find.text('Password is required'), findsOneWidget);
    });

    testWidgets('shows error when confirm-password is empty', (tester) async {
      await tester.pumpWidget(_testApp());
      await tester.enterText(find.byKey(const Key('nameField')), 'Alice Uwase');
      await tester.enterText(find.byKey(const Key('emailField')), _kEmail);
      await tester.enterText(
          find.byKey(const Key('passwordField')), 'Password1!');
      await scrollTo(tester, const Key('createAccountBtn'));
      await tester.tap(find.byKey(const Key('createAccountBtn')));
      await tester.pump();
      expect(find.text('Please confirm your password'), findsOneWidget);
    });
  });

  // ── Strong-password validation ──────────────────────────────────────────────
  group('SignUpScreen — strong-password validation', () {
    testWidgets('rejects password shorter than 8 characters', (tester) async {
      await tester.pumpWidget(_testApp());
      await tester.enterText(find.byKey(const Key('nameField')), 'Alice Uwase');
      await tester.enterText(find.byKey(const Key('emailField')), _kEmail);
      await tester.enterText(find.byKey(const Key('passwordField')), 'Ab1!');
      await scrollTo(tester, const Key('createAccountBtn'));
      await tester.tap(find.byKey(const Key('createAccountBtn')));
      await tester.pump();
      expect(find.text('At least 8 characters required'), findsOneWidget);
    });

    testWidgets('rejects password without uppercase letter', (tester) async {
      await tester.pumpWidget(_testApp());
      await tester.enterText(find.byKey(const Key('nameField')), 'Alice Uwase');
      await tester.enterText(find.byKey(const Key('emailField')), _kEmail);
      await tester.enterText(
          find.byKey(const Key('passwordField')), 'password1!');
      await scrollTo(tester, const Key('createAccountBtn'));
      await tester.tap(find.byKey(const Key('createAccountBtn')));
      await tester.pump();
      expect(find.text('Add at least one uppercase letter (A–Z)'),
          findsOneWidget);
    });

    testWidgets('rejects password without a number', (tester) async {
      await tester.pumpWidget(_testApp());
      await tester.enterText(find.byKey(const Key('nameField')), 'Alice Uwase');
      await tester.enterText(find.byKey(const Key('emailField')), _kEmail);
      await tester.enterText(
          find.byKey(const Key('passwordField')), 'Password!');
      await scrollTo(tester, const Key('createAccountBtn'));
      await tester.tap(find.byKey(const Key('createAccountBtn')));
      await tester.pump();
      expect(find.text('Add at least one number (0–9)'), findsOneWidget);
    });

    testWidgets('rejects password without a special character', (tester) async {
      await tester.pumpWidget(_testApp());
      await tester.enterText(find.byKey(const Key('nameField')), 'Alice Uwase');
      await tester.enterText(find.byKey(const Key('emailField')), _kEmail);
      await tester.enterText(
          find.byKey(const Key('passwordField')), 'Password1');
      await scrollTo(tester, const Key('createAccountBtn'));
      await tester.tap(find.byKey(const Key('createAccountBtn')));
      await tester.pump();
      expect(find.text('Add at least one special character (!@#\$…)'),
          findsOneWidget);
    });

    testWidgets('accepts a password meeting all criteria', (tester) async {
      await tester.pumpWidget(_testApp());
      await tester.enterText(find.byKey(const Key('nameField')), 'Alice Uwase');
      await tester.enterText(find.byKey(const Key('emailField')), _kEmail);
      await tester.enterText(
          find.byKey(const Key('passwordField')), 'Password1!');
      await tester.enterText(
          find.byKey(const Key('confirmPasswordField')), 'Password1!');
      await scrollTo(tester, const Key('createAccountBtn'));
      await tester.tap(find.byKey(const Key('createAccountBtn')));
      await tester.pump();
      expect(find.text('At least 8 characters required'), findsNothing);
      expect(find.textContaining('uppercase'), findsNothing);
      expect(find.textContaining('number'), findsNothing);
      expect(find.textContaining('special character'), findsNothing);
      await tester.pumpAndSettle();
    });
  });

  // ── Confirm-password validation ─────────────────────────────────────────────
  group('SignUpScreen — password confirmation', () {
    testWidgets('shows mismatch error when passwords differ', (tester) async {
      await tester.pumpWidget(_testApp());
      await tester.enterText(find.byKey(const Key('nameField')), 'Alice Uwase');
      await tester.enterText(find.byKey(const Key('emailField')), _kEmail);
      await tester.enterText(
          find.byKey(const Key('passwordField')), 'Password1!');
      await tester.enterText(
          find.byKey(const Key('confirmPasswordField')), 'Different1!');
      await scrollTo(tester, const Key('createAccountBtn'));
      await tester.tap(find.byKey(const Key('createAccountBtn')));
      await tester.pump();
      expect(find.text('Passwords do not match'), findsOneWidget);
    });

    testWidgets('no mismatch error when passwords match', (tester) async {
      await tester.pumpWidget(_testApp());
      await tester.enterText(find.byKey(const Key('nameField')), 'Alice Uwase');
      await tester.enterText(find.byKey(const Key('emailField')), _kEmail);
      await tester.enterText(
          find.byKey(const Key('passwordField')), 'Password1!');
      await tester.enterText(
          find.byKey(const Key('confirmPasswordField')), 'Password1!');
      await scrollTo(tester, const Key('createAccountBtn'));
      await tester.tap(find.byKey(const Key('createAccountBtn')));
      await tester.pump();
      expect(find.text('Passwords do not match'), findsNothing);
      await tester.pumpAndSettle();
    });
  });

  // ── Loading state ───────────────────────────────────────────────────────────
  group('SignUpScreen — loading state', () {
    testWidgets('navigates to Home after successful account creation',
        (tester) async {
      await tester.pumpWidget(_testApp());
      await tester.enterText(find.byKey(const Key('nameField')), 'Alice Uwase');
      await tester.enterText(find.byKey(const Key('emailField')), _kEmail);
      await tester.enterText(
          find.byKey(const Key('passwordField')), 'Password1!');
      await tester.enterText(
          find.byKey(const Key('confirmPasswordField')), 'Password1!');
      await scrollTo(tester, const Key('createAccountBtn'));
      await tester.tap(find.byKey(const Key('createAccountBtn')));
      await tester.pumpAndSettle();

      expect(find.text('Home Screen'), findsOneWidget);
    });

    testWidgets('shows error when email is already registered', (tester) async {
      SharedPreferences.setMockInitialValues({
        'isango_users': [
          '{"name":"Alice","email":"$_kEmail","password":"Password1!","role":"Student"}'
        ],
      });
      await tester.pumpWidget(_testApp());
      await tester.enterText(find.byKey(const Key('nameField')), 'Alice Again');
      await tester.enterText(find.byKey(const Key('emailField')), _kEmail);
      await tester.enterText(
          find.byKey(const Key('passwordField')), 'Password1!');
      await tester.enterText(
          find.byKey(const Key('confirmPasswordField')), 'Password1!');
      await scrollTo(tester, const Key('createAccountBtn'));
      await tester.tap(find.byKey(const Key('createAccountBtn')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('submitErrorBanner')), findsOneWidget);
    });
  });

  // ── Navigation ──────────────────────────────────────────────────────────────
  group('SignUpScreen — navigation', () {
    testWidgets('"Sign In" link navigates to /login', (tester) async {
      await tester.pumpWidget(_testApp());
      await scrollTo(tester, const Key('signInLink'));
      await tester.tap(find.byKey(const Key('signInLink')));
      await tester.pumpAndSettle();
      expect(find.text('Sign In Screen'), findsOneWidget);
    });

    testWidgets('back button pops to previous route', (tester) async {
      final navKey = GlobalKey<NavigatorState>();
      await tester.pumpWidget(MaterialApp(
        navigatorKey: navKey,
        theme: AppTheme.light(),
        routes: {
          AppRoutes.login:  (_) => const Scaffold(body: Center(child: Text('Sign In Screen'))),
          AppRoutes.signUp: (_) => const SignUpScreen(),
        },
        initialRoute: AppRoutes.login,
      ));
      navKey.currentState!.pushNamed(AppRoutes.signUp);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('backBtn')));
      await tester.pumpAndSettle();
      expect(find.text('Sign In Screen'), findsOneWidget);
    });
  });
}
