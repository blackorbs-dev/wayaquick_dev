// ignore_for_file: avoid_print
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:async/async.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:flutter_custom_tabs/flutter_custom_tabs.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:local_auth/local_auth.dart';
import 'package:path/path.dart' as path;
import 'package:wayaquick/core/helpers/bottom_sheet.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/core/helpers/get_storage.dart';
import 'package:wayaquick/core/helpers/utils.dart';
import 'package:wayaquick/core/network/app_exception.dart';
import 'package:wayaquick/core/network/base_client.dart';
import 'package:wayaquick/core/network/base_controller.dart';
import 'package:wayaquick/core/widgets/bottow_navbar.dart';
import 'package:wayaquick/features/auth/controller/account_controller.dart';
import 'package:wayaquick/features/auth/model/bank_account_model.dart';
import 'package:wayaquick/features/auth/model/bvn_check_model.dart';
import 'package:wayaquick/features/auth/model/cac_model.dart';
import 'package:wayaquick/features/auth/model/getProfileModel.dart';
import 'package:wayaquick/features/auth/model/merchant_model.dart';
import 'package:wayaquick/features/auth/model/no_auth_bvn_model.dart';
import 'package:wayaquick/features/auth/model/profile_subscription.dart';
import 'package:wayaquick/features/auth/model/reg_model.dart';
import 'package:wayaquick/features/auth/model/user_model.dart';
import 'package:wayaquick/features/auth/services/auth_service.dart';
import 'package:wayaquick/features/auth/services/login_service.dart';
import 'package:wayaquick/features/auth/views/create_pin/create_pin.dart';
import 'package:wayaquick/features/auth/views/create_pin/otp_forgot_pin.dart';
import 'package:wayaquick/features/auth/views/create_pin/pin_created_successful.dart';
import 'package:wayaquick/features/auth/views/existing_user_bvn_validation_sheet.dart';
import 'package:wayaquick/features/auth/views/login.dart';
import 'package:wayaquick/features/auth/views/otp_screen.dart';
import 'package:wayaquick/features/auth/views/password_reset_otp_screen.dart';
import 'package:wayaquick/features/auth/views/password_reset_success.dart';
import 'package:wayaquick/features/auth/views/profile_successful.dart';
import 'package:wayaquick/features/auth/views/registration_success.dart';
import 'package:wayaquick/features/kyc2/services/kyc_service.dart';
import 'package:wayaquick/features/onboarding/views/waya_get_started.dart';

import '../../../constants/dark_mode_helper.dart';
import '../views/create_pin/verify_pin_otp.dart';

class WayaQuickAuthController extends GetxController with BaseController {
  final AuthService _authService = AuthService();
  final LoginService _loginService = LoginService();
  var isLoading = false.obs;
  final KYCService _kycService = KYCService();
  var isSuccess = false.obs;
  final introdata = GetStorage();
  final noAuthData = GetStorage();
  var merchantDetails = <MerchantModel>[].obs;
  late String _userEmail;
  late String _password;
  File? image;
  UserModel get usersModel => _usersModel;
  UserModel _usersModel = UserModel();
  ProfileSubscription _profileSubscription = ProfileSubscription();
  ProfileSubscription get profileSubscription => _profileSubscription;
  MerchantModel? remoteMerchantData;
  String? merchantBank;

  var availableBvnVerificationMethod = <NoAuthBvnVerificationMethod>[].obs;
  String? selectedBvnVerification;
  String? merchantBankAccName;
  String? merchantAccountNumber;

  var isDarkMode = false.obs;

  final LocalAuthentication auth = LocalAuthentication();
  var hasFingerPrintLock = false.obs;
  var isUserAuthenticated = false.obs;

  String? merchantId;

  final MerchantModel _merchantModel = MerchantModel();
  MerchantModel get merchant => _merchantModel;

  // MerchantModel get merchantModel => _merchantModel;
  // MerchantModel _merchantModel = MerchantModel();

  String? pubspecPackageName = 'wayaquick';

  GetProfileModel _profileModel = GetProfileModel();
  GetProfileModel get profileModel => _profileModel;
  final OtherDetails _otherDetails = OtherDetails();

  void selectBvnVerificationMethod({required String value}) {
    selectedBvnVerification = value;
  }

  TextEditingController personalEmailController = TextEditingController();

