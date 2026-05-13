# Theme Implementation Checklist

## ✅ Completed Theme Integration

### Core Framework
- ✅ **ThemeService** (`lib/Core/Theme/theme_service.dart`)
  - Light theme definitions
  - Dark theme definitions
  - Material 3 design

- ✅ **ThemeViewModel** (`lib/Core/Theme/theme_viewmodel.dart`)
  - Theme state management using Stacked
  - Persistence via SharedPreferences
  - Theme mode toggle & setter

- ✅ **ThemeHelper** (`lib/Core/Theme/theme_helper.dart`)
  - Color mapping utilities
  - BuildContext extensions
  - Theme detection helpers

- ✅ **Theme Toggle Widget** (`lib/Common/Theme/theme_toggle_widget.dart`)
  - Simple button toggle
  - Popup menu with options
  - Reusable across app

### App Core
- ✅ **main.dart**
  - ThemeViewModel initialization
  - ViewModelBuilder wrapper
  - Theme mode reactive updates

- ✅ **app.dart**
  - ThemeViewModel in dependency injection
  - Registered as LazySingleton

### UI Components
- ✅ **BodyWidget** (`lib/Common/Body/BodyWidget.dart`)
  - Theme-aware background colors
  - Theme-aware AppBar styling
  - Theme-aware loader overlay
  - Reactive ViewModelBuilder wrapper

### Screens (Fully Updated)
- ✅ **DashboardView** (`lib/ui/dashboard/dashboardview.dart`)
  - Theme-aware bottom navigation
  - Theme-aware background
  - Theme-aware container colors

- ✅ **ProfileView** (`lib/ui/dashboard/Profile/profile_view.dart`)
  - Theme menu in settings
  - ThemeMenuItem widget
  - Light/Dark/System options

- ✅ **LoginView** (`lib/ui/auth/loginview.dart`)
  - Theme-aware AppBar colors
  - Theme-aware backgrounds
  - Uses BodyWidget

- ✅ **SignupView** (`lib/ui/auth/signupview.dart`)
  - Theme-aware AppBar colors
  - Theme-aware backgrounds
  - Uses BodyWidget

---

## 📝 Screens Needing Manual Updates

### High Priority (Critical Screens)

#### 1. OnboardView
- **File**: `lib/ui/splash/onboard_view.dart`
- **Status**: ⏳ Pending
- **Changes needed**:
  - Wrap with `ViewModelBuilder<ThemeViewModel>`
  - Replace hardcoded colors with `ThemeHelper`
  - Update background colors
  - Update text colors

#### 2. HomeView
- **File**: `lib/ui/dashboard/HomeView/homeview.dart`
- **Status**: ⏳ Pending
- **Changes needed**:
  - Apply theme colors to cards
  - Update text styling
  - Theme-aware gradients

#### 3. OtpView
- **File**: `lib/ui/auth/otp_view.dart`
- **Status**: ⏳ Pending
- **Changes needed**:
  - Wrap with `ViewModelBuilder<ThemeViewModel>`
  - Update AppBar colors
  - Update background colors

#### 4. ForgotPasswordView
- **File**: `lib/ui/auth/forgot_password.dart`
- **Status**: ⏳ Pending
- **Changes needed**:
  - Integrate ThemeViewModel
  - Update form colors
  - Theme-aware AppBar

#### 5. ResetPasswordView
- **File**: `lib/ui/auth/reset_password_veiw.dart`
- **Status**: ⏳ Pending
- **Changes needed**:
  - Integrate ThemeViewModel
  - Update form styling
  - Theme-aware backgrounds

### Medium Priority (Dashboard Subpages)

#### 6. AccessCode View
- **File**: `lib/ui/dashboard/AccessCode/access_view.dart`
- **Status**: ⏳ Pending

#### 7. InfoView
- **File**: `lib/ui/dashboard/Information/info_view.dart`
- **Status**: ⏳ Pending

