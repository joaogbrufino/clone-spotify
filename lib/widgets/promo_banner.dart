import 'package:flutter/material.dart';

class PromoBanner extends StatelessWidget {
  final String imageAsset;
  final Color borderColor;
  final double aspectRatio;
  final VoidCallback? onTap;

  const PromoBanner({
    super.key,
    required this.imageAsset,
    this.borderColor = const Color(0xFFC4F548),
    this.aspectRatio = 16 / 9,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Material(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: borderColor, width: 2),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: AspectRatio(
                aspectRatio: aspectRatio,
                child: Image.asset(imageAsset, fit: BoxFit.cover),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
