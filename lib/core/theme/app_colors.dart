import 'package:flutter/material.dart';

/// Central palette for Feinance.
///
/// Brand colors are sampled from the logo: deep teal `#0F4748` and mid teal
/// `#126C6D`, with a soft teal for dark surfaces.
abstract final class AppColors {
  // Brand
  static const Color brand = Color(0xFF0F4748);
  static const Color brandDeep = Color(0xFF082D2E);
  static const Color accent = Color(0xFF126C6D);
  static const Color accentSoft = Color(0xFF6FD0CB);

  // Surfaces
  static const Color lightBackground = Color(0xFFF3F8F7);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color darkBackground = Color(0xFF0B1D1E);
  static const Color darkSurface = Color(0xFF122A2B);

  // Semantic
  static const Color income = Color(0xFF12855A);
  static const Color incomeDark = Color(0xFF3DD68C);
  static const Color expense = Color(0xFFC0392B);
  static const Color expenseDark = Color(0xFFFF7A6B);
  static const Color warning = Color(0xFFB7791F);
  static const Color warningDark = Color(0xFFF0B429);

  // Neutral
  static const Color lightBorder = Color(0xFFDCE8E6);
  static const Color darkBorder = Color(0xFF244343);
  static const Color lightMutedText = Color(0xFF5A6E6D);
  static const Color darkMutedText = Color(0xFF9BB5B3);

  static Color incomeOf(Brightness brightness) =>
      brightness == Brightness.dark ? incomeDark : income;

  static Color expenseOf(Brightness brightness) =>
      brightness == Brightness.dark ? expenseDark : expense;

  static Color warningOf(Brightness brightness) =>
      brightness == Brightness.dark ? warningDark : warning;

  static Color mutedTextOf(Brightness brightness) =>
      brightness == Brightness.dark ? darkMutedText : lightMutedText;

  static Color borderOf(Brightness brightness) =>
      brightness == Brightness.dark ? darkBorder : lightBorder;
}

/// Spacing scale used across the app so layouts stay consistent.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
}

/// Shared corner radii.
abstract final class AppRadius {
  static const Radius small = Radius.circular(10);
  static const Radius medium = Radius.circular(16);
  static const Radius large = Radius.circular(24);

  static const BorderRadius smallAll = BorderRadius.all(small);
  static const BorderRadius mediumAll = BorderRadius.all(medium);
  static const BorderRadius largeAll = BorderRadius.all(large);
}
