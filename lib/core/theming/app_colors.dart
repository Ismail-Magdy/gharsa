import "package:flutter/material.dart";

abstract class AppColors {
  // Primary & Secondary required by base widgets and specs
  static const Color primaryColor = Color(0xFF4B8E4B);
  static const Color secondaryColor = Color(0xFF4B8E4B);

  // Synonyms and variations
  static const Color primary = primaryColor;
  static const Color primaryLight = Color(0xFF81C784);
  static const Color primaryDark = Color(0xFF388E3C);
  static const Color darkForestGreen = Color(0xFF0B2E13);
  static const Color splashGradientBottom = Color(0xFFCDE3CD);

  // Neutral
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey = Color(0xFF9E9E9E);
  static const Color lightGrey = Color(0xFFF5F5F5);
  static const Color darkGrey = Color(0xFF616161);
  static const Color unselectedTabGrey = Color(0xFFB0B0B0);

  // Semantic
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF388E3C);
  static const Color warning = Color(0xFFFFA000);
  static const Color linkBlue = Color(0xFF007DFC);

  // Home & Product UI
  static const Color productCardBg = Color(0xFFEAF3EA);
  static const Color favoriteBtnBg = Color(0xFFC2DEC2);
  static const Color promoBannerLightBg = Color(0xFFEBF3EB);
  static const Color promoBadgeYellow = Color(0xFFF3BA38);
  static const Color favoriteRed = Color(0xFFE53935);
  static const Color searchBorderGrey = Color(0xFFE0E0E0);
  static const Color detailsContainerBg = Color(0xFFE8F3E8);
  static const Color discountBadgeRed = Color(0xFFE55353);
}
