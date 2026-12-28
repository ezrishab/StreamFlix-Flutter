import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player/video_player.dart';
import '../../constants/app_colors.dart';
import '../../models/content_item.dart';
import '../../models/episode.dart';

class EnhancedPlayerScreen extends ConsumerStatefulWidget {
  final ContentItem content;
  final List<Episode>? episodes;
  final int? currentEpisodeIndex;

  const EnhancedPlayerScreen({
    super.key,
    required this.content,
    this.episodes,
    this.currentEpisodeIndex,
  });

  @override
  ConsumerState<EnhancedPlayerScreen> createState() => _EnhancedPlayerScreenState();
}

class _EnhancedPlayerScreenState extends ConsumerState<EnhancedPlayerScreen> {
  VideoPlayerController? _controller;
  bool _showControls = true;
  bool _isPlaying = false;
  final bool _isBuffering = false;
  Timer? _hideControlsTimer;
  Timer? _progressTimer;

  Duration _currentPosition = Duration.zero;
  Duration _totalDuration = const Duration(minutes: 45, seconds: 30);
  double _progress = 0.0;
  bool _isMuted = false;
  bool _isLocked = false;
  bool _showSettingsPanel = false;
  String _settingsTab = 'quality';

  PlaybackSpeed _playbackSpeed = PlaybackSpeed.normal;
  VideoQualitySetting _videoQuality = VideoQualitySetting.auto;
  SubtitleLanguage _subtitleLanguage = SubtitleLanguage.off;
  AudioLanguage _audioLanguage = AudioLanguage.english;
  bool _showSkipIntro = true;
  bool _showNextEpisode = false;
  Timer? _sleepTimer;
  int? _sleepTimerMinutes;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    _startProgressSimulation();
    _startAutoHide();
  }

  @override
  void dispose() {
    _controller?.dispose();
    _hideControlsTimer?.cancel();
    _progressTimer?.cancel();
    _sleepTimer?.cancel();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    super.dispose();
  }

  void _startProgressSimulation() {
    _progressTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_isPlaying && !_isLocked) {
        setState(() {
          _currentPosition += const Duration(seconds: 1);
          _progress = (_currentPosition.inMilliseconds / _totalDuration.inMilliseconds).clamp(0.0, 1.0);

          if (_progress >= 0.95 && widget.episodes != null && widget.currentEpisodeIndex != null) {
            _showNextEpisode = true;
          }
          if (_currentPosition.inSeconds == 60) {
            _showSkipIntro = false;
          }
        });
      }
    });
  }

  void _startAutoHide() {
    _hideControlsTimer?.cancel();
    _hideControlsTimer = Timer(const Duration(seconds: 5), () {
      if (mounted && _isPlaying) {
        setState(() => _showControls = false);
      }
    });
  }

  void _toggleControls() {
    setState(() => _showControls = !_showControls);
    if (_showControls) _startAutoHide();
  }

  void _togglePlay() {
    setState(() => _isPlaying = !_isPlaying);
    if (_isPlaying) _startAutoHide();
  }

  void _seek(Duration position) {
    setState(() {
      _currentPosition = position;
      _progress = (position.inMilliseconds / _totalDuration.inMilliseconds).clamp(0.0, 1.0);
    });
  }

  void _skipForward() {
    final newPos = _currentPosition + const Duration(seconds: 10);
    _seek(newPos > _totalDuration ? _totalDuration : newPos);
  }

  void _skipBackward() {
    final newPos = _currentPosition - const Duration(seconds: 10);
    _seek(newPos < Duration.zero ? Duration.zero : newPos);
  }

  String _formatDuration(Duration d) {
    final hours = d.inHours;
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return hours > 0 ? '$hours:$minutes:$seconds' : '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: _isLocked ? null : _toggleControls,
        onDoubleTapDown: _isLocked ? null : (details) {
          final w = MediaQuery.of(context).size.width;
          if (details.globalPosition.dx < w / 3) {
            _skipBackward();
          } else if (details.globalPosition.dx > w * 2 / 3) {
            _skipForward();
          }
        },
        child: Stack(
          fit: StackFit.expand,
          children: [
            _buildVideoArea(),
            if (_showControls && !_isLocked) ...[
              _buildGradientOverlay(),
              _buildTopBar(),
              _buildCenterControls(),
              _buildBottomBar(),
              if (_showSkipIntro) _buildSkipIntroButton(),
              if (_showNextEpisode) _buildNextEpisodeOverlay(),
            ],
            if (_isLocked) _buildLockOverlay(),
            if (_showSettingsPanel) _buildSettingsPanel(),
            if (_showControls && !_isLocked) _buildLockButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoArea() {
    return Container(
      color: Colors.black,
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (_isBuffering)
              const CircularProgressIndicator(color: AppColors.streamflixRed, strokeWidth: 2),
            if (!_isPlaying && !_isBuffering)
              Icon(
                Icons.play_circle_outline,
                color: Colors.white.withValues(alpha: 0.3),
                size: 80,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildGradientOverlay() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black.withValues(alpha: 0.7),
            Colors.transparent,
            Colors.transparent,
            Colors.black.withValues(alpha: 0.8),
          ],
          stops: const [0.0, 0.2, 0.7, 1.0],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.content.displayTitle,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (widget.episodes != null && widget.currentEpisodeIndex != null)
                      Text(
                        'S${widget.episodes![widget.currentEpisodeIndex!].seasonNumber} E${widget.episodes![widget.currentEpisodeIndex!].episodeNumber} - ${widget.episodes![widget.currentEpisodeIndex!].title}',
                        style: TextStyle(fontSize: 12, color: Colors.white.withValues(alpha: 0.7)),
                      ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => _showSettings(),
                child: const Icon(Icons.settings, color: Colors.white, size: 24),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCenterControls() {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: _skipBackward,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.replay_10, color: Colors.white, size: 36),
                const SizedBox(height: 4),
                Text('10s', style: TextStyle(fontSize: 10, color: Colors.white.withValues(alpha: 0.7))),
              ],
            ),
          ),
          const SizedBox(width: 48),
          GestureDetector(
            onTap: _togglePlay,
            child: Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                color: Colors.white,
                size: 52,
              ),
            ),
          ),
          const SizedBox(width: 48),
          GestureDetector(
            onTap: _skipForward,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.forward_10, color: Colors.white, size: 36),
                const SizedBox(height: 4),
                Text('10s', style: TextStyle(fontSize: 10, color: Colors.white.withValues(alpha: 0.7))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            children: [
              _buildProgressBar(),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      _buildBottomIcon(Icons.volume_up, onTap: () {
                        setState(() => _isMuted = !_isMuted);
                      }),
                      const SizedBox(width: 16),
                      _buildBottomIcon(Icons.closed_caption, onTap: () {
                        _showSubtitlesSheet();
                      }),
                      const SizedBox(width: 16),
                      if (widget.episodes != null)
                        _buildBottomIcon(Icons.skip_next, onTap: _playNextEpisode),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        _playbackSpeed.label,
                        style: const TextStyle(fontSize: 12, color: Colors.white),
                      ),
                      const SizedBox(width: 16),
                      _buildBottomIcon(Icons.speed, onTap: () {
                        _showSpeedSheet();
                      }),
                      const SizedBox(width: 16),
                      _buildBottomIcon(Icons.fullscreen, onTap: () {}),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressBar() {
    return Column(
      children: [
        SliderTheme(
          data: SliderThemeData(
            thumbColor: AppColors.streamflixRed,
            activeTrackColor: AppColors.streamflixRed,
            inactiveTrackColor: Colors.white.withValues(alpha: 0.2),
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
            trackHeight: 3,
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
          ),
          child: Slider(
            value: _progress,
            onChanged: (v) => _seek(Duration(
              milliseconds: (v * _totalDuration.inMilliseconds).toInt(),
            )),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(_formatDuration(_currentPosition),
                  style: TextStyle(fontSize: 11, color: Colors.white.withValues(alpha: 0.8))),
              Text(_formatDuration(_totalDuration),
                  style: TextStyle(fontSize: 11, color: Colors.white.withValues(alpha: 0.8))),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBottomIcon(IconData icon, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Icon(icon, color: Colors.white, size: 24),
    );
  }

  Widget _buildSkipIntroButton() {
    return Positioned(
      bottom: 120,
      right: 24,
      child: GestureDetector(
        onTap: () => setState(() => _showSkipIntro = false),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(4),
          ),
          child: const Text(
            'Skip Intro',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black),
          ),
        ),
      ),
    );
  }

  Widget _buildNextEpisodeOverlay() {
    return Positioned(
      bottom: 120,
      right: 24,
      child: GestureDetector(
        onTap: _playNextEpisode,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.skip_next, color: Colors.black, size: 20),
              const SizedBox(width: 8),
              const Text(
                'Next Episode',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLockOverlay() {
    return Center(
      child: GestureDetector(
        onTap: () => setState(() => _isLocked = false),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.lock, color: Colors.white.withValues(alpha: 0.5), size: 48),
            const SizedBox(height: 8),
            Text(
              'Tap to unlock',
              style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLockButton() {
    return Positioned(
      top: 60,
      right: 16,
      child: GestureDetector(
        onTap: () => setState(() => _isLocked = true),
        child: Icon(
          _isLocked ? Icons.lock_open : Icons.lock,
          color: Colors.white.withValues(alpha: 0.7),
          size: 22,
        ),
      ),
    );
  }

  Widget _buildSettingsPanel() {
    return GestureDetector(
      onTap: () => setState(() => _showSettingsPanel = false),
      child: Container(
        color: Colors.black.withValues(alpha: 0.7),
        child: Align(
          alignment: Alignment.bottomCenter,
          child: GestureDetector(
            onTap: () {},
            child: Container(
              height: MediaQuery.of(context).size.height * 0.5,
              decoration: const BoxDecoration(
                color: Color(0xFF1F1F1F),
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 8),
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Settings', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white)),
                        GestureDetector(
                          onTap: () => setState(() => _showSettingsPanel = false),
                          child: const Icon(Icons.close, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  _buildSettingsTabBar(),
                  Expanded(child: _buildSettingsContent()),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsTabBar() {
    final tabs = ['quality', 'subtitles', 'audio', 'speed', 'timer'];
    final labels = ['Quality', 'Subtitles', 'Audio', 'Speed', 'Sleep'];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(tabs.length, (i) {
          final isActive = _settingsTab == tabs[i];
          return GestureDetector(
            onTap: () => setState(() => _settingsTab = tabs[i]),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              child: Column(
                children: [
                  Text(
                    labels[i],
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
                      color: isActive ? AppColors.streamflixRed : Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  if (isActive)
                    Container(width: 20, height: 2, color: AppColors.streamflixRed),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildSettingsContent() {
    switch (_settingsTab) {
      case 'quality':
        return _buildQualityOptions();
      case 'subtitles':
        return _buildSubtitleOptions();
      case 'audio':
        return _buildAudioOptions();
      case 'speed':
        return _buildSpeedOptions();
      case 'timer':
        return _buildTimerOptions();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildQualityOptions() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: VideoQualitySetting.values.map((q) {
        final isActive = _videoQuality == q;
        return ListTile(
          title: Text(q.label, style: TextStyle(color: isActive ? AppColors.streamflixRed : Colors.white)),
          trailing: isActive ? const Icon(Icons.check, color: AppColors.streamflixRed) : null,
          onTap: () => setState(() {
            _videoQuality = q;
            _showSettingsPanel = false;
          }),
        );
      }).toList(),
    );
  }

  Widget _buildSubtitleOptions() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: SubtitleLanguage.values.map((s) {
        final isActive = _subtitleLanguage == s;
        return ListTile(
          title: Text(s.label, style: TextStyle(color: isActive ? AppColors.streamflixRed : Colors.white)),
          trailing: isActive ? const Icon(Icons.check, color: AppColors.streamflixRed) : null,
          onTap: () => setState(() {
            _subtitleLanguage = s;
            _showSettingsPanel = false;
          }),
        );
      }).toList(),
    );
  }

  Widget _buildAudioOptions() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: AudioLanguage.values.map((a) {
        final isActive = _audioLanguage == a;
        return ListTile(
          title: Text(a.label, style: TextStyle(color: isActive ? AppColors.streamflixRed : Colors.white)),
          trailing: isActive ? const Icon(Icons.check, color: AppColors.streamflixRed) : null,
          onTap: () => setState(() {
            _audioLanguage = a;
            _showSettingsPanel = false;
          }),
        );
      }).toList(),
    );
  }

  Widget _buildSpeedOptions() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: PlaybackSpeed.values.map((s) {
        final isActive = _playbackSpeed == s;
        return ListTile(
          title: Text(s.label, style: TextStyle(color: isActive ? AppColors.streamflixRed : Colors.white)),
          trailing: isActive ? const Icon(Icons.check, color: AppColors.streamflixRed) : null,
          onTap: () => setState(() {
            _playbackSpeed = s;
            _showSettingsPanel = false;
          }),
        );
      }).toList(),
    );
  }

  Widget _buildTimerOptions() {
    final options = [null, 15, 30, 45, 60, 90];
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: options.map((m) {
        final isActive = _sleepTimerMinutes == m;
        return ListTile(
          title: Text(
            m == null ? 'Off' : '$m minutes',
            style: TextStyle(color: isActive ? AppColors.streamflixRed : Colors.white),
          ),
          trailing: isActive ? const Icon(Icons.check, color: AppColors.streamflixRed) : null,
          onTap: () {
            setState(() {
              _sleepTimerMinutes = m;
              _sleepTimer?.cancel();
              if (m != null) {
                _sleepTimer = Timer(Duration(minutes: m), () {
                  setState(() => _isPlaying = false);
                });
              }
              _showSettingsPanel = false;
            });
          },
        );
      }).toList(),
    );
  }

  void _showSettings() {
    setState(() {
      _showSettingsPanel = true;
      _settingsTab = 'quality';
    });
  }

  void _showSubtitlesSheet() {
    setState(() {
      _showSettingsPanel = true;
      _settingsTab = 'subtitles';
    });
  }

  void _showSpeedSheet() {
    setState(() {
      _showSettingsPanel = true;
      _settingsTab = 'speed';
    });
  }

  void _playNextEpisode() {
    if (widget.episodes != null && widget.currentEpisodeIndex != null) {
      final nextIndex = widget.currentEpisodeIndex! + 1;
      if (nextIndex < widget.episodes!.length) {
        setState(() {
          _currentPosition = Duration.zero;
          _progress = 0;
          _showNextEpisode = false;
          _showSkipIntro = true;
          _totalDuration = Duration(minutes: 40 + (nextIndex % 10) * 3);
        });
      }
    }
  }
}
