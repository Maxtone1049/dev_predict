import 'package:betspae/Core/Network/Network_Service.dart';
import 'package:betspae/Core/Network/UrlPath.dart';
import 'package:betspae/Core/bethelpers/model/change_password_model_entity/change_password_model_entity.dart';
import 'package:betspae/Core/bethelpers/model/forgot_email_model_entity/forgot_email_model_entity.dart';
import 'package:betspae/Core/bethelpers/model/get_free_tips_response_model/get_all_prediction_res_model.dart';
import 'package:betspae/Core/bethelpers/model/get_paid_tips_response_model/get_paid_tips_response_model.dart';
import 'package:betspae/Core/bethelpers/model/register_response_model/register_response_model.dart';
import 'package:betspae/Core/bethelpers/model/validate_code_model_entity/validate_code_model_entity.dart';
import 'package:betspae/ui/dashboard/HomeView/model/payment_status_res_model.dart';
import 'package:betspae/ui/dashboard/HomeView/model/plan_res_model.dart';
import 'package:betspae/ui/dashboard/HomeView/model/subscribe_plan_model.dart';
import 'package:betspae/ui/dashboard/HomeView/model/subscribe_plan_res_model.dart';
import 'package:betspae/ui/dashboard/HomeView/model/subscribe_type_res_model.dart';
import 'package:betspae/ui/dashboard/Profile/model/update_profile_model.dart';
import 'package:betspae/ui/dashboard/Profile/model/update_profile_res_model.dart';
import 'package:injectable/injectable.dart';

import '../CoreFolder/app.locator.dart';
import '../CoreFolder/app.logger.dart';

@lazySingleton
class WorkApi {
  final logger = getLogger('WorkApi');
  final _service = locator<NetworkService>();

  Future<List<GetAllPredictionResModel>> tipForFree() async {
    try {
      final response =
          await _service.call(UrlConfig.getFreeTips, RequestMethod.get);
      return (response.data as List)
          .map((e) => GetAllPredictionResModel.fromJson(e))
          .toList();
    } catch (e) {
      logger.d(e);
      rethrow;
    }
  }

  Future<List<PlanResModel>> getBetPlan() async {
    try {
      final response =
          await _service.call(UrlConfig.getPlans, RequestMethod.get);
      return (response.data as List)
          .map((e) => PlanResModel.fromJson(e))
          .toList();
    } catch (e) {
      logger.d(e);
      rethrow;
    }
  }

  // function to subscribe to a plan
  Future<SubscribePlanResModel> subscribePlan(SubscribePlanModel model) async {
    try {
      final response = await _service.call(
        UrlConfig.subscribePlan,
        RequestMethod.post,
        data: model.toJson(),
      );
      return SubscribePlanResModel.fromJson(response.data);
    } catch (e) {
      logger.d("This is an error $e");
      rethrow;
    }
  }

  Future<GetPaidTipsResponseModel> tipForPaid() async {
    try {
      final response =
          await _service.call(UrlConfig.getPaidTips, RequestMethod.get);
      return GetPaidTipsResponseModel.fromJson(response.data);
    } catch (e) {
      logger.d("This is an error $e");
      rethrow;
    }
  }

  Future<SubscribeTypeResModel> getSubStatus() async {
    try {
      final response =
          await _service.call(UrlConfig.getSubStatus, RequestMethod.get);
      return SubscribeTypeResModel.fromJson(response.data);
    } catch (e) {
      logger.d("This is an error $e");
      rethrow;
    }
  }

  Future<PaymentStatusResModel> getPaymentStatusNow(String payId) async {
    try {
      final response = await _service.call(
          "${UrlConfig.getPaymentStatusNow}/$payId", RequestMethod.get);
      return PaymentStatusResModel.fromJson(response.data);
    } catch (e) {
      logger.d("This is an error $e");
      rethrow;
    }
  }

  Future<RegisterResponseModel> validate(
      ValidateCodeModelEntity validate) async {
    try {
      final response = await _service
          .call(UrlConfig.getCode, RequestMethod.post, data: validate.toJson());
      return RegisterResponseModel.fromJson(response.data);
    } catch (e) {
      logger.d("This is an error $e");
      rethrow;
    }
  }

  Future<RegisterResponseModel> passForget(ForgotEmailModelEntity pass) async {
    try {
      final response = await _service.call(
          UrlConfig.forgetPassword, RequestMethod.post,
          data: pass.toJson());
      return RegisterResponseModel.fromJson(response.data);
    } catch (e) {
      logger.d("This is an error $e");
      rethrow;
    }
  }

  Future<RegisterResponseModel> changePass(
      ChangePasswordModelEntity change) async {
    try {
      final response = await _service.call(
          UrlConfig.changePass, RequestMethod.post,
          data: change.toJson());
      return RegisterResponseModel.fromJson(response.data);
    } catch (e) {
      logger.d("This is an error $e");
      rethrow;
    }
  }

//  Function To Update Users Profile
  Future<UpdateProfileResModel> profileUpdate(UpdateProfileModel change) async {
    try {
      final response = await _service.call(
          UrlConfig.updateProfile, RequestMethod.put,
          data: change.toJson());
      return UpdateProfileResModel.fromJson(response.data);
    } catch (e) {
      logger.d("This is an error $e");
      rethrow;
    }
  }
}
