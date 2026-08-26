import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/movie.dart';

class TopTenCard extends StatelessWidget {
  final Movie movie;
  final int rank;
  final VoidCallback? onTap;

  const TopTenCard({
    super.key,
    required this.movie,
    required this.rank,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 200,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(
              width: 40,
              child: Text(
                '$rank',
                style: const TextStyle(
                  fontSize: 100,
                  fontWeight: FontWeight.w900,
                  color: Colors.transparent,
                  letterSpacing: -5,
                  height: 0.85,
                  shadows: [
                    Shadow(offset: Offset(3, 3), blurRadius: 0, color: Color(0xFFF5F5F1)),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 2),
            Container(
              width: 120,
              height: 170,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: const Color(0xFF2F2F2F),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: CachedNetworkImage(
                  imageUrl: movie.posterUrl,
                  fit: BoxFit.cover,
                  memCacheWidth: 240,
                  placeholder: (context, url) => Container(color: const Color(0xFF2F2F2F)),
                  errorWidget: (context, url, error) => Container(
                    color: const Color(0xFF2F2F2F),
                    child: const Icon(Icons.movie, color: Color(0xFF808080)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
