import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../models/library_item.dart';

class LibraryItemTile extends StatelessWidget {
  final LibraryItem item;
  final VoidCallback? onTap;

  const LibraryItemTile({
    super.key,
    required this.item,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isArtist = item.type == LibraryItemType.artista;
    return ListTile(
      leading: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: item.color ?? AppColors.card,
          shape: isArtist ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: isArtist ? null : BorderRadius.circular(4),
        ),
        child: Icon(
          item.icon ?? _defaultIcon(item.type),
          color: Colors.white,
        ),
      ),
      title: Text(
        item.title,
        style: const TextStyle(color: Colors.white),
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        item.subtitle,
        style: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 12,
        ),
      ),
      onTap: onTap,
    );
  }

  IconData _defaultIcon(LibraryItemType type) {
    switch (type) {
      case LibraryItemType.artista:
        return Icons.person;
      case LibraryItemType.album:
        return Icons.album;
      case LibraryItemType.podcast:
        return Icons.podcasts;
      case LibraryItemType.playlist:
        return Icons.queue_music;
    }
  }
}
