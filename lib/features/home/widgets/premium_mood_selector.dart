import 'package:flutter/material.dart';

class PremiumMoodSelector extends StatelessWidget {
  const PremiumMoodSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final moods = [
      {'emoji': '😄', 'label': 'Feliz'},
      {'emoji': '😌', 'label': 'Calma'},
      {'emoji': '😐', 'label': 'Neutral'},
      {'emoji': '😟', 'label': 'Ansiedad'},
      {'emoji': '😢', 'label': 'Triste'},
    ];

    return SizedBox(
      height: 96,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: moods.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final mood = moods[index];
          final selected = mood['label'] == 'Calma';

          return Container(
            width: 76,
            decoration: BoxDecoration(
              color: selected
                  ? theme.colorScheme.primaryContainer
                  : theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: selected
                    ? theme.colorScheme.primary
                    : theme.colorScheme.outlineVariant,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  mood['emoji']!,
                  style: const TextStyle(fontSize: 28),
                ),
                const SizedBox(height: 8),
                Text(
                  mood['label']!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}