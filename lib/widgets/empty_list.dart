import 'package:flutter/material.dart';

import '../utils/colors.dart';

class EmptyList extends StatelessWidget {
  const EmptyList({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.auto_stories_outlined,
            size: 64,
          ),
          const SizedBox(height: 16),
          Text(
            'No memories yet.',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tap + to create your first one!',
            style: TextStyle(color: context.secondaryColor),
          ),
        ],
      ),
    );
  }
}
