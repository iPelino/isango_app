import 'package:flutter/material.dart';
import 'package:isango_app/screens/shared/placeholder_screen.dart';
import '../../core/services/auth_service.dart';
import '../../core/constants/app_routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (!AuthService().isLoggedIn) {
      Future.microtask(() {
        if (context.mounted) { // ✅ Fix 4: check context.mounted before using context
          Navigator.pushReplacementNamed(context, AppRoutes.login);
        }
      });
      return const SizedBox.shrink();
    }
    return const IsangoPlaceholderScreen(
      title: "Isango Home",
      message: "This will be implemented in our next recording",
      currentIndex: 0,
      showBottomNavigation: true,
    );
  }
}