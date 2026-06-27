import 'package:flutter/material.dart';

import '../../core/widgets/common/app_header.dart';
import '../../core/widgets/section_title.dart';
import 'widgets/emotion_chart.dart';
import 'widgets/stat_summary_card.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Estadísticas"),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            AppHeader(
              emoji: "📊",
              title: "Tu bienestar",
              subtitle: "Observa cómo evoluciona tu salud emocional.",
            ),

            SizedBox(height: 24),

            Row(
              children: [
                StatSummaryCard(
                  emoji: "🔥",
                  title: "Racha",
                  value: "14",
                ),
                SizedBox(width: 12),
                StatSummaryCard(
                  emoji: "🌿",
                  title: "Sesiones",
                  value: "38",
                ),
              ],
            ),

            SizedBox(height: 24),

            Row(
              children: [
                StatSummaryCard(
                  emoji: "🏆",
                  title: "Retos",
                  value: "92",
                ),
                SizedBox(width: 12),
                StatSummaryCard(
                  emoji: "😊",
                  title: "Promedio",
                  value: "8.7",
                ),
              ],
            ),

            SizedBox(height: 28),

            SectionTitle(
              title: "Estado emocional",
              subtitle: "Distribución de tus registros",
            ),

            SizedBox(height: 16),

            EmotionChart(),
          ],
        ),
      ),
    );
  }
}