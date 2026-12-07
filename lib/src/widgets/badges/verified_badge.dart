import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// Reusable verified user checkmark badge.
class VagabondVerifiedBadge extends StatelessWidget {
  final double size;
  final Color color;

  const VagabondVerifiedBadge({
    super.key,
    this.size = 14.0,
    this.color = VagabondColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Icon(Icons.verified, color: color, size: size);
  }
}

