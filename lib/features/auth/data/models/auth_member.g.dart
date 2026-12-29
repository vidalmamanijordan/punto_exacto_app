// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_member.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthMember _$AuthMemberFromJson(Map<String, dynamic> json) => _AuthMember(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  email: json['email'] as String,
  avatarUrl: json['avatar_url'] as String?,
);

Map<String, dynamic> _$AuthMemberToJson(_AuthMember instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'avatar_url': instance.avatarUrl,
    };
