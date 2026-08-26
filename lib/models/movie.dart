import '../constants/api_constants.dart';

class Movie {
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
  final String originalTitle;
  final double? voteCountD;
  final String? knownForDepartment;
  final int? profilePath;
  final String? trailerId;

  const Movie({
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
    this.originalTitle = '',
    this.voteCountD,
    this.knownForDepartment,
    this.profilePath,
    this.trailerId,
  });

  String get displayTitle => title.isNotEmpty ? title : name;
  String get displayDate => releaseDate.isNotEmpty ? releaseDate : firstAirDate;
  String get year => displayDate.length >= 4 ? displayDate.substring(0, 4) : '';
  bool get isTvShow => mediaType == 'tv';
  bool get isMovie => mediaType == 'movie';
  bool get isPerson => mediaType == 'person';
  String get posterUrl {
    if (posterPath.isEmpty) return ImageConstants.noPoster;
    if (posterPath.startsWith('http')) return posterPath;
    return ImageConstants.poster(posterPath);
  }

  String get backdropUrl {
    if (backdropPath.isEmpty) return ImageConstants.noBackdrop;
    if (backdropPath.startsWith('http')) return backdropPath;
    return ImageConstants.backdrop(backdropPath);
  }

  String get profileUrl {
    if (posterPath.isEmpty) return ImageConstants.noProfile;
    if (posterPath.startsWith('http')) return posterPath;
    return ImageConstants.profile(posterPath);
  }
  double get matchPercentage => (voteAverage * 10).round().toDouble().clamp(0, 100);
  String get maturityRating => adult ? 'TV-MA' : 'TV-14';

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      name: json['name'] ?? '',
      overview: json['overview'] ?? '',
      posterPath: json['poster_path'] ?? '',
      backdropPath: json['backdrop_path'] ?? '',
      voteAverage: (json['vote_average'] ?? 0).toDouble(),
      releaseDate: json['release_date'] ?? '',
      firstAirDate: json['first_air_date'] ?? '',
      mediaType: json['media_type'] ?? 'movie',
      genreIds: List<int>.from(json['genre_ids'] ?? []),
      popularity: (json['popularity'] ?? 0).toDouble(),
      voteCount: json['vote_count'] ?? 0,
      adult: json['adult'] ?? false,
      originalLanguage: json['original_language'] ?? '',
      originalTitle: json['original_title'] ?? '',
    );
  }
}

class MovieDetail extends Movie {
  final int runtime;
  final int? episodeRunTime;
  final int? numberOfSeasons;
  final int? numberOfEpisodes;
  final String status;
  final String tagline;
  final String? homepage;
  final String? imdbId;
  final List<Genre> genres;
  final List<ProductionCompany> productionCompanies;
  final List<CastMember> cast;
  final List<CrewMember> crew;
  final List<Video> videos;
  final List<Movie> similar;
  final List<Movie> recommendations;
  final List<Review> reviews;
  final WatchProviders? watchProviders;
  final List<Season> seasons;
  final String? belongsToCollection;
  final double? budget;
  final double? revenue;

  const MovieDetail({
    required super.id,
    super.title,
    super.name,
    super.overview,
    super.posterPath,
    super.backdropPath,
    super.voteAverage,
    super.releaseDate,
    super.firstAirDate,
    super.mediaType = 'movie',
    super.genreIds = const [],
    super.popularity,
    super.voteCount,
    super.adult,
    this.runtime = 0,
    this.episodeRunTime,
    this.numberOfSeasons,
    this.numberOfEpisodes,
    this.status = '',
    this.tagline = '',
    this.homepage,
    this.imdbId,
    this.genres = const [],
    this.productionCompanies = const [],
    this.cast = const [],
    this.crew = const [],
    this.videos = const [],
    this.similar = const [],
    this.recommendations = const [],
    this.reviews = const [],
    this.watchProviders,
    this.seasons = const [],
    this.belongsToCollection,
    this.budget,
    this.revenue,
  });

  @override
  bool get isTvShow => numberOfSeasons != null;
  String get durationText {
    if (isTvShow) {
      final s = numberOfSeasons ?? 0;
      return '$s Season${s > 1 ? 's' : ''}';
    }
    if (runtime > 0) {
      final h = runtime ~/ 60;
      final m = runtime % 60;
      return h > 0 ? '${h}h ${m}m' : '${m}m';
    }
    return '';
  }

