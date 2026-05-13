import 'package:betspae/Core/CoreFolder/app.locator.dart';
import 'package:betspae/Core/CoreFolder/Manager/shared_preferences.dart';
import 'package:dio/dio.dart';

/// [Interceptor] extension for setting token header
/// and other required properties for all requests
class AppInterceptor extends Interceptor {
  String authToken;
  AppInterceptor(this.authToken);

  final session = locator<SharedPreferencesService>();

  /// sets the auth token and Apptoken
  /// Apptoken is an identify for each app
  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    if (authToken.isNotEmpty) {
      options.headers.addAll({
        "Authorization": "Bearer ${session.authToken}",
      });
    }
    return super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) async {
    if (response.statusCode! >= 200 && response.statusCode! < 400) {
      response.statusCode = 200;
    } else if (response.statusCode == 401) {}
    return super.onResponse(response, handler);
  }
}
