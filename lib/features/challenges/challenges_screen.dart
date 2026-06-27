import 'package:flutter/material.dart';

import '../../core/widgets/app_card.dart';
import '../../core/widgets/common/app_header.dart';
import '../../core/widgets/section_title.dart';
import 'widgets/challenge_item.dart';
import 'widgets/daily_banner.dart';

class ChallengesScreen extends StatelessWidget {
  const ChallengesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Retos diarios'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppHeader(
              emoji: '🏆',
              title: 'Retos de bienestar',
              subtitle: 'Pequeñas acciones para fortalecer tu calma diaria.',
            ),
            const SizedBox(height: 22),

            const DailyBanner(),

            const SizedBox(height: 22),

            const SectionTitle(
              title: 'Tus retos de hoy',
              subtitle: 'Completa pequeñas acciones para sumar XP',
            ),

            const SizedBox(height: 12),

            const ChallengeItem(
              emoji: '🌬️',
              title: 'Respira 3 minutos',
              xp: '+30 XP',
              progress: 0.75,
              completed: true,
            ),
            const ChallengeItem(
              emoji: '💧',
              title: 'Bebe un vaso de agua',
              xp: '+15 XP',
              progress: 0.65,
              completed: true,
            ),
            const ChallengeItem(
              emoji: '🚶',
              title: 'Camina 5 minutos',
              xp: '+25 XP',
              progress: 0.55,
              completed: true,
            ),
            const ChallengeItem(
              emoji: '📵',
              title: 'Desconéctate 10 minutos',
              xp: '+40 XP',
              progress: 0.20,
            ),

            const SizedBox(height: 22),

            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionTitle(
                    title: '3 de 4 completados',
                    subtitle: 'Estás muy cerca de terminar tus retos de hoy.',
                  ),
                  const SizedBox(height: 14),
                  LinearProgressIndicator(
                    value: 0.75,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}