import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:isango_app/services/auth_service.dart';
import 'package:isango_app/core/constants/app_routes.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';
import 'package:isango_app/core/utils/validators.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _isLoading = false;
  String? _nameError;
  String? _emailError;
  String? _passwordError;
  String? _confirmPasswordError;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleSignup() async {
    // Validate all inputs
    final nameError = Validators.validateFullName(_nameController.text.trim());
    final emailError = Validators.validateUniversityEmail(_emailController.text.trim());
    final passwordError = Validators.validateStrongPassword(_passwordController.text);
    final confirmPasswordError = Validators.validatePasswordMatch(
      _passwordController.text,
      _confirmPasswordController.text,
    );

    setState(() {
      _nameError = nameError;
      _emailError = emailError;
      _passwordError = passwordError;
      _confirmPasswordError = confirmPasswordError;
    });

    // If any validation failed, don't proceed
    if (nameError != null || emailError != null || passwordError != null || confirmPasswordError != null) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final authService = context.read<AuthService>();
      await authService.signup(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
        confirmPassword: _confirmPasswordController.text,
      );

      if (mounted) {
        Navigator.of(context).pushReplacementNamed(AppRoutes.verifyEmail);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString().replaceAll('Exception: ', '')),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceContainerLowest,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
          color: AppColors.primaryContainer,
        ),
        title: Text(
          'Create Account',
          style: AppTextStyles.headlineMedium.copyWith(
            color: AppColors.primaryContainer,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.01 * 24,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Intro Note
              Center(
                child: Text(
                  'Join your campus community to never miss an event.',
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 24),

              // Full Name Field
              Text(
                'Full Name',
                style: AppTextStyles.labelBold.copyWith(
                  color: AppColors.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _nameController,
                enabled: !_isLoading,
                onChanged: (_) {
                  if (_nameError != null) {
                    setState(() {
                      _nameError = null;
                    });
                  }
                },
                decoration: InputDecoration(
                  hintText: 'John Doe',
                  prefixIcon: const Icon(Icons.person_outlined),
                  prefixIconColor: _nameError != null
                      ? AppColors.error
                      : AppColors.outline,
                  suffixIcon: _nameError != null
                      ? const Icon(Icons.error_outlined)
                      : null,
                  suffixIconColor: AppColors.error,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(
                      color: _nameError != null
                          ? AppColors.error
                          : AppColors.outlineVariant,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(
                      color: _nameError != null
                          ? AppColors.error
                          : AppColors.outlineVariant,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(
                      color: _nameError != null
                          ? AppColors.error
                          : AppColors.primaryContainer,
                      width: 2,
                    ),
                  ),
                  filled: true,
                  fillColor: _nameError != null
                      ? AppColors.error.withOpacity(0.05)
                      : AppColors.surfaceContainerLowest,
                ),
              ),
              if (_nameError != null) ...[
                const SizedBox(height: 8),
                Text(
                  _nameError!,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.error,
                  ),
                ),
              ],
              const SizedBox(height: 16),

              // Email Field (Error State Support)
              Text(
                'University Email',
                style: AppTextStyles.labelBold.copyWith(
                  color: _emailError != null
                      ? AppColors.error
                      : AppColors.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                enabled: !_isLoading,
                onChanged: (_) {
                  if (_emailError != null) {
                    setState(() {
                      _emailError = null;
                    });
                  }
                },
                decoration: InputDecoration(
                  hintText: 'student@university.edu',
                  prefixIcon: const Icon(Icons.mail_outlined),
                  prefixIconColor: _emailError != null
                      ? AppColors.error
                      : AppColors.outline,
                  suffixIcon: _emailError != null
                      ? const Icon(Icons.error_outlined)
                      : null,
                  suffixIconColor: AppColors.error,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(
                      color: _emailError != null
                          ? AppColors.error
                          : AppColors.outlineVariant,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(
                      color: _emailError != null
                          ? AppColors.error
                          : AppColors.outlineVariant,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(
                      color: _emailError != null
                          ? AppColors.error
                          : AppColors.primaryContainer,
                      width: 2,
                    ),
                  ),
                  filled: true,
                  fillColor: _emailError != null
                      ? AppColors.error.withOpacity(0.05)
                      : AppColors.surfaceContainerLowest,
                ),
              ),
              if (_emailError != null) ...[
                const SizedBox(height: 8),
                Text(
                  _emailError!,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.error,
                  ),
                ),
              ],
              const SizedBox(height: 16),

              // Password Field
              Text(
                'Password',
                style: AppTextStyles.labelBold.copyWith(
                  color: AppColors.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _passwordController,
                obscureText: !_isPasswordVisible,
                enabled: !_isLoading,
                onChanged: (_) {
                  if (_passwordError != null) {
                    setState(() {
                      _passwordError = null;
                    });
                  }
                },
                decoration: InputDecoration(
                  hintText: '••••••••',
                  prefixIcon: const Icon(Icons.lock_outlined),
                  prefixIconColor: _passwordError != null
                      ? AppColors.error
                      : AppColors.outline,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    color: AppColors.outline,
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(
                      color: _passwordError != null
                          ? AppColors.error
                          : AppColors.outlineVariant,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(
                      color: _passwordError != null
                          ? AppColors.error
                          : AppColors.outlineVariant,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(
                      color: _passwordError != null
                          ? AppColors.error
                          : AppColors.primaryContainer,
                      width: 2,
                    ),
                  ),
                  filled: true,
                  fillColor: _passwordError != null
                      ? AppColors.error.withOpacity(0.05)
                      : AppColors.surfaceContainerLowest,
                ),
              ),
              if (_passwordController.text.isNotEmpty && _passwordError == null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: LinearProgressIndicator(
                              value: Validators.getPasswordStrength(_passwordController.text) / 4,
                              minHeight: 4,
                              borderRadius: BorderRadius.circular(2),
                              backgroundColor: AppColors.surfaceContainerHigh,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Color(
                                  Validators.getPasswordStrengthColor(
                                    _passwordController.text,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            Validators.getPasswordStrengthLabel(
                              _passwordController.text,
                            ),
                            style: AppTextStyles.labelBold.copyWith(
                              color: Color(
                                Validators.getPasswordStrengthColor(
                                  _passwordController.text,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              if (_passwordError != null) ...[
                const SizedBox(height: 8),
                Text(
                  _passwordError!,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.error,
                  ),
                ),
              ],
              const SizedBox(height: 16),

              // Confirm Password Field
              Text(
                'Confirm Password',
                style: AppTextStyles.labelBold.copyWith(
                  color: AppColors.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _confirmPasswordController,
                obscureText: !_isConfirmPasswordVisible,
                enabled: !_isLoading,
                onChanged: (_) {
                  if (_confirmPasswordError != null) {
                    setState(() {
                      _confirmPasswordError = null;
                    });
                  }
                },
                decoration: InputDecoration(
                  hintText: '••••••••',
                  prefixIcon: const Icon(Icons.lock_reset_outlined),
                  prefixIconColor: _confirmPasswordError != null
                      ? AppColors.error
                      : AppColors.outline,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isConfirmPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    color: AppColors.outline,
                    onPressed: () {
                      setState(() {
                        _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                      });
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(
                      color: _confirmPasswordError != null
                          ? AppColors.error
                          : AppColors.outlineVariant,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(
                      color: _confirmPasswordError != null
                          ? AppColors.error
                          : AppColors.outlineVariant,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(
                      color: _confirmPasswordError != null
                          ? AppColors.error
                          : AppColors.primaryContainer,
                      width: 2,
                    ),
                  ),
                  filled: true,
                  fillColor: _confirmPasswordError != null
                      ? AppColors.error.withOpacity(0.05)
                      : AppColors.surfaceContainerLowest,
                ),
              ),
              if (_confirmPasswordError != null) ...[
                const SizedBox(height: 8),
                Text(
                  _confirmPasswordError!,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.error,
                  ),
                ),
              ],
              const SizedBox(height: 16),

              // Create Account Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _handleSignup,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryContainer,
                    disabledBackgroundColor: AppColors.surfaceContainerHigh,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    elevation: 0,
                    shadowColor: AppColors.primaryContainer.withOpacity(0.15),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppColors.onPrimary,
                            ),
                          ),
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Create Account',
                              style: AppTextStyles.labelBold.copyWith(
                                color: AppColors.onPrimary,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.arrow_forward,
                              color: AppColors.onPrimary,
                              size: 18,
                            ),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 16),

              // Footer Note
              Center(
                child: Text(
                  'We will send you a verification link to your email after you sign up.',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

