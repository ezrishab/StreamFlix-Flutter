import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../constants/app_colors.dart';
import '../../constants/api_constants.dart';
import '../../models/content_item.dart';
import '../../models/episode.dart';
import '../../providers/app_state.dart';
import '../../data/comprehensive_data.dart';
import '../player/enhanced_player_screen.dart';
import '../movie_detail_screen.dart';
import '../../widgets/movie_poster_card.dart';

class SeriesDetailScreen extends ConsumerStatefulWidget {
  final ContentItem content;

  const SeriesDetailScreen({super.key, required this.content});

  @override
  ConsumerState<SeriesDetailScreen> createState() => _SeriesDetailScreenState();
}

class _SeriesDetailScreenState extends ConsumerState<SeriesDetailScreen> {
  int _selectedSeason = 1;
  bool _showAllEpisodes = false;

  @override
  Widget build(BuildContext context) {
    final content = widget.content;
    final seasons = content.seasons ?? [];
    final episodes = ComprehensiveData.getSeasonEpisodes(_selectedSeason, content.displayTitle);
    final displayEpisodes = _showAllEpisodes ? episodes : episodes.take(3).toList();
    final similar = ref.read(appStateProvider.notifier).getSimilarContent(content);

    return Scaffold(
      backgroundColor: AppColors.streamflixBlack,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(content),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTitle(content),
                  const SizedBox(height: 16),
                  _buildActionButtons(content),
                  const SizedBox(height: 16),
                  _buildMetaInfo(content),
                  const SizedBox(height: 12),
                  Text(content.overview, style: const TextStyle(fontSize: 14, color: AppColors.streamflixWhite, height: 1.4)),
                  const SizedBox(height: 16),
                  if (content.voteAverage > 0)
                    Text(
                      '${(content.voteAverage * 10).toInt()}% Match',
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF46D361)),
                    ),
                  if (content.tagline != null && content.tagline!.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Text(
                      content.tagline!,
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.streamflixLightGrey, fontStyle: FontStyle.italic),
                    ),
                  ],
                  const SizedBox(height: 20),
                  if (content.director != null)
                    Text('Creator: ${content.director}', style: const TextStyle(fontSize: 12, color: AppColors.streamflixLightGrey)),
                  if (content.cast != null) ...[
                    const SizedBox(height: 4),
                    Text('Cast: ${content.cast}', style: const TextStyle(fontSize: 12, color: AppColors.streamflixLightGrey)),
                  ],
                  const SizedBox(height: 24),
                  if (seasons.isNotEmpty) _buildSeasonSelector(seasons),
                  const SizedBox(height: 16),
                  _buildEpisodesList(displayEpisodes, content),
                  if (episodes.length > 3 && !_showAllEpisodes)
                    TextButton(
                      onPressed: () => setState(() => _showAllEpisodes = true),
                      child: const Text('Show All Episodes', style: TextStyle(color: AppColors.streamflixWhite)),
                    ),
                  const SizedBox(height: 24),
                  if (similar.isNotEmpty) _buildSimilarSection(similar),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(ContentItem content) {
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
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: '${ImageConstants.tmdbImageBase}/original${content.backdropPath}',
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
          ],
        ),
      ),
    );
  }

  Widget _buildTitle(ContentItem content) {
    return Row(
      children: [
        const Text('N', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Color(0xFFE50914))),
        const SizedBox(width: 6),
        const Text('SERIES', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white, letterSpacing: 2)),
        const Spacer(),
        Text(
          content.displayTitle,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white),
        ),
      ],
    );
  }

  Widget _buildActionButtons(ContentItem content) {
    final isInList = ref.read(appStateProvider.notifier).isInMyList(content.id);

    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () => _playEpisode(0),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            ),
            icon: const Icon(Icons.play_arrow, color: Colors.black, size: 28),
            label: const Text('Play', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black)),
          ),
        ),
        const SizedBox(width: 10),
        _buildActionButton(
          icon: isInList ? Icons.check : Icons.add,
          label: 'My List',
          onTap: () => ref.read(appStateProvider.notifier).toggleMyList(content),
        ),
        const SizedBox(width: 10),
        _buildActionButton(icon: Icons.download, onTap: () {}),
        const SizedBox(width: 10),
        _buildActionButton(icon: Icons.share, onTap: () {}),
      ],
    );
  }

  Widget _buildActionButton({required IconData icon, String? label, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: label != null ? 16 : 12),
        decoration: BoxDecoration(
          color: AppColors.streamflixMediumGrey,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 22),
            if (label != null) ...[
              const SizedBox(width: 6),
              Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildMetaInfo(ContentItem content) {
    return Wrap(
      spacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        if (content.voteAverage > 0)
          Text(
            '${(content.voteAverage * 10).toInt()}% Match',
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF46D361)),
          ),
        Text(content.year, style: const TextStyle(fontSize: 13, color: AppColors.streamflixLightGrey)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.streamflixLightGrey),
            borderRadius: BorderRadius.circular(2),
          ),
          child: Text(content.maturityRating, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.streamflixLightGrey)),
        ),
        if (content.numberOfSeasons != null)
          Text('${content.numberOfSeasons} Season${content.numberOfSeasons! > 1 ? 's' : ''}', style: const TextStyle(fontSize: 13, color: AppColors.streamflixLightGrey)),
        const Icon(Icons.hd, color: AppColors.streamflixLightGrey, size: 16),
      ],
    );
  }

  Widget _buildSeasonSelector(List<SeasonInfo> seasons) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.streamflixDarkGrey,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: seasons.map((s) {
          final isActive = _selectedSeason == s.seasonNumber;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() {
                _selectedSeason = s.seasonNumber;
                _showAllEpisodes = false;
              }),
              child: Container(
                alignment: Alignment.center,
                decoration: isActive
                    ? BoxDecoration(
                        border: Border(bottom: BorderSide(color: AppColors.streamflixRed, width: 3)),
                      )
                    : null,
                child: Text(
                  s.name,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                    color: isActive ? Colors.white : AppColors.streamflixLightGrey,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildEpisodesList(List<Episode> episodes, ContentItem content) {
    return Column(
      children: episodes.map((ep) => _buildEpisodeCard(ep, content)).toList(),
    );
  }

  Widget _buildEpisodeCard(Episode episode, ContentItem content) {
    return GestureDetector(
      onTap: () => _playEpisode(episode.episodeNumber - 1),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Stack(
                children: [
                  Container(
                    height: 180,
                    width: double.infinity,
                    color: AppColors.streamflixDarkGrey,
                    child: Center(
                      child: Icon(Icons.play_circle_outline, color: Colors.white.withValues(alpha: 0.5), size: 48),
                    ),
                  ),
                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(episode.runtimeText, style: const TextStyle(fontSize: 11, color: Colors.white)),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 3,
                      color: Colors.white.withValues(alpha: 0.3),
                      child: FractionallySizedBox(
                        widthFactor: episode.progress,
                        child: Container(color: AppColors.streamflixRed),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  'E${episode.episodeNumber}',
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.streamflixWhite),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    episode.title,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.streamflixWhite),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: const Icon(Icons.download, color: AppColors.streamflixLightGrey, size: 20),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              episode.overview,
              style: const TextStyle(fontSize: 12, color: AppColors.streamflixLightGrey, height: 1.4),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSimilarSection(List<ContentItem> similar) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('More Like This', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.streamflixWhite)),
        const SizedBox(height: 12),
        SizedBox(
          height: 200,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: similar.length.clamp(0, 10),
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final m = similar[index];
              return MoviePosterCard(
                movie: m.toMovie(),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => MovieDetailScreen(movie: m.toMovie())),
                ),
                width: 130,
                height: 195,
              );
            },
          ),
        ),
      ],
    );
  }

  void _playEpisode(int episodeIndex) {
    final episodes = ComprehensiveData.getSeasonEpisodes(_selectedSeason, widget.content.displayTitle);
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => EnhancedPlayerScreen(
          content: widget.content,
          episodes: episodes,
          currentEpisodeIndex: episodeIndex,
        ),
      ),
    );
  }
}
