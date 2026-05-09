import 'package:flutter/material.dart';

typedef LoginSubmitCallback = Future<void> Function(
  String email,
  String password,
);

class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    this.onSignIn,
    this.onForgotPasswordTap,
    this.onSignUpTap,
  });

  final LoginSubmitCallback? onSignIn;
  final VoidCallback? onForgotPasswordTap;
  final VoidCallback? onSignUpTap;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _emailHasInteracted = false;
  bool _obscurePassword = true;
  bool _isSubmitting = false;

  String? get _emailError {
    if (!_emailHasInteracted) {
      return null;
    }

    final value = _emailController.text.trim().toLowerCase();
    if (value.isEmpty) {
      return null;
    }
    if (!_isUniversityEmail(value)) {
      return 'Please enter a valid university email address';
    }
    return null;
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleSignIn() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _emailHasInteracted = true;
    });

    if (_emailController.text.trim().isEmpty ||
        _passwordController.text.isEmpty ||
        _emailError != null ||
        widget.onSignIn == null) {
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      await widget.onSignIn!(
        _emailController.text.trim(),
        _passwordController.text,
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _AuthPalette.pageBackground,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 345),
              child: Container(
                padding: const EdgeInsets.fromLTRB(24, 30, 24, 24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(13),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x18000000),
                      blurRadius: 22,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Isango',
                      style: TextStyle(
                        fontSize: 29,
                        fontWeight: FontWeight.w900,
                        color: _AuthPalette.primary,
                        letterSpacing: -1,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Welcome back!',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: _AuthPalette.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Sign in to access your personalized campus\nevents feed.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.35,
                        color: _AuthPalette.textMuted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Signing in gives you access to your saved events,\nRSVPs, and reminders.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11.5,
                        height: 1.35,
                        color: _AuthPalette.textMuted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 28),
                    _AuthTextField(
                      label: 'Email Address',
                      controller: _emailController,
                      hintText: 'student@university.edu',
                      prefixIcon: Icons.mail_outline,
                      errorText: _emailError,
                      keyboardType: TextInputType.emailAddress,
                      onChanged: (_) {
                        setState(() {
                          _emailHasInteracted = true;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    _AuthTextField(
                      label: 'Password',
                      controller: _passwordController,
                      hintText: '********',
                      prefixIcon: Icons.lock_outline,
                      obscureText: _obscurePassword,
                      showVisibilityToggle: true,
                      trailingLabel: 'Forgot Password?',
                      onTrailingTap: widget.onForgotPasswordTap,
                      onToggleVisibility: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _isSubmitting ? null : _handleSignIn,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _AuthPalette.primary,
                          foregroundColor: Colors.white,
                          elevation: 8,
                          shadowColor: _AuthPalette.primary.withValues(
                            alpha: 0.35,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        child: _isSubmitting
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text(
                                'Sign In',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 25),
                    Wrap(
                      alignment: WrapAlignment.center,
                      children: [
                        const Text(
                          "Don't have an account? ",
                          style: TextStyle(
                            fontSize: 12.5,
                            color: _AuthPalette.textMuted,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        GestureDetector(
                          onTap: widget.onSignUpTap,
                          child: const Text(
                            'Sign Up',
                            style: TextStyle(
                              fontSize: 12.5,
                              color: _AuthPalette.primary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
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

class _AuthTextField extends StatelessWidget {
  const _AuthTextField({
    required this.label,
    required this.controller,
    required this.hintText,
    required this.prefixIcon,
    required this.onChanged,
    this.errorText,
    this.keyboardType,
    this.obscureText = false,
    this.showVisibilityToggle = false,
    this.onToggleVisibility,
    this.trailingLabel,
    this.onTrailingTap,
  });

  final String label;
  final TextEditingController controller;
  final String hintText;
  final IconData prefixIcon;
  final ValueChanged<String> onChanged;
  final String? errorText;
  final TextInputType? keyboardType;
  final bool obscureText;
  final bool showVisibilityToggle;
  final VoidCallback? onToggleVisibility;
  final String? trailingLabel;
  final VoidCallback? onTrailingTap;

  @override
  Widget build(BuildContext context) {
    final hasError = errorText != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  color: hasError ? _AuthPalette.error : _AuthPalette.textPrimary,
                ),
              ),
            ),
            if (trailingLabel != null)
              GestureDetector(
                onTap: onTrailingTap,
                child: Text(
                  trailingLabel!,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: _AuthPalette.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 7),
        SizedBox(
          height: 48,
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            obscureText: obscureText,
            obscuringCharacter: '*',
            onChanged: onChanged,
            style: const TextStyle(
              fontSize: 13,
              color: _AuthPalette.textPrimary,
              fontWeight: FontWeight.w700,
            ),
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: const TextStyle(
                fontSize: 13,
                color: _AuthPalette.textSoft,
                fontWeight: FontWeight.w700,
              ),
              filled: true,
              fillColor: hasError ? _AuthPalette.errorFill : Colors.white,
              contentPadding: EdgeInsets.zero,
              prefixIcon: Icon(
                prefixIcon,
                size: 19,
                color: hasError ? _AuthPalette.error : _AuthPalette.icon,
              ),
              suffixIcon: hasError
                  ? const Icon(
                      Icons.error_outline,
                      size: 20,
                      color: _AuthPalette.error,
                    )
                  : showVisibilityToggle
                      ? IconButton(
                          onPressed: onToggleVisibility,
                          icon: Icon(
                            obscureText
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            size: 20,
                            color: _AuthPalette.icon,
                          ),
                        )
                      : null,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(
                  color: hasError ? _AuthPalette.error : _AuthPalette.border,
                  width: 1.4,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(
                  color: hasError ? _AuthPalette.error : _AuthPalette.primary,
                  width: 1.5,
                ),
              ),
            ),
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: 6),
          Text(
            errorText!,
            style: const TextStyle(
              fontSize: 11.5,
              color: _AuthPalette.error,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ],
    );
  }
}

class _AuthPalette {
  static const Color pageBackground = Color(0xFFF8F6FC);
  static const Color primary = Color(0xFF002F8F);
  static const Color textPrimary = Color(0xFF1E2430);
  static const Color textMuted = Color(0xFF646B78);
  static const Color textSoft = Color(0xFF8E95A3);
  static const Color border = Color(0xFFD8DDE8);
  static const Color icon = Color(0xFF9AA2B2);
  static const Color error = Color(0xFFFF4D58);
  static const Color errorFill = Color(0xFFFFF5F6);
}

bool _isUniversityEmail(String email) {
  final emailPattern = RegExp(
    r'^[a-z0-9._%+\-]+@[a-z0-9.\-]+\.[a-z]{2,}$',
  );

  if (!emailPattern.hasMatch(email)) return false;

  final domain = email.split('@').last;

  const blockedDomains = {
    'gmail.com',
    'googlemail.com',
    'hotmail.com',
    'icloud.com',
    'live.com',
    'outlook.com',
    'proton.me',
    'protonmail.com',
    'yahoo.com',
    'ymail.com',
  };

  return !blockedDomains.contains(domain);
}
