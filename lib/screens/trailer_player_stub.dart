import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart' as yt;
import '../constants/app_colors.dart';

Widget buildNativeTrailerPlayer({
  required BuildContext context,
  required String videoId,
  required String title,
  required VoidCallback onBack,
  required Future<void> Function() openInYouTube,
}) {
  return _NativeTrailerPlayer(
    videoId: videoId,
    title: title,
    onBack: onBack,
    openInYouTube: openInYouTube,
  );
}

class _NativeTrailerPlayer extends StatefulWidget {
  final String videoId;
  final String title;
  final VoidCallback onBack;
  final Future<void> Function() openInYouTube;

  const _NativeTrailerPlayer({
    required this.videoId,
    required this.title,
    required this.onBack,
    required this.openInYouTube,
  });

  @override
  State<_NativeTrailerPlayer> createState() => _NativeTrailerPlayerState();
}

class _NativeTrailerPlayerState extends State<_NativeTrailerPlayer> {
  yt.YoutubePlayerController? _controller;
  bool _embedError = false;

  @override
  void initState() {
    super.initState();
    _controller = yt.YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const yt.YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        showLiveFullscreenButton: true,
      ),
    );
    _controller!.addListener(_onPlayerError);
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _onPlayerError() {
    if (_controller == null) return;
    final error = _controller!.value.errorCode;
    if (error != 0 && !_embedError) {
      setState(() => _embedError = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_embedError) {
      return _buildEmbedError();
    }

    if (_controller == null) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.streamflixRed),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: yt.YoutubePlayerBuilder(
        player: yt.YoutubePlayer(
          controller: _controller!,
          showVideoProgressIndicator: true,
          progressIndicatorColor: AppColors.streamflixRed,
        ),
        builder: (context, player) {
          return Column(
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
                child: Center(child: player),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildEmbedError() {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.play_circle_outline, color: AppColors.streamflixRed, size: 72),
              const SizedBox(height: 20),
              Text(
                widget.title,
                style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              const Text(
                'This trailer cannot be played here.\nOpen it in YouTube?',
                style: TextStyle(color: Color(0xFF999999), fontSize: 14),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 28),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: widget.onBack,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF333333),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text('Go Back', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: () => widget.openInYouTube(),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColors.streamflixRed,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.open_in_new, color: Colors.white, size: 16),
                          SizedBox(width: 6),
                          Text('Open in YouTube', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
