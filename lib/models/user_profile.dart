class UserProfile {
  final String id;
  final String name;
  final String avatarColor;
  final String initials;
  final bool isKids;
  final String? pin;
  final List<String> avatarUrl;
  final String maturityRating;
  final List<String> myListItemIds;
  final Map<String, WatchProgress> watchHistory;

  const UserProfile({
    required this.id,
    required this.name,
    required this.avatarColor,
    required this.initials,
    this.isKids = false,
    this.pin,
    this.avatarUrl = const [],
    this.maturityRating = 'R',
    this.myListItemIds = const [],
    this.watchHistory = const {},
  });

  UserProfile copyWith({
    String? name,
    String? avatarColor,
    String? initials,
    bool? isKids,
    String? pin,
    String? maturityRating,
    List<String>? myListItemIds,
    Map<String, WatchProgress>? watchHistory,
  }) {
    return UserProfile(
      id: id,
      name: name ?? this.name,
      avatarColor: avatarColor ?? this.avatarColor,
      initials: initials ?? this.initials,
      isKids: isKids ?? this.isKids,
      pin: pin ?? this.pin,
      avatarUrl: avatarUrl,
      maturityRating: maturityRating ?? this.maturityRating,
      myListItemIds: myListItemIds ?? this.myListItemIds,
      watchHistory: watchHistory ?? this.watchHistory,
    );
  }
}

class WatchProgress {
  final int contentId;
  final String title;
  final String posterPath;
  final String backdropPath;
  final bool isTvShow;
  final double progress;
  final Duration position;
  final Duration duration;
  final int? seasonNumber;
  final int? episodeNumber;
  final DateTime lastWatched;

  const WatchProgress({
    required this.contentId,
    required this.title,
    required this.posterPath,
    required this.backdropPath,
    required this.isTvShow,
    required this.progress,
    required this.position,
    required this.duration,
    this.seasonNumber,
    this.episodeNumber,
    required this.lastWatched,
  });

  double get progressPercent =>
      duration.inMilliseconds > 0
          ? (position.inMilliseconds / duration.inMilliseconds).clamp(0.0, 1.0)
          : 0.0;

  String get displayText {
    if (isTvShow && seasonNumber != null && episodeNumber != null) {
      return 'S${seasonNumber}E$episodeNumber';
    }
    return '';
  }

  WatchProgress copyWith({
    double? progress,
    Duration? position,
    Duration? duration,
    DateTime? lastWatched,
  }) {
    return WatchProgress(
      contentId: contentId,
      title: title,
      posterPath: posterPath,
      backdropPath: backdropPath,
      isTvShow: isTvShow,
      progress: progress ?? this.progress,
      position: position ?? this.position,
      duration: duration ?? this.duration,
      seasonNumber: seasonNumber,
      episodeNumber: episodeNumber,
      lastWatched: lastWatched ?? this.lastWatched,
    );
  }
}
