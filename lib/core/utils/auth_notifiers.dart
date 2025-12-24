import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'auth_service.dart';

final authServiceProvider = Provider<AuthService>((ref) => AuthService());

final authNotifierProvider = StateNotifierProvider<AuthNotifier, bool>(
  (ref) => AuthNotifier(ref),
);

class AuthNotifier extends StateNotifier<bool> {
  final Ref ref;

  AuthNotifier(this.ref) : super(false);

  Future<bool> login(String email, String password) async {
    final service = ref.read(authServiceProvider);
    final success = await service.login(email, password);
    state = success;
    return success;
  }

  void logout() => state = false;

  Future<bool> register(String name, String email, String password) async {
    final service = ref.read(authServiceProvider);
    return service.register(name: name, email: email, password: password);
  }

  String? validatePassword(String password, String confirmPassword) {
    final service = ref.read(authServiceProvider);
    return service.validatePassword(password, confirmPassword);
  }
}
