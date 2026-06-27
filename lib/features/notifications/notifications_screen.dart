import 'package:flutter/material.dart';

import '../../core/widgets/common/app_header.dart';
import '../../core/widgets/section_title.dart';
import 'widgets/notification_item.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notificaciones'),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppHeader(
              emoji: '🔔',
              title: 'Recordatorios suaves',
              subtitle: 'Pequeños mensajes para cuidar tu bienestar.',
            ),

            SizedBox(height: 24),

            SectionTitle(
              title: 'Hoy',
              subtitle: 'Notificaciones recientes',
            ),

            SizedBox(height: 14),

            NotificationItem(
              icon: Icons.self_improvement,
              title: 'Hora de respirar',
              subtitle: 'Tómate 3 minutos para calmar tu mente.',
              time: 'Hace 10 min',
              unread: true,
            ),
            NotificationItem(
              icon: Icons.favorite_border,
              title: 'Revisa cómo te sientes',
              subtitle: 'Registra tu emoción para notar patrones.',
              time: 'Hace 1 hora',
              unread: true,
            ),
            NotificationItem(
              icon: Icons.emoji_events_outlined,
              title: 'Reto casi completado',
              subtitle: 'Te falta 1 reto para terminar el día.',
              time: 'Hace 3 horas',
            ),

            SizedBox(height: 24),

            SectionTitle(
              title: 'Ayer',
              subtitle: 'Actividad anterior',
            ),

            SizedBox(height: 14),

            NotificationItem(
              icon: Icons.menu_book_outlined,
              title: 'Nuevo recurso disponible',
              subtitle: 'Meditación breve para dormir mejor.',
              time: 'Ayer 8:00 PM',
            ),
          ],
        ),
      ),
    );
  }
}