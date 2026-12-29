// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_member.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuthMember {

 int get id; String get name; String get email;@JsonKey(name: 'avatar_url') String? get avatarUrl;
/// Create a copy of AuthMember
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthMemberCopyWith<AuthMember> get copyWith => _$AuthMemberCopyWithImpl<AuthMember>(this as AuthMember, _$identity);

  /// Serializes this AuthMember to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuthMember;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthMember&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.avatarUrl, _this.avatarUrl) || other.avatarUrl == _this.avatarUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuthMember;
  return Object.hash(runtimeType,_this.id,_this.name,_this.email,_this.avatarUrl);
}

@override
String toString() {
  final _this = this as AuthMember;
  return 'AuthMember(id: ${_this.id}, name: ${_this.name}, email: ${_this.email}, avatarUrl: ${_this.avatarUrl})';
}


}

/// @nodoc
abstract mixin class $AuthMemberCopyWith<$Res>  {
  factory $AuthMemberCopyWith(AuthMember value, $Res Function(AuthMember) _then) = _$AuthMemberCopyWithImpl;
@useResult
$Res call({
 int id, String name, String email,@JsonKey(name: 'avatar_url') String? avatarUrl
});




}
/// @nodoc
class _$AuthMemberCopyWithImpl<$Res>
    implements $AuthMemberCopyWith<$Res> {
  _$AuthMemberCopyWithImpl(this._self, this._then);

  final AuthMember _self;
  final $Res Function(AuthMember) _then;

/// Create a copy of AuthMember
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? email = null,Object? avatarUrl = freezed,}) {
  return _then(AuthMember(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthMember].
extension AuthMemberPatterns on AuthMember {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthMember value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthMember() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthMember value)  $default,){
final _that = this;
switch (_that) {
case _AuthMember():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthMember value)?  $default,){
final _that = this;
switch (_that) {
case _AuthMember() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String email, @JsonKey(name: 'avatar_url')  String? avatarUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthMember() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.avatarUrl);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String email, @JsonKey(name: 'avatar_url')  String? avatarUrl)  $default,) {final _that = this;
switch (_that) {
case _AuthMember():
return $default(_that.id,_that.name,_that.email,_that.avatarUrl);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String email, @JsonKey(name: 'avatar_url')  String? avatarUrl)?  $default,) {final _that = this;
switch (_that) {
case _AuthMember() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.avatarUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthMember implements AuthMember {
  const _AuthMember({required this.id, required this.name, required this.email, @JsonKey(name: 'avatar_url') this.avatarUrl});
  factory _AuthMember.fromJson(Map<String, dynamic> json) => _$AuthMemberFromJson(json);

@override final  int id;
@override final  String name;
@override final  String email;
@override@JsonKey(name: 'avatar_url') final  String? avatarUrl;

/// Create a copy of AuthMember
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthMemberCopyWith<_AuthMember> get copyWith => __$AuthMemberCopyWithImpl<_AuthMember>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthMemberToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthMember&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,email,avatarUrl);
}

@override
String toString() {
    return 'AuthMember(id: $id, name: $name, email: $email, avatarUrl: $avatarUrl)';
}


}

/// @nodoc
abstract mixin class _$AuthMemberCopyWith<$Res> implements $AuthMemberCopyWith<$Res> {
  factory _$AuthMemberCopyWith(_AuthMember value, $Res Function(_AuthMember) _then) = __$AuthMemberCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String email,@JsonKey(name: 'avatar_url') String? avatarUrl
});




}
/// @nodoc
class __$AuthMemberCopyWithImpl<$Res>
    implements _$AuthMemberCopyWith<$Res> {
  __$AuthMemberCopyWithImpl(this._self, this._then);

  final _AuthMember _self;
  final $Res Function(_AuthMember) _then;

/// Create a copy of AuthMember
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? email = null,Object? avatarUrl = freezed,}) {
  return _then(_AuthMember(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