#### 8. ContactView
- **File**: `lib/ui/dashboard/Contact/contact_view.dart`
- **Status**: ⏳ Pending

#### 9. PaymentPlansView
- **File**: `lib/ui/dashboard/HomeView/Views/payment_plans_view.dart`
- **Status**: ⏳ Pending

#### 10. EditProfileView
- **File**: `lib/ui/dashboard/Profile/edit_profile_view.dart`
- **Status**: ⏳ Pending

### Low Priority (Sub-Views)

#### 11-15. HomeView Sub-Screens
- `monthly_plan_view.dart`
- `free_bet_tips.dart`
- `fixed_odds_view.dart`
- `week_odds.dart`
- Other HomeView sub-components

---

## 🔄 How to Update Each Screen

### Template for Screen Updates

```dart
// Step 1: Add imports
import 'package:betspae/Core/CoreFolder/app.locator.dart';
import 'package:betspae/Core/Theme/theme_helper.dart';
import 'package:betspae/Core/Theme/theme_viewmodel.dart';
import 'package:stacked/stacked.dart';

// Step 2: Wrap build method
@override
Widget build(BuildContext context) {
  return ViewModelBuilder<ThemeViewModel>.reactive(
    viewModelBuilder: () => locator<ThemeViewModel>(),
    disposeViewModel: false,
    builder: (context, themeViewModel, _) {
      // Step 3: Use theme colors
      return Scaffold(
        backgroundColor: ThemeHelper.getBackgroundColor(
          context,
          themeViewModel.themeMode,
        ),
        appBar: AppBar(
          backgroundColor: ThemeHelper.getColor(
            context,
            'appBar',
            themeViewModel.themeMode,
          ),
        ),
        body: Container(
          color: ThemeHelper.getColor(
            context,
            'surface',
            themeViewModel.themeMode,
          ),
          child: Text(
            'Hello',
            style: TextStyle(
              color: ThemeHelper.getTextColor(
                context,
                themeViewModel.themeMode,
              ),
            ),
          ),
        ),
      );
    },
  );
}
```

---

## 🧪 Testing Checklist

### Manual Testing

- [ ] Launch app in light mode (default)
- [ ] Navigate to each screen - colors look correct
- [ ] Go to Profile → Theme → Select "Dark"
- [ ] All screens update to dark theme
- [ ] Go back to light theme
- [ ] Close app and reopen - theme persists
- [ ] Set theme to "System"
- [ ] Change device dark mode - app updates

### Screens Testing

For each updated screen:
- [ ] Light theme colors are correct
- [ ] Dark theme colors are correct
- [ ] System mode follows device settings
- [ ] Theme changes update instantly
- [ ] No hardcoded colors visible

---

## 📊 Implementation Summary

### Statistics
- **Total Screens**: ~15
- **Completed**: 4 (27%)
- **Pending**: 11 (73%)
- **Theme Colors**: 12 color keys defined
- **Color Mappings**: 24 (12 light + 12 dark)

### Files Created
1. `lib/Core/Theme/theme_service.dart`
2. `lib/Core/Theme/theme_viewmodel.dart`
3. `lib/Core/Theme/theme_helper.dart`
4. `lib/Common/Theme/theme_toggle_widget.dart`
5. `THEME_IMPLEMENTATION.md`
6. `THEME_IMPLEMENTATION_GUIDE.md`
7. `THEME_CHECKLIST.md` (this file)

### Files Modified
1. `lib/main.dart` - Theme initialization
2. `lib/Core/CoreFolder/app.dart` - Added ThemeViewModel to locator
3. `lib/Common/Body/BodyWidget.dart` - Theme-aware colors
4. `lib/ui/dashboard/dashboardview.dart` - Theme integration
5. `lib/ui/dashboard/Profile/widgets/profile_widgets.dart` - Theme menu
6. `lib/ui/auth/loginview.dart` - Theme colors
7. `lib/ui/auth/signupview.dart` - Theme colors

