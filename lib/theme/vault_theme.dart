import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// VaultOS Design System Tokens by NdroidHub Studio (ndroidhub@tuta.io).
/// Style: High-Contrast Neo-Brutalist Swiss Tactile Bento UI.
class VaultColors {
  VaultColors._();

  // Core Brand Palette
  static const Color electricLemon = Color(0xFFFCEF70);
  static const Color warmButter = Color(0xFFFEF7B3);
  static const Color obsidian = Color(0xFF0E0E0E);
  static const Color obsidianCard = Color(0xFF1A1A1A);
  static const Color obsidianElevated = Color(0xFF242424);
  static const Color mist = Color(0xFFD9D9D9);
  static const Color pure = Color(0xFFFFFFFF);

  // Neutral & Semantic Tokens
  static const Color lightBorder = Color(0xFF0E0E0E);
  static const Color darkBorder = Color(0xFF2E2E2E);
  static const Color mutedLight = Color(0xFF5A5A5A);
  static const Color mutedDark = Color(0xFFA0A0A0);
  static const Color lightChip = Color(0xFFEDEDED);
  static const Color emerald = Color(0xFF10B981);
  static const Color crimson = Color(0xFFEF4444);
  static const Color amber = Color(0xFFF59E0B);
}

/// Extension for quick semantic color lookups based on Brightness.
extension VaultColorSchemeExt on BuildContext {
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  Color get vaultBg => isDarkMode ? VaultColors.obsidian : VaultColors.mist;
  Color get vaultCard => isDarkMode ? VaultColors.obsidianCard : VaultColors.pure;
  Color get vaultCardAlt =>
      isDarkMode ? VaultColors.obsidianElevated : VaultColors.warmButter;
  Color get vaultText => isDarkMode ? VaultColors.pure : VaultColors.obsidian;
  Color get vaultMuted =>
      isDarkMode ? VaultColors.mutedDark : VaultColors.mutedLight;
  Color get vaultBorder =>
      isDarkMode ? VaultColors.darkBorder : VaultColors.obsidian;
}

/// Theme controller for live Light/Dark mode switching across all 50 screens.
class VaultThemeController extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;
  bool get isDark => _themeMode == ThemeMode.dark;

  void setThemeMode(ThemeMode mode) {
    if (_themeMode != mode) {
      _themeMode = mode;
      notifyListeners();
    }
  }

  void toggle() {
    setThemeMode(isDark ? ThemeMode.light : ThemeMode.dark);
  }
}

/// InheritedNotifier providing [VaultThemeController] down the widget tree.
class VaultThemeScope extends InheritedNotifier<VaultThemeController> {
  const VaultThemeScope({
    super.key,
    required VaultThemeController controller,
    required super.child,
  }) : super(notifier: controller);

  static VaultThemeController of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<VaultThemeScope>();
    assert(scope != null, 'VaultThemeScope not found in widget tree.');
    return scope!.notifier!;
  }
}

/// Builds Light and Dark [ThemeData] enforcing Plus Jakarta Sans + Inter.
class VaultTheme {
  VaultTheme._();

  static TextTheme _buildTextTheme(Color primaryColor, Color mutedColor) {
    final baseInter = GoogleFonts.interTextTheme();
    return baseInter.copyWith(
      displayLarge: GoogleFonts.plusJakartaSans(
        fontSize: 36,
        fontWeight: FontWeight.w800,
        letterSpacing: -1.2,
        height: 1.05,
        color: primaryColor,
      ),
      displayMedium: GoogleFonts.plusJakartaSans(
        fontSize: 28,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.8,
        height: 1.1,
        color: primaryColor,
      ),
      headlineMedium: GoogleFonts.plusJakartaSans(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        height: 1.15,
        color: primaryColor,
      ),
      titleLarge: GoogleFonts.plusJakartaSans(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        color: primaryColor,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: primaryColor,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 1.45,
        color: primaryColor,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 1.4,
        color: mutedColor,
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.2,
        color: primaryColor,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.4,
        color: mutedColor,
      ),
    );
  }

  static ThemeData get lightTheme {
    final textTheme =
        _buildTextTheme(VaultColors.obsidian, VaultColors.mutedLight);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: VaultColors.mist,
      colorScheme: const ColorScheme.light(
        primary: VaultColors.electricLemon,
        onPrimary: VaultColors.obsidian,
        secondary: VaultColors.warmButter,
        onSecondary: VaultColors.obsidian,
        surface: VaultColors.pure,
        onSurface: VaultColors.obsidian,
        error: VaultColors.crimson,
      ),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: VaultColors.mist,
        foregroundColor: VaultColors.obsidian,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
    );
  }

  static ThemeData get darkTheme {
    final textTheme =
        _buildTextTheme(VaultColors.pure, VaultColors.mutedDark);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: VaultColors.obsidian,
      colorScheme: const ColorScheme.dark(
        primary: VaultColors.electricLemon,
        onPrimary: VaultColors.obsidian,
        secondary: VaultColors.warmButter,
        onSecondary: VaultColors.obsidian,
        surface: VaultColors.obsidianCard,
        onSurface: VaultColors.pure,
        error: VaultColors.crimson,
      ),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: VaultColors.obsidian,
        foregroundColor: VaultColors.pure,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
    );
  }
}
