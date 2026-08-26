import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/movie.dart';

class CastCard extends StatelessWidget {
  final CastMember cast;
  final VoidCallback? onTap;

  const CastCard({
    super.key,
    required this.cast,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 100,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF2F2F2F),
              ),
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: cast.profileUrl,
                  fit: BoxFit.cover,
                  memCacheWidth: 160,
                  placeholder: (context, url) => Container(
                    color: const Color(0xFF2F2F2F),
                    child: const Icon(Icons.person, color: Color(0xFF808080), size: 32),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: const Color(0xFF2F2F2F),
                    child: const Icon(Icons.person, color: Color(0xFF808080), size: 32),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              cast.name,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: Color(0xFFF5F5F1),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 2),
            Text(
              cast.character,
              style: const TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w400,
                color: Color(0xFF999999),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
