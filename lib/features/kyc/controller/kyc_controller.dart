// ignore_for_file: avoid_print

import 'dart:convert';
import 'dart:io';

import 'package:async/async.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;
import 'package:wayaquick/core/helpers/get_storage.dart';
import 'package:wayaquick/core/network/base_controller.dart';
import 'package:wayaquick/features/kyc/model/director_model.dart';
import 'package:wayaquick/features/kyc/model/industry_model.dart';
import 'package:wayaquick/features/kyc/model/kyc_business_model.dart';
import 'package:wayaquick/features/kyc/model/kyc_model.dart';
import 'package:wayaquick/features/kyc/model/kyc_request_data.dart';
import 'package:wayaquick/features/kyc/services/kyc_services.dart';

import '../../../core/network/app_exception.dart';
import '../../../core/network/base_client.dart';

class KycController extends GetxController with BaseController {
  final KycServices _kycServices = KycServices();

  var isLoading = false.obs;
  var isListLoading = false.obs;
  var isSuccess = false.obs;
  final introdata = GetStorage();
  var industryTypeList = <IndustryModel>[].obs;
  var kycList = <KycModel>[].obs;
  var directorData = DirectorData().obs;

  KycModel _kycModels = KycModel();
  KycModel get kyc => _kycModels;

  KycBusinessModel get kycBusinessModel => _kycModel;
  final KycBusinessModel _kycModel = KycBusinessModel();

  List<KycBusinessModel> kycResponse = [];

  List<IndustryModel> industryList = [];

  void getDirectorDetails({required Function() onSuccess}) async {
    var merchantId = LocalStorage.getMerchantId();
    isLoading(true);
    try {
      final response = await _kycServices.fetchDirectorDetails(merchantId: merchantId);
      if (response['code'] == '00') {
        isLoading(false);
        directorData.value = DirectorData.fromJson(response['data']);
        onSuccess();
      }
    } catch (e) {
      isLoading(false);
      // handleError(e);
    }
  }

  void industryListType() {
    isLoading(true);
    _kycServices.getIndustryList().then((value) {
      isLoading(false);
      print(value['data']);
      var trans = List<IndustryModel>.from((value['data']).map((x) => IndustryModel.fromMap(x)));
      industryTypeList.value = trans;
      industryList = trans;
      print(industryTypeList.length);
      print(industryList.length);
      print('Fetching all types of industry');
      isLoading(false);
    }).catchError((error) {
      isLoading(false);
      handleError(error);
    });
  }

  Future<void> getBusinessKYC({required Function onsuccess}) async {
    isLoading(true);
    _kycServices.getBusinessKYC().then((value) {
      isLoading(false);
      if (value['data'] != null) {
        _kycModels = KycModel.fromJson(value['data']);
        onsuccess();
        industryListType();
      }
    }).catchError((error) {
      print(error);
      isLoading(false);
      industryListType();

      //handleError(error);
    });
  }

  void getKYCLevel() {
    _kycServices.getBusinessKYC().then((value) {
      if (value['data'] != null) {
        _kycModels = KycModel.fromJson(value['data']);
      }
    }).catchError((error) {
      print(error);
    });
  }

  void createBusinesskycVm({required KycRequestDto data, required Function onSuccess}) {
    isLoading(true);

    _kycServices.createBusinessKyc(data).then((value) {
      isLoading(false);
      print(value);
      if (value['code'] == "00") {
        _kycModels = KycModel.fromJson(value['data']);
        onSuccess();
        // Get.to(() => const AccountInformation());
        // Get.to(() => const UploadDocuments());
      } else {
        throw FetchDataException(value['message'], '');
      }
    }).catchError((e) {
      isLoading(false);
      print(e);
      handleError(e);
    });
  }

  void submitKyc({required Function onSuccess}) {
    isLoading(true);

    _kycServices.submitKycService().then((value) {
      isLoading(false);
      print(value);
      if (value['code'] == "00") {
        onSuccess();
      } else {
        throw FetchDataException(value['message'], '');
      }
    }).catchError((e) {
      isLoading(false);
      print(e);
      handleError(e);
    });
  }



Future<String?> uploadImage(
  File image, {
  required String documentType,
}) async {
  isLoading(true);

  final uri = Uri.parse(
    "$url/wayapay-identity-manager/api/v1/files/upload",
  );

  final request = http.MultipartRequest("POST", uri);

  request.headers.addAll({
    "Authorization": introdata.read('token'),
    "Client-Id": "WAYAQUICK",
    "Client-Type": "CORPORATE",
  });

  request.fields['documentType'] = documentType;
  request.fields['folderName'] = 'kyc_documents';
  request.fields['username'] = introdata.read('userId');

  request.files.add(
    await http.MultipartFile.fromPath(
      'file',
      image.path,
    ),
  );

  try {
    final response = await request.send();
    final responseBody = await response.stream.bytesToString();

    debugPrint("UPLOAD STATUS: ${response.statusCode}");
    debugPrint("UPLOAD BODY: $responseBody");

    final res = jsonDecode(responseBody);

    if (response.statusCode == 200 || response.statusCode == 201) {
      if (res['status'] == true && res['data'] != null) {
        showSnackBar(
          title: 'Success',
          content: 'Document uploaded successfully',
        );
        return res['data']['fileUrl']; // ✅ S3 URL
      }
    }

    handleError(res['message'] ?? 'Upload failed');
    return null;
  } catch (e) {
    debugPrint("UPLOAD ERROR: $e");
    handleError(e.toString());
    return null;
  } finally {
    isLoading(false);
  }
}
}
