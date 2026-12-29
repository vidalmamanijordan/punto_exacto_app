import '../../../ai_chat/data/models/chat_response.dart';
import '../../data/models/my_request.dart';
import '../../data/models/my_requests_page.dart';

abstract class SupportRepository {
  Future<ChatResponse> uploadDniPhoto({
    required String sessionId,
    required String filePath,
    String? clientMessageId,
  });

  Future<MyRequestsPage> getMyRequests({int page = 1});

  Future<MyRequestDetail> getMyRequest(String code);
}
