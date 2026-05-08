import 'package:flutter/material.dart';
import 'package:isango_app/core/constants/app_routes.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_spacing.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';
import 'package:isango_app/core/theme/app_radii.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  late final TextEditingController _fullNameController;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _confirmPasswordController;
  late final FocusNode _emailFocusNode;

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _emailHasError = false;
  String _emailErrorMessage = '';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _fullNameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
    _emailFocusNode = FocusNode();

    _emailFocusNode.addListener(_validateEmail);
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _emailFocusNode.dispose();
    super.dispose();
  }

  bool _isValidUniversityEmail(String email) {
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
        _emailErrorMessage = 'Please use a valid university email address';
      });
    } else {
      setState(() {
        _emailHasError = false;
        _emailErrorMessage = '';
      });
    }
  }

  void _handleCreateAccount() {
    // Validate Full Name
    if (_fullNameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your full name')),
      );
      return;
    }

    // Validate Email
    _validateEmail();
    if (_emailController.text.isEmpty) {
      setState(() {
        _emailHasError = true;
        _emailErrorMessage = 'Please enter your university email';
      });
      return;
    }

    if (!_isValidUniversityEmail(_emailController.text)) {
      return;
    }

    // Validate Password
    if (_passwordController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please enter a password')));
      return;
    }

    if (_passwordController.text.length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password must be at least 8 characters')),
      );
      return;
    }

    // Validate Confirm Password
    if (_confirmPasswordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please confirm your password')),
      );
      return;
    }

    if (_passwordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Passwords do not match')));
      return;
    }

    setState(() => _isLoading = true);

    // TODO: Implement actual sign-up logic
    Future.delayed(const Duration(seconds: 2), () {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Account created! Check your email to verify.'),
          ),
        );
        // TODO: Navigate to verification screen or home
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mistBackground,
      appBar: AppBar(
        backgroundColor: AppColors.cardWhite,
        elevation: 1,
        shadowColor: Colors.black.withOpacity(0.05),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: AppColors.logisticsNavy,
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Create Account',
          style: AppTextStyles.headline.copyWith(
            color: AppColors.logisticsNavy,
          ),
        ),
        centerTitle: true,
        actions: [
          SizedBox(width: 48), // Balance for centering
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.page),
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.md),

            // Intro Note
            Text(
              'Join your campus community to never miss an event.',
              style: AppTextStyles.bodyMuted,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),

            // Registration Form
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Full Name
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Full Name',
                      style: AppTextStyles.label.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.nearBlackInk,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    TextField(
                      controller: _fullNameController,
                      keyboardType: TextInputType.name,
                      decoration: InputDecoration(
                        hintText: 'John Doe',
                        hintStyle: AppTextStyles.bodyMuted,
                        prefixIcon: Icon(
                          Icons.person_outline,
                          color: AppColors.mutedOperationalInk,
                          size: 20,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadii.input),
                          borderSide: const BorderSide(
                            color: AppColors.softBorder,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadii.input),
                          borderSide: const BorderSide(
                            color: AppColors.softBorder,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadii.input),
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

                // Email
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'University Email',
                      style: AppTextStyles.label.copyWith(
                        fontWeight: FontWeight.w600,
                        color:
                            _emailHasError
                                ? AppColors.criticalRed
                                : AppColors.nearBlackInk,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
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
                          borderRadius: BorderRadius.circular(AppRadii.input),
                          borderSide: BorderSide(
                            color:
                                _emailHasError
                                    ? AppColors.criticalRed
                                    : AppColors.softBorder,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadii.input),
                          borderSide: BorderSide(
                            color:
                                _emailHasError
                                    ? AppColors.criticalRed
                                    : AppColors.softBorder,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadii.input),
                          borderSide: BorderSide(
                            color:
                                _emailHasError
                                    ? AppColors.criticalRed
                                    : AppColors.logisticsNavy,
                            width: 2,
                          ),
                        ),
                        fillColor:
                            _emailHasError
                                ? AppColors.criticalRed.withOpacity(0.1)
                                : const Color(0xFFF4F3FA),
                        filled: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.sm,
                        ),
                      ),
                      style: AppTextStyles.body,
                    ),
                    if (_emailHasError) ...[
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        _emailErrorMessage,
                        style: AppTextStyles.bodyMuted.copyWith(
                          color: AppColors.criticalRed,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: AppSpacing.md),

                // Password
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Password',
                      style: AppTextStyles.label.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.nearBlackInk,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    TextField(
                      controller: _passwordController,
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
                          borderRadius: BorderRadius.circular(AppRadii.input),
                          borderSide: const BorderSide(
                            color: AppColors.softBorder,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadii.input),
                          borderSide: const BorderSide(
                            color: AppColors.softBorder,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadii.input),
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

                // Confirm Password
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Confirm Password',
                      style: AppTextStyles.label.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.nearBlackInk,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    TextField(
                      controller: _confirmPasswordController,
                      obscureText: _obscureConfirmPassword,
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
                            _obscureConfirmPassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: AppColors.mutedOperationalInk,
                            size: 20,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscureConfirmPassword =
                                  !_obscureConfirmPassword;
                            });
                          },
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadii.input),
                          borderSide: const BorderSide(
                            color: AppColors.softBorder,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadii.input),
                          borderSide: const BorderSide(
                            color: AppColors.softBorder,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadii.input),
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
                const SizedBox(height: AppSpacing.lg),

                // Create Account Button
                ElevatedButton(
                  onPressed: _isLoading ? null : _handleCreateAccount,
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
                          : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Create Account',
                                style: AppTextStyles.title.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.xs),
                              const Icon(Icons.arrow_forward, size: 18),
                            ],
                          ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),

            // Footer Note
            Text(
              'We will send you a verification link to your email after you sign up.',
              style: AppTextStyles.bodyMuted,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),

            // Sign In Link
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Already have an account? ',
                  style: AppTextStyles.bodyMuted,
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xs,
                    ),
                    minimumSize: const Size(0, 0),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    'Sign In',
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
    );
  }
}
