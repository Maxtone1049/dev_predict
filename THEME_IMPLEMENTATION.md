# Dark/Light Theme Implementation Guide

## Overview
A complete dark/light theme system has been implemented for Betspae with:
- ✅ Dynamic theme switching (Light, Dark, System)
- ✅ Persistent theme preference storage
- ✅ Device settings integration (System mode)
- ✅ Theme toggle in Profile settings
- ✅ Full app-wide theme support

## Files Created/Modified

### New Files
1. **lib/Core/Theme/theme_service.dart**
   - Defines light and dark theme configurations
   - Uses existing AppColors for consistency

2. **lib/Core/Theme/theme_viewmodel.dart**
   - Manages theme state using Stacked ViewModel
   - Handles persistence via SharedPreferences
   - Provides `ThemeMode` and utility methods

3. **lib/Common/Theme/theme_toggle_widget.dart**
   - Reusable theme toggle widget
   - Can be used with popup menu or simple button
   - Updates theme across the app

### Modified Files
1. **lib/Core/CoreFolder/app.dart**
   - Added `ThemeViewModel` to dependency injection

2. **lib/main.dart**
   - Integrated `ThemeViewModel` with `ViewModelBuilder`
   - App now reactively updates theme on changes

3. **lib/ui/dashboard/Profile/widgets/profile_widgets.dart**
   - Added `ThemeMenuItem` class for theme selection
   - Integrated into profile menu with Light/Dark/System options

## How It Works

### Theme State Management
- Theme preference is saved to SharedPreferences with key: `app_theme_mode`
- Values: 'light', 'dark', 'system'
- ThemeViewModel loads saved preference on app startup

### Using in Your Screens

#### Option 1: Auto Theme Toggle Button
```dart
import 'package:betspae/Common/Theme/theme_toggle_widget.dart';

// Simple toggle button in AppBar
appBar: AppBar(
  actions: [
    ThemeToggleWidget(usePopupMenu: false),
  ],
),

// Or popup menu with all options
appBar: AppBar(
  actions: [
    ThemeToggleWidget(usePopupMenu: true),
  ],
),
```

#### Option 2: Manual Control
```dart
import 'package:betspae/Core/Theme/theme_viewmodel.dart';
import 'package:stacked/stacked.dart';

ViewModelBuilder<ThemeViewModel>.reactive(
  viewModelBuilder: () => locator<ThemeViewModel>(),
  builder: (context, viewModel, _) {
    return IconButton(
      icon: Icon(viewModel.isDarkMode ? Icons.dark_mode : Icons.light_mode),
      onPressed: viewModel.toggleTheme,
    );
  },
)
```

#### Option 3: Set Specific Theme
```dart
final themeViewModel = locator<ThemeViewModel>();
await themeViewModel.setThemeMode(ThemeMode.dark);
```

## Theme Colors

### Light Theme
- Background: `AppColors.grey50` (light grey)
- Surface: `Colors.white`
- Primary Text: `AppColors.primary` (dark navy)
- AppBar: White with dark icons

### Dark Theme
- Background: `AppColors.darkBlue`
- Surface: `AppColors.cardDark` (dark grey/black)
- Primary Text: `AppColors.textPrimary` (off-white)
- AppBar: Navy with green accent icons

## Integration Points

### Profile Screen (Already Integrated)
- Users can toggle theme from Profile → Theme menu
- Three options: Light, Dark, System
- Checkmark shows current selection

### System Theme
- When "System" is selected, app follows device settings
- Respects device dark mode preference
- Checked at runtime using `MediaQuery.platformBrightness`

## Persistence

Theme selection is automatically saved and restored:
- Device restart: Theme preference persists
- App restart: Loads saved theme on startup
- Default: System (follows device settings if no preference saved)

## Customization

To modify theme colors, edit `lib/Core/Theme/theme_service.dart`:
- Update `lightTheme()` for light mode colors
- Update `darkTheme()` for dark mode colors
- All colors reference `AppColors` constants for consistency
