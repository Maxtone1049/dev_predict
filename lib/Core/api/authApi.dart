import 'package:betspae/Core/Network/Network_Service.dart';
import 'package:betspae/Core/Network/UrlPath.dart';
import 'package:betspae/Core/bethelpers/model/get_user_profile_response_model/get_user_profile_response_model.dart';
import 'package:betspae/Core/bethelpers/model/login_model_entity/login_model_entity.dart';
import 'package:betspae/Core/bethelpers/model/login_response_model/login_response_model.dart';
import 'package:betspae/Core/bethelpers/model/register_model_entity/register_model_entity.dart';
import 'package:betspae/Core/bethelpers/model/register_response_model/register_response_model.dart';
import 'package:betspae/Core/bethelpers/model/reset_password_model_entity/reset_password_model_entity.dart';
import 'package:betspae/Core/bethelpers/model/validate_email_model_entity/validate_email_model_entity.dart';
import 'package:injectable/injectable.dart';

import '../CoreFolder/app.locator.dart';
import '../CoreFolder/app.logger.dart';

@lazySingleton
class AuthApi {
  final logger = getLogger('AuthApi');
  final _service = locator<NetworkService>();

  Future<RegisterResponseModel> register(
      RegisterModelEntity signUpEntity) async {
    try {
      final response = await _service.call(
        UrlConfig.register_user,
        RequestMethod.post,
        data: signUpEntity.toJson(),
      );
      return RegisterResponseModel.fromJson(response.data);
    } catch (e) {
      logger.d(e);
      rethrow;
    }
  }

  Future<LoginResponseModel> login(LoginModelEntity loginEntity) async {
    try {
      final response = await _service.call(
        UrlConfig.login,
        RequestMethod.post,
        data: loginEntity.toJson(),
      );
      logger.d(response.data["token"]);
      return LoginResponseModel.fromJson(response.data);
    } catch (e) {
      logger.d("This is an error $e");
      rethrow;
    }
  }

  Future<RegisterResponseModel> resetPass(
      ResetPasswordModelEntity reset) async {
    try {
      final response = await _service
          .call(UrlConfig.resetPass, RequestMethod.post, data: reset.toJson());
      return RegisterResponseModel.fromJson(response.data);
    } catch (e) {
      logger.d("This is an error $e");
      rethrow;
    }
  }

  Future<RegisterResponseModel> validateCode(
      ValidateEmailModelEntity reset) async {
    try {
      final response = await _service.call(UrlConfig.verify, RequestMethod.post,
          data: reset.toJson());
      return RegisterResponseModel.fromJson(response.data);
    } catch (e) {
      logger.d("This is an error $e");
      rethrow;
    }
  }

  Future<GetUserProfileResponseModel> userDetail() async {
    try {
      final response =
          await _service.call(UrlConfig.userprofile, RequestMethod.get);
      return GetUserProfileResponseModel.fromJson(response.data);
    } catch (e) {
      logger.d("This is an error $e");
      rethrow;
    }
  }
}
