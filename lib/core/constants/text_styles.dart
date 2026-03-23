import 'package:flutter/material.dart';
import 'colors.dart';

abstract final class AppTextStyles {
  // ── Quranic text ──────────────────────────────────────────
  static const TextStyle quranBase = TextStyle(
    fontFamily: 'AmiriQuran',
    height: 2.2,
    color: AppColors.textPrimary,
  );

  // ── Arabic UI headings ────────────────────────────────────
  static const TextStyle arabicTitle = TextStyle(
    fontFamily: 'Amiri',
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle arabicBody = TextStyle(
    fontFamily: 'Amiri',
    fontSize: 20,
    color: AppColors.textPrimary,
  );

  // ── Latin UI text ─────────────────────────────────────────
  static const TextStyle titleLarge = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: -0.5,
  );

  static const TextStyle titleMedium = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle body = TextStyle(
    fontSize: 15,
    color: AppColors.textSecondary,
    height: 1.5,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 12,
    color: AppColors.textHint,
    letterSpacing: 0.4,
  );
}
