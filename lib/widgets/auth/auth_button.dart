import 'package:flutter/material.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';

class AuthButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isPrimary;
  final IconData? icon;

  const AuthButton({
    Key? key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.isPrimary = true,
    this.icon,
  }) : super(key: key);

  @override
  State<AuthButton> createState() => _AuthButtonState();
}

class _AuthButtonState extends State<AuthButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEnabled = widget.onPressed != null && !widget.isLoading;

    return GestureDetector(
      onTapDown: isEnabled ? (_) {
        _animationController.forward();
      } : null,
      onTapUp: isEnabled ? (_) {
        _animationController.reverse();
        widget.onPressed?.call();
      } : null,
      onTapCancel: isEnabled ? () {
        _animationController.reverse();
      } : null,
      child: ScaleTransition(
        scale: Tween<double>(begin: 1.0, end: 0.95)
            .animate(CurvedAnimation(
          parent: _animationController,
          curve: Curves.easeInOut,
        )),
        child: Container(
          width: double.infinity,
          height: 48,
          decoration: BoxDecoration(
            color: isEnabled
                ? (widget.isPrimary
                    ? AppColors.logisticsNavy
                    : Colors.transparent)
                : AppColors.mutedOperationalInk.withOpacity(0.5),
            borderRadius: BorderRadius.circular(24),
            border: !isEnabled || !widget.isPrimary
                ? Border.all(
                    color: isEnabled
                        ? AppColors.logisticsNavy
                        : AppColors.mutedOperationalInk.withOpacity(0.5),
                    width: 2,
                  )
                : null,
            boxShadow: widget.isPrimary && isEnabled
                ? [
                    BoxShadow(
                      color: AppColors.logisticsNavy.withOpacity(0.15),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                    BoxShadow(
                      color: AppColors.logisticsNavy.withOpacity(0.1),
                      blurRadius: 24,
                      offset: const Offset(0, 12),
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: widget.isLoading
                ? SizedBox(
                    height: 24,
                    width: 24,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation(
                        widget.isPrimary
                            ? AppColors.cardWhite
                            : AppColors.logisticsNavy,
                      ),
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        widget.label,
                        style: AppTextStyles.label.copyWith(
                          color: isEnabled
                              ? (widget.isPrimary
                                  ? AppColors.cardWhite
                                  : AppColors.logisticsNavy)
                              : AppColors.cardWhite,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      if (widget.icon != null) ...[
                        const SizedBox(width: 8),
                        Icon(
                          widget.icon,
                          color: isEnabled
                              ? (widget.isPrimary
                                  ? AppColors.cardWhite
                                  : AppColors.logisticsNavy)
                              : AppColors.cardWhite,
                          size: 18,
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
