import 'package:flutter/material.dart';
import 'package:isango_app/core/constants/app_routes.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_spacing.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';
import 'package:isango_app/core/theme/app_radii.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final FocusNode _emailFocusNode;
  late final FocusNode _passwordFocusNode;

  bool _obscurePassword = true;
  bool _emailHasError = false;
  String _emailErrorMessage = '';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _emailFocusNode = FocusNode();
    _passwordFocusNode = FocusNode();

    _emailFocusNode.addListener(_validateEmail);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  bool _isValidUniversityEmail(String email) {
    // Simple validation for university emails (ends with .edu or similar domain)
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.(edu|ac\.uk|ac\.in|edu\.ng)$',
    );
    return emailRegex.hasMatch(email);
  }

  void _validateEmail() {
    if (_emailController.text.isEmpty) {
      setState(() {
        _emailHasError = false;
        _emailErrorMessage = '';
      });
      return;
    }

    if (!_isValidUniversityEmail(_emailController.text)) {
      setState(() {
        _emailHasError = true;
        _emailErrorMessage = 'Please enter a valid university email address';
      });
    } else {
      setState(() {
        _emailHasError = false;
        _emailErrorMessage = '';
      });
    }
  }

  void _handleSignIn() {
    _validateEmail();

    if (_emailController.text.isEmpty) {
      setState(() {
        _emailHasError = true;
        _emailErrorMessage = 'Please enter your email address';
      });
      return;
    }

    if (!_isValidUniversityEmail(_emailController.text)) {
      return;
    }

    if (_passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your password')),
      );
      return;
    }

    setState(() => _isLoading = true);

    // TODO: Implement actual sign-in logic
    Future.delayed(const Duration(seconds: 2), () {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Sign in successful!')));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mistBackground,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.page),
          child: Container(
            width: 420,
            decoration: BoxDecoration(
              color: AppColors.cardWhite,
              borderRadius: BorderRadius.circular(AppRadii.card),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
              border: Border.all(color: AppColors.softBorder.withOpacity(0.3)),
            ),
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              children: [
                // Header Section
                Column(
                  children: [
                    Text(
                      'Isango',
                      style: AppTextStyles.display.copyWith(
                        color: AppColors.logisticsNavy,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Welcome back!',
                      style: AppTextStyles.title,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),

                // Intro Block
                Text(
                  'Sign in to access your personalized campus events feed.',
                  style: AppTextStyles.bodyMuted,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.md),

                // Form Section
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Email Input
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Email Address',
                          style: AppTextStyles.label.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.nearBlackInk,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xxs),
                        TextField(
                          controller: _emailController,
                          focusNode: _emailFocusNode,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            hintText: 'you@university.edu',
                            hintStyle: AppTextStyles.bodyMuted,
                            prefixIcon: Icon(
                              Icons.mail_outline,
                              color:
                                  _emailHasError
                                      ? AppColors.criticalRed
                                      : AppColors.mutedOperationalInk,
                              size: 20,
                            ),
                            suffixIcon:
                                _emailHasError
                                    ? Icon(
                                      Icons.error_outline,
                                      color: AppColors.criticalRed,
                                      size: 20,
                                    )
                                    : null,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                AppRadii.input,
                              ),
                              borderSide: BorderSide(
                                color:
                                    _emailHasError
                                        ? AppColors.criticalRed
                                        : AppColors.softBorder,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                AppRadii.input,
                              ),
                              borderSide: BorderSide(
                                color:
                                    _emailHasError
                                        ? AppColors.criticalRed
                                        : AppColors.softBorder,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                AppRadii.input,
                              ),
                              borderSide: BorderSide(
                                color:
                                    _emailHasError
                                        ? AppColors.criticalRed
                                        : AppColors.logisticsNavy,
                                width: 2,
                              ),
                            ),
                            fillColor: Color(0xFFF4F3FA),
                            filled: true,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                              vertical: AppSpacing.sm,
                            ),
                          ),
                          style: AppTextStyles.body,
                        ),
                        if (_emailHasError) ...[
                          const SizedBox(height: AppSpacing.xxs),
                          Text(
                            _emailErrorMessage,
                            style: AppTextStyles.label.copyWith(
                              color: AppColors.criticalRed,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),

                    // Password Input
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
                                color: AppColors.nearBlackInk,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                // TODO: Navigate to forgot password screen
                              },
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                                minimumSize: const Size(0, 0),
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: Text(
                                'Forgot Password?',
                                style: AppTextStyles.label.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.logisticsNavy,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.xxs),
                        TextField(
                          controller: _passwordController,
                          focusNode: _passwordFocusNode,
                          obscureText: _obscurePassword,
                          decoration: InputDecoration(
                            hintText: '••••••••',
                            hintStyle: AppTextStyles.bodyMuted,
                            prefixIcon: Icon(
                              Icons.lock_outline,
                              color: AppColors.mutedOperationalInk,
                              size: 20,
                            ),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                                color: AppColors.mutedOperationalInk,
                                size: 20,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                AppRadii.input,
                              ),
                              borderSide: const BorderSide(
                                color: AppColors.softBorder,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                AppRadii.input,
                              ),
                              borderSide: const BorderSide(
                                color: AppColors.softBorder,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                AppRadii.input,
                              ),
                              borderSide: const BorderSide(
                                color: AppColors.logisticsNavy,
                                width: 2,
                              ),
                            ),
                            fillColor: const Color(0xFFF4F3FA),
                            filled: true,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                              vertical: AppSpacing.sm,
                            ),
                          ),
                          style: AppTextStyles.body,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),

                    // Sign In Button
                    ElevatedButton(
                      onPressed: _isLoading ? null : _handleSignIn,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.logisticsNavy,
                        disabledBackgroundColor: AppColors.logisticsNavy
                            .withOpacity(0.5),
                        foregroundColor: Colors.white,
                        elevation: 8,
                        shadowColor: Colors.black.withOpacity(0.15),
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.sm,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child:
                          _isLoading
                              ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Colors.white,
                                  ),
                                ),
                              )
                              : Text(
                                'Sign In',
                                style: AppTextStyles.title.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),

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
                        Navigator.pushNamed(context, AppRoutes.signUp);
                      },
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.xs,
                        ),
                        minimumSize: const Size(0, 0),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        'Sign Up',
                        style: AppTextStyles.label.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.logisticsNavy,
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
    );
  }
}
