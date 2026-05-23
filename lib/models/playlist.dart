import 'package:flutter/material.dart';

class Playlist {
  final String title;
  final String coverUrl;
  final Color? accentColor;

  Playlist({
    required this.title,
    required this.coverUrl,
    this.accentColor,
  });
}
