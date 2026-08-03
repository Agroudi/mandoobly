import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'forest_tokens.dart';

export 'forest_tokens.dart';

/// The **Forest Modern** Material 3 theme.
///
/// Light is the primary theme; [dark] is scaffolded against the same token set
/// so the app can adopt it without touching call sites.
abstract final class ForestTheme {
  /// Hanken Grotesk is the typeface used throughout the Figma file.
  ///
  /// The bundled file is a variable font, so the weight is driven through the
  /// `wght` axis; [FontWeight] is still set so that fallback fonts and
  /// synthetic bolding behave sensibly if the asset is ever unavailable.
  static TextStyle _font(
    double size,
    FontWeight weight, {
    required double height,
    double letterSpacing = 0,
    Color color = ForestColors.textPrimary,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: weight,
      fontVariations: [FontVariation('wght', weight.value.toDouble())],
      // Figma exports line height in px; Flutter wants a multiplier.
      height: height / size,
      letterSpacing: letterSpacing,
      color: color,
    );
  }

  /// The bundled family name, declared in `pubspec.yaml`.
  static const fontFamily = 'HankenGrotesk';

  static TextTheme _textTheme(Color primary, Color secondary) {
    return TextTheme(
      // Display / headline — onboarding and hero copy
      displayLarge: _font(32, FontWeight.w700,
          height: 40, letterSpacing: -0.64, color: primary),
      displayMedium: _font(28, FontWeight.w700, height: 36, color: primary),
      headlineLarge: _font(24, FontWeight.w700,
          height: 32, letterSpacing: -0.6, color: primary),
      headlineMedium: _font(24, FontWeight.w600,
          height: 32, letterSpacing: -0.24, color: primary),
      // Section headings — "Browse Categories", "Featured Deals"
      headlineSmall: _font(20, FontWeight.w600, height: 28, color: primary),
      titleLarge: _font(18, FontWeight.w600, height: 28, color: primary),
      titleMedium: _font(16, FontWeight.w600, height: 24, color: primary),
      titleSmall: _font(14, FontWeight.w700, height: 20, color: primary),
      // Body
      bodyLarge: _font(16, FontWeight.w400, height: 24, color: primary),
      bodyMedium: _font(14, FontWeight.w400, height: 20, color: secondary),
      bodySmall: _font(12, FontWeight.w400,
          height: 16, letterSpacing: 0.24, color: secondary),
      // Labels
      labelLarge: _font(16, FontWeight.w600, height: 24, color: primary),
      labelMedium: _font(12, FontWeight.w600, height: 16, color: secondary),
      // Micro — uppercase eyebrow labels such as "ESTATE" / "EXCLUSIVE OFFER"
      labelSmall: _font(10, FontWeight.w700,
          height: 15, letterSpacing: 0.5, color: ForestColors.forestMid),
    );
  }

