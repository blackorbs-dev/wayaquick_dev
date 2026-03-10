// ignore_for_file: avoid_print
import 'dart:convert';
import 'dart:io';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:wayaquick/core/network/base_client.dart';
import 'package:wayaquick/core/network/base_controller.dart';
import 'package:wayaquick/features/auth/model/cac_model.dart';
import 'package:wayaquick/features/auth/model/getProfileModel.dart';
import 'package:wayaquick/features/auth/model/reg_model.dart';
import 'package:path/path.dart' as path;




import '../../../core/helpers/utils.dart';

class AuthService with BaseController {
  final introdata = GetStorage();
  BaseClient baseClient = BaseClient();

  // final String _baseUrl = "https://services.staging.wayapay.ng/auth-service";
  // final String _url = 'https://services.staging.wayapay.ng';

  String getToken() {
    String token = introdata.read("token");
    return token;
  }

  Map<String, String> get headers =>
      {"Content-Type": "application/json", 'CLIENT-ID': 'WAYAQUICK', 'CLIENT-TYPE': 'CORPORATE'};

  // Future<dynamic> registration(RegistrationModel model) async {
  //   var response = await http.post(
  //       Uri.parse(
  //           "$url/wayapay-identity-manager/api/v1/waya-merchant/initiate"),
  //       body: {
  //         "corporate": true,
  //         "dateOfBirth": model.dateOfBirth,
  //         "email": model.email,
  //         "firstName": model.firstName,
  //         "gender": model.gender,
  //         "id": "",
  //         "otherDetails": {
  //           "businessType": model.businessType,
  //           "organisationEmail": model.orgEmail,
  //           "organisationName": model.orgName,
  //           "organisationPhone": model.orgPhone,
  //           "organizationAddress": model.officeAddress,
  //           "organizationCity": model.city,
  //           "organizationState": model.state
  //         },
  //         "phoneNumber": model.phoneNumber,
  //         "referenceCode": model.referenceCode,
  //         "referral": '',
  //         "smsAlertConfig": true,
  //         "surname": model.surname,
  //         "userId": 0
  //       },
  //       headers: headers);

  //   var body = json.decode(response.body);
  //   print(body);

  //   if (body['status'] == true) {
  //     return Future.value(body['status']);
  //   } else {
  //     return Future.error(body['message']);
  //   }
  // }

