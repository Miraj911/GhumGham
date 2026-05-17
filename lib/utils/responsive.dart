import 'package:flutter/material.dart';

/// Lightweight responsive utility for mobile screen size variations.
/// Covers small (< 360px), normal (360–414px), and large (> 414px) phones.
class Responsive {
  Responsive._();

  // ─── Screen Size ────────────────────────────────────────────────────────────

  static double width(BuildContext context) =>
      MediaQuery.of(context).size.width;

  static double height(BuildContext context) =>
      MediaQuery.of(context).size.height;

  static bool isSmall(BuildContext context) => width(context) < 360;
  static bool isLarge(BuildContext context) => width(context) > 414;

  // ─── Spacing ────────────────────────────────────────────────────────────────

  /// Horizontal screen padding (14 / 20 / 26)
  static double hPadding(BuildContext context) {
    if (isSmall(context)) return 14;
    if (isLarge(context)) return 26;
    return 20;
  }

  /// General spacing unit scaled to screen (base × scale)
  static double spacing(BuildContext context, double base) {
    if (isSmall(context)) return base * 0.85;
    if (isLarge(context)) return base * 1.1;
    return base;
  }

  // ─── Typography ─────────────────────────────────────────────────────────────

  /// Scale a font size and clamp it within [min, max]
  static double fontSize(
    BuildContext context,
    double base, {
    double? min,
    double? max,
  }) {
    double scaled = base;
    if (isSmall(context)) scaled = base * 0.88;
    if (isLarge(context)) scaled = base * 1.07;
    return scaled.clamp(min ?? base * 0.75, max ?? base * 1.3);
  }

  // ─── Layout ─────────────────────────────────────────────────────────────────

  /// Hero / banner heights as a fraction of screen height
  static double heroBannerHeight(BuildContext context) =>
      (height(context) * 0.24).clamp(160.0, 240.0);

  static double splashTitleSize(BuildContext context) =>
      (width(context) * 0.13).clamp(36.0, 58.0);

  /// OTP box size
  static double otpBoxSize(BuildContext context) =>
      (width(context) * 0.15).clamp(48.0, 68.0);

  /// Card border radius
  static double cardRadius(BuildContext context) =>
      isSmall(context) ? 12 : 16;
}
