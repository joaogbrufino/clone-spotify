import 'package:flutter/material.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'Sua Biblioteca',
          style: TextStyle(color: Colors.white, fontSize: 22),
        ),
      ),
    );
  }
}
