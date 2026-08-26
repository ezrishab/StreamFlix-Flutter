import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart' as yti;

Widget buildNativeTrailerPlayer({
  required BuildContext context,
  required String videoId,
  required String title,
  required VoidCallback onBack,
  required Future<void> Function() openInYouTube,
}) {
  return _WebTrailerPlayer(
    videoId: videoId,
    title: title,
    onBack: onBack,
  );
}

class _WebTrailerPlayer extends StatefulWidget {
  final String videoId;
  final String title;
  final VoidCallback onBack;

  const _WebTrailerPlayer({
    required this.videoId,
    required this.title,
    required this.onBack,
  });

  @override
  State<_WebTrailerPlayer> createState() => _WebTrailerPlayerState();
}

class _WebTrailerPlayerState extends State<_WebTrailerPlayer> {
  late final yti.YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = yti.YoutubePlayerController(
      params: const yti.YoutubePlayerParams(
        showControls: true,
        showFullscreenButton: true,
        playsInline: true,
      ),
    );
    _controller.loadVideoById(videoId: widget.videoId);
  }

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: widget.onBack,
                    child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Trailer - ${widget.title}',
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: yti.YoutubePlayer(
                controller: _controller,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
