import 'package:flutter/material.dart';

import '../../core/widgets/common/app_header.dart';
import '../../core/widgets/section_title.dart';
import 'widgets/category_tabs.dart';
import 'widgets/library_item.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Biblioteca'),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppHeader(
              emoji: '📚',
              title: 'Biblioteca de calma',
              subtitle: 'Recursos breves para relajarte y sentirte mejor.',
            ),

            SizedBox(height: 22),

            SectionTitle(
              title: 'Categorías',
              subtitle: 'Explora contenido según lo que necesitas.',
            ),

            SizedBox(height: 14),

            CategoryTabs(),

            SizedBox(height: 22),

            SectionTitle(
              title: 'Recomendados',
              subtitle: 'Sesiones cortas para tu bienestar.',
            ),

            SizedBox(height: 14),

            LibraryItem(
              emoji: '🌬️',
              title: 'Respiración para calmar',
              duration: '3-5 min',
            ),
            LibraryItem(
              emoji: '🌄',
              title: 'Liberar ansiedad',
              duration: '5-10 min',
            ),
            LibraryItem(
              emoji: '🧠',
              title: 'Enfocar la mente',
              duration: '3-5 min',
            ),
            LibraryItem(
              emoji: '🌙',
              title: 'Dormir mejor',
              duration: '10-15 min',
            ),
            LibraryItem(
              emoji: '🙏',
              title: 'Agradecimiento',
              duration: '3-5 min',
            ),
          ],
        ),
      ),
    );
  }
}