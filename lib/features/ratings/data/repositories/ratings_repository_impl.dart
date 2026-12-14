import '../../domain/repositories/ratings_repository.dart';
import '../datasources/ratings_remote_datasource.dart';

class RatingsRepositoryImpl implements RatingsRepository {
  final RatingsRemoteDataSource _remoteDataSource;

  RatingsRepositoryImpl(this._remoteDataSource);

  @override
  Future<void> submitRating({
    required int placeId,
    required int rating,
    String? comment,
  }) {
    return _remoteDataSource.submitRating(
      placeId: placeId,
      rating: rating,
      comment: comment,
    );
  }
}
