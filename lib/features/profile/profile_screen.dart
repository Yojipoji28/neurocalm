import 'package:flutter/material.dart';

import '../../core/widgets/app_card.dart';
import '../../core/widgets/common/app_header.dart';
import '../../core/widgets/section_title.dart';
import '../../navigation/app_routes.dart';
import 'widgets/achievement_item.dart';
import 'widgets/profile_header.dart';
import 'widgets/profile_stats.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi perfil'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.settings);
            },
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppHeader(
              emoji: '👤',
              title: 'Tu espacio personal',
              subtitle: 'Consulta tus avances, logros y recordatorios.',
            ),
            const SizedBox(height: 22),

            const ProfileHeader(),

            const SizedBox(height: 18),

            const ProfileStats(),

            const SizedBox(height: 22),

            const SectionTitle(
              title: 'Logros',
              subtitle: 'Reconocimientos obtenidos',
            ),

            const SizedBox(height: 14),

            AppCard(
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AchievementItem(emoji: '⭐', title: 'Primera\nsemana'),
                  AchievementItem(emoji: '🌿', title: '25\nsesiones'),
                  AchievementItem(emoji: '🧘', title: '1 mes\nconstante'),
                  AchievementItem(emoji: '🌳', title: 'Avanzado'),
                ],
              ),
            ),

            const SizedBox(height: 22),

            AppCard(
              child: const ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.notifications_active_outlined),
                title: Text('Recordatorio diario'),
                subtitle: Text('Todos los días a las 8:00 AM'),
                trailing: Switch(value: true, onChanged: null),
              ),
            ),
          ],
        ),
      ),
    );
  }
}