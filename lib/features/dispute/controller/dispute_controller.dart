import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:wayaquick/core/helpers/get_storage.dart';
import 'package:wayaquick/core/network/base_client.dart';
import 'package:wayaquick/core/network/base_controller.dart';
import 'package:wayaquick/constants/constants.dart';
import 'package:wayaquick/features/dispute/model/dispute_model.dart';
import 'package:wayaquick/features/dispute/model/dispute_status.dart';
import 'package:wayaquick/features/dispute/services/dispute_service.dart';

import '../../../core/network/dialog_help.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;

class DisputeController extends GetxController with BaseController {
  final DisputeService _disputeService = DisputeService();

  var isLoading = false.obs;
  var isListLoading = false.obs;
  var errorMessage = ''.obs;
  var disputeList = <DisputeModel>[].obs;
  var newDisputeList = <DisputeModel>[].obs;
  var emptyMessage = 'No dispute records'.obs;

  var isSuccess = true.obs;
  var isDisputesLoading = true.obs;
  var isResponseLoading = false.obs;
  var isMessage = "".obs;

  String? merchantWon;
  String? underReview;
  String? customerWon;
  String? responseNeeded;

  TextEditingController amountToRefund = TextEditingController();
  TextEditingController comment = TextEditingController();

  List<DisputeStatus> disputeResponse = [];

void getDisputeStats() {
  isLoading(true);

  _disputeService.getComplaintStats().then((value) {
    if (value['status'] == true && value['data'] != null) {
      final complaintStatus = value['data']['complaintStatus'] ?? [];

      disputeResponse = DisputeStatus.listFromJson(complaintStatus);
    } else {
      disputeResponse = [];
    }

    isLoading(false);
    update(['DisputeStatus']);
  }).catchError((error) {
    isLoading(false);
    handleError(error);
  });
}



void getAllDisputes() {
  isListLoading(true);

  _disputeService.getAllDispute().then((value) {
    if (value['status'] == true && value['data'] != null) {
      final list = List<DisputeModel>.from(
        (value['data'] as List).map((x) => DisputeModel.fromMap(x)),
      );

      disputeList.value = list;
      newDisputeList.value = list;
    }

    isListLoading(false);
  }).catchError((error) {
    isListLoading(false);
    handleError(error);
  });
}



  void acceptDispute(DisputeModel model) {
    isLoading(true);
    var body = {"newRefundAmount": amountToRefund.text, "merchantAcceptanceComment": comment.text};

    _disputeService
        .acceptDispute(body: body, merchantCustomerDisputeId: model.merchantDisputeId.toString())
        .then((value) {
      isLoading(false);
      if (value["status"] == true) {
        Get.back();
        getAllDisputes();
        getDisputeStats();
        DialogHelper.showErroDialog(
          title: 'Success',
          description: "Dispute accepted successfully",
        );
      } else {
        DialogHelper.showErroDialog(
          title: 'Error',
          description: "An error occurred",
        );
      }
    }).catchError((error) {
      isLoading(false);
      handleError(error);
    });
  }

  void rejectDispute(DisputeModel model, File file, String type) {
    isLoading(true);
    var body = {
      "merchantRejectionDocumentType": type,
      "disputeRejectReason": comment.text.isNotEmpty ? comment.text : "Other",
    };

    _disputeService
        .rejectDispute(body: body, merchantCustomerDisputeId: model.merchantDisputeId.toString(), file: file)
        .then((value) {
      isLoading(false);
      if (value["status"] == true) {
        Get.back();
        getAllDisputes();
        getDisputeStats();
        DialogHelper.showErroDialog(
          title: 'Success',
          description: "Dispute rejected successfully",
        );
      } else {
        DialogHelper.showErroDialog(
          title: 'Error',
          description: "An error occurred",
        );
      }
    }).catchError((error) {
      isLoading(false);
      handleError(error);
    });
  }


void createNewDispute({
  required String disputeType,
  required String description,
  required String disputeAmount,
  required String transactionCharge,
  required DateTime transactionDate,
  String files = "",
}) {
  isLoading(true);

  final merchantId = LocalStorage.getMerchantId();
 

  if (merchantId == null || merchantId.isEmpty) {
    isLoading(false);
    DialogHelper.showErroDialog(
      title: 'Error',
      description: 'Merchant ID is missing',
    );
    return;
  }

  final body = {
    "merchantId": merchantId, 
   
    "disputeType": disputeType,
    "reasonForDisputeInDetails": description,
    "disputeAmount": double.tryParse(disputeAmount) ?? 0,
    "transactionCharge": double.tryParse(transactionCharge) ?? 0,
    "transactionDate": DateFormat('yyyy-MM-dd').format(transactionDate),
    "files": files,
  };

  debugPrint('CREATE COMPLAINT PAYLOAD => $body');


  _disputeService.createMerchantComplaint(body: body).then((value) {
    isLoading(false);

    if (value['status'] == true) {
      getAllDisputes();
      getDisputeStats();
      Get.back();

      DialogHelper.showErroDialog(
        title: 'Success',
        description: 'Complaint created successfully',
      );
    } else {
      DialogHelper.showErroDialog(
        title: 'Error',
        description: value['message'] ?? 'Failed to create complaint',
      );
    }
  }).catchError((error) {
    isLoading(false);
    handleError(error);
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
    "Authorization": introdata.read('token') ?? "",
    "Client-Id": "WAYAQUICK",
    "Client-Type": "CORPORATE",
  });

  request.fields['documentType'] = documentType;
  request.fields['folderName'] = 'dispute_documents';
  request.fields['username'] = introdata.read('userId') ?? "";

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
