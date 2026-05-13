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

abstract class AuthContracts {
  Future<RegisterResponseModel> register(RegisterModelEntity registerUser);
  Future<LoginResponseModel> login(LoginModelEntity loginEntity);
  Future<GetPaidTipsResponseModel> tipPaid();
  Future<List<GetAllPredictionResModel>> tipFree();
  Future<GetUserProfileResponseModel> detailUser();
  Future<RegisterResponseModel> validateCode(
      ValidateCodeModelEntity codeValidate);
       Future<RegisterResponseModel> resetpassword(
      ResetPasswordModelEntity resetPass);
  Future<RegisterResponseModel> forgotmail(
      ForgotEmailModelEntity mailForget);
  Future<RegisterResponseModel> validateToken(
      ValidateEmailModelEntity emailToken);
      Future<SubscribeTypeResModel> getSubStatus();
      Future<PaymentStatusResModel> getPaymentStatus(String payId);
      Future<List<PlanResModel>> getPlans();
      Future<SubscribePlanResModel> subscribe(SubscribePlanModel model);
      Future<UpdateProfileResModel> profileUpdate(UpdateProfileModel change);
}
