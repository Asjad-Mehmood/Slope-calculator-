// The look: the SurveyX Digital dark teal and high-visibility yellow, as in Excel to KML, light and dark, Inter for text and JetBrains Mono
// for staff readings. Both fonts ship inside the app, so it looks the same offline.
import 'package:flutter/material.dart';

import '../brand.dart';

/// Colours the Material scheme has no name for.
@immutable
class SlopeColors extends ThemeExtension<SlopeColors> {
  const SlopeColors({
    required this.background,
    required this.card,
    required this.cardSoft,
    required this.line,
    required this.ink,
    required this.muted,
    required this.accent,
    required this.onAccent,
    required this.rise,
    required this.fall,
    required this.heroStart,
    required this.heroEnd,
  });

  final Color background;
  final Color card;

  /// Input tiles and table stripes
  final Color cardSoft;
  final Color line;
  final Color ink;
  final Color muted;

  /// Survey gold: step numbers, the selected interval, the slope line
  final Color accent;
  final Color onAccent;

  /// Rising and falling values
  final Color rise;
  final Color fall;

  /// The slope % card
  final Color heroStart;
  final Color heroEnd;

  static const light = SlopeColors(
    background: Color(0xFFF1F5F9),
    card: Color(0xFFFFFFFF),
    cardSoft: Color(0xFFF8FAFC),
    line: Color(0xFFE2E8F0),
    ink: Color(0xFF0F172A),
    muted: Color(0xFF64748B),
    accent: Color(0xFFF59E0B),
    onAccent: Color(0xFF171802),
    rise: Color(0xFF047857),
    fall: Color(0xFFDC2626),
    heroStart: BrandColors.navy,
    heroEnd: BrandColors.navyLight,
  );

  static const dark = SlopeColors(
    background: Color(0xFF071E26),
    card: Color(0xFF0B2A35),
    cardSoft: Color(0xFF0F3441),
    line: Color(0xFF1F4552),
    ink: Color(0xFFE2E8F0),
    muted: Color(0xFF94A3B8),
    accent: BrandColors.gold,
    onAccent: Color(0xFF171802),
    rise: Color(0xFF34D399),
    fall: Color(0xFFF87171),
    heroStart: Color(0xFF134152),
    heroEnd: BrandColors.navyLight,
  );

  @override
  SlopeColors copyWith() => this;

  @override
  SlopeColors lerp(SlopeColors? other, double t) => t < 0.5 || other == null ? this : other;
}

extension SlopeTheme on BuildContext {
  SlopeColors get colors => Theme.of(this).extension<SlopeColors>()!;
}

const textFont = 'Inter';
const readingFont = 'JetBrainsMono';

/// Numbers that line up in columns
const tabular = [FontFeature.tabularFigures()];

ThemeData buildTheme(Brightness brightness) {
  final c = brightness == Brightness.light ? SlopeColors.light : SlopeColors.dark;
  final scheme = ColorScheme.fromSeed(seedColor: BrandColors.navyLight, brightness: brightness).copyWith(
    primary: brightness == Brightness.light ? BrandColors.navyLight : const Color(0xFF7CC4D6),
    onPrimary: brightness == Brightness.light ? Colors.white : BrandColors.navy,
    secondary: c.accent,
    onSecondary: c.onAccent,
    surface: c.card,
    onSurface: c.ink,
    onSurfaceVariant: c.muted,
    outline: c.line,
    outlineVariant: c.line,
    error: c.fall,
  );

  final base = ThemeData(colorScheme: scheme, useMaterial3: true, fontFamily: textFont, brightness: brightness);
  final text = base.textTheme.apply(bodyColor: c.ink, displayColor: c.ink);
  final radius = BorderRadius.circular(12);

  return base.copyWith(
    scaffoldBackgroundColor: c.background,
    extensions: [c],
    textTheme: text.copyWith(
      headlineSmall: text.headlineSmall?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.3),
      titleLarge: text.titleLarge?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.2),
      titleMedium: text.titleMedium?.copyWith(fontWeight: FontWeight.w600),
      labelLarge: text.labelLarge?.copyWith(fontWeight: FontWeight.w600),
    ),
    dividerTheme: DividerThemeData(color: c.line, space: 1, thickness: 1),
    cardTheme: CardThemeData(
      color: c.card,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: c.line),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: c.cardSoft,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: c.line),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: c.line),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: c.accent, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: c.fall, width: 1.5),
      ),
      labelStyle: TextStyle(color: c.muted, fontWeight: FontWeight.w500),
      floatingLabelStyle: TextStyle(color: c.ink, fontWeight: FontWeight.w600),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(44, 46),
        padding: const EdgeInsets.symmetric(horizontal: 18),
        shape: RoundedRectangleBorder(borderRadius: radius),
        textStyle: const TextStyle(fontFamily: textFont, fontWeight: FontWeight.w600, fontSize: 14.5),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(44, 46),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        foregroundColor: c.ink,
        side: BorderSide(color: c.line),
        shape: RoundedRectangleBorder(borderRadius: radius),
        textStyle: const TextStyle(fontFamily: textFont, fontWeight: FontWeight.w600, fontSize: 14.5),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(style: IconButton.styleFrom(minimumSize: const Size(44, 44))),
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: c.cardSoft,
      selectedColor: c.accent,
      side: BorderSide(color: c.line),
      labelStyle: TextStyle(fontFamily: textFont, fontWeight: FontWeight.w600, color: c.ink),
      secondaryLabelStyle: TextStyle(fontFamily: textFont, fontWeight: FontWeight.w700, color: c.onAccent),
      shape: const StadiumBorder(),
      showCheckmark: false,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: BrandColors.navy,
      contentTextStyle: const TextStyle(fontFamily: textFont, color: Colors.white, fontWeight: FontWeight.w500),
      shape: RoundedRectangleBorder(borderRadius: radius),
    ),
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(color: BrandColors.navy, borderRadius: BorderRadius.circular(8)),
      textStyle: const TextStyle(fontFamily: textFont, color: Colors.white, fontSize: 12.5),
    ),
  );
}
