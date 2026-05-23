import 'package:flutter/material.dart';
import '../../../models/playlist.dart';
import 'quick_access_tile.dart';

class QuickAccessGrid extends StatelessWidget {
  final List<Playlist> items;
  const QuickAccessGrid({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisExtent: 56,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemBuilder: (_, i) => QuickAccessTile(playlist: items[i]),
      ),
    );
  }
}
