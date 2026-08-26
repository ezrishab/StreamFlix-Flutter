import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/movie.dart';

class DetailProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  MovieDetail? _movieDetail;
  List<CastMember> _cast = [];
  List<CrewMember> _crew = [];
  List<Video> _videos = [];
  List<Movie> _similar = [];
  List<Movie> _recommendations = [];
  List<Review> _reviews = [];
  WatchProviders? _watchProviders;
  bool _isLoading = true;
  String? _error;

  MovieDetail? get movieDetail => _movieDetail;
  List<CastMember> get cast => _cast;
  List<CrewMember> get crew => _crew;
  List<Video> get videos => _videos;
  List<Video> get trailers => [];
  List<Video> get teasers => [];
  List<Video> get clips => [];
  List<Movie> get similar => _similar;
  List<Movie> get recommendations => _recommendations;
  List<Review> get reviews => _reviews;
  WatchProviders? get watchProviders => _watchProviders;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Video? get firstTrailer => null;

  CrewMember? get director {
    if (_crew.isEmpty) return null;
    return _crew.firstWhere(
      (c) => c.job.toLowerCase() == 'director',
      orElse: () => _crew.first,
    );
  }

  String get genresText {
    if (_movieDetail == null) return '';
    return _movieDetail!.genres.map((g) => g.name).join(' · ');
  }

  String get castNames => _cast.take(5).map((c) => c.name).join(', ');

  Future<void> loadMovieDetail(int movieId,
      {bool isTv = false, String? imdbId, String? title}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      MovieDetail? detail;

      if (imdbId != null && imdbId.isNotEmpty) {
        detail = await _api.getOmdbDetailById(imdbId);
      } else if (title != null && title.isNotEmpty) {
        detail = await _api.getOmdbDetailByTitle(title);
      }

      _movieDetail = detail;
      _cast = detail?.cast ?? [];
      _crew = detail?.crew ?? [];
    } catch (e) {
      _error = 'Failed to load details: $e';
    }

    _isLoading = false;
    notifyListeners();
  }

  void clear() {
    _movieDetail = null;
    _cast = [];
    _crew = [];
    _videos = [];
    _similar = [];
    _recommendations = [];
    _reviews = [];
    _watchProviders = null;
    _error = null;
    notifyListeners();
  }
}
