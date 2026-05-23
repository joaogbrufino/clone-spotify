import 'package:flutter/material.dart';
import '../../../models/search_category.dart';

class CategoryCard extends StatelessWidget {
  final SearchCategory category;
  const CategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Container(
        color: category.color,
        padding: const EdgeInsets.all(12),
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Text(
              category.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Positioned(
              right: -8,
              bottom: -8,
              child: Transform.rotate(
                angle: 0.4,
                child: Icon(
                  category.icon,
                  size: 64,
                  color: Colors.black.withValues(alpha: 0.3),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
