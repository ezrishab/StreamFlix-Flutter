import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/content_item.dart';
import '../models/user_profile.dart';
import '../data/comprehensive_data.dart';

class AppState extends ChangeNotifier {
  bool _isLoading = true;
  bool _isAuthenticated = false;
  bool _isOnboarded = false;

  UserProfile? _currentProfile;
  List<UserProfile> _profiles = [
    const UserProfile(
      id: '1', name: 'Rishab', avatarColor: '#E50914', initials: 'R',
    ),
    const UserProfile(
      id: '2', name: 'Guest', avatarColor: '#1F73B7', initials: 'G',
    ),
    const UserProfile(
      id: '3', name: 'Kids', avatarColor: '#46D361', initials: 'K', isKids: true,
    ),
  ];

  List<String> _searchHistory = [];
  String _searchFilter = 'All';
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _isAuthenticated;
  bool get isOnboarded => _isOnboarded;

  void setOnboarded(bool value) {
    _isOnboarded = value;
    notifyListeners();
  }

  UserProfile? get currentProfile => _currentProfile;
  List<UserProfile> get profiles => _profiles;
  List<String> get searchHistory => _searchHistory;
  String get searchFilter => _searchFilter;

  List<ContentItem> _trendingNow = [];
  List<ContentItem> _popularMovies = [];
  List<ContentItem> _topRatedMovies = [];
  List<ContentItem> _actionMovies = [];
  List<ContentItem> _comedyMovies = [];
  List<ContentItem> _horrorMovies = [];
  List<ContentItem> _sciFiMovies = [];
  List<ContentItem> _romanceMovies = [];
  List<ContentItem> _animeContent = [];
  List<ContentItem> _kidsContent = [];
  List<ContentItem> _documentaries = [];
  List<ContentItem> _comingSoon = [];
  List<ContentItem> _newAndHot = [];
  List<ContentItem> _continueWatching = [];
  final List<ContentItem> _myList = [];
  List<ContentItem> _searchResults = [];
  String _currentQuery = '';

  List<ContentItem> get trendingNow => _trendingNow;
  List<ContentItem> get popularMovies => _popularMovies;
  List<ContentItem> get topRatedMovies => _topRatedMovies;
  List<ContentItem> get actionMovies => _actionMovies;
  List<ContentItem> get comedyMovies => _comedyMovies;
  List<ContentItem> get horrorMovies => _horrorMovies;
  List<ContentItem> get sciFiMovies => _sciFiMovies;
  List<ContentItem> get romanceMovies => _romanceMovies;
  List<ContentItem> get animeContent => _animeContent;
  List<ContentItem> get kidsContent => _kidsContent;
  List<ContentItem> get documentaries => _documentaries;
  List<ContentItem> get comingSoon => _comingSoon;
  List<ContentItem> get newAndHot => _newAndHot;
  List<ContentItem> get continueWatching => _continueWatching;
  List<ContentItem> get myList => _myList;
  List<ContentItem> get searchResults => _searchResults;
  String get currentQuery => _currentQuery;

  ContentItem? get featured => _trendingNow.isNotEmpty ? _trendingNow.first : null;

  List<ContentItem> get categories {
    final cats = <ContentItem>[];
    cats.addAll(_continueWatching);
    cats.addAll(_trendingNow);
    cats.addAll(_topRatedMovies);
    cats.addAll(_popularMovies);
    return cats;
  }

  void init() {
    _isLoading = true;
    notifyListeners();

    _trendingNow = ComprehensiveData.trendingNow;
    _popularMovies = ComprehensiveData.popularMovies;
    _topRatedMovies = ComprehensiveData.topRatedMovies;
    _actionMovies = ComprehensiveData.actionMovies;
    _comedyMovies = ComprehensiveData.comedyMovies;
    _horrorMovies = ComprehensiveData.horrorMovies;
    _sciFiMovies = ComprehensiveData.sciFiMovies;
    _romanceMovies = ComprehensiveData.romanceMovies;
    _animeContent = ComprehensiveData.animeContent;
    _kidsContent = ComprehensiveData.kidsContent;
    _documentaries = ComprehensiveData.documentaries;
    _comingSoon = ComprehensiveData.comingSoon;
    _newAndHot = ComprehensiveData.newAndHot;

    _continueWatching = [
      ComprehensiveData.trendingNow[3],
      ComprehensiveData.trendingNow[4],
      ComprehensiveData.trendingNow[0],
      ComprehensiveData.popularMovies[1],
    ];

    _isLoading = false;
    notifyListeners();
  }

