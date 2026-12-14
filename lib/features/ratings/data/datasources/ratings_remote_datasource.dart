import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';

class RatingsRemoteDataSource {
  final ApiClient _apiClient;

  RatingsRemoteDataSource(this._apiClient);

  Future<void> submitRating({
    required int placeId,
    required int rating,
    String? comment,
  }) async {
    try {
      await _apiClient.dio.post(
        '/ratings',
        data: {
          'place_id': placeId,
          'rating': rating,
          if (comment != null && comment.trim().isNotEmpty)
            'comment': comment.trim(),
        },
      );
    } on DioException catch (e) {
      throw _apiClient.handleError(e);
    }
  }
}
