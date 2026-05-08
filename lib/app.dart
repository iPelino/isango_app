import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:isango_app/screens/home/home_screen.dart';
import 'package:isango_app/screens/saved/saved_screen.dart';
import 'package:isango_app/screens/settings/settings_screen.dart';
import 'package:isango_app/screens/submit/submit_screen.dart';
import 'package:isango_app/screens/auth/login_screen.dart';
import 'package:isango_app/screens/auth/signup_screen.dart';
import 'package:isango_app/screens/auth/verify_email_screen.dart';
import 'package:isango_app/services/auth_service.dart';

import 'core/constants/app_routes.dart';
import 'core/theme/app_theme.dart';

class IsangoApp extends StatelessWidget {
  const IsangoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AuthService>(
      create: (context) => AuthService(),
      child: Consumer<AuthService>(
        builder: (context, authService, child) {
          return MaterialApp(
            title: 'Isango',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            initialRoute: authService.isAuthenticated ? AppRoutes.home : AppRoutes.login,
            routes: {
              AppRoutes.login: (context) => const LoginScreen(),
              AppRoutes.signUp: (context) => const SignupScreen(),
              AppRoutes.verifyEmail: (context) => const VerifyEmailScreen(),
              AppRoutes.home: (context) => const HomeScreen(),
              AppRoutes.saved: (context) => const SavedScreen(),
              AppRoutes.submitEvent: (context) => const SubmitScreen(),
              AppRoutes.settings: (context) => const SettingsScreen(),
            },
          );
        },
      ),
    );
  }
}