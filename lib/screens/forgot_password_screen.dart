import 'package:flutter/material.dart';

const _kGreen = Color(0xFF2E7D32);
const _kBg = Color(0xFFF1F8F1);

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState
    extends State<ForgotPasswordScreen> {

  final _emailCtrl = TextEditingController();
  final _codeCtrl = TextEditingController();
  final _newPasswordCtrl =
      TextEditingController();
  final _confirmPasswordCtrl =
      TextEditingController();

  bool _obscure1 = true;
  bool _obscure2 = true;

  String? _error;
  String? _success;

  bool _showResetSection = false;

  // Example verification code
  final String _verificationCode = "482913";

  bool _isValidEmail(String v) =>
      RegExp(r'^\S+@\S+\.\S+$').hasMatch(v);

  // STEP 1 → VERIFY EMAIL
  void _verifyEmail() {
    final email = _emailCtrl.text.trim();

    if (email.isEmpty) {
      setState(() {
        _error =
            'Please enter your email address.';
        _success = null;
      });
      return;
    }

    if (!_isValidEmail(email)) {
      setState(() {
        _error =
            'Please enter a valid email address.';
        _success = null;
      });
      return;
    }

    setState(() {
      _error = null;

      _showResetSection = true;

      _success =
          'Your email has been verified successfully.\n\n'
          'A verification code has been generated below.\n'
          'Please use the code together with your new password to continue resetting your account password securely.';
    });
  }

  // STEP 2 → RESET PASSWORD
  void _resetPassword() {
    final code = _codeCtrl.text.trim();
    final newPassword =
        _newPasswordCtrl.text.trim();
    final confirmPassword =
        _confirmPasswordCtrl.text.trim();

    if (code.isEmpty ||
        newPassword.isEmpty ||
        confirmPassword.isEmpty) {
      setState(() {
        _error =
            'Please complete all required fields.';
      });
      return;
    }

    if (code != _verificationCode) {
      setState(() {
        _error =
            'Invalid verification code.';
      });
      return;
    }

    if (newPassword.length < 6) {
      setState(() {
        _error =
            'Password must contain at least 6 characters.';
      });
      return;
    }

    if (newPassword != confirmPassword) {
      setState(() {
        _error =
            'Passwords do not match.';
      });
      return;
    }

    setState(() {
      _error = null;

      _success =
          'Congratulations!\n\n'
          'Your password has been reset successfully.\n\n'
          'You can now return to the login screen and sign in using your new password.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,

      appBar: AppBar(
        title:
            const Text('Forgot Password'),
        centerTitle: true,
        backgroundColor: _kGreen,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.all(24),

          child: Container(
            constraints:
                const BoxConstraints(
                    maxWidth: 430),

            padding:
                const EdgeInsets.all(28),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
                  BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color:
                      _kGreen.withValues(
                          alpha: 0.10),
                  blurRadius: 20,
                  offset:
                      const Offset(0, 8),
                ),
              ],
            ),

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.stretch,
              children: [

                // ICON
                Container(
                  width: 90,
                  height: 90,
                  decoration:
                      BoxDecoration(
                    color: _kGreen
                        .withValues(
                            alpha: 0.10),
                    shape:
                        BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.lock_reset,
                    color: _kGreen,
                    size: 50,
                  ),
                ),

                const SizedBox(height: 24),

                // TITLE
                const Text(
                  'Reset Your Password',
                  textAlign:
                      TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight:
                        FontWeight.bold,
                    color: _kGreen,
                  ),
                ),

                const SizedBox(height: 14),

                // DESCRIPTION
                Text(
                  'Forgot your password?\n\n'
                  'Please verify your email address first before resetting your password.\n\n'
                  'After verification, a security code will appear directly on this page.\n\n'
                  'Use the verification code together with your new password to securely recover your account access.',
                  textAlign:
                      TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.6,
                    color:
                        Colors.grey[700],
                  ),
                ),

                const SizedBox(height: 30),

                // EMAIL FIELD
                TextField(
                  controller: _emailCtrl,
                  keyboardType:
                      TextInputType
                          .emailAddress,

                  decoration:
                      InputDecoration(
                    labelText:
                        'Email Address',

                    hintText:
                        'example@gmail.com',

                    prefixIcon:
                        const Icon(
                      Icons
                          .email_outlined,
                      color: _kGreen,
                    ),

                    filled: true,
                    fillColor: _kBg,

                    border:
                        OutlineInputBorder(
                      borderRadius:
                          BorderRadius
                              .circular(
                                  14),
                      borderSide:
                          BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // VERIFY BUTTON
                SizedBox(
                  height: 55,

                  child: ElevatedButton(
                    style:
                        ElevatedButton
                            .styleFrom(
                      backgroundColor:
                          _kGreen,
                      foregroundColor:
                          Colors.white,
                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius
                                .circular(
                                    14),
                      ),
                    ),

                    onPressed:
                        _verifyEmail,

                    child: const Text(
                      'Verify Email',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // ERROR MESSAGE
                if (_error != null)
                  Container(
                    padding:
                        const EdgeInsets
                            .all(14),

                    decoration:
                        BoxDecoration(
                      color: Colors
                          .red.shade50,
                      borderRadius:
                          BorderRadius
                              .circular(
                                  12),
                    ),

                    child: Text(
                      _error!,
                      textAlign:
                          TextAlign.center,
                      style: TextStyle(
                        color: Colors
                            .red.shade700,
                        height: 1.5,
                        fontWeight:
                            FontWeight
                                .w500,
                      ),
                    ),
                  ),

                // SUCCESS MESSAGE
                if (_success != null)
                  Container(
                    margin:
                        const EdgeInsets
                            .only(top: 10),

                    padding:
                        const EdgeInsets
                            .all(16),

                    decoration:
                        BoxDecoration(
                      color: _kGreen
                          .withValues(
                              alpha:
                                  0.08),
                      borderRadius:
                          BorderRadius
                              .circular(
                                  14),
                    ),

                    child: Column(
                      children: [

                        const Icon(
                          Icons
                              .verified_rounded,
                          color:
                              _kGreen,
                          size: 42,
                        ),

                        const SizedBox(
                            height: 12),

                        Text(
                          _success!,
                          textAlign:
                              TextAlign
                                  .center,
                          style:
                              const TextStyle(
                            color:
                                _kGreen,
                            height:
                                1.6,
                            fontWeight:
                                FontWeight
                                    .w500,
                          ),
                        ),

                        // SHOW CODE
                        if (_showResetSection)
                          ...[

                          const SizedBox(
                              height: 22),

                          const Text(
                            'Verification Code',
                            style:
                                TextStyle(
                              fontSize: 16,
                              fontWeight:
                                  FontWeight
                                      .bold,
                              color:
                                  _kGreen,
                            ),
                          ),

                          const SizedBox(
                              height: 12),

                          Container(
                            padding:
                                const EdgeInsets
                                    .symmetric(
                              horizontal:
                                  24,
                              vertical:
                                  14,
                            ),

                            decoration:
                                BoxDecoration(
                              color:
                                  Colors
                                      .white,
                              borderRadius:
                                  BorderRadius.circular(
                                      14),
                              border:
                                  Border.all(
                                color:
                                    _kGreen,
                                width:
                                    1.5,
                              ),
                            ),

                            child: Text(
                              _verificationCode,
                              style:
                                  const TextStyle(
                                fontSize:
                                    28,
                                fontWeight:
                                    FontWeight.bold,
                                color:
                                    _kGreen,
                                letterSpacing:
                                    5,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                // RESET SECTION
                if (_showResetSection)
                  ...[

                  const SizedBox(
                      height: 30),

                  const Divider(),

                  const SizedBox(
                      height: 24),

                  const Text(
                    'Create New Password',
                    textAlign:
                        TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight:
                          FontWeight.bold,
                      color: _kGreen,
                    ),
                  ),

                  const SizedBox(
                      height: 20),

                  // CODE FIELD
                  TextField(
                    controller:
                        _codeCtrl,

                    decoration:
                        InputDecoration(
                      labelText:
                          'Enter Verification Code',

                      prefixIcon:
                          const Icon(
                        Icons.security,
                        color:
                            _kGreen,
                      ),

                      filled: true,
                      fillColor:
                          _kBg,

                      border:
                          OutlineInputBorder(
                        borderRadius:
                            BorderRadius
                                .circular(
                                    14),
                        borderSide:
                            BorderSide
                                .none,
                      ),
                    ),
                  ),

                  const SizedBox(
                      height: 18),

                  // NEW PASSWORD
                  TextField(
                    controller:
                        _newPasswordCtrl,
                    obscureText:
                        _obscure1,

                    decoration:
                        InputDecoration(
                      labelText:
                          'New Password',

                      prefixIcon:
                          const Icon(
                        Icons.lock,
                        color:
                            _kGreen,
                      ),

                      suffixIcon:
                          IconButton(
                        icon: Icon(
                          _obscure1
                              ? Icons
                                  .visibility_off
                              : Icons
                                  .visibility,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscure1 =
                                !_obscure1;
                          });
                        },
                      ),

                      filled: true,
                      fillColor:
                          _kBg,

                      border:
                          OutlineInputBorder(
                        borderRadius:
                            BorderRadius
                                .circular(
                                    14),
                        borderSide:
                            BorderSide
                                .none,
                      ),
                    ),
                  ),

                  const SizedBox(
                      height: 18),

                  // CONFIRM PASSWORD
                  TextField(
                    controller:
                        _confirmPasswordCtrl,
                    obscureText:
                        _obscure2,

                    decoration:
                        InputDecoration(
                      labelText:
                          'Confirm Password',

                      prefixIcon:
                          const Icon(
                        Icons
                            .lock_outline,
                        color:
                            _kGreen,
                      ),

                      suffixIcon:
                          IconButton(
                        icon: Icon(
                          _obscure2
                              ? Icons
                                  .visibility_off
                              : Icons
                                  .visibility,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscure2 =
                                !_obscure2;
                          });
                        },
                      ),

                      filled: true,
                      fillColor:
                          _kBg,

                      border:
                          OutlineInputBorder(
                        borderRadius:
                            BorderRadius
                                .circular(
                                    14),
                        borderSide:
                            BorderSide
                                .none,
                      ),
                    ),
                  ),

                  const SizedBox(
                      height: 28),

                  // RESET BUTTON
                  SizedBox(
                    height: 55,

                    child:
                        ElevatedButton(
                      style:
                          ElevatedButton
                              .styleFrom(
                        backgroundColor:
                            _kGreen,
                        foregroundColor:
                            Colors.white,
                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius
                                  .circular(
                                      14),
                        ),
                      ),

                      onPressed:
                          _resetPassword,

                      child:
                          const Text(
                        'Reset Password',
                        style:
                            TextStyle(
                          fontSize: 16,
                          fontWeight:
                              FontWeight
                                  .bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}