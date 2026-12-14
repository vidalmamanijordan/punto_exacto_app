import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../ai_chat/data/models/place_model.dart';

part 'search_history_model.freezed.dart';
part 'search_history_model.g.dart';

@freezed
abstract class SearchHistoryModel with _$SearchHistoryModel {
  const factory SearchHistoryModel({
    required int id,

    @JsonKey(name: 'search_text') required String searchText,

    PlaceModel? place,

    @JsonKey(name: 'created_at') String? createdAt,
  }) = _SearchHistoryModel;

  factory SearchHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$SearchHistoryModelFromJson(json);
}
