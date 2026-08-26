import 'movie.dart';

enum CategoryType {
  standard,
  topTen,
  continueWatching,
  wide,
  original,
  network,
  genre,
}

class ContentCategory {
  final String title;
  final List<Movie> movies;
  final CategoryType type;

  const ContentCategory({
    required this.title,
    required this.movies,
    this.type = CategoryType.standard,
  });
}

class GenreCategory {
  final int id;
  final String name;

  const GenreCategory({required this.id, required this.name});

  factory GenreCategory.fromJson(Map<String, dynamic> json) {
    return GenreCategory(id: json['id'] ?? 0, name: json['name'] ?? '');
  }
}

class SearchResults {
  final List<Movie> movies;
  final List<Movie> tvShows;
  final List<Person> people;

  const SearchResults({
    this.movies = const [],
    this.tvShows = const [],
    this.people = const [],
  });
}
