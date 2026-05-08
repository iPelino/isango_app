import 'package:flutter/material.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_spacing.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';
import 'package:isango_app/core/theme/app_radii.dart';
import 'package:isango_app/widgets/isango_bottom_navigation.dart';

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  final List<Map<String, String>> _reminders = [
    {
      'title': 'Student Union Leadership Summit',
      'time': 'Tomorrow at 10:00 AM',
      'location': 'Student Center',
    },
    {
      'title': 'Career Fair Starts in 1 Hour',
      'time': 'Today at 9:00 AM',
      'location': 'Athletic Complex',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mistBackground,
      appBar: AppBar(
        backgroundColor: AppColors.cardWhite,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: AppColors.logisticsNavy,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Reminders',
          style: AppTextStyles.headline.copyWith(
            color: AppColors.logisticsNavy,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [const SizedBox(width: 48)],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(AppSpacing.page),
        itemCount: _reminders.length,
        itemBuilder: (context, index) {
          final reminder = _reminders[index];
          return Container(
            margin: const EdgeInsets.only(bottom: AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.cardWhite,
              borderRadius: BorderRadius.circular(AppRadii.card),
              border: Border.all(color: AppColors.softBorder.withOpacity(0.3)),
            ),
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.notifications_active,
                      color: AppColors.logisticsNavy,
                      size: 20,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        reminder['title'] ?? '',
                        style: AppTextStyles.title.copyWith(
                          color: AppColors.logisticsNavy,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  reminder['time'] ?? '',
                  style: AppTextStyles.bodyMuted.copyWith(fontSize: 12),
                ),
                const SizedBox(height: AppSpacing.xs),
                Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      color: AppColors.softBorder,
                      size: 14,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      reminder['location'] ?? '',
                      style: AppTextStyles.bodyMuted.copyWith(fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: const IsangoBottomNavigation(currentIndex: 0),
    );
  }
}
