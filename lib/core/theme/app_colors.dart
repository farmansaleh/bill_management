import 'package:flutter/material.dart';

/// LuxView brand colors based on the logo design
/// Silver/Metallic Gray: Primary color representing aluminum
/// Gold/Bronze: Secondary color for luxury and warmth
/// Dark Blue/Teal: Professional and stable accent
/// Dark Brown/Bronze: Rich, earthy supporting color
class AppColors {
  // Private constructor to prevent instantiation
  AppColors._();

  // Primary Colors (Dark Blue - Better for logo contrast)
  static const Color primary = Color(0xFF004F7F); // Deep Teal/Blue (as suggested)
  static const Color primaryLight = Color(0xFF2C7AA5); // Lighter version for contrast
  static const Color primaryDark = Color(0xFF003D60); // Darker version for accents/text
  static const Color primaryContainer = Color(0xFFE3F2FD); // Very light blue background


  // Secondary Colors (Gold/Bronze)
  static const Color secondary = Color(0xFF5C3D24); // Rich Brown/Bronze (as suggested)
  static const Color secondaryLight = Color(0xFF7A4C2F); // Lighter for contrast
  static const Color secondaryDark = Color(0xFF3B2818); // Darker for accents/text
  static const Color secondaryContainer = Color(0xFFF5E6D3); // Light brown background

  // Accent Colors (Silver - Now accent color)
  static const Color accent = Color(0xFFB0B0B0); // Metallic Silver/Gray (as suggested)
  static const Color accentLight = Color(0xFFD4D4D4); // Lighter for backgrounds
  static const Color accentDark = Color(0xFF707070); // Darker for borders/icons
  static const Color accentContainer = Color(0xFFEFEFEF); // Light gray background

  // Supporting Colors (Dark Brown/Bronze)
  static const Color supporting= Color(0xFFD4AF37); // Light Gold (as suggested for accent)
  static const Color supportingLight = Color(0xFFF0D283); // Softer gold
  static const Color supportingDark = Color(0xFFA0832A); // Deeper gold
  static const Color supportingContainer = Color(0xFFFFF8DC); // Very light gold background

  // Neutral Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey = Color(0xFF9E9E9E); // Standard grey
  static const Color greyLight = Color(0xFFE0E0E0); // Lighter grey for subtle lines/dividers
  static const Color greyDark = Color(0xFF616161); // Darker grey for secondary text

  // Semantic Colors
  static const Color success = Color(0xFF4CAF50); // Green
  static const Color successLight = Color(0xFF81C784);
  static const Color successDark = Color(0xFF388E3C);
  static const Color successContainer = Color(0xFFE8F5E8);

  static const Color warning = Color(0xFFFF9800); // Orange
  static const Color warningLight = Color(0xFFFFB74D);
  static const Color warningDark = Color(0xFFF57C00);
  static const Color warningContainer = Color(0xFFFFF3E0);

  static const Color error = Color(0xFFF44336); // Red
  static const Color errorLight = Color(0xFFE57373);
  static const Color errorDark = Color(0xFFD32F2F);
  static const Color errorContainer = Color(0xFFFFEBEE);

  static const Color info = Color(0xFF2196F3); // Blue
  static const Color infoLight = Color(0xFF64B5F6);
  static const Color infoDark = Color(0xFF1976D2);
  static const Color infoContainer = Color(0xFFE3F2FD);

  // Background Colors
  static const Color background = Color(0xFFF8F8F8); // Off-white for main background
  static const Color surface = Color(0xFFFFFFFF); // Pure white for cards, sheets
  static const Color surfaceVariant = Color(0xFFEFEFEF); // Lightest gray for subtle distinction


  // --- Text Colors (ensuring good contrast) ---
  static const Color onPrimary = Color(0xFFFFFFFF); // White text on primary (deep teal)
  static const Color onSecondary = Color(0xFFFFFFFF); // White text on secondary (brown)
  static const Color onAccent = Color(0xFF1C1C1C); // Dark text on silver (for contrast)
  static const Color onSupporting = Color(0xFF1C1C1C); // Dark text on gold
  static const Color onBackground = Color(0xFF1C1C1C); // Very dark gray on light background
  static const Color onSurface = Color(0xFF1C1C1C); // Very dark gray on white surface
  static const Color onSurfaceVariant = Color(0xFF616161); // Darker gray for secondary text

  // Border Colors
  static const Color outline = Color(0xFFD4D4D4); // Lighter silver for outlines
  static const Color outlineVariant = Color(0xFFE0E0E0); // Even lighter for subtle borders


  // Shadow Colors
 static const Color shadow = Color(0x1A000000); // Standard shadow
  static const Color shadowLight = Color(0x0A000000); // Lighter shadow


  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryLight],
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [secondary, secondaryLight],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accent, accentLight],
  );

    static const LinearGradient supportingGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [supporting, supportingLight],
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [background, surface],
  );

  // Material Color Swatches
  static const MaterialColor primarySwatch = MaterialColor(
    0xFF004F7F,
    <int, Color>{
      50: Color(0xFFE3F2FD), // primaryContainer
      100: Color(0xFFB3DAF5),
      200: Color(0xFF80C1ED),
      300: Color(0xFF4DB9E5),
      400: Color(0xFF2C7AA5), // primaryLight
      500: Color(0xFF004F7F), // primary
      600: Color(0xFF004870),
      700: Color(0xFF003F60), // primaryDark
      800: Color(0xFF003750),
      900: Color(0xFF002B3B),
    },
  );

  static const MaterialColor secondarySwatch = MaterialColor(
    0xFF5C3D24,
    <int, Color>{
      50: Color(0xFFF5E6D3), // secondaryContainer
      100: Color(0xFFE4CFB2),
      200: Color(0xFFD2B890),
      300: Color(0xFFC0A16E),
      400: Color(0xFF7A4C2F), // secondaryLight
      500: Color(0xFF5C3D24), // secondary
      600: Color(0xFF533720),
      700: Color(0xFF3B2818), // secondaryDark
      800: Color(0xFF231811),
      900: Color(0xFF0B0805),
    },
  );
}
