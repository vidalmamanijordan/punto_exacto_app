import 'package:freezed_annotation/freezed_annotation.dart';

part 'my_request.freezed.dart';
part 'my_request.g.dart';

/// Resumen de una solicitud, para la lista.
@freezed
abstract class MyRequest with _$MyRequest {
  const factory MyRequest({
    required String code,
    String? subject,
    required String status,
    @JsonKey(name: 'status_label') required String statusLabel,
    @JsonKey(name: 'resolved_by') String? resolvedBy,
    String? type,
    String? area,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _MyRequest;

  factory MyRequest.fromJson(Map<String, dynamic> json) =>
      _$MyRequestFromJson(json);
}

/// Un paso del historial. El servidor ya entrega el texto listo
/// (label) y solo los eventos que le corresponde ver a la persona.
@freezed
abstract class MyRequestEvent with _$MyRequestEvent {
  const factory MyRequestEvent({
    required String type,
    required String label,
    String? body,

    /// you | assistant | staff | system
    required String actor,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _MyRequestEvent;

  factory MyRequestEvent.fromJson(Map<String, dynamic> json) =>
      _$MyRequestEventFromJson(json);
}

/// Detalle de una solicitud, con su historial.
@freezed
abstract class MyRequestDetail with _$MyRequestDetail {
  const factory MyRequestDetail({
    required String code,
    String? subject,
    required String status,
    @JsonKey(name: 'status_label') required String statusLabel,
    @JsonKey(name: 'resolved_by') String? resolvedBy,
    String? type,
    String? area,
    String? message,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    @JsonKey(name: 'resolved_at') DateTime? resolvedAt,
    @JsonKey(name: 'closed_at') DateTime? closedAt,
    @Default([]) List<MyRequestEvent> events,
  }) = _MyRequestDetail;

  factory MyRequestDetail.fromJson(Map<String, dynamic> json) =>
      _$MyRequestDetailFromJson(json);
}
