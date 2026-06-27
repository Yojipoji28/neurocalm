import 'package:flutter/material.dart';

import '../../core/widgets/app_card.dart';
import '../../core/widgets/common/app_header.dart';
import '../../core/widgets/section_title.dart';
import '../statistics/statistics_screen.dart';
import 'widgets/insight_card.dart';
import 'widgets/weekly_progress_card.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi progreso'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppHeader(
              emoji: '📈',
              title: 'Tu evolución',
              subtitle: 'Observa tu constancia y bienestar semanal.',
            ),
            const SizedBox(height: 22),

            const WeeklyProgressCard(),

            const SizedBox(height: 22),

            const SectionTitle(
              title: 'Insight',
              subtitle: 'Recomendación personalizada',
            ),
            const SizedBox(height: 12),
            const InsightCard(),

            const SizedBox(height: 22),

            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tu jardín emocional',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Cuida tu jardín cada día con pequeñas acciones.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _PlantStage(label: 'Semana 1', icon: '🌱'),
                      _PlantStage(label: 'Semana 3', icon: '🌿'),
                      _PlantStage(label: 'Semana 5', icon: '🪴'),
                      _PlantStage(label: 'Semana 8', icon: '🌳'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const StatisticsScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.bar_chart),
                label: const Text('Ver estadísticas completas'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlantStage extends StatelessWidget {
  final String label;
  final String icon;

  const _PlantStage({
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(icon, style: const TextStyle(fontSize: 34)),
        const SizedBox(height: 6),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}