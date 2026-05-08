import 'package:flutter/material.dart';
import 'package:isango_app/core/constants/app_routes.dart';
import 'package:isango_app/core/services/auth_service.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';

class VerifyEmailScreen extends StatefulWidget {
  const VerifyEmailScreen({super.key});

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  final _auth = AuthService.instance;
  bool _isSending = false;
  bool _isChecking = false;

  @override
  void initState() {
    super.initState();
    if (!_auth.hasAccount) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        Navigator.of(context).pushReplacementNamed(AppRoutes.login);
      });
    }
  }

  Future<void> _sendVerificationEmail() async {
    setState(() => _isSending = true);
    try {
      _auth.sendVerificationEmail();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Verification email resent to ${_auth.email ?? 'your email'}.'),
          backgroundColor: AppColors.logisticsNavy,
        ),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to resend verification email.'),
          backgroundColor: AppColors.criticalRed,
        ),
      );
    } finally {
      if (mounted) setState(() => _isSending = false);
    }
  }

  Future<void> _checkVerification() async {
    setState(() => _isChecking = true);
    await Future.delayed(const Duration(milliseconds: 500));
    _auth.verifyEmail();
    if (!mounted) return;
    if (_auth.isVerified) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.home);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Email not verified yet. Please check your inbox.'),
        ),
      );
    }
    if (mounted) setState(() => _isChecking = false);
  }

  @override
  Widget build(BuildContext context) {
    if (!_auth.hasAccount) {
      return const Scaffold(body: SizedBox.shrink());
    }

    final email = _auth.email ?? 'your email';

    return Scaffold(
      backgroundColor: const Color(0xFF3B4CCA),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 28),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
              elevation: 24,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Verify Your Email', style: AppTextStyles.display.copyWith(color: AppColors.logisticsNavy)),
                    const SizedBox(height: 16),
                    Text(
                      'A verification link has been sent to $email. Please confirm your email before entering the app.',
                      style: AppTextStyles.body.copyWith(color: AppColors.mutedOperationalInk, height: 1.6),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: _isChecking ? null : _checkVerification,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.logisticsNavy,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: _isChecking
                          ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                          : const Text('I have verified my email'),
                    ),
                    const SizedBox(height: 14),
                    TextButton(
                      onPressed: _isSending ? null : _sendVerificationEmail,
                      child: _isSending
                          ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                          : const Text('Resend verification email'),
                    ),
                    const SizedBox(height: 22),
                    TextButton(
                      onPressed: () {
                        _auth.logout();
                        if (!mounted) return;
                        Navigator.of(context).pushReplacementNamed(AppRoutes.login);
                      },
                      child: const Text('Return to Login'),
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
