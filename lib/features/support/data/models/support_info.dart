import 'package:freezed_annotation/freezed_annotation.dart';

part 'support_info.freezed.dart';
part 'support_info.g.dart';

/// Tipo de incidencia detectado por el backend.
@freezed
abstract class SupportIncidentType with _$SupportIncidentType {
  const factory SupportIncidentType({
    required int id,
    required String name,
    @JsonKey(name: 'handling_mode') String? handlingMode,
  }) = _SupportIncidentType;

  factory SupportIncidentType.fromJson(Map<String, dynamic> json) =>
      _$SupportIncidentTypeFromJson(json);
}

/// Referencia corta a una incidencia ya registrada.
@freezed
abstract class SupportIncidentRef with _$SupportIncidentRef {
  const factory SupportIncidentRef({
    required String code,
    required String status,
  }) = _SupportIncidentRef;

  factory SupportIncidentRef.fromJson(Map<String, dynamic> json) =>
      _$SupportIncidentRefFromJson(json);
}

/// Parte `data.support` de la respuesta del chat: en qué paso del flujo
/// de soporte va la conversación.
@freezed
abstract class SupportInfo with _$SupportInfo {
  const factory SupportInfo({
    required String step,
    @JsonKey(name: 'incident_type') SupportIncidentType? incidentType,
    SupportIncidentRef? incident,
    @Default([]) List<String> options,
    @JsonKey(name: 'requires_photo') @Default(false) bool requiresPhoto,
  }) = _SupportInfo;

  factory SupportInfo.fromJson(Map<String, dynamic> json) =>
      _$SupportInfoFromJson(json);
}
