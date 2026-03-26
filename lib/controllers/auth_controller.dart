import '../providers/auth_provider.dart';

class AuthController {
  Future<void> login(AuthProvider provider, String email, String password) {
    return provider.login(email, password);
  }
}
