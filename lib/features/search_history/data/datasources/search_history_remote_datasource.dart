import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../models/search_history_model.dart';

class SearchHistoryRemoteDataSource {
  final ApiClient _apiClient;

  SearchHistoryRemoteDataSource(this._apiClient);

  Future<List<SearchHistoryModel>> getHistory(String deviceId) async {
    try {
      final response = await _apiClient.dio.get(
        '/search-histories',
        queryParameters: {'device_id': deviceId},
      );

      final data = response.data['data'] as List;

      return data
          .map(
            (json) => SearchHistoryModel.fromJson(json as Map<String, dynamic>),
          )
          .toList();
    } on DioException catch (e) {
      throw _apiClient.handleError(e);
    }
  }

  /// Registra una búsqueda. No lanza excepción hacia arriba en caso
  /// de error de red — el historial es una característica secundaria,
  /// nunca debe interrumpir la experiencia de chat si falla.
  Future<void> logSearch({
    required String deviceId,
    required String searchText,
    int? placeId,
  }) async {
    try {
      await _apiClient.dio.post(
        '/search-histories',
        data: {
          'device_id': deviceId,
          'search_text': searchText,
          if (placeId != null) 'place_id': placeId,
        },
      );
    } catch (_) {
      // Silencioso a propósito: registrar el historial es
      // secundario, no debe afectar la conversación del usuario.
    }
  }

  Future<void> clearHistory(String deviceId) async {
    try {
      await _apiClient.dio.delete(
        '/search-histories/clear',
        data: {'device_id': deviceId},
      );
    } on DioException catch (e) {
      throw _apiClient.handleError(e);
    }
  }
}
