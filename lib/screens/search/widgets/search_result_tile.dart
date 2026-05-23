import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../models/search_result.dart';

class SearchResultTile extends StatelessWidget {
  final SearchResult result;
  final VoidCallback? onTap;

  const SearchResultTile({super.key, required this.result, this.onTap});

  @override
  Widget build(BuildContext context) {
    final isArtist = result.type == SearchResultType.artist;
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: result.color,
          shape: isArtist ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: isArtist ? null : BorderRadius.circular(4),
        ),
        child: Icon(result.icon, color: Colors.white),
      ),
      title: Text(
        result.title,
        style: const TextStyle(color: Colors.white),
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        result.subtitle,
        style: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 12,
        ),
      ),
    );
  }
}
