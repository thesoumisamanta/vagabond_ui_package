import 'dart:ui';
import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../buttons/danger_button.dart';

/// Unified Dialog & Alert widget for the Vagabond design system.
///
/// Features a frosted glass backdrop filter, deep slate translucent container,
/// subtle white border, and consistent typography for all modal dialogs.
class VagabondDialog extends StatelessWidget {
  final Widget? title;
  final Widget? content;
  final List<Widget>? actions;
  final EdgeInsetsGeometry contentPadding;
  final EdgeInsetsGeometry titlePadding;
  final EdgeInsetsGeometry actionsPadding;
  final double borderRadius;
  final Color? backgroundColor;

  const VagabondDialog({
    super.key,
    this.title,
    this.content,
    this.actions,
    this.contentPadding = const EdgeInsets.fromLTRB(24.0, 20.0, 24.0, 24.0),
    this.titlePadding = const EdgeInsets.fromLTRB(24.0, 24.0, 24.0, 0.0),
    this.actionsPadding = const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
    this.borderRadius = 20.0,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: AlertDialog(
        backgroundColor: backgroundColor ?? VagabondColors.backgroundSlate.withOpacity(0.85),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          side: BorderSide(color: VagabondColors.glassBorder, width: 1),
        ),
        titlePadding: titlePadding,
        contentPadding: contentPadding,
        actionsPadding: actionsPadding,
        title: title,
        content: content,
        actions: actions,
      ),
    );
  }

  /// Show a standardized Vagabond confirmation dialog with Cancel and Confirm actions.
  static Future<bool?> showConfirmation({
    required BuildContext context,
    required String title,
    required String message,
    String cancelText = 'Cancel',
    String confirmText = 'Confirm',
    bool isDestructive = false,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
  }) {
    return showDialog<bool>(
      context: context,
      barrierColor: VagabondColors.modalBarrier,
      builder: (dialogContext) {
        return VagabondDialog(
          title: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          content: Text(
            message,
            style: TextStyle(
              color: VagabondColors.textSecondary,
              fontSize: 14,
              height: 1.4,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false);
                onCancel?.call();
              },
              child: Text(
                cancelText,
                style: TextStyle(
                  color: VagabondColors.textMuted,
                  fontSize: 14,
                ),
              ),
            ),
            if (isDestructive)
              VagabondDangerButton(
                text: confirmText,
                onPressed: () {
                  Navigator.of(dialogContext).pop(true);
                  onConfirm?.call();
                },
              )
            else
              ElevatedButton(
                onPressed: () {
                  Navigator.of(dialogContext).pop(true);
                  onConfirm?.call();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: VagabondColors.primary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                child: Text(
                  confirmText,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Shorthand aliases for design system dialogs
typedef VagabondAlertDialog = VagabondDialog;

