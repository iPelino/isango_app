import 'package:flutter/material.dart';
import '../core/services/auth_service.dart';
import '../core/constants/app_routes.dart';

const _kGreen = Color(0xFF2E7D32);
const _kGreenLight = Color(0xFF66BB6A);
const _kBg = Color(0xFFF1F8F1);

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  bool _obscure = true;
  String? _error;

  bool _isValidEmail(String v) =>
      RegExp(r'^\S+@\S+\.\S+$').hasMatch(v);

  bool _isValidPassword(String v) =>
      v.length >= 6;

  void _login() {
    final email = _emailCtrl.text.trim();
    final password = _passwordCtrl.text;

    if (email.isEmpty || password.isEmpty) {
      setState(() =>
          _error = 'Please fill in all fields.');
      return;
    }

    if (!_isValidEmail(email)) {
      setState(() => _error =
          'Please enter a valid email address.');
      return;
    }

    if (!_isValidPassword(password)) {
      setState(() => _error =
          'Password must be at least 6 characters.');
      return;
    }

    final success =
        AuthService().login(email, password);

    if (success) {
      Navigator.pushReplacementNamed(
          context, AppRoutes.home);
    } else {
      setState(
          () => _error = 'Invalid credentials.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
              horizontal: 24, vertical: 40),
          child: Column(
            children: [

              _IsangoLogo(),

              const SizedBox(height: 32),

              Container(
                constraints:
                    const BoxConstraints(maxWidth: 420),
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: _kGreen.withValues(
                          alpha: 0.12),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.stretch,
                  children: [

                    Text(
                      'Welcome Back',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(
                            fontWeight:
                                FontWeight.bold,
                            color: _kGreen,
                          ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 4),

                    Text(
                      'Login to your account',
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(
                            color: Colors.grey[600],
                          ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 24),

                    if (_error != null) ...[
                      Container(
                        padding:
                            const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          borderRadius:
                              BorderRadius.circular(
                                  8),
                          border: Border.all(
                            color:
                                Colors.red.shade200,
                          ),
                        ),
                        child: Text(
                          _error!,
                          style: TextStyle(
                            color:
                                Colors.red.shade700,
                            fontSize: 13,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],

                    _GreenField(
                      controller: _emailCtrl,
                      label: 'Email',
                      icon: Icons.email_outlined,
                      keyboardType:
                          TextInputType.emailAddress,
                    ),

                    const SizedBox(height: 16),

                    _GreenField(
                      controller: _passwordCtrl,
                      label: 'Password',
                      icon: Icons.lock_outline,
                      obscure: _obscure,
                      suffix: IconButton(
                        icon: Icon(
                          _obscure
                              ? Icons
                                  .visibility_off_outlined
                              : Icons
                                  .visibility_outlined,
                          color: _kGreen,
                          size: 20,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscure = !_obscure;
                          });
                        },
                      ),
                    ),

                    const SizedBox(height: 12),

                    Align(
                      alignment:
                          Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            '/forgot-password',
                          );
                        },
                        child: const Text(
                          'Forgot Password?',
                          style: TextStyle(
                            color: _kGreen,
                            fontWeight:
                                FontWeight.bold,
                            decoration:
                                TextDecoration
                                    .underline,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

                    SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        style:
                            ElevatedButton.styleFrom(
                          backgroundColor: _kGreen,
                          foregroundColor:
                              Colors.white,
                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius
                                    .circular(12),
                          ),
                        ),
                        onPressed: _login,
                        child:
                            const Text('Login'),
                      ),
                    ),

                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [

                        Text(
                          "Don't have an account? ",
                          style: TextStyle(
                              color:
                                  Colors.grey[600]),
                        ),

                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.signUp,
                            );
                          },
                          child: const Text(
                            'Sign up',
                            style: TextStyle(
                              color: _kGreen,
                              fontWeight:
                                  FontWeight.bold,
                              decoration:
                                  TextDecoration
                                      .underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GreenField extends StatelessWidget {
  const _GreenField({
    required this.controller,
    required this.label,
    required this.icon,
    this.keyboardType,
    this.obscure = false,
    this.suffix,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final TextInputType? keyboardType;
  final bool obscure;
  final Widget? suffix;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon:
            Icon(icon, color: _kGreen),
        suffixIcon: suffix,
        filled: true,
        fillColor: _kBg,
        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class _IsangoLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: _kGreen,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color:
                    _kGreen.withValues(alpha: 0.35),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: const Icon(
            Icons.explore_rounded,
            color: Colors.white,
            size: 44,
          ),
        ),

        const SizedBox(height: 12),

        const Text(
          'ISANGO',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w900,
            color: _kGreen,
            letterSpacing: 4,
          ),
        ),

        const Text(
          'Discover · Explore · Connect',
          style: TextStyle(
            fontSize: 12,
            color: _kGreenLight,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }
}