  Future<dynamic> sendOtpNoAuthService(String phoneorEmail) async {
    try {
      late String value;
      if (GetUtils.isEmail(phoneorEmail)) {
        value = phoneorEmail;
      } else {
        String number = phoneorEmail.substring(1);
        value = '234$number';
      }
      return await baseClient.post(
          url, '/auth-service/api/v1/auth/pre-registration/send-otp?emailOrPhoneNumber=$value&domain=WAYABANK', {},
          noToken: true);
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> createCorporateAccount(RegistrationModel model) async {
    try {
      return await baseClient.post(
        url,
        '/auth-service/api/v1/auth/create-corporate',
        model.toJson(),
        noToken: true,
      );
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> resendOtpNoAuthService(String phoneorEmail) async {
    try {
      late String value;
      if (GetUtils.isEmail(phoneorEmail)) {
        value = phoneorEmail;
      } else {
        String number = phoneorEmail.substring(1);
        value = '234$number';
      }
      return await baseClient.post(
          url, '/auth-service/api/v1/auth/pre-registration/resend-otp?emailOrPhoneNumber=$value&domain=WAYABANK', {},
          noToken: true);
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> verifyNoAuthOtpService(
    String phoneorEmail,
    String otpcode,
  ) async {
    try {
      late String value;
      if (GetUtils.isEmail(phoneorEmail)) {
        value = phoneorEmail;
      } else {
        String number = phoneorEmail.substring(1);
        value = '234$number';
      }
      return await baseClient.post(
          url, '/auth-service/api/v1/auth/pre-registration/verify-otp?emailOrPhoneNumber=$value&otp=$otpcode', {},
          noToken: true);
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> resendRegistationOtp(String phoneorEmail) async {
    try {
      late String value;
      if (GetUtils.isEmail(phoneorEmail)) {
        value = phoneorEmail;
      } else {
        String number = phoneorEmail.substring(1);
        value = '234$number';
      }
      return await baseClient.get(
        url,
        '/auth-service/api/v1/auth/resend-otp/signup/$value?domain=WAYAPAY',
      );
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> registration(RegistrationModel model) async {
    //   try {
    //     return await baseClient.post(url, '/wayapay-identity-manager/api/v1/waya-merchant/initiate', {
    //       "corporate": true,
    //       "businessRegDate": model.businessRegDate,
    //       "cacAccount": model.cacAccount,
    //       "cacRegNo": model.cacRegNo,
    //       "dateOfBirth": model.dateOfBirth,
    //       "email": model.email,
    //       "firstName": model.firstName,
    //       "gender": model.gender,
    //       "id": "",
    //       "otherDetails": {
    //         "businessType": model.businessType,
    //         "organisationEmail": model.orgEmail,
    //         "organisationName": model.orgName,
    //         "organisationPhone": model.orgPhone,
    //         "organizationAddress": model.officeAddress,
    //         "organizationCity": model.city,
    //         "organizationState": model.state
    //       },
    //       "phoneNumber": model.phoneNumber,
    //       "referenceCode": model.referenceCode,
    //       "referral": '',
    //       "smsAlertConfig": true,
    //       "surname": model.surname,
    //       "userId": 0,
    //       "password": model.password,
    //     });
    //   } catch (error) {
    //     return Future.error(error);
    //   }
  }

  Future<CacData?> verfiyDoc2(
    String query,
  ) async {
    CacData? model;
    try {
      final result = await baseClient.post(
        url,
        '/kyc-servicev2/no-auth/verifyCacRegNo2/$query',
        {},
      );
      if (result['status']) {
        model = CacData.fromJson(result['data']);
      } else {
        //
      }
    } catch (error) {
      return Future.error(error);
    }
    return model;
  }

  // Future<dynamic> login(String password, String emailOrPhone, String otpCode) async {
  //   try {
  //     late String value;
  //     if (GetUtils.isEmail(emailOrPhone)) {
  //       value = emailOrPhone;
  //     } else {
  //       if (emailOrPhone.length >= 12) {
  //         value = emailOrPhone;
  //       } else {
  //         String number = emailOrPhone.substring(1);
  //         value = '234$number';
  //       }
  //     }
  //     return await baseClient.loginPost(
  //         url,
  //         '/auth-service/api/v1/auth/login',
  //         {
  //           "emailOrPhoneNumber": value,
  //           "otp": otpCode,
  //           "password": password,
  //         },
  //         noToken: true);
  //   } catch (error) {
  //     return Future.error(error);
  //   }
  // }


Future<dynamic> login(String password, String emailOrPhone, String otpCode) async {
  try {
    late String value;

    print('Login called with emailOrPhone: $emailOrPhone, password: $password, otpCode: $otpCode');

    if (GetUtils.isEmail(emailOrPhone)) {
      value = emailOrPhone;
      print('Detected email: $value');
    } else {
      if (emailOrPhone.length >= 12) {
        value = emailOrPhone;
        print('Detected full phone number: $value');
      } else {
        String number = emailOrPhone.substring(1);
        value = '234$number';
        print('Converted local phone to international: $value');
      }
    }

    print('Sending login request with value: $value');

    final response = await baseClient.loginPost(
      url,
      '/auth-service/api/v1/auth/login',
      {
        "emailOrPhoneNumber": value,
        "otp": otpCode,
        "password": password,
      },
      noToken: true,
    );

    print('Login response: $response');

    return response;
  } catch (error) {
    print('Login error: $error');
    return Future.error(error);
  }
}

  Future<dynamic> verifyOtp(String otpcode, String phoneorEmail, String biziD) async {
    print({'otp': otpcode, "phoneOrEmail": phoneorEmail, 'businessId': biziD});
    var response = await http.post(Uri.parse("$url/auth-service/api/v1/auth/verify-otp"),
        body: jsonEncode({'otp': otpcode, "phoneOrEmail": phoneorEmail, 'businessId': biziD}), headers: headers);

    print(headers);
    print(response.request);

    var body = json.decode(response.body);
    print(body);

    if (body['status'] == true) {
      return Future.value(body['message']);
    } else {
      return Future.error(body['message']);
    }
  }

  Future<dynamic> resendOtp(String email) async {
    var response = await http.get(Uri.parse("$url/auth-service/api/v1/auth/resend-otp-mail/$email"));

    var body = json.decode(response.body);
    print(body);

    if (body['status'] == true) {
      return Future.value(body['status']);
    } else {
      return Future.error(body['message']);
    }
  }

  Future<void> otpForgotPassword(
    String phoneNumber,
    String businessId,
    String selectedAccountType,
) async {
  try {
    String normalized =
        phoneNumber.startsWith("0") ? phoneNumber.substring(1) : phoneNumber;
    String formattedPhone = "234$normalized";

    print("📨 Sending OTP to: $formattedPhone");
    print("📨 Business ID: $businessId");
    print("📨 Account Type: $selectedAccountType");

    final response = await http.get(
      Uri.parse(
        "$url/auth-service/api/v1/password/forgot-password/byPhone"
        "?phoneNumber=$formattedPhone&businessId=$businessId",
      ),
      headers: {
        "Client-Type": selectedAccountType,
        "Client-Id": "WAYAQUICK",
      },
    );

    print("🔵 RAW RESPONSE: ${response.body}");
    final body = json.decode(response.body);
    print("🟢 DECODED BODY: $body");

    if (body["status"] != true) {
      // Do NOT throw directly, just return as Future.error
      return Future.error(body["message"] ?? "Unknown error");
    }
  } catch (e, st) {
    print("🔥 EXCEPTION IN otpForgotPassword: $e");
    print("📍 STACK TRACE: $st");

    // Return a generic error safely
    return Future.error("Something went wrong. Please try again.");
  }
}



  Future<dynamic> getMerchantId() async {
    try {
      return await baseClient.get(
        url,
        '/wayapay-identity-manager/api/v1/waya-merchant/details',
      );
    } catch (error) {
      return Future.error(error);
    }
  }


  Future<void> fetchAndSaveMerchantPhone() async {
  try {
    final response = await getMerchantId();

    final merchantData = response['data'];
    final phone = merchantData['merchantPhoneNumber'];

    if (phone != null && phone.toString().isNotEmpty) {
      GetStorage().write('merchantPhone', phone);
      print("✅ Merchant phone saved: $phone");
    } else {
      print("⚠️ Merchant phone is empty");
    }
  } catch (e) {
    print("❌ Failed to fetch merchant phone: $e");
  }
}


  

  Future<dynamic> forgotPasswordReset(String newPassword, int otpcode, String phoneorEmail, String businessId) async {
    String? value;

    if (phoneorEmail.length == 11) {
      String number = phoneorEmail.substring(1);
      value = '234$number';
    } else {
      value = phoneorEmail;
    }

    var response = await http.post(Uri.parse("$url/auth-service/api/v1/password/forgot-password"),
        body: jsonEncode({'newPassword': newPassword, 'otp': otpcode, "businessId": businessId, "phoneOrEmail": value}),
        headers: headers);

//     var response = await http.post(Uri.parse("$url/auth-service/api/v1/password/forgot-password"),
//         body: jsonEncode({'newPassword': newPassword, 'otp': otpcode, "phoneOrEmail": value}), headers: headers);

    var body = json.decode(response.body);
    print(body);

    if (body['status'] == true) {
      return Future.value(body['message']);
    } else {
      return Future.error(body['message'] ?? 'An error occurred');
    }
  }

 Future<dynamic> forgotPin(String phone) async {
  try {
    String number = phone.startsWith("0") ? phone.substring(1) : phone;
    String formattedPhone = '234$number';

    // 👇 Get businessId from storage
    String businessId = GetStorage().read('lastLoginEmail');

    if (businessId.isEmpty) {
      return Future.error("Business ID not found");
    }

    return await baseClient.get(
      url,
      '/auth-service/api/v1/pin/forgot-pin/byPhone'
      '?phoneNumber=$formattedPhone&businessId=$businessId',
    );
  } catch (error) {
    return Future.error(error);
  }
}


  Future<dynamic> createNewPin(String pin, int otpcode, String phoneorEmail) async {
    String? value;
    try {
      if (GetUtils.isEmail(phoneorEmail)) {
        value = phoneorEmail;
      } else {
        String number = phoneorEmail.substring(1);
        value = '234$number';
      }
      return await baseClient
          .post(url, '/auth-service/api/v1/pin/forgot-pin', {"otp": otpcode, "phoneOrEmail": value, "pin": pin});
    } catch (error) {
      return Future.error(error);
    }
  }

Future<dynamic> createPinOtp(String phone) async {
  try {
    String bizId = GetStorage().read('lastLoginEmail');

    if (phone.isEmpty) {
      return Future.error("Phone number not found");
    }

    String normalizedPhone = phone.startsWith('+')
        ? phone.substring(1)
        : phone.startsWith('0')
            ? '234${phone.substring(1)}'
            : phone;

    print("📱 Creating PIN OTP for phone: $normalizedPhone");

    return await baseClient.get(
      url,
      '/auth-service/api/v1/pin/create-pin/byPhone'
      '?phoneNumber=$normalizedPhone&businessId=$bizId',
    );
  } catch (error) {
    return Future.error(error);
  }
}

Future<dynamic> createPin(int otpcode, String pin, String phone) async {
  try {
    String bizId = GetStorage().read('lastLoginEmail');

    if (phone.isEmpty) {
      return Future.error("Phone number not found");
    }

    String normalizedPhone = phone.startsWith('+')
        ? phone.substring(1)
        : phone.startsWith('0')
            ? '234${phone.substring(1)}'
            : phone;

    print("📱 Creating new PIN for phone: $normalizedPhone");

    return await baseClient.post(
      url,
      '/auth-service/api/v1/pin/create-pin',
      {
        "otp": otpcode,
        "phoneOrEmail": normalizedPhone,
        "pin": pin,
        "businessId": bizId,
      },
    );
  } catch (error) {
    return Future.error(error);
  }
}




Future<dynamic> updatePersonalProfile({
  required String userId,
  required GetProfileModel model,
}) async {
  try {
    return await baseClient.put2(
      url,
      '/auth-service/api/v1/profile/update-corporate-profile/$userId',
      model.toJson(), // ✅ RAW BODY (NO WRAPPER)
    );
  } catch (error) {
    return Future.error(error);
  }
}


Future<dynamic> updateCorporateProfile({
  required String userId,
  required Map<String, dynamic> payload,
}) async {
  try {
    return await baseClient.put2(
      url,
      '/auth-service/api/v1/profile/update-corporate-profile/$userId',
      {
        'updateCorporateProfileRequest': payload,
      },
    );
  } catch (error) {
    return Future.error(error);
  }
}


 Future<dynamic> updateProfile(String userId, GetProfileModel model, [dynamic payload]) async {
    try {
      return await baseClient.put2(
          url, '/auth-service/api/v1/profile/update-corporate-profile/$userId', payload ?? {
            'updateCorporateProfileRequest' : model.toJson()
          });
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> getProfileDetails(
    String userId,
  ) async {
    try {
      return await baseClient.get(
        url,
        '/auth-service/api/v1/profile/$userId',
      );
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> updateProfilePicture({required String userId, required String? model}) async {
    // String token = Get.find<UserController>().user.token!;
    String token = getToken();

    Map<String, String> headers = {"Authorization": token};
    var response =
        await http.post(Uri.parse("$url/auth-service/api/v1/update-profile/$userId"), headers: headers, body: {});

    var body = json.decode(response.body);
    print(body);

    if (body['status'] == true) {
      return Future.value(body['data']);
    } else {
      return Future.error(body['message']);
    }
  }

  Future<dynamic> getBankAccount(String userId) async {
    // String token = Get.find<UserController>().user.token!;
    String token = getToken();

    Map<String, String> header = {
      "Authorization": token,
      "Content-Type": "application/json",
    };

    var response = await http.get(Uri.parse("$url/account-service/account/getAccounts/$userId"), headers: header);

    var body = json.decode(response.body);
    print(body);

    if (body['status'] == true) {
      return Future.value(body['data']);
    } else {
      return Future.error(body['message']);
    }
  }

  Future<dynamic> validatePinSessionTimeout2(int securePin) async {
    try {
      return await baseClient.post(url, '/auth-service/api/v1/pin/validate-pin', {"pin": securePin.toString()});
    } catch (error) {
      return Future.error(error);
    }
  }

// Future<String> uploadToS3({
//   required File image,
//   required String documentType,
//   required String folderName,
//   required String username,
// }) async {
//   final uri = Uri.parse("$url/wayapay-identity-manager/api/v1/files/upload");
//   final request = http.MultipartRequest("POST", uri);

//   request.fields['documentType'] = documentType;
//   request.fields['folderName'] = folderName;
//   request.fields['username'] = username;

//   request.files.add(await http.MultipartFile.fromPath('file', image.path));

//   final response = await request.send();
//   final respStr = await response.stream.bytesToString();
//   final body = json.decode(respStr);

//   if (body['status'] == true) {
//     return body['data']['fileUrl'];
//   } else {
//     throw body['message'] ?? "S3 Upload Failed";
//   }
// }


// Future<dynamic> updateCorporateProfile({
//   required String userId,
//   required GetProfileModel profileModel,
//   required String profileImageUrl, // URL from S3
// }) async {
//   final payload = {
//     "updateCorporateProfileRequest": {
//       "address": profileModel.address ?? "",
//       "businessType": profileModel.otherDetails?.businessType ?? "",
//       "cacRegistrationNumber": profileModel.otherDetails?.businessType ?? "", // or add proper getter
//       "city": profileModel.city ?? "",
//       "dateOfBirth": profileModel.dateOfBirth ?? "",
//       "district": profileModel.district ?? "",
//       "firstName": profileModel.firstName ?? "",
//       "gender": profileModel.gender ?? "",
//       "middleName": profileModel.middleName ?? "",
//       "officeAddress": profileModel.otherDetails?.organizationAddress ?? "",
//       "organisationEmail": profileModel.otherDetails?.organisationEmail ?? "",
//       "organisationName": profileModel.otherDetails?.organisationName ?? "",
//       "organisationPhone": profileModel.otherDetails?.organisationPhone ?? "",
//       "organisationType": profileModel.otherDetails?.organisationType ?? "",
//       "organizationCity": profileModel.otherDetails?.organizationCity ?? "",
//       "organizationState": profileModel.otherDetails?.organizationState ?? "",
//       "profileId": profileModel.id ?? "",
//       "profileImage": profileImageUrl,
//       "state": profileModel.otherDetails?.organizationState ?? "",
//       "surname": profileModel.surname ?? "",
//     },
//   };

//   final uri = Uri.parse("$url/auth-service/api/v1/profile/update-corporate-profile/$userId");
//   final token = getToken();

//   final response = await http.put(
//     uri,
//     headers: {
//       "Authorization": token,
//       "Content-Type": "application/json",
//       "CLIENT-ID": "WAYAQUICK",
//       "CLIENT-TYPE": "CORPORATE",
//     },
//     body: jsonEncode(payload),
//   );

//   final body = json.decode(response.body);
//   if (body['status'] == true) {
//     return body['data'];
//   } else {
//     throw body['message'] ?? "Profile update failed";
//   }
// }


// Future<dynamic> updatepersonalProfileworking({
//   required String userId,
//   required GetProfileModel profileModel,
//   required String profileImageUrl, // URL from S3
// }) async {
//   final payload = {
//     "updateCorporateProfileRequest": {
//       "address": profileModel.address ?? "",
//       "businessType": profileModel.otherDetails?.businessType ?? "",
//       "cacRegistrationNumber": profileModel.cacRegistrationNumber ?? "",
//       "city": profileModel.city ?? "",
//       "dateOfBirth": profileModel.dateOfBirth ?? "",
//       "district": profileModel.district ?? "",
//       "firstName": profileModel.firstName ?? "",
//       "gender": profileModel.gender ?? "",
//       "middleName": profileModel.middleName ?? "",
//       "officeAddress": profileModel.otherDetails?.organizationAddress ?? "",
//       "organisationEmail": profileModel.otherDetails?.organisationEmail ?? "",
//       "organisationName": profileModel.otherDetails?.organisationName ?? "",
//       "organisationPhone": profileModel.otherDetails?.organisationPhone ?? "",
//       "organisationType": profileModel.otherDetails?.organisationType ?? "",
//       "organizationCity": profileModel.otherDetails?.organizationCity ?? "",
//       "organizationState": profileModel.otherDetails?.organizationState ?? "",
//       "profileId": profileModel.id ?? "",
//       "profileImage": profileImageUrl, // ✅ use S3 URL
//       "state": profileModel.otherDetails?.organizationState ?? "",
//       "surname": profileModel.surname ?? "",
//     },
//   };

//   final uri = Uri.parse("$url/auth-service/api/v1/profile/update-corporate-profile/$userId");
//   final token = getToken();

//   final response = await http.put(
//     uri,
//     headers: {
//       "Authorization": token,
//       "Content-Type": "application/json",
//       "CLIENT-ID": "WAYAQUICK",
//       "CLIENT-TYPE": "CORPORATE",
//     },
//     body: jsonEncode(payload),
//   );

//   final body = json.decode(response.body);
//   if (body['status'] == true) {
//     return body['data'];
//   } else {
//     throw body['message'] ?? "Profile update failed";
//   }
// }

Future<String> uploadProfilePicture({
  required File image,
  required String loginId,
}) async {
  final uri = Uri.parse(
    "$url/wayapay-identity-manager/api/v1/files/upload/profile-picture",
  );

  final request = http.MultipartRequest("POST", uri);

  request.fields['folderName'] = 'profile_images';
  request.fields['username'] = loginId; 

  request.headers.addAll({
    // "Authorization": getToken(),
    // "CLIENT-ID": "WAYAQUICK",
    // "CLIENT-TYPE": "CORPORATE",

    "Authorization": getToken(),
      "Content-Type": "multipart/form-data",
      "Client-Id": "WAYAQUICK",
      "Client-Type": "CORPORATE",
  });

  request.files.add(
    await http.MultipartFile.fromPath(
      'file',
      image.path,
    ),
  );

  print("Uploading profile picture");
  print("URL: $uri");
  print("loginId: $loginId");
  print("File: ${image.path}");

  final response = await request.send();
  final responseBody = await response.stream.bytesToString();

  print("Upload response: $responseBody");

  if (response.statusCode == 200 || response.statusCode == 201) {
    final body = json.decode(responseBody);

    if (body['status'] == true && body['data'] != null) {
      return body['data']['fileUrl'];
    }
  }

  throw Exception("Profile picture upload failed");
}



Future<dynamic> updatepersonalProfileworking({
  required String userId,
  required GetProfileModel profileModel,
  required String profileImageUrl, String? profileId,
}) async {
  final other = profileModel.otherDetails;

  final payload = {
  "id": profileModel.id,
  "profileId": profileModel.id,
  "firstName": profileModel.firstName ?? "",
  "surname": profileModel.surname ?? "",
  "address": profileModel.address ?? "",
  "businessType": profileModel.otherDetails?.businessType ?? "",
  "cacRegistrationNumber": profileModel.cacRegistrationNumber ?? "",
  "city": profileModel.city ?? "",
  "dateOfBirth": profileModel.dateOfBirth ?? "",
  "district": profileModel.district ?? "",
  "gender": profileModel.gender ?? "",
  "middleName": profileModel.middleName ?? "",
  "officeAddress": profileModel.otherDetails?.organizationAddress ?? "",
  "organisationEmail": profileModel.otherDetails?.organisationEmail ?? "",
  "organisationName": profileModel.otherDetails?.organisationName ?? "",
  "organisationPhone": profileModel.otherDetails?.organisationPhone ?? "",
  "organisationType": profileModel.otherDetails?.organisationType ?? "",
  "organizationCity": profileModel.otherDetails?.organizationCity ?? "",
  "organizationState": profileModel.otherDetails?.organizationState ?? "",
  "state": profileModel.otherDetails?.organizationState ?? "",
  "profileImage": profileImageUrl,
};

  print("📤 Updating profile with image URL:");
  print(jsonEncode(payload));

  final response = await http.put(
    Uri.parse("$url/auth-service/api/v1/profile/update-corporate-profile/$userId"),
    headers: {
     "Authorization": getToken(),
      "Content-Type": "application/json",
      "Client-Id": "WAYAQUICK",
      "Client-Type": "CORPORATE",
    },
    body: jsonEncode(payload),
  );

  final body = json.decode(response.body);
  print("📥 Profile update response: $body");

  if (body['status'] == true) {
    return body['data'];
  } else {
    throw body['message'] ?? "Profile update failed";
  }
}


}
