# Theme Implementation Guide for Betspae App

## 🎨 Theme System Overview

The Betspae app now has a complete dark/light theme system that includes:
- ✅ Automatic theme switching (Light, Dark, System)
- ✅ Persistent user theme preference
- ✅ Device settings integration (System mode)
- ✅ Reactive theme updates across all screens
- ✅ Consistent color mappings for all UI elements

---

## 📁 Theme Files Structure

```
lib/Core/Theme/
├── theme_service.dart          # Theme definitions (light/dark)
├── theme_viewmodel.dart        # Theme state management
├── theme_helper.dart           # Color mappings & utilities
└── theme_toggle_widget.dart    # Theme toggle UI widget

lib/Common/Theme/
└── theme_toggle_widget.dart    # Reusable toggle button

lib/ui/dashboard/Profile/
└── widgets/profile_widgets.dart # Theme menu in settings
```

---

## 🔧 How to Implement Theme in Any Screen

### Method 1: Using BodyWidget (Easiest - Recommended)

The BodyWidget automatically applies theme colors. Just wrap your content:

```dart
import 'package:betspae/Common/Body/BodyWidget.dart';
import 'package:betspae/Common/Body/Model/BodyConfig.dart';

@override
Widget build(BuildContext context) {
  return BodyWidget(
    config: BodyConfig(
      showAppBar: true,
      appBarTitle: 'My Screen',
      child: YourContent(),
    ),
  );
}
```

**BodyWidget automatically provides:**
- Theme-aware background color
- Theme-aware AppBar color & text color
- Theme-aware overlay colors for loaders

---

### Method 2: Using ThemeHelper (For Custom Colors)

Use ThemeHelper when you need specific theme-aware colors:

```dart
import 'package:betspae/Core/Theme/theme_helper.dart';
import 'package:betspae/Core/Theme/theme_viewmodel.dart';
import 'package:stacked/stacked.dart';

Widget build(BuildContext context) {
  return ViewModelBuilder<ThemeViewModel>.reactive(
    viewModelBuilder: () => locator<ThemeViewModel>(),
    disposeViewModel: false,
    builder: (context, themeViewModel, _) {
      final backgroundColor = 
        ThemeHelper.getBackgroundColor(context, themeViewModel.themeMode);
      final textColor = 
        ThemeHelper.getTextColor(context, themeViewModel.themeMode);
      
      return Container(
        color: backgroundColor,
        child: Text('Hello', style: TextStyle(color: textColor)),
      );
    },
  );
}
```

---

### Method 3: Using Extension Methods (Cleanest)

Use the BuildContext extension for clean, readable code:

```dart
import 'package:betspae/Core/Theme/theme_helper.dart';

Widget build(BuildContext context) {
  return Container(
    color: context.getBackgroundColor(themeViewModel.themeMode),
    child: Text(
      'Hello',
      style: TextStyle(
        color: context.getTextColor(themeViewModel.themeMode, primary: true),
      ),
    ),
  );
}
```

---

## 🎨 Available Theme Colors

### Color Keys

```dart
// Use these keys with ThemeHelper.getColor(context, key, themeMode)

'background'      // Screen background
'surface'         // Card/surface background
'appBar'          // AppBar background
'appBarText'      // AppBar text color
'primaryText'     // Primary text color
'secondaryText'   // Secondary/dim text
'tertiaryText'    // Tertiary/very dim text
'divider'         // Dividers & borders
'icon'            // Icon colors
'card'            // Card backgrounds
'bottomNav'       // Bottom navigation bar
'loader'          // Loading indicator spinner
'overlay'         // Semi-transparent overlay
```

### Quick Reference

**Light Theme Colors:**
- Background: Light Grey
- Text: Navy/Dark colors
- AppBar: White
- Icons: Navy

**Dark Theme Colors:**
- Background: Dark Blue
- Text: Off-white/Light colors
- AppBar: Navy
- Icons: Green Accent

---

## 📝 Updated Screens

The following screens have been updated to be fully theme-aware:

✅ **Done:**
- ✅ Dashboard (main navigation)
- ✅ Profile Settings (with theme toggle)
- ✅ LoginView
- ✅ BodyWidget (used by most screens)
- ✅ Home View tabs

📝 **Manual Updates Needed:**
- SignupView
- ForgotPasswordView
- ResetPasswordView
- OtpView
- OnboardView
- HomeView sub-screens

---

## 🚀 Updating Remaining Screens

### Step 1: Import Theme Dependencies

```dart
import 'package:betspae/Core/CoreFolder/app.locator.dart';
import 'package:betspae/Core/Theme/theme_helper.dart';
import 'package:betspae/Core/Theme/theme_viewmodel.dart';
import 'package:stacked/stacked.dart';
```

### Step 2: Wrap with ThemeViewModel

```dart
@override
Widget build(BuildContext context) {
  return ViewModelBuilder<ThemeViewModel>.reactive(
    viewModelBuilder: () => locator<ThemeViewModel>(),
    disposeViewModel: false,
    builder: (context, themeViewModel, _) {
      // Your UI code here
      return Scaffold(...);
    },
  );
}
```

### Step 3: Replace Hardcoded Colors

