import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../constants/app_colors.dart';
import '../models/movie.dart';

class FeaturedBanner extends StatelessWidget {
  final Movie movie;
  final VoidCallback? onTap;
  final VoidCallback? onPlayPressed;
  final VoidCallback? onAddPressed;
  final bool isInMyList;

  const FeaturedBanner({
    super.key,
    required this.movie,
    this.onTap,
    this.onPlayPressed,
    this.onAddPressed,
    this.isInMyList = false,
  });

  @override
  Widget build(BuildContext context) {
    final bannerHeight = MediaQuery.of(context).size.height * 0.65;

    return SizedBox(
      height: bannerHeight,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CachedNetworkImage(
            imageUrl: movie.backdropUrl,
            fit: BoxFit.cover,
            memCacheWidth: (MediaQuery.of(context).size.width * 2).toInt(),
            placeholder: (context, url) => Container(
              color: AppColors.streamflixMediumGrey,
              child: const Center(
                child: CircularProgressIndicator(color: AppColors.streamflixRed),
              ),
            ),
            errorWidget: (context, url, error) => Container(
              color: AppColors.streamflixMediumGrey,
              child: const Icon(Icons.movie, color: AppColors.streamflixLightGrey, size: 48),
            ),
          ),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.transparent, AppColors.transparent, AppColors.streamflixBlack],
                stops: [0.0, 0.4, 1.0],
              ),
            ),
          ),
          Positioned(
            bottom: bannerHeight * 0.2,
            left: 0,
            right: 0,
            child: Column(
              children: [
                if (movie.isTvShow || movie.mediaType == 'tv')
                  Container(
                    margin: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('N', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.streamflixRed)),
                        const SizedBox(width: 4),
                        Text('SERIES', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.streamflixWhite, letterSpacing: 2)),
                      ],
                    ),
                  ),
                Text(
                  movie.displayTitle,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: AppColors.streamflixWhite,
                    letterSpacing: 1,
                  ),
                  textAlign: TextAlign.center,
                ),
                if (movie.voteAverage > 0) ...[
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.thumb_up, size: 12, color: AppColors.badgeGreen),
                      const SizedBox(width: 4),
                      Text(
                        '${movie.matchPercentage.toInt()}% Match',
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.badgeGreen),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          Positioned(
            bottom: bannerHeight * 0.07,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionButton(
                  icon: isInMyList ? Icons.check : Icons.add,
                  label: isInMyList ? 'My List' : 'My List',
                  onTap: onAddPressed,
                ),
                _buildPlayButton(),
                _buildActionButton(
                  icon: Icons.info_outline,
                  label: 'Info',
                  onTap: onTap,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlayButton() {
    return GestureDetector(
      onTap: onPlayPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.pureWhite,
          borderRadius: BorderRadius.circular(4),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.play_arrow, color: AppColors.pureBlack, size: 28),
            SizedBox(width: 4),
            Text('Play', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.pureBlack, letterSpacing: 0.5)),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({required IconData icon, required String label, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.streamflixWhite, size: 28),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(fontSize: 10, color: AppColors.streamflixWhite)),
        ],
      ),
    );
  }
}
