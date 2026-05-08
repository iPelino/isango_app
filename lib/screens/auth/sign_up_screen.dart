import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:isango_app/core/constants/app_routes.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';
import 'package:isango_app/services/auth_service.dart';
import 'package:isango_app/widgets/isango_logo.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _isLoading = false;
  String? _submitError;

  @override
  void initState() {
    super.initState();
    _passwordCtrl.addListener(() => setState(() {}));
  }

  Future<void> _onCreateAccountPressed() async {
    setState(() => _submitError = null);
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    try {
      final error = await AuthService.signUp(
        name: _nameCtrl.text,
        email: _emailCtrl.text,
        password: _passwordCtrl.text,
      );
      if (!mounted) return;
      if (error != null) {
        setState(() => _submitError = error);
      } else {
        Navigator.pushReplacementNamed(context, AppRoutes.home);
      }
    } catch (e) {
      if (mounted) setState(() => _submitError = 'Something went wrong. Please try again.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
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
        toolbarHeight: 44,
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
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(child: Transform.scale(scale: 0.8, child: const IsangoLogo())),
                    const SizedBox(height: 12),
                    Text('Create Account',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.headline),
                    const SizedBox(height: 4),
                    Text(
                      'Join the UR community — one step to campus events',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyMuted.copyWith(fontSize: 13),
                    ),
                    const SizedBox(height: 14),

                    // ── Error banner ──────────────────────────────────────
                    if (_submitError != null) ...[
                      _ErrorBanner(
                        key: const Key('submitErrorBanner'),
                        message: _submitError!,
                      ),
                      const SizedBox(height: 12),
                    ],

                    // ── Full Name ─────────────────────────────────────────
                    _FieldLabel('Full Name'),
                    const SizedBox(height: 6),
                    TextFormField(
                      key: const Key('nameField'),
                      controller: _nameCtrl,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        hintText: 'Enter your full name',
                        prefixIcon: Icon(Icons.person_outline_rounded,
                            size: 20, color: AppColors.mutedOperationalInk),
                      ),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return 'Full name is required';
                        if (v.trim().length < 2) return 'Name is too short';
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),

                    // ── University Email ──────────────────────────────────
                    _FieldLabel('University Email'),
                    const SizedBox(height: 6),
                    TextFormField(
                      key: const Key('emailField'),
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        hintText: 'name_id@stud.ur.ac.rw',
                        prefixIcon: Icon(Icons.alternate_email_rounded,
                            size: 20, color: AppColors.mutedOperationalInk),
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
                    const SizedBox(height: 12),

                    // ── Password ──────────────────────────────────────────
                    _FieldLabel('Password'),
                    const SizedBox(height: 6),
                    TextFormField(
                      key: const Key('passwordField'),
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
                          onPressed: () =>
                              setState(() => _obscurePassword = !_obscurePassword),
                        ),
                      ),
                      validator: _validatePassword,
                    ),
                    const SizedBox(height: 6),

                    // ── Live password strength bar ────────────────────────
                    _PasswordStrengthBar(password: _passwordCtrl.text),
                    const SizedBox(height: 12),

                    // ── Confirm Password ──────────────────────────────────
                    _FieldLabel('Confirm Password'),
                    const SizedBox(height: 6),
                    TextFormField(
                      key: const Key('confirmPasswordField'),
                      controller: _confirmCtrl,
                      obscureText: _obscureConfirm,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _onCreateAccountPressed(),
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
                        if (v == null || v.isEmpty) return 'Please confirm your password';
                        if (v != _passwordCtrl.text) return 'Passwords do not match';
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // ── Create Account CTA ────────────────────────────────
                    SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        key: const Key('createAccountBtn'),
                        onPressed: _isLoading ? null : _onCreateAccountPressed,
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
                                'Create Account',
                                style: GoogleFonts.inter(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white),
                              ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // ── Sign In link ──────────────────────────────────────
                    Center(
                      child: RichText(
                        text: TextSpan(
                          style: AppTextStyles.bodyMuted,
                          children: [
                            const TextSpan(text: 'Already have an account? '),
                            WidgetSpan(
                              alignment: PlaceholderAlignment.middle,
                              child: GestureDetector(
                                key: const Key('signInLink'),
                                onTap: () => Navigator.pushReplacementNamed(
                                    context, AppRoutes.login),
                                child: Text(
                                  'Sign In',
                                  style: AppTextStyles.bodyMuted.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.logisticsNavy,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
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

// ── Password strength bar ──────────────────────────────────────────────────────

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
        const SizedBox(height: 4),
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
  const _ErrorBanner({super.key, required this.message});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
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
