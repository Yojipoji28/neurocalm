import 'package:flutter/material.dart';

import '../../core/widgets/app_card.dart';
import '../../core/widgets/buttons/primary_button.dart';
import '../../core/widgets/common/app_header.dart';
import '../../core/widgets/section_title.dart';
import 'widgets/emotion_option.dart';
import 'widgets/influence_chip.dart';

class EmotionScreen extends StatelessWidget {
  const EmotionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro emocional'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppHeader(
              emoji: '😊',
              title: '¿Cómo te sientes?',
              subtitle: 'Registra tu emoción para identificar patrones.',
            ),

            const SizedBox(height: 22),

            const SectionTitle(
              title: 'Elige tu emoción',
              subtitle: 'Selecciona la opción más cercana a tu estado actual.',
            ),

            const SizedBox(height: 14),

            AppCard(
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  EmotionOption(emoji: '😄', label: 'Feliz'),
                  EmotionOption(emoji: '🙂', label: 'Bien'),
                  EmotionOption(emoji: '😐', label: 'Neutral'),
                  EmotionOption(emoji: '😟', label: 'Ansiedad'),
                  EmotionOption(
                    emoji: '😡',
                    label: 'Estrés',
                    selected: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            const SectionTitle(
              title: '¿Qué pudo influir?',
              subtitle: 'Selecciona los factores relacionados.',
            ),

            const SizedBox(height: 14),

            AppCard(
              child: const Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  InfluenceChip(icon: Icons.school_outlined, label: 'Escuela'),
                  InfluenceChip(icon: Icons.work_outline, label: 'Trabajo'),
                  InfluenceChip(icon: Icons.groups_outlined, label: 'Familia'),
                  InfluenceChip(icon: Icons.attach_money, label: 'Dinero'),
                  InfluenceChip(icon: Icons.favorite_border, label: 'Salud'),
                  InfluenceChip(icon: Icons.more_horiz, label: 'Otro'),
                ],
              ),
            ),

            const SizedBox(height: 22),

            const SectionTitle(
              title: 'Comentarios',
              subtitle: 'Opcional',
            ),

            const SizedBox(height: 14),

            AppCard(
              child: TextField(
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: 'Escribe algo breve sobre tu día...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            PrimaryButton(
              text: 'Guardar registro',
              icon: Icons.save_outlined,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}