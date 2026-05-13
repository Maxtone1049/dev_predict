import 'package:betspae/Core/CoreFolder/Manager/shared_preferences.dart';
import 'package:betspae/Core/CoreFolder/app.locator.dart';
import 'package:betspae/Core/CoreFolder/app.router.dart';
import 'package:betspae/Core/apputils/app_ui_components.dart';
import 'package:betspae/Core/bethelpers/model/forgot_email_model_entity/forgot_email_model_entity.dart';
import 'package:betspae/Core/bethelpers/model/login_model_entity/login_model_entity.dart';
import 'package:betspae/Core/bethelpers/model/login_response_model/login_response_model.dart';
import 'package:betspae/Core/bethelpers/model/register_model_entity/register_model_entity.dart';
import 'package:betspae/Core/bethelpers/model/register_response_model/register_response_model.dart';
import 'package:betspae/Core/bethelpers/model/reset_password_model_entity/reset_password_model_entity.dart';
import 'package:betspae/Core/bethelpers/model/validate_email_model_entity/validate_email_model_entity.dart';
import 'package:betspae/Core/bethelpers/repository/respository_implementation.dart';
import 'package:betspae/Core/bethelpers/viewmodel/profile_viewmodel.dart';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:stacked/stacked.dart';
import '../../CoreFolder/app.logger.dart';
// import '../../CoreFolder/app.router.dart';
import '../../router/page_router.dart';

class AuthViewModel extends BaseViewModel {
  final BuildContext? context;
  final logger = getLogger('AuthViewModel');
  final repositoryImply = AuthRepoImpl();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  GlobalKey<FormState> otpKey = GlobalKey<FormState>();
  GlobalKey<FormState> loginKey = GlobalKey<FormState>();
  GlobalKey<FormState> signUpKey = GlobalKey<FormState>();
  GlobalKey<FormState> nameTagKey = GlobalKey<FormState>();
  GlobalKey<FormState> pinKey = GlobalKey<FormState>();
  GlobalKey<FormState> emailKey = GlobalKey<FormState>();
  GlobalKey<FormState> resetOtp = GlobalKey<FormState>();
  GlobalKey<FormState> resetPass = GlobalKey<FormState>();
  GlobalKey<FormState> emailToken = GlobalKey<FormState>();
  bool _passwordVisibility = true;
  bool get passwordVisibility => _passwordVisibility;
  bool _confirmPasswordVisibility = true;
  bool get confirmPasswordVisibility => _confirmPasswordVisibility;

  String? _error;
  String? get merror => _error;
  void togglePasswordVisibility() {
    _passwordVisibility = !_passwordVisibility;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    _confirmPasswordVisibility = !_confirmPasswordVisibility;
    notifyListeners();
  }

  AuthViewModel({this.context});
  RegisterResponseModel? get registrationResponse => _registrationResponse;
  RegisterResponseModel? _registrationResponse;
  LoginResponseModel? get loginResponse => _loginResponse;
  LoginResponseModel? _loginResponse;

  bool? _isLoading;
  bool? get isLoading => _isLoading;
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();

  final _session = locator<SharedPreferencesService>();

  Future<void> signUpUser(RegisterModelEntity registerEntity, contxt) async {
    try {
      _isLoading = true;
      _registrationResponse = await runBusyFuture(
          repositoryImply.register(registerEntity),
          throwException: true);
      _isLoading = false;
      AppUiComponents.triggerNotification(
        "Otp Sent",
        error: false,
      );
      await loginUser(
          LoginModelEntity(
              email: registerEntity.email, password: registerEntity.password),
          contxt);
    } catch (e) {
      _isLoading = false;
      logger.d(e);
      AppUiComponents.triggerNotification(e.toString(), error: true);
    }
    notifyListeners();
  }

  Future<void> loginUser(LoginModelEntity loginEntity, contxt) async {
    try {
      _isLoading = true;
      _loginResponse = await runBusyFuture(repositoryImply.login(loginEntity),
          throwException: true);
      SharedPreferencesService.instance.isLoggedIn = true;
      _session.authToken = _loginResponse!.token!;
      _isLoading = false;
      AppUiComponents.triggerNotification("Login Successfull");
      await ProfileViewmodel().userInfo(contxt);
      await PageRouter.pushNamed(Routes.dashboardView);
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      logger.d("$e");
      AppUiComponents.triggerNotification(e.toString(), error: true);
    }
    notifyListeners();
  }

  Future<void> logout(contxt) async {
    try {
      _isLoading = true;
      SharedPreferencesService.instance.isLoggedIn = false;
      SharedPreferencesService.instance.logOut();
      _isLoading = false;
      notifyListeners();
      await PageRouter.pushReplacement(Routes.loginView);
    } catch (e) {
      _isLoading = false;
      AppUiComponents.triggerNotification(e.toString(), error: true);
    }
    notifyListeners();
  }

  Future<void> forgetPassword(
      ForgotEmailModelEntity forgetPasswordModelEntity) async {
    try {
      _isLoading = true;
      _registrationResponse = await runBusyFuture(
          repositoryImply.forgotmail(forgetPasswordModelEntity),
          throwException: true);
      _isLoading = false;
      await PageRouter.pushNamed(
        Routes.resetPasswordView,
        args: ResetPasswordViewArguments(
          email: forgetPasswordModelEntity.email!,
        ),
      );
      AppUiComponents.triggerNotification("OTP Sent", error: false);
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      logger.d(e);
      AppUiComponents.triggerNotification(e.toString(), error: true);
    }
    notifyListeners();
  }

  Future<void> resetPassword(
      ResetPasswordModelEntity resetPasswordModelEntity) async {
    try {
      _isLoading = true;
      _registrationResponse = await runBusyFuture(
          repositoryImply.resetpassword(resetPasswordModelEntity),
          throwException: true);
      _isLoading = false;
      await PageRouter.pushReplacement(Routes.signupview);
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      logger.d(e);
      AppUiComponents.triggerNotification(e.toString(), error: true);
    }
    notifyListeners();
  }

  Future<void> validateToken(
      ValidateEmailModelEntity emailToken, LoginModelEntity login) async {
    try {
      _isLoading = true;
      _registrationResponse = await runBusyFuture(
          repositoryImply.validateToken(emailToken),
          throwException: true);
      _isLoading = false;
      await loginUser(
          LoginModelEntity(email: login.email, password: login.password),
          context);
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      logger.d(e);
      AppUiComponents.triggerNotification(e.toString(), error: true);
    }
    notifyListeners();
  }
}
