import 'dart:convert';

import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:wayaquick/core/network/base_client.dart';
import 'package:wayaquick/core/network/base_controller.dart';

class LoginService with BaseController {
  final introdata = GetStorage();
  BaseClient baseClient = BaseClient();
  // final String _baseUrl = "https://services.staging.wayabank.ng/auth-service";

  String getToken() {
    String token = introdata.read("token");
    return token;
  }

  Map<String, String> get headers => {
        "Content-Type": "application/json",
      };

  Future<dynamic> getLoginOtp(String email) async {
    var response = await http.post(Uri.parse("$url/auth-service/api/v1/auth/generate-login-otp/$email"));
    var body = json.decode(response.body);
    print(body);

    if (body['status'] == true) {
      return Future.value(body['status']);
    } else {
      return Future.error(body['message']);
    }
  }

  Future<dynamic> generateLoginOtp(String emailOrPhone) async {
    try {
      return await baseClient.post(url, '/auth-service/api/v1/auth/generate-login-otp/$emailOrPhone', {});
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> toggle2FA(String userId) async {
    try {
      return await baseClient.post(url, '/auth-service/api/v1/auth/toggle-2fa?userId=$userId', {});
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> get2FAStatus(String userId) async {
    try {
      return await baseClient.get(
        url,
        '/auth-service/api/v1/auth/status-check-2fa/$userId',
      );
    } catch (error) {
      return Future.error(error);
    }
  }
}