  static ThemeData get light {
    final text = _textTheme(ForestColors.textPrimary, ForestColors.textSecondary);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: ForestColors.background,
      canvasColor: ForestColors.background,
      splashFactory: InkSparkle.splashFactory,
      fontFamily: fontFamily,
      textTheme: text,
      colorScheme: const ColorScheme.light(
        primary: ForestColors.primary,
        onPrimary: Colors.white,
        primaryContainer: ForestColors.forestAccent,
        onPrimaryContainer: ForestColors.mint,
        secondary: ForestColors.forestMid,
        onSecondary: Colors.white,
        secondaryContainer: ForestColors.mint,
        onSecondaryContainer: ForestColors.primary,
        tertiary: ForestColors.gold,
        onTertiary: Colors.white,
        surface: ForestColors.background,
        onSurface: ForestColors.textPrimary,
        surfaceContainerLowest: ForestColors.cardWhite,
        surfaceContainerLow: ForestColors.surfaceMuted,
        surfaceContainer: ForestColors.surfaceBanner,
        surfaceContainerHigh: ForestColors.surfaceTile,
        onSurfaceVariant: ForestColors.textSecondary,
        outline: ForestColors.border,
        outlineVariant: ForestColors.borderFaint,
        error: ForestColors.danger,
        onError: Colors.white,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: ForestColors.background.withValues(alpha: 0.8),
        surfaceTintColor: Colors.transparent,
        foregroundColor: ForestColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: text.headlineSmall,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      cardTheme: CardThemeData(
        color: ForestColors.cardWhite,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: ForestRadii.brCard,
          side: const BorderSide(color: ForestColors.borderHairline),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: ForestColors.borderSubtle,
        thickness: 1,
        space: 1,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: ForestColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(56),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          textStyle: text.labelLarge,
          shape: const StadiumBorder(),
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: ForestColors.primary,
          minimumSize: const Size.fromHeight(56),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          textStyle: text.labelLarge,
          side: const BorderSide(color: ForestColors.border),
          shape: const StadiumBorder(),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: ForestColors.forestMid,
          textStyle: text.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          minimumSize: const Size(0, ForestA11y.minTapTarget),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ForestColors.surfaceMuted,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
        hintStyle: text.bodyLarge?.copyWith(
          color: ForestColors.textSecondary.withValues(alpha: 0.6),
        ),
        labelStyle: text.bodyMedium,
        border: OutlineInputBorder(
          borderRadius: ForestRadii.brInput,
          borderSide: const BorderSide(color: ForestColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: ForestRadii.brInput,
          borderSide: const BorderSide(color: ForestColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: ForestRadii.brInput,
          borderSide: const BorderSide(color: ForestColors.forestAccent, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: ForestRadii.brInput,
          borderSide: const BorderSide(color: ForestColors.danger),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: ForestRadii.brInput,
          borderSide: const BorderSide(color: ForestColors.danger, width: 2),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: ForestColors.surfaceBanner,
        selectedColor: ForestColors.primary,
        labelStyle: text.labelMedium!,
        side: BorderSide.none,
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: ForestColors.cardWhite,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: ForestRadii.brSheetTop),
        showDragHandle: true,
        dragHandleColor: ForestColors.border,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? Colors.white
              : ForestColors.cardWhite,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? ForestColors.forestAccent
              : ForestColors.surfaceTile,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? Colors.transparent
              : ForestColors.border,
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? ForestColors.forestAccent
              : Colors.transparent,
        ),
        checkColor: const WidgetStatePropertyAll(Colors.white),
        side: const BorderSide(color: ForestColors.border, width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ForestRadii.small),
        ),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? ForestColors.forestAccent
              : ForestColors.border,
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: ForestColors.forestAccent,
        linearTrackColor: ForestColors.surfaceTile,
        circularTrackColor: ForestColors.surfaceTile,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: ForestColors.primary,
        contentTextStyle: text.bodyMedium?.copyWith(color: Colors.white),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ForestRadii.banner),
        ),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: ForestColors.textSecondary,
        titleTextStyle: text.bodyLarge,
        subtitleTextStyle: text.bodySmall,
        minVerticalPadding: 12,
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
      splashColor: ForestColors.mint.withValues(alpha: 0.25),
      highlightColor: ForestColors.mint.withValues(alpha: 0.12),
    );
  }

  /// Dark theme — scaffolded per the specification, sharing the token ramp.
  static ThemeData get dark {
    final text = _textTheme(Colors.white, ForestColors.mint);
    final base = light;

    return base.copyWith(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: ForestColors.primary,
      canvasColor: ForestColors.primary,
      textTheme: text,
      colorScheme: const ColorScheme.dark(
        primary: ForestColors.mint,
        onPrimary: ForestColors.primary,
        primaryContainer: ForestColors.forestAccent,
        onPrimaryContainer: Colors.white,
        secondary: ForestColors.forestPale,
        onSecondary: ForestColors.primary,
        tertiary: ForestColors.gold,
        surface: ForestColors.primary,
        onSurface: Colors.white,
        surfaceContainerLowest: Color(0xFF001512),
        surfaceContainerLow: ForestColors.forestAccent,
        surfaceContainer: ForestColors.forestAccent,
        surfaceContainerHigh: ForestColors.forestSoft,
        onSurfaceVariant: ForestColors.mint,
        outline: ForestColors.forestSoft,
        error: ForestColors.danger,
      ),
      appBarTheme: base.appBarTheme.copyWith(
        backgroundColor: ForestColors.primary.withValues(alpha: 0.8),
        foregroundColor: Colors.white,
        titleTextStyle: text.headlineSmall,
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      cardTheme: base.cardTheme.copyWith(color: ForestColors.forestAccent),
      inputDecorationTheme: base.inputDecorationTheme.copyWith(
        fillColor: ForestColors.forestAccent,
        hintStyle: text.bodyLarge?.copyWith(
          color: ForestColors.mint.withValues(alpha: 0.6),
        ),
      ),
      bottomSheetTheme: base.bottomSheetTheme.copyWith(
        backgroundColor: ForestColors.forestAccent,
      ),
    );
  }
}
