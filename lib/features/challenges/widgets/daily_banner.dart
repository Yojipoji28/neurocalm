import 'package:flutter/material.dart';

import '../../../core/widgets/app_card.dart';

class DailyBanner extends StatelessWidget {
  const DailyBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppCard(
      child: Row(
        children: [
          const Text(
            '🌄',
            style: TextStyle(fontSize: 56),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              'Pequeñas acciones,\ngrandes cambios',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}