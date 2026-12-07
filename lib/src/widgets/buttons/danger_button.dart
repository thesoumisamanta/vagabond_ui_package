import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// Destructive action button styled with red accent borders and transparent/light background.
class VagabondDangerButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final double borderRadius;
  final EdgeInsetsGeometry padding;

  const VagabondDangerButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.borderRadius = 12.0,
    this.padding = const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: VagabondColors.errorAccent.withOpacity(0.15),
        foregroundColor: VagabondColors.errorAccent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          side: const BorderSide(color: VagabondColors.errorAccent, width: 1),
        ),
        padding: padding,
      ),
      child: isLoading
          ? const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(VagabondColors.errorAccent),
              ),
            )
          : Text(
              text,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
    );
  }
}

