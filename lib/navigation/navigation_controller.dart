import 'package:flutter/material.dart';

class AppNavigationController {
  AppNavigationController._();

  static final ValueNotifier<int> currentIndex = ValueNotifier<int>(0);

  static void changeTab(int index) {
    currentIndex.value = index;
  }

  static void goHome() => changeTab(0);
  static void goToBreathe() => changeTab(1);
  static void goToProgress() => changeTab(2);
  static void goToChallenges() => changeTab(3);
  static void goToProfile() => changeTab(4);
}