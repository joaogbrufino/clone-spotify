import 'package:flutter/material.dart';
import '../../core/constants/mock_data.dart';
import '../../models/library_item.dart';
import '../playlist/liked_songs_screen.dart';
import 'widgets/library_filter_chips.dart';
import 'widgets/library_header.dart';
import 'widgets/library_item_tile.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  String? _filter;

  @override
  Widget build(BuildContext context) {
    final all = MockData.libraryItems;
    final items = _filter == null
        ? all
        : all.where((i) => i.type.name == _filter).toList();

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const LibraryHeader(),
          LibraryFilterChips(
            selected: _filter,
            onChanged: (f) => setState(() => _filter = f),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Row(
              children: [
                const Icon(Icons.swap_vert, color: Colors.white, size: 18),
                const SizedBox(width: 4),
                const Text(
                  'Recentes',
                  style: TextStyle(color: Colors.white, fontSize: 13),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(
                    Icons.grid_view,
                    color: Colors.white,
                    size: 20,
                  ),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (_, i) => LibraryItemTile(
                item: items[i],
                onTap: () => _openItem(items[i]),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openItem(LibraryItem item) {
    if (item.title == 'Músicas Curtidas') {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const LikedSongsScreen()),
      );
    }
  }
}
