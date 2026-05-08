import 'package:flutter/material.dart';
import 'package:isango_app/screens/auth/sign_in_screen.dart';
import 'package:isango_app/screens/auth/sign_up_screen.dart';
import 'package:isango_app/screens/event_details/event_details_screen.dart';
import 'package:isango_app/screens/home/home_screen.dart';
import 'package:isango_app/screens/saved/saved_screen.dart';
import 'package:isango_app/screens/settings/settings_screen.dart';
import 'package:isango_app/screens/submit/submit_screen.dart';
import 'package:isango_app/screens/calendar/calendar_screen.dart';
import 'package:isango_app/screens/reminders/reminders_screen.dart';
import 'package:isango_app/screens/explore/explore_screen.dart';
import 'package:isango_app/screens/events/events_screen.dart';
import 'package:isango_app/screens/profile/profile_screen.dart';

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
        AppRoutes.login: (context) => const SignInScreen(),
        AppRoutes.signUp: (context) => const SignUpScreen(),
        AppRoutes.home: (context) => const HomeScreen(),
        AppRoutes.saved: (context) => const SavedScreen(),
        AppRoutes.submitEvent: (context) => const SubmitScreen(),
        AppRoutes.settings: (context) => const SettingsScreen(),
        AppRoutes.calendar: (context) => const CalendarScreen(),
        AppRoutes.reminders: (context) => const RemindersScreen(),
        AppRoutes.explore: (context) => const ExploreScreen(),
        AppRoutes.events: (context) => const EventsScreen(),
        AppRoutes.profile: (context) => const ProfileScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == AppRoutes.eventDetail) {
          final event = settings.arguments as Map<String, String>?;
          return MaterialPageRoute(
            builder: (context) => EventDetailsScreen(event: event),
          );
        }
        return null;
      },
    );
  }
}
