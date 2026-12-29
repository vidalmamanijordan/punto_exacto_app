// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MyRequest {

 String get code; String? get subject; String get status;@JsonKey(name: 'status_label') String get statusLabel;@JsonKey(name: 'resolved_by') String? get resolvedBy; String? get type; String? get area;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;
/// Create a copy of MyRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyRequestCopyWith<MyRequest> get copyWith => _$MyRequestCopyWithImpl<MyRequest>(this as MyRequest, _$identity);

  /// Serializes this MyRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MyRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyRequest&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.resolvedBy, _this.resolvedBy) || other.resolvedBy == _this.resolvedBy)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.area, _this.area) || other.area == _this.area)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MyRequest;
  return Object.hash(runtimeType,_this.code,_this.subject,_this.status,_this.statusLabel,_this.resolvedBy,_this.type,_this.area,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as MyRequest;
  return 'MyRequest(code: ${_this.code}, subject: ${_this.subject}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, resolvedBy: ${_this.resolvedBy}, type: ${_this.type}, area: ${_this.area}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $MyRequestCopyWith<$Res>  {
  factory $MyRequestCopyWith(MyRequest value, $Res Function(MyRequest) _then) = _$MyRequestCopyWithImpl;
@useResult
$Res call({
 String code, String? subject, String status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'resolved_by') String? resolvedBy, String? type, String? area,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class _$MyRequestCopyWithImpl<$Res>
    implements $MyRequestCopyWith<$Res> {
  _$MyRequestCopyWithImpl(this._self, this._then);

  final MyRequest _self;
  final $Res Function(MyRequest) _then;

/// Create a copy of MyRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? subject = freezed,Object? status = null,Object? statusLabel = null,Object? resolvedBy = freezed,Object? type = freezed,Object? area = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(MyRequest(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,resolvedBy: freezed == resolvedBy ? _self.resolvedBy : resolvedBy // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,area: freezed == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [MyRequest].
extension MyRequestPatterns on MyRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MyRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MyRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MyRequest value)  $default,){
final _that = this;
switch (_that) {
case _MyRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MyRequest value)?  $default,){
final _that = this;
switch (_that) {
case _MyRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String? subject,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'resolved_by')  String? resolvedBy,  String? type,  String? area, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MyRequest() when $default != null:
return $default(_that.code,_that.subject,_that.status,_that.statusLabel,_that.resolvedBy,_that.type,_that.area,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String? subject,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'resolved_by')  String? resolvedBy,  String? type,  String? area, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _MyRequest():
return $default(_that.code,_that.subject,_that.status,_that.statusLabel,_that.resolvedBy,_that.type,_that.area,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String? subject,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'resolved_by')  String? resolvedBy,  String? type,  String? area, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _MyRequest() when $default != null:
return $default(_that.code,_that.subject,_that.status,_that.statusLabel,_that.resolvedBy,_that.type,_that.area,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MyRequest implements MyRequest {
  const _MyRequest({required this.code, this.subject, required this.status, @JsonKey(name: 'status_label') required this.statusLabel, @JsonKey(name: 'resolved_by') this.resolvedBy, this.type, this.area, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt});
  factory _MyRequest.fromJson(Map<String, dynamic> json) => _$MyRequestFromJson(json);

@override final  String code;
@override final  String? subject;
@override final  String status;
@override@JsonKey(name: 'status_label') final  String statusLabel;
@override@JsonKey(name: 'resolved_by') final  String? resolvedBy;
@override final  String? type;
@override final  String? area;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;

/// Create a copy of MyRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MyRequestCopyWith<_MyRequest> get copyWith => __$MyRequestCopyWithImpl<_MyRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MyRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyRequest&&(identical(other.code, code) || other.code == code)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.resolvedBy, resolvedBy) || other.resolvedBy == resolvedBy)&&(identical(other.type, type) || other.type == type)&&(identical(other.area, area) || other.area == area)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,subject,status,statusLabel,resolvedBy,type,area,createdAt,updatedAt);
}

@override
String toString() {
    return 'MyRequest(code: $code, subject: $subject, status: $status, statusLabel: $statusLabel, resolvedBy: $resolvedBy, type: $type, area: $area, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$MyRequestCopyWith<$Res> implements $MyRequestCopyWith<$Res> {
  factory _$MyRequestCopyWith(_MyRequest value, $Res Function(_MyRequest) _then) = __$MyRequestCopyWithImpl;
@override @useResult
$Res call({
 String code, String? subject, String status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'resolved_by') String? resolvedBy, String? type, String? area,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class __$MyRequestCopyWithImpl<$Res>
    implements _$MyRequestCopyWith<$Res> {
  __$MyRequestCopyWithImpl(this._self, this._then);

  final _MyRequest _self;
  final $Res Function(_MyRequest) _then;

/// Create a copy of MyRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? subject = freezed,Object? status = null,Object? statusLabel = null,Object? resolvedBy = freezed,Object? type = freezed,Object? area = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_MyRequest(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,resolvedBy: freezed == resolvedBy ? _self.resolvedBy : resolvedBy // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,area: freezed == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$MyRequestEvent {

 String get type; String get label; String? get body;/// you | assistant | staff | system
 String get actor;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of MyRequestEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyRequestEventCopyWith<MyRequestEvent> get copyWith => _$MyRequestEventCopyWithImpl<MyRequestEvent>(this as MyRequestEvent, _$identity);

  /// Serializes this MyRequestEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MyRequestEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyRequestEvent&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.actor, _this.actor) || other.actor == _this.actor)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MyRequestEvent;
  return Object.hash(runtimeType,_this.type,_this.label,_this.body,_this.actor,_this.createdAt);
}

@override
String toString() {
  final _this = this as MyRequestEvent;
  return 'MyRequestEvent(type: ${_this.type}, label: ${_this.label}, body: ${_this.body}, actor: ${_this.actor}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $MyRequestEventCopyWith<$Res>  {
  factory $MyRequestEventCopyWith(MyRequestEvent value, $Res Function(MyRequestEvent) _then) = _$MyRequestEventCopyWithImpl;
@useResult
$Res call({
 String type, String label, String? body, String actor,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$MyRequestEventCopyWithImpl<$Res>
    implements $MyRequestEventCopyWith<$Res> {
  _$MyRequestEventCopyWithImpl(this._self, this._then);

  final MyRequestEvent _self;
  final $Res Function(MyRequestEvent) _then;

/// Create a copy of MyRequestEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? label = null,Object? body = freezed,Object? actor = null,Object? createdAt = null,}) {
  return _then(MyRequestEvent(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,actor: null == actor ? _self.actor : actor // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [MyRequestEvent].
extension MyRequestEventPatterns on MyRequestEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MyRequestEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MyRequestEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MyRequestEvent value)  $default,){
final _that = this;
switch (_that) {
case _MyRequestEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MyRequestEvent value)?  $default,){
final _that = this;
switch (_that) {
case _MyRequestEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  String label,  String? body,  String actor, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MyRequestEvent() when $default != null:
return $default(_that.type,_that.label,_that.body,_that.actor,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  String label,  String? body,  String actor, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _MyRequestEvent():
return $default(_that.type,_that.label,_that.body,_that.actor,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  String label,  String? body,  String actor, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _MyRequestEvent() when $default != null:
return $default(_that.type,_that.label,_that.body,_that.actor,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MyRequestEvent implements MyRequestEvent {
  const _MyRequestEvent({required this.type, required this.label, this.body, required this.actor, @JsonKey(name: 'created_at') required this.createdAt});
  factory _MyRequestEvent.fromJson(Map<String, dynamic> json) => _$MyRequestEventFromJson(json);

@override final  String type;
@override final  String label;
@override final  String? body;
/// you | assistant | staff | system
@override final  String actor;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of MyRequestEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MyRequestEventCopyWith<_MyRequestEvent> get copyWith => __$MyRequestEventCopyWithImpl<_MyRequestEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MyRequestEventToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyRequestEvent&&(identical(other.type, type) || other.type == type)&&(identical(other.label, label) || other.label == label)&&(identical(other.body, body) || other.body == body)&&(identical(other.actor, actor) || other.actor == actor)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,label,body,actor,createdAt);
}

@override
String toString() {
    return 'MyRequestEvent(type: $type, label: $label, body: $body, actor: $actor, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$MyRequestEventCopyWith<$Res> implements $MyRequestEventCopyWith<$Res> {
  factory _$MyRequestEventCopyWith(_MyRequestEvent value, $Res Function(_MyRequestEvent) _then) = __$MyRequestEventCopyWithImpl;
@override @useResult
$Res call({
 String type, String label, String? body, String actor,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$MyRequestEventCopyWithImpl<$Res>
    implements _$MyRequestEventCopyWith<$Res> {
  __$MyRequestEventCopyWithImpl(this._self, this._then);

  final _MyRequestEvent _self;
  final $Res Function(_MyRequestEvent) _then;

/// Create a copy of MyRequestEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? label = null,Object? body = freezed,Object? actor = null,Object? createdAt = null,}) {
  return _then(_MyRequestEvent(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,actor: null == actor ? _self.actor : actor // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$MyRequestDetail {

 String get code; String? get subject; String get status;@JsonKey(name: 'status_label') String get statusLabel;@JsonKey(name: 'resolved_by') String? get resolvedBy; String? get type; String? get area; String? get message;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;@JsonKey(name: 'resolved_at') DateTime? get resolvedAt;@JsonKey(name: 'closed_at') DateTime? get closedAt; List<MyRequestEvent> get events;
/// Create a copy of MyRequestDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyRequestDetailCopyWith<MyRequestDetail> get copyWith => _$MyRequestDetailCopyWithImpl<MyRequestDetail>(this as MyRequestDetail, _$identity);

  /// Serializes this MyRequestDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MyRequestDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyRequestDetail&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.resolvedBy, _this.resolvedBy) || other.resolvedBy == _this.resolvedBy)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.area, _this.area) || other.area == _this.area)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.resolvedAt, _this.resolvedAt) || other.resolvedAt == _this.resolvedAt)&&(identical(other.closedAt, _this.closedAt) || other.closedAt == _this.closedAt)&&const DeepCollectionEquality().equals(other.events, _this.events));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MyRequestDetail;
  return Object.hash(runtimeType,_this.code,_this.subject,_this.status,_this.statusLabel,_this.resolvedBy,_this.type,_this.area,_this.message,_this.createdAt,_this.updatedAt,_this.resolvedAt,_this.closedAt,const DeepCollectionEquality().hash(_this.events));
}

@override
String toString() {
  final _this = this as MyRequestDetail;
  return 'MyRequestDetail(code: ${_this.code}, subject: ${_this.subject}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, resolvedBy: ${_this.resolvedBy}, type: ${_this.type}, area: ${_this.area}, message: ${_this.message}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, resolvedAt: ${_this.resolvedAt}, closedAt: ${_this.closedAt}, events: ${_this.events})';
}


}

/// @nodoc
abstract mixin class $MyRequestDetailCopyWith<$Res>  {
  factory $MyRequestDetailCopyWith(MyRequestDetail value, $Res Function(MyRequestDetail) _then) = _$MyRequestDetailCopyWithImpl;
@useResult
$Res call({
 String code, String? subject, String status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'resolved_by') String? resolvedBy, String? type, String? area, String? message,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'resolved_at') DateTime? resolvedAt,@JsonKey(name: 'closed_at') DateTime? closedAt, List<MyRequestEvent> events
});




}
/// @nodoc
class _$MyRequestDetailCopyWithImpl<$Res>
    implements $MyRequestDetailCopyWith<$Res> {
  _$MyRequestDetailCopyWithImpl(this._self, this._then);

  final MyRequestDetail _self;
  final $Res Function(MyRequestDetail) _then;

/// Create a copy of MyRequestDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? subject = freezed,Object? status = null,Object? statusLabel = null,Object? resolvedBy = freezed,Object? type = freezed,Object? area = freezed,Object? message = freezed,Object? createdAt = null,Object? updatedAt = null,Object? resolvedAt = freezed,Object? closedAt = freezed,Object? events = null,}) {
  return _then(MyRequestDetail(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,resolvedBy: freezed == resolvedBy ? _self.resolvedBy : resolvedBy // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,area: freezed == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,resolvedAt: freezed == resolvedAt ? _self.resolvedAt : resolvedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,closedAt: freezed == closedAt ? _self.closedAt : closedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as List<MyRequestEvent>,
  ));
}

}


/// Adds pattern-matching-related methods to [MyRequestDetail].
extension MyRequestDetailPatterns on MyRequestDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MyRequestDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MyRequestDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MyRequestDetail value)  $default,){
final _that = this;
switch (_that) {
case _MyRequestDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MyRequestDetail value)?  $default,){
final _that = this;
switch (_that) {
case _MyRequestDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String? subject,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'resolved_by')  String? resolvedBy,  String? type,  String? area,  String? message, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'resolved_at')  DateTime? resolvedAt, @JsonKey(name: 'closed_at')  DateTime? closedAt,  List<MyRequestEvent> events)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MyRequestDetail() when $default != null:
return $default(_that.code,_that.subject,_that.status,_that.statusLabel,_that.resolvedBy,_that.type,_that.area,_that.message,_that.createdAt,_that.updatedAt,_that.resolvedAt,_that.closedAt,_that.events);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String? subject,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'resolved_by')  String? resolvedBy,  String? type,  String? area,  String? message, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'resolved_at')  DateTime? resolvedAt, @JsonKey(name: 'closed_at')  DateTime? closedAt,  List<MyRequestEvent> events)  $default,) {final _that = this;
switch (_that) {
case _MyRequestDetail():
return $default(_that.code,_that.subject,_that.status,_that.statusLabel,_that.resolvedBy,_that.type,_that.area,_that.message,_that.createdAt,_that.updatedAt,_that.resolvedAt,_that.closedAt,_that.events);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String? subject,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'resolved_by')  String? resolvedBy,  String? type,  String? area,  String? message, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'resolved_at')  DateTime? resolvedAt, @JsonKey(name: 'closed_at')  DateTime? closedAt,  List<MyRequestEvent> events)?  $default,) {final _that = this;
switch (_that) {
case _MyRequestDetail() when $default != null:
return $default(_that.code,_that.subject,_that.status,_that.statusLabel,_that.resolvedBy,_that.type,_that.area,_that.message,_that.createdAt,_that.updatedAt,_that.resolvedAt,_that.closedAt,_that.events);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MyRequestDetail implements MyRequestDetail {
  const _MyRequestDetail({required this.code, this.subject, required this.status, @JsonKey(name: 'status_label') required this.statusLabel, @JsonKey(name: 'resolved_by') this.resolvedBy, this.type, this.area, this.message, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'resolved_at') this.resolvedAt, @JsonKey(name: 'closed_at') this.closedAt,  List<MyRequestEvent> events = const []}): _events = events;
  factory _MyRequestDetail.fromJson(Map<String, dynamic> json) => _$MyRequestDetailFromJson(json);

@override final  String code;
@override final  String? subject;
@override final  String status;
@override@JsonKey(name: 'status_label') final  String statusLabel;
@override@JsonKey(name: 'resolved_by') final  String? resolvedBy;
@override final  String? type;
@override final  String? area;
@override final  String? message;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override@JsonKey(name: 'resolved_at') final  DateTime? resolvedAt;
@override@JsonKey(name: 'closed_at') final  DateTime? closedAt;
 final  List<MyRequestEvent> _events;
@override@JsonKey() List<MyRequestEvent> get events {
  if (_events is EqualUnmodifiableListView) return _events;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_events);
}


/// Create a copy of MyRequestDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MyRequestDetailCopyWith<_MyRequestDetail> get copyWith => __$MyRequestDetailCopyWithImpl<_MyRequestDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MyRequestDetailToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyRequestDetail&&(identical(other.code, code) || other.code == code)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.resolvedBy, resolvedBy) || other.resolvedBy == resolvedBy)&&(identical(other.type, type) || other.type == type)&&(identical(other.area, area) || other.area == area)&&(identical(other.message, message) || other.message == message)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.resolvedAt, resolvedAt) || other.resolvedAt == resolvedAt)&&(identical(other.closedAt, closedAt) || other.closedAt == closedAt)&&const DeepCollectionEquality().equals(other.events, _events));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,subject,status,statusLabel,resolvedBy,type,area,message,createdAt,updatedAt,resolvedAt,closedAt,const DeepCollectionEquality().hash(_events));
}

@override
String toString() {
    return 'MyRequestDetail(code: $code, subject: $subject, status: $status, statusLabel: $statusLabel, resolvedBy: $resolvedBy, type: $type, area: $area, message: $message, createdAt: $createdAt, updatedAt: $updatedAt, resolvedAt: $resolvedAt, closedAt: $closedAt, events: $events)';
}


}

/// @nodoc
abstract mixin class _$MyRequestDetailCopyWith<$Res> implements $MyRequestDetailCopyWith<$Res> {
  factory _$MyRequestDetailCopyWith(_MyRequestDetail value, $Res Function(_MyRequestDetail) _then) = __$MyRequestDetailCopyWithImpl;
@override @useResult
$Res call({
 String code, String? subject, String status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'resolved_by') String? resolvedBy, String? type, String? area, String? message,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'resolved_at') DateTime? resolvedAt,@JsonKey(name: 'closed_at') DateTime? closedAt, List<MyRequestEvent> events
});




}
/// @nodoc
class __$MyRequestDetailCopyWithImpl<$Res>
    implements _$MyRequestDetailCopyWith<$Res> {
  __$MyRequestDetailCopyWithImpl(this._self, this._then);

  final _MyRequestDetail _self;
  final $Res Function(_MyRequestDetail) _then;

/// Create a copy of MyRequestDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? subject = freezed,Object? status = null,Object? statusLabel = null,Object? resolvedBy = freezed,Object? type = freezed,Object? area = freezed,Object? message = freezed,Object? createdAt = null,Object? updatedAt = null,Object? resolvedAt = freezed,Object? closedAt = freezed,Object? events = null,}) {
  return _then(_MyRequestDetail(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,resolvedBy: freezed == resolvedBy ? _self.resolvedBy : resolvedBy // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,area: freezed == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,resolvedAt: freezed == resolvedAt ? _self.resolvedAt : resolvedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,closedAt: freezed == closedAt ? _self.closedAt : closedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,events: null == events ? _self._events : events // ignore: cast_nullable_to_non_nullable
as List<MyRequestEvent>,
  ));
}


}

// dart format on
