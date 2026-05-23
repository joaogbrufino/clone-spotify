import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../models/song.dart';

class SongTile extends StatelessWidget {
  final Song song;
  final VoidCallback? onTap;

  const SongTile({super.key, required this.song, this.onTap});

  @override
  Widget build(BuildContext context) {
    final hasCover = song.coverUrl != null && song.coverUrl!.isNotEmpty;

    return ListTile(
      onTap: onTap,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: SizedBox(
          width: 48,
          height: 48,
          child: hasCover
              ? Image.network(
                  song.coverUrl!,
                  fit: BoxFit.cover,
                  loadingBuilder: (_, child, progress) {
                    if (progress == null) return child;
                    return Container(
                      color: AppColors.card,
                      child: const Center(
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    );
                  },
                  errorBuilder: (_, __, ___) => Container(
                    color: AppColors.card,
                    child: const Icon(
                      Icons.music_note,
                      color: Colors.white54,
                    ),
                  ),
                )
              : Container(
                  color: AppColors.card,
                  child: const Icon(
                    Icons.music_note,
                    color: Colors.white54,
                  ),
                ),
        ),
      ),
      title: Text(
        song.title,
        style: const TextStyle(color: Colors.white),
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Row(
        children: [
          const Icon(
            Icons.download_done,
            color: AppColors.primary,
            size: 14,
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              song.artist,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
      trailing: IconButton(
        icon: const Icon(Icons.more_vert, color: Colors.white54),
        onPressed: () {},
      ),
    );
  }
}
