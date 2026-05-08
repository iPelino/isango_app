import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const _usersKey = 'isango_users';
  static const _currentUserKey = 'isango_current_user';

  // ── Sign Up ──────────────────────────────────────────────────────────────────
  /// Returns an error message, or null on success.
  static Future<String?> signUp({
    required String name,
    required String email,
    required String password,
    String role = 'Student',
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList(_usersKey) ?? [];
    final normalizedEmail = email.trim().toLowerCase();

    for (final entry in stored) {
      final data = jsonDecode(entry) as Map<String, dynamic>;
      if (data['email'] == normalizedEmail) {
        return 'An account with this email already exists.';
      }
    }

    final user = {
      'name': name.trim(),
      'email': normalizedEmail,
      'password': password,
      'role': role,
    };
    stored.add(jsonEncode(user));
    await prefs.setStringList(_usersKey, stored);
    await prefs.setString(_currentUserKey, jsonEncode(user));
    return null;
  }

  // ── Login ────────────────────────────────────────────────────────────────────
  /// Returns an error message, or null on success.
  /// Only users with a registered account can log in.
  static Future<String?> login({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList(_usersKey) ?? [];
    final normalizedEmail = email.trim().toLowerCase();

    // Check if the email is registered at all
    final emailExists = stored.any((e) {
      final d = jsonDecode(e) as Map<String, dynamic>;
      return d['email'] == normalizedEmail;
    });
    if (!emailExists) {
      return 'No account found with this email. Please sign up first.';
    }

    // Check password match
    for (final entry in stored) {
      final data = jsonDecode(entry) as Map<String, dynamic>;
      if (data['email'] == normalizedEmail && data['password'] == password) {
        await prefs.setString(_currentUserKey, entry);
        return null;
      }
    }
    return 'Incorrect password. Please try again.';
  }

  // ── Forgot / Reset Password ──────────────────────────────────────────────────
  /// Returns true if an account with [email] exists.
  static Future<bool> emailExists(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList(_usersKey) ?? [];
    final normalizedEmail = email.trim().toLowerCase();
    return stored.any((e) {
      final d = jsonDecode(e) as Map<String, dynamic>;
      return d['email'] == normalizedEmail;
    });
  }

  /// Updates the password for the account with [email].
  /// Returns an error message, or null on success.
  static Future<String?> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList(_usersKey) ?? [];
    final normalizedEmail = email.trim().toLowerCase();

    final index = stored.indexWhere((e) {
      final d = jsonDecode(e) as Map<String, dynamic>;
      return d['email'] == normalizedEmail;
    });

    if (index == -1) return 'No account found with this email.';

    final user = jsonDecode(stored[index]) as Map<String, dynamic>;
    user['password'] = newPassword;
    stored[index] = jsonEncode(user);
    await prefs.setStringList(_usersKey, stored);

    // Keep the current session in sync if the logged-in user reset their password.
    final rawCurrent = prefs.getString(_currentUserKey);
    if (rawCurrent != null) {
      final current = jsonDecode(rawCurrent) as Map<String, dynamic>;
      if (current['email'] == normalizedEmail) {
        current['password'] = newPassword;
        await prefs.setString(_currentUserKey, jsonEncode(current));
      }
    }
    return null;
  }

  // ── Session ──────────────────────────────────────────────────────────────────
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentUserKey);
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_currentUserKey);
  }

  static Future<Map<String, dynamic>?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_currentUserKey);
    if (raw == null) return null;
    return jsonDecode(raw) as Map<String, dynamic>;
  }
}
