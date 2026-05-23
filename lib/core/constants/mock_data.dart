import 'package:flutter/material.dart';
import '../../models/playlist.dart';
import '../../models/album.dart';

class MockData {
  static final List<Playlist> quickAccess = [
    Playlist(
      title: 'Músicas Curtidas',
      coverUrl: '',
      accentColor: const Color(0xFF7B4FCC),
    ),
    Playlist(title: 'new era 2026', coverUrl: ''),
    Playlist(title: 'MONTAGEM SANTA FE 2', coverUrl: ''),
    Playlist(title: 'Spellbound', coverUrl: ''),
    Playlist(title: 'oskar med k', coverUrl: ''),
    Playlist(title: 'LOUCURA LETAL', coverUrl: ''),
    Playlist(title: 'TRUE CHAD', coverUrl: ''),
    Playlist(title: 'Músicas para relaxar', coverUrl: ''),
  ];

  static final List<Album> upcomingReleases = [
    Album(
      title: 'FOI NO BAILE DE FAVELA',
      artist: 'Mc Delux, Dj Tchouzen,...',
      coverUrl: '',
    ),
    Album(
      title: 'I Wonder If You Know',
      artist: 'Alok, SOMETHING ELSE',
      coverUrl: '',
    ),
    Album(
      title: 'MONTAGEM SINO ES...',
      artist: 'heappen',
      coverUrl: '',
    ),
  ];

  static final List<Album> missingYou = [
    Album(title: 'Álbum 1', artist: 'Artista 1', coverUrl: ''),
    Album(title: 'Álbum 2', artist: 'Artista 2', coverUrl: ''),
    Album(title: 'Álbum 3', artist: 'Artista 3', coverUrl: ''),
  ];
}
