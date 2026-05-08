import 'package:flutter/material.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';

class AuthTextField extends StatefulWidget {
  final String label;
  final String hint;
  final String? icon;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? errorText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;

  const AuthTextField({
    Key? key,
    required this.label,
    required this.hint,
    this.icon,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.errorText,
    this.controller,
    this.onChanged,
  }) : super(key: key);

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  late bool _isObscured;

  @override
  void initState() {
    super.initState();
    _isObscured = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    final hasError = widget.errorText != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: AppTextStyles.label.copyWith(
            color: hasError ? AppColors.criticalRed : AppColors.nearBlackInk,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: hasError ? AppColors.criticalRed : AppColors.softBorder,
            ),
            color: hasError
                ? AppColors.criticalRed.withOpacity(0.1)
                : AppColors.cardWhite,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Stack(
            children: [
              if (widget.icon != null)
                Positioned(
                  left: 16,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: Icon(
                      _getIconData(widget.icon!),
                      color: hasError
                          ? AppColors.criticalRed
                          : AppColors.mutedOperationalInk,
                      size: 24,
                    ),
                  ),
                ),
              TextFormField(
                controller: widget.controller,
                onChanged: widget.onChanged,
                obscureText: _isObscured,
                keyboardType: widget.keyboardType,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: widget.hint,
                  hintStyle: const TextStyle(
                    color: AppColors.mutedOperationalInk,
                  ),
                  contentPadding: EdgeInsets.only(
                    left: widget.icon != null ? 48 : 16,
                    right: widget.obscureText ? 48 : 16,
                    top: 16,
                    bottom: 16,
                  ),
                ),
                style: AppTextStyles.body,
                onTapOutside: (_) => FocusScope.of(context).unfocus(),
              ),
              if (widget.obscureText)
                Positioned(
                  right: 16,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: GestureDetector(
                      onTap: () {
                        setState(() => _isObscured = !_isObscured);
                      },
                      child: Icon(
                        _isObscured
                            ? Icons.visibility_off_rounded
                            : Icons.visibility_rounded,
                        color: AppColors.mutedOperationalInk,
                        size: 24,
                      ),
                    ),
                  ),
                ),
              if (hasError && !widget.obscureText)
                Positioned(
                  right: 16,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: Icon(
                      Icons.error_rounded,
                      color: AppColors.criticalRed,
                      size: 24,
                    ),
                  ),
                ),
            ],
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: 8),
          Text(
            widget.errorText!,
            style: AppTextStyles.label.copyWith(
              color: AppColors.criticalRed,
            ),
          ),
        ],
      ],
    );
  }

  IconData _getIconData(String icon) {
    switch (icon) {
      case 'person':
        return Icons.person_outline_rounded;
      case 'email':
        return Icons.mail_outline_rounded;
      case 'lock':
        return Icons.lock_outline_rounded;
      case 'verified':
        return Icons.verified_rounded;
      default:
        return Icons.info_outline_rounded;
    }
  }
}
