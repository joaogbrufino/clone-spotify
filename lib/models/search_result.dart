import 'package:flutter/material.dart';

enum SearchResultType { song, album, playlist, artist }

class SearchResult {
  final String title;
  final String subtitle;
  final SearchResultType type;
  final IconData icon;
  final Color color;

  SearchResult({
    required this.title,
    required this.subtitle,
    required this.type,
    required this.icon,
    this.color = const Color(0xFF282828),
  });
}
