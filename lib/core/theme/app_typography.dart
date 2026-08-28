import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Saarthi Typography: High-legibility Noto Sans Devanagari + Modern Outfit UI font
class AppTypography {
  // Devanagari Reading Headings & Text
  static TextStyle devanagariHero({
    Color color = AppColors.textDevanagari,
    double fontSize = 42,
    FontWeight fontWeight = FontWeight.w600,
    double letterSpacing = 1.8,
    double height = 1.7,
  }) {
    return GoogleFonts.notoSansDevanagari(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  static TextStyle devanagariAdapted({
    Color color = AppColors.cyanBright,
    double fontSize = 46,
    FontWeight fontWeight = FontWeight.w700,
    double letterSpacing = 8.0, // Expanded kerning for dyslexic visual ease
    double height = 1.9,
  }) {
    return GoogleFonts.notoSansDevanagari(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  static TextStyle devanagariSyllable({
    required Color color,
    double fontSize = 38,
    FontWeight fontWeight = FontWeight.w700,
  }) {
    return GoogleFonts.notoSansDevanagari(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: 2.0,
    );
  }

  // English & UI Headings (Outfit)
  static TextStyle headingLarge({
    Color color = AppColors.textPrimary,
    double fontSize = 32,
    FontWeight fontWeight = FontWeight.w700,
  }) {
    return GoogleFonts.outfit(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: -0.5,
    );
  }

  static TextStyle headingMedium({
    Color color = AppColors.textPrimary,
    double fontSize = 24,
    FontWeight fontWeight = FontWeight.w600,
  }) {
    return GoogleFonts.outfit(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: -0.3,
    );
  }

  static TextStyle bodyMedium({
    Color color = AppColors.textSecondary,
    double fontSize = 15,
    FontWeight fontWeight = FontWeight.w400,
    double height = 1.5,
  }) {
    return GoogleFonts.inter(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height,
    );
  }

  static TextStyle bodySmall({
    Color color = AppColors.textMuted,
    double fontSize = 13,
    FontWeight fontWeight = FontWeight.w500,
  }) {
    return GoogleFonts.inter(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
    );
  }

  static TextStyle badge({
    Color color = AppColors.primaryCyan,
    double fontSize = 12,
    FontWeight fontWeight = FontWeight.w600,
  }) {
    return GoogleFonts.outfit(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: 0.8,
    );
  }

  static TextStyle buttonText({
    Color color = AppColors.textPrimary,
    double fontSize = 16,
    FontWeight fontWeight = FontWeight.w600,
  }) {
    return GoogleFonts.outfit(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: 0.2,
    );
  }
}
