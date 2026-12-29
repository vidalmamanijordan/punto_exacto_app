import '../../../ai_chat/data/models/chat_response.dart';
import '../../domain/repositories/support_repository.dart';
import '../datasources/support_remote_datasource.dart';
import '../models/my_request.dart';
import '../models/my_requests_page.dart';

class SupportRepositoryImpl implements SupportRepository {
  final SupportRemoteDataSource _remoteDataSource;

  SupportRepositoryImpl(this._remoteDataSource);

  @override
  Future<ChatResponse> uploadDniPhoto({
    required String sessionId,
    required String filePath,
    String? clientMessageId,
  }) {
    return _remoteDataSource.uploadDniPhoto(
      sessionId: sessionId,
      filePath: filePath,
      clientMessageId: clientMessageId,
    );
  }

  @override
  Future<MyRequestsPage> getMyRequests({int page = 1}) {
    return _remoteDataSource.getMyRequests(page: page);
  }

  @override
  Future<MyRequestDetail> getMyRequest(String code) {
    return _remoteDataSource.getMyRequest(code);
  }
}
