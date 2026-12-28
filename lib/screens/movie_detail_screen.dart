import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../constants/app_colors.dart';
import '../models/movie.dart';
import '../models/content_item.dart';
import '../providers/detail_provider.dart';
import '../providers/app_state.dart';
import '../widgets/cast_card.dart';
import '../widgets/movie_poster_card.dart';
import 'trailer_player_screen.dart';
import 'person_detail_screen.dart';

class MovieDetailScreen extends ConsumerStatefulWidget {
  final Movie movie;

  const MovieDetailScreen({super.key, required this.movie});

  @override
  ConsumerState<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends ConsumerState<MovieDetailScreen> {
  late final DetailProvider _detailProvider;

  @override
  void initState() {
    super.initState();
    _detailProvider = DetailProvider();
    _detailProvider.addListener(_onDetailChanged);
    _detailProvider.loadMovieDetail(
      widget.movie.id,
      isTv: widget.movie.isTvShow,
      title: widget.movie.displayTitle,
    );
  }

  void _onDetailChanged() => setState(() {});

  @override
  void dispose() {
    _detailProvider.removeListener(_onDetailChanged);
    _detailProvider.dispose();
    super.dispose();
  }

  ContentItem _movieToContentItem(Movie movie) {
    return ContentItem(
      id: movie.id,
      title: movie.title,
      name: movie.name,
      overview: movie.overview,
      posterPath: movie.posterPath,
      backdropPath: movie.backdropPath,
      voteAverage: movie.voteAverage,
      releaseDate: movie.releaseDate,
      firstAirDate: movie.firstAirDate,
      mediaType: movie.mediaType,
      genreIds: movie.genreIds,
      popularity: movie.popularity,
      voteCount: movie.voteCount,
      adult: movie.adult,
      originalLanguage: movie.originalLanguage,
      trailerId: movie.trailerId,
      contentType: movie.isTvShow ? ContentType.series : ContentType.movie,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_detailProvider.isLoading) {
      return Scaffold(
        backgroundColor: AppColors.streamflixBlack,
        body: _buildLoading(),
      );
    }

    final detail = _detailProvider.movieDetail ?? widget.movie;

    return Scaffold(
      backgroundColor: AppColors.streamflixBlack,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(detail),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPlayAndDownloadButtons(context, detail),
                  const SizedBox(height: 16),
                  _buildMetaInfo(detail),
                  const SizedBox(height: 12),
                  Text(
                    detail.overview,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFFF5F5F1),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (detail.voteAverage > 0)
                    Text(
                      'Match ${detail.matchPercentage.toInt()}%',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF46D361),
                      ),
                    ),
                  const SizedBox(height: 16),
                  if (detail is MovieDetail && detail.tagline.isNotEmpty)
                    Text(
                      detail.tagline,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF999999),
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  const SizedBox(height: 16),
                  _buildCastSection(context),
                  const SizedBox(height: 20),
                  if (_detailProvider.trailers.isNotEmpty || _detailProvider.clips.isNotEmpty)
                    _buildVideosSection(context, _detailProvider),
                  if (_detailProvider.similar.isNotEmpty)
                    _buildSimilarSection(context, _detailProvider),
                  if (_detailProvider.recommendations.isNotEmpty)
                    _buildRecommendationsSection(context, _detailProvider),
                  _buildInfoSection(detail, _detailProvider),
                  if (_detailProvider.reviews.isNotEmpty)
                    _buildReviewsSection(_detailProvider),
                  _buildGenresRow(detail),
                  const SizedBox(height: 24),
                  _buildDetailInfoRows(detail),
                  const SizedBox(height: 40),
                ],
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