---

## 🚀 Next Steps

### Immediate (This Session)
1. ✅ Create theme infrastructure
2. ✅ Update core components (BodyWidget, Dashboard)
3. ✅ Update auth screens (Login, Signup)
4. ✅ Add theme toggle to profile
5. ⏳ **TODO**: Update OnboardView
6. ⏳ **TODO**: Update HomeView
7. ⏳ **TODO**: Update OtpView

### Short Term (Soon)
8. Update remaining auth screens
9. Update dashboard sub-pages
10. Update home sub-views
11. Run comprehensive testing

### Long Term (Future)
12. Create unit tests for ThemeViewModel
13. Create widget tests for theme switching
14. Optimize theme performance if needed
15. Document custom component theming

---

## 🎯 Quick Update Guide

### For any screen not yet updated:

1. **Open the screen file**

2. **Add imports:**
```dart
import 'package:betspae/Core/CoreFolder/app.locator.dart';
import 'package:betspae/Core/Theme/theme_helper.dart';
import 'package:betspae/Core/Theme/theme_viewmodel.dart';
import 'package:stacked/stacked.dart';
```

3. **Wrap with ThemeViewModel:**
```dart
return ViewModelBuilder<ThemeViewModel>.reactive(
  viewModelBuilder: () => locator<ThemeViewModel>(),
  disposeViewModel: false,
  builder: (context, themeViewModel, _) {
    // Your UI
  },
);
```

4. **Replace colors:**
- `AppColors.white` → `ThemeHelper.getColor(context, 'surface', themeViewModel.themeMode)`
- `AppColors.black` → `ThemeHelper.getColor(context, 'primaryText', themeViewModel.themeMode)`
- Background → `ThemeHelper.getBackgroundColor(context, themeViewModel.themeMode)`

5. **Test the screen** in both light and dark modes

---

## 💡 Pro Tips

### Color Naming
- Use semantic names: 'primaryText' instead of 'darkText'
- This makes dark/light swapping easier

### Performance
- Cache `themeViewModel.themeMode` if using many times
- Use extensions: `context.getBackgroundColor(themeMode)` is cleaner

### Testing
- Use device dark mode setting to test "System" theme
- Test theme persistence by closing/reopening app

### Common Mistakes
- ❌ Forgetting `disposeViewModel: false`
- ❌ Not passing `themeMode` to color functions
- ❌ Mixing hardcoded colors with theme colors
- ❌ Not wrapping BodyWidget consumers

---

## 📞 Reference

**Color Keys Available:**
```
'background'  'surface'     'appBar'      'appBarText'
'primaryText' 'secondaryText' 'tertiaryText' 'divider'
'icon'        'card'        'bottomNav'   'loader'
'overlay'
```

**Quick Methods:**
```dart
themeViewModel.themeMode           // Get current theme mode
themeViewModel.isDarkMode          // Check if dark
themeViewModel.toggleTheme()       // Toggle between modes
themeViewModel.setThemeMode(mode)  // Set specific theme
ThemeHelper.isDarkTheme()          // Check if dark theme active
```

---

## ✨ Progress Tracker

- [x] Infrastructure setup
- [x] BodyWidget integration
- [x] Dashboard integration
- [x] Auth screens (Login/Signup)
- [x] Profile theme menu
- [ ] OnboardView
- [ ] HomeView
- [ ] OtpView
- [ ] ForgotPasswordView
- [ ] ResetPasswordView
- [ ] AccessCodeView
- [ ] InfoView
- [ ] ContactView
- [ ] PaymentPlansView
- [ ] EditProfileView
- [ ] Sub-view components
- [ ] Full app testing
- [ ] Documentation complete
- [ ] Bug fixes
- [ ] Performance optimization

**Overall Progress: 27% Complete** ✅🔄⏳
