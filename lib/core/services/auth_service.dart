class AuthService {
  static final AuthService _instance = AuthService._internal();
  bool _isLoggedIn = false;

  factory AuthService() {
    return _instance;
  }

  AuthService._internal();

  bool get isLoggedIn => _isLoggedIn;

  bool login(String email, String password) {
    // Simple mock logic: accept any non-empty credentials
    if (email.isNotEmpty && password.isNotEmpty) {
      _isLoggedIn = true;
      return true;
    }
    return false;
  }

  void logout() {
    _isLoggedIn = false;
  }

  bool signup(String email, String phone, String password) {
    // Simple mock logic: accept any non-empty credentials
    if (email.isNotEmpty && phone.isNotEmpty && password.isNotEmpty) {
      _isLoggedIn = true;
      return true;
    }
    return false;
  }
}
