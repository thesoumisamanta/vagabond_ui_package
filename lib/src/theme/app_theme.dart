import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';

/// Central theme configuration for the Vagabond design system.
class VagabondTheme {
  VagabondTheme._();

  /// Standard dark system UI overlay style matching Vagabond's dark translucent bars.
  static const SystemUiOverlayStyle overlayStyle = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarIconBrightness: Brightness.light,
  );

  /// Standard corner radii across the app.
  static const double radiusSmallValue = 8.0;
  static const double radiusMediumValue = 12.0;
  static const double radiusLargeValue = 16.0;
  static const double radiusXLargeValue = 20.0;
  static const double radiusXXLargeValue = 24.0;

  static final BorderRadius radiusSmall = BorderRadius.circular(radiusSmallValue);
  static final BorderRadius radiusMedium = BorderRadius.circular(radiusMediumValue);
  static final BorderRadius radiusLarge = BorderRadius.circular(radiusLargeValue);
  static final BorderRadius radiusXLarge = BorderRadius.circular(radiusXLargeValue);
  static final BorderRadius radiusXXLarge = BorderRadius.circular(radiusXXLargeValue);

  /// Main ThemeData configuration matching Vagabond's visual aesthetic.
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: VagabondColors.backgroundSlate,
      colorScheme: ColorScheme.fromSeed(
        seedColor: VagabondColors.primary,
        brightness: Brightness.dark,
        primary: VagabondColors.primary,
        secondary: VagabondColors.secondary,
        surface: VagabondColors.backgroundSlate,
        error: VagabondColors.error,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        systemOverlayStyle: overlayStyle,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: VagabondColors.backgroundSlate.withOpacity(0.85),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: Colors.white.withOpacity(0.08), width: 1),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: VagabondColors.divider,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
