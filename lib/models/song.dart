class Song {
  final String title;
  final String artist;
  final String? coverUrl;
  final Duration duration;

  Song({
    required this.title,
    required this.artist,
    this.coverUrl,
    this.duration = const Duration(minutes: 3, seconds: 24),
  });
}
