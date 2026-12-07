import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// Reusable user avatar with primary border ring and initial fallback.
class VagabondAvatar extends StatelessWidget {
  final String? imageUrl;
  final String fallbackName;
  final double radius;
  final Color? borderColor;
  final double borderWidth;
  final Gradient? borderGradient;
  final VoidCallback? onTap;

  const VagabondAvatar({
    super.key,
    this.imageUrl,
    this.fallbackName = 'User',
    this.radius = 24.0,
    this.borderColor,
    this.borderWidth = 1.5,
    this.borderGradient,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasImage = imageUrl != null && imageUrl!.trim().isNotEmpty;
    final initial = fallbackName.trim().isNotEmpty
        ? fallbackName.trim()[0].toUpperCase()
        : 'U';

    Widget avatar = Container(
      padding: EdgeInsets.all(borderWidth > 0 ? 1.5 : 0),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: borderGradient,
        border: borderGradient == null && borderWidth > 0
            ? Border.all(
                color: borderColor ?? VagabondColors.primary,
                width: borderWidth,
              )
            : null,
      ),
      child: CircleAvatar(
        radius: radius,
        backgroundColor: VagabondColors.primary.withOpacity(0.2),
        backgroundImage: hasImage ? NetworkImage(imageUrl!) : null,
        child: !hasImage
            ? Text(
                initial,
                style: TextStyle(
                  fontSize: radius * 0.8,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              )
            : null,
      ),
    );

    if (onTap != null) {
      avatar = GestureDetector(onTap: onTap, child: avatar);
    }

    return avatar;
  }
}

