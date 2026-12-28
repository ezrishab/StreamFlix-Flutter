import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../constants/app_colors.dart';
import '../models/movie.dart';
import '../models/category.dart';
import '../providers/home_provider.dart';
import '../widgets/streamflix_app_bar.dart';
import '../widgets/featured_banner.dart';
import '../widgets/content_category_row.dart';
import 'movie_detail_screen.dart';
import 'trailer_player_screen.dart';

final _homeProvider = ChangeNotifierProvider<HomeProvider>((ref) => HomeProvider());

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _showAppBarBackground = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(_homeProvider.notifier).loadAllData();
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.offset > 200 && !_showAppBarBackground) {
      setState(() => _showAppBarBackground = true);
    } else if (_scrollController.offset <= 200 && _showAppBarBackground) {
      setState(() => _showAppBarBackground = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = ref.watch(_homeProvider);

    if (provider.isLoading && provider.trendingAll.isEmpty) {
      return Scaffold(
        backgroundColor: AppColors.streamflixBlack,
        body: _buildLoading(),
      );
    }

    if (provider.error != null && provider.trendingAll.isEmpty) {
      return Scaffold(
        backgroundColor: AppColors.streamflixBlack,
        body: _buildError(provider),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.streamflixBlack,
      body: Stack(
        children: [
          CustomScrollView(
            controller: _scrollController,
            slivers: [
              SliverToBoxAdapter(
                child: FeaturedBanner(
                  movie: provider.featured,
                  isInMyList: provider.isInMyList(provider.featured.id),
                  onTap: () => _navigateToDetail(provider.featured),
                  onPlayPressed: () => _playTrailer(provider.featured),
                  onAddPressed: () => ref.read(_homeProvider.notifier).toggleMyList(provider.featured),
                ),
              ),
              SliverToBoxAdapter(
                child: _buildCategoryContent(provider),
              ),
              const SliverToBoxAdapter(
                child: SizedBox(height: 40),
              ),
            ],
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: StreamFlixAppBar(
              showBackButton: false,
              backgroundColor: _showAppBarBackground
                  ? AppColors.streamflixBlack
                  : AppColors.transparent,
              action: GestureDetector(
                onTap: () => _navigateToProfiles(),
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE50914),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Center(
                    child: Text(
                      'R',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoading() {
    return const Center(
      child: CircularProgressIndicator(color: AppColors.streamflixRed),
    );
  }

  Widget _buildError(HomeProvider provider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, color: AppColors.streamflixRed, size: 48),
          const SizedBox(height: 16),
          Text(provider.error ?? 'Something went wrong', style: const TextStyle(color: AppColors.streamflixWhite)),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => ref.read(_homeProvider.notifier).loadAllData(),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.streamflixRed),
            child: const Text('Retry', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryContent(HomeProvider provider) {
    final categories = <ContentCategory>[
      if (provider.continueWatching.isNotEmpty)
        ContentCategory(
          title: 'Continue Watching',
          movies: provider.continueWatching,
          type: CategoryType.continueWatching,
        ),
      ContentCategory(
        title: 'Trending Now',
        movies: provider.trendingAll,
        type: CategoryType.standard,
      ),
      if (provider.topRatedMovies.isNotEmpty)
        ContentCategory(
          title: 'Top Rated Movies',
          movies: provider.topRatedMovies,
          type: CategoryType.standard,
        ),
      ContentCategory(
        title: 'Top 10 in India Today',
        movies: provider.trendingAll.take(10).toList(),
        type: CategoryType.topTen,
      ),
      if (provider.popularMovies.isNotEmpty)
        ContentCategory(
          title: 'Popular Movies',
          movies: provider.popularMovies,
          type: CategoryType.standard,
        ),
      if (provider.nowPlayingMovies.isNotEmpty)
        ContentCategory(
          title: 'Now Playing',
          movies: provider.nowPlayingMovies,
          type: CategoryType.standard,
        ),
      if (provider.trendingTv.isNotEmpty)
        ContentCategory(
          title: 'Popular TV Shows',
          movies: provider.trendingTv,
          type: CategoryType.standard,
        ),
      if (provider.topRatedTv.isNotEmpty)
        ContentCategory(
          title: 'Top Rated TV Shows',
          movies: provider.topRatedTv,
          type: CategoryType.standard,
        ),
      if (provider.airingTodayTv.isNotEmpty)
        ContentCategory(
          title: 'Airing Today',
          movies: provider.airingTodayTv,
          type: CategoryType.wide,
        ),
      if (provider.upcomingMovies.isNotEmpty)
        ContentCategory(
          title: 'Coming Soon',
          movies: provider.upcomingMovies,
          type: CategoryType.standard,
        ),
      if (provider.myList.isNotEmpty)
        ContentCategory(
          title: 'My List',
          movies: provider.myList,
          type: CategoryType.standard,
        ),
    ];

    return Column(
      children: categories
          .map(
            (category) => Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: ContentCategoryRow(
                category: category,
                onMovieTap: (movie) => _navigateToDetail(movie),
                onMoviePlayTap: (movie) => _playTrailer(movie),
              ),
            ),
          )
          .toList(),
    );
  }

  void _navigateToDetail(Movie movie) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            MovieDetailScreen(movie: movie),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }

  void _playTrailer(Movie movie) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TrailerPlayerScreen(
          movieId: movie.id,
          title: movie.displayTitle,
          isTv: movie.isTvShow,
          trailerId: movie.trailerId,
          movie: movie,
        ),
      ),
    );
  }

  void _navigateToProfiles() {
    Navigator.of(context).pushNamed('/profiles');
  }
}
