import 'package:betspae/Common/Sheets/BottomSheets.dart';
import 'package:betspae/Core/AppUtils/app_ui_components.dart';
import 'package:betspae/Core/CoreFolder/Manager/shared_preferences.dart';
import 'package:betspae/Core/CoreFolder/app.locator.dart';
import 'package:betspae/Core/CoreFolder/app.logger.dart';
import 'package:betspae/Core/CoreFolder/app.router.dart';
import 'package:betspae/Core/bethelpers/model/get_free_tips_response_model/get_all_prediction_res_model.dart';
import 'package:betspae/Core/bethelpers/model/get_paid_tips_response_model/get_paid_tips_response_model.dart';
import 'package:betspae/Core/bethelpers/model/get_user_profile_response_model/get_user_profile_response_model.dart';
import 'package:betspae/Core/bethelpers/model/register_response_model/register_response_model.dart';
import 'package:betspae/Core/bethelpers/model/validate_code_model_entity/validate_code_model_entity.dart';
import 'package:betspae/Core/bethelpers/repository/respository_implementation.dart';
import 'package:betspae/Core/router/page_router.dart';
import 'package:betspae/ui/dashboard/HomeView/Views/monthly_plan_view.dart';
import 'package:betspae/ui/dashboard/HomeView/Views/week_odds.dart';
import 'package:betspae/ui/dashboard/HomeView/model/payment_status_res_model.dart';
import 'package:betspae/ui/dashboard/HomeView/model/plan_res_model.dart';
import 'package:betspae/ui/dashboard/HomeView/model/subscribe_plan_model.dart';
import 'package:betspae/ui/dashboard/HomeView/model/subscribe_plan_res_model.dart';
import 'package:betspae/ui/dashboard/HomeView/model/subscribe_type_res_model.dart';
import 'package:betspae/ui/dashboard/HomeView/widgets/success_sheet.dart';
import 'package:betspae/ui/dashboard/Profile/model/update_profile_model.dart';
import 'package:betspae/ui/dashboard/Profile/model/update_profile_res_model.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class ProfileViewmodel extends IndexTrackingViewModel {
  ProfileViewmodel();
  final logger = getLogger('ProfileViewmodel');
  // final SharedPreferencesService _session = locator<SharedPreferencesService>();
  GlobalKey<FormState> codeKey = GlobalKey<FormState>();

  final _session = locator<SharedPreferencesService>();
  String get name => _session.usersData["name"] ?? '';
  String get email => _session.usersData["email"] ?? '';
  String get phoneNumber => _session.usersData["phoneNumber"] ?? '';
  bool get isPremium => _session.usersData["isPremium"] ?? false;
  String get subscriptionPlan => _session.usersData["subscriptionPlan"] ?? '';
  bool get isActive => _session.usersData["isActive"] ?? false;
  bool? _isLoading;
  bool? get isLoading => _isLoading;
  final repo = AuthRepoImpl();

  Future<void> logout(contxt) async {
    try {
      _isLoading = true;
      SharedPreferencesService.instance.isLoggedIn = false;
      SharedPreferencesService.instance.logOut();
      _isLoading = false;
      notifyListeners();
      await PageRouter.pushReplacement(Routes.onboardView);
    } catch (e) {
      _isLoading = false;
      AppUiComponents.triggerNotification(e.toString(), error: true);
    }
    notifyListeners();
  }

  GetUserProfileResponseModel? get getUserResponse => _getUserResponse;
  GetUserProfileResponseModel? _getUserResponse;
  Future<void> userInfo(BuildContext contxt) async {
    try {
      _isLoading = true;
      _getUserResponse =
          await runBusyFuture(repo.detailUser(), throwException: true);
      _session.usersData = _getUserResponse?.toJson();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      logger.d(e);
      AppUiComponents.triggerNotification(e.toString(), error: true);
    }
    notifyListeners();
  }

  // Function to update User Infor
  UpdateProfileResModel? get profileUpdate => _profileUpdate;
  UpdateProfileResModel? _profileUpdate;
  Future<void> updateUser(
      UpdateProfileModel change, BuildContext contxt) async {
    try {
      _isLoading = true;
      _profileUpdate =
          await runBusyFuture(repo.profileUpdate(change), throwException: true);
      // ignore: use_build_context_synchronously
      await userInfo(contxt);
      PageRouter.pop();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      logger.d(e);
      AppUiComponents.triggerNotification(e.toString(), error: true);
    }
    notifyListeners();
  }

  List<GetAllPredictionResModel>? get getFreeTips => _getFreeTips;
  List<GetAllPredictionResModel>? _getFreeTips;
  Future<void> tipFreeTicket(contxt) async {
    try {
      _isLoading = true;
      _getFreeTips =
          await runBusyFuture(repo.getFreeTips(), throwException: true);
      _isLoading = false;
      // AppUiComponents.triggerNotification(
      //   "Tips Fetched",
      //   error: false,
      // );
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      logger.d(e);
      AppUiComponents.triggerNotification(e.toString(), error: true);
    }
    notifyListeners();
  }

  // Function to get Plans
  List<PlanResModel>? get getPlans => _getPlans;
  List<PlanResModel>? _getPlans;
  Future<void> getPlansList() async {
    try {
      _isLoading = true;
      _getPlans = await runBusyFuture(repo.getPlans(), throwException: true);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      logger.d(e);
      AppUiComponents.triggerNotification(e.toString(), error: true);
    }
    notifyListeners();
  }

  // function to get User Subscription Status
  SubscribeTypeResModel? get getSubStatus => _getSubStatus;
  SubscribeTypeResModel? _getSubStatus;
  Future<void> userSubStatus() async {
    try {
      _isLoading = true;
      _getSubStatus =
          await runBusyFuture(repo.getSubStatus(), throwException: true);
      _isLoading = false;
      print("this is the user sub status ${_getSubStatus?.toJson()}");
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      logger.d(e);
      AppUiComponents.triggerNotification(e.toString(), error: true);
    }
    notifyListeners();
  }

  // Function to get Payment Status After Subcribing to a Plan
  PaymentStatusResModel? get getPaymentStatus => _getPaymentStatus;
  PaymentStatusResModel? _getPaymentStatus;
  Future<void> paymentStatus(String payId) async {
    try {
      _isLoading = true;
      _getPaymentStatus = await runBusyFuture(repo.getPaymentStatus(payId),
          throwException: true);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      logger.d(e);
      AppUiComponents.triggerNotification(e.toString(), error: true);
    }
    notifyListeners();
  }

  // Function to suscribe to a Plan
  SubscribePlanResModel? get subscribePlan => _subscribePlan;
  SubscribePlanResModel? _subscribePlan;
  Future<void> payPlan(SubscribePlanModel model, BuildContext contxt) async {
    try {
      _isLoading = true;
      _subscribePlan =
          await runBusyFuture(repo.subscribe(model), throwException: true);
      _isLoading = false;
      showSuccessSheet(_subscribePlan!, contxt);
      userSubStatus();
    } catch (e) {
      _isLoading = false;
      logger.d(e);
      AppUiComponents.triggerNotification(e.toString(), error: true);
    }
    notifyListeners();
  }

  GetPaidTipsResponseModel? get getPaidTips => _getPaidTips;
  GetPaidTipsResponseModel? _getPaidTips;
  Future<void> tipPaidVersion(contxt) async {
    try {
      _isLoading = true;
      _getPaidTips =
          await runBusyFuture(repo.getPaidTips(), throwException: true);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      logger.d(e);
      AppUiComponents.triggerNotification(e.toString(), error: true);
    }
    notifyListeners();
  }

  RegisterResponseModel? get registrationResponse => _registrationResponse;
  RegisterResponseModel? _registrationResponse;
  Future<void> codeCheck(
      ValidateCodeModelEntity checkCode, contxt, String whatFor) async {
    try {
      _isLoading = true;
      _registrationResponse = await runBusyFuture(repo.validateCode(checkCode),
          throwException: true);
      _isLoading = false;
      logger.d(_getPaidTips?.toJson());
      if (_registrationResponse?.token! != '') {
        if (whatFor.contains('Monthly')) {
          AppUiComponents.triggerNotification(
            "Code is Valid",
            error: false,
          );
          Navigator.push(
            contxt!,
            MaterialPageRoute(
              builder: (context) => const MonthlyPlanView(),
            ),
          );
        } else {
          AppUiComponents.triggerNotification(
            "Code is Valid",
            error: false,
          );
          Navigator.push(
            contxt!,
            MaterialPageRoute(
              builder: (context) => const WeeklyOddsView(),
            ),
          );
        }
      } else {
        AppUiComponents.triggerNotification(
          "Code is Invalid",
          error: true,
        );
      }
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      logger.d(e);
      AppUiComponents.triggerNotification(e.toString(), error: true);
    }
    notifyListeners();
  }

  String? get selectedId => _selectedId;
  String? _selectedId;
  String? get loadingId => _loadingId;
  String? _loadingId;

  Future<void> handlePurchase(PlanResModel plan, BuildContext context) async {
    _loadingId = plan.id;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));
    notifyListeners();
    _loadingId = null;
    // ignore: use_build_context_synchronously
    // showSuccessSheet(plan, context);
    notifyListeners();
  }

  void showSuccessSheet(SubscribePlanResModel plan, BuildContext context) {
    BottomSheets.showSheet(context,
        child: SuccessSheet(subscriptionData: _subscribePlan));
  }
}
