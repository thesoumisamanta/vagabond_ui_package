import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Pre-configured linear and radial gradients used throughout the Vagabond design system.
class VagabondGradients {
  VagabondGradients._();

  /// Standard deep background gradient used on almost all application screens.
  static const LinearGradient background = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      VagabondColors.backgroundSlate,  // 0xFF0F172A
      VagabondColors.backgroundIndigo, // 0xFF1E1B4B
      VagabondColors.backgroundSlate,  // 0xFF0F172A
    ],
  );

  /// Primary action button gradient: Indigo 500 to Blue 500.
  static const LinearGradient primaryButton = LinearGradient(
    colors: [
      VagabondColors.primary,   // 0xFF6366F1
      VagabondColors.secondary, // 0xFF3B82F6
    ],
  );

  /// Dynamic story ring / highlights gradient: Indigo 400 to Purple 400 to Pink 400.
  static const LinearGradient storyRing = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      VagabondColors.primaryLight, // 0xFF818CF8
      VagabondColors.purpleLight,  // 0xFFC084FC
      VagabondColors.pinkLight,    // 0xFFF472B6
    ],
  );

  /// User profile cover banner gradient: Indigo 600 to Cyan 500.
  static const LinearGradient coverBanner = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      VagabondColors.primaryDark, // 0xFF4F46E5
      VagabondColors.cyan,        // 0xFF06B6D4
    ],
  );

  /// Splash screen glowing icon gradient.
  static const LinearGradient splashLogo = LinearGradient(
    colors: [
      VagabondColors.primary,   // 0xFF6366F1
      VagabondColors.secondary, // 0xFF3B82F6
    ],
  );
}

