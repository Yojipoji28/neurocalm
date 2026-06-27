import 'package:flutter/material.dart';

import '../../core/theme/theme_controller.dart';
import '../../core/widgets/common/app_header.dart';
import '../../core/widgets/section_title.dart';
import 'widgets/settings_item.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool remindersEnabled = true;
  bool soundsEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajustes'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppHeader(
              emoji: '⚙️',
              title: 'Personaliza NeuroCalm',
              subtitle: 'Configura la experiencia de la aplicación.',
            ),

            const SizedBox(height: 24),

            const SectionTitle(
              title: 'Preferencias',
              subtitle: 'Ajustes rápidos del prototipo',
            ),

            const SizedBox(height: 14),

            SettingsItem(
              icon: Icons.dark_mode_outlined,
              title: 'Modo oscuro',
              subtitle: 'Cambiar apariencia de la app',
              trailing: Switch(
                value: ThemeController.isDarkMode,
                onChanged: (value) {
                  setState(() {
                    ThemeController.toggleTheme(value);
                  });
                },
              ),
            ),

            SettingsItem(
              icon: Icons.notifications_active_outlined,
              title: 'Recordatorios',
              subtitle: 'Recibir notificaciones diarias',
              trailing: Switch(
                value: remindersEnabled,
                onChanged: (value) {
                  setState(() {
                    remindersEnabled = value;
                  });
                },
              ),
            ),

            SettingsItem(
              icon: Icons.volume_up_outlined,
              title: 'Sonidos relajantes',
              subtitle: 'Activar audio en ejercicios',
              trailing: Switch(
                value: soundsEnabled,
                onChanged: (value) {
                  setState(() {
                    soundsEnabled = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 24),

            const SectionTitle(
              title: 'Cuenta',
              subtitle: 'Opciones visuales de usuario',
            ),

            const SizedBox(height: 14),

            const SettingsItem(
              icon: Icons.person_outline,
              title: 'Datos del perfil',
              subtitle: 'Nombre, avatar y progreso',
            ),

            const SettingsItem(
              icon: Icons.lock_outline,
              title: 'Privacidad',
              subtitle: 'Opciones de seguridad y datos',
            ),

            const SettingsItem(
              icon: Icons.info_outline,
              title: 'Acerca de NeuroCalm',
              subtitle: 'Versión del prototipo 1.0',
            ),
          ],
        ),
      ),
    );
  }
}