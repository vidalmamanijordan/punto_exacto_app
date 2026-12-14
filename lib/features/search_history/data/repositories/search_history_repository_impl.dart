import '../../domain/repositories/search_history_repository.dart';
import '../datasources/search_history_remote_datasource.dart';
import '../models/search_history_model.dart';

class SearchHistoryRepositoryImpl implements SearchHistoryRepository {
  final SearchHistoryRemoteDataSource _remoteDataSource;

  SearchHistoryRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<SearchHistoryModel>> getHistory(String deviceId) {
    return _remoteDataSource.getHistory(deviceId);
  }

  @override
  Future<void> logSearch({
    required String deviceId,
    required String searchText,
    int? placeId,
  }) {
    return _remoteDataSource.logSearch(
      deviceId: deviceId,
      searchText: searchText,
      placeId: placeId,
    );
  }

  @override
  Future<void> clearHistory(String deviceId) {
    return _remoteDataSource.clearHistory(deviceId);
  }
}
