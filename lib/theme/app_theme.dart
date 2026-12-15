import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Colours from the DanceMate mock.
abstract final class AppColors {
  static const roseLight = Color(0xFFF0657F);
  static const rose = Color(0xFFB8285F);
  static const cream = Color(0xFFFBF6F1);
  static const blush = Color(0xFFFBF1F4);
  static const ink = Color(0xFF2A1A24);

  /// Secondary text. Darker than the mock's grey so it passes WCAG AA on cream.
  static const muted = Color(0xFF6F5D67);
  static const track = Color(0xFFF1E6DF);

  /// Dark enough for text on white.
  static const green = Color(0xFF1B7F55);
  static const mint = Color(0xFF5FE3A8);
  static const gold = Color(0xFFFFC85C);
  static const star = Color(0xFFF5A800);
  static const teal = Color(0xFF5DE6D0);
}

abstract final class AppGradients {
  static const rose = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.roseLight, AppColors.rose],
  );
  static const orange = LinearGradient(
    colors: [Color(0xFFF8B84E), Color(0xFFE27030)],
  );
  static const green = LinearGradient(
    colors: [Color(0xFF8CCB7E), Color(0xFF3A8A5C)],
  );
  static const blue = LinearGradient(
    colors: [Color(0xFF74B8F2), Color(0xFF2C68B8)],
  );
  static const teal = LinearGradient(
    colors: [Color(0xFF4CCABC), Color(0xFF1D7585)],
  );
  static const purple = LinearGradient(
    colors: [Color(0xFFAE86EC), Color(0xFF62399C)],
  );
  static const plum = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF4A2A3F), Color(0xFF1F0F1A)],
  );
}

abstract final class AppSizes {
  static const pagePadding = 20.0;
  static const gap = 14.0;
  static const cardRadius = 24.0;

  /// Smallest allowed tap target, from the senior accessibility baseline.
  static const minTap = 56.0;
}

abstract final class AppTheme {
  /// Fraunces for headings, Plus Jakarta Sans for everything else.
  static ThemeData light() => build(
    heading: (style) => GoogleFonts.fraunces(textStyle: style),
    body: (style) => GoogleFonts.plusJakartaSans(textStyle: style),
  );

  /// The theme with the given fonts applied. Body text never goes below 18.
  static ThemeData build({
    TextStyle Function(TextStyle)? heading,
    TextStyle Function(TextStyle)? body,
  }) {
    TextStyle h(double size) {
      final style = TextStyle(
        fontSize: size,
        height: 1.2,
        fontWeight: FontWeight.w600,
        color: AppColors.ink,
      );
      return heading?.call(style) ?? style;
    }

    TextStyle b(double size, FontWeight weight, [Color color = AppColors.ink]) {
      final style = TextStyle(
        fontSize: size,
        height: 1.35,
        fontWeight: weight,
        color: color,
      );
      return body?.call(style) ?? style;
    }

    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.rose,
        primary: AppColors.rose,
        surface: AppColors.cream,
        onSurface: AppColors.ink,
      ),
      scaffoldBackgroundColor: AppColors.cream,
      textTheme: TextTheme(
        displaySmall: b(36, FontWeight.w800),
        headlineLarge: h(34),
        headlineMedium: h(28),
        headlineSmall: h(24),
        titleMedium: b(20, FontWeight.w700),
        bodyLarge: b(18, FontWeight.w500),
        bodyMedium: b(18, FontWeight.w500, AppColors.muted),
        labelLarge: b(19, FontWeight.w800),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.ink,
        contentTextStyle: b(18, FontWeight.w600, Colors.white),
      ),
    );
  }
}