  var bvnNumberFromAuth = ''.obs;
  AuthBvnCheckModel? authBvnDetails;

  String? value;
  String? businessId;
  String? _securePin;
  void clearBvnVerificationMethods() {
    availableBvnVerificationMethod.clear();
    selectedBvnVerification = null;
  }

  void addVerificationMethods({
    required String method,
    required String value,
  }) {
    if (availableBvnVerificationMethod.length < 3) {
      availableBvnVerificationMethod.add(NoAuthBvnVerificationMethod(method: method, value: value));
    }
  }

  set securePin(value) {
    _securePin = value;
  }

  createCorporateAccount({required RegistrationModel data}) {
    isLoading(true);
    LocalStorage.saveEmail(data.email!);
    LocalStorage.savePhoneNumber(data.phoneNumber!);
    data.admin = false;
    data.url = '';
    data.ussd = true;

    print(data.toJson());

    _authService.createCorporateAccount(data).then((value) async {
      // await createWayaPosAccount(data: data);
      isLoading(false);
      if (value["status"]) {
        Get.offAll(() => OtpScreen(
              loginId: value['data']['loginId'].toString(),
              email: value['data']['email'].toString(),
            ));

        // Get.to(() => const VerifyAccountOtp());
      }
    }).catchError((error) {
      isLoading(false);
      handleError(error);
    });
  }

  void resendOtpNoAuth({String? email}) {
    _authService
        .resendOtpNoAuthService(
      email ?? selectedBvnVerification!,
    )
        .then((value) {
      if (value['status']) {}
      // isLoading(false);
    }).catchError((error) {
      handleError(error);
    });
  }

  Future<bool> sendOtpNoAuth({required String emailOrPhone}) async {
    isLoading(true);
    try {
      final value = await _authService.sendOtpNoAuthService(emailOrPhone);
      isLoading(false);
      return value['status'] ?? false; // Return true if status exists and is true
    } catch (error) {
      isLoading(false);
      handleError(error);
      return false; // Return false in case of an error
    }
  }

  simulateLoading() {
    isLoading(true);
  }

  stopLoadingSimulation() {
    isLoading(false);
  }

  Future<bool> verifyOtpNoAuth({required String otpCode, String? email}) async {
    isLoading(true);
    bool successful = false;

    try {
      final value = await _authService.verifyNoAuthOtpService(
        email ?? selectedBvnVerification!,
        otpCode,
      );
      if (value['status']) {
        successful = true;
      }
    } catch (error) {
      handleError(error);
    } finally {
      isLoading(false);
    }

    return successful;
  }

  assignBvnFromAuth(String bvnControllerText) {
    bvnNumberFromAuth.value = bvnControllerText;
  }

  cleaBvnFromAuth() {
    bvnNumberFromAuth.value = '';
  }

  Future<bool> verifyNewUserBvn({required String bvn, required String dobInputted}) async {
    bool canProceed = false;
    isLoading(true);
    // try {
    final response = await _kycService.verifyNewUserBvnService(bvn: bvn);
    final remoteResponse = AuthBvnCheckModel.fromJson(response);
    authBvnDetails = remoteResponse;
    if (remoteResponse.status == true) {
      if (remoteResponse.data?.dateOfBirth != null) {
        bool isTheSame = compareDates(remoteResponse.data!.dateOfBirth!, dobInputted);
        canProceed = isTheSame;
        if (!isTheSame) {
          handleError('BVN verification failed, please reconfirm you have entered the correct date of birth');
        }
        print(isTheSame);
        isLoading(false);
      } else {
        isLoading(false);
        handleError('Please Update your BVN DOB');
      }
    } else {
      isLoading(false);
      handleError('BVN not verified');
    }
    // } catch (e) {
    //   print('Hererror');
    //   isLoading(false);
    //   handleError(e);
    // }
    return canProceed;
  }

  String getUserId() {
    String userId = introdata.read("userId");
    return userId;
  }

