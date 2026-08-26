import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../data/fallback_data.dart';

class HomeProvider extends ChangeNotifier {
  List<Movie> _trendingAll = [];
  List<Movie> _trendingMovies = [];
  List<Movie> _trendingTv = [];
  List<Movie> _popularMovies = [];
  List<Movie> _topRatedMovies = [];
  List<Movie> _nowPlayingMovies = [];
  List<Movie> _upcomingMovies = [];
  List<Movie> _popularTv = [];
  List<Movie> _topRatedTv = [];
  List<Movie> _airingTodayTv = [];
  final List<Movie> _myList = [];
  List<Movie> _continueWatching = [];
  bool _isLoading = true;
  bool _usingFallback = false;
  String? _error;

  List<Movie> get trendingAll => _trendingAll;
  List<Movie> get trendingMovies => _trendingMovies;
  List<Movie> get trendingTv => _trendingTv;
  List<Movie> get popularMovies => _popularMovies;
  List<Movie> get topRatedMovies => _topRatedMovies;
  List<Movie> get nowPlayingMovies => _nowPlayingMovies;
  List<Movie> get upcomingMovies => _upcomingMovies;
  List<Movie> get popularTv => _popularTv;
  List<Movie> get topRatedTv => _topRatedTv;
  List<Movie> get airingTodayTv => _airingTodayTv;
  List<Movie> get myList => _myList;
  List<Movie> get continueWatching => _continueWatching;
  bool get isLoading => _isLoading;
  bool get usingFallback => _usingFallback;
  String? get error => _error;

  Movie get featured {
    if (_trendingAll.isNotEmpty) return _trendingAll.first;
    return FallbackData.trendingAll.first;
  }

  Future<void> loadAllData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 300));

    _loadFallbackData();
    _isLoading = false;
    notifyListeners();
  }

  void _loadFallbackData() {
    _usingFallback = true;
    _trendingAll = FallbackData.trendingAll;
    _trendingMovies = FallbackData.trendingAll;
    _trendingTv = FallbackData.trendingTv;
    _popularMovies = FallbackData.popularMovies;
    _topRatedMovies = FallbackData.topRatedMovies;
    _nowPlayingMovies = FallbackData.nowPlayingMovies;
    _upcomingMovies = FallbackData.upcomingMovies;
    _popularTv = FallbackData.trendingTv;
    _topRatedTv = FallbackData.topRatedTv;
    _airingTodayTv = FallbackData.trendingTv;
    _continueWatching = FallbackData.continueWatching;
  }

  void toggleMyList(Movie movie) {
    final index = _myList.indexWhere((m) => m.id == movie.id);
    if (index >= 0) {
      _myList.removeAt(index);
    } else {
      _myList.add(movie);
    }
    notifyListeners();
  }

  bool isInMyList(int movieId) {
    return _myList.any((m) => m.id == movieId);
  }

  void addToContinueWatching(Movie movie) {
    _continueWatching.removeWhere((m) => m.id == movie.id);
    _continueWatching.insert(0, movie);
    if (_continueWatching.length > 10) {
      _continueWatching = _continueWatching.take(10).toList();
    }
    notifyListeners();
  }
}
