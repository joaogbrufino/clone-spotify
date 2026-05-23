import 'package:flutter/material.dart';
import '../../core/constants/mock_data.dart';
import 'widgets/home_header.dart';
import 'widgets/quick_access_grid.dart';
import 'widgets/horizontal_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HomeHeader(),
            const SizedBox(height: 16),
            QuickAccessGrid(items: MockData.quickAccess),
            const SizedBox(height: 24),
            HorizontalSection(
              title: 'Pré-salve os próximos lançamentos',
              albums: MockData.upcomingReleases,
            ),
            const SizedBox(height: 24),
            HorizontalSection(
              title: 'Suas músicas estão com saudade',
              albums: MockData.missingYou,
            ),
          ],
        ),
      ),
    );
  }
}
