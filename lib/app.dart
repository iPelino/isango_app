import 'package:flutter/material.dart';
import 'package:isango_app/screens/auth/forgot_password_screen.dart';
import 'package:isango_app/screens/auth/otp_verification_screen.dart';
import 'package:isango_app/screens/auth/reset_password_screen.dart';
import 'package:isango_app/screens/auth/sign_in_screen.dart';
import 'package:isango_app/screens/auth/sign_up_screen.dart';
import 'package:isango_app/screens/home/home_screen.dart';
import 'package:isango_app/screens/saved/saved_screen.dart';
import 'package:isango_app/screens/settings/settings_screen.dart';
import 'package:isango_app/screens/submit/submit_screen.dart';

import 'core/constants/app_routes.dart';
import 'core/theme/app_theme.dart';

class IsangoApp extends StatelessWidget {
  const IsangoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Isango',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      initialRoute: AppRoutes.login,
      routes: {
        AppRoutes.login:          (_) => const SignInScreen(),
        AppRoutes.signUp:         (_) => const SignUpScreen(),
        AppRoutes.forgotPassword:   (_) => const ForgotPasswordScreen(),
        AppRoutes.otpVerification:  (_) => const OtpVerificationScreen(),
        AppRoutes.resetPassword:    (_) => const ResetPasswordScreen(),
        AppRoutes.home:           (_) => const HomeScreen(),
        AppRoutes.saved:          (_) => const SavedScreen(),
        AppRoutes.submitEvent:    (_) => const SubmitScreen(),
        AppRoutes.settings:       (_) => const SettingsScreen(),
      },
    );
  }
}