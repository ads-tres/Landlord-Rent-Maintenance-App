import 'package:flutter/material.dart';

/// Kiray's look: white pages, ink text, one blue for the main action, and orange only
/// for money that is owed. Green means paid or done.
class AppTheme {
  const AppTheme._();

  static const ink = Color(0xFF17171F);
  static const slate = Color(0xFF5E5E6B);
  static const fog = Color(0xFFF5F6F9);
  static const line = Color(0xFFE6E6EC);

  /// Outline of something that can be picked but isn't.
  static const edge = Color(0xFFC9C9D2);
  static const fieldEdge = Color(0xFF8B8B98);

  static const blue = Color(0xFF1B55F0);
  static const sky = Color(0xFFD3E4FF);
  static const skyInk = Color(0xFF123A9E);
  static const track = Color(0xFFE3EBFD);

  static const orange = Color(0xFFE8733C);
  static const peach = Color(0xFFFFEDE3);

  /// Orange dark enough to read as text on white.
  static const owing = Color(0xFFB53D0A);

  static const green = Color(0xFF0A7150);
  static const mint = Color(0xFFE1F5EC);

  static const radius = 16.0;

  /// Space between the page and the screen edge.
  static const edgeSpace = 20.0;

  /// Latin letters and numbers use Figtree; Ge'ez script falls back to Noto Sans Ethiopic.
  static const _font = 'Figtree';
  static const _fontFallback = ['NotoSansEthiopic'];

  static const _scheme = ColorScheme(
    brightness: Brightness.light,
    primary: blue,
    onPrimary: Colors.white,
    primaryContainer: sky,
    onPrimaryContainer: skyInk,
    secondary: green,
    onSecondary: Colors.white,
    secondaryContainer: mint,
    onSecondaryContainer: Color(0xFF0B5A41),
    // Notices: something to do, but not an emergency.
    tertiary: skyInk,
    onTertiary: Colors.white,
    tertiaryContainer: Color(0xFFEAF1FF),
    onTertiaryContainer: skyInk,
    error: owing,
    onError: Colors.white,
    errorContainer: peach,
    onErrorContainer: Color(0xFF8F2F06),
    surface: Colors.white,
    onSurface: ink,
    onSurfaceVariant: slate,
    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: Colors.white,
    surfaceContainer: Colors.white,
    surfaceContainerHigh: Colors.white,
    surfaceContainerHighest: fog,
    outline: slate,
    outlineVariant: line,
    inverseSurface: ink,
    onInverseSurface: Colors.white,
    inversePrimary: sky,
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
      borderRadius: BorderRadius.circular(12),
    );
    final buttonText = text.labelLarge;

    return base.copyWith(
      scaffoldBackgroundColor: Colors.white,
      textTheme: text,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        toolbarHeight: 64,
        titleTextStyle: text.titleSmall?.copyWith(fontSize: 18),
      ),
      // Back and close sit in a round outline, as on the design's full-screen pages.
      actionIconTheme: ActionIconThemeData(
        backButtonIconBuilder: (_) => const RoundIcon(Icons.chevron_left),
        closeButtonIconBuilder: (_) => const RoundIcon(Icons.close),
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
        iconColor: slate,
        leadingAndTrailingTextStyle: text.titleSmall,
        titleTextStyle: text.titleSmall,
        subtitleTextStyle: text.bodyMedium?.copyWith(color: slate),
      ),
      dividerTheme: const DividerThemeData(color: line, thickness: 1),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: _field(fieldEdge),
        enabledBorder: _field(fieldEdge),
        focusedBorder: _field(ink, 2),
        errorBorder: _field(_scheme.error),
        focusedErrorBorder: _field(_scheme.error, 2),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          disabledBackgroundColor: line,
          disabledForegroundColor: slate,
          shape: button,
          textStyle: buttonText,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, 48),
          backgroundColor: Colors.white,
          foregroundColor: ink,
          side: const BorderSide(color: ink),
          shape: button,
          textStyle: buttonText,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(shape: button, textStyle: buttonText),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: blue,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        extendedTextStyle: buttonText,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: Colors.white,
        selectedColor: fog,
        showCheckmark: false,
        side: WidgetStateBorderSide.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? const BorderSide(color: ink, width: 2)
              : const BorderSide(color: edge),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        labelStyle: text.labelLarge?.copyWith(fontSize: 15),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? ink : Colors.white,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? Colors.white : ink,
          ),
          side: const WidgetStatePropertyAll(BorderSide(color: edge)),
          shape: WidgetStatePropertyAll(button),
          textStyle: WidgetStatePropertyAll(buttonText),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        elevation: 0,
        height: 72,
        indicatorColor: Colors.transparent,
        iconTheme: WidgetStateProperty.resolveWith(
          (s) => IconThemeData(
            size: 24,
            color: s.contains(WidgetState.selected) ? blue : slate,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (s) => text.labelMedium?.copyWith(
            fontSize: 12,
            height: 16 / 12,
            color: s.contains(WidgetState.selected) ? blue : slate,
            fontWeight: s.contains(WidgetState.selected)
                ? FontWeight.w600
                : FontWeight.w500,
          ),
        ),
      ),
      searchBarTheme: SearchBarThemeData(
        backgroundColor: const WidgetStatePropertyAll(Colors.white),
        elevation: const WidgetStatePropertyAll(0),
        side: const WidgetStatePropertyAll(BorderSide(color: line)),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        ),
        hintStyle: WidgetStatePropertyAll(
          text.bodyLarge?.copyWith(color: slate),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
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
        color: blue,
        linearTrackColor: track,
      ),
    );
  }

  static OutlineInputBorder _field(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: color, width: width),
      );

  static TextTheme _text(TextTheme t) {
    TextStyle style(
      TextStyle? s,
      double size,
      double line, [
      FontWeight weight = FontWeight.w400,
      double tight = 0,
    ]) => (s ?? const TextStyle()).copyWith(
      fontSize: size,
      height: line / size,
      fontWeight: weight,
      letterSpacing: size * tight,
    );
    const semi = FontWeight.w600;
    return t
        .copyWith(
          headlineLarge: style(t.headlineLarge, 38, 44, semi, -.03),
          headlineMedium: style(t.headlineMedium, 28, 34, semi, -.02),
          headlineSmall: style(t.headlineSmall, 24, 30, semi, -.02),
          titleLarge: style(t.titleLarge, 22, 28, semi, -.01),
          titleMedium: style(t.titleMedium, 20, 26, semi, -.01),
          titleSmall: style(t.titleSmall, 16, 20, semi),
          labelLarge: style(t.labelLarge, 16, 20, semi),
          labelMedium: style(t.labelMedium, 14, 18, FontWeight.w500),
          labelSmall: style(t.labelSmall, 12, 16, FontWeight.w500),
          bodyLarge: style(t.bodyLarge, 16, 22),
          bodyMedium: style(t.bodyMedium, 15, 20),
          bodySmall: style(t.bodySmall, 14, 18),
        )
        .apply(bodyColor: ink, displayColor: ink);
  }
}

/// An icon in a white circle with a thin outline.
class RoundIcon extends StatelessWidget {
  const RoundIcon(this.icon, {super.key});

  final IconData icon;

  @override
  Widget build(BuildContext context) => Container(
    width: 40,
    height: 40,
    decoration: BoxDecoration(
      color: Colors.white,
      shape: BoxShape.circle,
      border: Border.all(color: AppTheme.line),
    ),
    child: Icon(icon, size: 24, color: AppTheme.ink),
  );
}
