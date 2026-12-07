/// The official design system and UI package for Vagabond.
///
/// Contains design tokens (colors, gradients, typography, themes) and
/// reusable components (buttons, text fields, search fields, dialogs,
/// bottom sheets, snackbars, app bars, cards, and feedback widgets).
library;

// Theme & Tokens
export 'src/theme/app_colors.dart';

export 'src/theme/app_gradients.dart';
export 'src/theme/app_theme.dart';

// Inputs
export 'src/widgets/inputs/custom_text_form_field.dart';
export 'src/widgets/inputs/search_input.dart';

// Buttons
export 'src/widgets/buttons/custom_button.dart';
export 'src/widgets/buttons/glass_button.dart';
export 'src/widgets/buttons/glass_icon_button.dart';
export 'src/widgets/buttons/danger_button.dart';

// Dialogs & Alerts
export 'src/widgets/dialogs/custom_dialog.dart';
export 'src/widgets/dialogs/custom_bottom_sheet.dart';

// Feedback & Alerts
export 'src/widgets/feedback/custom_snackbar.dart';
export 'src/widgets/feedback/loading_indicator.dart';
export 'src/widgets/feedback/empty_state.dart';
export 'src/widgets/feedback/error_state.dart';

// Cards & Containers
export 'src/widgets/cards/glass_card.dart';

// Layout & Scaffold
export 'src/widgets/layout/custom_app_bar.dart';
export 'src/widgets/layout/scaffold.dart';

// Tiles & Items
export 'src/widgets/tiles/menu_list_item.dart';

// Headers
export 'src/widgets/headers/auth_header.dart';

// Badges & Avatars
export 'src/widgets/badges/verified_badge.dart';
export 'src/widgets/badges/avatar.dart';
