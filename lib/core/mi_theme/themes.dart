import 'package:flutter/material.dart';
import 'package:stamina_quiz/core/mi_theme/theme_colors.dart';

abstract class CustomThemeMode {
  static ThemeData light = ThemeData(
      textTheme: const TextTheme(
        bodyMedium: TextStyle(color: Colors.red),
      ),
      brightness: Brightness.light,
      scaffoldBackgroundColor: LightThemeColors().scaffoldBackgroundColor,
      floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: LightThemeColors().fABBackgroundColor,
          foregroundColor: LightThemeColors().fABForegroundColor),
      appBarTheme: AppBarTheme(
          backgroundColor: LightThemeColors().appBarBackgroundColor,
          foregroundColor: LightThemeColors().appBarForegroundColor),
      drawerTheme: DrawerThemeData(
          backgroundColor: LightThemeColors().drawerBackgroundColor),
      navigationBarTheme: NavigationBarThemeData(
          backgroundColor: LightThemeColors().navBarBackgroundColor),
      colorScheme: ColorScheme.light(
          surface: LightThemeColors().surfaceColor,
          primaryContainer: LightThemeColors().primaryContainer,
          secondaryContainer: LightThemeColors().secondaryContainer,
          onSurface: LightThemeColors().onSurfaceColor,
          onPrimaryContainer: LightThemeColors().onPrimaryContainer,
          onSecondaryContainer: LightThemeColors().onSecondaryContainer,
          inverseSurface: LightThemeColors().inverseSurface,
          inversePrimary: LightThemeColors().inversePrimary,
          onPrimary: LightThemeColors().onPrimaryContainer,
          onSecondary: LightThemeColors().onSecondaryContainer));

  static ThemeData dark = ThemeData(
      textTheme: const TextTheme(bodyLarge: TextStyle(color: Colors.amber)),
      brightness: Brightness.dark,
      scaffoldBackgroundColor: DarkThemeColors().scaffoldBackgroundColor,
      floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: DarkThemeColors().fABBackgroundColor,
          foregroundColor: DarkThemeColors().fABForegroundColor),
      appBarTheme: AppBarTheme(
          backgroundColor: DarkThemeColors().appBarBackgroundColor,
          foregroundColor: DarkThemeColors().appBarForegroundColor),
      drawerTheme: DrawerThemeData(
          backgroundColor: DarkThemeColors().drawerBackgroundColor),
      navigationBarTheme: NavigationBarThemeData(
          backgroundColor: DarkThemeColors().navBarBackgroundColor),
      colorScheme: ColorScheme.dark(
        surface: DarkThemeColors().surfaceColor,
        primaryContainer: DarkThemeColors().primaryContainer,
        secondaryContainer: DarkThemeColors().secondaryContainer,
        onSurface: DarkThemeColors().onSurfaceColor,
        onPrimaryContainer: DarkThemeColors().onPrimaryContainer,
        onSecondaryContainer: DarkThemeColors().onSecondaryContainer,
        inversePrimary: DarkThemeColors().inversePrimary,
        inverseSurface: DarkThemeColors().inverseSurface,
        onPrimary: DarkThemeColors().onPrimaryContainer,
        onSecondary: DarkThemeColors().onSecondaryContainer,
      ));
}
