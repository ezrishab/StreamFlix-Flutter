import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/movie.dart';

class ContinueWatchingCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback? onTap;

  const ContinueWatchingCard({
    super.key,
    required this.movie,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 140,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 140,
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: const Color(0xFF2F2F2F),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CachedNetworkImage(
                      imageUrl: movie.backdropUrl,
                      fit: BoxFit.cover,
                      memCacheWidth: 280,
                      placeholder: (context, url) => Container(color: const Color(0xFF2F2F2F)),
                      errorWidget: (context, url, error) => Container(color: const Color(0xFF2F2F2F)),
                    ),
                    Center(
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.7),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.play_arrow, color: Colors.white, size: 22),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 4),
            SizedBox(
              width: 140,
              child: LinearProgressIndicator(
                value: 0.65,
                backgroundColor: const Color(0xFF2F2F2F),
                valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFE50914)),
                minHeight: 3,
              ),
            ),
            const SizedBox(height: 4),
            SizedBox(
              width: 140,
              child: Text(
                movie.displayTitle,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFFF5F5F1),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
