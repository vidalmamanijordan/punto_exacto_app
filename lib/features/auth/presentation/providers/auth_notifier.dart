import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/auth/auth_providers.dart';
import '../../data/datasources/auth_member_storage.dart';
import '../../data/datasources/google_sign_in_service.dart';
import 'auth_data_providers.dart';
import 'auth_state.dart';

final googleSignInServiceProvider = Provider<GoogleSignInService>((ref) {
  return GoogleSignInService();
});

final authMemberStorageProvider = Provider<AuthMemberStorage>((ref) {
  return AuthMemberStorage();
});

final authNotifierProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    Future.microtask(restore);
    return const AuthState();
  }

  /// Revisa si ya hay una sesión guardada en el dispositivo.
  Future<void> restore() async {
    final token = await ref.read(tokenStorageProvider).read();
    final member = await ref.read(authMemberStorageProvider).read();

    if (token != null && member != null) {
      state = AuthState(status: AuthStatus.signedIn, member: member);
    } else {
      await ref.read(tokenStorageProvider).clear();
      await ref.read(authMemberStorageProvider).clear();
      state = const AuthState(status: AuthStatus.signedOut);
    }
  }

  Future<bool> signIn() async {
    if (state.isLoading) return false;
    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final idToken = await ref.read(googleSignInServiceProvider).getIdToken();

      if (idToken == null) {
        // La persona cerró el selector de cuentas.
        state = state.copyWith(isLoading: false);
        return false;
      }

      final session = await ref
          .read(authRepositoryProvider)
          .loginWithGoogle(
            idToken: idToken,
            deviceName: defaultTargetPlatform.name,
          );

      await ref.read(tokenStorageProvider).save(session.token);
      await ref.read(authMemberStorageProvider).save(session.member);

      state = AuthState(status: AuthStatus.signedIn, member: session.member);
      return true;
    } on GoogleSignInException catch (e) {
      debugPrint('Google sign-in error: ${e.code} ${e.description}');
      state = state.copyWith(
        isLoading: false,
        error: 'No se pudo iniciar sesión con Google. Inténtalo de nuevo.',
      );
      return false;
    } catch (e) {
      debugPrint('Login error: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<void> signOut() async {
    state = state.copyWith(isLoading: true, clearError: true);

    // Revocar en el servidor mientras el token todavía existe.
    try {
      await ref.read(authRepositoryProvider).logout();
    } catch (_) {
      // Si falla (sin red, token vencido) igual cerramos la sesión local.
    }

    try {
      await ref.read(googleSignInServiceProvider).signOut();
    } catch (_) {}

    await ref.read(tokenStorageProvider).clear();
    await ref.read(authMemberStorageProvider).clear();

    state = const AuthState(status: AuthStatus.signedOut);
  }
}
