class Episode {
  final int id;
  final int seasonNumber;
  final int episodeNumber;
  final String title;
  final String overview;
  final String? stillPath;
  final double voteAverage;
  final int runtime;
  final String? airDate;
  final String? director;
  final String? writer;
  final List<VideoQuality> qualities;
  final bool isPlayed;
  final double progress;

  const Episode({
    required this.id,
    required this.seasonNumber,
    required this.episodeNumber,
    required this.title,
    this.overview = '',
    this.stillPath,
    this.voteAverage = 0.0,
    this.runtime = 0,
    this.airDate,
    this.director,
    this.writer,
    this.qualities = const [],
    this.isPlayed = false,
    this.progress = 0.0,
  });

  String get displayTitle => 'E$episodeNumber $title';
  String get runtimeText => runtime > 0 ? '${runtime}m' : '';

  Episode copyWith({
    bool? isPlayed,
    double? progress,
  }) {
    return Episode(
      id: id,
      seasonNumber: seasonNumber,
      episodeNumber: episodeNumber,
      title: title,
      overview: overview,
      stillPath: stillPath,
      voteAverage: voteAverage,
      runtime: runtime,
      airDate: airDate,
      director: director,
      writer: writer,
      qualities: qualities,
      isPlayed: isPlayed ?? this.isPlayed,
      progress: progress ?? this.progress,
    );
  }
}

class SeasonDetail {
  final int id;
  final int seasonNumber;
  final String name;
  final String overview;
  final String? posterPath;
  final String? airDate;
  final int episodeCount;
  final List<Episode> episodes;

  const SeasonDetail({
    required this.id,
    required this.seasonNumber,
    required this.name,
    this.overview = '',
    this.posterPath,
    this.airDate,
    this.episodeCount = 0,
    this.episodes = const [],
  });
}

class VideoQuality {
  final String label;
  final String url;
  final int bitrate;

  const VideoQuality({
    required this.label,
    required this.url,
    this.bitrate = 0,
  });
}

enum PlaybackSpeed {
  half('0.5x', 0.5),
  normal('1x', 1.0),
  onePointTwoFive('1.25x', 1.25),
  onePointFive('1.5x', 1.5),
  doubleSpeed('2x', 2.0);

  final String label;
  final double value;
  const PlaybackSpeed(this.label, this.value);
}

enum VideoQualitySetting {
  auto('Auto'),
  hd1080('1080p'),
  hd720('720p'),
  sd480('480p'),
  sd360('360p');

  final String label;
  const VideoQualitySetting(this.label);
}

enum SubtitleLanguage {
  off('Off'),
  english('English'),
  hindi('Hindi'),
  spanish('Spanish'),
  french('French'),
  japanese('Japanese'),
  korean('Korean');

  final String label;
  const SubtitleLanguage(this.label);
}

enum AudioLanguage {
  english('English'),
  hindi('Hindi'),
  spanish('Spanish'),
  french('French'),
  japanese('Japanese'),
  korean('Korean');

  final String label;
  const AudioLanguage(this.label);
}
