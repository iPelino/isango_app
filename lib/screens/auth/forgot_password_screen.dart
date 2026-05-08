import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:isango_app/core/constants/app_routes.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';
import 'package:isango_app/services/auth_service.dart';

/// Step 1 of the password-reset flow.
/// Verifies the email belongs to a registered account, generates a 6-digit OTP,
/// then navigates to the OTP verification screen.
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  bool _isLoading = false;
  String? _error;

  String _generateOtp() =>
      (100000 + Random().nextInt(900000)).toString();

  Future<void> _onVerifyEmail() async {
    setState(() => _error = null);
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    try {
      final email = _emailCtrl.text.trim().toLowerCase();
      final exists = await AuthService.emailExists(email);
      if (!mounted) return;
      if (exists) {
        final otp = _generateOtp();
        Navigator.pushNamed(
          context,
          AppRoutes.otpVerification,
          arguments: {'email': email, 'otp': otp},
        );
      } else {
        setState(() =>
            _error = 'No account found with this email. Please check or sign up.');
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                    Center(
                      child: Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: AppColors.paleSignalBlue,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(
                          Icons.lock_reset_rounded,
                          size: 36,
                          color: AppColors.logisticsNavy,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Forgot Password?',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.headline,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Enter your registered UR email.\nWe\'ll send you a one-time code to reset your password.',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyMuted,
                    ),
                    const SizedBox(height: 32),

                    if (_error != null) ...[
                      _ErrorBanner(message: _error!),
                      const SizedBox(height: 16),
                    ],

                    _FieldLabel('Registered Email'),
                    const SizedBox(height: 8),
                    TextFormField(
                      key: const Key('emailField'),
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _onVerifyEmail(),
                      decoration: const InputDecoration(
                        hintText: 'name_id@stud.ur.ac.rw',
                        prefixIcon: Icon(
                          Icons.mail_outline_rounded,
                          size: 20,
                          color: AppColors.mutedOperationalInk,
                        ),
                      ),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return 'Email is required';
                        if (!RegExp(r'^[a-zA-Z]+_[0-9]+@stud\.ur\.ac\.rw$')
                            .hasMatch(v.trim())) {
                          return 'Use your UR student email (name_id@stud.ur.ac.rw)';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 28),

                    SizedBox(
                      height: 52,
                      child: ElevatedButton(
                        key: const Key('verifyEmailBtn'),
                        onPressed: _isLoading ? null : _onVerifyEmail,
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
                                'Send Code',
                                style: GoogleFonts.inter(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white),
                              ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    Center(
                      child: TextButton(
                        key: const Key('backToSignInBtn'),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.commandBlue,
                        ),
                        onPressed: () =>
                            Navigator.pushReplacementNamed(context, AppRoutes.login),
                        child: Text(
                          'Back to Sign In',
                          style: AppTextStyles.bodyMuted.copyWith(
                            color: AppColors.commandBlue,
                            fontWeight: FontWeight.w600,
                          ),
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
}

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
