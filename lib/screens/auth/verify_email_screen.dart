import 'package:flutter/material.dart';

class VerifyEmailScreenArgs {
  const VerifyEmailScreenArgs({required this.email});

  final String email;
}

typedef ResendVerificationCallback = Future<void> Function(String email);

class VerifyEmailScreen extends StatefulWidget {
  const VerifyEmailScreen({
    super.key,
    this.email = '',
    this.onResendVerification,
    this.onBackTap,
  });

  final String email;
  final ResendVerificationCallback? onResendVerification;
  final VoidCallback? onBackTap;

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  bool _isResending = false;
  DateTime? _lastResentAt;

  Future<void> _handleResendVerification() async {
    if (_isResending) return;

    setState(() => _isResending = true);

    try {
      if (widget.onResendVerification != null) {
        await widget.onResendVerification!(widget.email);
      } else {
        await Future<void>.delayed(const Duration(milliseconds: 500));
      }

      if (!mounted) return;

      setState(() {
        _lastResentAt = DateTime.now();
      });

      final message = widget.email.isEmpty
          ? 'Verification email sent again.'
          : 'Verification email sent again to ${widget.email}.';

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    } finally {
      if (mounted) {
        setState(() => _isResending = false);
      }
    }
  }

  void _handleBackTap() {
    if (widget.onBackTap != null) {
      widget.onBackTap!();
      return;
    }

    Navigator.maybePop(context);
  }

  @override
  Widget build(BuildContext context) {
    final helperText = _lastResentAt == null
        ? "Can't find the email? Check your spam folder or try resending in 2 minutes."
        : 'Last sent at ${_formatTime(_lastResentAt!)}. Check your inbox and spam folder.';

    return Scaffold(
      backgroundColor: _VerifyEmailPalette.pageBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 390),
              child: Column(
                children: [
                  Container(
                    height: 58,
                    color: Colors.white,
                    child: Row(
                      children: [
                        const SizedBox(width: 14),
                        IconButton(
                          onPressed: _handleBackTap,
                          icon: const Icon(
                            Icons.arrow_back,
                            size: 24,
                            color: _VerifyEmailPalette.primary,
                          ),
                        ),
                        const Expanded(
                          child: Text(
                            'Verify Email',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: _VerifyEmailPalette.primary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 62),
                      ],
                    ),
                  ),
                  const Divider(
                    height: 1,
                    thickness: 1,
                    color: _VerifyEmailPalette.divider,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                    child: Column(
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 22,
                            vertical: 28,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x12000000),
                                blurRadius: 20,
                                offset: Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Container(
                                width: 62,
                                height: 62,
                                decoration: const BoxDecoration(
                                  color: _VerifyEmailPalette.iconBackground,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.mark_email_unread_outlined,
                                  size: 30,
                                  color: _VerifyEmailPalette.primary,
                                ),
                              ),
                              const SizedBox(height: 20),
                              const Text(
                                'Verification Pending',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: _VerifyEmailPalette.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                widget.email.isEmpty
                                    ? "We've sent a verification link to your student email. Please check your inbox to activate your account."
                                    : "We've sent a verification link to ${widget.email}. Please check your inbox to activate your account.",
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 14,
                                  height: 1.45,
                                  color: _VerifyEmailPalette.textMuted,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 22),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: _VerifyEmailPalette.infoCard,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: _VerifyEmailPalette.infoBorder,
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 30,
                                height: 30,
                                decoration: const BoxDecoration(
                                  color: _VerifyEmailPalette.iconBackground,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.verified_user_outlined,
                                  size: 18,
                                  color: _VerifyEmailPalette.primary,
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Why verify your email?',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w800,
                                        color: _VerifyEmailPalette.textPrimary,
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      'Verification helps unlock trusted account capabilities like RSVPing to exclusive events and receiving priority notifications.',
                                      style: TextStyle(
                                        fontSize: 13.5,
                                        height: 1.45,
                                        color: _VerifyEmailPalette.textMuted,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton.icon(
                            onPressed:
                                _isResending ? null : _handleResendVerification,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _VerifyEmailPalette.primary,
                              foregroundColor: Colors.white,
                              elevation: 8,
                              shadowColor: _VerifyEmailPalette.primary
                                  .withValues(alpha: 0.35),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            icon: _isResending
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.1,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Icon(Icons.send_outlined, size: 18),
                            label: Text(
                              _isResending
                                  ? 'Sending...'
                                  : 'Resend Verification Email',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        Text(
                          helperText,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 13,
                            height: 1.45,
                            color: _VerifyEmailPalette.textMuted,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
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

class _VerifyEmailPalette {
  static const Color pageBackground = Color(0xFFF8F6FC);
  static const Color primary = Color(0xFF002F8F);
  static const Color textPrimary = Color(0xFF1E2430);
  static const Color textMuted = Color(0xFF646B78);
  static const Color divider = Color(0xFFEDEEF4);
  static const Color iconBackground = Color(0xFFE5E9FF);
  static const Color infoCard = Color(0xFFF7F7FD);
  static const Color infoBorder = Color(0xFFDDE1F0);
}

String _formatTime(DateTime value) {
  final hour = value.hour % 12 == 0 ? 12 : value.hour % 12;
  final minute = value.minute.toString().padLeft(2, '0');
  final period = value.hour >= 12 ? 'PM' : 'AM';

  return '$hour:$minute $period';
}
