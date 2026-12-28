import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../constants/app_colors.dart';
import '../../models/movie.dart';
import '../../providers/app_state.dart';
import 'movie_detail_screen.dart';

class DownloadsScreen extends ConsumerWidget {
  const DownloadsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appStateProvider);
    final downloads = state.continueWatching.map((c) => c.toMovie()).toList();

    return Scaffold(
      backgroundColor: AppColors.streamflixBlack,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 4),
              child: Row(
                children: [
                  Icon(Icons.download_outlined, color: Color(0xFFF5F5F1), size: 26),
                  SizedBox(width: 10),
                  Text('Downloads', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Color(0xFFF5F5F1))),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(52, 0, 16, 16),
              child: Text(
                'Download shows so you never be without something to watch.',
                style: TextStyle(fontSize: 12, color: Color(0xFF999999)),
              ),
            ),
            Expanded(
              child: downloads.isEmpty
                  ? _buildEmptyState()
                  : _buildDownloadList(context, downloads),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.download_done, size: 80, color: Color(0xFF808080)),
          SizedBox(height: 16),
          Text('Never be without StreamFlix', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xFFF5F5F1))),
          SizedBox(height: 8),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 48),
            child: Text(
              'Download shows and movies so you\'ll never be without something to watch — even when you\'re offline.',
              style: TextStyle(fontSize: 12, color: Color(0xFF999999)),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDownloadList(BuildContext context, List<Movie> downloads) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: downloads.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final movie = downloads[index];
        return GestureDetector(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => MovieDetailScreen(movie: movie)),
            );
          },
          child: Container(
            height: 100,
            decoration: BoxDecoration(
              color: AppColors.streamflixDarkGrey,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(4),
                    bottomLeft: Radius.circular(4),
                  ),
                  child: Image.network(
                    movie.backdropUrl,
                    width: 140,
                    height: 100,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      width: 140,
                      height: 100,
                      color: AppColors.streamflixMediumGrey,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          movie.displayTitle,
                          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFFF5F5F1)),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          movie.isTvShow ? 'S1:E1' : movie.year,
                          style: const TextStyle(fontSize: 11, color: Color(0xFF999999)),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white, width: 2),
                              ),
                              child: const Icon(Icons.play_arrow, color: Colors.white, size: 18),
                            ),
                            const SizedBox(width: 12),
                            const Icon(Icons.info_outline, color: Color(0xFF999999), size: 24),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(right: 12),
                  child: Icon(Icons.delete_outline, color: Color(0xFF999999), size: 24),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
