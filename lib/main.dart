import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'screens/authentication/login_screen.dart';

void main() {
  runApp(const IsangoApp());
}

class IsangoApp extends StatelessWidget {
  const IsangoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}