import 'package:flutter/material.dart';

enum LibraryItemType { playlist, artista, album, podcast }

class LibraryItem {
  final String title;
  final String subtitle;
  final LibraryItemType type;
  final Color? color;
  final IconData? icon;

  LibraryItem({
    required this.title,
    required this.subtitle,
    required this.type,
    this.color,
    this.icon,
  });
}
