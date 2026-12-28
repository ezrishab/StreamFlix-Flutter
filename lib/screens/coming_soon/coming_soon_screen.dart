import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../constants/app_colors.dart';
import '../../constants/api_constants.dart';
import '../../models/content_item.dart';
import '../../providers/app_state.dart';
import '../movie_detail_screen.dart';

class ComingSoonScreen extends ConsumerWidget {
  const ComingSoonScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appStateProvider);

    return Scaffold(
      backgroundColor: AppColors.streamflixBlack,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Text(
                  'Coming Soon',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.streamflixWhite),
                ),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => _buildComingSoonItem(context, ref, state.comingSoon[index]),
                childCount: state.comingSoon.length,
              ),
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16, 24, 16, 8),
                child: Text(
                  'New & Hot',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.streamflixWhite),
                ),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => _buildComingSoonItem(context, ref, state.newAndHot[index]),
                childCount: state.newAndHot.length,
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 40)),
          ],
        ),
      ),
    );
  }

  Widget _buildComingSoonItem(BuildContext context, WidgetRef ref, ContentItem item) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => MovieDetailScreen(movie: item.toMovie())),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Stack(
                children: [
                  CachedNetworkImage(
                    imageUrl: '${ImageConstants.tmdbImageBase}/w780${item.backdropPath}',
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                    memCacheWidth: 780,
                    placeholder: (context, url) => Container(
                      width: double.infinity,
                      height: 200,
                      color: AppColors.streamflixMediumGrey,
                    ),
                    errorWidget: (context, url, error) => Container(
                      width: double.infinity,
                      height: 200,
                      color: AppColors.streamflixMediumGrey,
                    ),
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.streamflixRed,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        item.releaseDate.isNotEmpty ? 'Coming ${item.releaseDate}' : 'Coming Soon',
                        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.white),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.6),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.notifications_none, color: Colors.white, size: 20),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              item.displayTitle,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.streamflixWhite),
            ),
            const SizedBox(height: 4),
            Text(
              item.overview,
              style: const TextStyle(fontSize: 12, color: AppColors.streamflixLightGrey, height: 1.4),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