  Future<bool> authenticate() async {
    bool authenticated = false;
    try {
      bool canCheckBiometrics = await auth.canCheckBiometrics;
      if (canCheckBiometrics) {
        authenticated = await auth.authenticate(
            localizedReason: 'Scan your fingerprint to authenticate'
        );
        if (authenticated) {}
      }
    } on PlatformException {
      // Handle any errors here
    }

    return authenticated;
  }

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    Get.changeThemeMode(
      isDarkMode.value ? ThemeMode.dark : ThemeMode.light,
    );
  }

  // void register({required RegistrationModel data}) {
  //   isLoading(true);

  //   data.admin = false;
  //   data.url = '';
  //   data.ussd = true;
  //   data.referenceCode = '';
  //   //data.dateOfBirth = "1990-03-10";
  //   // print(data.dateOfBirth);

  //   _authService.registration(data).then((value) {
  //     isLoading(false);
  //     print('success');
  //     if (value['code'] == '00' || value['code'] == '200') {
  //       Get.to(() => OtpScreen(email: data.email!));
  //     } else {
  //       throw value['message'];
  //     }
  //   }).catchError((error) {
  //     isLoading(false);
  //     if (error is FetchDataException ||
  //         error is BadRequestException ||
  //         error is SocketException ||
  //         error is UnAuthorizedException ||
  //         error is TimeoutException) {
  //       introdata.write('token', null);
  //       isLoading(false);
  //       print(error);
  //       handleError(error);
  //     } else {
  //       introdata.write('token', null);
  //       isLoading(false);
  //       print(error);
  //       handleError(error);
  //     }
  //   });
  // }

  Future<CacData?> verfiyDocument2({required String query}) async {
    CacData? model;
    isLoading(true);
    try {
      model = await _authService.verfiyDoc2(query);

      isLoading(false);
    } catch (e) {
      isLoading(false);
      handleError(e);
      print(e.toString());
    }
    return model;
  }

  void showSnackBar2({required String title, required String message, required Color backgroundColor}) {
    Get.snackbar(title, message,
        colorText: getAppColor(Colors.white), backgroundColor: backgroundColor, snackPosition: SnackPosition.BOTTOM);
  }

  void getProfileDetails({required Function onsucess}) {
    _profileModel.email == null ? isLoading(true) : isLoading(false);
    String? userId = introdata.read('userId');
    _authService.getProfileDetails(userId!).then((value) {
      isLoading(false);
      if (value['status']) {
        _profileModel = GetProfileModel.fromMap(value['data']);
        print(_profileModel);
        // _otherDetails = OtherDetails.fromMap(value['data']['otherDetails']);
        onsucess();
        isLoading(false);
      }
    }).catchError((e) {
      isLoading(false);
      handleError(e);
    });
  }

  var twoFAStatus = false.obs;
  var isTestLive = false.obs;

  void get2FAStatus() {
    isLoading(true);
    String? userId = introdata.read('userId');

    _loginService.get2FAStatus(userId!).then((data) {
      isLoading(false);
      if (data['status']) {
        twoFAStatus.value = data['data']['2fa'];
        print(data['data']['2fa']);
      }
      isLoading(false);
    }).catchError((e) {
      isLoading(false);
      print(e);
      handleError(e);
    });
  }

  void toggle2FA() {
    isLoading(true);
    String? userId = introdata.read('userId');
    _loginService.toggle2FA(userId!).then((data) {
      isLoading(false);
      if (data['status']) {
        debugPrint('daaataaa ${data['message'].toString()}');
        if (data['message'].toString().contains('true')) {
          twoFAStatus.value = true;
        } else {
          twoFAStatus.value = false;
        }
      }
      isLoading(false);
    }).catchError((e) {
      isLoading(false);
      print(e);
      handleError(e);
    });
  }

  void getBankDetails({required Function onSuccess}) {
    String userId = getUserId();

    _authService.getBankAccount(userId).then((value) {
      Get.find<BankController>().userBank = BankAccountModel.fromJson(value);
      //will migrate local storage to hive later
      introdata.write("account number", Get.find<BankController>().userBank.accountNumber.toString());
      onSuccess();
    }).catchError((e) {
      showSnackBar(content: e);
    });
  }

  void verifyOtp({required String otpCode, required String phoneorEmail, required String biziD}) {
    isLoading(true);
    _authService.verifyOtp(otpCode, phoneorEmail, biziD).then((value) {
      isLoading(false);
      print('success');
      Get.off(() => const RegistrationSuccesful());
    }).catchError((e) {
      isLoading(false);
      print(e);
      showSnackBar(content: e);
    });
  }

  void resendOtp(String email) {
    print(email);
    _authService.resendOtp(email).then((value) {
      print('success');
    }).catchError((e) {
      print(e);
      showSnackBar(content: e);
    });
  }


