// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: avoid_print

import 'dart:convert';
import 'dart:io';

import 'package:async/async.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/core/helpers/simple_log_printer.dart';
import 'package:wayaquick/core/network/app_exception.dart';
import 'package:wayaquick/core/network/base_client.dart';
import 'package:wayaquick/core/network/base_controller.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/auth/model/bvn_check_model.dart';
import 'package:wayaquick/features/kyc2/model/current_kyc.dart';
import 'package:wayaquick/features/kyc2/model/director_shareholder.dart';
import 'package:wayaquick/features/kyc2/model/kyc_status_model.dart';
import 'package:wayaquick/features/kyc2/model/userKyc.dart';
import 'package:wayaquick/features/kyc2/services/kyc_service.dart';
import 'package:wayaquick/features/kyc2/views/kyc_redirect.dart';
import 'package:wayaquick/features/kyc2/views/upload_success.dart';

import '../model/all_cac_document.dart';
import '../model/cac_kyc_status.dart';
import '../model/director_kyc.dart';

class KYCController extends GetxController with BaseController {
  final KYCService _kycService = KYCService();

  final _authController = Get.find<WayaQuickAuthController>();
  UploadedKycDocsStatus? kycStatusModel;

  AuthBvnCheckModel? authBvnDetails;

  UserKycModel? userKycModel;
  KycLevelModel? kycLevel;

  DirectorAndShareHolders? directorAndShareHolders;
  List<CorporateKycModel?> corporateKycModel = [];
  // KycLevelModel? kycLevel;

  String emailVerificationStatus = '';
  String phoneVerificationStatus = '';
  String bvnVerificationStatus = '';

  CorporateKycModel? tier1;
  CorporateKycModel? tier2;
  CorporateKycModel? tier3;
  CorporateKycModel? tier4;

  final introdata = GetStorage();
  var isLoading = false.obs;
  var isBvnLoading = false.obs;
  var errorMessage = ''.obs;

  var isBVNValid = true.obs;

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

  var bvnNumberFromAuth = ''.obs;
  assignBvnFromAuth(String bvnControllerText) {
    bvnNumberFromAuth.value = bvnControllerText;
  }

  void updateTransactionLimit({
    required BuildContext context,
    required String transCount,
    required String transLimit,
  }) {
    errorMessage.value = '';
    String? userId = introdata.read('userId');

    isLoading(true);

    _kycService.updateTransactionLimit(userId: userId!, transCount: transCount, transLimit: transLimit).then((value) {
      if (value['status']) {
        isLoading(false);
        limitSuccess(context);
        //
      }
    }).catchError((e) {
      errorMessage.value = handleErrorMessage(e);
      isLoading(false);
      handleError(e);
    });
  }

  void sendEmailNotificationToAdminVm({
    required String personalisedMessage,
    required String customerEmail,
    required String customerFirstname,
    required String customerLastname,
    String? customerBvn,
  }) {
    _kycService
        .sendEmailNotificationToAdmin(
            personalisedMessage: personalisedMessage,
            customerEmail: customerEmail,
            customerFirstname: customerFirstname,
            customerLastname: customerLastname)
        .then((value) {})
        .catchError((e) {
      handleError(e);
    });
  }

  void kycBvnLink() {
    isBvnLoading(true);
    _kycService.kycBvnLink().then((value) async {
      String result = value;
      if (result.contains('An error occurred. Try again')) {
        throw 'An error occurred. Try again';
      }
      Get.to(() => KycRedirect(
            url: value,
          ));
      // await WayaSnackBar.launchURL(Get.context!, value);
      isBvnLoading(false);
    }).catchError((e) {
      errorMessage.value = handleErrorMessage(e);
      isBvnLoading(false);
      handleError(e);
    });
  }

  void directorBvnLink(String directorId, String bizId) {
    isLoading(true);
    _kycService.verifyDirectorBvn(directorId, bizId).then((value) async {
      String result = value;
      if (result.contains('An error occurred. Try again')) {
        throw 'An error occurred. Try again';
      }
      Get.to(() => KycRedirect(
            fromDirector: true,
            url: value,
          ));
      // await WayaSnackBar.launchURL(Get.context!, value);
      isLoading(false);
    }).catchError((e) {
      errorMessage.value = handleErrorMessage(e);
      isLoading(false);
      handleError(e);
    });
  }

