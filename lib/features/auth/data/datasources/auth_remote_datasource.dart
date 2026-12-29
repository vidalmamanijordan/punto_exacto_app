import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../models/auth_member.dart';
import '../models/auth_session.dart';

class AuthRemoteDataSource {
  final ApiClient _apiClient;

  AuthRemoteDataSource(this._apiClient);

  /// POST /auth/google: canjea el ID token de Google por un token de sesión.
  Future<AuthSession> loginWithGoogle({
    required String idToken,
    String? deviceName,
  }) async {
    try {
      final response = await _apiClient.dio.post(
        '/auth/google',
        data: {'id_token': idToken, 'device_name': ?deviceName},
      );

      final data = response.data['data'] as Map<String, dynamic>;

      return AuthSession(
        token: data['token'] as String,
        member: AuthMember.fromJson(data['member'] as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      throw _apiClient.handleError(e);
    }
  }

  /// POST /auth/logout: revoca el token actual en el servidor.
  Future<void> logout() async {
    try {
      await _apiClient.dio.post('/auth/logout');
    } on DioException catch (e) {
      throw _apiClient.handleError(e);
    }
  }
}
