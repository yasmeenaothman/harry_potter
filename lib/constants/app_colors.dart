import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF6B46C1);
  static const Color primaryDark = Color(0xFF553C9A);
  static const Color primaryLight = Color(0xFF8B5CF6);

  // Secondary Colors
  static const Color secondary = Color(0xFF059669);
  static const Color secondaryDark = Color(0xFF047857);
  static const Color secondaryLight = Color(0xFF10B981);

  // Background Colors
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF1F5F9);

  // Dark Theme Colors
  static const Color backgroundDark = Color(0xFF0F172A);
  static const Color surfaceDark = Color(0xFF1E293B);
  static const Color surfaceVariantDark = Color(0xFF334155);

  // Text Colors
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textTertiary = Color(0xFF94A3B8);

  // Dark Theme Text Colors
  static const Color textPrimaryDark = Color(0xFFF8FAFC);
  static const Color textSecondaryDark = Color(0xFFCBD5E1);
  static const Color textTertiaryDark = Color(0xFF94A3B8);

  // Accent Colors
  static const Color accent = Color(0xFFF59E0B);
  static const Color accentLight = Color(0xFFFCD34D);
  static const Color accentDark = Color(0xFFD97706);

  // Status Colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // House Colors
  static const Color gryffindor = Color(0xFFD3A625);
  static const Color gryffindorSecondary = Color(0xFFAE0001);

  static const Color slytherin = Color(0xFF2F5233);
  static const Color slytherinSecondary = Color(0xFFAAAAAA);

  static const Color ravenclaw = Color(0xFF0E4B99);
  static const Color ravenclawSecondary = Color(0xFF946B2D);

  static const Color hufflepuff = Color(0xFFECB939);
  static const Color hufflepuffSecondary = Color(0xFF000000);

  // Magic Colors
  static const Color magicBlue = Color(0xFF3B82F6);
  static const Color magicPurple = Color(0xFF8B5CF6);
  static const Color magicGreen = Color(0xFF10B981);
  static const Color magicGold = Color(0xFFF59E0B);

  // Gradient Colors
  static const List<Color> primaryGradient = [
    Color(0xFF6B46C1),
    Color(0xFF8B5CF6),
  ];

  static const List<Color> gryffindorGradient = [
    gryffindor,
    gryffindorSecondary,
  ];

  static const List<Color> slytherinGradient = [slytherin, slytherinSecondary];

  static const List<Color> ravenclawGradient = [ravenclaw, ravenclawSecondary];

  static const List<Color> hufflepuffGradient = [
    hufflepuff,
    hufflepuffSecondary,
  ];

  // Utility Methods
  static Color getHouseColor(String houseName) {
    switch (houseName.toLowerCase()) {
      case 'gryffindor':
        return gryffindor;
      case 'slytherin':
        return slytherin;
      case 'ravenclaw':
        return ravenclaw;
      case 'hufflepuff':
        return hufflepuff;
      default:
        return primary;
    }
  }

  static List<Color> getHouseGradient(String houseName) {
    switch (houseName.toLowerCase()) {
      case 'gryffindor':
        return gryffindorGradient;
      case 'slytherin':
        return slytherinGradient;
      case 'ravenclaw':
        return ravenclawGradient;
      case 'hufflepuff':
        return hufflepuffGradient;
      default:
        return primaryGradient;
    }
  }
}