  void getTier1RequirementsStatus({required Function onError}) {
    String? userId = introdata.read('userId');
    isLoading(true);

    // _kycService.fetchKycRequirementData(userId!).then((value) {
    //   if (value['status']) {
    //     var tier1 = value['data']['tier1'];
    //     var tier2 = value['data']['tier2'];

    //     emailVerificationStatus = tier1[0]['status'];
    //     phoneVerificationStatus = tier1[1]['status'];
    //     bvnVerificationStatus = tier2[0]['status'];

    //     print('tier isEmailVerified is -> $emailVerificationStatus');
    //     print('tier isPhoneNumberVerified is -> $phoneVerificationStatus');
    //   }
    //   isLoading(false);
    // }).catchError((e) {
    //   isLoading(false);
    //   errorMessage.value = handleErrorMessage(e);
    //   if (errorMessage.contains('not found')) {
    //     onError();
    //   } else {
    //     print(e.toString());
    //     handleError(e);
    //   }
    // });
  }

  // void fetchKycStatus() {
  //   String? userId = introdata.read('userId');

  //   isLoading(true);

    // _kycService.fetchKycStatus(userId!).then((value) {
    //   if (value['status']) {
    //     isLoading(false);
    //     var trans = UserKycModel.fromJson(value['data']);
    //     userKycModel = trans;
    //   }
    //   isLoading(false);
    // }).catchError((e) {
    //   errorMessage.value = handleErrorMessage(e);
    //   isLoading(false);
    //   print(e.toString());
    //   handleError(e);
    // });
  //}

  void tier4DocumentUpload(String businessId, Map<String, dynamic> data, {required Function onSuccess}) {
    String? userId = introdata.read('userId');

    isLoading(true);

    _kycService.tier4DocumentUpload(businessId, data).then((value) {
      if (value['status']) {
        onSuccess();
      }
      isLoading(false);
    }).catchError((e) {
      errorMessage.value = handleErrorMessage(e);
      isLoading(false);
      print(e.toString());
      handleError(e);
    });
  }

  void fetchCorporateKycStatus({required Function onError, required Function onEmptyList}) {
    String? userId = introdata.read('userId');

    isLoading(true);

    _kycService.fetchCorporateKycStatus(userId!, _authController.profileSubscription.profileId!).then((value) {
      if (value['status']) {
        isLoading(false);
        corporateKycModel = List<CorporateKycModel>.from((value['data']).map((x) => CorporateKycModel.fromJson(x)));
        if (corporateKycModel.isNotEmpty) {
          print('corprate length is ${corporateKycModel.length}');
          tier1 = corporateKycModel.where((element) => element!.kycTier!.id! == 1).first;
          tier2 = corporateKycModel.where((element) => element!.kycTier!.id! == 2).first;
          tier3 = corporateKycModel.where((element) => element!.kycTier!.id! == 3).first;
          tier4 = corporateKycModel.where((element) => element!.kycTier!.id! == 4).first;
          print('got hereee');
        } else {
          onEmptyList();
        }
      }

      isLoading(false);
  }).catchError((e) {
  isLoading(false);

  final msg = handleErrorMessage(e).toLowerCase();

  
  if (msg.contains('not found') || msg.contains('404')) {
   print(e.toString());
    return;
  }

  errorMessage.value = msg;
  print(e.toString());
  handleError(e);
});

  }

  Future createKyc(Map<String, dynamic> data, Function onSuccess) async {
    String? userId = introdata.read('userId');
    String? profileId = _authController.profileSubscription.profileId!;

    isLoading(true);

    try {
      final value = await _kycService.createKyc(userId: userId!, profileId: profileId, data: data);
      if (value['status']) {
        fetchCorporateKycStatus(onError: () {}, onEmptyList: () {});

        onSuccess();
      }
      isLoading(false);
    } catch (e) {
      errorMessage.value = handleErrorMessage(e);
      isLoading(false);
      print(e.toString());
      handleError(e);
    }
  }

