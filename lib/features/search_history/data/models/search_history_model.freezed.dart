// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_history_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchHistoryModel {

 int get id;@JsonKey(name: 'search_text') String get searchText; PlaceModel? get place;@JsonKey(name: 'created_at') String? get createdAt;
/// Create a copy of SearchHistoryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchHistoryModelCopyWith<SearchHistoryModel> get copyWith => _$SearchHistoryModelCopyWithImpl<SearchHistoryModel>(this as SearchHistoryModel, _$identity);

  /// Serializes this SearchHistoryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SearchHistoryModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchHistoryModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.searchText, _this.searchText) || other.searchText == _this.searchText)&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SearchHistoryModel;
  return Object.hash(runtimeType,_this.id,_this.searchText,_this.place,_this.createdAt);
}

@override
String toString() {
  final _this = this as SearchHistoryModel;
  return 'SearchHistoryModel(id: ${_this.id}, searchText: ${_this.searchText}, place: ${_this.place}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $SearchHistoryModelCopyWith<$Res>  {
  factory $SearchHistoryModelCopyWith(SearchHistoryModel value, $Res Function(SearchHistoryModel) _then) = _$SearchHistoryModelCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'search_text') String searchText, PlaceModel? place,@JsonKey(name: 'created_at') String? createdAt
});


$PlaceModelCopyWith<$Res>? get place;

}
/// @nodoc
class _$SearchHistoryModelCopyWithImpl<$Res>
    implements $SearchHistoryModelCopyWith<$Res> {
  _$SearchHistoryModelCopyWithImpl(this._self, this._then);

  final SearchHistoryModel _self;
  final $Res Function(SearchHistoryModel) _then;

/// Create a copy of SearchHistoryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? searchText = null,Object? place = freezed,Object? createdAt = freezed,}) {
  return _then(SearchHistoryModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,searchText: null == searchText ? _self.searchText : searchText // ignore: cast_nullable_to_non_nullable
as String,place: freezed == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as PlaceModel?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of SearchHistoryModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceModelCopyWith<$Res>? get place {
    if (_self.place == null) {
    return null;
  }

  return $PlaceModelCopyWith<$Res>(_self.place!, (value) {
    return _then(_self.copyWith(place: value));
  });
}
}


/// Adds pattern-matching-related methods to [SearchHistoryModel].
extension SearchHistoryModelPatterns on SearchHistoryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchHistoryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchHistoryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchHistoryModel value)  $default,){
final _that = this;
switch (_that) {
case _SearchHistoryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchHistoryModel value)?  $default,){
final _that = this;
switch (_that) {
case _SearchHistoryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'search_text')  String searchText,  PlaceModel? place, @JsonKey(name: 'created_at')  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchHistoryModel() when $default != null:
return $default(_that.id,_that.searchText,_that.place,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'search_text')  String searchText,  PlaceModel? place, @JsonKey(name: 'created_at')  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _SearchHistoryModel():
return $default(_that.id,_that.searchText,_that.place,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'search_text')  String searchText,  PlaceModel? place, @JsonKey(name: 'created_at')  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _SearchHistoryModel() when $default != null:
return $default(_that.id,_that.searchText,_that.place,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SearchHistoryModel implements SearchHistoryModel {
  const _SearchHistoryModel({required this.id, @JsonKey(name: 'search_text') required this.searchText, this.place, @JsonKey(name: 'created_at') this.createdAt});
  factory _SearchHistoryModel.fromJson(Map<String, dynamic> json) => _$SearchHistoryModelFromJson(json);

@override final  int id;
@override@JsonKey(name: 'search_text') final  String searchText;
@override final  PlaceModel? place;
@override@JsonKey(name: 'created_at') final  String? createdAt;

/// Create a copy of SearchHistoryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchHistoryModelCopyWith<_SearchHistoryModel> get copyWith => __$SearchHistoryModelCopyWithImpl<_SearchHistoryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SearchHistoryModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchHistoryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.searchText, searchText) || other.searchText == searchText)&&(identical(other.place, place) || other.place == place)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,searchText,place,createdAt);
}

@override
String toString() {
    return 'SearchHistoryModel(id: $id, searchText: $searchText, place: $place, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$SearchHistoryModelCopyWith<$Res> implements $SearchHistoryModelCopyWith<$Res> {
  factory _$SearchHistoryModelCopyWith(_SearchHistoryModel value, $Res Function(_SearchHistoryModel) _then) = __$SearchHistoryModelCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'search_text') String searchText, PlaceModel? place,@JsonKey(name: 'created_at') String? createdAt
});


@override $PlaceModelCopyWith<$Res>? get place;

}
/// @nodoc
class __$SearchHistoryModelCopyWithImpl<$Res>
    implements _$SearchHistoryModelCopyWith<$Res> {
  __$SearchHistoryModelCopyWithImpl(this._self, this._then);

  final _SearchHistoryModel _self;
  final $Res Function(_SearchHistoryModel) _then;

/// Create a copy of SearchHistoryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? searchText = null,Object? place = freezed,Object? createdAt = freezed,}) {
  return _then(_SearchHistoryModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,searchText: null == searchText ? _self.searchText : searchText // ignore: cast_nullable_to_non_nullable
as String,place: freezed == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as PlaceModel?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of SearchHistoryModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceModelCopyWith<$Res>? get place {
    if (_self.place == null) {
    return null;
  }

  return $PlaceModelCopyWith<$Res>(_self.place!, (value) {
    return _then(_self.copyWith(place: value));
  });
}
}

// dart format on
