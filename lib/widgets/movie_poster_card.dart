import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../constants/app_colors.dart';
import '../models/movie.dart';

class MoviePosterCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback? onTap;
  final VoidCallback? onPlayTap;
  final double? width;
  final double? height;
  final bool showTitle;
  final bool showMatch;
  final bool showPlayButton;

  const MoviePosterCard({
    super.key,
    required this.movie,
    this.onTap,
    this.onPlayTap,
    this.width,
    this.height,
    this.showTitle = false,
    this.showMatch = true,
    this.showPlayButton = true,
  });

  @override
  Widget build(BuildContext context) {
    final cardWidth = width ?? 110;
    final cardHeight = height ?? 165;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: cardWidth,
            height: cardHeight,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: AppColors.streamflixMediumGrey,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: movie.posterUrl,
                    fit: BoxFit.cover,
                    memCacheWidth: (cardWidth * 2).toInt(),
                    placeholder: (context, url) => Container(
                      color: AppColors.streamflixMediumGrey,
                      child: const Center(
                        child: Icon(Icons.movie, color: AppColors.streamflixLightGrey, size: 32),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: AppColors.streamflixMediumGrey,
                      child: const Center(
                        child: Icon(Icons.movie, color: AppColors.streamflixLightGrey, size: 32),
                      ),
                    ),
                  ),
                  if (showPlayButton && movie.trailerId != null)
                    Positioned(
                      bottom: 28,
                      right: 4,
                      child: GestureDetector(
                        onTap: onPlayTap,
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.7),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.play_arrow,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                  if (showMatch && movie.voteAverage > 0)
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [AppColors.transparent, AppColors.pureBlack],
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.thumb_up, size: 10, color: AppColors.badgeGreen),
                            const SizedBox(width: 3),
                            Text(
                              '${movie.matchPercentage.toInt()}%',
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: AppColors.badgeGreen,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          if (showTitle) ...[
            const SizedBox(height: 4),
            SizedBox(
              width: cardWidth,
              child: Text(
                movie.displayTitle,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppColors.streamflixWhite,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
