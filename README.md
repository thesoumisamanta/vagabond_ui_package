# Vagabond UI Package (`vagabonbd_ui_package`)

The unified, production-grade Flutter design system and reusable UI component library for the **Vagabond** app ecosystem.

Designed with precision from the existing Vagabond dark frosted-glass visual aesthetic: ensuring 100% color fidelity, identical styling, and consistent components across all screens and features.

---

## 🎨 Color Palette & Design Tokens

### Primary & Accent Colors
- **Primary Brand**: `#6366F1` (`Color(0xFF6366F1)` - Indigo 500)
- **Primary Light**: `#818CF8` (`Color(0xFF818CF8)` - Indigo 400)
- **Primary Dark**: `#4F46E5` (`Color(0xFF4F46E5)` - Indigo 600)
- **Secondary**: `#3B82F6` (`Color(0xFF3B82F6)` - Blue 500)
- **Cyan Accent**: `#06B6D4` (`Color(0xFF06B6D4)` - Cyan 500)
- **Pink Accent**: `#EC4899` (`Color(0xFFEC4899)` - Pink 500)
- **Pink Light**: `#F472B6` (`Color(0xFFF472B6)` - Pink 400)
- **Purple Light**: `#C084FC` (`Color(0xFFC084FC)` - Purple 400)
- **Purple**: `#7C3AED` (`Color(0xFF7C3AED)` - Purple 600)

### Backgrounds & Surfaces
- **Background Slate**: `#0F172A` (`Color(0xFF0F172A)` - Slate 900)
- **Background Indigo**: `#1E1B4B` (`Color(0xFF1E1B4B)` - Indigo 950)
- **Surface Slate**: `#1E293B` (`Color(0xFF1E293B)` - Slate 800)
- **Card Dark**: `#111B21` (`Color(0xFF111B21)`)
- **Dialog Background**: `#0F172A` with 85% opacity
- **Bottom Sheet Background**: `#0F172A` with 90% opacity

### Feedback & Status
- **Success**: `#10B981` (`Color(0xFF10B981)` - Emerald 500)
- **Warning**: `#F59E0B` (`Color(0xFFF59E0B)` - Amber 500)
- **Error**: `#EF4444` (`Color(0xFFEF4444)` - Red 500)
- **Error Accent**: `Colors.redAccent`
- **Destructive**: `#DC2626` (`Color(0xFFDC2626)` - Red 600)

### Glassmorphic Tokens
- **Glass Fill**: `Colors.white.withOpacity(0.03)`
- **Glass Fill Light**: `Colors.white.withOpacity(0.05)`
- **Glass Border**: `Colors.white.withOpacity(0.08)`
- **Glass Border Light**: `Colors.white.withOpacity(0.05)`
- **Divider**: `Colors.white.withOpacity(0.05)`

### Gradients (`VagabondGradients`)
- **Background Gradient**: `[#0F172A, #1E1B4B, #0F172A]` (Diagonal LinearGradient)
- **Primary Button Gradient**: `[#6366F1, #3B82F6]`
- **Story Ring Gradient**: `[#818CF8, #C084FC, #F472B6]`
- **Cover Banner Gradient**: `[#4F46E5, #06B6D4]`

---

## 🧩 Reusable Components & Widgets

| Component | Class Name | Description |
|-----------|------------|-------------|
| **Primary Button** | `CustomButton` / `VagabondButton` | Gradient action button with elevation shadow and loading spinner |
| **Secondary Button** | `VagabondSecondaryButton` | Frosted glass action button with subtle white border |
| **Danger Button** | `VagabondDangerButton` | Destructive outline/tint button for delete and logout flows |
| **Glass Icon Button** | `GlassIconButton` / `VagabondIconButton` | 12px rounded square glass action button |
| **Text Form Field** | `CustomTextFormField` / `VagabondTextField` | Glassmorphic input field with validation, focus states, prefix/suffix icons |
| **Search Field** | `SearchInput` / `VagabondSearchField` | Frosted search input with search icon and reactive clear button |
| **Dialog / Alert** | `VagabondDialog` | Frosted glass dialog with backdrop blur, unified typography and actions |
| **Confirmation Alert** | `VagabondDialog.showConfirmation(...)` | Helper for standard alert/confirmation dialogs |
| **Bottom Sheet** | `VagabondBottomSheet` | Modal bottom sheet with blur (20,20), rounded corners (24), and drag handle |
| **Floating SnackBar** | `CustomSnackBar` / `VagabondSnackBar` | Floating glassmorphic notification for success, error, warning, info |
| **App Bar** | `VagabondAppBar` / `CustomAppBar` | Transparent AppBar with unified typography, back navigation, and actions |
| **Glass Card** | `GlassCard` / `VagabondGlassCard` | Frosted card with ImageFilter blur (10, 10) and subtle border |
| **Scaffold & Background** | `VagabondScaffold`, `VagabondBackground` | Standard screen layout container with the signature Vagabond background gradient |
| **List Tile & Divider** | `MenuListItem` / `VagabondListTile`, `VagabondDivider` | Settings/menu item with leading icon container and subtle divider |
| **Auth Header** | `AuthHeader` / `VagabondAuthHeader` | Circular icon header with large bold title and subtitle |
| **Verified Badge** | `VagabondVerifiedBadge` | Standard verified blue/indigo checkmark |
| **User Avatar** | `VagabondAvatar` | Circular avatar with primary ring border and fallback initials |
| **Loading Indicator** | `VagabondLoadingIndicator` | Standard indigo circular indicator with optional full-screen overlay |
| **Empty State** | `VagabondEmptyState` | Standardized empty placeholder with icon, title, and action |
| **Error State** | `VagabondErrorState` | Standardized error placeholder with retry button |

---

## 🚀 Quick Usage

### 1. Installation
In your `pubspec.yaml`:
```yaml
dependencies:
  vagabonbd_ui_package:
    path: ../vagabonbd_ui_package
```

### 2. Import
```dart
import 'package:vagabonbd_ui_package/vagabonbd_ui_package.dart';
```

### 3. Application Theme
```dart
MaterialApp.router(
  title: 'Vagabond',
  theme: VagabondTheme.darkTheme,
  routerConfig: appRouter,
);
```

### 4. Dialog / Alert Example
```dart
VagabondDialog.showConfirmation(
  context: context,
  title: 'Delete Story',
  message: 'Are you sure you want to delete this story?',
  cancelText: 'Cancel',
  confirmText: 'Delete',
  isDestructive: true,
  onConfirm: () {
    // Delete action
  },
);
```

### 5. SnackBar Example
```dart
CustomSnackBar.showSuccess(context, 'Profile updated successfully!');
CustomSnackBar.showError(context, 'Failed to connect to server');
CustomSnackBar.showWarning(context, 'Session expiring soon');
```
