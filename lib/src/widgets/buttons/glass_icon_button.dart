import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// Reusable icon button enclosed in a rounded glassmorphic frame.
///
/// Features a subtle frosted surface with 5% white fill, 8% white border,
/// and standard 12px border radius.
class GlassIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final Color? iconColor;
  final double iconSize;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final Color? backgroundColor;
  final Color? borderColor;
  final Widget? badge;

  const GlassIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.iconColor = Colors.white,
    this.iconSize = 20.0,
    this.borderRadius = 12.0,
    this.padding = const EdgeInsets.all(8.0),
    this.backgroundColor,
    this.borderColor,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    Widget button = IconButton(
      onPressed: onPressed,
      icon: Icon(icon, color: iconColor, size: iconSize),
      style: IconButton.styleFrom(
        backgroundColor: backgroundColor ?? VagabondColors.glassFillLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          side: BorderSide(color: borderColor ?? VagabondColors.glassBorder),
        ),
        padding: padding,
      ),
    );

    if (badge != null) {
      button = Stack(
        clipBehavior: Clip.none,
        children: [
          button,
          Positioned(
            top: 4,
            right: 4,
            child: badge!,
          ),
        ],
      );
    }

    return button;
  }
}

/// Alias for GlassIconButton
typedef VagabondIconButton = GlassIconButton;

