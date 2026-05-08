import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radii.dart';
import '../../core/theme/app_spacing.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _passwordVisible = false;
  bool _submitted = false;

  @override
  void initState() {
    super.initState();
    _emailController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  bool get _emailHasError =>
      _submitted && _validateEmail(_emailController.text) != null;

  String? _validateName(String? v) {
    if (v == null || v.trim().isEmpty) return 'Please enter your full name';
    return null;
  }

  String? _validateEmail(String? v) {
    if (v == null || v.trim().isEmpty) return 'Please enter your university email';
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(v.trim())) {
      return 'Please use a valid university email address';
    }
    const generic = ['gmail.com', 'yahoo.com', 'hotmail.com', 'outlook.com'];
    if (generic.contains(v.trim().split('@').last.toLowerCase())) {
      return 'Please use a valid university email address';
    }
    return null;
  }

  String? _validatePassword(String? v) {
    if (v == null || v.isEmpty) return 'Please enter a password';
    if (v.length < 8) return 'Password must be at least 8 characters';
    return null;
  }

  String? _validateConfirm(String? v) {
    if (v == null || v.isEmpty) return 'Please confirm your password';
    if (v != _passwordController.text) return 'Passwords do not match';
    return null;
  }

  void _submit() {
    setState(() => _submitted = true);
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacementNamed(context, AppRoutes.verifyEmail);
    }
  }

  InputDecoration _fieldDecoration({
    required String hint,
    required IconData prefixIcon,
    bool hasError = false,
    bool showErrorSuffix = false,
    Widget? suffixIcon,
  }) {
    final borderColor = hasError ? AppColors.criticalRed : AppColors.outlineVariant;
    return InputDecoration(
      hintText: hint,
      hintStyle: GoogleFonts.lexend(fontSize: 16, color: AppColors.outline),
      prefixIcon: Icon(
        prefixIcon,
        color: hasError ? AppColors.criticalRed : AppColors.outline,
      ),
      suffixIcon: (hasError && showErrorSuffix)
          ? const Icon(Icons.error, color: AppColors.criticalRed)
          : suffixIcon,
      filled: true,
      fillColor: hasError
          ? AppColors.errorContainer.withValues(alpha: 0.2)
          : AppColors.cardWhite,
      contentPadding: const EdgeInsets.symmetric(
        vertical: AppSpacing.md,
        horizontal: AppSpacing.md,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadii.card),
        borderSide: BorderSide(color: borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadii.card),
        borderSide: BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadii.card),
        borderSide: BorderSide(
          color: hasError ? AppColors.criticalRed : AppColors.logisticsNavy,
          width: 1,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadii.card),
        borderSide: const BorderSide(color: AppColors.criticalRed),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadii.card),
        borderSide: const BorderSide(color: AppColors.criticalRed, width: 2),
      ),
      errorStyle: GoogleFonts.lexend(
        fontSize: 14,
        color: AppColors.criticalRed,
      ),
    );
  }

  Widget _label(String text, {bool hasError = false}) {
    return Padding(
      padding: const EdgeInsets.only(left: AppSpacing.sm),
      child: Text(
        text,
        style: GoogleFonts.lexend(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: hasError ? AppColors.criticalRed : AppColors.onSurface,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.cardWhite,
        elevation: 0,
        scrolledUnderElevation: 4,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.black.withValues(alpha: 0.1),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: AppColors.logisticsNavy,
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Create Account',
          style: GoogleFonts.splineSans(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.24,
            color: AppColors.logisticsNavy,
          ),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppColors.softBorder),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.page,
            AppSpacing.lg,
            AppSpacing.page,
            AppSpacing.xl,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ── Intro ────────────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                  child: Text(
                    'Join your campus community to never miss an event.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.lexend(
                      fontSize: 16,
                      height: 1.5,
                      color: AppColors.mutedOperationalInk,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),

                // ── Form ─────────────────────────────────────────────────
                Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Full Name
                      _label('Full Name'),
                      const SizedBox(height: AppSpacing.xs),
                      TextFormField(
                        controller: _nameController,
                        textCapitalization: TextCapitalization.words,
                        autovalidateMode: _submitted
                            ? AutovalidateMode.onUserInteraction
                            : AutovalidateMode.disabled,
                        validator: _validateName,
                        style: GoogleFonts.lexend(
                          fontSize: 16,
                          color: AppColors.onSurface,
                        ),
                        decoration: _fieldDecoration(
                          hint: 'John Doe',
                          prefixIcon: Icons.person,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),

                      // University Email
                      _label('University Email', hasError: _emailHasError),
                      const SizedBox(height: AppSpacing.xs),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        autovalidateMode: _submitted
                            ? AutovalidateMode.onUserInteraction
                            : AutovalidateMode.disabled,
                        validator: _validateEmail,
                        style: GoogleFonts.lexend(
                          fontSize: 16,
                          color: AppColors.onSurface,
                        ),
                        decoration: _fieldDecoration(
                          hint: 'student@university.edu',
                          prefixIcon: Icons.mail,
                          hasError: _emailHasError,
                          showErrorSuffix: true,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),

                      // Password
                      _label('Password'),
                      const SizedBox(height: AppSpacing.xs),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: !_passwordVisible,
                        autovalidateMode: _submitted
                            ? AutovalidateMode.onUserInteraction
                            : AutovalidateMode.disabled,
                        validator: _validatePassword,
                        style: GoogleFonts.lexend(
                          fontSize: 16,
                          color: AppColors.onSurface,
                        ),
                        decoration: _fieldDecoration(
                          hint: '••••••••',
                          prefixIcon: Icons.lock,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _passwordVisible
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: AppColors.outline,
                            ),
                            onPressed: () => setState(
                              () => _passwordVisible = !_passwordVisible,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),

                      // Confirm Password
                      _label('Confirm Password'),
                      const SizedBox(height: AppSpacing.xs),
                      TextFormField(
                        controller: _confirmController,
                        obscureText: true,
                        autovalidateMode: _submitted
                            ? AutovalidateMode.onUserInteraction
                            : AutovalidateMode.disabled,
                        validator: _validateConfirm,
                        style: GoogleFonts.lexend(
                          fontSize: 16,
                          color: AppColors.onSurface,
                        ),
                        decoration: _fieldDecoration(
                          hint: '••••••••',
                          prefixIcon: Icons.lock_reset,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm + AppSpacing.md),

                      // Create Account button
                      ElevatedButton(
                        onPressed: _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.logisticsNavy,
                          foregroundColor: AppColors.cardWhite,
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.md,
                          ),
                          shape: const StadiumBorder(),
                          elevation: 8,
                          shadowColor: const Color(0x2600236F),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Create Account',
                              style: GoogleFonts.lexend(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            const Icon(Icons.arrow_forward, size: 18),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.sm + AppSpacing.md),

                // ── Footer note ──────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
                  child: Text(
                    'We will send you a verification link to your email after you sign up.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.lexend(
                      fontSize: 14,
                      height: 1.43,
                      color: AppColors.mutedOperationalInk,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
