import 'package:material_ui/material_ui.dart';

import '../domain/models.dart';

/// Color & visual tokens for Posejdon / AquaSense AI:
/// - Default: Airy Sky-Aqua Light (inspired by luminous sky gradients, floating white cards, cobalt-blue pill CTAs)
/// - Dark: Bioluminescent Deep-Ocean Dark (deep navy canvas, frosted ocean surfaces, glowing cyan/teal accents)
abstract final class AppColors {
  // Airy Sky-Aqua Light palette
  static const Color lightSkyTop = Color(0xFFC3E6FF);
  static const Color lightSkyMid = Color(0xFFE7F5FF);
  static const Color lightCanvas = Color(0xFFF6FAFE);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceElevated = Color(0xFFF0F6FC);
  static const Color lightBorder = Color(0xFFDCEAF7);
  static const Color lightTextPrimary = Color(0xFF0C1F38);
  static const Color lightTextSecondary = Color(0xFF607791);
  static const Color lightShadow = Color(0x160C3566);

  // Bioluminescent Deep-Ocean Dark palette
  static const Color darkSkyTop = Color(0xFF0B2540);
  static const Color darkCanvas = Color(0xFF06111B);
  static const Color darkSurface = Color(0xFF0D2032);
  static const Color darkSurfaceElevated = Color(0xFF142D44);
  static const Color darkBorder = Color(0xFF1E3E59);
  static const Color darkTextPrimary = Color(0xFFEEF7FC);
  static const Color darkTextSecondary = Color(0xFF8EAAC2);
  static const Color darkShadow = Color(0x45000811);

  // Signature brand accents (Cobalt Ocean Pill + Reef Teal + Sky Cyan)
  static const Color oceanBlue = Color(0xFF1A6BFF);
  static const Color oceanBlueDark = Color(0xFF1354D4);
  static const Color primaryTeal = Color(0xFF14B8A6);
  static const Color primaryTealDark = Color(0xFF0D9488);
  static const Color secondaryCyan = Color(0xFF0EA5E9);
  static const Color reefIndigo = Color(0xFF6366F1);

  // Semantic status colors
  static const Color healthy = Color(0xFF16A34A);
  static const Color warning = Color(0xFFF59E0B);
  static const Color critical = Color(0xFFEF4444);
  static const Color info = Color(0xFF0EA5E9);

  /// Adaptive ambient top-to-canvas gradient matching the active tank's biotope mood.
  static List<Color> tankMoodGradient(TankType? type, bool isDark) {
    if (isDark) {
      return switch (type) {
        TankType.marine => const [
            Color(0xFF112250),
            Color(0xFF091628),
            darkCanvas,
          ],
        TankType.planted => const [
            Color(0xFF0A2E36),
            Color(0xFF071B26),
            darkCanvas,
          ],
        TankType.biotope => const [
            Color(0xFF2B2216),
            Color(0xFF101820),
            darkCanvas,
          ],
        TankType.quarantine => const [
            Color(0xFF0E293D),
            Color(0xFF081724),
            darkCanvas,
          ],
        _ => const [
            darkSkyTop,
            Color(0xFF081726),
            darkCanvas,
          ],
      };
    }

    return switch (type) {
      TankType.marine => const [
          Color(0xFFBEE0FF),
          Color(0xFFE3F1FF),
          lightCanvas,
        ],
      TankType.planted => const [
          Color(0xFFC2F0EC),
          Color(0xFFE4F8F7),
          lightCanvas,
        ],
      TankType.biotope => const [
          Color(0xFFFCE6C8),
          Color(0xFFFDF4E7),
          lightCanvas,
        ],
      TankType.quarantine => const [
          Color(0xFFCDE9FF),
          Color(0xFFEAF6FF),
          lightCanvas,
        ],
      _ => const [
          lightSkyTop,
          lightSkyMid,
          lightCanvas,
        ],
    };
  }

  static Color tankAccentColor(TankType type) => switch (type) {
        TankType.marine => oceanBlue,
        TankType.planted => primaryTeal,
        TankType.biotope => const Color(0xFFD97706),
        TankType.shrimp => const Color(0xFFE11D48),
        TankType.quarantine => secondaryCyan,
        TankType.freshwater => oceanBlue,
      };
}

/// Tabular numeric font features so live sensor values & water parameters never jitter.
abstract final class AppTextStyles {
  static const List<FontFeature> tabular = [FontFeature.tabularFigures()];
}

