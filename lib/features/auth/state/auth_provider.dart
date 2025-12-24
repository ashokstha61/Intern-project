import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internshipproject/core/utils/auth_notifiers.dart';

class AuthNotifier extends StateNotifier<bool> {
  final Ref ref;

  AuthNotifier(this.ref) : super(false);

  /// ✅ Return login result
  Future<bool> login(String email, String password) async {
    final service = ref.read(authServiceProvider);
    final success = await service.login(email, password);
    state = success;
    return success;
  }

  void logout() => state = false;

  Future<bool> register(String name, String email, String password) async {
    final service = ref.read(authServiceProvider);
    return await service.register(
      name: name,
      email: email,
      password: password,
    );
  }

  String? validatePassword(String password, String confirmPassword) {
    final service = ref.read(authServiceProvider);
    return service.validatePassword(password, confirmPassword);
  }
}
