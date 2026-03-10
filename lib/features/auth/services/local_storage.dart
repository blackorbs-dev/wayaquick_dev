import 'dart:convert';

import 'package:get_storage/get_storage.dart';
import 'package:wayaquick/features/auth/model/login_model.dart';

class RememberUserData {
  // static void saveUserInfo(UserModel value) {
  //   String userjsonData = jsonEncode(value..toJson());
  //   GetStorage().write('userData', userjsonData);
  // }
  //
  // static Future<UserModel> getLocalUserData() async {
  //   String data = await GetStorage().read('userData');
  //   var body = json.decode(data);
  //
  //   return UserModel.fromJson(body);
  // }

  static void saveUserInfo(LoginModel value) {
    String userjsonData = jsonEncode(value..toJson());
    GetStorage().write('userData', userjsonData);
  }

  static Future<LoginModel> getLocalUserData() async {
    String data = await GetStorage().read('userData');
    var body = json.decode(data);

    return LoginModel.fromJson(body);
  }
}
