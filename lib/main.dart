import 'package:betspae/Core/CoreFolder/AppConfig.dart';
import 'package:betspae/Core/CoreFolder/Manager/shared_preferences.dart';
import 'package:betspae/Core/CoreFolder/app.locator.dart';
import 'package:betspae/Core/CoreFolder/app.router.dart';
import 'package:betspae/Core/Theme/theme_service.dart';
import 'package:betspae/Core/Theme/theme_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_native_splash/flutter_native_splash.dart';

final navigate = locator<NavigationService>();

Future<void> main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light));
  await setupLocator();
  await locator<SharedPreferencesService>().initilize();
  final themeViewModel = locator<ThemeViewModel>();
  await themeViewModel.initialize(locator<SharedPreferencesService>());
  runApp(const MyApp());
}

// FlutterNativeSplash.remove();
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  void initialization() async {
    print('ready in 3...');
    await Future.delayed(const Duration(seconds: 1));
    print('ready in 2...');
    await Future.delayed(const Duration(seconds: 1));
    print('ready in 1...');
    await Future.delayed(const Duration(seconds: 1));
    print('go!');
    FlutterNativeSplash.remove();
  }

  @override
  void initState() {
    super.initState();
    initialization();
  }

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ThemeViewModel>.reactive(
      viewModelBuilder: () => locator<ThemeViewModel>(),
      disposeViewModel: false,
      builder: (context, viewModel, _) {
        return OverlaySupport.global(
          child: ScreenUtilInit(
            designSize: const Size(414, 781),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (_, __) => KeyboardVisibilityProvider(
              child: MaterialApp(
                title: 'Betspae',
                debugShowCheckedModeBanner: false,
                theme: ThemeService.lightTheme(),
                darkTheme: ThemeService.darkTheme(),
                themeMode: viewModel.themeMode,
                initialRoute: SharedPreferencesService.instance.isLoggedIn
                    ? Routes.dashboardView
                    : Routes.onboardView,
                navigatorKey: StackedService.navigatorKey,
                navigatorObservers: [StackedService.routeObserver],
                onGenerateRoute: StackedRouter().onGenerateRoute,
                localizationsDelegates: AppConfig.localizationsDelegates,
                supportedLocales: AppConfig.locals,
              ),
            ),
          ),
        );
      },
    );
  }
}
