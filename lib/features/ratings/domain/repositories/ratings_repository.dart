abstract class RatingsRepository {
  Future<void> submitRating({
    required int placeId,
    required int rating,
    String? comment,
  });
}
