import 'package:material_ui/material_ui.dart';

/// CompareX modern theme using black, gold, and light backgrounds.
abstract final class AppTheme {
  static const Color obsidianBlack = Color(0xFF111111);
  static const Color charcoal = Color(0xFF1E1E1E);
  static const Color gold = Color(0xFFD4AF37);
  static const Color softGold = Color(0xFFF6EED4);
  static const Color lightBackground = Color(0xFFFAF9F6);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color subtleBorder = Color(0xFFE7E3D8);
  static const Color mutedText = Color(0xFF5C5C5C);

  static const BorderRadius _cardRadius = BorderRadius.all(Radius.circular(20));

  static TextTheme _buildTextTheme(Color primaryColor, Color secondaryColor) {
    return TextTheme(
      headlineMedium: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
        height: 1.25,
        color: primaryColor,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        height: 1.3,
        color: primaryColor,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.35,
        color: primaryColor,
      ),
      bodyLarge: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: primaryColor,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.45,
        color: secondaryColor,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
        color: primaryColor,
      ),
    );
  }

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: const ColorScheme.light(
          primary: obsidianBlack,
          onPrimary: Colors.white,
          primaryContainer: softGold,
          onPrimaryContainer: obsidianBlack,
          secondary: gold,
          onSecondary: obsidianBlack,
          secondaryContainer: softGold,
          onSecondaryContainer: obsidianBlack,
          surface: cardSurface,
          onSurface: obsidianBlack,
          outline: subtleBorder,
        ),
        scaffoldBackgroundColor: lightBackground,
        textTheme: _buildTextTheme(obsidianBlack, mutedText),
        iconTheme: const IconThemeData(color: obsidianBlack, size: 22),
        appBarTheme: const AppBarTheme(
          backgroundColor: lightBackground,
          foregroundColor: obsidianBlack,
          elevation: 0,
          centerTitle: false,
        ),
        cardTheme: const CardThemeData(
          color: cardSurface,
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: _cardRadius,
            side: BorderSide(color: subtleBorder, width: 1),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: obsidianBlack,
            foregroundColor: gold,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: cardSurface,
          indicatorColor: softGold,
          elevation: 0,
          iconTheme: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const IconThemeData(color: obsidianBlack, size: 24);
            }
            return const IconThemeData(color: mutedText, size: 22);
          }),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: obsidianBlack,
              );
            }
            return const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: mutedText,
            );
          }),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: cardSurface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: subtleBorder),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: subtleBorder),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: gold, width: 1.5),
          ),
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          primary: gold,
          onPrimary: obsidianBlack,
          primaryContainer: charcoal,
          onPrimaryContainer: gold,
          secondary: gold,
          onSecondary: obsidianBlack,
          surface: charcoal,
          onSurface: Colors.white,
          outline: Color(0xFF2E2E2E),
        ),
        scaffoldBackgroundColor: obsidianBlack,
        textTheme: _buildTextTheme(Colors.white, const Color(0xFFB8B8B8)),
        iconTheme: const IconThemeData(color: gold, size: 22),
        cardTheme: const CardThemeData(
          color: charcoal,
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: _cardRadius,
            side: BorderSide(color: Color(0xFF2E2E2E), width: 1),
          ),
        ),
      );
}
