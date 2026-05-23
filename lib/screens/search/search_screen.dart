import 'package:flutter/material.dart';
import '../../core/constants/mock_data.dart';
import '../../core/theme/app_colors.dart';
import '../../models/library_item.dart';
import '../../models/search_result.dart';
import 'widgets/category_card.dart';
import 'widgets/search_field.dart';
import 'widgets/search_result_tile.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';
  late final List<SearchResult> _allItems;

  @override
  void initState() {
    super.initState();
    _allItems = _buildSearchIndex();
    _controller.addListener(() {
      setState(() => _query = _controller.text.trim().toLowerCase());
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<SearchResult> _buildSearchIndex() {
    final list = <SearchResult>[];

    for (final s in MockData.likedSongs) {
      list.add(
        SearchResult(
          title: s.title,
          subtitle: 'Música · ${s.artist}',
          type: SearchResultType.song,
          icon: Icons.music_note,
        ),
      );
    }
    for (final a in MockData.upcomingReleases) {
      list.add(
        SearchResult(
          title: a.title,
          subtitle: 'Álbum · ${a.artist}',
          type: SearchResultType.album,
          icon: Icons.album,
        ),
      );
    }
    for (final a in MockData.missingYou) {
      list.add(
        SearchResult(
          title: a.title,
          subtitle: '${a.type} · ${a.artist}',
          type: SearchResultType.song,
          icon: Icons.music_note,
        ),
      );
    }
    for (final p in MockData.quickAccess) {
      list.add(
        SearchResult(
          title: p.title,
          subtitle: 'Playlist',
          type: SearchResultType.playlist,
          icon: Icons.queue_music,
          color: p.accentColor ?? AppColors.card,
        ),
      );
    }
    for (final i in MockData.libraryItems) {
      if (i.type == LibraryItemType.artista) {
        list.add(
          SearchResult(
            title: i.title,
            subtitle: 'Artista',
            type: SearchResultType.artist,
            icon: Icons.person,
          ),
        );
      }
    }
    return list;
  }

  List<SearchResult> get _results {
    if (_query.isEmpty) return const [];
    return _allItems
        .where(
          (r) =>
              r.title.toLowerCase().contains(_query) ||
              r.subtitle.toLowerCase().contains(_query),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final showResults = _query.isNotEmpty;
    final results = _results;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'Buscar',
              style: TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SearchField(
              controller: _controller,
              onClear: () => _controller.clear(),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: showResults
                ? _buildResults(results)
                : _buildCategories(),
          ),
        ],
      ),
    );
  }

  Widget _buildResults(List<SearchResult> results) {
    if (results.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            'Nenhum resultado para "$_query"',
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.textSecondary),
          ),
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 120),
      itemCount: results.length,
      itemBuilder: (_, i) => SearchResultTile(result: results[i]),
    );
  }

  Widget _buildCategories() {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Text(
              'Navegar por todas as seções',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverGrid.builder(
            itemCount: MockData.searchCategories.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.6,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
            itemBuilder: (_, i) =>
                CategoryCard(category: MockData.searchCategories[i]),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 120)),
      ],
    );
  }
}
