import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// Reusable list tile item used in menus and settings screens.
class MenuListItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;
  final Color textColor;
  final Color iconColor;
  final Widget? trailing;

  const MenuListItem({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
    this.textColor = Colors.white,
    this.iconColor = VagabondColors.primary,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: iconColor, size: 18),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: textColor,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: subtitle != null
            ? Text(
                subtitle!,
                style: TextStyle(
                  color: VagabondColors.textMuted,
                  fontSize: 12,
                ),
              )
            : null,
        trailing: trailing ??
            Icon(
              Icons.chevron_right,
              color: VagabondColors.textDisabled,
              size: 18,
            ),
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      ),
    );
  }
}

/// Subtle divider used between settings and menu items.
class VagabondDivider extends StatelessWidget {
  final double indent;
  final double endIndent;

  const VagabondDivider({
    super.key,
    this.indent = 16.0,
    this.endIndent = 16.0,
  });

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      thickness: 1,
      color: VagabondColors.divider,
      indent: indent,
      endIndent: endIndent,
    );
  }
}

/// Alias for MenuListItem
typedef VagabondListTile = MenuListItem;

