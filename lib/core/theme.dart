import 'package:flutter/material.dart';

/// Kiray's look: white cards on a calm background, deep green, a little gold,
/// and red only for money that is late.
class AppTheme {
  const AppTheme._();

  static const forest = Color(0xFF0A3B2C);
  static const green = Color(0xFF0F6E4F);
  static const gold = Color(0xFFD9A94A);
  static const ink = Color(0xFF14211B);
  static const muted = Color(0xFF5E6B65);
  static const line = Color(0xFFE2E8E4);
  static const background = Color(0xFFF4F6F4);

  static const radius = 18.0;

  /// Latin letters and numbers use Inter; Ge'ez script falls back to Noto Sans Ethiopic.
  static const _font = 'Inter';
  static const _fontFallback = ['NotoSansEthiopic'];

  static const _scheme = ColorScheme(
    brightness: Brightness.light,
    primary: green,
    onPrimary: Colors.white,
    primaryContainer: Color(0xFFDFF0E8),
    onPrimaryContainer: Color(0xFF0A5139),
    secondary: forest,
    onSecondary: Colors.white,
    secondaryContainer: Color(0xFFDFF0E8),
    onSecondaryContainer: Color(0xFF0A5139),
    // Notices: something to do, but not an emergency.
    tertiary: Color(0xFF8A5B0C),
    onTertiary: Colors.white,
    tertiaryContainer: Color(0xFFFBF0D9),
    onTertiaryContainer: Color(0xFF6E4807),
    error: Color(0xFFBF3128),
    onError: Colors.white,
    errorContainer: Color(0xFFFCE9E7),
    onErrorContainer: Color(0xFF9C231B),
    surface: background,
    onSurface: ink,
    onSurfaceVariant: muted,
    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: Colors.white,
    surfaceContainer: Colors.white,
    surfaceContainerHigh: Colors.white,
    surfaceContainerHighest: Color(0xFFEAEFEC),
    outline: Color(0xFF65726C),
    outlineVariant: line,
    inverseSurface: ink,
    onInverseSurface: Colors.white,
    inversePrimary: Color(0xFF9FDCC2),
    shadow: Colors.black,
    scrim: Colors.black,
    surfaceTint: Colors.transparent,
  );

  static ThemeData light() {
    final base = ThemeData(
      colorScheme: _scheme,
      useMaterial3: true,
      fontFamily: _font,
      fontFamilyFallback: _fontFallback,
    );
    final text = _text(base.textTheme);
    final button = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
    );
    final buttonText = text.labelLarge;

    return base.copyWith(
      scaffoldBackgroundColor: background,
      textTheme: text,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: text.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        margin: const EdgeInsets.symmetric(vertical: 5),
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
          side: const BorderSide(color: line),
        ),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: muted,
        leadingAndTrailingTextStyle: text.titleSmall,
        titleTextStyle: text.titleSmall,
        subtitleTextStyle: text.bodyMedium?.copyWith(color: muted),
      ),
      dividerTheme: const DividerThemeData(color: line, thickness: 1),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: _field(const Color(0xFFCBD4CF)),
        enabledBorder: _field(const Color(0xFFCBD4CF)),
        focusedBorder: _field(green, 2),
        errorBorder: _field(_scheme.error),
        focusedErrorBorder: _field(_scheme.error, 2),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          shape: button,
          textStyle: buttonText,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, 48),
          backgroundColor: Colors.white,
          side: const BorderSide(color: Color(0xFFCBD4CF)),
          shape: button,
          textStyle: buttonText,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(shape: button, textStyle: buttonText),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: green,
        foregroundColor: Colors.white,
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        extendedTextStyle: buttonText,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: Colors.white,
        selectedColor: forest,
        showCheckmark: false,
        side: const BorderSide(color: line),
        shape: const StadiumBorder(),
        labelStyle: text.labelLarge?.copyWith(
          color: WidgetStateColor.resolveWith(
            (s) => s.contains(WidgetState.selected) ? Colors.white : ink,
          ),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          side: const WidgetStatePropertyAll(
            BorderSide(color: Color(0xFFCBD4CF)),
          ),
          textStyle: WidgetStatePropertyAll(buttonText),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        elevation: 0,
        indicatorColor: _scheme.primaryContainer,
        iconTheme: WidgetStateProperty.resolveWith(
          (s) => IconThemeData(
            size: 24,
            color: s.contains(WidgetState.selected) ? green : muted,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (s) => text.labelMedium?.copyWith(
            color: s.contains(WidgetState.selected) ? green : muted,
            fontWeight: s.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w400,
          ),
        ),
      ),
      searchBarTheme: SearchBarThemeData(
        backgroundColor: const WidgetStatePropertyAll(Colors.white),
        elevation: const WidgetStatePropertyAll(0),
        side: const WidgetStatePropertyAll(BorderSide(color: line)),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        hintStyle: WidgetStatePropertyAll(
          text.bodyLarge?.copyWith(color: muted),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: background,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: Colors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: ink,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: green,
        linearTrackColor: line,
      ),
    );
  }

  static OutlineInputBorder _field(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: color, width: width),
      );

  static TextTheme _text(TextTheme t) {
    TextStyle? bold(TextStyle? s, [FontWeight w = FontWeight.w700]) =>
        s?.copyWith(fontWeight: w, letterSpacing: 0);
    return t
        .copyWith(
          headlineLarge: bold(t.headlineLarge),
          headlineMedium: bold(t.headlineMedium),
          headlineSmall: bold(t.headlineSmall)?.copyWith(fontSize: 22),
          titleLarge: bold(t.titleLarge)?.copyWith(fontSize: 20),
          titleMedium: bold(t.titleMedium),
          titleSmall: bold(
            t.titleSmall,
            FontWeight.w600,
          )?.copyWith(fontSize: 15.5, height: 1.35),
          labelLarge: bold(t.labelLarge, FontWeight.w600),
          bodyLarge: t.bodyLarge?.copyWith(letterSpacing: 0),
          bodyMedium: t.bodyMedium?.copyWith(letterSpacing: 0),
          bodySmall: t.bodySmall?.copyWith(letterSpacing: 0),
        )
        .apply(bodyColor: ink, displayColor: ink);
  }
}
