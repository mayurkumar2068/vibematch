import 'package:flutter/material.dart';

abstract final class AppColors {
  static const primary = Color(0xFF7C3AED);
  static const secondary = Color(0xFFEC4899);
  static const accent = Color(0xFF06B6D4);
  static const background = Color(0xFFF8FAFC);
  static const foreground = Color(0xFF0F172A);
  static const card = Color(0xFFFFFFFF);
  static const muted = Color(0xFFF1F5F9);
  static const mutedForeground = Color(0xFF64748B);
  static const border = Color(0xFFE2E8F0);
  static const success = Color(0xFF10B981);
  static const destructive = Color(0xFFEF4444);

  static const primaryGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [primary, secondary],
  );

  static const brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, secondary, accent],
  );
}
