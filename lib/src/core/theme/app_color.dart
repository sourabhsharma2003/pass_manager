import 'package:flutter/material.dart';

extension AppColorScheme on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;
  Color get brandPrimary => AppColor.primary;
}

abstract class AppColor {
  static const primary = Color.fromARGB(255, 250, 177, 20);
}
