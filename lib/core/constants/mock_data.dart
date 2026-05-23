import 'package:flutter/material.dart';
import '../../models/album.dart';
import '../../models/library_item.dart';
import '../../models/playlist.dart';
import '../../models/search_category.dart';
import '../../models/song.dart';

class MockData {
  static const _nevermindCover =
      'https://upload.wikimedia.org/wikipedia/en/b/b7/NirvanaNevermindalbumcover.jpg';
  static const _operaCover =
      'https://upload.wikimedia.org/wikipedia/en/4/4d/Queen_A_Night_At_The_Opera.png';
  static const _hotelCover =
      'https://upload.wikimedia.org/wikipedia/en/4/49/Hotelcalifornia.jpg';

  static const _darkRedCover =
      'https://cdn-images.dzcdn.net/images/cover/19e761f5efadd86098265258cb4e3615/0x1900-000000-80-0-0.jpg';
  static const _forTheFirstTimeCover =
      'https://akamai.sscdn.co/uploadfile/letras/albuns/f/2/8/b/574461492692160.jpg';
  static const _heartShapedBoxCover =
      'https://americanas.vtexassets.com/arquivos/ids/4272412-768-auto/7464572582_1_xlarge.webp?v=638751244351170000&quality=9';

  static final Album nevermind = Album(
    title: 'Nevermind',
    artist: 'Nirvana',
    coverUrl: _nevermindCover,
    type: 'Álbum',
    songs: [
      Song(
        title: 'Smells Like Teen Spirit',
        artist: 'Nirvana',
        coverUrl: _nevermindCover,
      ),
      Song(
        title: 'Come As You Are',
        artist: 'Nirvana',
        coverUrl: _nevermindCover,
      ),
      Song(
        title: 'Lithium',
        artist: 'Nirvana',
        coverUrl: _nevermindCover,
      ),
    ],
  );

  static final Album aNightAtTheOpera = Album(
    title: 'A Night at the Opera',
    artist: 'Queen',
    coverUrl: _operaCover,
    type: 'Álbum',
    songs: [
      Song(
        title: 'Bohemian Rhapsody',
        artist: 'Queen',
        coverUrl: _operaCover,
      ),
      Song(
        title: "You're My Best Friend",
        artist: 'Queen',
        coverUrl: _operaCover,
      ),
      Song(
        title: 'Love of My Life',
        artist: 'Queen',
        coverUrl: _operaCover,
      ),
    ],
  );

  static final Album hotelCalifornia = Album(
    title: 'Hotel California',
    artist: 'Eagles',
    coverUrl: _hotelCover,
    type: 'Álbum',
    songs: [
      Song(
        title: 'Hotel California',
        artist: 'Eagles',
        coverUrl: _hotelCover,
      ),
      Song(
        title: 'New Kid in Town',
        artist: 'Eagles',
        coverUrl: _hotelCover,
      ),
      Song(
        title: 'Life in the Fast Lane',
        artist: 'Eagles',
        coverUrl: _hotelCover,
      ),
    ],
  );

  static final List<Album> albums = [
    nevermind,
    aNightAtTheOpera,
    hotelCalifornia,
  ];

  static final List<Playlist> quickAccess = [
    Playlist(
      title: 'Músicas Curtidas',
      coverUrl: '',
      accentColor: const Color(0xFF7B4FCC),
    ),
    Playlist(title: nevermind.title, coverUrl: _nevermindCover),
    Playlist(title: aNightAtTheOpera.title, coverUrl: _operaCover),
    Playlist(title: hotelCalifornia.title, coverUrl: _hotelCover),
  ];

  static List<Album> get upcomingReleases => albums;

  static final List<Album> missingYou = [
    Album(
      title: 'Dark Red',
      artist: 'Steve Lacy',
      coverUrl: _darkRedCover,
      type: 'Single',
      songs: [
        Song(
          title: 'Dark Red',
          artist: 'Steve Lacy',
          coverUrl: _darkRedCover,
        ),
      ],
    ),
    Album(
      title: 'For The First Time',
      artist: 'Black Country, New Road',
      coverUrl: _forTheFirstTimeCover,
      type: 'Single',
      songs: [
        Song(
          title: 'For The First Time',
          artist: 'Black Country, New Road',
          coverUrl: _forTheFirstTimeCover,
        ),
      ],
    ),
    Album(
      title: 'Heart-Shaped Box',
      artist: 'Nirvana',
      coverUrl: _heartShapedBoxCover,
      type: 'Single',
      songs: [
        Song(
          title: 'Heart-Shaped Box',
          artist: 'Nirvana',
          coverUrl: _heartShapedBoxCover,
        ),
      ],
    ),
  ];

  static final List<Song> likedSongs = [
    Song(
      title: 'Lithium',
      artist: 'Nirvana',
      coverUrl: _nevermindCover,
    ),
    Song(
      title: 'Heart-Shaped Box',
      artist: 'Nirvana',
      coverUrl: _heartShapedBoxCover,
    ),
    Song(
      title: 'Dark Red',
      artist: 'Steve Lacy',
      coverUrl: _darkRedCover,
    ),
    Song(
      title: 'For The First Time',
      artist: 'Black Country, New Road',
      coverUrl: _forTheFirstTimeCover,
    ),
    Song(
      title: 'Smells Like Teen Spirit',
      artist: 'Nirvana',
      coverUrl: _nevermindCover,
    ),
    Song(
      title: 'Bohemian Rhapsody',
      artist: 'Queen',
      coverUrl: _operaCover,
    ),
    Song(
      title: 'Hotel California',
      artist: 'Eagles',
      coverUrl: _hotelCover,
    ),
    Song(
      title: 'Come As You Are',
      artist: 'Nirvana',
      coverUrl: _nevermindCover,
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
      title: 'Nevermind',
      subtitle: 'Álbum · Nirvana',
      type: LibraryItemType.album,
    ),
    LibraryItem(
      title: 'Queen',
      subtitle: 'Artista',
      type: LibraryItemType.artista,
    ),
    LibraryItem(
      title: 'A Night at the Opera',
      subtitle: 'Álbum · Queen',
      type: LibraryItemType.album,
    ),
    LibraryItem(
      title: 'Hotel California',
      subtitle: 'Álbum · Eagles',
      type: LibraryItemType.album,
    ),
    LibraryItem(
      title: 'Flow Podcast',
      subtitle: 'Podcast · Bruno Aiub',
      type: LibraryItemType.podcast,
    ),
  ];

  static List<Song> get allSongs {
    final seen = <String>{};
    final result = <Song>[];

    void add(Song song) {
      final key = '${song.title}|${song.artist}';
      if (seen.add(key)) result.add(song);
    }

    for (final song in likedSongs) {
      add(song);
    }
    for (final album in albums) {
      for (final song in album.songs) {
        add(song);
      }
    }
    for (final album in missingYou) {
      for (final song in album.songs) {
        add(song);
      }
    }
    return result;
  }
}
