import 'package:flutter/material.dart';

class QuickAccessGrid extends StatelessWidget {
  final VoidCallback? onLibraryTap;
  final VoidCallback? onEmotionTap;
  final VoidCallback? onChallengesTap;
  final VoidCallback? onSettingsTap;

  const QuickAccessGrid({
    super.key,
    this.onLibraryTap,
    this.onEmotionTap,
    this.onChallengesTap,
    this.onSettingsTap,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.7,
      children: [
        _AccessItem(
          icon: Icons.menu_book_outlined,
          title: 'Biblioteca',
          onTap: onLibraryTap,
        ),
        _AccessItem(
          icon: Icons.edit_note_outlined,
          title: 'Registro',
          onTap: onEmotionTap,
        ),
        _AccessItem(
          icon: Icons.emoji_events_outlined,
          title: 'Retos',
          onTap: onChallengesTap,
        ),
        _AccessItem(
          icon: Icons.settings_outlined,
          title: 'Ajustes',
          onTap: onSettingsTap,
        ),
      ],
    );
  }
}

class _AccessItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  const _AccessItem({
    required this.icon,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(icon, color: theme.colorScheme.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}