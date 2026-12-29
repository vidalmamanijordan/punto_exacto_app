// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MyRequest _$MyRequestFromJson(Map<String, dynamic> json) => _MyRequest(
  code: json['code'] as String,
  subject: json['subject'] as String?,
  status: json['status'] as String,
  statusLabel: json['status_label'] as String,
  resolvedBy: json['resolved_by'] as String?,
  type: json['type'] as String?,
  area: json['area'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$MyRequestToJson(_MyRequest instance) =>
    <String, dynamic>{
      'code': instance.code,
      'subject': instance.subject,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'resolved_by': instance.resolvedBy,
      'type': instance.type,
      'area': instance.area,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

_MyRequestEvent _$MyRequestEventFromJson(Map<String, dynamic> json) =>
    _MyRequestEvent(
      type: json['type'] as String,
      label: json['label'] as String,
      body: json['body'] as String?,
      actor: json['actor'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$MyRequestEventToJson(_MyRequestEvent instance) =>
    <String, dynamic>{
      'type': instance.type,
      'label': instance.label,
      'body': instance.body,
      'actor': instance.actor,
      'created_at': instance.createdAt.toIso8601String(),
    };

_MyRequestDetail _$MyRequestDetailFromJson(Map<String, dynamic> json) =>
    _MyRequestDetail(
      code: json['code'] as String,
      subject: json['subject'] as String?,
      status: json['status'] as String,
      statusLabel: json['status_label'] as String,
      resolvedBy: json['resolved_by'] as String?,
      type: json['type'] as String?,
      area: json['area'] as String?,
      message: json['message'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      resolvedAt: json['resolved_at'] == null
          ? null
          : DateTime.parse(json['resolved_at'] as String),
      closedAt: json['closed_at'] == null
          ? null
          : DateTime.parse(json['closed_at'] as String),
      events:
          (json['events'] as List<dynamic>?)
              ?.map((e) => MyRequestEvent.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$MyRequestDetailToJson(_MyRequestDetail instance) =>
    <String, dynamic>{
      'code': instance.code,
      'subject': instance.subject,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'resolved_by': instance.resolvedBy,
      'type': instance.type,
      'area': instance.area,
      'message': instance.message,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'resolved_at': instance.resolvedAt?.toIso8601String(),
      'closed_at': instance.closedAt?.toIso8601String(),
      'events': instance.events,
    };
