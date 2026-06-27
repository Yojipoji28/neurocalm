import 'package:flutter/material.dart';

import '../../../core/widgets/app_card.dart';

class WeeklyProgressCard extends StatelessWidget {
  const WeeklyProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final values = [0.45, 0.65, 0.42, 0.55, 0.38, 0.62, 0.50];
    final days = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tu bienestar esta semana',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 150,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(values.length, (index) {
                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        height: 90 * values[index],
                        width: 16,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary,
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(days[index]),
                    ],
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}