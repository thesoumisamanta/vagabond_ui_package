import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../buttons/glass_icon_button.dart';

/// Standard transparent AppBar for the Vagabond design system.
class VagabondAppBar extends StatelessWidget implements PreferredSizeWidget {
  final dynamic title; // String or Widget
  final Widget? leading;
  final List<Widget>? actions;
  final bool automaticallyImplyLeading;
  final bool centerTitle;
  final bool glassLeading;
  final VoidCallback? onBack;
  final PreferredSizeWidget? bottom;

  const VagabondAppBar({
    super.key,
    this.title,
    this.leading,
    this.actions,
    this.automaticallyImplyLeading = true,
    this.centerTitle = false,
    this.glassLeading = false,
    this.onBack,
    this.bottom,
  });

  @override
  Size get preferredSize => Size.fromHeight(
        kToolbarHeight + (bottom?.preferredSize.height ?? 0.0),
      );

  @override
  Widget build(BuildContext context) {
    Widget? effectiveTitle;
    if (title is String) {
      effectiveTitle = Text(
        title as String,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      );
    } else if (title is Widget) {
      effectiveTitle = title as Widget;
    }

    Widget? effectiveLeading = leading;
    if (effectiveLeading == null && automaticallyImplyLeading) {
      final canPop = ModalRoute.of(context)?.canPop ?? false;
      if (canPop) {
        if (glassLeading) {
          effectiveLeading = Padding(
            padding: const EdgeInsets.all(8.0),
            child: GlassIconButton(
              icon: Icons.arrow_back_ios_new,
              iconSize: 18,
              onPressed: onBack ?? () => Navigator.maybePop(context),
            ),
          );
        } else {
          effectiveLeading = IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: onBack ?? () => Navigator.maybePop(context),
          );
        }
      }
    }

    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: centerTitle,
      automaticallyImplyLeading: automaticallyImplyLeading,
      leading: effectiveLeading,
      title: effectiveTitle,
      actions: actions,
      bottom: bottom,
      systemOverlayStyle: VagabondTheme.overlayStyle,
    );
  }
}

/// Alias for VagabondAppBar
typedef CustomAppBar = VagabondAppBar;

