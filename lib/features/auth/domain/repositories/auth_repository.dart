import '../../data/models/auth_session.dart';

abstract class AuthRepository {
  Future<AuthSession> loginWithGoogle({
    required String idToken,
    String? deviceName,
  });

  Future<void> logout();
}
