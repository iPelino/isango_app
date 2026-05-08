class AuthValidators {
  static final RegExp _emailRegExp = RegExp(
    r'^[^\s@]+@[^\s@]+\.[^\s@]+$',
  );

  static final RegExp _passwordRegExp = RegExp(
    r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d!@#\$%\^&\*()_+\-=\[\]{};:\"\\|,.<>\/?]{8,}$',
  );

  static bool isEmail(String value) {
    return _emailRegExp.hasMatch(value.trim());
  }

  static bool isUniversityEmail(String value) {
    final normalized = value.trim().toLowerCase();
    return isEmail(normalized) && (
      normalized.endsWith('.edu') ||
      normalized.contains('.ac.') ||
      normalized.contains('.ac') ||
      normalized.contains('university')
    );
  }

  static bool isStrongPassword(String value) {
    return _passwordRegExp.hasMatch(value);
  }

  static String? validateEmail(String value) {
    if (value.trim().isEmpty) {
      return 'Email is required.';
    }
    if (!isEmail(value)) {
      return 'Enter a valid email address.';
    }
    if (!isUniversityEmail(value)) {
      return 'Use your university email address.';
    }
    return null;
  }

  static String? validatePassword(String value) {
    if (value.isEmpty) {
      return 'Password is required.';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters.';
    }
    if (!isStrongPassword(value)) {
      return 'Password must include letters and numbers.';
    }
    return null;
  }
}
