// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SupportIncidentType _$SupportIncidentTypeFromJson(Map<String, dynamic> json) =>
    _SupportIncidentType(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      handlingMode: json['handling_mode'] as String?,
    );

Map<String, dynamic> _$SupportIncidentTypeToJson(
  _SupportIncidentType instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'handling_mode': instance.handlingMode,
};

_SupportIncidentRef _$SupportIncidentRefFromJson(Map<String, dynamic> json) =>
    _SupportIncidentRef(
      code: json['code'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$SupportIncidentRefToJson(_SupportIncidentRef instance) =>
    <String, dynamic>{'code': instance.code, 'status': instance.status};

_SupportInfo _$SupportInfoFromJson(Map<String, dynamic> json) => _SupportInfo(
  step: json['step'] as String,
  incidentType: json['incident_type'] == null
      ? null
      : SupportIncidentType.fromJson(
          json['incident_type'] as Map<String, dynamic>,
        ),
  incident: json['incident'] == null
      ? null
      : SupportIncidentRef.fromJson(json['incident'] as Map<String, dynamic>),
  options:
      (json['options'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  requiresPhoto: json['requires_photo'] as bool? ?? false,
);

Map<String, dynamic> _$SupportInfoToJson(_SupportInfo instance) =>
    <String, dynamic>{
      'step': instance.step,
      'incident_type': instance.incidentType,
      'incident': instance.incident,
      'options': instance.options,
      'requires_photo': instance.requiresPhoto,
    };
