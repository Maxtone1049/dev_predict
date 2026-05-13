// import 'package:betspae/Core/CoreFolder/app.locator.dart';
import 'package:betspae/Core/CoreFolder/app.locator.dart';
import 'package:betspae/Core/api/authApi.dart';
import 'package:betspae/Core/api/worksApi.dart';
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

import 'Contract.dart';

@lazySingleton
class AuthContractsImpl implements AuthContracts {
  final api = locator<AuthApi>();
  final work = locator<WorkApi>();

  @override
  Future<LoginResponseModel> login(LoginModelEntity loginEntity) async {
    return await api.login(loginEntity);
  }

  @override
  Future<RegisterResponseModel> register(
      RegisterModelEntity registerUser) async {
    return await api.register(registerUser);
  }

  @override
  Future<List<GetAllPredictionResModel>> tipFree() async {
    return await work.tipForFree();
  }

  @override
  Future<GetPaidTipsResponseModel> tipPaid() async {
    return await work.tipForPaid();
  }

  @override
  Future<GetUserProfileResponseModel> detailUser() async {
    return await api.userDetail();
  }

  @override
  Future<RegisterResponseModel> validateCode(
      ValidateCodeModelEntity codeValidate) async {
    return await work.validate(codeValidate);
  }

  @override
  Future<RegisterResponseModel> forgotmail(
      ForgotEmailModelEntity mailForget) async {
    return await work.passForget(mailForget);
  }

  @override
  Future<RegisterResponseModel> resetpassword(
      ResetPasswordModelEntity resetPass) async {
    return await api.resetPass(resetPass);
  }

  @override
  Future<RegisterResponseModel> validateToken(
      ValidateEmailModelEntity emailToken) async {
    return await api.validateCode(emailToken);
  }

  @override
  Future<PaymentStatusResModel> getPaymentStatus(String payId) async =>
      await work.getPaymentStatusNow(payId);

  @override
  Future<List<PlanResModel>> getPlans() async => await work.getBetPlan();

  @override
  Future<SubscribeTypeResModel> getSubStatus() async =>
      await work.getSubStatus();

  @override
  Future<SubscribePlanResModel> subscribe(SubscribePlanModel model) async =>
      await work.subscribePlan(model);

  @override
  Future<UpdateProfileResModel> profileUpdate(
          UpdateProfileModel change) async =>
      await work.profileUpdate(change);
}
