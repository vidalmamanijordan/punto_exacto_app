import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../models/favorite_model.dart';

class FavoritesRemoteDataSource {
  final ApiClient _apiClient;

  FavoritesRemoteDataSource(this._apiClient);

  Future<List<FavoriteModel>> getFavorites(String deviceId) async {
    try {
      final response = await _apiClient.dio.get(
        '/favorites',
        queryParameters: {'device_id': deviceId},
      );

      final data = response.data['data'] as List;

      return data
          .map((json) => FavoriteModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw _apiClient.handleError(e);
    }
  }

  Future<FavoriteModel> addFavorite({
    required String deviceId,
    required int placeId,
  }) async {
    try {
      final response = await _apiClient.dio.post(
        '/favorites',
        data: {'device_id': deviceId, 'place_id': placeId},
      );

      return FavoriteModel.fromJson(
        response.data['data'] as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw _apiClient.handleError(e);
    }
  }

  Future<void> removeFavorite({
    required String deviceId,
    required int placeId,
  }) async {
    try {
      await _apiClient.dio.delete(
        '/favorites/by-place/$placeId',
        data: {'device_id': deviceId},
      );
    } on DioException catch (e) {
      throw _apiClient.handleError(e);
    }
  }
}
