import 'package:flutter/material.dart';

class BlueprintPalette extends ThemeExtension<BlueprintPalette> {
  const BlueprintPalette({
    required this.canvas,
    required this.surface,
    required this.cobaltSoft,
    required this.cobalt,
    required this.onCobalt,
    required this.ink,
    required this.inkMuted,
    required this.border,
    required this.income,
    required this.expense,
  });

  final Color canvas;
  final Color surface;
  final Color cobaltSoft;
  final Color cobalt;
  final Color onCobalt;
  final Color ink;
  final Color inkMuted;
  final Color border;
  final Color income;
  final Color expense;

  static const light = BlueprintPalette(
    canvas: Color(0xFFF3F6FA),
    surface: Color(0xFFFFFFFF),
    cobaltSoft: Color(0xFFE7EEFC),
    cobalt: Color(0xFF2457D6),
    onCobalt: Color(0xFFFFFFFF),
    ink: Color(0xFF0F1C2E),
    inkMuted: Color(0xFF52627A),
    border: Color(0xFFD5DFEE),
    income: Color(0xFF15803D),
    expense: Color(0xFFC23B3B),
  );

  static const dark = BlueprintPalette(
    canvas: Color(0xFF0B1220),
    surface: Color(0xFF131E33),
    cobaltSoft: Color(0xFF1C2D4D),
    cobalt: Color(0xFF5B8BFF),
    onCobalt: Color(0xFF08101E),
    ink: Color(0xFFEEF3FA),
    inkMuted: Color(0xFF96A7C2),
    border: Color(0xFF253554),
    income: Color(0xFF4ADE80),
    expense: Color(0xFFF87171),
  );

  @override
  BlueprintPalette copyWith({
    Color? canvas,
    Color? surface,
    Color? cobaltSoft,
    Color? cobalt,
    Color? onCobalt,
    Color? ink,
    Color? inkMuted,
    Color? border,
    Color? income,
    Color? expense,
  }) {
    return BlueprintPalette(
      canvas: canvas ?? this.canvas,
      surface: surface ?? this.surface,
      cobaltSoft: cobaltSoft ?? this.cobaltSoft,
      cobalt: cobalt ?? this.cobalt,
      onCobalt: onCobalt ?? this.onCobalt,
      ink: ink ?? this.ink,
      inkMuted: inkMuted ?? this.inkMuted,
      border: border ?? this.border,
      income: income ?? this.income,
      expense: expense ?? this.expense,
    );
  }

  @override
  BlueprintPalette lerp(ThemeExtension<BlueprintPalette>? other, double t) {
    if (other is! BlueprintPalette) return this;
    return BlueprintPalette(
      canvas: Color.lerp(canvas, other.canvas, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      cobaltSoft: Color.lerp(cobaltSoft, other.cobaltSoft, t)!,
      cobalt: Color.lerp(cobalt, other.cobalt, t)!,
      onCobalt: Color.lerp(onCobalt, other.onCobalt, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      inkMuted: Color.lerp(inkMuted, other.inkMuted, t)!,
      border: Color.lerp(border, other.border, t)!,
      income: Color.lerp(income, other.income, t)!,
      expense: Color.lerp(expense, other.expense, t)!,
    );
  }
}

class BlueprintTheme {
  static const String sansFont = 'DMSans';
  static const String monoFont = 'FiraCode';

  static TextStyle mono({
    required Color color,
    double size = 13,
    FontWeight weight = FontWeight.w500,
  }) {
    return TextStyle(
      fontFamily: monoFont,
      color: color,
      fontSize: size,
      fontWeight: weight,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }

  static ThemeData light() => _build(Brightness.light, BlueprintPalette.light);

  static ThemeData dark() => _build(Brightness.dark, BlueprintPalette.dark);

  static ThemeData _build(Brightness brightness, BlueprintPalette palette) {
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: sansFont,
      scaffoldBackgroundColor: palette.canvas,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: palette.cobalt,
        onPrimary: palette.onCobalt,
        secondary: palette.ink,
        onSecondary: palette.surface,
        error: palette.expense,
        onError: Colors.white,
        surface: palette.surface,
        onSurface: palette.ink,
        outline: palette.border,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: palette.canvas,
        foregroundColor: palette.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        color: palette.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: palette.border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: palette.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: palette.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: palette.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: palette.cobalt, width: 1.5),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: palette.ink,
        contentTextStyle: TextStyle(
          fontFamily: sansFont,
          color: palette.canvas,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        actionTextColor: palette.cobalt,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      extensions: [palette],
    );
  }
}

extension BlueprintThemeExt on BuildContext {
  BlueprintPalette get blueprint => Theme.of(this).extension<BlueprintPalette>()!;
}
