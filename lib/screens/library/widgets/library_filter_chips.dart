import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class LibraryFilterChips extends StatelessWidget {
  final String? selected;
  final ValueChanged<String?> onChanged;

  const LibraryFilterChips({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  static const List<Map<String, String>> _filters = [
    {'key': 'playlist', 'label': 'Playlists'},
    {'key': 'artista', 'label': 'Artistas'},
    {'key': 'album', 'label': 'Álbuns'},
    {'key': 'podcast', 'label': 'Podcasts'},
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          if (selected != null) ...[
            _Chip(
              label: '×',
              isSelected: false,
              onTap: () => onChanged(null),
            ),
            const SizedBox(width: 8),
          ],
          for (final f in _filters) ...[
            _Chip(
              label: f['label']!,
              isSelected: selected == f['key'],
              onTap: () =>
                  onChanged(selected == f['key'] ? null : f['key']),
            ),
            const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _Chip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary
              : AppColors.chipBackground,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.black : Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
