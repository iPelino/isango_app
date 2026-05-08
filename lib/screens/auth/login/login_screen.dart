import 'package:flutter/material.dart';
import 'package:isango_app/core/constants/app_routes.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_spacing.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';
import 'package:isango_app/widgets/auth/auth_button.dart';
import 'package:isango_app/widgets/auth/auth_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  
  String? _emailError;
  String? _passwordError;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _validateAndLogin() {
    setState(() {
      _emailError = null;
      _passwordError = null;
    });

    bool isValid = true;

    // Email validation
    if (_emailController.text.isEmpty) {
      setState(() => _emailError = 'Email is required');
      isValid = false;
    } else if (!_isValidEmail(_emailController.text)) {
      setState(() => _emailError = 'Please enter a valid university email address');
      isValid = false;
    }

    // Password validation
    if (_passwordController.text.isEmpty) {
      setState(() => _passwordError = 'Password is required');
      isValid = false;
    } else if (_passwordController.text.length < 6) {
      setState(() => _passwordError = 'Password must be at least 6 characters');
      isValid = false;
    }

    if (isValid) {
      _performLogin();
    }
  }

  bool _isValidEmail(String email) {
    // Simple email validation - checks for basic university email pattern
    return email.contains('@') && email.contains('.');
  }

  void _performLogin() async {
    setState(() => _isLoading = true);

    // Simulate network request
    await Future.delayed(const Duration(milliseconds: 800));

    setState(() => _isLoading = false);

    if (mounted) {
      // Navigate to home screen after successful login
      Navigator.of(context).pushReplacementNamed(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.height < 600;

    return Scaffold(
      backgroundColor: AppColors.mistBackground,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.page),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Header Section
                    Column(
                      children: [
                        Text(
                          'Isango',
                          style: AppTextStyles.display.copyWith(
                            fontSize: 32,
                            letterSpacing: -0.02,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'Welcome back!',
                          style: AppTextStyles.title,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.lg),

                    // Intro Block
                    Column(
                      children: [
                        Text(
                          'Sign in to access your personalized campus events feed.',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.bodyMuted.copyWith(
                            color: AppColors.mutedOperationalInk,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'Signing in gives you access to your saved events, RSVPs, and reminders.',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.label,
                        ),
                      ],
                    ),
                    SizedBox(height: isSmallScreen ? AppSpacing.md : AppSpacing.lg),

                    // Form Section
                    Column(
                      children: [
                        // Email Input
                        AuthTextField(
                          label: 'Email Address',
                          hint: 'you@university.edu',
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

                        // Password Input with Forgot Password
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Password',
                                  style: AppTextStyles.label.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    // Implement forgot password
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Forgot password feature coming soon'),
                                      ),
                                    );
                                  },
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: Text(
                                    'Forgot Password?',
                                    style: AppTextStyles.label.copyWith(
                                      color: AppColors.commandBlue,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            AuthTextField(
                              label: '',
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
                          ],
                        ),
                        SizedBox(height: isSmallScreen ? AppSpacing.md : AppSpacing.lg),

                        // Sign In Button
                        AuthButton(
                          label: 'Sign In',
                          isLoading: _isLoading,
                          onPressed: _validateAndLogin,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.lg),

                    // Sign Up Link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account? ",
                          style: AppTextStyles.bodyMuted,
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pushNamed(AppRoutes.signUp);
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            'Sign Up',
                            style: AppTextStyles.label.copyWith(
                              color: AppColors.commandBlue,
                              fontWeight: FontWeight.w600,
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
