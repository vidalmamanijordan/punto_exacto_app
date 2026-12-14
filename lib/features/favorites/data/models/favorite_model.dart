import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../ai_chat/data/models/place_model.dart';

part 'favorite_model.freezed.dart';
part 'favorite_model.g.dart';

@freezed
abstract class FavoriteModel with _$FavoriteModel {
  const factory FavoriteModel({
    required int id,

    @JsonKey(name: 'device_id') String? deviceId,

    required PlaceModel place,

    @JsonKey(name: 'created_at') String? createdAt,
  }) = _FavoriteModel;

  factory FavoriteModel.fromJson(Map<String, dynamic> json) =>
      _$FavoriteModelFromJson(json);
}
