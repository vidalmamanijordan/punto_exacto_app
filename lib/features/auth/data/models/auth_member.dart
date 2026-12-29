import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_member.freezed.dart';
part 'auth_member.g.dart';

/// Datos básicos de la cuenta con la que se inició sesión.
@freezed
abstract class AuthMember with _$AuthMember {
  const factory AuthMember({
    required int id,
    required String name,
    required String email,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
  }) = _AuthMember;

  factory AuthMember.fromJson(Map<String, dynamic> json) =>
      _$AuthMemberFromJson(json);
}
