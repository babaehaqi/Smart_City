import 'package:flutter/material.dart';

/// Centralized color tokens extracted from the Smart City (JIR) Figma design.
class AppColors {
  AppColors._();

  // Brand & Primary
  static const Color primaryNavy = Color(0xFF45557B);
  static const Color primarySlate = Color(0xFF355469);
  static const Color menuNavy = Color(0xFF435482);
  static const Color profileBannerBlue = Color(0xFF51669D);
  static const Color accentOrange = Color(0xFFE8552E);
  static const Color linkBlue = Color(0xFF005FCB);

  // Backgrounds & Surfaces
  static const Color scaffoldBackground = Color(0xFFFEFEFE);
  static const Color splashLightBg = Color(0xFFFCFCFC);
  static const Color splashSecondaryBg = Color(0xFFEAEFF3);
  static const Color splashGradientStart = Color(0xFFA0CFEE);
  static const Color splashGradientEnd = Color(0xFF004E92);
  static const Color inputFill = Color(0xFFF6F6F6);
  static const Color searchFill = Color(0xFFECECEC);
  static const Color bannerPlaceholder = Color(0xFFD9D9D9);
  static const Color checkboxFill = Color(0xFFEBEBEB);

  // Borders & Dividers
  static const Color inputBorder = Color(0xFFB4B4B4);
  static const Color inputBorderLight = Color(0xFFD8D8D8);
  static const Color checkboxBorder = Color(0xFF4D4D4D);
  static const Color divider = Color(0xFFDCDCDC);

  // Text
  static const Color textPrimary = Color(0xFF323232);
  static const Color textHeading = Color(0xFF2A3342);
  static const Color textLabel = Color(0xFF333333);
  static const Color textBlack = Color(0xFF000000);
  static const Color textWhite = Color(0xFFFFFFFF);

  // Semantic & Alerts
  static const Color warningYellow = Color(0xFFFFD205);
  static const Color dangerRed = Color(0xFFE62525);
  static const Color dangerPinkBg = Color(0xFFFFE3E3);
  static const Color errorTextRed = Color(0xFFFF0F39);
  static const Color modalOverlay = Color(0x944F4F4F); // #4F4F4F at 58%
  static const Color shadowColor = Color(0x40000000); // #000000 at 25%
}
