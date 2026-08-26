import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/movie.dart';
import '../models/category.dart';
import '../data/fallback_data.dart';

class SearchProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  SearchResults _results = const SearchResults();
  List<Genre> _movieGenres = [];
  List<Genre> _tvGenres = [];
  bool _isSearching = false;
  bool _isLoading = false;
  String? _error;

  SearchResults get results => _results;
  List<Genre> get movieGenres => _movieGenres;
  List<Genre> get tvGenres => _tvGenres;
  bool get isSearching => _isSearching;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> search(String query) async {
    if (query.trim().isEmpty) {
      _results = const SearchResults();
      _isSearching = false;
      notifyListeners();
      return;
    }

    _isLoading = true;
    _isSearching = true;
    _error = null;
    notifyListeners();

    try {
      final movies = await _api.searchOmdb(query, type: 'movie');
      final tvShows = await _api.searchOmdb(query, type: 'series');
      _results = SearchResults(movies: movies, tvShows: tvShows);
    } catch (e) {
      _fallbackSearch(query);
    }

    _isLoading = false;
    notifyListeners();
  }

  void _fallbackSearch(String query) {
    final q = query.toLowerCase();
    final allMovies = [
      ...FallbackData.trendingAll,
      ...FallbackData.popularMovies,
      ...FallbackData.topRatedMovies,
      ...FallbackData.trendingTv,
      ...FallbackData.topRatedTv,
    ];

    final matchedMovies = allMovies
        .where((m) =>
            m.displayTitle.toLowerCase().contains(q) ||
            m.overview.toLowerCase().contains(q))
        .toList();

    _results = SearchResults(movies: matchedMovies);
  }

  void loadGenres() {
    _movieGenres = FallbackData.movieGenres;
    _tvGenres = [];
    notifyListeners();
  }

  void clearSearch() {
    _results = const SearchResults();
    _isSearching = false;
    notifyListeners();
  }
}
