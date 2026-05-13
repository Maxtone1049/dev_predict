import 'package:betspae/Core/CoreFolder/Manager/shared_preferences.dart';
import 'package:betspae/Core/Network/Network_Service.dart';
import 'package:betspae/Core/Theme/theme_viewmodel.dart';
import 'package:betspae/Core/api/authApi.dart';
import 'package:betspae/Core/api/worksApi.dart';
import 'package:betspae/Core/bethelpers/contract/Contract_implementation.dart';
import 'package:betspae/Core/bethelpers/repository/respository_implementation.dart';
import 'package:betspae/Core/bethelpers/viewmodel/auth_viewmodel.dart';
import 'package:betspae/Core/bethelpers/viewmodel/profile_viewmodel.dart';
import 'package:betspae/ui/auth/loginview.dart';
import 'package:betspae/ui/auth/otp_view.dart';
import 'package:betspae/ui/auth/signupview.dart';
import 'package:betspae/ui/auth/reset_password_veiw.dart';
import 'package:betspae/ui/dashboard/HomeView/Views/monthly_plan_view.dart';
import 'package:betspae/ui/dashboard/HomeView/Views/payment_plans_view.dart';
import 'package:betspae/ui/dashboard/HomeView/Views/week_odds.dart';
import 'package:betspae/ui/dashboard/Profile/edit_profile_view.dart';
import 'package:betspae/ui/dashboard/dashboard_viewModel.dart';
import 'package:betspae/ui/dashboard/dashboardview.dart';
import 'package:betspae/ui/splash/onboard_view.dart';
import 'package:betspae/ui/splash/splashscreen.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';

@StackedApp(
  routes: [
    MaterialRoute(page: SplashScreenView, initial: false),
    MaterialRoute(page: DashboardView, initial: false),
    MaterialRoute(page: LoginView, initial: false),
    MaterialRoute(page: Signupview, initial: false),
    MaterialRoute(page: ResetPasswordView, initial: false),
    MaterialRoute(page: OtpView, initial: false),
    MaterialRoute(page: OnboardView, initial: true),
    MaterialRoute(
      page: PaymentPlansView,
    ),
    MaterialRoute(
      page: EditProfileView,
    ),
    MaterialRoute(
      page: MonthlyPlanView,
    ),
    MaterialRoute(
      page: WeeklyOddsView,
    ),
  ],
  dependencies: [
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: DialogService),
    LazySingleton(classType: SnackbarService),
    LazySingleton(classType: SharedPreferencesService),
    LazySingleton(classType: DashboardViewModel),
    LazySingleton(classType: AuthApi),
    LazySingleton(classType: WorkApi),
    LazySingleton(classType: NetworkService),
    LazySingleton(classType: AuthContractsImpl),
    LazySingleton(classType: AuthRepoImpl),
    LazySingleton(classType: AuthViewModel),
    LazySingleton(classType: ProfileViewmodel),
    LazySingleton(classType: ThemeViewModel),
  ],
  logger: StackedLogger(),
)
class App {}
