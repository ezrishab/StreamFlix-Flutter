class ApiConstants {
  ApiConstants._();

  static const String omdbBaseUrl = 'https://www.omdbapi.com';
  static const String omdbApiKey = 'ab6b3f7d';

  static String omdbSearch(String query, {String type = '', int page = 1}) {
    var url = '$omdbBaseUrl?apikey=$omdbApiKey&s=$query&page=$page';
    if (type.isNotEmpty) url += '&type=$type';
    return url;
  }

  static String omdbDetailById(String imdbId) =>
      '$omdbBaseUrl?apikey=$omdbApiKey&i=$imdbId&plot=full';

  static String omdbDetailByTitle(String title) =>
      '$omdbBaseUrl?apikey=$omdbApiKey&t=$title&plot=full';

  static const String trendingAll = '/trending/all/week';
  static const String trendingMovies = '/trending/movie/week';
  static const String trendingTv = '/trending/tv/week';
  static const String popularMovies = '/movie/popular';
  static const String topRatedMovies = '/movie/top_rated';
  static const String nowPlayingMovies = '/movie/now_playing';
  static const String upcomingMovies = '/movie/upcoming';
  static const String popularTv = '/tv/popular';
  static const String topRatedTv = '/tv/top_rated';
  static const String airingTodayTv = '/tv/airing_today';
  static const String searchMulti = '/search/multi';
  static const String searchMovie = '/search/movie';
  static const String searchTv = '/search/tv';
  static const String searchPerson = '/search/person';
  static const String movieDetail = '/movie/';
  static const String tvDetail = '/tv/';
  static const String movieCredits = '/credits';
  static const String movieVideos = '/videos';
  static const String movieSimilar = '/similar';
  static const String movieRecommendations = '/recommendations';
  static const String movieReviews = '/reviews';
  static const String personDetail = '/person/';
  static const String genreMovieList = '/genre/movie/list';
  static const String genreTvList = '/genre/tv/list';

  static String movieUrl(int movieId) => '/movie/$movieId';
  static String tvUrl(int tvId) => '/tv/$tvId';
  static String movieCreditsUrl(int movieId) => '/movie/$movieId/credits';
  static String tvCreditsUrl(int tvId) => '/tv/$tvId/credits';
  static String movieVideosUrl(int movieId) => '/movie/$movieId/videos';
  static String tvVideosUrl(int tvId) => '/tv/$tvId/videos';
  static String movieSimilarUrl(int movieId) => '/movie/$movieId/similar';
  static String tvSimilarUrl(int tvId) => '/tv/$tvId/similar';
  static String movieRecommendationsUrl(int movieId) =>
      '/movie/$movieId/recommendations';
  static String tvRecommendationsUrl(int tvId) =>
      '/tv/$tvId/recommendations';
  static String movieReviewsUrl(int movieId) => '/movie/$movieId/reviews';
  static String tvReviewsUrl(int tvId) => '/tv/$tvId/reviews';
  static String movieWatchProvidersUrl(int movieId) =>
      '/movie/$movieId/watch/providers';
  static String tvWatchProvidersUrl(int tvId) =>
      '/tv/$tvId/watch/providers';
  static String personUrl(int personId) => '/person/$personId';
  static String personCreditsUrl(int personId) =>
      '/person/$personId/combined_credits';
}

class ImageConstants {
  ImageConstants._();

  static const String _imageBase = 'https://image.tmdb.org/t/p';
  static String get tmdbImageBase => _imageBase;

  static String poster(String path, {String size = 'w342'}) => '$_imageBase/$size$path';
  static String backdrop(String path, {String size = 'w780'}) => '$_imageBase/$size$path';
  static String profile(String path, {String size = 'w185'}) => '$_imageBase/$size$path';
  static String still(String path, {String size = 'w300'}) => '$_imageBase/$size$path';
  static String original(String path) => '$_imageBase/original$path';
  static String logo(String path, {String size = 'w45'}) => '$_imageBase/$size$path';

  static const String posterSmall = '$_imageBase/w154';
  static const String posterMedium = '$_imageBase/w342';
  static const String posterLarge = '$_imageBase/w500';
  static const String posterOriginal = '$_imageBase/original';

  static const String backdropSmall = '$_imageBase/w300';
  static const String backdropMedium = '$_imageBase/w780';
  static const String backdropLarge = '$_imageBase/w1280';
  static const String backdropOriginal = '$_imageBase/original';

  static const String profileSmall = '$_imageBase/w45';
  static const String profileMedium = '$_imageBase/w185';
  static const String profileLarge = '$_imageBase/h632';

  static const String noPoster = 'https://via.placeholder.com/342x513/1F1F1F/808080?text=No+Image';
  static const String noBackdrop = 'https://via.placeholder.com/780x439/1F1F1F/808080?text=No+Image';
  static const String noProfile = 'https://via.placeholder.com/185x278/1F1F1F/808080?text=No+Image';
}

class YouTubeConstants {
  YouTubeConstants._();

  static const String baseUrl = 'https://www.youtube.com/watch?v=';
  static String thumbnailUrl(String videoId) =>
      'https://img.youtube.com/vi/$videoId/hqdefault.jpg';
  static String watchUrl(String videoId) => '$baseUrl$videoId';
}
