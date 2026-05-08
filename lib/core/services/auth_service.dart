class AuthService {
  AuthService._internal();

  static final AuthService instance = AuthService._internal();

  String? _email;
  String? _password;
  String? _name;
  bool _isVerified = false;
  bool _verificationSent = false;

  String? get email => _email;
  String? get name => _name;
  bool get isVerified => _isVerified;
  bool get verificationSent => _verificationSent;
  bool get hasAccount => _email != null;

  void signUp({required String email, required String password, required String name}) {
    _email = email.trim();
    _password = password;
    _name = name.trim();
    _isVerified = false;
    _verificationSent = false;
  }

  bool canLogin(String email, String password) {
    return hasAccount &&
        email.trim().toLowerCase() == _email?.toLowerCase() &&
        password == _password;
  }

  bool login(String email, String password) {
    return canLogin(email, password);
  }

  void sendVerificationEmail() {
    if (_email != null) {
      _verificationSent = true;
    }
  }

  void verifyEmail() {
    if (_email != null && _verificationSent) {
      _isVerified = true;
    }
  }

  void logout() {
    _email = null;
    _password = null;
    _name = null;
    _isVerified = false;
    _verificationSent = false;
  }
}
