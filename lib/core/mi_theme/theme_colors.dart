import 'package:flutter/material.dart';

abstract class ThemeColors {
  final Color scaffoldBackgroundColor;
  final Color fABBackgroundColor;
  final Color fABForegroundColor;
  final Color appBarBackgroundColor;
  final Color appBarForegroundColor;
  final Color drawerBackgroundColor;
  final Color navBarBackgroundColor;
  final Color surfaceColor;
  final Color primaryContainer;
  final Color secondaryContainer;
  final Color onSurfaceColor;
  final Color onPrimaryContainer;
  final Color onSecondaryContainer;
  final Color inverseSurface;
  final Color inversePrimary;

  ThemeColors({
    required this.appBarBackgroundColor,
    required this.appBarForegroundColor,
    required this.scaffoldBackgroundColor,
    required this.fABBackgroundColor,
    required this.fABForegroundColor,
    required this.drawerBackgroundColor,
    required this.navBarBackgroundColor,
    required this.surfaceColor,
    required this.primaryContainer,
    required this.secondaryContainer,
    required this.onSurfaceColor,
    required this.onPrimaryContainer,
    required this.onSecondaryContainer,
    required this.inverseSurface,
    required this.inversePrimary,
  });
}

class DarkThemeColors extends ThemeColors {
  DarkThemeColors()
      : super(
          scaffoldBackgroundColor: Colors.blueGrey.shade900,
          fABBackgroundColor: Colors.blueGrey.shade500,
          fABForegroundColor: Colors.blueGrey.shade200,
          appBarBackgroundColor: Colors.blueGrey.shade800,
          appBarForegroundColor: Colors.blueGrey.shade500,
          drawerBackgroundColor: Colors.blueGrey.shade800,
          navBarBackgroundColor: Colors.blueGrey.shade800,
          surfaceColor: Colors.blueGrey.shade800,
          primaryContainer: Colors.blueGrey.shade700,
          secondaryContainer: Colors.blueGrey.shade600,
          onSurfaceColor: Colors.blueGrey.shade300,
          onPrimaryContainer: Colors.blueGrey.shade200,
          onSecondaryContainer: Colors.blueGrey.shade100,
          inverseSurface: Colors.teal,
          inversePrimary: Colors.teal,
        );
}

class LightThemeColors extends ThemeColors {
  LightThemeColors()
      : super(
          scaffoldBackgroundColor: Colors.grey.shade100,
          fABBackgroundColor: Colors.grey.shade500,
          fABForegroundColor: Colors.grey.shade800,
          appBarBackgroundColor: Colors.grey.shade200,
          appBarForegroundColor: Colors.grey.shade500,
          drawerBackgroundColor: Colors.grey.shade200,
          navBarBackgroundColor: Colors.grey.shade200,
          surfaceColor: Colors.grey.shade200,
          primaryContainer: Colors.grey.shade300,
          secondaryContainer: Colors.grey.shade400,
          onSurfaceColor: Colors.grey.shade700,
          onPrimaryContainer: Colors.grey.shade800,
          onSecondaryContainer: Colors.grey.shade900,
          inverseSurface: Colors.teal.shade400,
          inversePrimary: Colors.teal.shade500,
        );
}

Color primaryContainerColor(BuildContext context) =>
    Theme.of(context).colorScheme.primaryContainer;
Color secondaryContainerColor(BuildContext context) =>
    Theme.of(context).colorScheme.secondaryContainer;
Color inverseSurfaceColor(BuildContext context) =>
    Theme.of(context).colorScheme.inverseSurface;
Color inversePrimaryColor(BuildContext context) =>
    Theme.of(context).colorScheme.inversePrimary;