  String get genresText => genres.map((g) => g.name).join(' · ');
  List<CastMember> get topCast => cast.take(10).toList();

  factory MovieDetail.fromJson(Map<String, dynamic> json) {
    return MovieDetail(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      name: json['name'] ?? '',
      overview: json['overview'] ?? '',
      posterPath: json['poster_path'] ?? '',
      backdropPath: json['backdrop_path'] ?? '',
      voteAverage: (json['vote_average'] ?? 0).toDouble(),
      releaseDate: json['release_date'] ?? json['first_air_date'] ?? '',
      firstAirDate: json['first_air_date'] ?? '',
      mediaType: json['media_type'] ?? 'movie',
      genreIds: List<int>.from(json['genre_ids'] ?? []),
      popularity: (json['popularity'] ?? 0).toDouble(),
      voteCount: json['vote_count'] ?? 0,
      adult: json['adult'] ?? false,
      runtime: json['runtime'] ?? 0,
      episodeRunTime: json['episode_run_time']?.isNotEmpty == true
          ? json['episode_run_time'][0]
          : null,
      numberOfSeasons: json['number_of_seasons'],
      numberOfEpisodes: json['number_of_episodes'],
      status: json['status'] ?? '',
      tagline: json['tagline'] ?? '',
      homepage: json['homepage'],
      imdbId: json['imdb_id'],
      genres: (json['genres'] as List?)
              ?.map((g) => Genre.fromJson(g))
              .toList() ??
          [],
      productionCompanies: (json['production_companies'] as List?)
              ?.map((c) => ProductionCompany.fromJson(c))
              .toList() ??
          [],
      seasons: (json['seasons'] as List?)
              ?.map((s) => Season.fromJson(s))
              .toList() ??
          [],
      belongsToCollection: json['belongs_to_collection'] != null
          ? json['belongs_to_collection']['name']
          : null,
      budget: json['budget']?.toDouble(),
      revenue: json['revenue']?.toDouble(),
    );
  }
}

class Genre {
  final int id;
  final String name;

  const Genre({required this.id, required this.name});

  factory Genre.fromJson(Map<String, dynamic> json) {
    return Genre(id: json['id'] ?? 0, name: json['name'] ?? '');
  }
}

class ProductionCompany {
  final int id;
  final String name;
  final String? logoPath;
  final String originCountry;

  const ProductionCompany({
    required this.id,
    required this.name,
    this.logoPath,
    this.originCountry = '',
  });

  factory ProductionCompany.fromJson(Map<String, dynamic> json) {
    return ProductionCompany(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      logoPath: json['logo_path'],
      originCountry: json['origin_country'] ?? '',
    );
  }
}

class CastMember {
  final int id;
  final String name;
  final String character;
  final String? profilePath;
  final int order;
  final String? department;
  final String? job;

  const CastMember({
    required this.id,
    required this.name,
    this.character = '',
    this.profilePath,
    this.order = 0,
    this.department,
    this.job,
  });

  String get profileUrl => profilePath != null
      ? ImageConstants.profile(profilePath!)
      : ImageConstants.noProfile;

  factory CastMember.fromJson(Map<String, dynamic> json) {
    return CastMember(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      character: json['character'] ?? '',
      profilePath: json['profile_path'],
      order: json['order'] ?? 0,
      department: json['department'],
      job: json['job'],
    );
  }
}

class CrewMember {
  final int id;
  final String name;
  final String job;
  final String department;
  final String? profilePath;

  const CrewMember({
    required this.id,
    required this.name,
    this.job = '',
    this.department = '',
    this.profilePath,
  });

  factory CrewMember.fromJson(Map<String, dynamic> json) {
    return CrewMember(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      job: json['job'] ?? '',
      department: json['department'] ?? '',
      profilePath: json['profile_path'],
    );
  }
}

class Video {
  final String id;
  final String key;
  final String name;
  final String site;
  final String type;
  final int? size;
  final String? publishedAt;

  const Video({
    required this.id,
    required this.key,
    required this.name,
    required this.site,
    this.type = '',
    this.size,
    this.publishedAt,
  });

  bool get isYouTube => site.toLowerCase() == 'youtube';
  bool get isTrailer => type.toLowerCase() == 'trailer';
  bool get isTeaser => type.toLowerCase() == 'teaser';
  bool get isClip => type.toLowerCase() == 'clip';
  bool get isBehindTheScenes => type.toLowerCase() == 'behind the scenes';
  String get thumbnailUrl => YouTubeConstants.thumbnailUrl(key);
  String get watchUrl => YouTubeConstants.watchUrl(key);

