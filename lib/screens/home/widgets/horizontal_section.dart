import 'package:flutter/material.dart';
import '../../../models/album.dart';
import 'album_card.dart';

class HorizontalSection extends StatelessWidget {
  final String title;
  final List<Album> albums;
  final void Function(Album album)? onAlbumTap;

  const HorizontalSection({
    super.key,
    required this.title,
    required this.albums,
    this.onAlbumTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 220,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: albums.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, i) => AlbumCard(
              album: albums[i],
              onTap: () => onAlbumTap?.call(albums[i]),
            ),
          ),
        ),
      ],
    );
  }
}
