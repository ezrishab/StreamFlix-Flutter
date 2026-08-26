import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import '../constants/api_constants.dart';
import '../models/movie.dart';

class ApiService {
  static final ApiService _instance = ApiService._();
  factory ApiService() => _instance;

  late final Dio _omdbDio;
  final Map<String, dynamic> _cache = {};

  ApiService._() {
    _omdbDio = Dio(BaseOptions(
      baseUrl: ApiConstants.omdbBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ));
    _omdbDio.interceptors.add(LogInterceptor(
      requestBody: false,
      responseBody: false,
      logPrint: (o) => debugPrint('[OMDb] $o'),
    ));
  }

  int _imdbIdToInt(String imdbId) {
    final numeric = imdbId.replaceAll('tt', '');
    return int.tryParse(numeric) ?? imdbId.hashCode.abs();
  }

  Movie _omdbSearchToMovie(Map<String, dynamic> json) {
    final imdbId = json['imdbID'] ?? '';
    final id = _imdbIdToInt(imdbId);
    final type = json['Type'] ?? 'movie';
    final poster = json['Poster'] ?? '';
    final year = json['Year'] ?? '';

    return Movie(
      id: id,
      title: json['Title'] ?? '',
      name: json['Title'] ?? '',
      overview: '',
      posterPath: poster,
      backdropPath: '',
      voteAverage: 0.0,
      releaseDate: year,
      firstAirDate: year,
      mediaType: type == 'series' ? 'tv' : 'movie',
      genreIds: [],
      popularity: 0.0,
      voteCount: 0,
      adult: false,
      originalLanguage: 'en',
      originalTitle: json['Title'] ?? '',
    );
  }

  MovieDetail _omdbDetailToMovieDetail(Map<String, dynamic> json) {
    final imdbId = json['imdbID'] ?? '';
    final id = _imdbIdToInt(imdbId);
    final type = json['Type'] ?? 'movie';
    final poster = json['Poster'] ?? '';
    final isTv = type == 'series';

    final runtimeStr = json['Runtime'] ?? '0';
    final runtime = int.tryParse(runtimeStr.replaceAll(' min', '')) ?? 0;

    final genresStr = (json['Genre'] ?? '') as String;
    final genreList = genresStr.split(', ');
    final genres = <Genre>[];
    for (final g in genreList) {
      if (g.isNotEmpty) {
        genres.add(Genre(id: g.hashCode.abs(), name: g));
      }
    }

    final imdbRating = double.tryParse(json['imdbRating'] ?? '') ?? 0.0;

    final production = json['Production'];
    final companies = <ProductionCompany>[];
    if (production != null && production != 'N/A') {
      companies.add(ProductionCompany(id: 0, name: production));
    }
    final website = json['Website'];
    final director = json['Director'];
    final actors = json['Actors'];

    final crewMembers = <CrewMember>[];
    if (director != null && director != 'N/A') {
      crewMembers.add(CrewMember(
        id: 0,
        name: director,
        job: 'Director',
        department: 'Directing',
      ));
    }

    final castMembers = <CastMember>[];
    if (actors != null && actors != 'N/A') {
      final actorList = actors.split(', ');
      for (var i = 0; i < actorList.length; i++) {
        castMembers.add(CastMember(
          id: i,
          name: actorList[i],
          character: '',
          order: i,
        ));
      }
    }

    return MovieDetail(
      id: id,
      title: json['Title'] ?? '',
      name: json['Title'] ?? '',
      overview: json['Plot'] ?? '',
      posterPath: poster,
      backdropPath: '',
      voteAverage: imdbRating,
      releaseDate: json['Released'] ?? '',
      firstAirDate: json['Released'] ?? '',
      mediaType: isTv ? 'tv' : 'movie',
      genreIds: [],
      popularity: 0.0,
      voteCount: int.tryParse(
              (json['imdbVotes'] ?? '0').toString().replaceAll(',', '')) ??
          0,
      adult: json['Rated'] == 'R' || json['Rated'] == 'NC-17',
      runtime: runtime,
      numberOfSeasons: isTv ? 1 : null,
      numberOfEpisodes: isTv ? null : null,
      status: (json['Released'] == null || json['Released'] == 'N/A')
          ? 'Rumored'
          : 'Released',
      tagline: json['Awards'] ?? '',
      homepage: website != 'N/A' ? website : null,
      imdbId: imdbId,
      genres: genres,
      productionCompanies: companies,
      cast: castMembers,
      crew: crewMembers,
      budget: null,
      revenue: null,
    );
  }

  List<Movie> _omdbSearchToMovies(dynamic search) {
    if (search == null) return [];
    if (search is! List) return [];
    return search.map<Movie>((m) => _omdbSearchToMovie(m)).toList();
  }

  Future<List<Movie>> searchOmdb(String query, {String type = ''}) async {
    if (query.trim().isEmpty) return [];
    final cacheKey = 'omdb_search_${query}_$type';
    if (_cache.containsKey(cacheKey)) return _cache[cacheKey] as List<Movie>;

    try {
      final url = ApiConstants.omdbSearch(query, type: type);
      final response = await _omdbDio.get(url);
      if (response.data['Response'] == 'True') {
        final movies = _omdbSearchToMovies(response.data['Search']);
        _cache[cacheKey] = movies;
        return movies;
      }
      return [];
    } catch (e) {
      debugPrint('[OMDb Search Error] $e');
      return [];
    }
  }

  Future<MovieDetail?> getOmdbDetailById(String imdbId) async {
    final cacheKey = 'omdb_detail_$imdbId';
    if (_cache.containsKey(cacheKey)) return _cache[cacheKey] as MovieDetail?;

    try {
      final url = ApiConstants.omdbDetailById(imdbId);
      final response = await _omdbDio.get(url);
      if (response.data['Response'] == 'True') {
        final detail = _omdbDetailToMovieDetail(response.data);
        _cache[cacheKey] = detail;
        return detail;
      }
      return null;
    } catch (e) {
      debugPrint('[OMDb Detail Error] $e');
      return null;
    }
  }

  Future<MovieDetail?> getOmdbDetailByTitle(String title) async {
    final cacheKey = 'omdb_detail_title_$title';
    if (_cache.containsKey(cacheKey)) return _cache[cacheKey] as MovieDetail?;

    try {
      final url = ApiConstants.omdbDetailByTitle(Uri.encodeComponent(title));
      final response = await _omdbDio.get(url);
      if (response.data['Response'] == 'True') {
        final detail = _omdbDetailToMovieDetail(response.data);
        _cache[cacheKey] = detail;
        return detail;
      }
      return null;
    } catch (e) {
      debugPrint('[OMDb Detail Error] $e');
      return null;
    }
  }

  void clearCache() => _cache.clear();
}