  Future upgradeTier2() async {
    String? userId = introdata.read('userId');
    String? profileId = _authController.profileSubscription.profileId!;

    try {
      final value = await _kycService.upgradeTier2(
        userId: userId!,
        profileId: profileId,
      );
    } catch (e) {
      print('upgrade tier2 error is ${handleErrorMessage(e)}');
    }
  }

  Future<DirectorAndShareHolders?> getDirectorAndShareholder() async {
    String? userId = introdata.read('userId');
    DirectorAndShareHolders? directorAndShareHolders2;
    errorMessage.value = '';
    isLoading(true);

    try {
      final value =
          await _kycService.getDirectorAndShareholder(userId!, _authController.profileSubscription.profileId!);
      if (value['status']) {
        directorAndShareHolders2 = DirectorAndShareHolders.fromJson(value['data']);
      }
      isLoading(false);
    } catch (e) {
      errorMessage.value = handleErrorMessage(e);
      isLoading(false);
      print(e.toString());
      handleError(e);
    }

    return directorAndShareHolders2;
  }

  Future<List<AllCaCdocuments>> getUploadedDirSha() async {
    String? userId = introdata.read('userId');
    DirectorAndShareHolders? directorAndShareHolders2;
    List<AllCaCdocuments> documents = [];
    errorMessage.value = '';
    isLoading(true);

    try {
      final value = await _kycService.getUploadDirShaDocs(userId!, _authController.profileSubscription.profileId!);
      if (value['status']) {
        documents = List<AllCaCdocuments>.from((value['data']).map((x) => AllCaCdocuments.fromJson(x)));

        print('document length is ${documents.length}');
        for (var element in documents) {
          print(element.docType);
        }
      }
      isLoading(false);
    } catch (e) {
      errorMessage.value = handleErrorMessage(e);
      isLoading(false);
      print(e.toString());
      handleError(e);
    }

    return documents;
  }

  void directorCACUpload(
      {required DirectorKyc model, required Function onDone, required bool isUpdate, int? directorId}) {
    String? userId = introdata.read('userId');

    isLoading(true);

    _kycService
        .directorCACUpload(
            directorId: directorId,
            isUpdate: isUpdate,
            userId: userId!,
            profileId: _authController.profileSubscription.profileId!,
            businessId: int.parse(tier3!.businessRequirementId.toString()),
            model: model)
        .then((value) {
      if (value['status']) {
        isLoading(false);
        onDone();
      }
      isLoading(false);
    }).catchError((e) {
      errorMessage.value = handleErrorMessage(e);
      isLoading(false);
      print(e.toString());
      handleError(e);
    });
  }

  void shareHolderCACUpload(
      {required DirectorKyc model, required Function onDone, required bool isUpdate, int? shareholderId}) {
    String? userId = introdata.read('userId');

    isLoading(true);

    print(isUpdate);
    print(shareholderId);

    _kycService
        .shareHolderCACUpload(
            directorId: shareholderId,
            isUpdate: isUpdate,
            userId: userId!,
            profileId: _authController.profileSubscription.profileId!,
            businessId: int.parse(tier3!.businessRequirementId.toString()),
            model: model)
        .then((value) {
      if (value['status']) {
        isLoading(false);
        onDone();
      }
      isLoading(false);
    }).catchError((e) {
      errorMessage.value = handleErrorMessage(e);
      isLoading(false);
      print(e.toString());
      handleError(e);
    });
  }

