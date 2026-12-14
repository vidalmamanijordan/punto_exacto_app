import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../ai_chat/presentation/providers/ai_chat_providers.dart';
import '../../data/datasources/search_history_remote_datasource.dart';
import '../../data/repositories/search_history_repository_impl.dart';
import '../../domain/repositories/search_history_repository.dart';

final searchHistoryRemoteDataSourceProvider =
    Provider<SearchHistoryRemoteDataSource>((ref) {
      return SearchHistoryRemoteDataSource(ref.watch(apiClientProvider));
    });

final searchHistoryRepositoryProvider = Provider<SearchHistoryRepository>((
  ref,
) {
  return SearchHistoryRepositoryImpl(
    ref.watch(searchHistoryRemoteDataSourceProvider),
  );
});
