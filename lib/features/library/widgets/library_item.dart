import 'package:flutter/material.dart';

import '../../../core/widgets/app_card.dart';

class LibraryItem extends StatelessWidget {
  final String emoji;
  final String title;
  final String duration;

  const LibraryItem({
    super.key,
    required this.emoji,
    required this.title,
    required this.duration,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Center(
              child: Text(
                emoji,
                style: const TextStyle(fontSize: 30),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(duration),
              ],
            ),
          ),
          Icon(
            Icons.play_circle_outline,
            color: theme.colorScheme.primary,
          ),
        ],
      ),
    );
  }
}