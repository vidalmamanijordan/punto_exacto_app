// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'support_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SupportIncidentType {

 int get id; String get name;@JsonKey(name: 'handling_mode') String? get handlingMode;
/// Create a copy of SupportIncidentType
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupportIncidentTypeCopyWith<SupportIncidentType> get copyWith => _$SupportIncidentTypeCopyWithImpl<SupportIncidentType>(this as SupportIncidentType, _$identity);

  /// Serializes this SupportIncidentType to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupportIncidentType;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupportIncidentType&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.handlingMode, _this.handlingMode) || other.handlingMode == _this.handlingMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupportIncidentType;
  return Object.hash(runtimeType,_this.id,_this.name,_this.handlingMode);
}

@override
String toString() {
  final _this = this as SupportIncidentType;
  return 'SupportIncidentType(id: ${_this.id}, name: ${_this.name}, handlingMode: ${_this.handlingMode})';
}


}

/// @nodoc
abstract mixin class $SupportIncidentTypeCopyWith<$Res>  {
  factory $SupportIncidentTypeCopyWith(SupportIncidentType value, $Res Function(SupportIncidentType) _then) = _$SupportIncidentTypeCopyWithImpl;
@useResult
$Res call({
 int id, String name,@JsonKey(name: 'handling_mode') String? handlingMode
});




}
/// @nodoc
class _$SupportIncidentTypeCopyWithImpl<$Res>
    implements $SupportIncidentTypeCopyWith<$Res> {
  _$SupportIncidentTypeCopyWithImpl(this._self, this._then);

  final SupportIncidentType _self;
  final $Res Function(SupportIncidentType) _then;

/// Create a copy of SupportIncidentType
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? handlingMode = freezed,}) {
  return _then(SupportIncidentType(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,handlingMode: freezed == handlingMode ? _self.handlingMode : handlingMode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SupportIncidentType].
extension SupportIncidentTypePatterns on SupportIncidentType {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupportIncidentType value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupportIncidentType() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupportIncidentType value)  $default,){
final _that = this;
switch (_that) {
case _SupportIncidentType():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupportIncidentType value)?  $default,){
final _that = this;
switch (_that) {
case _SupportIncidentType() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'handling_mode')  String? handlingMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupportIncidentType() when $default != null:
return $default(_that.id,_that.name,_that.handlingMode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'handling_mode')  String? handlingMode)  $default,) {final _that = this;
switch (_that) {
case _SupportIncidentType():
return $default(_that.id,_that.name,_that.handlingMode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name, @JsonKey(name: 'handling_mode')  String? handlingMode)?  $default,) {final _that = this;
switch (_that) {
case _SupportIncidentType() when $default != null:
return $default(_that.id,_that.name,_that.handlingMode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SupportIncidentType implements SupportIncidentType {
  const _SupportIncidentType({required this.id, required this.name, @JsonKey(name: 'handling_mode') this.handlingMode});
  factory _SupportIncidentType.fromJson(Map<String, dynamic> json) => _$SupportIncidentTypeFromJson(json);

@override final  int id;
@override final  String name;
@override@JsonKey(name: 'handling_mode') final  String? handlingMode;

/// Create a copy of SupportIncidentType
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupportIncidentTypeCopyWith<_SupportIncidentType> get copyWith => __$SupportIncidentTypeCopyWithImpl<_SupportIncidentType>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupportIncidentTypeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupportIncidentType&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.handlingMode, handlingMode) || other.handlingMode == handlingMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,handlingMode);
}

@override
String toString() {
    return 'SupportIncidentType(id: $id, name: $name, handlingMode: $handlingMode)';
}


}

/// @nodoc
abstract mixin class _$SupportIncidentTypeCopyWith<$Res> implements $SupportIncidentTypeCopyWith<$Res> {
  factory _$SupportIncidentTypeCopyWith(_SupportIncidentType value, $Res Function(_SupportIncidentType) _then) = __$SupportIncidentTypeCopyWithImpl;
@override @useResult
$Res call({
 int id, String name,@JsonKey(name: 'handling_mode') String? handlingMode
});




}
/// @nodoc
class __$SupportIncidentTypeCopyWithImpl<$Res>
    implements _$SupportIncidentTypeCopyWith<$Res> {
  __$SupportIncidentTypeCopyWithImpl(this._self, this._then);

  final _SupportIncidentType _self;
  final $Res Function(_SupportIncidentType) _then;

/// Create a copy of SupportIncidentType
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? handlingMode = freezed,}) {
  return _then(_SupportIncidentType(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,handlingMode: freezed == handlingMode ? _self.handlingMode : handlingMode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SupportIncidentRef {

 String get code; String get status;
/// Create a copy of SupportIncidentRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupportIncidentRefCopyWith<SupportIncidentRef> get copyWith => _$SupportIncidentRefCopyWithImpl<SupportIncidentRef>(this as SupportIncidentRef, _$identity);

  /// Serializes this SupportIncidentRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupportIncidentRef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupportIncidentRef&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupportIncidentRef;
  return Object.hash(runtimeType,_this.code,_this.status);
}

@override
String toString() {
  final _this = this as SupportIncidentRef;
  return 'SupportIncidentRef(code: ${_this.code}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $SupportIncidentRefCopyWith<$Res>  {
  factory $SupportIncidentRefCopyWith(SupportIncidentRef value, $Res Function(SupportIncidentRef) _then) = _$SupportIncidentRefCopyWithImpl;
@useResult
$Res call({
 String code, String status
});




}
/// @nodoc
class _$SupportIncidentRefCopyWithImpl<$Res>
    implements $SupportIncidentRefCopyWith<$Res> {
  _$SupportIncidentRefCopyWithImpl(this._self, this._then);

  final SupportIncidentRef _self;
  final $Res Function(SupportIncidentRef) _then;

/// Create a copy of SupportIncidentRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? status = null,}) {
  return _then(SupportIncidentRef(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SupportIncidentRef].
extension SupportIncidentRefPatterns on SupportIncidentRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupportIncidentRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupportIncidentRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupportIncidentRef value)  $default,){
final _that = this;
switch (_that) {
case _SupportIncidentRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupportIncidentRef value)?  $default,){
final _that = this;
switch (_that) {
case _SupportIncidentRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupportIncidentRef() when $default != null:
return $default(_that.code,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String status)  $default,) {final _that = this;
switch (_that) {
case _SupportIncidentRef():
return $default(_that.code,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String status)?  $default,) {final _that = this;
switch (_that) {
case _SupportIncidentRef() when $default != null:
return $default(_that.code,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SupportIncidentRef implements SupportIncidentRef {
  const _SupportIncidentRef({required this.code, required this.status});
  factory _SupportIncidentRef.fromJson(Map<String, dynamic> json) => _$SupportIncidentRefFromJson(json);

@override final  String code;
@override final  String status;

/// Create a copy of SupportIncidentRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupportIncidentRefCopyWith<_SupportIncidentRef> get copyWith => __$SupportIncidentRefCopyWithImpl<_SupportIncidentRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupportIncidentRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupportIncidentRef&&(identical(other.code, code) || other.code == code)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,status);
}

@override
String toString() {
    return 'SupportIncidentRef(code: $code, status: $status)';
}


}

/// @nodoc
abstract mixin class _$SupportIncidentRefCopyWith<$Res> implements $SupportIncidentRefCopyWith<$Res> {
  factory _$SupportIncidentRefCopyWith(_SupportIncidentRef value, $Res Function(_SupportIncidentRef) _then) = __$SupportIncidentRefCopyWithImpl;
@override @useResult
$Res call({
 String code, String status
});




}
/// @nodoc
class __$SupportIncidentRefCopyWithImpl<$Res>
    implements _$SupportIncidentRefCopyWith<$Res> {
  __$SupportIncidentRefCopyWithImpl(this._self, this._then);

  final _SupportIncidentRef _self;
  final $Res Function(_SupportIncidentRef) _then;

/// Create a copy of SupportIncidentRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? status = null,}) {
  return _then(_SupportIncidentRef(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SupportInfo {

 String get step;@JsonKey(name: 'incident_type') SupportIncidentType? get incidentType; SupportIncidentRef? get incident; List<String> get options;@JsonKey(name: 'requires_photo') bool get requiresPhoto;
/// Create a copy of SupportInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupportInfoCopyWith<SupportInfo> get copyWith => _$SupportInfoCopyWithImpl<SupportInfo>(this as SupportInfo, _$identity);

  /// Serializes this SupportInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupportInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupportInfo&&(identical(other.step, _this.step) || other.step == _this.step)&&(identical(other.incidentType, _this.incidentType) || other.incidentType == _this.incidentType)&&(identical(other.incident, _this.incident) || other.incident == _this.incident)&&const DeepCollectionEquality().equals(other.options, _this.options)&&(identical(other.requiresPhoto, _this.requiresPhoto) || other.requiresPhoto == _this.requiresPhoto));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupportInfo;
  return Object.hash(runtimeType,_this.step,_this.incidentType,_this.incident,const DeepCollectionEquality().hash(_this.options),_this.requiresPhoto);
}

@override
String toString() {
  final _this = this as SupportInfo;
  return 'SupportInfo(step: ${_this.step}, incidentType: ${_this.incidentType}, incident: ${_this.incident}, options: ${_this.options}, requiresPhoto: ${_this.requiresPhoto})';
}


}

/// @nodoc
abstract mixin class $SupportInfoCopyWith<$Res>  {
  factory $SupportInfoCopyWith(SupportInfo value, $Res Function(SupportInfo) _then) = _$SupportInfoCopyWithImpl;
@useResult
$Res call({
 String step,@JsonKey(name: 'incident_type') SupportIncidentType? incidentType, SupportIncidentRef? incident, List<String> options,@JsonKey(name: 'requires_photo') bool requiresPhoto
});


$SupportIncidentTypeCopyWith<$Res>? get incidentType;$SupportIncidentRefCopyWith<$Res>? get incident;

}
/// @nodoc
class _$SupportInfoCopyWithImpl<$Res>
    implements $SupportInfoCopyWith<$Res> {
  _$SupportInfoCopyWithImpl(this._self, this._then);

  final SupportInfo _self;
  final $Res Function(SupportInfo) _then;

/// Create a copy of SupportInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,Object? incidentType = freezed,Object? incident = freezed,Object? options = null,Object? requiresPhoto = null,}) {
  return _then(SupportInfo(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as String,incidentType: freezed == incidentType ? _self.incidentType : incidentType // ignore: cast_nullable_to_non_nullable
as SupportIncidentType?,incident: freezed == incident ? _self.incident : incident // ignore: cast_nullable_to_non_nullable
as SupportIncidentRef?,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<String>,requiresPhoto: null == requiresPhoto ? _self.requiresPhoto : requiresPhoto // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of SupportInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SupportIncidentTypeCopyWith<$Res>? get incidentType {
    if (_self.incidentType == null) {
    return null;
  }

  return $SupportIncidentTypeCopyWith<$Res>(_self.incidentType!, (value) {
    return _then(_self.copyWith(incidentType: value));
  });
}/// Create a copy of SupportInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SupportIncidentRefCopyWith<$Res>? get incident {
    if (_self.incident == null) {
    return null;
  }

  return $SupportIncidentRefCopyWith<$Res>(_self.incident!, (value) {
    return _then(_self.copyWith(incident: value));
  });
}
}


/// Adds pattern-matching-related methods to [SupportInfo].
extension SupportInfoPatterns on SupportInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupportInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupportInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupportInfo value)  $default,){
final _that = this;
switch (_that) {
case _SupportInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupportInfo value)?  $default,){
final _that = this;
switch (_that) {
case _SupportInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String step, @JsonKey(name: 'incident_type')  SupportIncidentType? incidentType,  SupportIncidentRef? incident,  List<String> options, @JsonKey(name: 'requires_photo')  bool requiresPhoto)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupportInfo() when $default != null:
return $default(_that.step,_that.incidentType,_that.incident,_that.options,_that.requiresPhoto);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String step, @JsonKey(name: 'incident_type')  SupportIncidentType? incidentType,  SupportIncidentRef? incident,  List<String> options, @JsonKey(name: 'requires_photo')  bool requiresPhoto)  $default,) {final _that = this;
switch (_that) {
case _SupportInfo():
return $default(_that.step,_that.incidentType,_that.incident,_that.options,_that.requiresPhoto);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String step, @JsonKey(name: 'incident_type')  SupportIncidentType? incidentType,  SupportIncidentRef? incident,  List<String> options, @JsonKey(name: 'requires_photo')  bool requiresPhoto)?  $default,) {final _that = this;
switch (_that) {
case _SupportInfo() when $default != null:
return $default(_that.step,_that.incidentType,_that.incident,_that.options,_that.requiresPhoto);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SupportInfo implements SupportInfo {
  const _SupportInfo({required this.step, @JsonKey(name: 'incident_type') this.incidentType, this.incident,  List<String> options = const [], @JsonKey(name: 'requires_photo') this.requiresPhoto = false}): _options = options;
  factory _SupportInfo.fromJson(Map<String, dynamic> json) => _$SupportInfoFromJson(json);

@override final  String step;
@override@JsonKey(name: 'incident_type') final  SupportIncidentType? incidentType;
@override final  SupportIncidentRef? incident;
 final  List<String> _options;
@override@JsonKey() List<String> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

@override@JsonKey(name: 'requires_photo') final  bool requiresPhoto;

/// Create a copy of SupportInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupportInfoCopyWith<_SupportInfo> get copyWith => __$SupportInfoCopyWithImpl<_SupportInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupportInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupportInfo&&(identical(other.step, step) || other.step == step)&&(identical(other.incidentType, incidentType) || other.incidentType == incidentType)&&(identical(other.incident, incident) || other.incident == incident)&&const DeepCollectionEquality().equals(other.options, _options)&&(identical(other.requiresPhoto, requiresPhoto) || other.requiresPhoto == requiresPhoto));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,step,incidentType,incident,const DeepCollectionEquality().hash(_options),requiresPhoto);
}

@override
String toString() {
    return 'SupportInfo(step: $step, incidentType: $incidentType, incident: $incident, options: $options, requiresPhoto: $requiresPhoto)';
}


}

/// @nodoc
abstract mixin class _$SupportInfoCopyWith<$Res> implements $SupportInfoCopyWith<$Res> {
  factory _$SupportInfoCopyWith(_SupportInfo value, $Res Function(_SupportInfo) _then) = __$SupportInfoCopyWithImpl;
@override @useResult
$Res call({
 String step,@JsonKey(name: 'incident_type') SupportIncidentType? incidentType, SupportIncidentRef? incident, List<String> options,@JsonKey(name: 'requires_photo') bool requiresPhoto
});


@override $SupportIncidentTypeCopyWith<$Res>? get incidentType;@override $SupportIncidentRefCopyWith<$Res>? get incident;

}
/// @nodoc
class __$SupportInfoCopyWithImpl<$Res>
    implements _$SupportInfoCopyWith<$Res> {
  __$SupportInfoCopyWithImpl(this._self, this._then);

  final _SupportInfo _self;
  final $Res Function(_SupportInfo) _then;

/// Create a copy of SupportInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,Object? incidentType = freezed,Object? incident = freezed,Object? options = null,Object? requiresPhoto = null,}) {
  return _then(_SupportInfo(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as String,incidentType: freezed == incidentType ? _self.incidentType : incidentType // ignore: cast_nullable_to_non_nullable
as SupportIncidentType?,incident: freezed == incident ? _self.incident : incident // ignore: cast_nullable_to_non_nullable
as SupportIncidentRef?,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<String>,requiresPhoto: null == requiresPhoto ? _self.requiresPhoto : requiresPhoto // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of SupportInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SupportIncidentTypeCopyWith<$Res>? get incidentType {
    if (_self.incidentType == null) {
    return null;
  }

  return $SupportIncidentTypeCopyWith<$Res>(_self.incidentType!, (value) {
    return _then(_self.copyWith(incidentType: value));
  });
}/// Create a copy of SupportInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SupportIncidentRefCopyWith<$Res>? get incident {
    if (_self.incident == null) {
    return null;
  }

  return $SupportIncidentRefCopyWith<$Res>(_self.incident!, (value) {
    return _then(_self.copyWith(incident: value));
  });
}
}

// dart format on
