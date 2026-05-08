import 'package:flutter/material.dart';
import 'package:isango_app/core/constants/app_routes.dart';
import 'package:isango_app/core/services/auth_service.dart';
import 'package:isango_app/screens/shared/placeholder_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = AuthService.instance;
    if (!auth.hasAccount) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) return;
        Navigator.of(context).pushReplacementNamed(AppRoutes.login);
      });
      return const Scaffold(body: SizedBox.shrink());
    }

    if (!auth.isVerified) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) return;
        Navigator.of(context).pushReplacementNamed(AppRoutes.verifyEmail);
      });
      return const Scaffold(body: SizedBox.shrink());
    }

    return IsangoPlaceholderScreen(
      title: "Isango Home",
      message: "This will be implemented in our next recording",
      currentIndex: 0,
      showBottomNavigation: true,
      actionIcon: Icons.logout,
      actionTooltip: 'Log out',
      onActionPressed: () async {
        auth.logout();
        if (!context.mounted) return;
        Navigator.of(context).pushReplacementNamed(AppRoutes.login);
      },
    );
  }
}
