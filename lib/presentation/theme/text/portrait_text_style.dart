import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_clean_architecture/core/constants/app_constant.dart';
import 'package:flutter_clean_architecture/presentation/theme/base/app_text_theme.dart';
import 'package:flutter_clean_architecture/presentation/theme/base/base_text_theme.dart';

class PortraitTextStyle extends BaseTextTheme {
  PortraitTextStyle({required this.textColor});
  final Color textColor;

  // Helper to create Poppins styles
  TextStyle _poppinsStyle({
    required double fontSize,
    required FontWeight fontWeight,
    double letterSpacing = 0,
  }) {
    return GoogleFonts.poppins(
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      color: textColor,
    );
  }

  // Display
  TextStyle get displayLarge => _poppinsStyle(
    fontWeight: FontWeight.w600,
    fontSize: 32,
  );

  TextStyle get displayLargeBold => _poppinsStyle(
    fontWeight: FontWeight.w700,
    fontSize: 32,
  );

  TextStyle get displayMedium => _poppinsStyle(
    fontWeight: FontWeight.w600,
    fontSize: 28,
  );

  TextStyle get displayMediumBold => _poppinsStyle(
    fontWeight: FontWeight.w700,
    fontSize: 28,
  );

  TextStyle get displaySmall => _poppinsStyle(
    fontWeight: FontWeight.w600,
    fontSize: AppConstant.iconSize,
    letterSpacing: 0.25,
  );

  TextStyle get displaySmallBold => _poppinsStyle(
    fontWeight: FontWeight.w700,
    fontSize: AppConstant.iconSize,
    letterSpacing: 0.25,
  );

  // Headlines / Titles
  TextStyle get headlineLarge => _poppinsStyle(
    fontWeight: FontWeight.w700,
    fontSize: 18,
  );

  TextStyle get headlineLargeBold => _poppinsStyle(
    fontWeight: FontWeight.w700,
    fontSize: 18,
  );

  TextStyle get headlineMedium => _poppinsStyle(
    fontWeight: FontWeight.w500,
    fontSize: 16,
  );

  TextStyle get headlineMediumBold => _poppinsStyle(
    fontWeight: FontWeight.w700,
    fontSize: 16,
  );

  TextStyle get headlineSmall => _poppinsStyle(
    fontWeight: FontWeight.w600,
    fontSize: 14,
    letterSpacing: 0.2,
  );

  TextStyle get headlineSmallBold => _poppinsStyle(
    fontWeight: FontWeight.w700,
    fontSize: 14,
    letterSpacing: 0.2,
  );

  // Titles / Subtitles
  TextStyle get titleLarge => _poppinsStyle(
    fontWeight: FontWeight.w700,
    fontSize: 16,
  );

  TextStyle get titleLargeBold => _poppinsStyle(
    fontWeight: FontWeight.w800,
    fontSize: 16,
  );

  TextStyle get titleMedium => _poppinsStyle(
    fontWeight: FontWeight.w500,
    fontSize: 15,
  );

  TextStyle get titleMediumBold => _poppinsStyle(
    fontWeight: FontWeight.w600,
    fontSize: 15,
  );

  TextStyle get titleSmall => _poppinsStyle(
    fontWeight: FontWeight.w700,
    fontSize: 13,
  );

  TextStyle get titleSmallBold => _poppinsStyle(
    fontWeight: FontWeight.w800,
    fontSize: 13,
  );

  TextStyle get labelLarge => _poppinsStyle(
    fontWeight: FontWeight.w700,
    fontSize: 14,
  );

  TextStyle get labelLargeBold => _poppinsStyle(
    fontWeight: FontWeight.w800,
    fontSize: 14,
  );

  TextStyle get labelMedium => _poppinsStyle(
    fontWeight: FontWeight.w700,
    fontSize: 13,
  );

  TextStyle get labelMediumBold => _poppinsStyle(
    fontWeight: FontWeight.w800,
    fontSize: 13,
  );

  TextStyle get labelSmall => _poppinsStyle(
    fontWeight: FontWeight.w600,
    fontSize: 12,
  );

  TextStyle get labelSmallBold => _poppinsStyle(
    fontWeight: FontWeight.w700,
    fontSize: 12,
  );

  // Body / Paragraph
  TextStyle get bodyLarge => _poppinsStyle(
    fontWeight: FontWeight.w400,
    fontSize: 14,
    letterSpacing: 0.25,
  );

  TextStyle get bodyLargeBold => _poppinsStyle(
    fontWeight: FontWeight.w600,
    fontSize: 14,
    letterSpacing: 0.25,
  );

  TextStyle get bodyMedium => _poppinsStyle(
    fontWeight: FontWeight.w400,
    fontSize: 13,
    letterSpacing: 0.25,
  );

  TextStyle get bodyMediumBold => _poppinsStyle(
    fontWeight: FontWeight.w600,
    fontSize: 13,
    letterSpacing: 0.25,
  );

  TextStyle get bodySmall => _poppinsStyle(
    fontWeight: FontWeight.w400,
    fontSize: 12,
    letterSpacing: 0.2,
  );

  TextStyle get bodySmallBold => _poppinsStyle(
    fontWeight: FontWeight.w600,
    fontSize: 12,
    letterSpacing: 0.2,
  );

  @override
  AppTextTheme get appTextStyle => AppTextTheme(
    displayLarge: displayLarge,
    displayMedium: displayMedium,
    displaySmall: displaySmall,
    headlineLarge: headlineLarge,
    headlineMedium: headlineMedium,
    headlineSmall: headlineSmall,
    titleLarge: titleLarge,
    titleMedium: titleMedium,
    titleSmall: titleSmall,
    labelLarge: labelLarge,
    labelMedium: labelMedium,
    labelSmall: labelSmall,
    bodyLarge: bodyLarge,
    bodyMedium: bodyMedium,
    bodySmall: bodySmall,
  );
}
