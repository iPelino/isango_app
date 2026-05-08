import 'package:flutter/material.dart';
import 'package:isango_app/core/constants/app_routes.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_spacing.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';
import 'package:isango_app/widgets/auth/auth_button.dart';
import 'package:isango_app/widgets/auth/auth_text_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  String? _fullNameError;
  String? _emailError;
  String? _passwordError;
  String? _confirmPasswordError;
  bool _isLoading = false;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _validateAndSignUp() {
    setState(() {
      _fullNameError = null;
      _emailError = null;
      _passwordError = null;
      _confirmPasswordError = null;
    });

    bool isValid = true;

    // Full Name validation
    if (_fullNameController.text.isEmpty) {
      setState(() => _fullNameError = 'Full name is required');
      isValid = false;
    } else if (_fullNameController.text.length < 2) {
      setState(() => _fullNameError = 'Please enter a valid name');
      isValid = false;
    }

    // Email validation
    if (_emailController.text.isEmpty) {
      setState(() => _emailError = 'University email is required');
      isValid = false;
    } else if (!_isValidEmail(_emailController.text)) {
      setState(() => _emailError = 'Please use a valid university email address');
      isValid = false;
    }

    // Password validation
    if (_passwordController.text.isEmpty) {
      setState(() => _passwordError = 'Password is required');
      isValid = false;
    } else if (_passwordController.text.length < 8) {
      setState(() => _passwordError = 'Password must be at least 8 characters');
      isValid = false;
    }

    // Confirm Password validation
    if (_confirmPasswordController.text.isEmpty) {
      setState(() => _confirmPasswordError = 'Please confirm your password');
      isValid = false;
    } else if (_confirmPasswordController.text != _passwordController.text) {
      setState(() => _confirmPasswordError = 'Passwords do not match');
      isValid = false;
    }

    if (isValid) {
      _performSignUp();
    }
  }

  bool _isValidEmail(String email) {
    // Simple email validation - checks for basic university email pattern
    return email.contains('@') && email.contains('.');
  }

  void _performSignUp() async {
    setState(() => _isLoading = true);

    // Simulate network request
    await Future.delayed(const Duration(milliseconds: 1000));

    setState(() => _isLoading = false);

    if (mounted) {
      // Navigate to email verification screen
      Navigator.of(context).pushReplacementNamed(AppRoutes.verifyEmail);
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
        title: const Text('Create Account'),
        titleTextStyle: AppTextStyles.headline,
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.page,
              vertical: AppSpacing.lg,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                children: [
                  // Intro Note
                  Text(
                    'Join your campus community to never miss an event.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.mutedOperationalInk,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Registration Form
                  Column(
                    children: [
                      // Full Name
                      AuthTextField(
                        label: 'Full Name',
                        hint: 'John Doe',
                        icon: 'person',
                        errorText: _fullNameError,
                        controller: _fullNameController,
                        onChanged: (_) {
                          if (_fullNameError != null) {
                            setState(() => _fullNameError = null);
                          }
                        },
                      ),
                      const SizedBox(height: AppSpacing.md),

                      // University Email
                      AuthTextField(
                        label: 'University Email',
                        hint: 'student@university.edu',
                        icon: 'email',
                        keyboardType: TextInputType.emailAddress,
                        errorText: _emailError,
                        controller: _emailController,
                        onChanged: (_) {
                          if (_emailError != null) {
                            setState(() => _emailError = null);
                          }
                        },
                      ),
                      const SizedBox(height: AppSpacing.md),

                      // Password
                      AuthTextField(
                        label: 'Password',
                        hint: '••••••••',
                        icon: 'lock',
                        obscureText: true,
                        errorText: _passwordError,
                        controller: _passwordController,
                        onChanged: (_) {
                          if (_passwordError != null) {
                            setState(() => _passwordError = null);
                          }
                        },
                      ),
                      const SizedBox(height: AppSpacing.md),

                      // Confirm Password
                      AuthTextField(
                        label: 'Confirm Password',
                        hint: '••••••••',
                        icon: 'lock',
                        obscureText: true,
                        errorText: _confirmPasswordError,
                        controller: _confirmPasswordController,
                        onChanged: (_) {
                          if (_confirmPasswordError != null) {
                            setState(() => _confirmPasswordError = null);
                          }
                        },
                      ),
                      const SizedBox(height: AppSpacing.lg),

                      // Create Account Button
                      AuthButton(
                        label: 'Create Account',
                        icon: Icons.arrow_forward_rounded,
                        isLoading: _isLoading,
                        onPressed: _validateAndSignUp,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),

                  // Footer Note
                  Text(
                    'We will send you a verification link to your email after you sign up.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyMuted,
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
