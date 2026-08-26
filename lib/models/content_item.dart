import 'movie.dart';

enum ContentType { movie, series }

enum ContentCategoryType {
  trending,
  popular,
  newReleases,
  topRated,
  action,
  comedy,
  horror,
  sciFi,
  romance,
  anime,
  kids,
  documentaries,
  tvSeries,
  continueWatching,
  myList,
  comingSoon,
  recentlyAdded,
}

class ContentItem {
  final int id;
  final String title;
  final String name;
  final String overview;
  final String posterPath;
  final String backdropPath;
  final double voteAverage;
  final String releaseDate;
  final String firstAirDate;
  final String mediaType;
  final List<int> genreIds;
  final double popularity;
  final int voteCount;
  final bool adult;
  final String originalLanguage;
  final String? trailerId;
  final ContentType contentType;
  final List<String> genres;
  final int? runtime;
  final String? director;
  final String? cast;
  final String? tagline;
  final int? numberOfSeasons;
  final int? numberOfEpisodes;
  final List<String> qualities;
  final String matchPercentage;
  final String maturityRating;
  final List<SeasonInfo>? seasons;

  const ContentItem({
    required this.id,
    this.title = '',
    this.name = '',
    this.overview = '',
    this.posterPath = '',
    this.backdropPath = '',
    this.voteAverage = 0.0,
    this.releaseDate = '',
    this.firstAirDate = '',
    this.mediaType = 'movie',
    this.genreIds = const [],
    this.popularity = 0.0,
    this.voteCount = 0,
    this.adult = false,
    this.originalLanguage = '',
    this.trailerId,
    this.contentType = ContentType.movie,
    this.genres = const [],
    this.runtime,
    this.director,
    this.cast,
    this.tagline,
    this.numberOfSeasons,
    this.numberOfEpisodes,
    this.qualities = const ['Auto', '1080p', '720p', '480p', '360p'],
    this.matchPercentage = '',
    this.maturityRating = 'TV-14',
    this.seasons,
  });

  String get displayTitle => title.isNotEmpty ? title : name;
  String get displayDate => releaseDate.isNotEmpty ? releaseDate : firstAirDate;
  String get year => displayDate.length >= 4 ? displayDate.substring(0, 4) : '';
  bool get isTvShow => contentType == ContentType.series;
  bool get isMovie => contentType == ContentType.movie;

  String get durationText {
    if (isTvShow && numberOfSeasons != null) {
      return '$numberOfSeasons Season${numberOfSeasons! > 1 ? 's' : ''}';
    }
    if (runtime != null && runtime! > 0) {
      final h = runtime! ~/ 60;
      final m = runtime! % 60;
      return h > 0 ? '${h}h ${m}m' : '${m}m';
    }
    return '';
  }

  Movie toMovie() {
    return Movie(
      id: id,
      title: title,
      name: name,
      overview: overview,
      posterPath: posterPath,
      backdropPath: backdropPath,
      voteAverage: voteAverage,
      releaseDate: releaseDate,
      firstAirDate: firstAirDate,
      mediaType: mediaType,
      genreIds: genreIds,
      popularity: popularity,
      voteCount: voteCount,
      adult: adult,
      originalLanguage: originalLanguage,
      trailerId: trailerId,
    );
  }
}

class SeasonInfo {
  final int seasonNumber;
  final String name;
  final int episodeCount;
  final String? overview;
  final String? airDate;

  const SeasonInfo({
    required this.seasonNumber,
    required this.name,
    required this.episodeCount,
    this.overview,
    this.airDate,
  });
}