void createPinOtp() {
  isLoading(true);

  String? phone = GetStorage().read('merchantPhone');

  if (phone == null || phone.isEmpty) {
    isLoading(false);
    handleError("Merchant phone number not found. Please login again.");
    return;
  }

  _authService.createPinOtp(phone).then((data) {
    isLoading(false);
    if (data['status']) {
      Get.to(() => VerifyPinOtp(securePin: _securePin!));
    }
  }).catchError((e) {
    isLoading(false);
    handleError(e);
  });
}

void createPin(String otp) {
  isLoading(true);

  String? phone = GetStorage().read('merchantPhone');

  if (phone == null || phone.isEmpty) {
    isLoading(false);
    handleError("Merchant phone number not found. Please login again.");
    return;
  }

  _authService.createPin(
    int.parse(otp),
    _securePin!,
    phone,
  ).then((data) {
    isLoading(false);
    if (data['status']) {
      introdata.write("pin_created", true);
      Get.to(() => PinCreatedSucess());
    }
  }).catchError((e) {
    isLoading(false);
    handleError(e);
  });
}


 


  void changePin(String securePin, String emailorPhone, int otpcode) {
    isLoading(true);
    _authService.createNewPin(securePin, otpcode, emailorPhone).then((data) {
      isLoading(false);
      if (data['status']) {
        Get.to(() => PinCreatedSucess());
      }
    }).catchError((e) {
      isLoading(false);

      handleError(e);
    });
  }

  void forgotPin() {
    isLoading(true);
    _authService.forgotPin(value!).then((data) {
      isLoading(false);
      if (data['status']) {
        Get.to(() => PinResetOtpScreen(
              emailorPhone: value!,
            ));
        print('success');
      }
    }).catchError((e) {
      handleError(e);
      isLoading(false);
    });
  }

  void forgotPasswordReset(String newPassword, String phoneorEmail, int otp) {
    isLoading(true);
    print('hello');
    _authService.forgotPasswordReset(newPassword, otp, value!, businessId!).then((value) {
      isLoading(false);
      print('success');
      Get.to(() => const PasswordResetSuccesful());
    }).catchError((e) {
      isLoading(false);
      print(e);
      showSnackBar(content: e);
    });
  }

  void otpForgotPassword(String businessId, String selectedAccountType) {
    isLoading(true);
    _authService.otpForgotPassword(value!, businessId, selectedAccountType).then((val) {
      isLoading(false);
      print('success');
      Get.to(() => PasswordResetOtpScreen(
            emailorPhone: value!,
          ));
    }).catchError((e) {
      isLoading(false);
      print(e);
      showSnackBar(content: e);
    });
  }

Future<MerchantModel?> getMerchantId() async {
  MerchantModel? model;

  try {
    final value = await _authService.getMerchantId();

    if (value['code'] == '00' || value['code'] == '200') {
      final data = value['data'];
      model = MerchantModel.fromMap(data);

      // 🔐 SAFELY extract settlement bank details
      final settlement = data['settlementBankDetail'];

      if (settlement != null) {
        merchantBank = settlement['settlementBankName'];
        merchantBankAccName = settlement['settlementBankAccountName'];
        merchantAccountNumber = settlement['settlementBankAccount'];
      } else {
        merchantBank = null;
        merchantBankAccName = null;
        merchantAccountNumber = null;
      }

      // ✅ Save merchant data
      introdata.write("merchantModel", jsonEncode(model.toMap()));
      introdata.write('merchantId', model.merchantId);
      introdata.write('merchantName', model.merchantName);

      _usersModel.merchantId = model.merchantId;
      _usersModel.merchantName = model.merchantName;
    }

    return model;
  } catch (e) {
    handleError(e);
    return null;
  }
}

//   Future<MerchantModel?> getMerchantId() async {
//     MerchantModel? model;

//     try {
//       final value = await _authService.getMerchantId();
//       if (value['code'] == '00' || value['code'] == '200') {
//         model = MerchantModel.fromMap(value['data']);
//         merchantBank = value['data']['settlementBankDetail']['settlementBankName'];
//         merchantBankAccName = value['data']['settlementBankDetail']['settlementBankAccountName'];
//         merchantAccountNumber = value['data']['settlementBankDetail']['settlementBankAccount'];
//       }

