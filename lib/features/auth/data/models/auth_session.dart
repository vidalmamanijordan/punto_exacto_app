import 'auth_member.dart';

/// Lo que devuelve el backend al iniciar sesión: el token de acceso
/// y los datos de la cuenta.
class AuthSession {
  final String token;
  final AuthMember member;

  const AuthSession({required this.token, required this.member});
}
