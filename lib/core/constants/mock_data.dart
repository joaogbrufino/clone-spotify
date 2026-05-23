import 'package:flutter/material.dart';
import '../../models/album.dart';
import '../../models/library_item.dart';
import '../../models/playlist.dart';
import '../../models/search_category.dart';
import '../../models/song.dart';

class MockData {
  static final List<Playlist> quickAccess = [
    Playlist(
      title: 'Músicas Curtidas',
      coverUrl: '',
      accentColor: const Color(0xFF7B4FCC),
    ),
    Playlist(title: 'Música 1', coverUrl: ''),
    Playlist(title: 'Música 2', coverUrl: ''),
    Playlist(title: 'Música 3', coverUrl: ''),
    Playlist(title: 'Música 4', coverUrl: ''),
  ];

  static final List<Album> upcomingReleases = [
    Album(title: 'Álbum 1', artist: 'Artista 1', coverUrl: ''),
    Album(title: 'Álbum 2', artist: 'Artista 2', coverUrl: ''),
    Album(title: 'Álbum 3', artist: 'Artista 3', coverUrl: ''),
  ];

  static final List<Album> missingYou = [
    Album(
      title: 'Música 1',
      artist: 'Artista 1',
      coverUrl: '',
      type: 'Single',
    ),
    Album(
      title: 'Música 2',
      artist: 'Artista 2',
      coverUrl: '',
      type: 'Single',
    ),
    Album(
      title: 'Música 3',
      artist: 'Artista 3',
      coverUrl: '',
      type: 'Single',
    ),
  ];

  static final List<Song> likedSongs = [
    Song(
      title: 'Lithium',
      artist: 'Nirvana',
      coverUrl:
          'https://img2.migalhas.com.br/_MEDPROC_/https__img.migalhas.com.br__SL__gf_base__SL__empresas__SL__MIGA__SL__imagens__SL__2022__SL__01__SL__04__SL__56c5333d-e60d-41b3-a635-cbaa6bd54487.jpg._PROC_CP65.jpg',
    ),
    Song(
      title: 'Heart-Shaped Box',
      artist: 'Nirvana',
      coverUrl:
          'https://americanas.vtexassets.com/arquivos/ids/4272412-768-auto/7464572582_1_xlarge.webp?v=638751244351170000&quality=9',
    ),
    Song(
      title: 'Dark Red',
      artist: 'Steve Lacy',
      coverUrl:
          'https://cdn-images.dzcdn.net/images/cover/19e761f5efadd86098265258cb4e3615/0x1900-000000-80-0-0.jpg',
    ),
    Song(
      title: 'For The First Time',
      artist: 'Black Country, New Road',
      coverUrl:
          'https://akamai.sscdn.co/uploadfile/letras/albuns/f/2/8/b/574461492692160.jpg',
    ),
    Song(
      title: 'Smells Like Teen Spirit',
      artist: 'Nirvana',
      coverUrl:
          'https://upload.wikimedia.org/wikipedia/en/b/b7/NirvanaNevermindalbumcover.jpg',
    ),
    Song(
      title: 'Bohemian Rhapsody',
      artist: 'Queen',
      coverUrl:
          'https://upload.wikimedia.org/wikipedia/en/4/4d/Queen_A_Night_At_The_Opera.png',
    ),
    Song(
      title: 'Imagine',
      artist: 'John Lennon',
      coverUrl:
          'https://upload.wikimedia.org/wikipedia/en/6/69/JohnLennonimagine.jpg',
    ),
    Song(
      title: 'Hotel California',
      artist: 'Eagles',
      coverUrl:
          'https://upload.wikimedia.org/wikipedia/en/4/49/Hotelcalifornia.jpg',
    ),
  ];

  static const List<SearchCategory> searchCategories = [
    SearchCategory(
      title: 'Música ao vivo',
      color: Color(0xFFE91429),
      icon: Icons.mic,
    ),
    SearchCategory(
      title: 'Podcasts',
      color: Color(0xFF27856A),
      icon: Icons.podcasts,
    ),
    SearchCategory(
      title: 'Feito para você',
      color: Color(0xFF1E3264),
      icon: Icons.favorite,
    ),
    SearchCategory(
      title: 'Novos lançamentos',
      color: Color(0xFFE8115B),
      icon: Icons.new_releases,
    ),
    SearchCategory(
      title: 'Sertanejo',
      color: Color(0xFFDC148C),
      icon: Icons.music_note,
    ),
    SearchCategory(
      title: 'Funk',
      color: Color(0xFF8D67AB),
      icon: Icons.queue_music,
    ),
    SearchCategory(
      title: 'Pop',
      color: Color(0xFFE13300),
      icon: Icons.star,
    ),
    SearchCategory(
      title: 'Rock',
      color: Color(0xFF777777),
      icon: Icons.bolt,
    ),
    SearchCategory(
      title: 'Hip-Hop',
      color: Color(0xFFBC5900),
      icon: Icons.headphones,
    ),
    SearchCategory(
      title: 'Eletrônica',
      color: Color(0xFF148A08),
      icon: Icons.graphic_eq,
    ),
  ];

  static final List<LibraryItem> libraryItems = [
    LibraryItem(
      title: 'Músicas Curtidas',
      subtitle: 'Playlist · 8 músicas',
      type: LibraryItemType.playlist,
      color: const Color(0xFF7B4FCC),
      icon: Icons.favorite,
    ),
    LibraryItem(
      title: 'Música 1',
      subtitle: 'Playlist · Você',
      type: LibraryItemType.playlist,
    ),
    LibraryItem(
      title: 'Artista 1',
      subtitle: 'Artista',
      type: LibraryItemType.artista,
    ),
    LibraryItem(
      title: 'Álbum 1',
      subtitle: 'Álbum · Artista 1',
      type: LibraryItemType.album,
    ),
    LibraryItem(
      title: 'Podcast 1',
      subtitle: 'Podcast · Apresentador 1',
      type: LibraryItemType.podcast,
    ),
    LibraryItem(
      title: 'Música 2',
      subtitle: 'Playlist · Spotify',
      type: LibraryItemType.playlist,
    ),
  ];
}
