import 'package:flutter/material.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_spacing.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';
import 'package:isango_app/core/theme/app_radii.dart';
import 'package:isango_app/widgets/isango_bottom_navigation.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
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
          'Calendar',
          style: AppTextStyles.headline.copyWith(
            color: AppColors.logisticsNavy,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [const SizedBox(width: 48)],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.page),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.paleSignalBlue,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.calendar_today,
                  size: 40,
                  color: AppColors.logisticsNavy,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'Calendar',
                style: AppTextStyles.headline.copyWith(
                  color: AppColors.logisticsNavy,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'View and manage your event calendar',
                style: AppTextStyles.body.copyWith(
                  color: AppColors.mutedOperationalInk,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const IsangoBottomNavigation(currentIndex: 0),
    );
  }
}
