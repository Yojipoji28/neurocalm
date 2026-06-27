import 'package:flutter/material.dart';

import '../../../core/widgets/app_card.dart';

class EmotionChart extends StatelessWidget {
  const EmotionChart({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final emotions = [
      ('😊 Calma', 0.82),
      ('😄 Feliz', 0.71),
      ('😐 Neutral', 0.55),
      ('😟 Ansiedad', 0.33),
      ('😢 Tristeza', 0.18),
    ];

    return AppCard(
      child: Column(
        children: emotions.map((emotion) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  emotion.$1,
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: LinearProgressIndicator(
                    value: emotion.$2,
                    minHeight: 12,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}