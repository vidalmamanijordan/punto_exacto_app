import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../support/data/models/support_info.dart';
import 'faq_model.dart';
import 'knowledge_base_model.dart';
import 'place_model.dart';

part 'chat_response.freezed.dart';
part 'chat_response.g.dart';

@freezed
abstract class ChatResponse with _$ChatResponse {
  const factory ChatResponse({
    required bool success,
    required String message,
    required ChatResponseData data,

    /// Sesión del flujo de soporte (la envía solo el backend de soporte).
    @JsonKey(name: 'session_id') String? sessionId,
  }) = _ChatResponse;

  factory ChatResponse.fromJson(Map<String, dynamic> json) =>
      _$ChatResponseFromJson(json);
}

@freezed
abstract class ChatResponseData with _$ChatResponseData {
  const factory ChatResponseData({
    PlaceModel? place,
    @Default([]) List<FaqModel> faqs,
    @JsonKey(name: 'knowledge_base')
    @Default([])
    List<KnowledgeBaseModel> knowledgeBase,
    required String intent,

    /// Paso del flujo de soporte, si la respuesta viene de ese flujo.
    SupportInfo? support,
  }) = _ChatResponseData;

  factory ChatResponseData.fromJson(Map<String, dynamic> json) =>
      _$ChatResponseDataFromJson(json);
}
