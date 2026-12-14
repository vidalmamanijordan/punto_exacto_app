import '../../data/models/search_history_model.dart';

abstract class SearchHistoryRepository {
  Future<List<SearchHistoryModel>> getHistory(String deviceId);

  Future<void> logSearch({
    required String deviceId,
    required String searchText,
    int? placeId,
  });

  Future<void> clearHistory(String deviceId);
}
