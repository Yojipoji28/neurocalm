import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'features/emotion/emotion_screen.dart';
import 'features/library/library_screen.dart';
import 'features/notifications/notifications_screen.dart';
import 'features/settings/settings_screen.dart';
import 'features/statistics/statistics_screen.dart';
import 'navigation/app_routes.dart';
import 'navigation/main_navigation.dart';

class NeuroCalmApp extends StatelessWidget {
  const NeuroCalmApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.themeMode,
      builder: (context, themeMode, _) {
        return MaterialApp(
          title: 'NeuroCalm',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          //    themeMode: themeMode,
          themeMode: ThemeMode.light,
          initialRoute: AppRoutes.home,
          routes: {
            AppRoutes.home: (context) => const MainNavigation(),
            AppRoutes.emotion: (context) => const EmotionScreen(),
            AppRoutes.statistics: (context) => const StatisticsScreen(),
            AppRoutes.library: (context) => const LibraryScreen(),
            AppRoutes.notifications: (context) => const NotificationsScreen(),
            AppRoutes.settings: (context) => const SettingsScreen(),
          },
        );
      },
    );
  }
}