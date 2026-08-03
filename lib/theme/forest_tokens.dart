import 'package:flutter/material.dart';

/// Design tokens for the **Forest Modern** design system.
///
/// Every value here was extracted from the `mandooblyapp` Figma file
/// (`r1T4RiNK3awHmx1SGAjmF8`) rather than hand-authored, so the token names
/// follow the written specification while the values match what was drawn.
abstract final class ForestColors {
  // Core forest ramp
  static const primary = Color(0xFF001E1B); // Primary Deep Forest
  static const forestAccent = Color(0xFF003531); // Forest Accent
  static const forestMid = Color(0xFF326761); // Mid forest — labels, links
  static const forestSoft = Color(0xFF386D67); // Soft forest — gradient tail
  static const forestPale = Color(0xFF6BA099);
  static const navActive = Color(0xFF719E99); // Active nav pill content

  // Mint family
  static const mint = Color(0xFFB6EDE5); // Mint Highlight
  static const mintPill = Color(0xFFBDECE5); // Soft Mint Pill border

  // Surfaces
  static const background = Color(0xFFF9F9F9); // App background
  static const cardWhite = Color(0xFFFFFFFF);
  static const surfaceMuted = Color(0xFFF3F3F3); // Search field fill
  static const surfaceTile = Color(0xFFE8E8E8); // Category tile fill
  static const surfaceBanner = Color(0xFFEEEEEE); // Ad banner fill

  // Text
  static const textPrimary = Color(0xFF001E1B);
  static const textStrong = Color(0xFF1A1C1C); // Card titles
  static const textSecondary = Color(0xFF404847);
  static const textTertiary = Color(0xFF707977);
  static const mutedGrey = Color(0xFF9CA3AF);

  // Lines
  static const border = Color(0xFFC0C8C6);
  static const borderFaint = Color(0xFFE8E8E8);

  // Semantic
  static const gold = Color(0xFFC9A24B); // Gold Accent
  static const verified = Color(0xFF1F6F5C); // Verified Green
  static const danger = Color(0xFFBA1A1A); // Notification / destructive
  static const warning = Color(0xFFC2410C);

  // Frequently-used alpha derivations, named so call sites stay readable.
  static const borderHairline = Color(0x1AC0C8C6); // 10%
  static const borderSubtle = Color(0x33C0C8C6); // 20%
  static const borderStrongAlpha = Color(0x4DC0C8C6); // 30%
  static const glassWhite = Color(0xBFFFFFFF); // 75% — blurred glass chips
  static const scrimSoft = Color(0x66001E1B);
}

/// Corner radii. The Figma file leans on fully-rounded pills plus a 24/20/16
/// ramp; `pill` is a large finite value rather than `9999` so it degrades
/// gracefully on small boxes.
abstract final class ForestRadii {
  static const double pill = 999;
  static const double sheet = 32;
  static const double card = 24;
  static const double input = 24;
  static const double tile = 20;
  static const double banner = 16;
  static const double icon = 14;
  static const double chip = 12;
  static const double small = 8;

  static const brCard = BorderRadius.all(Radius.circular(card));
  static const brInput = BorderRadius.all(Radius.circular(input));
  static const brTile = BorderRadius.all(Radius.circular(tile));
  static const brPill = BorderRadius.all(Radius.circular(pill));
  static const brSheetTop = BorderRadius.vertical(top: Radius.circular(sheet));
}

/// Spacing rhythm. Screens use a 20px gutter and 32px section gap throughout.
abstract final class ForestSpacing {
  static const double gutter = 20;
  static const double section = 32;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;

  static const gutterH = EdgeInsets.symmetric(horizontal: gutter);
}

/// The exact shadow stacks used in the design.
abstract final class ForestShadows {
  /// Cards, search bar, nav pills — `0 1px 2px rgba(0,0,0,0.05)`.
  static const card = <BoxShadow>[
    BoxShadow(color: Color(0x0D000000), blurRadius: 2, offset: Offset(0, 1)),
  ];

  /// Promo hero — a layered lift.
  static const hero = <BoxShadow>[
    BoxShadow(color: Color(0x1A000000), blurRadius: 10, offset: Offset(0, 8)),
    BoxShadow(color: Color(0x1A000000), blurRadius: 25, offset: Offset(0, 20)),
  ];

  /// Floating action button on the bottom navigation.
  static const fab = <BoxShadow>[
    BoxShadow(color: Color(0x1A000000), blurRadius: 6, offset: Offset(0, 4)),
    BoxShadow(color: Color(0x1A000000), blurRadius: 15, offset: Offset(0, 10)),
  ];

  /// Bottom navigation bar — shadow cast upward.
  static const bottomNav = <BoxShadow>[
    BoxShadow(color: Color(0x0D000000), blurRadius: 20, offset: Offset(0, -4)),
  ];

  /// Modal bottom sheets.
  static const sheet = <BoxShadow>[
    BoxShadow(color: Color(0x40000000), blurRadius: 50, offset: Offset(0, 25)),
  ];
}

/// Motion. The specification fixes transitions at 250ms.
abstract final class ForestMotion {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration standard = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 400);
  static const Curve curve = Curves.easeOutCubic;
}

/// Minimum interactive size required for WCAG AA / platform accessibility.
abstract final class ForestA11y {
  static const double minTapTarget = 44;
  static const Size minTapSize = Size(minTapTarget, minTapTarget);
}
