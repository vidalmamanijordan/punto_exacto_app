import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../ai_chat/presentation/providers/ai_chat_providers.dart';
import '../../data/datasources/ratings_remote_datasource.dart';
import '../../data/repositories/ratings_repository_impl.dart';
import '../../domain/repositories/ratings_repository.dart';

final ratingsRemoteDataSourceProvider = Provider<RatingsRemoteDataSource>((
  ref,
) {
  return RatingsRemoteDataSource(ref.watch(apiClientProvider));
});

final ratingsRepositoryProvider = Provider<RatingsRepository>((ref) {
  return RatingsRepositoryImpl(ref.watch(ratingsRemoteDataSourceProvider));
});
