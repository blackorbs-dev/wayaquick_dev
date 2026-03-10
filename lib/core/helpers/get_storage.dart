import 'package:get_storage/get_storage.dart';

class LocalStorage {
  final introdata = GetStorage();

  void init() {
    introdata.writeIfNull("display", false);
    introdata.writeIfNull("loggedinbefore", false);
    introdata.writeIfNull("reference code", '');
    introdata.writeIfNull("account number", '');
    introdata.writeIfNull("merchantId", '');
    introdata.writeIfNull("customerId", '');
    introdata.writeIfNull("customer id", '');
    introdata.writeIfNull("token", '');
    introdata.writeIfNull('wayaquick_dark_mode', false);
  }

  static saveEmail(String emailValue) {
    return GetStorage().write("email", emailValue);
  }

  static savePhoneNumber(String phoneNumber) {
    return GetStorage().write("phoneNumber", phoneNumber);
  }

  static getDisplay() {
    return GetStorage().read("token");
  }

  static getToken() {
    return GetStorage().read("token");
  }

  static getMerchantId() {
    return GetStorage().read("merchantId");
  }

  static getCustomerId() {
    return GetStorage().read("customerId");
  }

  static getUserId() {
    return GetStorage().read("userId");
  }

  static saveToken(String tokenValue) {
    return GetStorage().write("token", tokenValue);
  }

  static saveGameSession(String gameSessionValue) {
    return GetStorage().write("gameSession", gameSessionValue);
  }

  static saveClubId(String clubId) {
    return GetStorage().write("clubId", clubId);
  }

  static saveUserId(String userId) {
    return GetStorage().write("currentUserID", userId);
  }

  static getClubId() {
    return GetStorage().read("clubId");
  }

  static getEmail() {
    return GetStorage().read("email");
  }

  static getGameSession() {
    return GetStorage().read("gameSession");
  }

  static deleteToken() {
    return GetStorage().remove("token");
  }

  static saveUsername(String userName) {
    return GetStorage().write('name', userName);
  }

  static getUsername() {
    return GetStorage().read('name');
  }

  static darkMode() {
    return GetStorage().read('wayaquick_dark_mode');
  }
}
