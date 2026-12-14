// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SearchHistoryModel _$SearchHistoryModelFromJson(Map<String, dynamic> json) =>
    _SearchHistoryModel(
      id: (json['id'] as num).toInt(),
      searchText: json['search_text'] as String,
      place: json['place'] == null
          ? null
          : PlaceModel.fromJson(json['place'] as Map<String, dynamic>),
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$SearchHistoryModelToJson(_SearchHistoryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'search_text': instance.searchText,
      'place': instance.place,
      'created_at': instance.createdAt,
    };
