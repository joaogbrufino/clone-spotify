import 'song.dart';

class Album {
  final String title;
  final String artist;
  final String coverUrl;
  final String type;
  final List<Song> songs;

  Album({
    required this.title,
    required this.artist,
    required this.coverUrl,
    this.type = 'Álbum',
    this.songs = const [],
  });
}