//    // ✅ SAVE MERCHANT DATA LOCALLY
// introdata.write("merchantModel", jsonEncode(model!.toMap()));
// introdata.write('merchantId', model.merchantId);
// introdata.write('merchantName', model.merchantName);

// // ✅ KEEP USER MODEL IN SYNC
// _usersModel.merchantId = model.merchantId;
// _usersModel.merchantName = model.merchantName;

//       /*    print("marchatStuff ${model!.merchantPublicTestKey}");
//       print("marchatStuff ${model.merchantSecretKey}");
//        introdata.write('merchantPublicTestKey',model!.merchantPublicTestKey);
//        introdata.write('merchantSecretKey',model!.merchantSecretKey); */
//       introdata.write("merchantModel", jsonEncode(model!.toMap()));

//       return model;
//     } catch (e) {
//       handleError(e);
//     }
//     return model;
//   }

  void login({required String otpCode, required BuildContext context}) {
    isLoading(true);
    _authService.login(_password, _userEmail, otpCode).then((value) async {
      if (value['status']) {
        

          // ✅ Print the entire response JSON
    print("🎉 LOGIN RESPONSE:\n${jsonEncode(value)}");

 
    value['data'].forEach((key, val) {
  print("🔹 $key : $val");
});

// Extract phone number from the response
String? merchantPhone = value['data']['merchantPhoneNumber'];

// fallback to user model phone if merchantPhoneNumber is null or empty
if (merchantPhone == null || merchantPhone.isEmpty) {
  merchantPhone = value['data']['user']?['phoneNumber'];
}

// Save the correct phone number
if (merchantPhone != null && merchantPhone.isNotEmpty) {
  await GetStorage().write('merchantPhone', merchantPhone);
}

// optional debug
print("📦 STORED MERCHANT PHONE: ${GetStorage().read('merchantPhone')}");


// optional debug
print("📦 STORED MERCHANT PHONE: ${GetStorage().read('merchantPhone')}");


        introdata.write('token', value['data']['token']);
        _usersModel = UserModel.fromMap(value['data']['user']);
        _profileSubscription = ProfileSubscription.fromJson(value['data']['profileSubscription']);
        if (!_usersModel.isCorporate!) {
          introdata.write('token', null);
          _usersModel = UserModel();
          throw 'You cannot login with a wayabank personal account';
        }
        final mechantResult = await getMerchantId();
        if (mechantResult == null) {
          isLoading(false);
          introdata.write('token', null);
          return;
        }

        
        await _authService.fetchAndSaveMerchantPhone();

// ✅ optional debug
print("📦 STORED MERCHANT PHONE: ${GetStorage().read('merchantPhone')}");

        _usersModel = UserModel.fromMap(value['data']['user']);
        introdata.write('token', value['data']['token']);
        await introdata.write('merchantId', mechantResult.merchantId);
        bool? loggedInBefore = introdata.read("loggedinbefore");
        introdata.write('lastLoginEmail', _userEmail);
        debugPrint("userId  ggggggggg${_usersModel.id.toString()}");
        debugPrint(
          "marchantId  ggggg ${_usersModel.merchantId.toString()}",
        );
        introdata.write('userId', _usersModel.id.toString());
        Get.offAll(() => const WayaGetStarted());

        if (loggedInBefore != null && loggedInBefore) {
          isLoading(false);
          introdata.write("pin_created", true);
          introdata.write("userModel", jsonEncode(_usersModel.toMap()));
          introdata.write("merchantModel", jsonEncode(_merchantModel.toMap()));
          introdata.write("password1", _password);
          introdata.write("merchantIDD", _userEmail);
          //await Get.offAll(() => const BottomBar());
          //NEW
          Get.offAll(() => const WayaGetStarted());
            Get.offAll(() => const BottomBar());
          if (_usersModel.pinCreated!) {
            isLoading(false);
            introdata.write("pin_created", true);
            introdata.write("userModel", jsonEncode(_usersModel.toMap()));
            introdata.write("merchantModel", jsonEncode(_merchantModel.toMap()));
            //await Get.offAll(() => const BottomBar());
            Get.offAll(() => const BottomBar());
          } else {
            isLoading(false);
            introdata.write("pin_created", false);
            introdata.write("userModel", jsonEncode(_usersModel.toMap()));
            introdata.write("merchantModel", jsonEncode(_merchantModel.toMap()));
            await Get.offAll(() => const CreateTransactionPin());
          }
        } else {
          if (_usersModel.pinCreated!) {
            isLoading(false);
            introdata.write("pin_created", true);
            introdata.write("userModel", jsonEncode(_usersModel.toMap()));
            introdata.write("merchantModel", jsonEncode(_merchantModel.toMap()));

            isLoading(false);
            //New
            Get.offAll(() => const WayaGetStarted());
            // Get.offAll(() => const BottomBar());
          } else {
            introdata.write("pin_created", false);
            introdata.write("userModel", jsonEncode(_usersModel.toMap()));
            introdata.write("merchantModel", jsonEncode(_merchantModel.toMap()));

            isLoading(false);
            //TODO come back here
            // await Get.offAll(() => const CreateTransactionPin());
          }
        }
      } else if (value['userId'] != null) {
        isLoading(false);
        print('Oper - ${value['userId']}');
        noAuthData.write('userIdNoAuth', value['userId'].toString());
        showSnackBar(content: value['message']);
        showFundBtmsheet(context: context, widget: const ExistingUserBvnValidationSheet());
      }
    }).catchError((error) {
      isLoading(false);
      if (error is FetchDataException ||
          error is BadRequestException ||
          error is SocketException ||
          error is UnAuthorizedException ||
          error is TimeoutException) {
        if (error.message.toString().contains('Account not Verified')) {
          Get.to(() => OtpScreen(
                email: _userEmail,
                verifyAccount: true,
              ));
        } else {
          introdata.write('token', null);
          isLoading(false);
          print(error);
          handleError(error);
        }
      } else {
        introdata.write('token', null);
        isLoading(false);
        print(error);
        handleError(error);
      }
    });
  }

  void biometricLogin(BuildContext context) async {
    final LocalAuthentication auth = LocalAuthentication();
    // ···
    final bool canAuthenticateWithBiometrics = await auth.canCheckBiometrics;
    final bool canAuthenticate = canAuthenticateWithBiometrics || await auth.isDeviceSupported();

    if (canAuthenticate) {
      try {
        final bool didAuthenticate = await auth.authenticate(localizedReason: 'Please authenticate to continue');
        if (didAuthenticate) {
          _password = introdata.read('password1');
          _userEmail = introdata.read('merchantIDD');
          login(otpCode: "", context: context);
        }
      } on PlatformException {
        handleError("Phone does not support Biometric Authentication");

        // ...
      }
    }
  }

  void resendRegistationOtp({required String emailOrPhone}) {
    // isLoading(true);

    _authService
        .resendRegistationOtp(
      emailOrPhone,
    )
        .then((value) {
      if (value['status']) {}
      // isLoading(false);
    }).catchError((error) {
      handleError(error);
    });
  }

  void generateLoginOtp({required String emailOrPhone, required String password, required BuildContext context}) {
    isLoading(true);
    _userEmail = emailOrPhone;
    _password = password;
    login(otpCode: '', context: context);
    // _loginService.generateLoginOtp(emailOrPhone).then((value) {
    //   if (value['status']) {
    //     showDialog(
    //       context: context,
    //       builder: (BuildContext context) {
    //         return const CustomDialog();
    //       },
    //     ).then((value) {
    //       if (value != null) {
    //         login(otpCode: value);
    //       }
    //     });
    //   } else {
    //     //but why? what scenario is this???
    //     login(otpCode: '');
    //   }
    //   isLoading(false);
    // }).catchError((error) {
    //   if (error.message.toString().contains('2FA')) {
    //     login(otpCode: '');
    //   } else {
    //     isLoading(false);
    //     handleError(error);
    //   }
    // });
  }

  void updateProfile(
    GetProfileModel requestData,
  ) {
    String? userId = introdata.read('userId');
    isLoading(true);
    _authService.updateProfile(userId!, requestData).then((data) {
      isLoading(false);
      if (data['status']) {
        Get.to(() => const ProfileSuccessful());
      }
    }).catchError((e) {
      isLoading(false);
      print(e);
      handleError(e);
    });
  }

  void updatePersonalProfile({
  required GetProfileModel requestData,
  VoidCallback? onSuccess,
}) {
  final String? userId = introdata.read('userId');

  if (userId == null) {
    handleError("User not found, please login again");
    return;
  }

  isLoading(true);

  _authService
      .updatePersonalProfile(
        userId: userId,
        model: requestData,
      )
      .then((response) {
        isLoading(false);

        if (response['status'] == true) {
          // 🔄 Refresh profile data
          getProfileDetails(onsucess: () {});

          showSnackBar(
            title: "Success",
            content: response['message'] ?? "Profile updated successfully",
          );

          onSuccess?.call();
        } else {
          handleError(response['message'] ?? "Profile update failed");
        }
      })
      .catchError((e) {
        isLoading(false);
        handleError(e);
      });
}

