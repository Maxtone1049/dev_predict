import 'package:betspae/Core/bethelpers/model/forgot_email_model_entity/forgot_email_model_entity.dart';
import 'package:betspae/Core/bethelpers/model/get_free_tips_response_model/get_all_prediction_res_model.dart';
import 'package:betspae/Core/bethelpers/model/get_paid_tips_response_model/get_paid_tips_response_model.dart';
import 'package:betspae/Core/bethelpers/model/get_user_profile_response_model/get_user_profile_response_model.dart';
import 'package:betspae/Core/bethelpers/model/login_model_entity/login_model_entity.dart';
import 'package:betspae/Core/bethelpers/model/login_response_model/login_response_model.dart';
import 'package:betspae/Core/bethelpers/model/register_model_entity/register_model_entity.dart';
import 'package:betspae/Core/bethelpers/model/register_response_model/register_response_model.dart';
import 'package:betspae/Core/bethelpers/model/reset_password_model_entity/reset_password_model_entity.dart';
import 'package:betspae/Core/bethelpers/model/validate_code_model_entity/validate_code_model_entity.dart';
import 'package:betspae/Core/bethelpers/model/validate_email_model_entity/validate_email_model_entity.dart';
import 'package:betspae/ui/dashboard/HomeView/model/payment_status_res_model.dart';
import 'package:betspae/ui/dashboard/HomeView/model/plan_res_model.dart';
import 'package:betspae/ui/dashboard/HomeView/model/subscribe_plan_model.dart';
import 'package:betspae/ui/dashboard/HomeView/model/subscribe_plan_res_model.dart';
import 'package:betspae/ui/dashboard/HomeView/model/subscribe_type_res_model.dart';
import 'package:betspae/ui/dashboard/Profile/model/update_profile_model.dart';
import 'package:betspae/ui/dashboard/Profile/model/update_profile_res_model.dart';
import 'package:injectable/injectable.dart';

import '../../CoreFolder/Manager/shared_preferences.dart';
import '../../CoreFolder/app.locator.dart';
import '../contract/Contract_implementation.dart';
import 'Respository.dart';

@lazySingleton
class AuthRepoImpl implements AuthRepo {
  final session = locator<SharedPreferencesService>();
  final contract = locator<AuthContractsImpl>();

  @override
  Future<LoginResponseModel> login(LoginModelEntity loginRequestEntity) async {
    final response = await contract.login(loginRequestEntity);
    session.isLoggedIn = true;
    _chache(response);
    return response;
  }

  void _chache(data) {
    if (data != null) {
      session.authToken = data.token!;
      // session.usersData = data.user.toJson();
    }
  }

  @override
  Future<RegisterResponseModel> register(
      RegisterModelEntity registerUser) async {
    final response = await contract.register(registerUser);
    return response;
  }

  @override
  Future<List<GetAllPredictionResModel>> getFreeTips() async {
    final res = await contract.tipFree();
    return res;
  }

  @override
  Future<GetPaidTipsResponseModel> getPaidTips() async {
    final response = await contract.tipPaid();
    return response;
  }

  @override
  Future<GetUserProfileResponseModel> detailUser() async {
    final response = await contract.detailUser();
    return response;
  }

  @override
  Future<RegisterResponseModel> validateCode(
      ValidateCodeModelEntity codeValidate) async {
    final response = await contract.validateCode(codeValidate);
    return response;
  }

  @override
  Future<RegisterResponseModel> forgotmail(
      ForgotEmailModelEntity mailForget) async {
    final response = await contract.forgotmail(mailForget);
    return response;
  }

  @override
  Future<RegisterResponseModel> resetpassword(
      ResetPasswordModelEntity resetPass) async {
    final response = await contract.resetpassword(resetPass);
    return response;
  }

  @override
  Future<RegisterResponseModel> validateToken(
      ValidateEmailModelEntity emailToken) async {
    final response = await contract.validateToken(emailToken);
    return response;
  }

  @override
  Future<PaymentStatusResModel> getPaymentStatus(String payId) async =>
      await contract.getPaymentStatus(payId);

  @override
  Future<List<PlanResModel>> getPlans() async => await contract.getPlans();

  @override
  Future<SubscribeTypeResModel> getSubStatus() async =>
      await contract.getSubStatus();

  @override
  Future<SubscribePlanResModel> subscribe(SubscribePlanModel model) async =>
      await contract.subscribe(model);

  @override
  Future<UpdateProfileResModel> profileUpdate(
          UpdateProfileModel change) async =>
      await contract.profileUpdate(change);
}
