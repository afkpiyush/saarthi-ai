import 'package:flutter/material.dart';

/// Saarthi Design Tokens: Dark Navy & Cyan AI Startup Aesthetic
class AppColors {
  // Backgrounds
  static const Color background = Color(0xFF080E1A);
  static const Color surface = Color(0xFF0F172A);
  static const Color surfaceElevated = Color(0xFF1E293B);
  static const Color surfaceGlass = Color(0xCC111C38);
  static const Color surfaceGlassBorder = Color(0x3338BDF8);

  // Technical Cyan / Teal Accents (AI Visual Language)
  static const Color primaryCyan = Color(0xFF06B6D4);
  static const Color cyanBright = Color(0xFF22D3EE);
  static const Color cyanGlow = Color(0x6606B6D4);
  static const Color primaryTeal = Color(0xFF14B8A6);

  // Warm Amber & Gold (Rewards & Encouragement)
  static const Color accentAmber = Color(0xFFF59E0B);
  static const Color amberBright = Color(0xFFFBBF24);
  static const Color accentOrange = Color(0xFFEA580C);

  // Status & Positive Reinforcement
  static const Color successGreen = Color(0xFF10B981);
  static const Color successEmerald = Color(0xFF34D399);
  static const Color warningOrange = Color(0xFFFB923C);
  static const Color hesitationPurple = Color(0xFFA855F7);

  // Typography & Content
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textMuted = Color(0xFF64748B);
  static const Color textDevanagari = Color(0xFFFFFFFF);

  // Syllable Breakdown Color Palette (High-Contrast Dyslexia-Friendly)
  static const Color syllable1 = Color(0xFF38BDF8); // Sky Blue: "वि"
  static const Color syllable2 = Color(0xFFF59E0B); // Amber: "द्या" (Conjunct)
  static const Color syllable3 = Color(0xFF34D399); // Emerald: "ल"
  static const Color syllable4 = Color(0xFFA78BFA); // Purple: "य"

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF06B6D4), Color(0xFF3B82F6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFFF59E0B), Color(0xFFFBBF24)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient glassGradient = LinearGradient(
    colors: [Color(0xCC131F37), Color(0x990F172A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF0B192C), Color(0xFF080E1A)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
