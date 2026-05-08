import 'package:flutter/material.dart';
import 'package:isango_app/core/constants/app_routes.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_spacing.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';
import 'package:isango_app/core/theme/app_radii.dart';
import 'package:isango_app/widgets/isango_bottom_navigation.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _preferredCampus = 'Main Campus';
  List<String> _eventInterests = ['Tech', 'Design'];
  String _reminderTiming = '30m before';
  bool _autoAddToCalendar = true;
  bool _compactMode = false;
  bool _dataSavingMode = false;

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
          'Settings',
          style: AppTextStyles.headline.copyWith(
            color: AppColors.logisticsNavy,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [const SizedBox(width: 48)],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.page),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Preferences'),
            const SizedBox(height: AppSpacing.sm),
            _buildPreferencesSection(),
            const SizedBox(height: AppSpacing.lg),
            _buildSectionHeader('Reminders'),
            const SizedBox(height: AppSpacing.sm),
            _buildRemindersSection(),
            const SizedBox(height: AppSpacing.lg),
            _buildSectionHeader('App Experience'),
            const SizedBox(height: AppSpacing.sm),
            _buildAppExperienceSection(),
            const SizedBox(height: AppSpacing.lg),
            _buildSectionHeader('About'),
            const SizedBox(height: AppSpacing.sm),
            _buildAboutSection(),
            const SizedBox(height: AppSpacing.lg),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.login,
                    (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.criticalRed.withOpacity(0.1),
                  foregroundColor: AppColors.criticalRed,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.sm,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                    side: BorderSide(color: AppColors.criticalRed),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'Log Out',
                  style: AppTextStyles.title.copyWith(
                    color: AppColors.criticalRed,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
      bottomNavigationBar: const IsangoBottomNavigation(currentIndex: 3),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
      child: Text(
        title,
        style: AppTextStyles.title.copyWith(color: AppColors.logisticsNavy),
      ),
    );
  }

  Widget _buildPreferencesSection() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.softBorder.withOpacity(0.3)),
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: AppColors.softBorder.withOpacity(0.3),
                ),
              ),
            ),
            child: InkWell(
              onTap: () {},
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Preferred Campus',
                        style: AppTextStyles.title.copyWith(
                          color: AppColors.nearBlackInk,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(_preferredCampus, style: AppTextStyles.bodyMuted),
                    ],
                  ),
                  Icon(Icons.chevron_right, color: AppColors.softBorder),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: InkWell(
              onTap: () {},
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Event Interests',
                        style: AppTextStyles.title.copyWith(
                          color: AppColors.nearBlackInk,
                        ),
                      ),
                      Icon(Icons.chevron_right, color: AppColors.softBorder),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      ..._eventInterests.map((interest) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm,
                            vertical: AppSpacing.xxs,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.paleSignalBlue,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            interest,
                            style: AppTextStyles.label.copyWith(
                              color: AppColors.logisticsNavy,
                              fontWeight: FontWeight.w600,
                              fontSize: 11,
                            ),
                          ),
                        );
                      }).toList(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: AppSpacing.xxs,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.softBorder.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.softBorder),
                        ),
                        child: Text(
                          '+ Add',
                          style: AppTextStyles.label.copyWith(
                            color: AppColors.mutedOperationalInk,
                            fontWeight: FontWeight.w600,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRemindersSection() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.softBorder.withOpacity(0.3)),
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: AppColors.softBorder.withOpacity(0.3),
                ),
              ),
            ),
            child: InkWell(
              onTap: () {},
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Reminder Timing',
                        style: AppTextStyles.title.copyWith(
                          color: AppColors.nearBlackInk,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(_reminderTiming, style: AppTextStyles.bodyMuted),
                    ],
                  ),
                  Icon(Icons.chevron_right, color: AppColors.softBorder),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'RSVP Defaults',
                      style: AppTextStyles.title.copyWith(
                        color: AppColors.nearBlackInk,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Auto-add to calendar',
                      style: AppTextStyles.bodyMuted,
                    ),
                  ],
                ),
                Transform.scale(
                  scale: 0.8,
                  child: Switch(
                    value: _autoAddToCalendar,
                    onChanged: (value) {
                      setState(() {
                        _autoAddToCalendar = value;
                      });
                    },
                    activeColor: AppColors.logisticsNavy,
                    activeTrackColor: AppColors.logisticsNavy.withOpacity(0.5),
                    inactiveThumbColor: AppColors.softBorder,
                    inactiveTrackColor: AppColors.softBorder.withOpacity(0.3),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppExperienceSection() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.softBorder.withOpacity(0.3)),
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: AppColors.softBorder.withOpacity(0.3),
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Compact Mode',
                      style: AppTextStyles.title.copyWith(
                        color: AppColors.nearBlackInk,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Hide event images in lists',
                      style: AppTextStyles.bodyMuted,
                    ),
                  ],
                ),
                Transform.scale(
                  scale: 0.8,
                  child: Switch(
                    value: _compactMode,
                    onChanged: (value) {
                      setState(() {
                        _compactMode = value;
                      });
                    },
                    activeColor: AppColors.logisticsNavy,
                    activeTrackColor: AppColors.logisticsNavy.withOpacity(0.5),
                    inactiveThumbColor: AppColors.softBorder,
                    inactiveTrackColor: AppColors.softBorder.withOpacity(0.3),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Data-saving Mode',
                      style: AppTextStyles.title.copyWith(
                        color: AppColors.nearBlackInk,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Reduce image quality',
                      style: AppTextStyles.bodyMuted,
                    ),
                  ],
                ),
                Transform.scale(
                  scale: 0.8,
                  child: Switch(
                    value: _dataSavingMode,
                    onChanged: (value) {
                      setState(() {
                        _dataSavingMode = value;
                      });
                    },
                    activeColor: AppColors.logisticsNavy,
                    activeTrackColor: AppColors.logisticsNavy.withOpacity(0.5),
                    inactiveThumbColor: AppColors.softBorder,
                    inactiveTrackColor: AppColors.softBorder.withOpacity(0.3),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.softBorder.withOpacity(0.3)),
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: AppColors.softBorder.withOpacity(0.3),
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Version',
                  style: AppTextStyles.title.copyWith(
                    color: AppColors.nearBlackInk,
                  ),
                ),
                Text('v1.2.0', style: AppTextStyles.bodyMuted),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: InkWell(
              onTap: () {},
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Support & Feedback',
                    style: AppTextStyles.title.copyWith(
                      color: AppColors.logisticsNavy,
                    ),
                  ),
                  Icon(
                    Icons.open_in_new,
                    color: AppColors.logisticsNavy,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
