class AuthService {
  final Map<String, Map<String, String>> _users = {};

  bool register(String name, String email, String password) {
    if (_users.containsKey(email)) return false;
    _users[email] = {'name': name, 'password': password};
    return true;
  }

  bool login(String email, String password) {
    if (!_users.containsKey(email)) return false;
    return _users[email]!['password'] == password;
  }

  String? validatePassword(String password, String confirmPassword) {
    if (password != confirmPassword) return 'Passwords do not match';
    if (!RegExp(r'(?=.*[a-z])').hasMatch(password)) return 'Include lowercase letter';
    if (!RegExp(r'(?=.*[A-Z])').hasMatch(password)) return 'Include uppercase letter';
    if (!RegExp(r'(?=.*\d)').hasMatch(password)) return 'Include a number';
    if (!RegExp(r'(?=.*[@$!%*?&])').hasMatch(password)) return 'Include a symbol';
    if (password.length < 8) return 'At least 8 characters required';
    return null;
  }
}
