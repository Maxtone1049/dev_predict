// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// StackedLocatorGenerator
// **************************************************************************

// ignore_for_file: public_member_api_docs, implementation_imports, depend_on_referenced_packages

import 'package:stacked_services/src/dialog/dialog_service.dart';
import 'package:stacked_services/src/navigation/navigation_service.dart';
import 'package:stacked_services/src/snackbar/snackbar_service.dart';
import 'package:stacked_shared/stacked_shared.dart';

import '../../ui/dashboard/dashboard_viewModel.dart';
import '../Network/Network_Service.dart';
import '../Theme/theme_viewmodel.dart';
import '../api/authApi.dart';
import '../api/worksApi.dart';
import '../bethelpers/contract/Contract_implementation.dart';
import '../bethelpers/repository/respository_implementation.dart';
import '../bethelpers/viewmodel/auth_viewmodel.dart';
import '../bethelpers/viewmodel/profile_viewmodel.dart';
import 'Manager/shared_preferences.dart';

final locator = StackedLocator.instance;

Future<void> setupLocator({
  String? environment,
  EnvironmentFilter? environmentFilter,
}) async {
// Register environments
  locator.registerEnvironment(
      environment: environment, environmentFilter: environmentFilter);

// Register dependencies
  locator.registerLazySingleton(() => NavigationService());
  locator.registerLazySingleton(() => DialogService());
  locator.registerLazySingleton(() => SnackbarService());
  locator.registerLazySingleton(() => SharedPreferencesService());
  locator.registerLazySingleton(() => DashboardViewModel());
  locator.registerLazySingleton(() => AuthApi());
  locator.registerLazySingleton(() => WorkApi());
  locator.registerLazySingleton(() => NetworkService());
  locator.registerLazySingleton(() => AuthContractsImpl());
  locator.registerLazySingleton(() => AuthRepoImpl());
  locator.registerLazySingleton(() => AuthViewModel());
  locator.registerLazySingleton(() => ProfileViewmodel());
  locator.registerLazySingleton(() => ThemeViewModel());
}