  factory Video.fromJson(Map<String, dynamic> json) {
    return Video(
      id: json['id'] ?? '',
      key: json['key'] ?? '',
      name: json['name'] ?? '',
      site: json['site'] ?? '',
      type: json['type'] ?? '',
      size: json['size'],
      publishedAt: json['published_at'],
    );
  }
}

class Review {
  final String id;
  final String author;
  final String content;
  final String? authorAvatarPath;
  final double? rating;
  final String? createdAt;

  const Review({
    required this.id,
    required this.author,
    required this.content,
    this.authorAvatarPath,
    this.rating,
    this.createdAt,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'] ?? '',
      author: json['author'] ?? '',
      content: json['content'] ?? '',
      authorAvatarPath: json['author_details']?['avatar_path'],
      rating: json['author_details']?['rating']?.toDouble(),
      createdAt: json['created_at'],
    );
  }
}

class WatchProviders {
  final List<WatchProvider> flatRate;
  final List<WatchProvider> rent;
  final List<WatchProvider> buy;
  final List<WatchProvider> free;

  const WatchProviders({
    this.flatRate = const [],
    this.rent = const [],
    this.buy = const [],
    this.free = const [],
  });

  factory WatchProviders.fromJson(Map<String, dynamic> json) {
    final results = json['results'];
    final inJson = results is Map ? results['IN'] : null;
    if (inJson == null) return const WatchProviders();
    return WatchProviders(
      flatRate: (inJson['flatrate'] as List?)
              ?.map((p) => WatchProvider.fromJson(p))
              .toList() ??
          [],
      rent: (inJson['rent'] as List?)
              ?.map((p) => WatchProvider.fromJson(p))
              .toList() ??
          [],
      buy: (inJson['buy'] as List?)
              ?.map((p) => WatchProvider.fromJson(p))
              .toList() ??
          [],
      free: (inJson['free'] as List?)
              ?.map((p) => WatchProvider.fromJson(p))
              .toList() ??
          [],
    );
  }
}

class WatchProvider {
  final int id;
  final String name;
  final String? logoPath;
  final double? displayPriority;

  const WatchProvider({
    required this.id,
    required this.name,
    this.logoPath,
    this.displayPriority,
  });

  String get logoUrl =>
      logoPath != null ? ImageConstants.poster(logoPath!) : '';

  factory WatchProvider.fromJson(Map<String, dynamic> json) {
    return WatchProvider(
      id: json['provider_id'] ?? 0,
      name: json['provider_name'] ?? '',
      logoPath: json['logo_path'],
      displayPriority: json['display_priority']?.toDouble(),
    );
  }
}

class Season {
  final int id;
  final String name;
  final String overview;
  final int seasonNumber;
  final int episodeCount;
  final String? airDate;
  final String? posterPath;

  const Season({
    required this.id,
    this.name = '',
    this.overview = '',
    this.seasonNumber = 0,
    this.episodeCount = 0,
    this.airDate,
    this.posterPath,
  });

  String get posterUrl =>
      posterPath != null ? ImageConstants.poster(posterPath!) : ImageConstants.noPoster;

  factory Season.fromJson(Map<String, dynamic> json) {
    return Season(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      overview: json['overview'] ?? '',
      seasonNumber: json['season_number'] ?? 0,
      episodeCount: json['episode_count'] ?? 0,
      airDate: json['air_date'],
      posterPath: json['poster_path'],
    );
  }
}

class Person {
  final int id;
  final String name;
  final String? profilePath;
  final String? knownForDepartment;
  final String? biography;
  final String? birthday;
  final String? placeOfBirth;
  final int? gender;

  const Person({
    required this.id,
    required this.name,
    this.profilePath,
    this.knownForDepartment,
    this.biography,
    this.birthday,
    this.placeOfBirth,
    this.gender,
  });

  String get profileUrl => profilePath != null
      ? ImageConstants.profile(profilePath!, size: 'w632')
      : ImageConstants.noProfile;

  factory Person.fromJson(Map<String, dynamic> json) {
    return Person(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      profilePath: json['profile_path'],
      knownForDepartment: json['known_for_department'],
      biography: json['biography'],
      birthday: json['birthday'],
      placeOfBirth: json['place_of_birth'],
      gender: json['gender'],
    );
  }
}
