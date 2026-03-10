import 'dart:io';

import 'package:get_storage/get_storage.dart';
import 'package:wayaquick/core/helpers/get_storage.dart';

import '../../../core/network/base_client.dart';

class DisputeService {
  final introdata = GetStorage();

  BaseClient baseClient = BaseClient();
Future<dynamic> getAllDispute() async {
  final merchantId = LocalStorage.getMerchantId();

  if (merchantId == null || merchantId.isEmpty) {
    throw Exception('merchantId is missing');
  }

  // ✅ Correct merchant endpoint
  return await baseClient.get(
    url,
    '/wayapay-payment-dispute/api/v2/complaint/$merchantId',
  );
}



 Future<dynamic> getComplaintStats() async {
  final merchantId = LocalStorage.getMerchantId();

  if (merchantId == null || merchantId.isEmpty) {
    throw Exception('merchantId is missing');
  }

  return await baseClient.get(
    url,
    '/wayapay-payment-dispute/api/v2/complaint/stats?merchantId=$merchantId',
  );
}


  Future<dynamic> acceptDispute({
    required dynamic body,
    required String merchantCustomerDisputeId,
  }) async {
    return await baseClient.put(url, '/wayapay-payment-dispute/api/v2/dispute/accept-dispute/$merchantCustomerDisputeId', body);
  }

  Future<dynamic> rejectDispute({
    required dynamic body,
    required String merchantCustomerDisputeId,
    required File file,
  }) async {
    return await baseClient
        .post(url, '/wayapay-payment-dispute/api/v2/dispute/reject-dispute/$merchantCustomerDisputeId', body, files: [file]);
  }


 Future<dynamic> createMerchantComplaint({
  required Map<String, dynamic> body,
}) async {
  return await baseClient.post(
    url,
    '/wayapay-payment-dispute/api/v2/complaint',
    body,
  );
}




}
