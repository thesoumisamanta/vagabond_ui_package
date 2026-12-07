import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// Primary action button for Vagabond applications.
///
/// Provides the signature indigo-to-blue gradient, subtle elevation shadow,
/// rounded corners, and built-in loading indicator spinner.
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final List<Color>? gradientColors;
  final Color? shadowColor;
  final double borderRadius;
  final double verticalPadding;
  final double fontSize;
  final Color textColor;
  final Widget? icon;
  final double? width;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.gradientColors,
    this.shadowColor,
    this.borderRadius = 16,
    this.verticalPadding = 16,
    this.fontSize = 16,
    this.textColor = Colors.white,
    this.icon,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final colors = gradientColors ?? [VagabondColors.primary, VagabondColors.secondary];
    final shadow = shadowColor ?? VagabondColors.primary;

    final buttonWidget = Container(
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: onPressed == null ? null : LinearGradient(colors: colors),
        color: onPressed == null ? Colors.white.withOpacity(0.1) : null,
        boxShadow: onPressed == null
            ? null
            : [
                BoxShadow(
                  color: shadow.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(borderRadius)),
          padding: EdgeInsets.symmetric(vertical: verticalPadding),
        ),
        child: isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    icon!,
                    const SizedBox(width: 8),
                  ],
                  Text(
                    text,
                    style: TextStyle(
                      fontSize: fontSize,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                ],
              ),
      ),
    );

    return buttonWidget;
  }
}

/// Alias for CustomButton with design system naming.
typedef VagabondButton = CustomButton;

