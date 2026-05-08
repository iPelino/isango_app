class Validators {
  /// Validates if email is a valid university email format
  /// University emails typically end with .edu or institution-specific domains
  static String? validateUniversityEmail(String? email) {
    if (email == null || email.isEmpty) {
      return 'Email is required';
    }

    // Basic email format validation
    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (!emailRegex.hasMatch(email)) {
      return 'Please enter a valid email address';
    }

    // University email validation - must end with .edu or be from a known university domain
    final universityDomains = [
      '.edu',
      '.ac.uk',
      '.edu.au',
      '.ca',
      '.org.uk',
      // Add more university domain suffixes as needed
    ];

    final isUniversityEmail = universityDomains.any((domain) => email.toLowerCase().endsWith(domain));
    
    if (!isUniversityEmail) {
      return 'Please use a valid university email address';
    }

    return null;
  }

  /// Validates if password is strong
  /// Requirements:
  /// - Minimum 8 characters
  /// - At least one uppercase letter
  /// - At least one lowercase letter
  /// - At least one number
  /// - At least one special character
  static String? validateStrongPassword(String? password) {
    if (password == null || password.isEmpty) {
      return 'Password is required';
    }

    if (password.length < 8) {
      return 'Password must be at least 8 characters long';
    }

    if (!RegExp(r'[A-Z]').hasMatch(password)) {
      return 'Password must contain at least one uppercase letter';
    }

    if (!RegExp(r'[a-z]').hasMatch(password)) {
      return 'Password must contain at least one lowercase letter';
    }

    if (!RegExp(r'[0-9]').hasMatch(password)) {
      return 'Password must contain at least one number';
    }

    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) {
      return 'Password must contain at least one special character (!@#\$%^&*)';
    }

    return null;
  }

  /// Validates if passwords match
  static String? validatePasswordMatch(String? password, String? confirmPassword) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return 'Please confirm your password';
    }

    if (password != confirmPassword) {
      return 'Passwords do not match';
    }

    return null;
  }

  /// Validates full name
  static String? validateFullName(String? name) {
    if (name == null || name.isEmpty) {
      return 'Full name is required';
    }

    if (name.length < 2) {
      return 'Name must be at least 2 characters long';
    }

    if (!RegExp(r"^[a-zA-Z\s'-]+$").hasMatch(name)) {
      return 'Name can only contain letters, spaces, hyphens, and apostrophes';
    }

    return null;
  }

  /// Get password strength indicator (0-4)
  /// 0 = no password
  /// 1 = weak
  /// 2 = fair
  /// 3 = good
  /// 4 = strong
  static int getPasswordStrength(String password) {
    if (password.isEmpty) return 0;
    
    int strength = 0;

    if (password.length >= 8) strength++;
    if (RegExp(r'[a-z]').hasMatch(password) && 
        RegExp(r'[A-Z]').hasMatch(password)) strength++;
    if (RegExp(r'[0-9]').hasMatch(password)) strength++;
    if (RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) strength++;

    return strength;
  }

  /// Get password strength label
  static String getPasswordStrengthLabel(String password) {
    final strength = getPasswordStrength(password);
    switch (strength) {
      case 0:
        return '';
      case 1:
        return 'Weak';
      case 2:
        return 'Fair';
      case 3:
        return 'Good';
      case 4:
        return 'Strong';
      default:
        return '';
    }
  }

  /// Get password strength color
  static int getPasswordStrengthColor(String password) {
    final strength = getPasswordStrength(password);
    switch (strength) {
      case 0:
      case 1:
        return 0xFFBA1A1A; // Error red
      case 2:
        return 0xFFFD761A; // Warning orange
      case 3:
        return 0xFFFDD835; // Yellow
      case 4:
        return 0xFF4CAF50; // Success green
      default:
        return 0xFF757682; // Outline
    }
  }
}
