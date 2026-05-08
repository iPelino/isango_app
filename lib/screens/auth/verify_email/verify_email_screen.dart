import 'package:flutter/material.dart';
import 'package:isango_app/core/constants/app_routes.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_spacing.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';
import 'package:isango_app/widgets/auth/auth_button.dart';

class VerifyEmailScreen extends StatefulWidget {
  const VerifyEmailScreen({Key? key}) : super(key: key);

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  bool _isResending = false;
  int _resendCountdown = 0;

  @override
  void initState() {
    super.initState();
    // Optionally start countdown timer for resend button
    _startResendCooldown();
  }

  void _startResendCooldown() {
    setState(() => _resendCountdown = 120); // 2 minutes cooldown

    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && _resendCountdown > 0) {
        setState(() => _resendCountdown--);
        _startResendCooldown();
      }
    });
  }

  void _resendVerificationEmail() async {
    setState(() => _isResending = true);

    // Simulate network request
    await Future.delayed(const Duration(milliseconds: 800));

    setState(() => _isResending = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Verification email sent successfully!'),
          duration: Duration(seconds: 2),
        ),
      );
      _startResendCooldown();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mistBackground,
      appBar: AppBar(
        backgroundColor: AppColors.cardWhite,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
          color: AppColors.logisticsNavy,
        ),
        title: const Text('Verify Email'),
        titleTextStyle: AppTextStyles.title.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColors.nearBlackInk,
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: AppColors.softBorder.withOpacity(0.6),
          ),
        ),
      ),
      body: SafeArea(
        child: Container(
          color: AppColors.mistBackground,
          width: double.infinity,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.page,
                vertical: AppSpacing.lg,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      decoration: BoxDecoration(
                        color: AppColors.cardWhite,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.softBorder),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              color: AppColors.paleSignalBlue,
                              borderRadius: BorderRadius.circular(32),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.mark_email_unread_rounded,
                                size: 32,
                                color: AppColors.logisticsNavy,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          Text(
                            'Verification Pending',
                            style: AppTextStyles.headline.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            'We\'ve sent a verification link to your student email. Please check your inbox to activate your account.',
                            style: AppTextStyles.body.copyWith(
                              color: AppColors.mutedOperationalInk,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        color: AppColors.mistBackground,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.softBorder),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 4),
                            child: Icon(
                              Icons.verified_rounded,
                              color: AppColors.commandBlue,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Why verify your email?',
                                  style: AppTextStyles.title.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                Text(
                                  'Verification helps unlock trusted account capabilities like RSVPing to exclusive events and receiving priority notifications. Please note that event publishing is reserved for approved roles such as staff, club executives, and class representatives.',
                                  style: AppTextStyles.body.copyWith(
                                    color: AppColors.mutedOperationalInk,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    AuthButton(
                      label: 'Resend Verification Email',
                      icon: Icons.send_rounded,
                      isLoading: _isResending,
                      onPressed: _resendCountdown <= 0 ? _resendVerificationEmail : null,
                    ),
                    if (_resendCountdown > 0) ...[
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'You can resend in $_resendCountdown seconds',
                        style: AppTextStyles.label.copyWith(
                          color: AppColors.mutedOperationalInk,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                    const SizedBox(height: AppSpacing.xl),
                    Text(
                      'Can\'t find the email? Check your spam folder or try resending in 2 minutes.',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.mutedOperationalInk,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Center(
                      child: TextButton(
                        onPressed: () {
                          Navigator.of(context).pushReplacementNamed(AppRoutes.home);
                        },
                        child: Text(
                          'Continue to Home',
                          style: AppTextStyles.label.copyWith(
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
