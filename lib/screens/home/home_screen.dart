import 'package:flutter/material.dart';
import '../../core/constants/mock_data.dart';
import '../../models/album.dart';
import '../../services/player_service.dart';
import '../../widgets/promo_banner.dart';
import '../album/album_screen.dart';
import '../playlist/liked_songs_screen.dart';
import 'widgets/home_header.dart';
import 'widgets/horizontal_section.dart';
import 'widgets/quick_access_grid.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openLikedSongs(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const LikedSongsScreen()),
    );
  }

  void _openAlbum(BuildContext context, Album album) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => AlbumScreen(album: album)),
    );
  }

  Album? _findAlbumByTitle(String title) {
    for (final a in MockData.albums) {
      if (a.title == title) return a;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HomeHeader(),
            const SizedBox(height: 16),
            QuickAccessGrid(
              items: MockData.quickAccess,
              onItemTap: (playlist) {
                if (playlist.title == 'Músicas Curtidas') {
                  _openLikedSongs(context);
                  return;
                }
                final album = _findAlbumByTitle(playlist.title);
                if (album != null) {
                  _openAlbum(context, album);
                }
              },
            ),
            const SizedBox(height: 24),
            const PromoBanner(
              imageAsset: 'assets/images/banner.webp',
            ),
            const SizedBox(height: 24),
            HorizontalSection(
              title: 'Pré-salve os próximos lançamentos',
              albums: MockData.upcomingReleases,
              onAlbumTap: (album) => _openAlbum(context, album),
            ),
            const SizedBox(height: 24),
            HorizontalSection(
              title: 'Suas músicas com saudade',
              albums: MockData.missingYou,
              onAlbumTap: (album) {
                if (album.songs.length == 1) {
                  PlayerService.instance.play(
                    album.songs.first,
                    queue: album.songs,
                    contextName: album.title,
                  );
                } else {
                  _openAlbum(context, album);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
