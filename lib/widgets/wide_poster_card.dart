import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/movie.dart';

class WidePosterCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback? onTap;

  const WidePosterCard({
    super.key,
    required this.movie,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: const Color(0xFF2F2F2F),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: CachedNetworkImage(
            imageUrl: movie.backdropUrl,
            fit: BoxFit.cover,
            memCacheWidth: 320,
            placeholder: (context, url) => Container(color: const Color(0xFF2F2F2F)),
            errorWidget: (context, url, error) => Container(
              color: const Color(0xFF2F2F2F),
              child: const Icon(Icons.movie, color: Color(0xFF808080)),
            ),
          ),
        ),
      ),
    );
  }
}
