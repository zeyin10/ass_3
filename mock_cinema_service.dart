import '../models/models.dart';

// ExploreData serves as a data container that holds
// list of movies, genres, and friend posts.
class ExploreData {
  final List<Movie> movies;
  final List<MovieGenre> genres;
  final List<Post> friendPosts;

  ExploreData(this.movies, this.genres, this.friendPosts);
}

// Mock Cinema service that grabs sample data to mock up a movie app request/response
class MockCinemaService {
  // Batch request that gets movies, genres, and friend's feed
  Future<ExploreData> getExploreData() async {
    final movieList = await _getMovies();
    final genreList = await _getGenres();
    final friendPosts = await _getFriendFeed();

    return ExploreData(movieList, genreList, friendPosts);
  }

  // Get sample movie genres to display in ui
  Future<List<MovieGenre>> _getGenres() async {
    await Future.delayed(const Duration(milliseconds: 50));
    return genres;
  }

  // Get the friend posts to display in ui
  Future<List<Post>> _getFriendFeed() async {
    await Future.delayed(const Duration(milliseconds: 50));
    return posts;
  }

  // Get the movies to display in ui
  Future<List<Movie>> _getMovies() async {
    await Future.delayed(const Duration(milliseconds: 50));
    return movies;
  }
}
