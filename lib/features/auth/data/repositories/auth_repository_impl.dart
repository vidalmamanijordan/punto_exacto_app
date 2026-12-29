import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/auth_session.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepositoryImpl(this._remoteDataSource);

  @override
  Future<AuthSession> loginWithGoogle({
    required String idToken,
    String? deviceName,
  }) {
    return _remoteDataSource.loginWithGoogle(
      idToken: idToken,
      deviceName: deviceName,
    );
  }

  @override
  Future<void> logout() => _remoteDataSource.logout();
}