**Before:**
```dart
Container(
  color: AppColors.white,
  child: Text('Hello', style: TextStyle(color: AppColors.black)),
)
```

**After:**
```dart
Container(
  color: ThemeHelper.getColor(context, 'surface', themeViewModel.themeMode),
  child: Text(
    'Hello',
    style: TextStyle(
      color: ThemeHelper.getTextColor(context, themeViewModel.themeMode),
    ),
  ),
)
```

---

## 🧪 Testing Theme Changes

### Test in Profile:
1. Go to Profile → Theme menu
2. Select Light, Dark, or System
3. See all screens update instantly

### Test System Mode:
1. Set theme to "System"
2. Change device dark mode settings
3. App should reflect device preference

### Test Persistence:
1. Set theme to Dark
2. Close and reopen app
3. Theme should remain Dark

---

## 🔄 Theme Toggle Widget

Add a quick theme toggle button anywhere in the app:

```dart
import 'package:betspae/Common/Theme/theme_toggle_widget.dart';

// Simple toggle button
appBar: AppBar(
  actions: [
    ThemeToggleWidget(usePopupMenu: false),
  ],
),

// Or with popup menu (Light/Dark/System options)
appBar: AppBar(
  actions: [
    ThemeToggleWidget(usePopupMenu: true),
  ],
),
```

---

## 💾 SharedPreferences Integration

Theme preference is automatically saved with key: `app_theme_mode`

Values:
- `'light'` → Light theme
- `'dark'` → Dark theme
- `'system'` → Follow device settings (default)

---

## 🎯 Best Practices

### DO:
✅ Use `ThemeHelper` for color lookups
✅ Use `BodyWidget` for screens with AppBar
✅ Use extension methods for cleaner code
✅ Check `themeViewModel.isDarkMode` for conditional rendering
✅ Use theme colors from AppColors where possible

### DON'T:
❌ Hardcode AppColors in widgets
❌ Ignore theme mode when setting colors
❌ Create custom color schemes outside theme_service.dart
❌ Forget to wrap screens with ViewModelBuilder when needed

---

## 🐛 Debugging Theme Issues

### Theme not changing?
- Check if screen is wrapped with `ViewModelBuilder<ThemeViewModel>`
- Verify `disposeViewModel: false` is set
- Check browser/device cache

### Colors not updating?
- Use `ThemeHelper.getColor()` instead of hardcoded AppColors
- Make sure you're passing `themeViewModel.themeMode` correctly
- Verify theme colors are defined in `theme_helper.dart`

### Profile theme menu not showing?
- Check `profile_widgets.dart` has `ThemeMenuItem` widget
- Verify `MenuSection` is rendering in profile
- Ensure `ThemeViewModel` is in app locator

---

## 📊 Color Mapping Reference

```dart
// Light Theme (Brightness.light)
{
  'background': AppColors.grey50,        // #F9FAFB
  'surface': AppColors.white,            // #FFFFFF
  'appBar': AppColors.white,             // #FFFFFF
  'appBarText': AppColors.primary,       // #020817
  'primaryText': AppColors.primary,      // #020817
  'secondaryText': AppColors.textlight,  // #514848
  'tertiaryText': AppColors.secondarytext, // #52575C
  'divider': AppColors.dividerColor,     // #EAEAE6
  'icon': AppColors.primary,             // #020817
  'card': AppColors.white,               // #FFFFFF
  'bottomNav': AppColors.white,          // #FFFFFF
  'loader': AppColors.black,             // #000000
}

// Dark Theme (Brightness.dark)
{
  'background': AppColors.darkBlue,      // #1E1E2C
  'surface': AppColors.cardDark,         // #111111
  'appBar': AppColors.navy,              // #0B0F1A
  'appBarText': AppColors.textPrimary,   // #F5F0E8
  'primaryText': AppColors.textPrimary,  // #F5F0E8
  'secondaryText': AppColors.textSecondary, // #8A94A6
  'tertiaryText': AppColors.textSecondary, // #8A94A6
  'divider': AppColors.divider,          // #1E2A3A
  'icon': AppColors.accent,              // #1AE071
  'card': AppColors.cardDark,            // #111111
  'bottomNav': AppColors.navy,           // #0B0F1A
  'loader': AppColors.accent,            // #1AE071
}
```

---

## 📞 Quick Reference

| Task | Code |
|------|------|
| Get theme mode | `themeViewModel.themeMode` |
| Check if dark | `themeViewModel.isDarkMode` |
| Get color | `ThemeHelper.getColor(context, 'key', themeMode)` |
| Get text color | `ThemeHelper.getTextColor(context, themeMode, primary: true)` |
| Toggle theme | `themeViewModel.toggleTheme()` |
| Set specific theme | `themeViewModel.setThemeMode(ThemeMode.dark)` |
| Use extension | `context.getBackgroundColor(themeMode)` |

---

## 🔗 Related Files

- Main app setup: `lib/main.dart`
- App configuration: `lib/Core/CoreFolder/app.dart`
- Color constants: `lib/assets/app_colors.dart`
- Body widget: `lib/Common/Body/BodyWidget.dart`
- Profile settings: `lib/ui/dashboard/Profile/profile_view.dart`
