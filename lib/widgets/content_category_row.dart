import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../models/category.dart';
import 'movie_poster_card.dart';
import 'top_ten_card.dart';
import 'continue_watching_card.dart';
import 'wide_poster_card.dart';

class ContentCategoryRow extends StatelessWidget {
  final ContentCategory category;
  final Function(Movie) onMovieTap;
  final Function(Movie)? onMoviePlayTap;

  const ContentCategoryRow({
    super.key,
    required this.category,
    required this.onMovieTap,
    this.onMoviePlayTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            category.title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFFF5F5F1),
            ),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: _getRowHeight(),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: category.movies.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final movie = category.movies[index];
              return _buildItem(movie, index);
            },
          ),
        ),
      ],
    );
  }

  double _getRowHeight() {
    switch (category.type) {
      case CategoryType.topTen:
        return 200;
      case CategoryType.continueWatching:
        return 180;
      case CategoryType.wide:
        return 120;
      default:
        return 200;
    }
  }

  Widget _buildItem(Movie movie, int index) {
    switch (category.type) {
      case CategoryType.topTen:
        return TopTenCard(
          movie: movie,
          rank: index + 1,
          onTap: () => onMovieTap(movie),
        );
      case CategoryType.continueWatching:
        return ContinueWatchingCard(
          movie: movie,
          onTap: () => onMovieTap(movie),
        );
      case CategoryType.wide:
        return WidePosterCard(
          movie: movie,
          onTap: () => onMovieTap(movie),
        );
      case CategoryType.original:
        return MoviePosterCard(
          movie: movie,
          onTap: () => onMovieTap(movie),
          onPlayTap: onMoviePlayTap != null ? () => onMoviePlayTap!(movie) : null,
          width: 130,
          height: 195,
        );
      default:
        return MoviePosterCard(
          movie: movie,
          onTap: () => onMovieTap(movie),
          onPlayTap: onMoviePlayTap != null ? () => onMoviePlayTap!(movie) : null,
          showTitle: true,
        );
    }
  }
}