Future<bool> updateStep1(Map<String, dynamic> requestData) async {
  final String? userId = introdata.read('userId');

  if (userId == null) {
    handleError("User not authenticated");
    return false;
  }

  try {
    isLoading(true);

    final response = await _authService.updateCorporateProfile(
      userId: userId,
      payload: requestData,
    );

    if (response['status'] == true) {
      getProfileDetails(onsucess: () {});
      showSnackBar(
        title: 'Success',
        content: 'Profile Updated Successfully',
      );
      return true;
    }

    handleError(response['message'] ?? 'Profile update failed');
    return false;
  } catch (e) {
    handleError(e);
    return false;
  } finally {
    isLoading(false);
  }
}

  
  void validatePinSessionTimeout(int securePin) {
    isLoading(true);
    _authService.validatePinSessionTimeout2(securePin).then((data) {
      if (data['status']) {
        introdata.write("pin", securePin);
        Get.off(() => const BottomBar());
        isLoading(false);
      }
      isLoading(false);
    }).catchError((e) {
      isLoading(false);

      handleError(e);
    });
  }

  int? getPin() {
    return introdata.read('pin');
  }

  void signOut() async {
    Get.offAll(() => const Login());
    introdata.remove('token');
    introdata.write('account number', '');

    // Get.find<UserController>().clear();
    // Get.find<ProfileController>().clear();
    // Get.find<BankController>().clear();
  }

  void launchURL(String url) async {
    try {
      // await launch(
      //   url,
      //   customTabsOption: CustomTabsOption(
      //     toolbarColor: getAppColor(AppColors.primary),
      //     enableDefaultShare: true,
      //     enableUrlBarHiding: true,
      //     showPageTitle: true,
      //   ),
      //   safariVCOption: SafariViewControllerOption(
      //     preferredBarTintColor: getAppColor(AppColors.primary),
      //     preferredControlTintColor: getAppColor(Colors.white),
      //     barCollapsingEnabled: true,
      //     entersReaderIfAvailable: false,
      //     dismissButtonStyle: SafariViewControllerDismissButtonStyle.close,
      //   ),
      // );
    } catch (e) {
      debugPrint(e.toString());
    }
  }

