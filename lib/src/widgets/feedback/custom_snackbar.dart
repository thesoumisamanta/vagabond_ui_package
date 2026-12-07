import 'dart:ui';
import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// Reusable floating frosted-glass SnackBar notification.
class CustomSnackBar {
  CustomSnackBar._();

  /// Display a floating glassmorphic SnackBar with custom color and icon.
  static void show(
    BuildContext context, {
    required String message,
    required Color backgroundColor,
    IconData? icon,
    Duration duration = const Duration(seconds: 4),
  }) {
    final messenger = ScaffoldMessenger.of(context);
    final snackBar = SnackBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.all(16),
      duration: duration,
      content: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: backgroundColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: backgroundColor.withOpacity(0.3), width: 1.5),
            ),
            child: Row(
              children: [
                if (icon != null) ...[
                  Icon(icon, color: backgroundColor, size: 24),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: Text(
                    message,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => messenger.hideCurrentSnackBar(),
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Icon(Icons.close_rounded, color: Colors.white.withOpacity(0.6), size: 18),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  /// Display a success SnackBar (Emerald 500).
  static void showSuccess(BuildContext context, String message) {
    show(
      context,
      message: message,
      backgroundColor: VagabondColors.success, // 0xFF10B981
      icon: Icons.check_circle_outline_rounded,
    );
  }

  /// Display a warning SnackBar (Amber 500).
  static void showWarning(BuildContext context, String message) {
    show(
      context,
      message: message,
      backgroundColor: VagabondColors.warning, // 0xFFF59E0B
      icon: Icons.warning_amber_rounded,
    );
  }

  /// Display an error SnackBar (Red 500).
  static void showError(BuildContext context, String message) {
    show(
      context,
      message: message,
      backgroundColor: VagabondColors.error, // 0xFFEF4444
      icon: Icons.error_outline_rounded,
    );
  }

  /// Display an info SnackBar (Blue 500).
  static void showInfo(BuildContext context, String message) {
    show(
      context,
      message: message,
      backgroundColor: VagabondColors.info, // 0xFF3B82F6
      icon: Icons.info_outline_rounded,
    );
  }
}

/// Alias for CustomSnackBar
typedef VagabondSnackBar = CustomSnackBar;