  void login(String email, String password) {
    _isAuthenticated = true;
    _currentProfile = _profiles.first;
    notifyListeners();
  }

  void signup(String name, String email, String password) {
    _profiles = [
      UserProfile(
        id: '1', name: name,
        avatarColor: '#E50914',
        initials: name.isNotEmpty ? name[0].toUpperCase() : 'U',
      ),
      ..._profiles.where((p) => p.id != '1'),
    ];
    _isAuthenticated = true;
    _currentProfile = _profiles.first;
    notifyListeners();
  }

  void logout() {
    _isAuthenticated = false;
    _currentProfile = null;
    notifyListeners();
  }

  void selectProfile(UserProfile profile) {
    _currentProfile = profile;
    notifyListeners();
  }

  void addProfile(UserProfile profile) {
    _profiles.add(profile);
    notifyListeners();
  }

  void removeProfile(String id) {
    _profiles.removeWhere((p) => p.id == id);
    if (_currentProfile?.id == id && _profiles.isNotEmpty) {
      _currentProfile = _profiles.first;
    }
    notifyListeners();
  }

  void updateProfile(UserProfile updated) {
    final index = _profiles.indexWhere((p) => p.id == updated.id);
    if (index != -1) {
      _profiles[index] = updated;
      if (_currentProfile?.id == updated.id) {
        _currentProfile = updated;
      }
      notifyListeners();
    }
  }

  void toggleMyList(ContentItem item) {
    final exists = _myList.any((c) => c.id == item.id);
    if (exists) {
      _myList.removeWhere((c) => c.id == item.id);
    } else {
      _myList.add(item);
    }
    notifyListeners();
  }

  bool isInMyList(int id) => _myList.any((c) => c.id == id);

  void addToContinueWatching(ContentItem item) {
    _continueWatching.removeWhere((c) => c.id == item.id);
    _continueWatching.insert(0, item);
    if (_continueWatching.length > 10) {
      _continueWatching = _continueWatching.sublist(0, 10);
    }
    notifyListeners();
  }

  void search(String query) {
    _currentQuery = query;
    if (query.isEmpty) {
      _searchResults = [];
      notifyListeners();
      return;
    }

    final q = query.toLowerCase();
    _searchResults = ComprehensiveData.allContent.where((item) {
      final matchesQuery = item.displayTitle.toLowerCase().contains(q) ||
          item.overview.toLowerCase().contains(q) ||
          item.genres.any((g) => g.toLowerCase().contains(q)) ||
          (item.cast?.toLowerCase().contains(q) ?? false) ||
          (item.director?.toLowerCase().contains(q) ?? false);

      if (_searchFilter == 'Movies') return matchesQuery && item.isMovie;
      if (_searchFilter == 'Series') return matchesQuery && item.isTvShow;
      return matchesQuery;
    }).toList();

    if (query.isNotEmpty && !_searchHistory.contains(query)) {
      _searchHistory.insert(0, query);
      if (_searchHistory.length > 20) {
        _searchHistory = _searchHistory.sublist(0, 20);
      }
    }

    notifyListeners();
  }

  void setSearchFilter(String filter) {
    _searchFilter = filter;
    if (_currentQuery.isNotEmpty) {
      search(_currentQuery);
    }
    notifyListeners();
  }

  void clearSearch() {
    _currentQuery = '';
    _searchResults = [];
    notifyListeners();
  }

  void removeSearchHistory(String query) {
    _searchHistory.remove(query);
    notifyListeners();
  }

  void clearSearchHistory() {
    _searchHistory.clear();
    notifyListeners();
  }

  List<ContentItem> getContentByGenre(String genre) {
    return ComprehensiveData.allContent
        .where((c) => c.genres.any((g) => g.toLowerCase() == genre.toLowerCase()))
        .toList();
  }

  List<ContentItem> getSimilarContent(ContentItem item) {
    return ComprehensiveData.allContent
        .where((c) =>
            c.id != item.id &&
            c.genres.any((g) => item.genres.contains(g)))
        .toList()
      ..sort((a, b) => b.voteAverage.compareTo(a.voteAverage));
  }

  List<ContentItem> getRecommendedForYou(ContentItem item) {
    return getSimilarContent(item).take(10).toList();
  }
}

final appStateProvider = ChangeNotifierProvider<AppState>((ref) => AppState());
