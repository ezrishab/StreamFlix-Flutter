import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import '../../constants/app_colors.dart';
import '../../constants/api_constants.dart';
import '../../models/content_item.dart';
import '../../providers/app_state.dart';
import '../../widgets/content_category_row.dart';
import '../../models/category.dart';
import '../../models/movie.dart';
import '../movie_detail_screen.dart';
import '../trailer_player_screen.dart';
import '../player/enhanced_player_screen.dart';

class EnhancedHomeScreen extends ConsumerStatefulWidget {
  const EnhancedHomeScreen({super.key});

  @override
  ConsumerState<EnhancedHomeScreen> createState() => _EnhancedHomeScreenState();
}

class _EnhancedHomeScreenState extends ConsumerState<EnhancedHomeScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _showAppBarBackground = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(appStateProvider.notifier).init();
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
    final state = ref.watch(appStateProvider);

    return Scaffold(
      backgroundColor: AppColors.streamflixBlack,
      body: state.isLoading ? _buildLoading() : _buildContent(state),
    );
  }

  Widget _buildLoading() {
    return Shimmer.fromColors(
      baseColor: AppColors.streamflixDarkGrey,
      highlightColor: AppColors.streamflixMediumGrey,
      child: Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.65,
            child: Container(color: Colors.white),
          ),
          const SizedBox(height: 20),
          ...List.generate(4, (i) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(width: 200, height: 20, color: Colors.white),
                const SizedBox(height: 12),
                SizedBox(
                  height: 180,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: 6,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (_, _) => Container(width: 130, height: 180, color: Colors.white),
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildContent(AppState state) {
    return Stack(
      children: [
        CustomScrollView(
          controller: _scrollController,
          slivers: [
            SliverToBoxAdapter(
              child: _buildFeaturedBanner(state),
            ),
            SliverToBoxAdapter(
              child: _buildCategories(state),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 40)),
          ],
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: _buildAppBar(),
        ),
      ],
    );
  }

  Widget _buildAppBar() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      color: _showAppBarBackground
          ? AppColors.streamflixBlack
          : Colors.transparent,
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
      child: SizedBox(
        height: 56,
        child: Row(
          children: [
            const SizedBox(width: 16),
            ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [Color(0xFFE50914), Color(0xFFB20710)],
              ).createShader(bounds),
              child: const Text(
                'NETFLIX',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  letterSpacing: 3,
                ),
              ),
            ),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.cast, color: Colors.white, size: 24),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.notifications_outlined, color: Colors.white, size: 24),
              onPressed: () => Navigator.of(context).pushNamed('/notifications'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturedBanner(AppState state) {
    final featured = state.featured;
    if (featured == null) return const SizedBox(height: 400);

    return GestureDetector(
      onTap: () => _navigateToDetail(featured),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.65,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: '${ImageConstants.tmdbImageBase}/original${featured.backdropPath}',
              fit: BoxFit.cover,
              memCacheWidth: 1200,
              placeholder: (context, url) => Container(color: AppColors.streamflixMediumGrey),
              errorWidget: (context, url, error) => Container(color: AppColors.streamflixMediumGrey),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.transparent,
                    AppColors.streamflixBlack,
                  ],
                  stops: const [0.0, 0.4, 1.0],
                ),
              ),
            ),
            Positioned(
              bottom: 60,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  if (featured.isTvShow)
                    Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('N', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Color(0xFFE50914))),
                          const SizedBox(width: 4),
                          Text('SERIES', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white, letterSpacing: 2)),
                        ],
                      ),
                    ),
                  Text(
                    featured.displayTitle,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: 1,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  if (featured.voteAverage > 0)
                    Text(
                      '${featured.matchPercentage.isNotEmpty ? featured.matchPercentage : (featured.voteAverage * 10).toInt()}% Match',
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF46D361)),
                    ),
                ],
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 48),
                child: Row(
                  children: [
                    _buildBannerButton(Icons.add, 'My List', onTap: () {
                      ref.read(appStateProvider.notifier).toggleMyList(featured);
                    }),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildPlayButton(),
                    ),
                    const SizedBox(width: 16),
                    _buildBannerButton(Icons.info_outline, 'Info', onTap: () => _navigateToDetail(featured)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlayButton() {
    return ElevatedButton.icon(
      onPressed: () => _playContent(ref.read(appStateProvider).featured!),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      icon: const Icon(Icons.play_arrow, color: Colors.black, size: 28),
      label: const Text(
        'Play',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black),
      ),
    );
  }

  Widget _buildBannerButton(IconData icon, String label, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 10, color: Colors.white.withValues(alpha: 0.8))),
        ],
      ),
    );
  }

  Widget _buildCategories(AppState state) {
    return Column(
      children: [
        if (state.continueWatching.isNotEmpty)
          _buildCategoryRow('Continue Watching', state.continueWatching.map((c) => c.toMovie()).toList(), CategoryType.continueWatching),
        _buildCategoryRow('Trending Now', state.trendingNow.map((c) => c.toMovie()).toList(), CategoryType.standard),
        _buildTopTenRow('Top 10 in India Today', state.trendingNow.take(10).toList()),
        _buildCategoryRow('Popular Movies', state.popularMovies.map((c) => c.toMovie()).toList(), CategoryType.standard),
        _buildCategoryRow('Top Rated Movies', state.topRatedMovies.map((c) => c.toMovie()).toList(), CategoryType.standard),
        if (state.actionMovies.isNotEmpty)
          _buildCategoryRow('Action', state.actionMovies.map((c) => c.toMovie()).toList(), CategoryType.standard),
        if (state.comedyMovies.isNotEmpty)
          _buildCategoryRow('Comedy', state.comedyMovies.map((c) => c.toMovie()).toList(), CategoryType.standard),
        if (state.horrorMovies.isNotEmpty)
          _buildCategoryRow('Horror', state.horrorMovies.map((c) => c.toMovie()).toList(), CategoryType.standard),
        if (state.sciFiMovies.isNotEmpty)
          _buildCategoryRow('Sci-Fi', state.sciFiMovies.map((c) => c.toMovie()).toList(), CategoryType.standard),
        if (state.romanceMovies.isNotEmpty)
          _buildCategoryRow('Romance', state.romanceMovies.map((c) => c.toMovie()).toList(), CategoryType.standard),
        if (state.animeContent.isNotEmpty)
          _buildCategoryRow('Anime', state.animeContent.map((c) => c.toMovie()).toList(), CategoryType.standard),
        if (state.kidsContent.isNotEmpty)
          _buildCategoryRow('Kids', state.kidsContent.map((c) => c.toMovie()).toList(), CategoryType.standard),
        if (state.documentaries.isNotEmpty)
          _buildCategoryRow('Documentaries', state.documentaries.map((c) => c.toMovie()).toList(), CategoryType.standard),
        if (state.comingSoon.isNotEmpty)
          _buildCategoryRow('Coming Soon', state.comingSoon.map((c) => c.toMovie()).toList(), CategoryType.standard),
        if (state.myList.isNotEmpty)
          _buildCategoryRow('My List', state.myList.map((c) => c.toMovie()).toList(), CategoryType.standard),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildCategoryRow(String title, List<Movie> movies, CategoryType type) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: ContentCategoryRow(
        category: ContentCategory(title: title, movies: movies, type: type),
        onMovieTap: (movie) => _navigateToDetailFromMovie(movie),
        onMoviePlayTap: (movie) => _playTrailer(movie),
      ),
    );
  }

  Widget _buildTopTenRow(String title, List<ContentItem> items) {
    final movies = items.map((c) => c.toMovie()).toList();
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: ContentCategoryRow(
        category: ContentCategory(title: title, movies: movies, type: CategoryType.topTen),
        onMovieTap: (movie) => _navigateToDetailFromMovie(movie),
        onMoviePlayTap: (movie) => _playTrailer(movie),
      ),
    );
  }

  void _navigateToDetail(ContentItem item) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (_, _, _) => MovieDetailScreen(movie: item.toMovie()),
        transitionsBuilder: (_, animation, _, child) => FadeTransition(opacity: animation, child: child),
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }

  void _navigateToDetailFromMovie(Movie movie) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (_, _, _) => MovieDetailScreen(movie: movie),
        transitionsBuilder: (_, animation, _, child) => FadeTransition(opacity: animation, child: child),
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

  void _playContent(ContentItem content) {
    ref.read(appStateProvider.notifier).addToContinueWatching(content);
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => EnhancedPlayerScreen(content: content),
      ),
    );
  }
}
