class Album {
  final String title;
  final String artist;
  final String coverUrl;
  final String type;

  Album({
    required this.title,
    required this.artist,
    required this.coverUrl,
    this.type = 'EP',
  });
}
