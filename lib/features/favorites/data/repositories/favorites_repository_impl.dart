import '../../domain/repositories/favorites_repository.dart';
import '../datasources/favorites_remote_datasource.dart';
import '../models/favorite_model.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final FavoritesRemoteDataSource _remoteDataSource;

  FavoritesRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<FavoriteModel>> getFavorites(String deviceId) {
    return _remoteDataSource.getFavorites(deviceId);
  }

  @override
  Future<FavoriteModel> addFavorite({
    required String deviceId,
    required int placeId,
  }) {
    return _remoteDataSource.addFavorite(deviceId: deviceId, placeId: placeId);
  }

  @override
  Future<void> removeFavorite({
    required String deviceId,
    required int placeId,
  }) {
    return _remoteDataSource.removeFavorite(
      deviceId: deviceId,
      placeId: placeId,
    );
  }
}
