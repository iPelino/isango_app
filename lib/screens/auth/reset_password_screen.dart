import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:isango_app/core/constants/app_routes.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';
import 'package:isango_app/services/auth_service.dart';

/// Step 2 of the password-reset flow.
/// Receives the verified email as a route argument and lets the user
/// set a new strong password for that account.
class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _isLoading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _passwordCtrl.addListener(() => setState(() {}));
  }

  Future<void> _onUpdatePassword() async {
    setState(() => _error = null);
    if (!_formKey.currentState!.validate()) return;

    final email = ModalRoute.of(context)!.settings.arguments as String;

    setState(() => _isLoading = true);
    try {
      final err = await AuthService.resetPassword(
        email: email,
        newPassword: _passwordCtrl.text,
      );
      if (!mounted) return;
      if (err != null) {
        setState(() => _error = err);
      } else {
        // Pop back to login and show a success message
        Navigator.pushNamedAndRemoveUntil(
          context,
          AppRoutes.login,
          (route) => false,
        );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Password updated! Please sign in with your new password.',
              style: GoogleFonts.inter(),
            ),
            backgroundColor: AppColors.logisticsNavy,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final email = ModalRoute.of(context)?.settings.arguments as String? ?? '';

    return Scaffold(
      backgroundColor: AppColors.mistBackground,
      appBar: AppBar(
        backgroundColor: AppColors.mistBackground,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          key: const Key('backBtn'),
          icon: const Icon(Icons.arrow_back_rounded),
          color: AppColors.logisticsNavy,
          onPressed: () => Navigator.maybePop(context),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // ── Icon header ───────────────────────────────────────
                    Center(
                      child: Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: AppColors.paleSignalBlue,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(
                          Icons.lock_outline_rounded,
                          size: 36,
                          color: AppColors.logisticsNavy,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Set New Password',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.headline,
                    ),
                    const SizedBox(height: 8),
                    // Show which email the reset is for
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: AppTextStyles.bodyMuted,
                        children: [
                          const TextSpan(text: 'Creating a new password for\n'),
                          TextSpan(
                            text: email,
                            style: AppTextStyles.bodyMuted.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColors.logisticsNavy,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    // ── Error banner ──────────────────────────────────────
                    if (_error != null) ...[
                      _ErrorBanner(message: _error!),
                      const SizedBox(height: 16),
                    ],

                    // ── New password ──────────────────────────────────────
                    _FieldLabel('New Password'),
                    const SizedBox(height: 8),
                    TextFormField(
                      key: const Key('newPasswordField'),
                      controller: _passwordCtrl,
                      obscureText: _obscurePassword,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        hintText: '••••••••',
                        prefixIcon: const Icon(Icons.lock_outline_rounded,
                            size: 20, color: AppColors.mutedOperationalInk),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            size: 20,
                            color: AppColors.mutedOperationalInk,
                          ),
                          onPressed: () => setState(
                              () => _obscurePassword = !_obscurePassword),
                        ),
                      ),
                      validator: _validatePassword,
                    ),
                    const SizedBox(height: 8),

                    // ── Strength bar ──────────────────────────────────────
                    _PasswordStrengthBar(password: _passwordCtrl.text),
                    const SizedBox(height: 20),

                    // ── Confirm new password ──────────────────────────────
                    _FieldLabel('Confirm New Password'),
                    const SizedBox(height: 8),
                    TextFormField(
                      key: const Key('confirmPasswordField'),
                      controller: _confirmCtrl,
                      obscureText: _obscureConfirm,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _onUpdatePassword(),
                      decoration: InputDecoration(
                        hintText: '••••••••',
                        prefixIcon: const Icon(Icons.lock_outline_rounded,
                            size: 20, color: AppColors.mutedOperationalInk),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscureConfirm
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            size: 20,
                            color: AppColors.mutedOperationalInk,
                          ),
                          onPressed: () =>
                              setState(() => _obscureConfirm = !_obscureConfirm),
                        ),
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'Please confirm your new password';
                        if (v != _passwordCtrl.text) return 'Passwords do not match';
                        return null;
                      },
                    ),
                    const SizedBox(height: 28),

                    // ── Update password CTA ───────────────────────────────
                    SizedBox(
                      height: 52,
                      child: ElevatedButton(
                        key: const Key('updatePasswordBtn'),
                        onPressed: _isLoading ? null : _onUpdatePassword,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.logisticsNavy,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor:
                              AppColors.logisticsNavy.withValues(alpha: 0.45),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                key: Key('loadingIndicator'),
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                    color: Colors.white, strokeWidth: 2),
                              )
                            : Text(
                                'Update Password',
                                style: GoogleFonts.inter(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String? _validatePassword(String? v) {
    if (v == null || v.isEmpty) return 'Password is required';
    if (v.length < 8) return 'At least 8 characters required';
    if (!v.contains(RegExp(r'[A-Z]'))) return 'Add at least one uppercase letter (A–Z)';
    if (!v.contains(RegExp(r'[a-z]'))) return 'Add at least one lowercase letter (a–z)';
    if (!v.contains(RegExp(r'[0-9]'))) return 'Add at least one number (0–9)';
    if (!v.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>_\-\+]'))) {
      return 'Add at least one special character (!@#\$…)';
    }
    return null;
  }
}

// ── Password strength bar (same as sign-up) ────────────────────────────────────

int _passwordScore(String p) {
  if (p.isEmpty) return 0;
  int s = 0;
  if (p.length >= 8) s++;
  if (p.contains(RegExp(r'[A-Z]'))) s++;
  if (p.contains(RegExp(r'[a-z]'))) s++;
  if (p.contains(RegExp(r'[0-9]'))) s++;
  if (p.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>_\-\+]'))) s++;
  return s;
}

Color _strengthColor(int score) {
  switch (score) {
    case 1: return AppColors.criticalRed;
    case 2: return AppColors.safetyOrange;
    case 3: return const Color(0xFFF59E0B);
    case 4: return const Color(0xFF84CC16);
    case 5: return const Color(0xFF22C55E);
    default: return AppColors.softBorder;
  }
}

String _strengthLabel(int score) {
  const labels = ['', 'Very Weak', 'Weak', 'Fair', 'Good', 'Strong'];
  return score < labels.length ? labels[score] : '';
}

class _PasswordStrengthBar extends StatelessWidget {
  final String password;
  const _PasswordStrengthBar({required this.password});

  @override
  Widget build(BuildContext context) {
    final score = _passwordScore(password);
    if (password.isEmpty) return const SizedBox.shrink();
    final color = _strengthColor(score);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(5, (i) => Expanded(
            child: Container(
              height: 4,
              margin: EdgeInsets.only(right: i < 4 ? 4 : 0),
              decoration: BoxDecoration(
                color: i < score ? color : AppColors.softBorder,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          )),
        ),
        const SizedBox(height: 5),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _strengthLabel(score),
              style: AppTextStyles.label.copyWith(
                  color: color, fontWeight: FontWeight.w600),
            ),
            if (score < 5)
              Text(_nextHint(password),
                  style: AppTextStyles.label.copyWith(
                      color: AppColors.mutedOperationalInk)),
          ],
        ),
      ],
    );
  }

  String _nextHint(String p) {
    if (p.length < 8) return 'Need ${8 - p.length} more character(s)';
    if (!p.contains(RegExp(r'[A-Z]'))) return 'Add uppercase letter';
    if (!p.contains(RegExp(r'[a-z]'))) return 'Add lowercase letter';
    if (!p.contains(RegExp(r'[0-9]'))) return 'Add a number';
    return 'Add a special character';
  }
}

// ── Shared helpers ─────────────────────────────────────────────────────────────

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);
  @override
  Widget build(BuildContext context) => Text(
        text,
        style: AppTextStyles.bodyMuted.copyWith(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.nearBlackInk,
        ),
      );
}

class _ErrorBanner extends StatelessWidget {
  final String message;
  const _ErrorBanner({required this.message});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
          color: AppColors.criticalRed.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.criticalRed.withValues(alpha: 0.35)),
        ),
        child: Row(
          children: [
            const Icon(Icons.error_outline_rounded,
                color: AppColors.criticalRed, size: 18),
            const SizedBox(width: 10),
            Expanded(
              child: Text(message,
                  style: AppTextStyles.bodyMuted
                      .copyWith(color: AppColors.criticalRed)),
            ),
          ],
        ),
      );
}
