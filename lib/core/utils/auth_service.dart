class AuthService {
  static final List<Map<String, String>> _users = [];

  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    if (_users.any((u) => u['email'] == email)) return false;

    _users.add({
      'name': name,
      'email': email,
      'password': password,
    });
    return true;
  }

  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    return _users.any(
      (u) => u['email'] == email && u['password'] == password,
    );
  }

  String? validatePassword(String password, String confirmPassword) {
    final regex =
        RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).{8,}$');

    if (password != confirmPassword) {
      return 'Passwords do not match';
    }
    if (!regex.hasMatch(password)) {
      return 'Password must include upper, lower, number & symbol';
    }
    return null;
  }
}
