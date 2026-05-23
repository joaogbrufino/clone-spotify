import 'package:flutter/material.dart';
import 'category_chips.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        children: const [
          CircleAvatar(
            radius: 18,
            backgroundColor: Colors.green,
            child: Icon(Icons.person, size: 20, color: Colors.black),
          ),
          SizedBox(width: 12),
          Expanded(child: CategoryChips()),
        ],
      ),
    );
  }
}
