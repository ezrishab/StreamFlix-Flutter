import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants/app_colors.dart';
import '../models/movie.dart';
import 'trailer_player_stub.dart'
    if (dart.library.js_interop) 'trailer_player_web.dart';

class TrailerPlayerScreen extends StatelessWidget {
  final int movieId;
  final String title;
  final bool isTv;
  final String? trailerId;
  final Movie? movie;

  const TrailerPlayerScreen({
    super.key,
    required this.movieId,
    required this.title,
    this.isTv = false,
    this.trailerId,
    this.movie,
  });

  String? get _videoId => trailerId ?? movie?.trailerId;

  Future<void> _openInYouTube() async {
    final ytId = _videoId;
    if (ytId == null) return;

    final youtubeUrl = Uri.parse('https://www.youtube.com/watch?v=$ytId');
    final appUrl = Uri.parse('youtube://watch?v=$ytId');

    if (await canLaunchUrl(appUrl)) {
      await launchUrl(appUrl);
    } else if (await canLaunchUrl(youtubeUrl)) {
      await launchUrl(youtubeUrl, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ytId = _videoId;

    if (ytId == null || ytId.isEmpty) {
      return _buildNoTrailer();
    }

    return buildNativeTrailerPlayer(
      context: context,
      videoId: ytId,
      title: title,
      onBack: () => Navigator.of(context).pop(),
      openInYouTube: _openInYouTube,
    );
  }

  Widget _buildNoTrailer() {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.videocam_off, color: Color(0xFF808080), size: 64),
            const SizedBox(height: 16),
            Text(
              'No trailer available for $title',
              style: const TextStyle(color: Color(0xFF999999), fontSize: 14),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.streamflixRed,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text('Go Back', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