  SliverAppBar _buildSliverAppBar(Movie detail) {
    return SliverAppBar(
      expandedHeight: 280,
      pinned: true,
      backgroundColor: AppColors.streamflixBlack,
      leading: GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.5),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
        ),
      ),
      actions: [
        Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.5),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.cast, color: Colors.white, size: 20),
            onPressed: () {},
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: detail.backdropUrl,
              fit: BoxFit.cover,
              memCacheWidth: 800,
              placeholder: (context, url) => Container(color: AppColors.streamflixMediumGrey),
              errorWidget: (context, url, error) => Container(color: AppColors.streamflixMediumGrey),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.transparent, AppColors.streamflixBlack],
                  stops: const [0.4, 1.0],
                ),
              ),
            ),
            Positioned(
              bottom: 16,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  if (detail.isTvShow || detail.mediaType == 'tv')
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
                    detail.displayTitle,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: 1),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlayAndDownloadButtons(BuildContext context, Movie detail) {
    final appStateNotifier = ref.read(appStateProvider.notifier);
    final isInList = appStateNotifier.isInMyList(detail.id);

    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => TrailerPlayerScreen(
                    movieId: detail.id,
                    title: detail.displayTitle,
                    isTv: detail.isTvShow,
                    trailerId: widget.movie.trailerId,
                    movie: widget.movie,
                  ),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.play_arrow, color: Colors.black, size: 28),
                  SizedBox(width: 6),
                  Text('Play', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black)),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: () {
            appStateNotifier.toggleMyList(_movieToContentItem(detail));
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(isInList ? 'Removed from My List' : 'Added to My List'),
                duration: const Duration(seconds: 1),
                backgroundColor: AppColors.streamflixDarkGrey,
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.streamflixMediumGrey,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                Icon(
                  isInList ? Icons.check : Icons.add,
                  color: Colors.white,
                  size: 24,
                ),
                const SizedBox(width: 6),
                Text(
                  isInList ? 'My List' : 'My List',
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: () {},
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.streamflixMediumGrey,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Icon(Icons.download, color: Colors.white, size: 24),
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: () {},
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors.streamflixMediumGrey,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Icon(Icons.share, color: Colors.white, size: 24),
          ),
        ),
      ],
    );
  }

  Widget _buildMetaInfo(Movie detail) {
    return Wrap(
      spacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        if (detail.voteAverage > 0)
          Text(
            '${detail.matchPercentage.toInt()}% Match',
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF46D361)),
          ),
        Text(
          detail.year,
          style: const TextStyle(fontSize: 13, color: Color(0xFF999999)),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFF999999), width: 1),
            borderRadius: BorderRadius.circular(2),
          ),
          child: Text(
            detail.maturityRating,
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Color(0xFF999999)),
          ),
        ),
        if (detail is MovieDetail && detail.isTvShow && detail.numberOfSeasons != null)
          Text(
            '${detail.numberOfSeasons} Season${detail.numberOfSeasons! > 1 ? 's' : ''}',
            style: const TextStyle(fontSize: 13, color: Color(0xFF999999)),
          )
        else if (detail is MovieDetail && detail.runtime > 0)
          Text(
            '${detail.runtime}m',
            style: const TextStyle(fontSize: 13, color: Color(0xFF999999)),
          ),
        const Icon(Icons.hd, color: Color(0xFF999999), size: 16),
      ],
    );
  }

  Widget _buildCastSection(BuildContext context) {
    if (_detailProvider.cast.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Cast: ${_detailProvider.cast.take(5).map((c) => c.name).join(', ')}',
          style: const TextStyle(fontSize: 12, color: Color(0xFF999999)),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 160,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _detailProvider.cast.length.clamp(0, 15),
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              return CastCard(
                cast: _detailProvider.cast[index],
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => PersonDetailScreen(personId: _detailProvider.cast[index].id),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildVideosSection(BuildContext context, DetailProvider provider) {
    final allVideos = [...provider.trailers, ...provider.clips, ...provider.teasers];
    if (allVideos.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Videos', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFFF5F5F1))),
        const SizedBox(height: 12),
        SizedBox(
          height: 120,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: allVideos.length.clamp(0, 10),
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final video = allVideos[index];
              return GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => Scaffold(
                        backgroundColor: Colors.black,
                        body: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.network(video.thumbnailUrl, width: 300),
                              const SizedBox(height: 16),
                              Text(video.name, style: const TextStyle(color: Colors.white, fontSize: 14)),
                              const SizedBox(height: 8),
                              Text('Open on YouTube', style: const TextStyle(color: Color(0xFFE50914), fontSize: 12)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
                child: Container(
                  width: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: const Color(0xFF2F2F2F),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(4),
                            topRight: Radius.circular(4),
                          ),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              CachedNetworkImage(
                                imageUrl: video.thumbnailUrl,
                                fit: BoxFit.cover,
                                memCacheWidth: 400,
                                placeholder: (context, url) => Container(color: const Color(0xFF2F2F2F)),
                                errorWidget: (context, url, error) => Container(
                                  color: const Color(0xFF2F2F2F),
                                  child: const Icon(Icons.play_circle_outline, color: Color(0xFF808080), size: 40),
                                ),
                              ),
                              const Center(
                                child: Icon(Icons.play_circle_outline, color: Colors.white, size: 40),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(
                          video.name,
                          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Color(0xFFF5F5F1)),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildSimilarSection(BuildContext context, DetailProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('More Like This', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFFF5F5F1))),
        const SizedBox(height: 12),
        SizedBox(
          height: 200,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: provider.similar.length.clamp(0, 10),
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final m = provider.similar[index];
              return MoviePosterCard(
                movie: m,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => MovieDetailScreen(movie: m),
                    ),
                  );
                },
                width: 130,
                height: 195,
                showMatch: false,
              );
            },
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildRecommendationsSection(BuildContext context, DetailProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Recommended For You', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFFF5F5F1))),
        const SizedBox(height: 12),
        SizedBox(
          height: 200,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: provider.recommendations.length.clamp(0, 10),
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final m = provider.recommendations[index];
              return MoviePosterCard(
                movie: m,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => MovieDetailScreen(movie: m),
                    ),
                  );
                },
                width: 130,
                height: 195,
              );
            },
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildInfoSection(Movie detail, DetailProvider provider) {
    final director = provider.director;
    if (director == null || director.name.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Director: ${director.name}',
          style: const TextStyle(fontSize: 12, color: Color(0xFF999999)),
        ),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildReviewsSection(DetailProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Reviews', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFFF5F5F1))),
        const SizedBox(height: 12),
        ...provider.reviews.take(3).map(
          (review) => Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF1F1F1F),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 14,
                      backgroundColor: const Color(0xFF2F2F2F),
                      child: Text(
                        review.author.isNotEmpty ? review.author[0].toUpperCase() : '?',
                        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        review.author,
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFFF5F5F1)),
                      ),
                    ),
                    if (review.rating != null)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFF46D361),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          '${review.rating!.toInt()}/10',
                          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  review.content,
                  style: const TextStyle(fontSize: 12, color: Color(0xFFCCCCCC), height: 1.5),
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),
                if (review.createdAt != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    review.createdAt!.substring(0, 10),
                    style: const TextStyle(fontSize: 10, color: Color(0xFF666666)),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildGenresRow(Movie detail) {
    if (detail is! MovieDetail) return const SizedBox.shrink();
    if (detail.genres.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Genres', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFFF5F5F1))),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: detail.genres.map((g) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF2F2F2F),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFF444444), width: 1),
            ),
            child: Text(g.name, style: const TextStyle(fontSize: 12, color: Color(0xFFF5F5F1))),
          )).toList(),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildDetailInfoRows(Movie detail) {
    final d = detail is MovieDetail ? detail : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _infoRow('Original Language', detail.originalLanguage.toUpperCase()),
        const SizedBox(height: 6),
        _infoRow('Audio', 'English, Hindi, Tamil'),
        const SizedBox(height: 6),
        _infoRow('Subtitles', 'English, Hindi, Tamil, Telugu'),
        const SizedBox(height: 6),
        if (d != null) ...[
          if (d.budget != null && d.budget! > 0)
            _infoRow('Budget', '\$${(d.budget! / 1000000).toStringAsFixed(1)}M'),
          if (d.revenue != null && d.revenue! > 0) ...[
            const SizedBox(height: 6),
            _infoRow('Revenue', '\$${(d.revenue! / 1000000).toStringAsFixed(1)}M'),
          ],
          if (d.productionCompanies.isNotEmpty) ...[
            const SizedBox(height: 6),
            _infoRow('Production', d.productionCompanies.map((c) => c.name).join(', ')),
          ],
        ],
      ],
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: const TextStyle(fontSize: 12, color: Color(0xFF666666)),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontSize: 12, color: Color(0xFF999999)),
          ),
        ),
      ],
    );
  }
}
