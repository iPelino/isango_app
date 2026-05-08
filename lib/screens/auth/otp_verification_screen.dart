import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:isango_app/core/constants/app_routes.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';

/// Step 2 of the password-reset flow.
/// Displays the demo OTP and asks the user to enter it to prove identity.
class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final _otpCtrl = TextEditingController();
  String? _error;
  late String _email;
  late String _otp;
  bool _argsLoaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_argsLoaded) {
      final args =
          ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
      _email = args['email'] as String;
      _otp = args['otp'] as String;
      _argsLoaded = true;
    }
  }

  void _onVerify() {
    setState(() => _error = null);
    final entered = _otpCtrl.text.trim();
    if (entered.isEmpty) {
      setState(() => _error = 'Please enter the 6-digit code');
      return;
    }
    if (entered != _otp) {
      setState(() => _error = 'Incorrect code. Please try again.');
      return;
    }
    Navigator.pushNamed(
      context,
      AppRoutes.resetPassword,
      arguments: _email,
    );
  }

  void _resendOtp() {
    setState(() {
      _otp = (100000 + Random().nextInt(900000)).toString();
      _otpCtrl.clear();
      _error = null;
    });
  }

  @override
  void dispose() {
    _otpCtrl.dispose();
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
                        Icons.mark_email_read_outlined,
                        size: 36,
                        color: AppColors.logisticsNavy,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Enter Verification Code',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.headline,
                  ),
                  const SizedBox(height: 8),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: AppTextStyles.bodyMuted,
                      children: [
                        const TextSpan(text: 'A 6-digit code was sent to\n'),
                        TextSpan(
                          text: _argsLoaded ? _email : '',
                          style: AppTextStyles.bodyMuted.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.logisticsNavy,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // ── Demo OTP display ──────────────────────────────────
                  Container(
                    key: const Key('otpDisplay'),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 14),
                    decoration: BoxDecoration(
                      color: AppColors.paleSignalBlue,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: AppColors.logisticsNavy.withValues(alpha: 0.2)),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Demo — your code',
                          style: AppTextStyles.label.copyWith(
                              color: AppColors.mutedOperationalInk),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _argsLoaded ? _otp : '',
                          key: const Key('otpCode'),
                          style: GoogleFonts.inter(
                            fontSize: 32,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 8,
                            color: AppColors.logisticsNavy,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),

                  // ── Error banner ──────────────────────────────────────
                  if (_error != null) ...[
                    _ErrorBanner(message: _error!),
                    const SizedBox(height: 16),
                  ],

                  // ── OTP input ─────────────────────────────────────────
                  Text(
                    'Verification Code',
                    style: AppTextStyles.bodyMuted.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.nearBlackInk,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    key: const Key('otpField'),
                    controller: _otpCtrl,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _onVerify(),
                    maxLength: 6,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: const InputDecoration(
                      hintText: '— — — — — —',
                      counterText: '',
                      prefixIcon: Icon(Icons.pin_outlined,
                          size: 20, color: AppColors.mutedOperationalInk),
                    ),
                    style: GoogleFonts.inter(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 6,
                    ),
                  ),
                  const SizedBox(height: 28),

                  // ── Verify CTA ────────────────────────────────────────
                  SizedBox(
                    height: 52,
                    child: ElevatedButton(
                      key: const Key('verifyOtpBtn'),
                      onPressed: _onVerify,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.logisticsNavy,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                      child: Text(
                        'Verify Code',
                        style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ── Resend ────────────────────────────────────────────
                  Center(
                    child: TextButton(
                      key: const Key('resendOtpBtn'),
                      style: TextButton.styleFrom(
                          foregroundColor: AppColors.commandBlue),
                      onPressed: _resendOtp,
                      child: Text(
                        'Resend Code',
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
    );
  }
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
