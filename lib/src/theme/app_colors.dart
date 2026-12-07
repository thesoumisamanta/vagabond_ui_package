import 'package:flutter/material.dart';

/// Design system color palette for the Vagabond app and UI package.
///
/// Contains every exact brand, surface, glass, text, status, and theme color
/// identified throughout the Vagabond application design.
class VagabondColors {
  VagabondColors._();

  // ==========================================
  // Primary & Brand Colors
  // ==========================================
  /// Primary theme brand color (Indigo 500)
  static const Color primary = Color(0xFF6366F1);

  /// Primary light variant (Indigo 400)
  static const Color primaryLight = Color(0xFF818CF8);

  /// Primary dark variant (Indigo 600)
  static const Color primaryDark = Color(0xFF4F46E5);

  /// Secondary brand / gradient end color (Blue 500)
  static const Color secondary = Color(0xFF3B82F6);

  // ==========================================
  // Accents & Gradients
  // ==========================================
  /// Cyan accent (Cyan 500) - used in cover photo & banner
  static const Color cyan = Color(0xFF06B6D4);

  /// Pink accent (Pink 500) - used in story highlights & rings
  static const Color pink = Color(0xFFEC4899);

  /// Pink light accent (Pink 400)
  static const Color pinkLight = Color(0xFFF472B6);

  /// Purple light accent (Purple 400)
  static const Color purpleLight = Color(0xFFC084FC);

  /// Purple accent (Purple 600)
  static const Color purple = Color(0xFF7C3AED);

  // ==========================================
  // Backgrounds & Surfaces
  // ==========================================
  /// Dark Slate background (Slate 900) - start and end of main screen gradient
  static const Color backgroundSlate = Color(0xFF0F172A);

  /// Deep Indigo background (Indigo 950) - middle of main screen gradient
  static const Color backgroundIndigo = Color(0xFF1E1B4B);

  /// Surface slate (Slate 800)
  static const Color surfaceSlate = Color(0xFF1E293B);

  /// Card dark surface
  static const Color cardDark = Color(0xFF111B21);

  /// Dialog background (with 85% opacity)
  static Color dialogBackground = const Color(0xFF0F172A).withOpacity(0.85);

  /// Bottom sheet background (with 90% opacity)
  static Color bottomSheetBackground = const Color(0xFF0F172A).withOpacity(0.90);

  // ==========================================
  // Status & Feedback Colors
  // ==========================================
  /// Success color (Emerald 500)
  static const Color success = Color(0xFF10B981);

  /// Warning color (Amber 500)
  static const Color warning = Color(0xFFF59E0B);

  /// Error color (Red 500)
  static const Color error = Color(0xFFEF4444);

  /// Error accent color (Material redAccent)
  static const Color errorAccent = Colors.redAccent;

  /// Destructive dark red (Red 600)
  static const Color destructive = Color(0xFFDC2626);

  /// Info status color (Blue 500)
  static const Color info = Color(0xFF3B82F6);

  // ==========================================
  // Glassmorphic Opacity Tokens
  // ==========================================
  /// Default glass fill (white with 3% opacity)
  static Color glassFill = Colors.white.withOpacity(0.03);

  /// Subtle glass fill (white with 5% opacity)
  static Color glassFillLight = Colors.white.withOpacity(0.05);

  /// Medium glass fill (white with 8% opacity)
  static Color glassFillMedium = Colors.white.withOpacity(0.08);

  /// Heavy glass fill (white with 15% opacity)
  static Color glassFillHeavy = Colors.white.withOpacity(0.15);

  /// Default glass border (white with 8% opacity)
  static Color glassBorder = Colors.white.withOpacity(0.08);

  /// Light glass border (white with 5% opacity)
  static Color glassBorderLight = Colors.white.withOpacity(0.05);

  /// Subtle glass border (white with 6% opacity)
  static Color glassBorderSubtle = Colors.white.withOpacity(0.06);

  /// Prominent glass border (white with 10% opacity)
  static Color glassBorderProminent = Colors.white.withOpacity(0.10);

  // ==========================================
  // Typography Opacity Tokens
  // ==========================================
  /// Primary white text
  static const Color textPrimary = Colors.white;

  /// Secondary text (white with 70% opacity)
  static Color textSecondary = Colors.white.withOpacity(0.70);

  /// Muted text (white with 60% opacity)
  static Color textMuted = Colors.white.withOpacity(0.60);

  /// Subtle text (white with 50% opacity)
  static Color textSubtle = Colors.white.withOpacity(0.50);

  /// Hint text (white with 40% opacity)
  static Color textHint = Colors.white.withOpacity(0.40);

  /// Disabled / placeholder text (white with 30% opacity)
  static Color textDisabled = Colors.white.withOpacity(0.30);

  // ==========================================
  // Dividers & Modals
  // ==========================================
  /// Subtle divider line (white with 5% opacity)
  static Color divider = Colors.white.withOpacity(0.05);

  /// Modal barrier overlay (black with 50% opacity)
  static Color modalBarrier = Colors.black.withOpacity(0.50);

  // ==========================================
  // WhatsApp / Chat Theme Colors
  // ==========================================
  static const Color chatDarkBackground = Color(0xFF0B141B);
  static const Color chatHeaderBackground = Color(0xFF1F2C34);
  static const Color chatCardBackground = Color(0xFF111B21);
  static const Color chatMyMessageBubble = Color(0xFF005C4B);
  static const Color chatOtherMessageBubble = Color(0xFF202C33);
  static const Color chatReplyQuoteBackground = Color(0xFF182229);
  static const Color chatReplyStripMy = Color(0xFF25D366);
  static const Color chatReplyStripOther = Color(0xFF53BDEB);
  static const Color chatPrimaryGreen = Color(0xFF00A884);
  static const Color chatBrightGreen = Color(0xFF25D366);
  static const Color chatBlueTick = Color(0xFF53BDEB);
  static const Color chatGreyTick = Color(0xFF8696A0);
  static const Color chatInputBackground = Color(0xFF202C33);
  static const Color chatSendFabGreen = Color(0xFF00A884);
  static const Color chatIconGrey = Color(0xFF8696A0);
  static const Color chatTextPrimary = Color(0xFFE9EDEF);
  static const Color chatTextSecondary = Color(0xFF8696A0);
  static const Color chatDatePillBackground = Color(0xFF182229);
  static const Color chatDatePillText = Color(0xFF8696A0);
}

/// Shorthand alias
typedef AppColors = VagabondColors;