void uploadImage(File image, {required Function onSuccess}) async {
  try {
    isLoading(true);

    print("🔹 Starting image upload...");

    // 1️⃣ Check if profile is loaded
    print("🔹 Current profileModel: $profileModel");

    if (profileModel.id == null || profileModel.id!.isEmpty) {
      print("⚠️ Profile ID is null or empty. Fetching profile first...");
      getProfileDetails(onsucess: () {});
    }

    print("🔹 After fetching, profileModel.id: ${profileModel.id}");
    print("🔹 After fetching, profileModel.profileId: ${profileModel.profileId}");

    if (profileModel.profileId == null || profileModel.profileId!.isEmpty) {
      handleError("Profile ID not found. Cannot upload image.");
      return;
    }

    final loginId = profileModel.loginId;
    if (loginId == null || loginId.isEmpty) {
      handleError("LoginId not found");
      return;
    }

    print("🔹 Uploading image for loginId: $loginId");

    final imageUrl = await _authService.uploadProfilePicture(
      image: image,
      loginId: loginId,
    );

    print("🔹 Image uploaded: $imageUrl");

    await _authService.updatepersonalProfileworking(
      userId: profileModel.userId!,
      profileModel: profileModel,
      profileImageUrl: imageUrl,
      profileId: profileModel.profileId,
    );

    onSuccess();
  } catch (e, s) {
    print("❌ Upload failed: $e");
    print("StackTrace: $s");
    handleError(e.toString());
  } finally {
    isLoading(false);
  }
}




}
