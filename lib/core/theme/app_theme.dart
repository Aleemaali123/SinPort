import 'package:flutter/material.dart';

class AppColors {
  // Primary brand palette
  static const primary = Color(0xFF1A56FF);
  static const primaryLight = Color(0xFF4D79FF);
  static const primaryDark = Color(0xFF0038CC);
  static const accent = Color(0xFF00D4AA);
  static const accentWarm = Color(0xFFFFB547);

  // Dark theme backgrounds
  static const bg = Color(0xFF0A0F1E);
  static const surface = Color(0xFF111827);
  static const surfaceElevated = Color(0xFF1C2537);
  static const card = Color(0xFF162035);
  static const cardBorder = Color(0xFF1F2E47);

  // Text
  static const textPrimary = Color(0xFFFFFFFF);
  static const textSecondary = Color(0xFF8A9BB5);
  static const textMuted = Color(0xFF4A5568);

  // Status
  static const success = Color(0xFF22C55E);
  static const warning = Color(0xFFFFB547);
  static const error = Color(0xFFEF4444);
  static const info = Color(0xFF38BDF8);

  // Gradients
  static const gradientPrimary = LinearGradient(
    colors: [Color(0xFF1A56FF), Color(0xFF4D79FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const gradientCard = LinearGradient(
    colors: [Color(0xFF1C2537), Color(0xFF111827)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const gradientAccent = LinearGradient(
    colors: [Color(0xFF00D4AA), Color(0xFF1A56FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 16.0;
  static const lg = 24.0;
  static const xl = 32.0;
  static const xxl = 48.0;
}

class AppRadius {
  static const xs = 6.0;
  static const sm = 10.0;
  static const md = 16.0;
  static const lg = 20.0;
  static const xl = 28.0;
  static const pill = 100.0;
}

class AppTextStyles {
  static const heading1 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w800,
    color: AppColors.textPrimary,
    letterSpacing: -0.5,
    height: 1.2,
  );

  static const heading2 = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: -0.3,
  );

  static const heading3 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: -0.2,
  );

  static const body = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static const bodySmall = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.4,
  );

  static const label = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
    letterSpacing: 0.5,
  );

  static const caption = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: AppColors.textMuted,
    letterSpacing: 0.3,
  );
}

class AppTheme {
  static ThemeData get dark => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.bg,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primary,
          surface: AppColors.surface,
          onPrimary: Colors.white,
          onSurface: AppColors.textPrimary,
        ),
        fontFamily: 'SF Pro Display',
        useMaterial3: true,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
      );
}
