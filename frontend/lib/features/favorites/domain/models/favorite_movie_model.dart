final class FavoriteMovieModel {
  const FavoriteMovieModel({
    required this.id,
    required this.movieId
  });

  final String id;
  final String movieId;

  @override
  bool operator ==(other) {
    return other is FavoriteMovieModel && id == other.id && movieId == other.movieId;
  }

  @override
  int get hashCode => Object.hash(
        id,
        movieId,
      );
}
