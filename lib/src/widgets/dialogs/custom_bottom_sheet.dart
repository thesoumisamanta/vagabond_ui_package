import 'dart:ui';
import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// Reusable glassmorphic bottom sheet container with blurred backdrop and top drag handle.
class VagabondBottomSheet extends StatelessWidget {
  final Widget child;
  final Widget? header;
  final bool showHandle;
  final double? height;
  final double borderRadius;
  final EdgeInsetsGeometry padding;

  const VagabondBottomSheet({
    super.key,
    required this.child,
    this.header,
    this.showHandle = true,
    this.height,
    this.borderRadius = 24.0,
    this.padding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: VagabondColors.bottomSheetBackground,
        borderRadius: BorderRadius.vertical(top: Radius.circular(borderRadius)),
        border: Border.all(color: VagabondColors.glassBorder, width: 1),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.vertical(top: Radius.circular(borderRadius)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: padding,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (showHandle)
                    Center(
                      child: Container(
                        margin: const EdgeInsets.only(top: 12, bottom: 8),
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  ?header,
                  Flexible(child: child),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Show a standardized modal bottom sheet.
  static Future<T?> show<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    bool isScrollControlled = true,
    bool isDismissible = true,
    bool enableDrag = true,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: isScrollControlled,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      backgroundColor: Colors.transparent,
      barrierColor: VagabondColors.modalBarrier,
      builder: builder,
    );
  }
}