  Future<String?> uploadImage(
    File image, {
    required String fileName,
  }) async {
    String? userId = introdata.read('userId');
    isLoading(true);
    var stream = http.ByteStream(DelegatingStream.typed(image.openRead()));

    var length = await image.length();
    var uri = Uri.parse("$url/file-resource-service/upload/files/?fileName=$fileName&userId=$userId");

    var request = http.MultipartRequest("POST", uri);

    var token = introdata.read('token');
    request.headers["Authorization"] = token!;

    var multipartFile = http.MultipartFile('file', stream, length, filename: path.basename(image.path));

    request.files.add(multipartFile);
    String? imageUrl;

    try {
      var response = await request.send();
      var value = await http.Response.fromStream(response);
      var res = jsonDecode(value.body);

      getLogger().d('''url is $uri and Received Response status code is : ${response.statusCode}, 
        response body ::  $res ''');

      if (res['status']) {
        imageUrl = res['data'];
        print(imageUrl);
      } else {
        handleError(res['message']);
      }
      isLoading(false);
      return imageUrl;
    } catch (e) {
      print(e);
      isLoading(false);
      handleError(e);
      return imageUrl;
    }
  }


  void getKycLevel({required Function onSucess}) {
  String? userId = introdata.read('userId');

  isLoading(true);

  _kycService.getKycLevel(userId!).then((level) {
    isLoading(false);

    kycLevel = level as KycLevelModel?; // ✅ just a number, matches API

    onSucess();
  }).catchError((e) {
    errorMessage.value = handleErrorMessage(e);
    isLoading(false);
    print(e.toString());
  });
}


  var kycErrorMsg = ''.obs;

  bool isKycDone = false;

void getCACKycLevel({required Function onSucess}) {
  String? userId = introdata.read('userId');
  String? profileId = _authController.profileSubscription.profileId!;

  _kycService.getCACKycLevel(userId!, profileId).then((level) {
    kycLevel = level as KycLevelModel?; // just the number
    onSucess();
  }).catchError((e) {
    kycErrorMsg.value = handleErrorMessage(e);
    print(e.toString());
  });
}



  void uploadImage1(
    File image, {
    required Function onsuccess,
    required String documentType,
    required String documentNumber,
    required String id,
  }) async {
    try {
      String? userId = introdata.read('userId');
      isLoading(true);
      // open a byteStream
      var stream = http.ByteStream(DelegatingStream.typed(image.openRead()));
      // get file length
      var length = await image.length();
      var uri = Uri.parse(
          "$url/kyc-servicev2/api/v1/kyc/upload/documents/$userId?fileName=$documentType&id=$id&identificationNumber=$documentNumber");

      // create multipart request
      var request = http.MultipartRequest("POST", uri);

      // if you need more parameters to parse, add those like this. i added "user_id". here this "user_id" is a key of the API request
      var token = introdata.read('token');
      request.headers["Authorization"] = token!;

      // multipart that takes file.. here this "image_file" is a key of the API request
      var multipartFile = http.MultipartFile('file', stream, length, filename: path.basename(image.path));

      // add file to multipart
      request.files.add(multipartFile);

      var sendRequest = await request.send();
      var response = await http.Response.fromStream(sendRequest);
      isLoading(false);
      final res = _processResponse(response);
      if (res['status']) {
        Get.to(
          () => UploadSuccess(
            message: res['message'] ?? 'Upload Successful',
          ),
        );
      } else {
        throw res['message'] ?? 'An error occurred, try again later';
      }
    } catch (e) {
      isLoading(false);
      handleError(e);
    }
  }

  dynamic _processResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode <= 205) {
      var responseJson = json.decode(utf8.decode(response.bodyBytes));
      return responseJson;
    } else {
      var responseJson = json.decode(utf8.decode(response.bodyBytes));
      print(responseJson);
      throw FetchDataException(responseJson['message'] ?? 'An error occured', response.request!.url.toString());
    }
  }
}

void limitSuccess(context) {
  showDialog(
      context: context,
      builder: (_) => AlertDialog(
            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10.0))),
            content: Builder(
              builder: (context) {
                // Get available height and width of the build area of this widget. Make a choice depending on the size.
                var height = MediaQuery.of(context).size.height;
                var width = MediaQuery.of(context).size.width;

                return SizedBox(
                    height: height * 0.15,
                    width: width * 0.5,
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomSvg(
                          assetName: 'success',
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Text(
                          'Limit upgraded successfully',
                          style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.w600),
                        )
                      ],
                    ));
              },
            ),
          ));
}
