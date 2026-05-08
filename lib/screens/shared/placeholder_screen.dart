import 'package:flutter/material.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_spacing.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';
import 'package:isango_app/widgets/isango_bottom_navigation.dart';

class IsangoPlaceholderScreen extends StatelessWidget {
  const IsangoPlaceholderScreen({
    super.key,
    required this.title,
    required this.message,
    this.currentIndex,
    this.showBottomNavigation = false,
    this.actionLabel,
    this.actionTooltip,
    this.actionIcon,
    this.onActionPressed,
  });

  final String title;
  final String message;
  final int? currentIndex;
  final bool showBottomNavigation;
  final String? actionLabel;
  final String? actionTooltip;
  final IconData? actionIcon;
  final VoidCallback? onActionPressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: actionIcon != null && onActionPressed != null
            ? [
                IconButton(
                  icon: Icon(actionIcon),
                  tooltip: actionTooltip,
                  onPressed: onActionPressed,
                ),
              ]
            : null,
      ),
      bottomNavigationBar: showBottomNavigation && currentIndex != null
          ? IsangoBottomNavigation(currentIndex: currentIndex!)
          : null,
      body: Center(
        child: Padding(
          padding: const EdgeInsetsGeometry.all(AppSpacing.page),
          child: Container(
            width: 420,
            padding: const EdgeInsetsGeometry.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: AppColors.cardWhite,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.softBorder),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.headline),
                const SizedBox(height: AppSpacing.sm),
                Text(message, style: AppTextStyles.bodyMuted),
                if (onActionPressed != null && actionLabel != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: onActionPressed,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.logisticsNavy,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(actionLabel!, style: const TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
