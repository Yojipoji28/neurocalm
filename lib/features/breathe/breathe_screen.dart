import 'package:flutter/material.dart';

import '../../core/widgets/app_card.dart';
import '../../core/widgets/buttons/primary_button.dart';
import '../../core/widgets/common/app_header.dart';
import '../../core/widgets/section_title.dart';
import 'widgets/breathing_circle.dart';
import 'widgets/duration_selector.dart';
import 'widgets/sound_option.dart';

class BreatheScreen extends StatelessWidget {
  const BreatheScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calmarme ahora'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppHeader(
              emoji: '🧘',
              title: 'Respira conmigo',
              subtitle: 'Sigue el ritmo para reducir tensión y ansiedad.',
            ),
            const SizedBox(height: 28),
            const BreathingCircle(),
            const SizedBox(height: 22),
            Center(
              child: Text(
                '2:32',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 24),
            AppCard(
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionTitle(title: 'Duración'),
                  SizedBox(height: 12),
                  DurationSelector(),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const SectionTitle(
              title: 'Sonidos',
              subtitle: 'Elige un ambiente relajante',
            ),
            const SizedBox(height: 12),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SoundOption(
                  icon: Icons.water_drop_outlined,
                  label: 'Lluvia',
                ),
                SoundOption(
                  icon: Icons.waves_outlined,
                  label: 'Océano',
                ),
                SoundOption(
                  icon: Icons.park_outlined,
                  label: 'Bosque',
                  selected: true,
                ),
                SoundOption(
                  icon: Icons.local_fire_department_outlined,
                  label: 'Fogata',
                ),
              ],
            ),
            const SizedBox(height: 28),
            PrimaryButton(
              text: 'Iniciar respiración',
              icon: Icons.play_arrow,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}