abstract final class AppTheme {
  static ThemeData get lightTheme {
    const colorScheme = ColorScheme.light(
      primary: AppColors.oceanBlue,
      onPrimary: Colors.white,
      secondary: AppColors.primaryTeal,
      onSecondary: Colors.white,
      surface: AppColors.lightSurface,
      onSurface: AppColors.lightTextPrimary,
      surfaceContainerHighest: AppColors.lightSurfaceElevated,
      outline: AppColors.lightBorder,
      error: AppColors.critical,
      onError: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.lightCanvas,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        foregroundColor: AppColors.lightTextPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          color: AppColors.lightTextPrimary,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
        titleLarge: TextStyle(
          color: AppColors.lightTextPrimary,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.4,
        ),
        titleMedium: TextStyle(
          color: AppColors.lightTextPrimary,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
        ),
        bodyMedium: TextStyle(color: AppColors.lightTextPrimary),
        bodySmall: TextStyle(color: AppColors.lightTextSecondary),
        labelSmall: TextStyle(color: AppColors.lightTextSecondary),
      ),
      cardTheme: CardThemeData(
        color: AppColors.lightSurface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: AppColors.lightBorder, width: 1),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.oceanBlue,
          foregroundColor: Colors.white,
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.lightTextPrimary,
          side: const BorderSide(color: AppColors.lightBorder),
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.oceanBlue;
            }
            return AppColors.lightSurface;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return Colors.white;
            }
            return AppColors.lightTextSecondary;
          }),
          side: WidgetStateProperty.all(
            const BorderSide(color: AppColors.lightBorder),
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.lightSurface,
        selectedColor: AppColors.oceanBlue.withValues(alpha: 0.14),
        side: const BorderSide(color: AppColors.lightBorder),
        labelStyle: const TextStyle(
          color: AppColors.lightTextPrimary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        shape: const StadiumBorder(),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.lightSurface,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: AppColors.lightBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: AppColors.lightBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(
            color: AppColors.oceanBlue,
            width: 1.6,
          ),
        ),
      ),
      dividerColor: AppColors.lightBorder,
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.lightTextPrimary,
        contentTextStyle: const TextStyle(color: Colors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static ThemeData get darkTheme {
    const colorScheme = ColorScheme.dark(
      primary: AppColors.secondaryCyan,
      onPrimary: Color(0xFF041A2C),
      secondary: AppColors.primaryTeal,
      onSecondary: Color(0xFF02201D),
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkTextPrimary,
      surfaceContainerHighest: AppColors.darkSurfaceElevated,
      outline: AppColors.darkBorder,
      error: AppColors.critical,
      onError: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.darkCanvas,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        foregroundColor: AppColors.darkTextPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          color: AppColors.darkTextPrimary,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
        titleLarge: TextStyle(
          color: AppColors.darkTextPrimary,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.4,
        ),
        titleMedium: TextStyle(
          color: AppColors.darkTextPrimary,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
        ),
        bodyMedium: TextStyle(color: AppColors.darkTextPrimary),
        bodySmall: TextStyle(color: AppColors.darkTextSecondary),
        labelSmall: TextStyle(color: AppColors.darkTextSecondary),
      ),
      cardTheme: CardThemeData(
        color: AppColors.darkSurface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: AppColors.darkBorder, width: 1),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.oceanBlue,
          foregroundColor: Colors.white,
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.darkTextPrimary,
          side: const BorderSide(color: AppColors.darkBorder),
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.oceanBlue;
            }
            return AppColors.darkSurface;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return Colors.white;
            }
            return AppColors.darkTextSecondary;
          }),
          side: WidgetStateProperty.all(
            const BorderSide(color: AppColors.darkBorder),
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.darkSurfaceElevated,
        selectedColor: AppColors.oceanBlue.withValues(alpha: 0.28),
        side: const BorderSide(color: AppColors.darkBorder),
        labelStyle: const TextStyle(
          color: AppColors.darkTextPrimary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        shape: const StadiumBorder(),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.darkSurfaceElevated,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: AppColors.darkBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: AppColors.darkBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide:
              const BorderSide(color: AppColors.secondaryCyan, width: 1.6),
        ),
      ),
      dividerColor: AppColors.darkBorder,
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.darkSurfaceElevated,
        contentTextStyle: const TextStyle(color: AppColors.darkTextPrimary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.darkBorder),
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
