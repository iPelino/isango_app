import 'package:flutter/material.dart';
import 'package:isango_app/core/constants/app_routes.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_spacing.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';
import 'package:isango_app/core/theme/app_radii.dart';
import 'package:isango_app/widgets/isango_bottom_navigation.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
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
          'Profile',
          style: AppTextStyles.headline.copyWith(
            color: AppColors.logisticsNavy,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            color: AppColors.logisticsNavy,
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.settings);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.page),
        child: Column(
          children: [
            // Identity Card
            _buildIdentityCard(),
            const SizedBox(height: AppSpacing.lg),

            // Role Block
            _buildRoleBlock(),
            const SizedBox(height: AppSpacing.lg),

            // Account Actions
            _buildAccountActions(),
            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
      bottomNavigationBar: const IsangoBottomNavigation(currentIndex: 3),
    );
  }

  Widget _buildIdentityCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.softBorder.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Stack(
        children: [
          // Main content centered
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: AppSpacing.sm),
              // Avatar (circular profile picture)
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: AppColors.paleSignalBlue,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.cardWhite, width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Center(
                  child: Icon(
                    Icons.person,
                    size: 48,
                    color: AppColors.logisticsNavy,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              // Name
              Text(
                'Alex Rivera',
                style: AppTextStyles.headline.copyWith(
                  color: AppColors.logisticsNavy,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
              const SizedBox(height: AppSpacing.xxs),
              // Email
              Text(
                'alex.rivera@university.edu',
                style: AppTextStyles.bodyMuted.copyWith(fontSize: 13),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
          ),

          // Verified Badge (top right)
          Positioned(
            top: AppSpacing.md,
            right: AppSpacing.md,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xxs,
              ),
              decoration: BoxDecoration(
                color: AppColors.paleSignalBlue,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.verified,
                    color: AppColors.logisticsNavy,
                    size: 14,
                  ),
                  const SizedBox(width: AppSpacing.xxs),
                  Text(
                    'Verified',
                    style: AppTextStyles.label.copyWith(
                      color: AppColors.logisticsNavy,
                      fontWeight: FontWeight.w600,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoleBlock() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.softBorder.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Role',
            style: AppTextStyles.title.copyWith(
              color: AppColors.logisticsNavy,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          // Role content with icon
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Badge icon
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.paleSignalBlue,
                  borderRadius: BorderRadius.circular(AppRadii.input),
                ),
                child: Center(
                  child: Icon(
                    Icons.badge,
                    color: AppColors.logisticsNavy,
                    size: 24,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              // Role info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Student Ambassador',
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.nearBlackInk,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'You have access to featured event submissions and community leaderboards. Your role determines your publishing permissions within the campus ecosystem.',
                      style: AppTextStyles.bodyMuted.copyWith(fontSize: 13),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Identity verified • Role-based access active',
                      style: AppTextStyles.label.copyWith(
                        color: AppColors.softBorder,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAccountActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Account Settings Button
        ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.settings);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.cardWhite,
            foregroundColor: AppColors.logisticsNavy,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            side: BorderSide(color: AppColors.logisticsNavy, width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            elevation: 0,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.manage_accounts,
                color: AppColors.logisticsNavy,
                size: 20,
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                'Account Settings',
                style: AppTextStyles.body.copyWith(
                  color: AppColors.logisticsNavy,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),

        // Sign Out Button
        ElevatedButton(
          onPressed: () {
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.login,
              (route) => false,
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.criticalRed,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            elevation: 0,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.logout, size: 20),
              const SizedBox(width: AppSpacing.sm),
              Text(
                'Sign Out',
                style: AppTextStyles.body.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
