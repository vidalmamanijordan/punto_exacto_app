import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/config/app_config.dart';

/// Envuelve google_sign_in 7: abre el selector de cuentas de Google
/// y devuelve el ID token que verifica nuestro backend.
class GoogleSignInService {
  bool _initialized = false;

  Future<void> _ensureInitialized() async {
    if (_initialized) return;
    await GoogleSignIn.instance.initialize(
      serverClientId: AppConfig.googleServerClientId,
    );
    _initialized = true;
  }

  /// Devuelve el ID token, o null si la persona canceló el selector.
  Future<String?> getIdToken() async {
    await _ensureInitialized();
    try {
      final account = await GoogleSignIn.instance.authenticate();
      return account.authentication.idToken;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) return null;
      rethrow;
    }
  }

  Future<void> signOut() async {
    await _ensureInitialized();
    await GoogleSignIn.instance.signOut();
  }
}
