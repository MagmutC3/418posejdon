import 'package:material_ui/material_ui.dart';

import '../domain/enums.dart';

/// Brand palette.
class AquaColors {
  static const canvasDark = Color(0xFF06111B);
  static const surfaceDark = Color(0xFF0D2030);
  static const surfaceDark2 = Color(0xFF12293B);
  static const borderDark = Color(0xFF1E3A52);
  static const teal = Color(0xFF14B8A6);
  static const cyan = Color(0xFF38BDF8);

  static const canvasLight = Color(0xFFEFF8FA);
  static const surfaceLight = Color(0xFFFFFFFF);
  static const borderLight = Color(0xFFCDE5EA);
  static const tealDark = Color(0xFF0F8F82);

  static const healthy = Color(0xFF22C55E);
  static const warning = Color(0xFFF59E0B);
  static const critical = Color(0xFFEF4444);
  static const unknown = Color(0xFF64748B);
}

/// Semantic status colors exposed via ThemeExtension.
@immutable
class StatusColors extends ThemeExtension<StatusColors> {
  const StatusColors({
    required this.healthy,
    required this.warning,
    required this.critical,
    required this.unknown,
    required this.aiActive,
    required this.border,
    required this.surface2,
  });

  final Color healthy;
  final Color warning;
  final Color critical;
  final Color unknown;
  final Color aiActive;
  final Color border;
  final Color surface2;

  Color forSeverity(Severity s) => switch (s) {
        Severity.info => healthy,
        Severity.warning => warning,
        Severity.critical => critical,
      };

  Color forStatus(ParamStatus s) => switch (s) {
        ParamStatus.ok => healthy,
        ParamStatus.warning => warning,
        ParamStatus.critical => critical,
        ParamStatus.unknown => unknown,
      };

  Color forScore(int score) => score >= 80 ? healthy : (score >= 60 ? warning : critical);

  @override
  StatusColors copyWith({Color? healthy, Color? warning, Color? critical, Color? unknown, Color? aiActive, Color? border, Color? surface2}) =>
      StatusColors(
        healthy: healthy ?? this.healthy,
        warning: warning ?? this.warning,
        critical: critical ?? this.critical,
        unknown: unknown ?? this.unknown,
        aiActive: aiActive ?? this.aiActive,
        border: border ?? this.border,
        surface2: surface2 ?? this.surface2,
      );

  @override
  StatusColors lerp(ThemeExtension<StatusColors>? other, double t) {
    if (other is! StatusColors) return this;
    return StatusColors(
      healthy: Color.lerp(healthy, other.healthy, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      critical: Color.lerp(critical, other.critical, t)!,
      unknown: Color.lerp(unknown, other.unknown, t)!,
      aiActive: Color.lerp(aiActive, other.aiActive, t)!,
      border: Color.lerp(border, other.border, t)!,
      surface2: Color.lerp(surface2, other.surface2, t)!,
    );
  }
}

extension StatusColorsX on BuildContext {
  StatusColors get status => Theme.of(this).extension<StatusColors>()!;
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
}

class AppTheme {
  static ThemeData dark() {
    final scheme = ColorScheme.fromSeed(
      seedColor: AquaColors.teal,
      brightness: Brightness.dark,
    ).copyWith(
      primary: AquaColors.teal,
      onPrimary: const Color(0xFF032420),
      secondary: AquaColors.cyan,
      onSecondary: const Color(0xFF04202E),
      surface: AquaColors.surfaceDark,
      onSurface: const Color(0xFFE3F2F7),
      onSurfaceVariant: const Color(0xFF94B4C4),
      surfaceContainerHighest: AquaColors.surfaceDark2,
      surfaceContainerHigh: AquaColors.surfaceDark2,
      surfaceContainer: AquaColors.surfaceDark,
      surfaceContainerLow: AquaColors.surfaceDark,
      outline: AquaColors.borderDark,
      outlineVariant: AquaColors.borderDark,
      error: AquaColors.critical,
    );
    return _base(scheme, AquaColors.canvasDark, const StatusColors(
      healthy: AquaColors.healthy,
      warning: AquaColors.warning,
      critical: AquaColors.critical,
      unknown: AquaColors.unknown,
      aiActive: AquaColors.teal,
      border: Color(0x991E3A52),
      surface2: AquaColors.surfaceDark2,
    ));
  }

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: AquaColors.teal,
      brightness: Brightness.light,
    ).copyWith(
      primary: AquaColors.tealDark,
      secondary: const Color(0xFF0284C7),
      surface: AquaColors.surfaceLight,
      onSurface: const Color(0xFF0B2533),
      onSurfaceVariant: const Color(0xFF4A6878),
      surfaceContainerHighest: const Color(0xFFE2F1F4),
      surfaceContainerHigh: const Color(0xFFE8F4F6),
      surfaceContainer: AquaColors.surfaceLight,
      surfaceContainerLow: AquaColors.surfaceLight,
      outline: AquaColors.borderLight,
      outlineVariant: AquaColors.borderLight,
      error: AquaColors.critical,
    );
    return _base(scheme, AquaColors.canvasLight, const StatusColors(
      healthy: Color(0xFF16A34A),
      warning: Color(0xFFD97706),
      critical: Color(0xFFDC2626),
      unknown: AquaColors.unknown,
      aiActive: AquaColors.tealDark,
      border: AquaColors.borderLight,
      surface2: Color(0xFFE6F3F6),
    ));
  }

  static ThemeData _base(ColorScheme scheme, Color canvas, StatusColors status) {
    final base = ThemeData(useMaterial3: true, colorScheme: scheme, brightness: scheme.brightness);
    final text = base.textTheme.apply(bodyColor: scheme.onSurface, displayColor: scheme.onSurface);
    return base.copyWith(
      scaffoldBackgroundColor: canvas,
      canvasColor: canvas,
      textTheme: text.copyWith(
        titleLarge: text.titleLarge?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.2),
        titleMedium: text.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        labelLarge: text.labelLarge?.copyWith(fontWeight: FontWeight.w600),
      ),
      extensions: [status],
      appBarTheme: AppBarTheme(
        backgroundColor: canvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        foregroundColor: scheme.onSurface,
      ),
      cardTheme: CardThemeData(
        color: scheme.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: BorderSide(color: status.border)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surface,
        indicatorColor: scheme.primary.withValues(alpha: 0.18),
        surfaceTintColor: Colors.transparent,
        height: 68,
        labelTextStyle: WidgetStatePropertyAll(text.labelSmall?.copyWith(fontWeight: FontWeight.w600)),
      ),
      chipTheme: base.chipTheme.copyWith(
        side: BorderSide(color: status.border),
        backgroundColor: status.surface2,
        selectedColor: scheme.primary.withValues(alpha: 0.22),
        labelStyle: text.labelMedium,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      ),
      dialogTheme: DialogThemeData(backgroundColor: scheme.surface, surfaceTintColor: Colors.transparent),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: status.surface2,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: status.border)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: status.border)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: scheme.primary, width: 1.5)),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          visualDensity: VisualDensity.compact,
          side: WidgetStatePropertyAll(BorderSide(color: status.border)),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          side: BorderSide(color: status.border),
        ),
      ),
      dividerTheme: DividerThemeData(color: status.border, space: 1),
      snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
    );
  }
}
