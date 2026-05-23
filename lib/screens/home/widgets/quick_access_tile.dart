import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../models/playlist.dart';

class QuickAccessTile extends StatelessWidget {
  final Playlist playlist;
  final VoidCallback? onTap;

  const QuickAccessTile({
    super.key,
    required this.playlist,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasCover = playlist.coverUrl.isNotEmpty;

    return Material(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(6),
                bottomLeft: Radius.circular(6),
              ),
              child: SizedBox(
                width: 56,
                height: 56,
                child: hasCover
                    ? Image.network(
                        playlist.coverUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _fallback(),
                      )
                    : _fallback(),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                playlist.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
            const SizedBox(width: 4),
          ],
        ),
      ),
    );
  }

  Widget _fallback() {
    return Container(
      color: playlist.accentColor ?? AppColors.surface,
      child: playlist.accentColor != null
          ? const Icon(Icons.favorite, color: Colors.white)
          : const Icon(Icons.music_note, color: Colors.white54),
    );
  }
}
