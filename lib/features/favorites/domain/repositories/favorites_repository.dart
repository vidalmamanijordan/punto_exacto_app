import '../../data/models/favorite_model.dart';

abstract class FavoritesRepository {
  Future<List<FavoriteModel>> getFavorites(String deviceId);

  Future<FavoriteModel> addFavorite({
    required String deviceId,
    required int placeId,
  });

  Future<void> removeFavorite({required String deviceId, required int placeId});
}
