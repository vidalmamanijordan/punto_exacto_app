import 'package:dio/dio.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/network/api_client.dart';
import '../../../ai_chat/data/models/chat_response.dart';
import '../models/my_request.dart';
import '../models/my_requests_page.dart';

class SupportRemoteDataSource {
  final ApiClient _apiClient;

  SupportRemoteDataSource(this._apiClient);

  /// POST /support/chat/photo: envía la foto del DNI de la solicitud en curso.
  Future<ChatResponse> uploadDniPhoto({
    required String sessionId,
    required String filePath,
    String? clientMessageId,
  }) async {
    try {
      final form = FormData.fromMap({
        'session_id': sessionId,
        'client_message_id': ?clientMessageId,
        'photo': await MultipartFile.fromFile(filePath),
      });

      final response = await _apiClient.dio.post(
        '/support/chat/photo',
        data: form,
        options: Options(
          // Anula el "application/json" por defecto del cliente.
          contentType: Headers.multipartFormDataContentType,
          sendTimeout: AppConfig.uploadTimeout,
          receiveTimeout: AppConfig.uploadTimeout,
        ),
      );

      return ChatResponse.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw _apiClient.handleError(e);
    }
  }

  /// GET /support/my-requests: solicitudes de la persona con sesión iniciada.
  Future<MyRequestsPage> getMyRequests({int page = 1}) async {
    try {
      final response = await _apiClient.dio.get(
        '/support/my-requests',
        queryParameters: {'page': page},
      );

      final body = response.data as Map<String, dynamic>;
      final meta = body['meta'] as Map<String, dynamic>;

      return MyRequestsPage(
        items: (body['data'] as List)
            .map((e) => MyRequest.fromJson(e as Map<String, dynamic>))
            .toList(),
        currentPage: meta['current_page'] as int,
        lastPage: meta['last_page'] as int,
      );
    } on DioException catch (e) {
      throw _apiClient.handleError(e);
    }
  }

  /// GET /support/my-requests/{code}: detalle con su historial.
  Future<MyRequestDetail> getMyRequest(String code) async {
    try {
      final response = await _apiClient.dio.get('/support/my-requests/$code');

      return MyRequestDetail.fromJson(
        response.data['data'] as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw _apiClient.handleError(e);
    }
  }
}
