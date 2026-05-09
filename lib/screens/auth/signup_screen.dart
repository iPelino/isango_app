import 'package:flutter/material.dart';

typedef SignupSubmitCallback = Future<void> Function(
  String fullName,
  String email,
  String password,
);

class SignupScreen extends StatefulWidget {
  const SignupScreen({
    super.key,
    this.onCreateAccount,
    this.onBackTap,
  });

  final SignupSubmitCallback? onCreateAccount;
  final VoidCallback? onBackTap;

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _nameHasInteracted = false;
  bool _emailHasInteracted = false;
  bool _passwordHasInteracted = false;
  bool _confirmPasswordHasInteracted = false;
  bool _hasSubmitted = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isSubmitting = false;

  String? get _nameError {
    if (!_nameHasInteracted && !_hasSubmitted) {
      return null;
    }

    if (_nameController.text.trim().isEmpty) {
      return 'Please enter your full name';
    }

    return null;
  }

  String? get _emailError {
    if (!_emailHasInteracted && !_hasSubmitted) {
      return null;
    }

    final value = _emailController.text.trim().toLowerCase();
    if (value.isEmpty) {
      return 'Please enter your university email';
    }
    if (!_isUniversityEmail(value)) {
      return 'Please use a valid university email address';
    }
    return null;
  }

  String? get _passwordError {
    if (!_passwordHasInteracted && !_hasSubmitted) {
      return null;
    }

    final value = _passwordController.text;
    if (value.isEmpty) {
      return 'Please enter a password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }

    return null;
  }

  String? get _confirmPasswordError {
    if (!_confirmPasswordHasInteracted && !_hasSubmitted) {
      return null;
    }

    final value = _confirmPasswordController.text;
    if (value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != _passwordController.text) {
      return 'Passwords do not match';
    }

    return null;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleCreateAccount() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _hasSubmitted = true;
      _nameHasInteracted = true;
      _emailHasInteracted = true;
      _passwordHasInteracted = true;
      _confirmPasswordHasInteracted = true;
    });

    if (_nameError != null ||
        _emailError != null ||
        _passwordError != null ||
        _confirmPasswordError != null ||
        widget.onCreateAccount == null) {
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      await widget.onCreateAccount!(
        _nameController.text.trim(),
        _emailController.text.trim(),
        _passwordController.text,
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  void _handleBackTap() {
    if (widget.onBackTap != null) {
      widget.onBackTap!();
    } else {
      Navigator.maybePop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _AuthPalette.pageBackground,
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
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Positioned(
                          left: 14,
                          child: IconButton(
                            onPressed: _handleBackTap,
                            icon: const Icon(
                              Icons.arrow_back,
                              size: 24,
                              color: _AuthPalette.primary,
                            ),
                          ),
                        ),
                        const Text(
                          'Create Account',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: _AuthPalette.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(
                    height: 1,
                    thickness: 1,
                    color: _AuthPalette.divider,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                    child: Column(
                      children: [
                        const Text(
                          'Join your campus community to never\nmiss an event.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            height: 1.35,
                            color: _AuthPalette.textMuted,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 28),
                        _AuthTextField(
                          label: 'Full Name',
                          controller: _nameController,
                          hintText: 'Ndinayo',
                          prefixIcon: Icons.person_outline,
                          errorText: _nameError,
                          onChanged: (_) {
                            setState(() {
                              _nameHasInteracted = true;
                            });
                          },
                        ),
                        const SizedBox(height: 18),
                        _AuthTextField(
                          label: 'University Email',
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
                        const SizedBox(height: 18),
                        _AuthTextField(
                          label: 'Password',
                          controller: _passwordController,
                          hintText: '********',
                          prefixIcon: Icons.lock_outline,
                          errorText: _passwordError,
                          obscureText: _obscurePassword,
                          showVisibilityToggle: true,
                          onToggleVisibility: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                          onChanged: (_) {
                            setState(() {
                              _passwordHasInteracted = true;
                            });
                          },
                        ),
                        const SizedBox(height: 18),
                        _AuthTextField(
                          label: 'Confirm Password',
                          controller: _confirmPasswordController,
                          hintText: '********',
                          prefixIcon: Icons.lock_clock_outlined,
                          errorText: _confirmPasswordError,
                          obscureText: _obscureConfirmPassword,
                          showVisibilityToggle: false,
                          onToggleVisibility: () {
                            setState(() {
                              _obscureConfirmPassword =
                                  !_obscureConfirmPassword;
                            });
                          },
                          onChanged: (_) {
                            setState(() {
                              _confirmPasswordHasInteracted = true;
                            });
                          },
                        ),
                        const SizedBox(height: 28),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed:
                                _isSubmitting ? null : _handleCreateAccount,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _AuthPalette.primary,
                              foregroundColor: Colors.white,
                              elevation: 8,
                              shadowColor: _AuthPalette.primary.withValues(
                                alpha: 0.35,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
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
                                : const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        'Create Account',
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      Icon(
                                        Icons.arrow_forward,
                                        size: 16,
                                      ),
                                    ],
                                  ),
                          ),
                        ),
                        const SizedBox(height: 36),
                        const Text(
                          'We will send you a verification link to\nyour email after you sign up.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.35,
                            color: _AuthPalette.textMuted,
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

  @override
  Widget build(BuildContext context) {
    final hasError = errorText != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w800,
            color: hasError ? _AuthPalette.error : _AuthPalette.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 58,
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            obscureText: obscureText,
            obscuringCharacter: '*',
            onChanged: onChanged,
            style: const TextStyle(
              fontSize: 15,
              color: _AuthPalette.textPrimary,
              fontWeight: FontWeight.w700,
            ),
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: const TextStyle(
                fontSize: 15,
                color: _AuthPalette.textSoft,
                fontWeight: FontWeight.w700,
              ),
              filled: true,
              fillColor:
                  hasError ? _AuthPalette.errorFill : Colors.white,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 0, vertical: 18),
              prefixIcon: Icon(
                prefixIcon,
                size: 22,
                color: hasError ? _AuthPalette.error : _AuthPalette.icon,
              ),
              suffixIcon: hasError
                  ? const Icon(
                      Icons.error_outline,
                      size: 22,
                      color: _AuthPalette.error,
                    )
                  : showVisibilityToggle
                      ? IconButton(
                          onPressed: onToggleVisibility,
                          icon: Icon(
                            obscureText
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            size: 22,
                            color: _AuthPalette.icon,
                          ),
                        )
                      : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(13),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(13),
                borderSide: BorderSide(
                  color: hasError
                      ? _AuthPalette.error
                      : _AuthPalette.border,
                  width: 1.5,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(13),
                borderSide: BorderSide(
                  color: hasError
                      ? _AuthPalette.error
                      : _AuthPalette.primary,
                  width: 1.6,
                ),
              ),
            ),
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: 7),
          Text(
            errorText!,
            style: const TextStyle(
              fontSize: 12,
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
  static const Color divider = Color(0xFFEDEEF4);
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
